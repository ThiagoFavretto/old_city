extends Node
## Ponte de depuração para a IA: recebe comandos JSON por TCP local e devolve respostas.
## Só liga quando o jogo é iniciado com `-- --game-bridge` (nunca em jogo normal nem no build).
##
## Protocolo: uma linha JSON por comando, uma linha JSON por resposta.
##   {"cmd": "ping"}
##   {"cmd": "screenshot", "path": "C:/.../shot.png"}
##   {"cmd": "mouse_move", "x": 100, "y": 200}
##   {"cmd": "click", "x": 100, "y": 200, "button": 1}
##   {"cmd": "drag", "from": [x, y], "to": [x, y], "steps": 10, "button": 1}
##   {"cmd": "key", "keycode": 49}            (códigos de tecla da Godot, ex.: KEY_1 = 49)
##   {"cmd": "call", "method": "bridge_state", "args": []}
## `call` só chama métodos que começam com "bridge_" na cena atual.

const DEFAULT_PORT := 9777

var _server: TCPServer
var _peers: Array[StreamPeerTCP] = []
var _buffers: Dictionary = {}
var _busy := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var args := OS.get_cmdline_user_args()
	if not OS.is_debug_build() or not args.has("--game-bridge"):
		set_process(false)
		return
	var port := DEFAULT_PORT
	for a in args:
		if a.begins_with("--game-bridge-port="):
			port = int(a.get_slice("=", 1))
	_server = TCPServer.new()
	var err := _server.listen(port, "127.0.0.1")
	if err != OK:
		push_error("GameBridge: não foi possível abrir a porta %d (erro %d)" % [port, err])
		set_process(false)
		return
	print("GameBridge: ouvindo em 127.0.0.1:%d" % port)


func _process(_delta: float) -> void:
	while _server.is_connection_available():
		var peer := _server.take_connection()
		_peers.append(peer)
		_buffers[peer] = ""
	for peer in _peers.duplicate():
		peer.poll()
		if peer.get_status() != StreamPeerTCP.STATUS_CONNECTED:
			_peers.erase(peer)
			_buffers.erase(peer)
			continue
		var available: int = peer.get_available_bytes()
		if available > 0:
			_buffers[peer] += peer.get_utf8_string(available)
		if _busy:
			continue
		var idx: int = _buffers[peer].find("\n")
		if idx >= 0:
			var line: String = _buffers[peer].substr(0, idx)
			_buffers[peer] = _buffers[peer].substr(idx + 1)
			_handle(peer, line)


func _handle(peer: StreamPeerTCP, line: String) -> void:
	_busy = true
	var reply: Dictionary
	var msg = JSON.parse_string(line)
	if typeof(msg) != TYPE_DICTIONARY or not msg.has("cmd"):
		reply = {"ok": false, "error": "JSON inválido"}
	else:
		reply = await _run(msg)
	if peer.get_status() == StreamPeerTCP.STATUS_CONNECTED:
		peer.put_data((JSON.stringify(reply) + "\n").to_utf8_buffer())
	_busy = false


func _run(msg: Dictionary) -> Dictionary:
	match String(msg.cmd):
		"ping":
			return {"ok": true, "viewport": _vec(get_viewport().get_visible_rect().size), "fps": Engine.get_frames_per_second()}
		"screenshot":
			return await _screenshot(String(msg.get("path", "")))
		"mouse_move":
			await _move(Vector2(msg.x, msg.y), int(msg.get("button", 0)))
			return {"ok": true}
		"click":
			var pos := Vector2(msg.x, msg.y)
			var button := int(msg.get("button", MOUSE_BUTTON_LEFT))
			await _move(pos, 0)
			await _button(pos, button, true)
			await _button(pos, button, false)
			return {"ok": true}
		"drag":
			var a := Vector2(msg.from[0], msg.from[1])
			var b := Vector2(msg.to[0], msg.to[1])
			var btn := int(msg.get("button", MOUSE_BUTTON_LEFT))
			var steps := maxi(1, int(msg.get("steps", 10)))
			await _move(a, 0)
			await _button(a, btn, true)
			for i in range(1, steps + 1):
				await _move(a.lerp(b, float(i) / steps), btn)
			await _button(b, btn, false)
			return {"ok": true}
		"key":
			for pressed in [true, false]:
				var ev := InputEventKey.new()
				ev.keycode = int(msg.keycode)
				ev.physical_keycode = int(msg.keycode)
				ev.pressed = pressed
				Input.parse_input_event(ev)
				await _frames(2)
			return {"ok": true}
		"call":
			var method := String(msg.get("method", ""))
			var scene := get_tree().current_scene
			if not method.begins_with("bridge_") or scene == null or not scene.has_method(method):
				return {"ok": false, "error": "método não permitido ou inexistente: %s" % method}
			var result = scene.callv(method, msg.get("args", []))
			return {"ok": true, "result": result}
	return {"ok": false, "error": "comando desconhecido: %s" % msg.cmd}


func _screenshot(path: String) -> Dictionary:
	if path.is_empty():
		return {"ok": false, "error": "informe 'path'"}
	await RenderingServer.frame_post_draw
	var img := get_viewport().get_texture().get_image()
	var err := img.save_png(path)
	if err != OK:
		return {"ok": false, "error": "falha ao salvar (%d)" % err}
	return {"ok": true, "path": path, "width": img.get_width(), "height": img.get_height()}


func _move(pos: Vector2, button_held: int) -> void:
	var ev := InputEventMouseMotion.new()
	ev.position = pos
	ev.global_position = pos
	if button_held != 0:
		ev.button_mask = 1 << (button_held - 1)
	Input.parse_input_event(ev)
	await _frames(1)


func _button(pos: Vector2, button: int, pressed: bool) -> void:
	var ev := InputEventMouseButton.new()
	ev.position = pos
	ev.global_position = pos
	ev.button_index = button
	ev.pressed = pressed
	Input.parse_input_event(ev)
	await _frames(1)


func _frames(n: int) -> void:
	for i in n:
		await get_tree().process_frame


func _vec(v: Vector2) -> Array:
	return [v.x, v.y]
