extends Node2D
## Cena principal: liga as ferramentas (construir, mover, girar, remover) ao mapa e atualiza o HUD.
## Escolher uma construção na loja e clicar/arrastar no mapa coloca a construção (paga pela GameSim); sem ferramenta, o clique coleta, abastece ou colhe.
## Toda mudança de construção vai pela GameSim (que guarda no save); o mapa só mostra o estado dela.

const TOOL_NONE := -1
const TOOL_MOVE := -2
const TOOL_ROTATE := -3
const TOOL_EXPAND := -4
const TOOL_PLANT := -5
## Toda coleta, abastecimento ou colheita leva 3 segundos do clique até terminar, com uma barrinha (pedido do Thiago, 2026-12-08).
const JOB_SECONDS := 3.0
const JOB_LABELS := {"collect": "Arrecadando", "supply": "Abastecendo", "harvest": "Colhendo", "clear_crop": "Limpando", "build_step": "Construindo", "inaugurate": "Inaugurando"}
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
var _confirm: ConfirmationDialog
## Seção que espera o "Comprar" da confirmação.
var _pending_sector := Vector2i(-1, -1)
var _hovered_tree := false
## Semente escolhida na loja para plantar (ferramenta TOOL_PLANT).
var _seed := ""
## Ações em andamento com a barrinha: canto de cima da construção -> {action, start (ms)}.
var _jobs: Dictionary = {}
## Último aviso de erro ao construir, para não repetir durante um arrasto.
var _last_place_error := ""
var mission_bar: MissionBar


func _ready() -> void:
	# A câmera começa olhando para o centro da cidade inicial.
	var focus := city_map.start_focus
	camera.position = city_map.grid_to_local(focus) if focus.x >= 0.0 else city_map.map_center()
	bottom_bar.tool_selected.connect(_on_tool_selected)
	bottom_bar.buy_requested.connect(_on_buy_requested)
	sim.state_changed.connect(_sync_map)
	city_map.bonus_target = func(id: String, crop: bool) -> bool:
		var cat := sim.category(id)
		return cat == "field" if crop else cat in ["residence", "business"]
	# Moradores que nascem perto dos negócios e andam até eles (só visual): negócios que estão recebendo clientes.
	($CityMap/Pedestrians as Pedestrians).shop_targets = func() -> Array[Rect2i]:
		var out: Array[Rect2i] = []
		for b: Dictionary in sim.buildings():
			if sim.wants_customers(b):
				out.append(sim.building_rect(b))
		return out
	_sync_map()
	# Jogo novo (ou save de antes das árvores): sorteia as árvores-obstáculo em volta da cidade.
	if not sim.has_trees():
		sim.execute({"action": "spawn_trees", "trees": city_map.generate_trees()})
	_sync_map()
	city_map.highlight_trees = true
	_update_hud()
	# Relógio do jogo: a cada segundo a GameSim aplica a recarga da Energia e os clientes, e os cronômetros andam.
	var timer := Timer.new()
	timer.wait_time = 1.0
	timer.autostart = true
	timer.timeout.connect(_on_clock)
	add_child(timer)
	# Missões: ícones na esquerda e a janela de cada uma.
	mission_bar = MissionBar.new(sim)
	mission_bar.message.connect(bottom_bar.toast)
	$HUD.add_child(mission_bar)
	$HUD.move_child(mission_bar, $HUD/BottomBar.get_index())
	# Jogo novo: a primeira missão (o tutorial) já abre na tela.
	if sim.mission_state("welcome") == "new":
		mission_bar.open_mission("welcome")


func _on_clock() -> void:
	sim.tick()
	_refresh_status()


## O mapa mostra o que está no estado da simulação (seções liberadas e árvores).
func _sync_map() -> void:
	city_map.set_buildings(sim.buildings())
	if not _carry.is_empty():
		# A construção que está sendo movida continua fora do mapa até ser largada.
		city_map.pick_up(_carry["cell"])
	city_map.set_unlocked(sim.unlocked_sectors())
	city_map.set_trees(sim.trees())
	city_map.expansion_buyable = sim.buyable_sectors()
	city_map.expansion_price = sim.expansion_price()
	_refresh_status()


