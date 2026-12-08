class_name BottomBar
extends Control
## Parte de baixo do HUD (docs/design/interface.md): população, configurações,
## carrossel de vizinhos e o menu de construção (mover, baú e loja).
## O que ainda não está definido no design só mostra um aviso "em breve".

const PANEL_HEIGHT := 142.0
const VISIBLE_NEIGHBORS := 5
const NAV_SIZE := Vector2(36, 32)

enum NeighborAction { VISIT, GIFT }
enum EditAction { MOVE, ROTATE, DEMOLISH }
enum ChestAction { MATERIALS, COLLECTIONS }

## Ferramenta escolhida: id da loja (construir), "move", "rotate" ou "demolish" (remover).
signal tool_selected(id: String)
## Comprar um item de inventário da loja (ex.: "permit", a Habilitação).
signal buy_requested(id: String)

@export var sim: GameSim

var _first := 0
var _cards: Array[NeighborCard] = []
var _nav: Dictionary = {}
var _population: ResourcePill
var _neighbor_menu: PopupMenu
var _edit_menu: PopupMenu
var _chest_menu: PopupMenu
var _collections: CollectionWindow
var _add_menu: PopupMenu
var _add_ids: Array[String] = []
var _menu_neighbor := {}
var _window: HudWindow
var _toast: Label
var _toast_tween: Tween
var _controls: Dictionary = {}
var _panel: PanelContainer
var _shop: ShopBar
var _shop_open := false
var _slide: Tween


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_build_panel()
	_build_shop()
	_build_population()
	_build_settings()
	_build_menus()
	_build_toast()
	if sim:
		sim.state_changed.connect(_refresh)
	_refresh()


func _input(event: InputEvent) -> void:
	if not (event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE):
		return
	if _window:
		_window.close_window()
		get_viewport().set_input_as_handled()
	elif _shop_open:
		close_shop()
		get_viewport().set_input_as_handled()


# --- Montagem ---

func _build_panel() -> void:
	var panel := PanelContainer.new()
	_panel = panel
	panel.name = "BottomPanel"
	panel.anchor_left = 0.0
	panel.anchor_right = 1.0
	panel.anchor_top = 1.0
	panel.anchor_bottom = 1.0
	panel.offset_top = -PANEL_HEIGHT
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	var bg := HudStyle.box(HudStyle.NAVY, 0)
	bg.corner_radius_top_left = 22
	bg.corner_radius_top_right = 22
	bg.border_width_top = 5
	bg.border_color = HudStyle.TEAL
	bg.content_margin_left = 14
	bg.content_margin_right = 14
	bg.content_margin_top = 10
	bg.content_margin_bottom = 8
	panel.add_theme_stylebox_override("panel", bg)
	add_child(panel)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.alignment = BoxContainer.ALIGNMENT_BEGIN
	panel.add_child(row)

	row.add_child(_nav_column([
		["prev", IconButton.Glyph.PREV, -1],
		["prev_page", IconButton.Glyph.PREV_PAGE, -VISIBLE_NEIGHBORS],
		["first", IconButton.Glyph.FIRST, -1000],
	]))
	var cards := HBoxContainer.new()
	cards.add_theme_constant_override("separation", 8)
	cards.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_child(cards)
	var add_card := NeighborCard.new()
	add_card.name = "AddNeighbor"
	add_card.setup({})
	add_card.pressed.connect(_on_add_pressed)
	cards.add_child(add_card)
	_controls["add_neighbor"] = add_card
	for i in VISIBLE_NEIGHBORS:
		var card := NeighborCard.new()
		card.name = "Neighbor%d" % i
		card.pressed.connect(_on_card_pressed.bind(i))
		cards.add_child(card)
		_cards.append(card)
		_controls["neighbor_%d" % i] = card
	row.add_child(_nav_column([
		["next", IconButton.Glyph.NEXT, 1],
		["next_page", IconButton.Glyph.NEXT_PAGE, VISIBLE_NEIGHBORS],
		["last", IconButton.Glyph.LAST, 1000],
	]))

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(spacer)
	row.add_child(_build_menu_box())


