class_name MissionWindow
extends Control
## Janela da missão (docs/design/missoes-e-progressao.md): título, personagem e história, tarefas com contador,
## dica e o botão Aceitar (missão nova) ou Fechar. Como no MegaCity e no CityVille, o prêmio não aparece aqui:
## só na tela de conclusão (a mesma janela com reward preenchido), quando o jogador recebe.

signal action(id: String, what: String)

var mission_id := ""
var _tasks_box: VBoxContainer
var _button: Button
var _title: Label
var _story: Label
var _hint: Label
var _who: Label
var _reward_box: VBoxContainer
var _reward: Dictionary = {}


func _init(view: Dictionary, line: Dictionary, reward: Dictionary = {}) -> void:
	mission_id = String(view["id"])
	_reward = reward
	name = "MissionWindow"
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(func(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			action.emit(mission_id, "close"))
	add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(640, 0)
	var frame := HudStyle.box(Color("d6ecf7"), 18, 4, Color.WHITE)
	frame.set_content_margin_all(18)
	panel.add_theme_stylebox_override("panel", frame)
	center.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 10)
	panel.add_child(col)

	var header := HBoxContainer.new()
	col.add_child(header)
	_who = Label.new()
	_who.add_theme_font_size_override("font_size", 15)
	_who.add_theme_color_override("font_color", Color(String(line.get("color", "23324a"))).darkened(0.2))
	_who.text = "%s · %s" % [line.get("name", ""), line.get("character", "")]
	_who.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(_who)
	var close := IconButton.new(IconButton.Glyph.CLOSE)
	close.custom_minimum_size = Vector2(38, 38)
	HudStyle.style_button(close, Color("e53935"), Color("ef5350"), Color("c62828"), 10)
	close.pressed.connect(func() -> void: action.emit(mission_id, "close"))
	header.add_child(close)

	_story = Label.new()
	_story.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_story.add_theme_font_size_override("font_size", 16)
	_story.add_theme_color_override("font_color", HudStyle.INK)
	var bubble := PanelContainer.new()
	var bubble_box := HudStyle.box(Color.WHITE, 12)
	bubble_box.set_content_margin_all(12)
	bubble.add_theme_stylebox_override("panel", bubble_box)
	bubble.add_child(_story)
	col.add_child(bubble)

	_title = HudStyle.outlined_label("", 30, HudStyle.YELLOW)
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(_title)

	var tasks_panel := PanelContainer.new()
	var tasks_box := HudStyle.box(Color.WHITE, 12)
	tasks_box.set_content_margin_all(12)
	tasks_panel.add_theme_stylebox_override("panel", tasks_box)
	_tasks_box = VBoxContainer.new()
	_tasks_box.add_theme_constant_override("separation", 8)
	tasks_panel.add_child(_tasks_box)
	col.add_child(tasks_panel)

	_hint = Label.new()
	_hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_hint.add_theme_font_size_override("font_size", 14)
	_hint.add_theme_color_override("font_color", HudStyle.INK)
	col.add_child(_hint)
	_reward_box = VBoxContainer.new()
	_reward_box.add_theme_constant_override("separation", 6)
	col.add_child(_reward_box)

	_button = Button.new()
	_button.custom_minimum_size = Vector2(240, 46)
	_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_button.add_theme_font_size_override("font_size", 20)
	HudStyle.style_button(_button, Color("43a047"), Color("66bb6a"), Color("2e7d32"), 12)
	for key in ["font_color", "font_hover_color", "font_pressed_color"]:
		_button.add_theme_color_override(key, Color.WHITE)
	_button.pressed.connect(_on_button)
	col.add_child(_button)
	if _reward.is_empty():
		update_view(view)
	else:
		_show_complete(view)


## Atualiza a janela aberta quando o estado muda (ex.: uma tarefa foi feita).
func update_view(view: Dictionary) -> void:
	if not _reward.is_empty():
		return
	_title.text = String(view["title"]).to_upper()
	_story.text = String(view["story"])
	_hint.text = "DICA: %s" % view["hint"] if String(view["hint"]) != "" else ""
	for child in _tasks_box.get_children():
		_tasks_box.remove_child(child)
		child.queue_free()
	for task: Dictionary in view["tasks"]:
		var row := HBoxContainer.new()
		var text := Label.new()
		text.text = String(task["text"])
		if task.get("future", false):
			text.text += " (em breve)"
		text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		text.add_theme_font_size_override("font_size", 18)
		text.add_theme_color_override("font_color", HudStyle.INK)
		row.add_child(text)
		var count := Label.new()
		var done := int(task["done"]) >= int(task["count"])
		count.text = "FEITO" if done else "%s/%s" % [ResourceBar.format_number(int(task["done"])), ResourceBar.format_number(int(task["count"]))]
		count.add_theme_font_size_override("font_size", 20)
		count.add_theme_color_override("font_color", Color("2e7d32") if done else HudStyle.INK)
		row.add_child(count)
		_tasks_box.add_child(row)
	match String(view["state"]):
		"new":
			_button.text = "Aceitar"
			_button.disabled = false
		"active":
			_button.text = "Concluir" if view["ready"] else "Fechar"
			_button.disabled = false
	_button.set_meta("what", "accept" if view["state"] == "new" else ("claim" if view["ready"] else "close"))


## Tela de conclusão: "Missão concluída!" e a lista do que o jogador ganhou.
func _show_complete(view: Dictionary) -> void:
	_title.text = String(view["title"]).to_upper()
	_story.text = "Missão concluída! Muito obrigado, prefeito."
	_tasks_box.get_parent().visible = false
	_hint.visible = false
	var head := HudStyle.outlined_label("VOCÊ GANHOU", 20, Color.WHITE)
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_reward_box.add_child(head)
	var panel := PanelContainer.new()
	var box := HudStyle.box(Color.WHITE, 12)
	box.set_content_margin_all(12)
	panel.add_theme_stylebox_override("panel", box)
	var list := VBoxContainer.new()
	list.add_theme_constant_override("separation", 6)
	panel.add_child(list)
	for part in reward_parts(_reward):
		var l := Label.new()
		l.text = part
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", 20)
		l.add_theme_color_override("font_color", Color("2e7d32"))
		list.add_child(l)
	_reward_box.add_child(panel)
	_button.text = "OK"
	_button.set_meta("what", "close")


func _on_button() -> void:
	action.emit(mission_id, String(_button.get_meta("what", "close")))


## {gold: 500, xp: 50, energy: 6, unlock: [...], item: "..."} -> "500 de Ouro, 50 XP, +6 Energia, ..."
static func reward_text(reward: Dictionary) -> String:
	return ", ".join(reward_parts(reward))


static func reward_parts(reward: Dictionary) -> Array[String]:
	var parts: Array[String] = []
	if int(reward.get("gold", 0)) > 0:
		parts.append("%s de Ouro" % ResourceBar.format_number(int(reward["gold"])))
	if int(reward.get("xp", 0)) > 0:
		parts.append("%d XP" % int(reward["xp"]))
	if int(reward.get("energy", 0)) > 0:
		parts.append("+%d de Energia" % int(reward["energy"]))
	if not reward.get("unlock", []).is_empty():
		parts.append("libera itens na loja")
	if String(reward.get("item", "")) != "":
		parts.append(String(reward["item"]))
	if int(reward.get("level_up", 0)) > 0:
		parts.append("Subiu para o nível %d!" % int(reward["level_up"]))
	return parts