## Ícones, plantações e textos de cada construção, lidos da GameSim.
func _refresh_status() -> void:
	var st := {}
	for b: Dictionary in sim.buildings():
		var s := sim.building_status(b)
		if s["crop"] != "":
			s["crop_art"] = String(sim.shop_item(s["crop"]).get("art", s["crop"]))
		st[Vector2i(int(b["cell"][0]), int(b["cell"][1]))] = s
	city_map.status = st
	city_map.queue_redraw()


func _process(_delta: float) -> void:
	# A câmera pode mover sem o mouse mexer, então recalcula o lote sob o cursor a cada quadro.
	_update_cursor()
	_update_jobs()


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
			if event.pressed and not bottom_bar.is_sliding():
				if tool_kind == TOOL_EXPAND:
					_expand_click()
					return
				if tool_kind == TOOL_NONE and city_map.tree_at(_hovered_cell()) != "":
					_clear_tree(_hovered_cell())
					return
				if tool_kind == TOOL_NONE and _click_building(_hovered_cell()):
					return
				if tool_kind == TOOL_PLANT:
					_plant_click(_hovered_cell())
					return
			if tool_kind == TOOL_MOVE or tool_kind == TOOL_ROTATE:
				if event.pressed and not bottom_bar.is_sliding():
					if tool_kind == TOOL_MOVE:
						_move_click()
					else:
						_rotate(_hovered_cell())
				return
			_painting = event.pressed and tool_kind >= 0 and not bottom_bar.is_sliding()
			_drag_start = Vector2i(-1, -1)
			_update_cursor()
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			_stop_or_quit(false)


## Esc/botão direito: larga a construção que está sendo movida, senão para a ferramenta, senão volta ao menu inicial
## (o save já foi gravado a cada ação).
func _stop_or_quit(can_quit: bool = true) -> void:
	if not _carry.is_empty():
		_cancel_carry()
		_update_hud()
	elif tool_kind != TOOL_NONE:
		set_tool(TOOL_NONE)
	elif can_quit:
		get_tree().change_scene_to_file("res://scenes/menu.tscn")


func set_tool(kind: int) -> void:
	_cancel_carry()
	tool_kind = kind
	_rot = 0
	_painting = false
	if kind != TOOL_PLANT:
		_seed = ""
	city_map.preview_kind = kind if kind > CityMap.EMPTY else -1
	city_map.preview_rot = 0
	city_map.highlight_blocks_unique = kind == CityMap.EMPTY
	city_map.highlight_trees = kind == TOOL_NONE
	city_map.expansion_mode = kind == TOOL_EXPAND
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
		"expand": set_tool(TOOL_EXPAND)
		_:
			if id.begins_with("seed:"):
				set_tool(TOOL_PLANT)
				_seed = id.trim_prefix("seed:")
				_update_hud()
			else:
				set_tool(city_map.kind_for_id(id))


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
		var to := city_map.origin_for(cell, kind, rot)
		if city_map.can_place(to, kind, rot):
			var from: Vector2i = _carry["cell"]
			_carry = {}
			sim.execute({"action": "move_building", "from": [from.x, from.y], "to": [to.x, to.y], "rot": rot})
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


## Remove a árvore-obstáculo (gasta Energia e dá XP, pela simulação).
func _clear_tree(cell: Vector2i) -> void:
	if city_map.is_locked(cell):
		bottom_bar.toast("Compre a expansão desta área para remover a árvore.")
		return
	var result := sim.execute({"action": "clear_tree", "cell": [cell.x, cell.y]})
	if not result["ok"]:
		if result["error"] == "sem energia":
			bottom_bar.toast("Sem Energia: remover uma árvore gasta %d de Energia." % sim.tree_energy())
		return
	city_map.float_text(cell, "+%d XP" % sim.tree_xp(), Color("ffd54f"))
	_update_hud()


