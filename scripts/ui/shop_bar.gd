class_name ShopBar
extends Control
## Barra da loja (docs/design/interface.md): ocupa o lugar da barra de vizinhos.
## Em cima, as abas só com ícones, sem divisões; embaixo, o nome da aba e os cartões das construções.
## As abas e construções vêm de data/shop.json.

signal close_requested
signal item_chosen(item: Dictionary)

const SHOP_DATA := "res://data/shop.json"
## Quanto os ícones das abas sobem acima da barra.
const TAB_RISE := 34.0
const TAB_SIZE := Vector2(80, 66)
const PAGE_BUTTON := Vector2(40, 44)

var panel_height := 142.0
## Preço da próxima expansão (muda a cada compra), mostrado no cartão da aba Expansões.
var expansion_price := 0
## Habilitações que a próxima expansão pede (data/expansions.json, permits).
var expansion_permits := 0
## Modo Teste IA: nada fica bloqueado na loja.
var free := false
var player_level := 0:
	set(value):
		player_level = value
		_refresh_cards()
## Itens liberados por missões: aparecem sem cadeado, mesmo antes do nível ou com "Uma meta".
var unlocked: Array = []

var _tabs_data: Array = []
var _current := 0
var _page := 0
var _tab_buttons: Array[Button] = []
var _title: Label
var _cards_box: HBoxContainer
var _prev: IconButton
var _next: IconButton
var _controls: Dictionary = {}


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(SHOP_DATA))
	_tabs_data = data.get("tabs", []) if data is Dictionary else []
	_build()
	select_tab(0)


func _build() -> void:
	var panel := Panel.new()
	panel.name = "ShopPanel"
	panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	panel.offset_top = TAB_RISE
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var bg := HudStyle.box(HudStyle.NAVY, 0)
	bg.corner_radius_top_left = 22
	bg.corner_radius_top_right = 22
	bg.border_width_top = 5
	bg.border_color = HudStyle.YELLOW
	panel.add_theme_stylebox_override("panel", bg)
	add_child(panel)

	# Faixa clara atrás dos cartões.
	var shelf := Panel.new()
	shelf.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shelf.set_anchors_preset(Control.PRESET_FULL_RECT)
	shelf.offset_left = 70
	shelf.offset_right = -70
	shelf.offset_top = TAB_RISE + 50
	shelf.offset_bottom = -6
	shelf.add_theme_stylebox_override("panel", HudStyle.box(Color(1, 1, 1, 0.08), 14))
	add_child(shelf)

	var tabs := HBoxContainer.new()
	tabs.name = "Tabs"
	tabs.add_theme_constant_override("separation", 14)
	tabs.anchor_left = 0.5
	tabs.anchor_right = 0.5
	tabs.grow_horizontal = Control.GROW_DIRECTION_BOTH
	tabs.offset_top = 0
	add_child(tabs)
	for i in _tabs_data.size():
		var tab := ShopTab.new()
		tab.art = String(_tabs_data[i].get("art", ""))
		tab.tooltip_text = String(_tabs_data[i].get("name", ""))
		tab.custom_minimum_size = TAB_SIZE
		tab.pressed.connect(select_tab.bind(i))
		tabs.add_child(tab)
		_tab_buttons.append(tab)
		_controls["tab_%d" % i] = tab

	_title = HudStyle.outlined_label("", 18, Color("80deea"))
	_title.anchor_right = 1.0
	_title.offset_top = TAB_RISE + 27
	_title.offset_bottom = TAB_RISE + 49
	_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(_title)

	var close := IconButton.new(IconButton.Glyph.CLOSE)
	close.name = "CloseShop"
	close.tooltip_text = "Fechar a loja"
	HudStyle.style_button(close, Color("e53935"), Color("ef5350"), Color("c62828"), 10)
	close.anchor_left = 1.0
	close.anchor_right = 1.0
	close.offset_left = -14 - 44
	close.offset_right = -14
	close.offset_top = TAB_RISE + 12
	close.offset_bottom = TAB_RISE + 12 + 40
	close.pressed.connect(func() -> void: close_requested.emit())
	add_child(close)
	_controls["close"] = close

	# As setas ficam presas às bordas da barra (fora de contêiner), para a da direita nunca ser empurrada para fora.
	var top := TAB_RISE + 53
	_prev = _page_button(IconButton.Glyph.PREV, -1)
	_prev.anchor_left = 0.0
	_prev.anchor_right = 0.0
	_prev.anchor_top = 0.0
	_prev.anchor_bottom = 0.0
	_prev.offset_left = 14
	_prev.offset_right = 14 + PAGE_BUTTON.x
	# Centrada na altura dos cartões.
	_prev.offset_top = top + (ShopCard.CARD_SIZE.y - PAGE_BUTTON.y) * 0.5
	_prev.offset_bottom = _prev.offset_top + PAGE_BUTTON.y
	add_child(_prev)
	_next = _page_button(IconButton.Glyph.NEXT, 1)
	_next.anchor_left = 1.0
	_next.anchor_right = 1.0
	_next.anchor_top = 0.0
	_next.anchor_bottom = 0.0
	_next.offset_left = -14 - PAGE_BUTTON.x
	_next.offset_right = -14
	# Centrada na altura dos cartões.
	_next.offset_top = top + (ShopCard.CARD_SIZE.y - PAGE_BUTTON.y) * 0.5
	_next.offset_bottom = _next.offset_top + PAGE_BUTTON.y
	add_child(_next)
	_cards_box = HBoxContainer.new()
	_cards_box.set_anchors_preset(Control.PRESET_FULL_RECT)
	_cards_box.offset_left = 14 + PAGE_BUTTON.x + 10
	_cards_box.offset_right = -14 - PAGE_BUTTON.x - 10
	_cards_box.offset_top = top
	_cards_box.offset_bottom = -4
	_cards_box.add_theme_constant_override("separation", 12)
	_cards_box.alignment = BoxContainer.ALIGNMENT_BEGIN
	add_child(_cards_box)
	_controls["page_prev"] = _prev
	_controls["page_next"] = _next
	resized.connect(_refresh_cards)


