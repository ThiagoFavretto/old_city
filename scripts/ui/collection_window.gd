class_name CollectionWindow
extends Control
## Janela das Coleções (docs/design/colecoes.md), aberta pelo Baú.
## Duas coleções por página. Em cada uma: à esquerda um carrossel das construções onde os itens caem,
## no meio os 5 itens com a quantidade e à direita o prêmio com o botão Trocar.
## Setas roxas nas laterais passam as páginas e ficam cinza no começo e no fim.

signal closed
## Aviso para a barra de baixo (ex.: "Coleção trocada: +2 Energias").
signal message(text: String)

const WINDOW_SIZE := Vector2(900, 470)
const PER_PAGE := 2
const PURPLE := Color("8e7cc3")
const PURPLE_HOVER := Color("a594d6")
const GRAY := Color("b0b0b0")
const FRAME := Color("2bb3c0")
const TITLE := Color("ff8a1f")
const TILE := Color("dff1f5")
const PRIZE := Color("ffe9a8")
const GREEN := Color("2e9e44")

var sim: GameSim
var page := 0
var _rows: VBoxContainer
var _prev: Button
var _next: Button
var _page_label: Label
## Construção mostrada no carrossel de cada coleção: id -> índice.
var _carousel: Dictionary = {}
## Botões de cada linha para a ponte: {"trade_<id>": Button, ...}.
var _buttons: Dictionary = {}


func _init(game: GameSim) -> void:
	sim = game
	name = "CollectionWindow"
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.45)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.gui_input.connect(func(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			close_window())
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = WINDOW_SIZE
	var frame := HudStyle.box(FRAME, 18, 4, Color("1d7f8a"))
	frame.set_content_margin_all(12)
	panel.add_theme_stylebox_override("panel", frame)
	center.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8)
	panel.add_child(column)

	var header := HBoxContainer.new()
	column.add_child(header)
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(40, 0)
	header.add_child(spacer)
	var heading := HudStyle.outlined_label("COLEÇÕES", 34, TITLE)
	heading.add_theme_color_override("font_outline_color", Color.WHITE)
	heading.add_theme_constant_override("outline_size", 10)
	heading.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	header.add_child(heading)
	var close := IconButton.new(IconButton.Glyph.CLOSE)
	close.name = "Close"
	close.custom_minimum_size = Vector2(40, 40)
	HudStyle.style_button(close, Color("e53935"), Color("ef5350"), Color("c62828"), 10)
	close.pressed.connect(close_window)
	header.add_child(close)
	_buttons["close"] = close

	var body := HBoxContainer.new()
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 6)
	column.add_child(body)
	_prev = _page_arrow(IconButton.Glyph.PREV, -1)
	body.add_child(_prev)
	var sheet := PanelContainer.new()
	sheet.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var sheet_box := HudStyle.box(Color("f7fbfc"), 12)
	sheet_box.set_content_margin_all(10)
	sheet.add_theme_stylebox_override("panel", sheet_box)
	body.add_child(sheet)
	_rows = VBoxContainer.new()
	_rows.add_theme_constant_override("separation", 14)
	sheet.add_child(_rows)
	_next = _page_arrow(IconButton.Glyph.NEXT, 1)
	body.add_child(_next)

	_page_label = Label.new()
	_page_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_page_label.add_theme_font_size_override("font_size", 14)
	_page_label.add_theme_color_override("font_color", Color.WHITE)
	column.add_child(_page_label)
	_refresh()


func _page_arrow(glyph: IconButton.Glyph, step: int) -> Button:
	var arrow := IconButton.new(glyph)
	arrow.custom_minimum_size = Vector2(34, 60)
	arrow.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	arrow.pressed.connect(func() -> void: turn_page(step))
	_buttons["page_prev" if step < 0 else "page_next"] = arrow
	return arrow


func page_count() -> int:
	return ceili(sim.collections_view().size() / float(PER_PAGE))


func turn_page(step: int) -> void:
	var target := clampi(page + step, 0, page_count() - 1)
	if target != page:
		page = target
		_refresh()


func close_window() -> void:
	closed.emit()
	queue_free()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		close_window()
		get_viewport().set_input_as_handled()


func _refresh() -> void:
	for child in _rows.get_children():
		child.queue_free()
	for key: String in _buttons.keys():
		if key.begins_with("trade_"):
			_buttons.erase(key)
	var all := sim.collections_view()
	page = clampi(page, 0, maxi(0, page_count() - 1))
	for k in PER_PAGE:
		var i := page * PER_PAGE + k
		if i < all.size():
			_rows.add_child(_make_row(all[i]))
	# Setas roxas; cinza (e sem clique) quando chegou ao começo ou ao fim.
	_style_arrow(_prev, page > 0)
	_style_arrow(_next, page < page_count() - 1)
	_page_label.text = "Página %d de %d" % [page + 1, page_count()]