## Modo expansão: clicar numa seção marcada pede confirmação e compra.
func _expand_click() -> void:
	var cell := _hovered_cell()
	if not city_map.in_bounds(cell):
		return
	var sector := city_map.sector_of(cell)
	if not city_map.is_locked(cell) or not sector in sim.buyable_sectors():
		bottom_bar.toast("Escolha uma área marcada, encostada no seu terreno.")
		return
	var price := 0 if sim.test_mode else sim.expansion_price()
	if int(sim.resources().get("gold", 0)) < price:
		bottom_bar.toast("Ouro insuficiente: esta expansão custa %s." % ResourceBar.format_number(price))
		return
	var permits := 0 if sim.test_mode else sim.expansion_permits()
	if sim.item_count("permit") < permits:
		bottom_bar.toast("Esta expansão requer %s. Você tem %d (compre na Loja, aba Expansões)." % [_permits_text(permits), sim.item_count("permit")])
		return
	_pending_sector = sector
	if _confirm == null:
		_confirm = ConfirmationDialog.new()
		_confirm.title = "Expansão"
		_confirm.ok_button_text = "Comprar"
		_confirm.cancel_button_text = "Cancelar"
		_confirm.confirmed.connect(_buy_pending_sector)
		$HUD.add_child(_confirm)
	_confirm.dialog_text = "Comprar esta área por %s de Ouro%s?" % [ResourceBar.format_number(price), " e %s" % _permits_text(permits) if permits > 0 else ""]
	_confirm.popup_centered()


func _permits_text(n: int) -> String:
	return "%d Habilitaç%s" % [n, "ão" if n == 1 else "ões"]


## Loja: compra um item de inventário (hoje só a Habilitação).
func _on_buy_requested(id: String) -> void:
	var result := sim.execute({"action": "buy_item", "id": id})
	if result["ok"]:
		bottom_bar.toast("Habilitação comprada! Você tem %d." % sim.item_count(id))
	else:
		bottom_bar.toast("Não deu para comprar: %s." % result["error"])


func _buy_pending_sector() -> void:
	var result := sim.execute({"action": "buy_expansion", "sector": [_pending_sector.x, _pending_sector.y]})
	if result["ok"]:
		bottom_bar.toast("Terreno expandido!")
		set_tool(TOOL_NONE)
	else:
		bottom_bar.toast("Não deu para comprar: %s." % result["error"])


## Pede à GameSim para colocar a construção, se o mapa tiver lugar.
func _place(origin: Vector2i, kind: int, rot: int) -> bool:
	if city_map.is_unique(kind) or not city_map.can_place(origin, kind, rot):
		return false
	var result := sim.execute({"action": "place_building", "id": city_map.kinds[kind]["id"], "cell": [origin.x, origin.y], "rot": rot})
	if not result["ok"] and result["error"] != _last_place_error:
		_last_place_error = result["error"]
		match String(result["error"]):
			"sem ouro": bottom_bar.toast("Ouro insuficiente para construir %s." % city_map.kind_name(kind))
			"sem grana": bottom_bar.toast("Grana insuficiente para construir %s." % city_map.kind_name(kind))
			"construção bloqueada": bottom_bar.toast("%s ainda está bloqueada." % city_map.kind_name(kind))
			"sem população": bottom_bar.toast("Limite de população cheio: construa edifícios públicos para aumentar.")
	elif result["ok"]:
		_last_place_error = ""
	return result["ok"]


# --- Coletas, abastecimento e plantações ---

## Tempo da barrinha: 3 segundos; no Teste IA, quase instantâneo (só para ver a barrinha passar).
func _job_seconds() -> float:
	return 0.3 if sim.test_mode else JOB_SECONDS


## Clique sem ferramenta numa construção: coleta, abastece, colhe, limpa ou abre a loja para plantar.
## Devolve true se o clique foi usado.
func _click_building(cell: Vector2i) -> bool:
	var id := city_map.building_id_at(cell)
	if id == CityMap.NO_BUILDING:
		return false
	var origin: Vector2i = city_map.buildings[id]["cell"]
	var i := sim.building_index_at(origin)
	if i < 0:
		return false
	var status := sim.building_status(sim.buildings()[i])
	var action := String(status["action"])
	if action == "":
		return false
	if action == "plant":
		# Terreno vazio: abre a aba Agricultura da loja para escolher a semente.
		bottom_bar.open_shop_tab("farming")
		bottom_bar.toast("Escolha uma semente e clique nos terrenos arados para plantar.")
		return true
	_start_job(origin, action)
	return true