func _page_button(glyph: IconButton.Glyph, delta: int) -> IconButton:
	var b := IconButton.new(glyph)
	b.custom_minimum_size = PAGE_BUTTON
	HudStyle.style_button(b, Color("90a4ae"), Color("b0bec5"), Color("78909c"), 10)
	b.pressed.connect(func() -> void:
		_page += delta
		_refresh_cards())
	return b


func select_tab(index: int) -> void:
	if _tabs_data.is_empty():
		return
	_current = clampi(index, 0, _tabs_data.size() - 1)
	_page = 0
	for i in _tab_buttons.size():
		(_tab_buttons[i] as ShopTab).selected = i == _current
	_title.text = String(_tabs_data[_current].get("name", "")).to_upper()
	_refresh_cards()


func select_tab_id(tab_id: String) -> void:
	for i in _tabs_data.size():
		if String(_tabs_data[i].get("id", "")) == tab_id:
			select_tab(i)
			return


func current_tab() -> int:
	return _current


func _cards_per_page() -> int:
	# Largura entre as duas setas.
	var width := size.x - 28 - 2 * PAGE_BUTTON.x - 20
	return maxi(1, int((width + 12) / (ShopCard.CARD_SIZE.x + 12)))


func _refresh_cards() -> void:
	if _cards_box == null or _tabs_data.is_empty():
		return
	for child in _cards_box.get_children():
		# Tira da caixa na hora: com só queue_free os cartões velhos ainda ocupam espaço e empurram a seta da direita para fora.
		_cards_box.remove_child(child)
		child.queue_free()
	for key: String in _controls.keys():
		if key.begins_with("card_"):
			_controls.erase(key)
	# Construções únicas (ex.: Sua casa) já vêm no mapa e não são vendidas.
	var items: Array = _tabs_data[_current].get("items", []).filter(
		func(it: Dictionary) -> bool: return not it.get("unique", false))
	var per_page := _cards_per_page()
	var pages := maxi(1, ceili(float(items.size()) / per_page))
	_page = clampi(_page, 0, pages - 1)
	_prev.disabled = _page == 0
	_next.disabled = _page >= pages - 1
	if items.is_empty():
		var empty := Label.new()
		empty.text = "Em breve: as construções desta aba ainda serão definidas."
		empty.add_theme_font_size_override("font_size", 16)
		empty.add_theme_color_override("font_color", Color(1, 1, 1, 0.75))
		empty.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		empty.size_flags_vertical = Control.SIZE_EXPAND_FILL
		_cards_box.add_child(empty)
		return
	for i in range(_page * per_page, mini(items.size(), (_page + 1) * per_page)):
		var item: Dictionary = items[i]
		if item.get("expansion", false):
			item = item.duplicate()
			item["price"] = expansion_price
			if expansion_permits > 0:
				item["note"] = "Requer %d Habilitaç%s" % [expansion_permits, "ão" if expansion_permits == 1 else "ões"]
		var card := ShopCard.new()
		var level := int(item.get("level", 1))
		var lock: String = str(item.get("lock", "")) if player_level >= level else "Nível %d" % level
		if free or String(item.get("id", "")) in unlocked:
			lock = ""
		card.setup(item, lock)
		card.pressed.connect(_on_card_pressed.bind(card))
		_cards_box.add_child(card)
		_controls["card_%s" % item.get("id", i)] = card


func _on_card_pressed(card: ShopCard) -> void:
	item_chosen.emit(card.item if card.locked_text == "" else {"locked": card.locked_text, "name": card.item.get("name", "")})


func bridge_controls() -> Dictionary:
	var out := {}
	for key: String in _controls:
		var c: Control = _controls[key]
		if is_instance_valid(c) and c.is_visible_in_tree() and not c.is_queued_for_deletion():
			var r := c.get_global_rect()
			out[key] = [r.get_center().x, r.get_center().y]
	out["shop_tab"] = _current
	return out


## Ícone de uma aba da loja: sem fundo; a aba escolhida fica maior, sobre um disco claro.
class ShopTab:
	extends Button

	var art := ""
	var selected := false:
		set(value):
			selected = value
			queue_redraw()

	func _init() -> void:
		flat = true
		focus_mode = Control.FOCUS_NONE
		mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

	func _draw() -> void:
		var c := Vector2(size.x * 0.5, size.y * 0.5)
		var k := 1.7 if selected else (1.5 if is_hovered() else 1.35)
		if selected:
			draw_circle(c + Vector2(0, 3), 33.0, Color(0, 0, 0, 0.25))
			draw_circle(c, 33.0, HudStyle.YELLOW)
			draw_circle(c, 30.0, HudStyle.CREAM)
		draw_set_transform(c + Vector2(0, -2 if selected else 0), 0.0, Vector2.ONE * k)
		BuildingArt.draw(self, art)
		draw_set_transform(Vector2.ZERO)
