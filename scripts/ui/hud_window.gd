class_name HudWindow
extends Control
## Janela do HUD (Loja, Baú...): escurece o fundo, tem título, abas e botão de fechar.
## Cada página é {"tab": "Nome da aba", "subtitle": "Chamada", "body": "Texto"}.

signal closed

const WINDOW_SIZE := Vector2(760, 440)

var tabs: TabContainer


func _init(title: String, pages: Array) -> void:
	name = "HudWindow"
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(_on_dim_input)
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = WINDOW_SIZE
	var frame := HudStyle.box(HudStyle.NAVY, 18, 3)
	frame.set_content_margin_all(16)
	panel.add_theme_stylebox_override("panel", frame)
	center.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	panel.add_child(column)

	var header := HBoxContainer.new()
	column.add_child(header)
	var heading := HudStyle.outlined_label(title.to_upper(), 30, HudStyle.YELLOW)
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	header.add_child(heading)
	var close := IconButton.new(IconButton.Glyph.CLOSE)
	close.name = "Close"
	close.custom_minimum_size = Vector2(40, 40)
	HudStyle.style_button(close, Color("e53935"), Color("ef5350"), Color("c62828"), 10)
	close.pressed.connect(close_window)
	header.add_child(close)

	tabs = TabContainer.new()
	tabs.size_flags_vertical = Control.SIZE_EXPAND_FILL
	tabs.add_theme_font_size_override("font_size", 16)
	tabs.add_theme_stylebox_override("panel", HudStyle.box(HudStyle.CREAM, 12))
	tabs.add_theme_stylebox_override("tab_selected", HudStyle.box(HudStyle.CREAM, 8))
	tabs.add_theme_stylebox_override("tab_unselected", HudStyle.box(HudStyle.NAVY_LIGHT, 8))
	tabs.add_theme_stylebox_override("tab_hovered", HudStyle.box(HudStyle.TEAL, 8))
	tabs.add_theme_color_override("font_selected_color", HudStyle.INK)
	tabs.add_theme_color_override("font_unselected_color", Color.WHITE)
	tabs.add_theme_color_override("font_hovered_color", Color.WHITE)
	column.add_child(tabs)
	for page: Dictionary in pages:
		tabs.add_child(_make_page(page))


func _make_page(page: Dictionary) -> Control:
	var box := VBoxContainer.new()
	box.name = String(page.get("tab", "Aba"))
	box.add_theme_constant_override("separation", 12)
	var subtitle := Label.new()
	subtitle.text = String(page.get("subtitle", ""))
	subtitle.add_theme_font_size_override("font_size", 22)
	subtitle.add_theme_color_override("font_color", HudStyle.TEAL.darkened(0.2))
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(subtitle)
	var body := Label.new()
	body.text = String(page.get("body", ""))
	body.add_theme_font_size_override("font_size", 16)
	body.add_theme_color_override("font_color", HudStyle.INK)
	body.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	box.add_child(body)
	return box


func close_window() -> void:
	closed.emit()
	queue_free()


func _on_dim_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		close_window()