## Começa a barrinha de 3 segundos, se a ação puder ser feita agora.
func _start_job(origin: Vector2i, action: String) -> void:
	if _jobs.has(origin):
		return
	var command := {"action": action, "cell": [origin.x, origin.y]}
	var check := sim.check(command)
	if not check["ok"]:
		_toast_error(String(check["error"]))
		return
	_jobs[origin] = {"action": action, "start": Time.get_ticks_msec()}
	_update_jobs()


func _update_jobs() -> void:
	if _jobs.is_empty():
		if not city_map.jobs.is_empty():
			city_map.jobs = {}
			city_map.queue_redraw()
		return
	var shown := {}
	var t := Time.get_ticks_msec()
	for origin: Vector2i in _jobs.keys():
		var job: Dictionary = _jobs[origin]
		var p := (t - int(job["start"])) / (_job_seconds() * 1000.0)
		if p >= 1.0:
			_jobs.erase(origin)
			_finish_job(origin, String(job["action"]))
		else:
			shown[origin] = {"label": JOB_LABELS.get(job["action"], ""), "progress": p}
	city_map.jobs = shown
	city_map.queue_redraw()


## Fim da barrinha: a GameSim aplica a ação e o mapa mostra o que o jogador ganhou.
func _finish_job(origin: Vector2i, action: String) -> void:
	var result := sim.execute({"action": action, "cell": [origin.x, origin.y]})
	if not result["ok"]:
		_toast_error(String(result["error"]))
		return
	var lines: Array = []
	if int(result.get("gold", 0)) > 0:
		lines.append(["+%s Ouro" % ResourceBar.format_number(int(result["gold"])), Color("ffd54f")])
	if action == "supply":
		lines.append(["-%d Produtos" % int(result.get("products", 0)), Color("ffb74d")])
	elif int(result.get("products", 0)) > 0:
		lines.append(["+%d Produtos" % int(result["products"]), Color("ffb74d")])
	if int(result.get("xp", 0)) > 0:
		lines.append(["+%d XP" % int(result["xp"]), Color("64b5f6")])
	if int(result.get("energy_bonus", 0)) > 0:
		lines.append(["+%d Energia" % int(result["energy_bonus"]), Color("aed581")])
	if result.has("collectible"):
		lines.append(["+1 %s" % String(result["collectible"]["name"]), Color("ce93d8")])
	if action == "build_step" and result.get("done", false):
		lines.append(["Pronto!" if sim.category(sim.buildings()[sim.building_index_at(origin)]["id"]) != "public" else "Obra pronta! Inaugure", Color.WHITE])
	if action == "inaugurate":
		lines.append(["Inaugurado!", Color.WHITE])
	if int(result.get("level_up", 0)) > 0:
		lines.append(["Nível %d!" % int(sim.resources()["level"]), Color("ffffff")])
		bottom_bar.toast("Subiu para o nível %d! Energia cheia e +%s de Ouro." % [int(sim.resources()["level"]), ResourceBar.format_number(int(sim.resources()["level"]) * 100)])
	for n in lines.size():
		city_map.float_text(origin, lines[n][0], lines[n][1], n)


func _toast_error(error: String) -> void:
	match error:
		"sem energia": bottom_bar.toast("Sem Energia: espere a recarga (+1 a cada 5 minutos).")
		"sem produtos": bottom_bar.toast("Produtos insuficientes: plante e colha nos terrenos arados.")
		"armazém cheio": bottom_bar.toast("Armazém cheio: use Produtos abastecendo negócios ou construa silos.")
		"sem ouro": bottom_bar.toast("Ouro insuficiente.")
		"sem rua": bottom_bar.toast("Sem rua: ligue a construção a uma Rua, Calçada ou Trilha (aba Decorações).")
		"sem grana": bottom_bar.toast("Grana insuficiente.")
		_: bottom_bar.toast(error.capitalize() + ".")


