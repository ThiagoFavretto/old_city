extends Node2D
## Cena principal: liga as ferramentas (construir, mover, girar, remover) ao mapa e atualiza o HUD.
## PROTÓTIPO: escolher uma construção na loja e clicar/arrastar no mapa coloca a construção, sem custo.

const TOOL_NONE := -1
const TOOL_MOVE := -2
const TOOL_ROTATE := -3
const MOVE_COLOR := Color("ffd54f")
const ROTATE_COLOR := Color("4fc3f7")
const REMOVE_COLOR := Color("ff5252")

@onready var city_map: CityMap = $CityMap
@onready var camera: Camera2D = $CityCamera
@onready var sim: GameSim = $GameSim
@onready var hud_label: Label = $HUD/Panel/Label
@onready var bottom_bar: BottomBar = $HUD/BottomBar

## Ferramenta: TOOL_NONE, TOOL_MOVE, TOOL_ROTATE, 0 (CityMap.EMPTY) = remover, ou o tipo do CityMap a construir.
var tool_kind := TOOL_NONE
## Giro (0 ou 1) da construção que está sendo colocada; a tecla R troca.
var _rot := 0
var _painting := false
## Canto da primeira construção colocada neste arrasto (-1, -1 = nenhuma ainda).
var _drag_start := Vector2i(-1, -1)
var _mouse_screen := Vector2(-1e6, -1e6)
## Construção sendo movida: {kind, cell e rot de onde saiu}, ou {} se nenhuma.
var _carry: Dictionary = {}


func _ready() -> void:
	# A câmera começa olhando para o centro da cidade inicial.
	var focus := city_map.start_focus
	camera.position = city_map.grid_to_local(focus) if focus.x >= 0.0 else city_map.map_center()
	bottom_bar.tool_selected.connect(_on_tool_selected)
	_update_hud()


func _process(_delta: float) -> void:
	# A câmera pode mover sem o mouse mexer, então recalcula o lote sob o cursor a cada quadro.
	_update_cursor()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ESCAPE:
			_stop_or_quit()
		elif event.keycode == KEY_R:
			_rotate_preview()
	elif event is InputEventMouseMotion:
		_mouse_screen = event.position
		_update_cursor()
	elif event is InputEventMouseButton:
		_mouse_screen = event.position
		if event.button_index == MOUSE_BUTTON_LEFT:
			if tool_kind == TOOL_MOVE or tool_kind == TOOL_ROTATE:
				if event.pressed and not bottom_bar.is_sliding():
					if tool_kind == TOOL_MOVE:
						_move_click()
					else:
						city_map.rotate_at(_hovered_cell())
				return
			_painting = event.pressed and tool_kind >= 0 and not bottom_bar.is_sliding()
			_drag_start = Vector2i(-1, -1)
			_update_cursor()
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			_stop_or_quit(false)


## Esc/botão direito: larga a construção que está sendo movida, senão para a ferramenta, senão sai do jogo.
func _stop_or_quit(can_quit: bool = true) -> void:
	if not _carry.is_empty():
		_cancel_carry()
		_update_hud()
	elif tool_kind != TOOL_NONE:
		set_tool(TOOL_NONE)
	elif can_quit:
		get_tree().quit()


func set_tool(kind: int) -> void:
	_cancel_carry()
	tool_kind = kind
	_rot = 0
	_painting = false
	city_map.preview_kind = kind if kind > CityMap.EMPTY else -1
	city_map.preview_rot = 0
	city_map.highlight_blocks_unique = kind == CityMap.EMPTY
	match kind:
		TOOL_MOVE: city_map.highlight = MOVE_COLOR
		TOOL_ROTATE: city_map.highlight = ROTATE_COLOR
		CityMap.EMPTY: city_map.highlight = REMOVE_COLOR
		_: city_map.highlight = Color(0, 0, 0, 0)
	_update_hud()


func _on_tool_selected(id: String) -> void:
	match id:
		"move": set_tool(TOOL_MOVE)
		"rotate": set_tool(TOOL_ROTATE)
		"demolish": set_tool(CityMap.EMPTY)
		_: set_tool(city_map.kind_for_id(id))


## Tecla R: gira a construção que está sendo colocada ou movida.
func _rotate_preview() -> void:
	if not _carry.is_empty():
		_carry["rot"] = 1 - int(_carry["rot"])
		city_map.preview_rot = _carry["rot"]
	elif tool_kind > CityMap.EMPTY:
		_rot = 1 - _rot
		city_map.preview_rot = _rot


## Mover: o primeiro clique pega a construção; o segundo a põe onde couber.
func _move_click() -> void:
	var cell := _hovered_cell()
	if _carry.is_empty():
		_carry = city_map.pick_up(cell)
		if not _carry.is_empty():
			_carry["from_rot"] = _carry["rot"]
			city_map.preview_kind = _carry["kind"]
			city_map.preview_rot = _carry["rot"]
			city_map.highlight = Color(0, 0, 0, 0)
	else:
		var kind: int = _carry["kind"]
		var rot: int = _carry["rot"]
		if city_map.put_down(city_map.origin_for(cell, kind, rot), kind, rot):
			_carry = {}
			city_map.preview_kind = -1
			city_map.highlight = MOVE_COLOR
	_update_hud()


