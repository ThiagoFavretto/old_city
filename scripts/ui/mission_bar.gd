class_name MissionBar
extends Control
## Ícones das missões na esquerda da tela (docs/design/missoes-e-progressao.md): até 4 na tela,
## o resto no caderno de missões. Clicar abre a janela da missão (Aceitar); numa missão pronta, conclui e mostra
## a tela de conclusão com o prêmio (o prêmio só aparece aí, como no MegaCity e no CityVille).
## Só lê a GameSim e pede as ações accept_mission e claim_mission.

const MAX_ICONS := 4
const ICON_SIZE := 64.0
const TOP := 132.0

signal message(text: String)

var sim: GameSim
var _column: VBoxContainer
var _window: MissionWindow
var _book_menu: PopupMenu
var _book_ids: Array[String] = []


func _init(game_sim: GameSim) -> void:
	sim = game_sim
	name = "MissionBar"
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _ready() -> void:
	_column = VBoxContainer.new()
	_column.position = Vector2(14, TOP)
	_column.add_theme_constant_override("separation", 10)
	_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_column)
	_book_menu = PopupMenu.new()
	_book_menu.add_theme_font_size_override("font_size", 16)
	_book_menu.id_pressed.connect(func(i: int) -> void: open_mission(_book_ids[i]))
	add_child(_book_menu)
	sim.state_changed.connect(refresh)
	refresh()


func refresh() -> void:
	for child in _column.get_children():
		_column.remove_child(child)
		child.queue_free()
	var list := sim.visible_missions()
	for i in mini(list.size(), MAX_ICONS):
		var m: Dictionary = list[i]
		var icon := MissionIcon.new(m, sim.mission_line(m["line"]))
		icon.custom_minimum_size = Vector2(ICON_SIZE, ICON_SIZE)
		icon.pressed.connect(open_mission.bind(String(m["id"])))
		_column.add_child(icon)
	if list.size() > MAX_ICONS:
		# Caderno de missões: a lista de todas as missões abertas.
		var book := MissionIcon.new({"book": true, "count": list.size()}, {})
		book.custom_minimum_size = Vector2(ICON_SIZE, ICON_SIZE)
		book.tooltip_text = "Caderno de missões"
		book.pressed.connect(_open_book.bind(book))
		_column.add_child(book)
	if _window and is_instance_valid(_window):
		_window.update_view(sim.mission_view(_window.mission_id))


func _open_book(anchor: Control) -> void:
	_book_menu.clear()
	_book_ids.clear()
	for m: Dictionary in sim.visible_missions():
		var mark := "  (pronta!)" if m["ready"] else ("  (nova)" if m["state"] == "new" else "")
		_book_menu.add_item("%s: %s%s" % [sim.mission_line(m["line"]).get("name", ""), m["title"], mark], _book_ids.size())
		_book_ids.append(String(m["id"]))
	_book_menu.position = Vector2i(anchor.get_screen_position() + Vector2(ICON_SIZE + 8, 0))
	_book_menu.popup()


func open_mission(id: String) -> void:
	if sim.mission_view(id).get("ready", false):
		_on_window_action(id, "claim")
		return
	_open_window(id, {})


func _open_window(id: String, reward: Dictionary) -> void:
	if _window and is_instance_valid(_window):
		_window.queue_free()
	_window = MissionWindow.new(sim.mission_view(id), sim.mission_line(sim.mission_view(id)["line"]), reward)
	_window.action.connect(_on_window_action)
	add_child(_window)


func _on_window_action(id: String, what: String) -> void:
	match what:
		"accept":
			var r := sim.execute({"action": "accept_mission", "id": id})
			if not r["ok"]:
				message.emit("Não deu para aceitar: %s." % r["error"])
			elif _window and is_instance_valid(_window):
				_window.queue_free()
		"claim":
			var r := sim.execute({"action": "claim_mission", "id": id})
			if r["ok"]:
				var reward: Dictionary = r["reward"].duplicate()
				if int(r.get("level_up", 0)) > 0:
					reward["level_up"] = int(sim.resources()["level"])
				_open_window(id, reward)
			else:
				message.emit("Não deu para receber: %s." % r["error"])
		"close":
			_window.queue_free()