## Ferramenta de plantar: clicar num terreno arado vazio planta a semente escolhida (paga na hora).
func _plant_click(cell: Vector2i) -> void:
	var id := city_map.building_id_at(cell)
	if id == CityMap.NO_BUILDING:
		return
	var origin: Vector2i = city_map.buildings[id]["cell"]
	# Plantação pronta ou estragada: o clique colhe ou limpa, mesmo com a semente escolhida.
	var i := sim.building_index_at(origin)
	if i >= 0 and String(sim.building_status(sim.buildings()[i])["action"]) in ["harvest", "clear_crop"]:
		_click_building(cell)
		return
	var result := sim.execute({"action": "plant", "cell": [origin.x, origin.y], "seed": _seed})
	if result["ok"]:
		city_map.float_text(origin, "-%d Ouro" % int(sim.shop_item(_seed).get("price", 0)), Color("ffd54f"))
	elif result["error"] != "o terreno já está plantado" and result["error"] != "não há terreno arado nesse lugar":
		_toast_error(String(result["error"]))


## Remove a construção inteira que ocupa o quadrado (as únicas não saem).
func _remove(cell: Vector2i) -> bool:
	var id := city_map.building_id_at(cell)
	if id == CityMap.NO_BUILDING or city_map.is_unique(city_map.buildings[id]["kind"]):
		return false
	var origin: Vector2i = city_map.buildings[id]["cell"]
	return sim.execute({"action": "remove_building", "cell": [origin.x, origin.y]})["ok"]


## Gira a construção do quadrado no mesmo lugar, se a área girada couber.
func _rotate(cell: Vector2i) -> bool:
	var id := city_map.building_id_at(cell)
	if id == CityMap.NO_BUILDING:
		return false
	var b: Dictionary = city_map.buildings[id]
	var rot := 1 - int(b["rot"])
	if not city_map.can_place(b["cell"], b["kind"], rot, id):
		return false
	var origin: Vector2i = b["cell"]
	return sim.execute({"action": "rotate_building", "cell": [origin.x, origin.y], "rot": rot})["ok"]


func _hovered_cell() -> Vector2i:
	var local: Vector2 = city_map.get_global_transform_with_canvas().affine_inverse() * _mouse_screen
	return city_map.local_to_cell(local)


func _update_cursor() -> void:
	var cell := _hovered_cell()
	city_map.set_hovered(cell)
	var on_tree := tool_kind == TOOL_NONE and city_map.tree_at(cell) != ""
	if on_tree != _hovered_tree:
		_hovered_tree = on_tree
		_update_hud()
	if not _painting:
		return
	if tool_kind == CityMap.EMPTY:
		_remove(cell)
		return
	# Arrastando, as construções encaixam lado a lado a partir da primeira (ex.: ruas em sequência).
	var origin := city_map.origin_for(cell, tool_kind, _rot)
	var s := city_map.kind_size(tool_kind, _rot)
	if _drag_start == Vector2i(-1, -1):
		_drag_start = origin
	var d := origin - _drag_start
	origin = _drag_start + Vector2i(floori(float(d.x) / s.x) * s.x, floori(float(d.y) / s.y) * s.y)
	_place(origin, tool_kind, _rot)