func _style_arrow(arrow: Button, active: bool) -> void:
	arrow.disabled = not active
	if active:
		HudStyle.style_button(arrow, PURPLE, PURPLE_HOVER, PURPLE.darkened(0.2), 10)
	else:
		HudStyle.style_button(arrow, GRAY, GRAY, GRAY, 10)
		arrow.add_theme_stylebox_override("disabled", HudStyle.box(GRAY, 10, 2, Color(1, 1, 1, 0.9)))


# --- Uma coleção ---

func _make_row(c: Dictionary) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.add_child(_make_carousel(c))

	var middle := VBoxContainer.new()
	middle.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	middle.add_theme_constant_override("separation", 4)
	var title := Label.new()
	title.text = String(c["name"]).to_upper()
	title.add_theme_font_size_override("font_size", 17)
	title.add_theme_color_override("font_color", Color("1d4f91"))
	if c["soon"]:
		title.text += "  (EM BREVE)"
	middle.add_child(title)
	var items := HBoxContainer.new()
	items.add_theme_constant_override("separation", 6)
	middle.add_child(items)
	var counts: Array = c["counts"]
	for k in 5:
		var tile := ItemTile.new()
		tile.setup(String(c["items"][k]), int(counts[k]), Color(String(c["color"])), c["soon"])
		items.add_child(tile)
	row.add_child(middle)

	var prize := VBoxContainer.new()
	prize.add_theme_constant_override("separation", 4)
	var prize_title := Label.new()
	prize_title.text = "PRÊMIO"
	prize_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prize_title.add_theme_font_size_override("font_size", 17)
	prize_title.add_theme_color_override("font_color", Color("1d4f91"))
	prize.add_child(prize_title)
	var reward := RewardTile.new()
	reward.setup(c["reward"], String(c["reward_text"]))
	prize.add_child(reward)
	var trade := Button.new()
	trade.text = "TROCAR"
	trade.focus_mode = Control.FOCUS_NONE
	trade.add_theme_font_size_override("font_size", 15)
	trade.custom_minimum_size = Vector2(104, 30)
	# Verde quando a coleção está completa; cinza enquanto falta item.
	if c["complete"]:
		HudStyle.style_button(trade, GREEN, GREEN.lightened(0.15), GREEN.darkened(0.2), 8)
	else:
		HudStyle.style_button(trade, Color("8c8c8c"), Color("8c8c8c"), Color("8c8c8c"), 8)
		trade.disabled = true
		trade.tooltip_text = "Junte 1 de cada item para trocar"
	for state in ["font_color", "font_hover_color", "font_pressed_color", "font_disabled_color"]:
		trade.add_theme_color_override(state, Color.WHITE)
	var id := String(c["id"])
	trade.pressed.connect(func() -> void: _trade(id))
	_buttons["trade_" + id] = trade
	prize.add_child(trade)
	row.add_child(prize)
	return row


func _make_carousel(c: Dictionary) -> Control:
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 2)
	var label := Label.new()
	label.text = "Encontre-o em:"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 12)
	label.add_theme_color_override("font_color", Color("1d4f91"))
	box.add_child(label)
	var line := HBoxContainer.new()
	line.add_theme_constant_override("separation", 2)
	box.add_child(line)
	var sources: Array = c["sources"]
	var id := String(c["id"])
	var index: int = clampi(int(_carousel.get(id, 0)), 0, maxi(0, sources.size() - 1))
	var many := sources.size() > 1
	line.add_child(_small_arrow(IconButton.Glyph.PREV, many and index > 0, func() -> void:
		_carousel[id] = index - 1
		_refresh()))
	var card := SourceCard.new()
	card.setup(sources[index] if not sources.is_empty() else {}, c["soon"], c.get("any", false))
	line.add_child(card)
	line.add_child(_small_arrow(IconButton.Glyph.NEXT, many and index < sources.size() - 1, func() -> void:
		_carousel[id] = index + 1
		_refresh()))
	return box


func _small_arrow(glyph: IconButton.Glyph, active: bool, action: Callable) -> Button:
	var arrow := IconButton.new(glyph)
	arrow.custom_minimum_size = Vector2(16, 22)
	arrow.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	_style_arrow(arrow, active)
	arrow.pressed.connect(action)
	return arrow