## Ícone redondo de uma missão: cor e desenho da linha, número de tarefas que faltam ou "!" para missão nova,
## e brilho quando está pronta para receber o prêmio.
class MissionIcon:
	extends Button

	var data: Dictionary
	var line: Dictionary
	var _t := 0.0

	func _init(mission: Dictionary, line_data: Dictionary) -> void:
		data = mission
		line = line_data
		flat = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		if not mission.get("book", false):
			tooltip_text = "%s: %s" % [line_data.get("name", ""), mission.get("title", "")]
		set_process(mission.get("ready", false))

	func _process(delta: float) -> void:
		_t += delta
		queue_redraw()

	func _draw() -> void:
		var c := size * 0.5
		var r := minf(size.x, size.y) * 0.5 - 3.0
		if data.get("ready", false):
			draw_circle(c, r + 3.0 + 2.0 * sin(_t * 5.0), Color(1.0, 0.85, 0.2, 0.8))
		var col := Color(String(line.get("color", "6d4c41"))) if not data.get("book", false) else Color("6d4c41")
		draw_circle(c, r, Color.WHITE)
		draw_circle(c, r - 3.0, col)
		var k := r / 28.0
		draw_set_transform(c, 0.0, Vector2(k, k))
		var w := Color.WHITE
		if data.get("book", false):
			draw_rect(Rect2(-12, -14, 24, 28), w)
			for y in [-7, 0, 7]:
				draw_line(Vector2(-7, y), Vector2(7, y), col, 2.0)
		else:
			match String(data.get("line", "")):
				"main":
					draw_line(Vector2(-8, 14), Vector2(-8, -14), w, 3.0)
					draw_colored_polygon(PackedVector2Array([Vector2(-8, -14), Vector2(12, -8), Vector2(-8, -1)]), w)
				"commerce":
					draw_rect(Rect2(-13, -10, 26, 7), w)
					draw_rect(Rect2(-14, -2, 28, 4), Color("ffd54f"))
					draw_rect(Rect2(-13, 3, 26, 7), w)
				"residents":
					draw_circle(Vector2(-7, -6), 5, w)
					draw_circle(Vector2(7, -6), 5, w)
					draw_rect(Rect2(-13, 0, 12, 12), w)
					draw_rect(Rect2(1, 0, 12, 12), w)
				"farm":
					draw_line(Vector2(-10, 12), Vector2(8, -10), w, 3.0)
					draw_colored_polygon(PackedVector2Array([Vector2(4, -14), Vector2(14, -4), Vector2(10, 0), Vector2(0, -10)]), w)
				"works":
					draw_colored_polygon(PackedVector2Array([Vector2(-14, 6), Vector2(-11, -6), Vector2(0, -12), Vector2(11, -6), Vector2(14, 6)]), w)
					draw_rect(Rect2(-16, 6, 32, 4), w)
				"coast":
					draw_line(Vector2(0, -12), Vector2(0, 12), w, 3.0)
					draw_line(Vector2(-7, -7), Vector2(7, -7), w, 3.0)
					draw_arc(Vector2(0, 2), 11, 0.3, PI - 0.3, 12, w, 3.0)
				"services":
					draw_rect(Rect2(-4, -13, 8, 26), w)
					draw_rect(Rect2(-13, -4, 26, 8), w)
		draw_set_transform(Vector2.ZERO)
		# Selo: "!" para missão nova, número de tarefas que faltam, ou quantas missões há no caderno.
		var badge := ""
		if data.get("book", false):
			badge = str(data.get("count", 0))
		elif data.get("state", "") == "new":
			badge = "!"
		elif not data.get("ready", false):
			var left := 0
			for task: Dictionary in data.get("tasks", []):
				if int(task["done"]) < int(task["count"]):
					left += 1
			badge = str(left)
		if badge != "":
			var p := Vector2(size.x - 13, 13)
			draw_circle(p, 11, Color("e53935"))
			var font := get_theme_default_font()
			var fw := font.get_string_size(badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 15).x
			draw_string(font, p + Vector2(-fw * 0.5, 5), badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)