func _update_hud() -> void:
	var line := "Escolha uma construção na Loja"
	if _hovered_tree and tool_kind == TOOL_NONE:
		if city_map.is_locked(_hovered_cell()):
			line = "Árvore em área bloqueada: compre a expansão para remover"
		else:
			line = "Árvore: clique para remover (%d de Energia, +%d XP)" % [sim.tree_energy(), sim.tree_xp()]
	elif tool_kind == TOOL_EXPAND:
		line = "Expansão: clique numa área marcada para comprar (%s de Ouro%s)" % [ResourceBar.format_number(sim.expansion_price()), " + %s" % _permits_text(sim.expansion_permits()) if sim.expansion_permits() > 0 else ""]
	elif tool_kind == TOOL_MOVE:
		if _carry.is_empty():
			line = "Mover: clique na construção que quer mover"
		else:
			line = "Movendo: %s (clique onde quer colocar, R gira)" % city_map.kind_name(_carry["kind"])
	elif tool_kind == TOOL_ROTATE:
		line = "Girar: clique na construção que quer girar"
	elif tool_kind == TOOL_PLANT:
		line = "Plantando: %s (clique nos terrenos arados vazios)" % sim.shop_item(_seed).get("name", "")
	elif tool_kind == CityMap.EMPTY:
		line = "Remover: clique ou arraste sobre as construções"
	elif tool_kind > 0:
		line = "Construindo: %s (clique ou arraste no mapa, R gira)" % city_map.kind_name(tool_kind)
	var stop := "  |  Botão direito ou Esc: parar" if tool_kind != TOOL_NONE else "  |  Esc: menu"
	if sim.test_mode:
		line = "[TESTE IA: tudo liberado e instantâneo]  " + line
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
	return {"tool": city_map.kinds[tool_kind]["id"] if tool_kind > 0 else {TOOL_MOVE: "move", TOOL_ROTATE: "rotate", TOOL_EXPAND: "expand", TOOL_PLANT: "seed:" + _seed, CityMap.EMPTY: "demolish"}.get(tool_kind, ""), "carrying": city_map.kind_name(_carry["kind"]) if not _carry.is_empty() else "", "counts": counts, "buildings": placed, "camera": [camera.position.x, camera.position.y], "zoom": camera.zoom.x, "resources": sim.resources(), "xp_needed": sim.xp_needed(), "population": sim.population(), "neighbors": sim.neighbors()}


## Muda um recurso para testar o HUD (gold, cash, energy, energy_max, products, products_max, xp, level).
func bridge_set_resource(key: String, value: int) -> Dictionary:
	var result := sim.execute({"action": "debug_set_resource", "key": key, "value": value})
	if not result["ok"]:
		return result
	return sim.resources()


## Coloca uma construção da loja com o canto de cima no lote (x, y), para testar sem passar pela loja.
func bridge_place(id: String, x: int, y: int) -> bool:
	return _place(Vector2i(x, y), city_map.kind_for_id(id), 0)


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


## Centraliza a câmera no lote x,y.
func bridge_focus(x: int, y: int) -> Array:
	camera.position = city_map.cell_to_local(Vector2i(x, y))
	return [camera.position.x, camera.position.y]


## Moradores andando nas calçadas: entidades, pessoas que representam e se estão em grupos.
func bridge_pedestrians() -> Dictionary:
	return ($CityMap/Pedestrians as Pedestrians).debug_state()


## Coleções: id, nome, se é em breve, quantidades, prêmio e se está completa.
func bridge_collections() -> Array:
	var out: Array = []
	for c: Dictionary in sim.collections_view():
		out.append({"id": c["id"], "name": c["name"], "soon": c["soon"], "counts": c["counts"],
			"reward": c["reward_text"], "complete": c["complete"], "sources": c["sources"].map(func(x: Dictionary) -> String: return x["id"])})
	return out


## Abre a janela das Coleções na página pedida (0 = primeira).
func bridge_open_collections(page: int = 0) -> Dictionary:
	bottom_bar.open_collections()
	bottom_bar._collections.page = page
	bottom_bar._collections._refresh()
	return bottom_bar._collections.bridge_controls()


## Só no Teste IA: muda as quantidades dos 5 itens de uma coleção, para testar a troca.
func bridge_set_collectibles(id: String, counts: Array) -> Dictionary:
	return sim.execute({"action": "debug_set_collectibles", "id": id, "counts": counts})


## Troca uma coleção completa pelo prêmio, como o botão Trocar.
func bridge_trade_collection(id: String) -> Dictionary:
	var result := sim.execute({"action": "trade_collection", "id": id})
	result["inventory"] = sim.state.get("inventory", {})
	result["resources"] = sim.resources()
	return result


## Só visual, para ver os clientes no Teste IA (lá os negócios enchem na hora e não chamam clientes):
## com on = true, todo negócio ligado à rua faz nascer clientes. Não muda o estado nem o save.
func bridge_show_shoppers(on: bool) -> Dictionary:
	var peds := $CityMap/Pedestrians as Pedestrians
	peds.shop_targets = func() -> Array[Rect2i]:
		var out: Array[Rect2i] = []
		for b: Dictionary in sim.buildings():
			if (on and sim.category(b["id"]) == "business" and sim.has_road(b)) or sim.wants_customers(b):
				out.append(sim.building_rect(b))
		return out
	return peds.debug_state()