## Devolve ao lugar de origem (e ao giro de antes) a construção que estava sendo movida.
func _cancel_carry() -> void:
	if _carry.is_empty():
		return
	city_map.put_down(_carry["cell"], _carry["kind"], _carry["from_rot"])
	_carry = {}
	city_map.preview_kind = -1
	if tool_kind == TOOL_MOVE:
		city_map.highlight = MOVE_COLOR


func _hovered_cell() -> Vector2i:
	var local: Vector2 = city_map.get_global_transform_with_canvas().affine_inverse() * _mouse_screen
	return city_map.local_to_cell(local)


func _update_cursor() -> void:
	var cell := _hovered_cell()
	city_map.set_hovered(cell)
	if not _painting:
		return
	if tool_kind == CityMap.EMPTY:
		city_map.remove_at(cell)
		return
	# Arrastando, as construções encaixam lado a lado a partir da primeira (ex.: ruas em sequência).
	var origin := city_map.origin_for(cell, tool_kind, _rot)
	var s := city_map.kind_size(tool_kind, _rot)
	if _drag_start == Vector2i(-1, -1):
		_drag_start = origin
	var d := origin - _drag_start
	origin = _drag_start + Vector2i(floori(float(d.x) / s.x) * s.x, floori(float(d.y) / s.y) * s.y)
	city_map.place(origin, tool_kind, _rot)


func _update_hud() -> void:
	var line := "Escolha uma construção na Loja"
	if tool_kind == TOOL_MOVE:
		if _carry.is_empty():
			line = "Mover: clique na construção que quer mover"
		else:
			line = "Movendo: %s (clique onde quer colocar, R gira)" % city_map.kind_name(_carry["kind"])
	elif tool_kind == TOOL_ROTATE:
		line = "Girar: clique na construção que quer girar"
	elif tool_kind == CityMap.EMPTY:
		line = "Remover: clique ou arraste sobre as construções"
	elif tool_kind > 0:
		line = "Construindo: %s (clique ou arraste no mapa, R gira)" % city_map.kind_name(tool_kind)
	var stop := "  |  Botão direito ou Esc: parar" if tool_kind != TOOL_NONE else "  |  Esc: sair"
	hud_label.text = "%s\nWASD/meio do mouse: mover a câmera  |  Roda: zoom%s" % [line, stop]


# --- Métodos para a ponte de depuração da IA (addons/game_bridge) ---

## Posição na tela (pixels da janela) do centro de um lote.
func bridge_cell_to_screen(x: int, y: int) -> Array:
	var p: Vector2 = city_map.get_global_transform_with_canvas() * city_map.cell_to_local(Vector2i(x, y))
	return [p.x, p.y]


## Resumo do estado: construção escolhida e as construções do mapa (canto de cima e tamanho).
func bridge_state() -> Dictionary:
	var counts := {}
	for kind in range(1, city_map.kinds.size()):
		counts[city_map.kind_name(kind)] = 0
	var placed := []
	for b: Dictionary in city_map.buildings.values():
		counts[city_map.kind_name(b["kind"])] += 1
		placed.append({"cell": [b["cell"].x, b["cell"].y], "size": [b["size"].x, b["size"].y], "rot": b["rot"], "kind": city_map.kinds[b["kind"]]["id"]})
	return {"tool": city_map.kinds[tool_kind]["id"] if tool_kind > 0 else {TOOL_MOVE: "move", TOOL_ROTATE: "rotate", CityMap.EMPTY: "demolish"}.get(tool_kind, ""), "carrying": city_map.kind_name(_carry["kind"]) if not _carry.is_empty() else "", "counts": counts, "buildings": placed, "camera": [camera.position.x, camera.position.y], "zoom": camera.zoom.x, "resources": sim.resources(), "xp_needed": sim.xp_needed(), "population": sim.population(), "neighbors": sim.neighbors()}


## Muda um recurso para testar o HUD (gold, cash, energy, energy_max, products, products_max, xp, level).
func bridge_set_resource(key: String, value: int) -> Dictionary:
	var result := sim.execute({"action": "debug_set_resource", "key": key, "value": value})
	if not result["ok"]:
		return result
	return sim.resources()


## Coloca uma construção da loja com o canto de cima no lote (x, y), para testar sem passar pela loja.
func bridge_place(id: String, x: int, y: int) -> bool:
	return city_map.place(Vector2i(x, y), city_map.kind_for_id(id))


## Centro na tela dos controles do HUD de baixo (vizinhos, loja, baú...), para clicar.
func bridge_ui() -> Dictionary:
	return bottom_bar.bridge_controls()


## Escolhe a ferramenta como o HUD faria (id da loja, "move" ou "demolish"; "" para nenhuma).
func bridge_tool(id: String) -> String:
	if id == "":
		set_tool(TOOL_NONE)
	else:
		_on_tool_selected(id)
	return bridge_state()["tool"]


## Muda o zoom da câmera (ex.: 0.3 para ver a cidade toda).
func bridge_zoom(value: float) -> float:
	camera.zoom = Vector2(value, value)
	return value


## Moradores andando nas calçadas: entidades, pessoas que representam e se estão em grupos.
func bridge_pedestrians() -> Dictionary:
	return ($CityMap/Pedestrians as Pedestrians).debug_state()
