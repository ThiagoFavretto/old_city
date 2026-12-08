class_name ShopCard
extends Button
## Cartão de uma construção na loja: desenho em cima e preço embaixo.
## Bloqueado: preço cinza e aviso do que é necessário para liberar.

const CARD_SIZE := Vector2(104, 84)
const ART_HEIGHT := 58.0
const SOON_TEXT := "Em breve"  # Bloqueio de item que ainda não tem números definidos.

var item: Dictionary = {}
var locked_text := ""


func _init() -> void:
	custom_minimum_size = CARD_SIZE
	focus_mode = Control.FOCUS_NONE
	flat = true
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND


func setup(data: Dictionary, lock: String) -> void:
	item = data
	locked_text = lock
	tooltip_text = String(data.get("name", ""))
	queue_redraw()


func _draw() -> void:
	var hover := is_hovered() and locked_text == ""
	var art := Rect2(4, 0, size.x - 8, ART_HEIGHT)
	var box := HudStyle.box(HudStyle.CREAM_HOVER if hover else Color("dff1f5"), 10, 2, Color.WHITE if hover else Color("b2dfe6"))
	box.draw(get_canvas_item(), art)
	draw_set_transform(art.get_center() + Vector2(0, 2), 0.0, Vector2.ONE * 1.15)
	BuildingArt.draw(self, String(item.get("art", "")))
	draw_set_transform(Vector2.ZERO)

	var font := get_theme_default_font()
	if locked_text != "":
		var veil := Rect2(art.position + Vector2(8, 4), Vector2(art.size.x - 16, 30))
		HudStyle.box(Color(0.15, 0.18, 0.24, 0.85), 6).draw(get_canvas_item(), veil)
		if locked_text == SOON_TEXT:
			_centered(font, locked_text, 13, veil.position.y + 20, HudStyle.YELLOW)
		else:
			_centered(font, "Necessário", 11, veil.position.y + 12, Color.WHITE)
			# Texto longo (ex.: "Dia dos Namorados") diminui até caber no aviso.
			var fit := 12
			while fit > 8 and font.get_string_size(locked_text, HORIZONTAL_ALIGNMENT_LEFT, -1, fit).x > veil.size.x - 6:
				fit -= 1
			_centered(font, locked_text, fit, veil.position.y + 26, HudStyle.YELLOW)
	elif String(item.get("note", "")) != "":
		# Aviso que não bloqueia (ex.: a expansão "Requer 1 Habilitação").
		var veil := Rect2(art.position + Vector2(8, 4), Vector2(art.size.x - 16, 30))
		HudStyle.box(Color(0.15, 0.18, 0.24, 0.85), 6).draw(get_canvas_item(), veil)
		_centered(font, "Necessário", 11, veil.position.y + 12, Color.WHITE)
		var note := String(item["note"])
		var note_size := 11
		while note_size > 8 and font.get_string_size(note, HORIZONTAL_ALIGNMENT_LEFT, -1, note_size).x > veil.size.x - 6:
			note_size -= 1
		_centered(font, note, note_size, veil.position.y + 26, HudStyle.YELLOW)

	# Preço em Grana (campo cash) usa pílula cinza-escura e uma nota verde; em Ouro, pílula verde e moeda.
	var in_cash := item.has("cash")
	var pill := Rect2(4, ART_HEIGHT + 3, size.x - 8, 22)
	var col := Color("9e9e9e") if locked_text != "" else (Color("607d8b") if in_cash else Color("43a047"))
	HudStyle.box(col, 12, 2, Color.WHITE).draw(get_canvas_item(), pill)
	var icon := pill.position + Vector2(14, 11)
	if in_cash:
		draw_rect(Rect2(icon - Vector2(9, 5), Vector2(18, 10)), Color("1b5e20"))
		draw_rect(Rect2(icon - Vector2(8, 4), Vector2(16, 8)), Color("66bb6a"))
		draw_circle(icon, 2.5, Color("1b5e20"))
	else:
		draw_circle(icon, 8.0, Color("7a4b00"))
		draw_circle(icon, 6.5, Color("ffc107"))
	# Sem preço no data/shop.json = ainda não definido.
	var value: Variant = item.get("cash", item.get("price", null))
	var price := ResourceBar.format_number(int(value)) if value != null else "—"
	var w := font.get_string_size(price, HORIZONTAL_ALIGNMENT_LEFT, -1, 16).x
	var pos := Vector2(pill.position.x + 24 + (pill.size.x - 24 - w) * 0.5, pill.position.y + 17)
	draw_string_outline(font, pos, price, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, 4, HudStyle.OUTLINE)
	draw_string(font, pos, price, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)


func _centered(font: Font, value: String, font_size: int, baseline: float, color: Color) -> void:
	var w := font.get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	draw_string(font, Vector2((size.x - w) * 0.5, baseline), value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, color)