func _nav_column(buttons: Array) -> VBoxContainer:
	var column := VBoxContainer.new()
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	column.add_theme_constant_override("separation", 4)
	for b: Array in buttons:
		var button := IconButton.new(b[1])
		button.custom_minimum_size = NAV_SIZE
		HudStyle.style_button(button, HudStyle.YELLOW, HudStyle.YELLOW_HOVER, HudStyle.ORANGE, 8)
		button.pressed.connect(_scroll.bind(int(b[2])))
		column.add_child(button)
		_nav[b[0]] = button
		_controls["nav_" + String(b[0])] = button
	return column


## Menu de construção: mover/girar/demolir, baú e loja.
func _build_menu_box() -> PanelContainer:
	var box := PanelContainer.new()
	var bg := HudStyle.box(HudStyle.TEAL.darkened(0.15), 14, 2)
	bg.set_content_margin_all(8)
	box.add_theme_stylebox_override("panel", bg)
	var grid := VBoxContainer.new()
	grid.add_theme_constant_override("separation", 6)
	box.add_child(grid)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 6)
	grid.add_child(top)

	var edit := IconButton.new(IconButton.Glyph.MOVE)
	edit.name = "EditTool"
	edit.has_menu = true
	edit.tooltip_text = "Mover, girar ou demolir construções"
	edit.custom_minimum_size = Vector2(72, 50)
	HudStyle.style_button(edit, HudStyle.CREAM, HudStyle.CREAM_HOVER, HudStyle.CREAM_PRESSED)
	edit.pressed.connect(_on_edit_pressed)
	top.add_child(edit)
	_controls["edit"] = edit

	var chest := IconButton.new(IconButton.Glyph.CHEST)
	chest.name = "Chest"
	chest.tooltip_text = "Baú: materiais e coleções"
	chest.has_menu = true
	chest.custom_minimum_size = Vector2(72, 50)
	HudStyle.style_button(chest, HudStyle.CREAM, HudStyle.CREAM_HOVER, HudStyle.CREAM_PRESSED)
	chest.pressed.connect(func() -> void: _popup_above(_chest_menu, _controls["chest"]))
	top.add_child(chest)
	_controls["chest"] = chest

	var shop := IconButton.new(IconButton.Glyph.SHOP, "LOJA", 22)
	shop.name = "Shop"
	shop.tooltip_text = "Loja de construções"
	shop.custom_minimum_size = Vector2(150, 50)
	shop.alignment = HORIZONTAL_ALIGNMENT_RIGHT
	HudStyle.style_button(shop, HudStyle.YELLOW, HudStyle.YELLOW_HOVER, HudStyle.ORANGE)
	for state in ["normal", "hover", "pressed"]:
		var sb := shop.get_theme_stylebox(state) as StyleBoxFlat
		sb.content_margin_right = 18
	shop.pressed.connect(open_shop)
	grid.add_child(shop)
	_controls["shop"] = shop
	return box


func _build_population() -> void:
	_population = ResourcePill.new()
	_population.name = "Population"
	_population.icon = ResourcePill.Icon.POPULATION
	_population.anchor_top = 1.0
	_population.anchor_bottom = 1.0
	_population.offset_left = 12
	_population.offset_right = 12 + 210
	_population.offset_top = -PANEL_HEIGHT - 60
	_population.offset_bottom = -PANEL_HEIGHT - 2
	_population.tooltip_text = "População atual / limite"
	add_child(_population)
	_controls["population"] = _population


func _build_settings() -> void:
	var gear := IconButton.new(IconButton.Glyph.GEAR)
	gear.name = "Settings"
	gear.tooltip_text = "Configurações"
	HudStyle.style_button(gear, HudStyle.CREAM, HudStyle.CREAM_HOVER, HudStyle.CREAM_PRESSED)
	gear.anchor_left = 1.0
	gear.anchor_right = 1.0
	gear.anchor_top = 1.0
	gear.anchor_bottom = 1.0
	gear.offset_left = -12 - 50
	gear.offset_right = -12
	gear.offset_top = -PANEL_HEIGHT - 8 - 50
	gear.offset_bottom = -PANEL_HEIGHT - 8
	gear.pressed.connect(_toast_soon.bind("Configurações: em breve."))
	add_child(gear)
	_controls["settings"] = gear