## Árvores-obstáculo: quantas há na área liberada e na bloqueada, e as da área liberada ([x, y, tipo]).
func bridge_trees() -> Dictionary:
	var open := []
	for t: Array in sim.trees():
		if not city_map.is_locked(Vector2i(t[0], t[1])):
			open.append(t)
	return {"count": city_map.tree_count(), "total": sim.trees().size(), "open": open}


## Remove a árvore do lote x,y como o clique faria (gasta Energia e dá XP).
func bridge_clear_tree(x: int, y: int) -> Dictionary:
	var result := sim.execute({"action": "clear_tree", "cell": [x, y]})
	result["resources"] = sim.resources()
	return result


## Expansões: seções liberadas, as que dá para comprar agora, o preço da próxima e o lado da seção.
func bridge_expansions() -> Dictionary:
	var buyable := []
	for s in sim.buyable_sectors():
		buyable.append([s.x, s.y])
	var r := sim.start_rect()
	return {"start_area": [r.position.x, r.position.y, r.size.x, r.size.y], "unlocked": sim.unlocked_sectors(), "buyable": buyable, "price": sim.expansion_price(), "permits_needed": sim.expansion_permits(), "permits": sim.item_count("permit"), "sector_size": sim.sector_size()}


## Compra a expansão da seção sx,sy sem a confirmação (para testar).
func bridge_buy_expansion(sx: int, sy: int) -> Dictionary:
	var result := sim.execute({"action": "buy_expansion", "sector": [sx, sy]})
	result["gold"] = sim.resources().get("gold", 0)
	return result


## Situação de cada construção com coleta, plantação ou abastecimento: [{id, cell, icon, action, text}].
func bridge_status() -> Array:
	var out := []
	for b: Dictionary in sim.buildings():
		var s := sim.building_status(b)
		if s["action"] != "" or s["text"] != "":
			out.append({"id": b["id"], "cell": b["cell"], "icon": s["icon"], "action": s["action"], "text": s["text"]})
	return out


## Clica na construção do lote x,y como o jogador (começa a barrinha de 3 segundos).
func bridge_click_building(x: int, y: int) -> Dictionary:
	var used := _click_building(Vector2i(x, y))
	return {"used": used, "jobs": _jobs.size()}


## Como o jogo foi aberto: modo do menu, se é o Teste IA e o arquivo do save.
func bridge_session() -> Dictionary:
	return {"mode": GameSession.resolved_mode(), "test_mode": sim.test_mode, "save_path": sim.save_path}


## Teste IA: recomeça o save da IA do zero (cidade inicial e árvores). Recusa fora do Teste IA.
func bridge_reset_test() -> bool:
	if not sim.test_mode:
		return false
	sim.new_game()
	sim.execute({"action": "spawn_trees", "trees": city_map.generate_trees()})
	_sync_map()
	_update_hud()
	return true


## Adianta o relógio do jogo em segundos (testar cronômetros, recarga e plantações).
func bridge_skip_time(seconds: int) -> Dictionary:
	sim.debug_time_offset += seconds
	_on_clock()
	return sim.resources()


## Missões na tela: [{id, state, ready, tasks}].
func bridge_missions() -> Array:
	return sim.visible_missions().map(func(m: Dictionary) -> Dictionary: return {"id": m["id"], "title": m["title"], "state": m["state"], "ready": m["ready"], "tasks": m["tasks"]})


## Abre a janela da missão (como clicar no ícone).
func bridge_open_mission(id: String) -> bool:
	mission_bar.open_mission(id)
	return true


## Aceita (what = "accept") ou recebe o prêmio ("claim") de uma missão sem a janela.
func bridge_mission(id: String, what: String) -> Dictionary:
	return sim.execute({"action": "accept_mission" if what == "accept" else "claim_mission", "id": id})