func _trade(id: String) -> void:
	var result := sim.execute({"action": "trade_collection", "id": id})
	if result["ok"]:
		message.emit("Coleção trocada: %s" % String(result["text"]))
	else:
		message.emit(String(result["error"]).capitalize() + ".")
	_refresh()


## Para a ponte: página atual e centro na tela dos botões (setas, Trocar de cada coleção visível, fechar).
func bridge_controls() -> Dictionary:
	var out := {"page": page, "pages": page_count()}
	for key: String in _buttons:
		var b: Button = _buttons[key]
		if is_instance_valid(b) and b.is_visible_in_tree():
			var r := b.get_global_rect()
			out[key] = [r.get_center().x, r.get_center().y, not b.disabled]
	return out


# --- Desenhos (provisórios, feitos no código até existir arte final) ---

## Item da coleção: quadrado azul-claro, ícone com as iniciais na cor da coleção, "x3" no canto e o nome embaixo.
class ItemTile extends Control:
	var item_name := ""
	var count := 0
	var color := Color.GRAY
	var soon := false

	func _init() -> void:
		custom_minimum_size = Vector2(92, 104)
		mouse_filter = Control.MOUSE_FILTER_PASS

	func setup(n: String, c: int, col: Color, is_soon: bool) -> void:
		item_name = n
		count = c
		color = col
		soon = is_soon
		tooltip_text = n

	func _draw() -> void:
		var tile := Rect2(0, 0, size.x, 70)
		HudStyle.box(TILE, 8, 2, Color("b2dfe6")).draw(get_canvas_item(), tile)
		var faded := count == 0 or soon
		var col := color.lerp(Color(0.75, 0.75, 0.75), 0.6) if faded else color
		draw_circle(tile.get_center() - Vector2(6, 4), 22, col.darkened(0.25))
		draw_circle(tile.get_center() - Vector2(6, 6), 20, col)
		var font := get_theme_default_font()
		var initials := ""
		for word in item_name.split(" "):
			if word.length() > 2 and initials.length() < 2:
				initials += word.substr(0, 1).to_upper()
		if initials == "":
			initials = item_name.substr(0, 1).to_upper()
		var w := font.get_string_size(initials, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		draw_string_outline(font, tile.get_center() + Vector2(-6 - w / 2, 0), initials, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, 4, Color(0, 0, 0, 0.5))
		draw_string(font, tile.get_center() + Vector2(-6 - w / 2, 0), initials, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
		var badge := "x%d" % count
		var bw := font.get_string_size(badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
		var bp := Vector2(size.x - bw - 6, 64)
		draw_string_outline(font, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, 5, Color("1d4f91"))
		draw_string(font, bp, badge, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
		# Nome em até duas linhas, centralizado.
		var lines := _wrap(font, item_name, 11, size.x)
		for k in mini(lines.size(), 2):
			var lw := font.get_string_size(lines[k], HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x
			draw_string(font, Vector2((size.x - lw) / 2, 84 + k * 13), lines[k], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, HudStyle.INK)

	static func _wrap(font: Font, text: String, font_size: int, width: float) -> Array[String]:
		var out: Array[String] = []
		var line := ""
		for word in text.split(" "):
			var test := word if line == "" else line + " " + word
			if font.get_string_size(test, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > width - 4 and line != "":
				out.append(line)
				line = word
			else:
				line = test
		if line != "":
			out.append(line)
		return out


## Prêmio: quadro amarelo com o desenho do prêmio e o texto embaixo.
class RewardTile extends Control:
	var reward: Dictionary = {}
	var text := ""

	func _init() -> void:
		custom_minimum_size = Vector2(104, 86)
		mouse_filter = Control.MOUSE_FILTER_PASS

	func setup(r: Dictionary, t: String) -> void:
		reward = r
		text = t
		tooltip_text = t

	func _draw() -> void:
		HudStyle.box(PRIZE, 8, 2, Color("f7c948")).draw(get_canvas_item(), Rect2(Vector2.ZERO, size))
		var c := Vector2(size.x / 2, 34)
		if int(reward.get("energy", 0)) > 0:
			# Pilha de Energia.
			draw_rect(Rect2(c + Vector2(-11, -20), Vector2(22, 38)), Color("212121"))
			draw_rect(Rect2(c + Vector2(-9, -6), Vector2(18, 22)), Color("fbc02d"))
			draw_rect(Rect2(c + Vector2(-5, -24), Vector2(10, 5)), Color("9e9e9e"))
		elif int(reward.get("cash", 0)) > 0:
			# Nota de Grana.
			draw_rect(Rect2(c + Vector2(-24, -13), Vector2(48, 26)), Color("2e7d32"))
			draw_rect(Rect2(c + Vector2(-21, -10), Vector2(42, 20)), Color("81c784"))
			draw_circle(c, 7, Color("2e7d32"))
		elif int(reward.get("gold", 0)) > 0:
			draw_circle(c, 20, Color("c79100"))
			draw_circle(c, 17, Color("ffd54f"))
			draw_circle(c, 9, Color("ffe082"))
		elif int(reward.get("xp", 0)) > 0:
			var star := PackedVector2Array()
			for k in 10:
				var radius := 22.0 if k % 2 == 0 else 10.0
				var a := -PI / 2 + k * PI / 5
				star.append(c + Vector2(cos(a), sin(a)) * radius)
			draw_colored_polygon(star, Color("ab47bc"))
			star.append(star[0])
			draw_polyline(star, Color("4a148c"), 2.0)
		else:
			draw_circle(c, 20, Color("90a4ae"))
			draw_circle(c, 17, Color("eceff1"))
			var font0 := get_theme_default_font()
			var first := text.trim_prefix("1 ").trim_prefix("3 ").substr(0, 1)
			draw_string(font0, c + Vector2(-6, 7), first, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, HudStyle.INK)
		var font := get_theme_default_font()
		var fit := 13
		while fit > 9 and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit).x > size.x - 6:
			fit -= 1
		var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit).x
		draw_string_outline(font, Vector2((size.x - w) / 2, 76), text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit, 4, Color("5d4037"))
		draw_string(font, Vector2((size.x - w) / 2, 76), text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit, Color.WHITE)


## Construção do carrossel: desenho, preço embaixo e aviso do que falta para liberar.
class SourceCard extends Control:
	var source: Dictionary = {}
	var soon := false

	func _init() -> void:
		custom_minimum_size = Vector2(96, 104)
		mouse_filter = Control.MOUSE_FILTER_PASS

	var anywhere := false

	func setup(s: Dictionary, is_soon: bool, any: bool = false) -> void:
		source = s
		soon = is_soon
		anywhere = any
		tooltip_text = "Qualquer coleta ou colheita" if any else String(s.get("name", "Em breve"))

	func _draw() -> void:
		var art := Rect2(0, 0, size.x, 74)
		HudStyle.box(Color.WHITE, 8, 2, Color("b2dfe6")).draw(get_canvas_item(), art)
		var font := get_theme_default_font()
		if not source.is_empty():
			draw_set_transform(art.get_center() + Vector2(0, 4), 0.0, Vector2.ONE * 1.4)
			BuildingArt.draw(self, String(source["art"]))
			draw_set_transform(Vector2.ZERO)
		if anywhere:
			_centered(font, "Qualquer", 14, 30, HudStyle.INK)
			_centered(font, "coleta ou", 14, 46, HudStyle.INK)
			_centered(font, "colheita", 14, 62, HudStyle.INK)
			return
		var veil_text := "Em breve" if soon or source.is_empty() else String(source.get("lock", ""))
		if veil_text != "":
			var veil := Rect2(6, 22, size.x - 12, 32)
			HudStyle.box(Color(0.15, 0.18, 0.24, 0.85), 6).draw(get_canvas_item(), veil)
			if veil_text == "Em breve":
				_centered(font, veil_text, 13, veil.position.y + 21, HudStyle.YELLOW)
			else:
				_centered(font, "Necessário:", 10, veil.position.y + 12, Color.WHITE)
				var fit := 11
				while fit > 8 and font.get_string_size(veil_text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit).x > veil.size.x - 4:
					fit -= 1
				_centered(font, veil_text, fit, veil.position.y + 26, HudStyle.YELLOW)
		if source.is_empty():
			return
		# Preço: Ouro (ou Grana) numa faixa amarela.
		var strip := Rect2(0, 80, size.x, 22)
		var cash := int(source.get("cash", 0)) > 0
		var locked := String(source.get("lock", "")) != ""
		HudStyle.box(Color("8c8c8c") if locked else HudStyle.YELLOW, 6).draw(get_canvas_item(), strip)
		draw_circle(Vector2(12, 91), 7, Color("43a047") if cash else Color("c79100"))
		draw_circle(Vector2(12, 91), 5, Color("81c784") if cash else Color("ffd54f"))
		var price := int(source["cash"]) if cash else int(source.get("price", 0))
		var text := ResourceBar.format_number(price) if price > 0 else "—"
		var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		draw_string(font, Vector2((size.x - w) / 2 + 6, 97), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color.WHITE if locked else HudStyle.INK)

	func _centered(font: Font, value: String, font_size: int, baseline: float, color: Color) -> void:
		var w := font.get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		draw_string(font, Vector2((size.x - w) / 2, baseline), value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)