func _build_menus() -> void:
	_neighbor_menu = PopupMenu.new()
	_neighbor_menu.add_item("Visitar", NeighborAction.VISIT)
	_neighbor_menu.add_item("Presentear", NeighborAction.GIFT)
	_neighbor_menu.add_theme_font_size_override("font_size", 16)
	_neighbor_menu.id_pressed.connect(_on_neighbor_action)
	add_child(_neighbor_menu)

	_add_menu = PopupMenu.new()
	_add_menu.add_theme_font_size_override("font_size", 16)
	_add_menu.id_pressed.connect(_on_add_chosen)
	add_child(_add_menu)

	_edit_menu = PopupMenu.new()
	_edit_menu.add_item("Mover", EditAction.MOVE)
	_edit_menu.add_item("Girar", EditAction.ROTATE)
	_edit_menu.add_item("Remover", EditAction.DEMOLISH)
	_edit_menu.add_theme_font_size_override("font_size", 16)
	_edit_menu.id_pressed.connect(_on_edit_action)
	add_child(_edit_menu)

	_chest_menu = PopupMenu.new()
	_chest_menu.add_item("Materiais", ChestAction.MATERIALS)
	_chest_menu.add_item("Coleções", ChestAction.COLLECTIONS)
	_chest_menu.add_theme_font_size_override("font_size", 16)
	_chest_menu.id_pressed.connect(func(id: int) -> void:
		if id == ChestAction.COLLECTIONS:
			open_collections()
		else:
			open_chest())
	add_child(_chest_menu)


func _build_toast() -> void:
	_toast = HudStyle.outlined_label("", 20)
	_toast.name = "Toast"
	_toast.anchor_left = 0.0
	_toast.anchor_right = 1.0
	_toast.anchor_top = 1.0
	_toast.anchor_bottom = 1.0
	_toast.offset_top = -PANEL_HEIGHT - 110
	_toast.offset_bottom = -PANEL_HEIGHT - 76
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_toast.modulate.a = 0.0
	add_child(_toast)


# --- Atualização ---

func _refresh() -> void:
	if not sim:
		return
	var pop := sim.population()
	_population.text = "Pop.: %s/%s" % [ResourceBar.format_number(pop["current"]), ResourceBar.format_number(pop["max"])]
	_population.fill = float(pop["current"]) / pop["max"] if pop["max"] > 0 else 0.0
	var list := sim.neighbors()
	_first = clampi(_first, 0, maxi(0, list.size() - VISIBLE_NEIGHBORS))
	for i in _cards.size():
		var idx := _first + i
		_cards[i].visible = idx < list.size()
		if idx < list.size():
			_cards[i].setup(list[idx])
	var can_back := _first > 0
	var can_forward := _first + VISIBLE_NEIGHBORS < list.size()
	for key in ["prev", "prev_page", "first"]:
		(_nav[key] as Button).disabled = not can_back
	for key in ["next", "next_page", "last"]:
		(_nav[key] as Button).disabled = not can_forward


func _scroll(delta: int) -> void:
	_first += delta
	_refresh()


# --- Vizinhos ---

func _on_card_pressed(slot: int) -> void:
	var list := sim.neighbors()
	var idx := _first + slot
	if idx >= list.size():
		return
	_menu_neighbor = list[idx]
	_popup_above(_neighbor_menu, _cards[slot])


func _on_neighbor_action(id: int) -> void:
	var who := String(_menu_neighbor.get("name", ""))
	match id:
		NeighborAction.VISIT:
			_toast_soon("Visitar %s: em breve." % who)
		NeighborAction.GIFT:
			_toast_soon("Presentear %s: em breve." % who)


## "Adicionar vizinho": lista os bots removidos para trazer de volta.
## Na fase online, também vai convidar amigos da Steam.
func _on_add_pressed() -> void:
	var bots := sim.available_bots()
	if bots.is_empty():
		_toast_soon("Todos os vizinhos já estão na lista. Amigos da Steam chegam na fase online.")
		return
	_add_menu.clear()
	_add_ids.clear()
	for bot: Dictionary in bots:
		_add_menu.add_item("Adicionar %s" % bot["name"], _add_ids.size())
		_add_ids.append(String(bot["id"]))
	_popup_above(_add_menu, _controls["add_neighbor"])


func _on_add_chosen(index: int) -> void:
	var result := sim.execute({"action": "add_neighbor", "id": _add_ids[index]})
	if result["ok"]:
		var list := sim.neighbors()
		_toast_soon("%s voltou para a sua lista de vizinhos." % list[list.size() - 1]["name"])
		_first = maxi(0, list.size() - VISIBLE_NEIGHBORS)
		_refresh()


func _popup_above(menu: PopupMenu, anchor: Control) -> void:
	menu.reset_size()
	var at := anchor.get_screen_position() + Vector2(0, -menu.get_contents_minimum_size().y - 6)
	menu.popup(Rect2i(Vector2i(at), Vector2i(int(anchor.size.x) + 60, 0)))


# --- Menu de construção ---

func _on_edit_pressed() -> void:
	_popup_above(_edit_menu, _controls["edit"])


func _on_edit_action(id: int) -> void:
	match id:
		EditAction.MOVE:
			tool_selected.emit("move")
		EditAction.DEMOLISH:
			tool_selected.emit("demolish")
		EditAction.ROTATE:
			tool_selected.emit("rotate")


## Loja: a barra de vizinhos desce e a barra da loja sobe no mesmo lugar.
func open_shop() -> void:
	if _shop_open:
		return
	_shop_open = true
	if sim:
		_shop.expansion_price = sim.expansion_price()
		_shop.expansion_permits = sim.expansion_permits()
	if sim:
		_shop.unlocked = sim.unlocked_items()
		_shop.free = sim.test_mode
	_shop.player_level = int(sim.resources().get("level", 0)) if sim else 0
	_slide_bars(_panel, _shop)


## Abre a loja numa aba (ex.: "farming" ao clicar num terreno arado vazio).
func open_shop_tab(tab_id: String) -> void:
	open_shop()
	_shop.select_tab_id(tab_id)


## Verdadeiro enquanto as barras estão trocando de lugar (o mapa ignora cliques).
func is_sliding() -> bool:
	return _slide != null and _slide.is_running()


func close_shop() -> void:
	if not _shop_open:
		return
	_shop_open = false
	_slide_bars(_shop, _panel)


## Desce a barra que sai e depois sobe a barra que entra.
func _slide_bars(outgoing: Control, incoming: Control) -> void:
	if _slide:
		_slide.kill()
	var out_h := outgoing.offset_bottom - outgoing.offset_top
	var in_h := incoming.offset_bottom - incoming.offset_top
	_set_bar_y(in_h + 8.0, incoming, in_h)
	incoming.visible = true
	_slide = create_tween()
	_slide.set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_CUBIC)
	_slide.tween_method(_set_bar_y.bind(outgoing, out_h), 0.0, out_h + 8.0, 0.18)
	_slide.tween_callback(func() -> void: outgoing.visible = false)
	_slide.set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	_slide.tween_method(_set_bar_y.bind(incoming, in_h), in_h + 8.0, 0.0, 0.28)


## Coloca uma barra presa embaixo, deslocada para baixo em drop pixels.
func _set_bar_y(drop: float, bar: Control, height: float) -> void:
	bar.offset_top = -height + drop
	bar.offset_bottom = drop


func _build_shop() -> void:
	_shop = ShopBar.new()
	_shop.name = "ShopBar"
	_shop.anchor_left = 0.0
	_shop.anchor_right = 1.0
	_shop.anchor_top = 1.0
	_shop.anchor_bottom = 1.0
	_shop.panel_height = PANEL_HEIGHT
	var h := PANEL_HEIGHT + ShopBar.TAB_RISE
	_set_bar_y(h + 8.0, _shop, h)
	_shop.visible = false
	_shop.close_requested.connect(close_shop)
	_shop.item_chosen.connect(_on_shop_item)
	add_child(_shop)


func _on_shop_item(item: Dictionary) -> void:
	if item.get("locked", "") == ShopCard.SOON_TEXT:
		_toast_soon("%s: chega em breve." % item.get("name", ""))
	elif item.has("locked"):
		_toast_soon("%s: necessário %s." % [item.get("name", ""), String(item["locked"]).to_lower()])
	elif item.get("expansion", false):
		close_shop()
		tool_selected.emit("expand")
	elif item.get("consumable", false):
		buy_requested.emit(String(item["id"]))
	elif item.get("boat", false):
		_toast_soon("%s: pescar numa boia chega em breve." % item.get("name", ""))
	elif item.get("seed", false):
		close_shop()
		tool_selected.emit("seed:" + String(item["id"]))
	elif item.get("paint", false):
		close_shop()
		tool_selected.emit(String(item["id"]))
	else:
		_toast_soon("Construir %s: em breve." % item.get("name", ""))


## Baú, opção Materiais: os itens guardados no inventário (Habilitações, Cafezinhos e materiais).
func open_chest() -> void:
	var lines: Array[String] = []
	for id: String in ["permit", "coffee", "microphone", "ink_pen", "light_bulb", "bronze_plaque", "medieval_tower"]:
		var n := sim.item_count(id) if sim else 0
		if n > 0:
			lines.append("%s: %d" % [sim.item_name(id, 2), n])
	var body := "\n".join(lines) if not lines.is_empty() else "Nenhum item ainda."
	body += "\n\nMateriais, Habilitações e Cafezinhos vêm das Coleções (Baú > Coleções)."
	_open_window("Baú", [{"tab": "Materiais", "subtitle": "Itens guardados", "body": body}])


## Baú, opção Coleções: a janela com 2 coleções por página.
func open_collections() -> void:
	if _window:
		_window.close_window()
	if _collections:
		_collections.close_window()
	_collections = CollectionWindow.new(sim)
	_collections.closed.connect(func() -> void: _collections = null)
	_collections.message.connect(toast)
	add_child(_collections)
	# O aviso de "Coleção trocada" aparece por cima da janela.
	move_child(_toast, -1)


func _open_window(title: String, pages: Array) -> void:
	if _window:
		_window.close_window()
	_window = HudWindow.new(title, pages)
	_window.closed.connect(func() -> void: _window = null)
	add_child(_window)


## Aviso rápido acima da barra de baixo (ex.: "Sem Energia").
func toast(message: String) -> void:
	_toast_soon(message)


func _toast_soon(message: String) -> void:
	_toast.text = message
	if _toast_tween:
		_toast_tween.kill()
	_toast.modulate.a = 1.0
	_toast_tween = create_tween()
	_toast_tween.tween_interval(2.2)
	_toast_tween.tween_property(_toast, "modulate:a", 0.0, 0.6)


# --- Ponte de depuração da IA ---

## Centro na tela de cada controle do HUD de baixo, para a IA clicar.
func bridge_controls() -> Dictionary:
	var out := {}
	for key: String in _controls:
		var c: Control = _controls[key]
		if c.is_visible_in_tree():
			var r := c.get_global_rect()
			out[key] = [r.get_center().x, r.get_center().y]
	out["window_open"] = _window != null
	out["shop_open"] = _shop_open
	if _shop_open:
		out.merge(_shop.bridge_controls())
	if _window:
		out["window_tabs"] = _window.tabs.get_child_count()
	out["collections_open"] = _collections != null
	if _collections:
		out["collections"] = _collections.bridge_controls()
	return out
