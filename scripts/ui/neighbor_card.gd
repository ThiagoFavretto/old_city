class_name NeighborCard
extends Button
## Cartão de um vizinho no carrossel: nome, retrato e nível.
## Sem vizinho (is_add), vira o cartão "Adicionar vizinho".
## Os retratos são desenhados no código a partir de um número (avatar) até haver arte final.

const CARD_SIZE := Vector2(96, 112)
const SKIN := [Color("f2c9a0"), Color("d9a074"), Color("a86b3c"), Color("7a4a26"), Color("f7d9bd")]
const HAIR := [Color("3e2723"), Color("212121"), Color("8d5524"), Color("e0b040"), Color("b0410e"), Color("9e9e9e")]
const BACK := [Color("90caf9"), Color("a5d6a7"), Color("ffcc80"), Color("ce93d8"), Color("80deea"), Color("f48fb1")]

var neighbor_name := ""
var level := 1
var avatar := 0
var is_add := false


func _init() -> void:
	custom_minimum_size = CARD_SIZE
	focus_mode = Control.FOCUS_NONE
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	HudStyle.style_button(self, HudStyle.CREAM, HudStyle.CREAM_HOVER, HudStyle.CREAM_PRESSED, 10)


func setup(data: Dictionary) -> void:
	is_add = data.is_empty()
	neighbor_name = String(data.get("name", ""))
	level = int(data.get("level", 1))
	avatar = int(data.get("avatar", 0))
	tooltip_text = "" if is_add else "%s, nível %d" % [neighbor_name, level]
	queue_redraw()


func _draw() -> void:
	var font := get_theme_default_font()
	var photo := Rect2(Vector2((size.x - 62) * 0.5, 24), Vector2(62, 56))
	if is_add:
		photo = Rect2(Vector2((size.x - 62) * 0.5, 10), Vector2(62, 60))
	if is_add:
		_draw_unknown(photo)
		var tag := Rect2(6, size.y - 36, size.x - 12, 32)
		HudStyle.box(HudStyle.ORANGE, 7).draw(get_canvas_item(), tag)
		_centered(font, "Adicionar", 13, tag.position.y + 14.0, Color.WHITE)
		_centered(font, "vizinho", 13, tag.position.y + 28.0, Color.WHITE)
		return
	_centered(font, neighbor_name, 14, 18.0, HudStyle.INK)
	_draw_portrait(photo)
	_draw_level(Vector2(size.x * 0.5, size.y - 16.0), font)


func _centered(font: Font, value: String, font_size: int, baseline: float, color: Color) -> void:
	var w := font.get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	var x := maxf(4.0, (size.x - w) * 0.5)
	draw_string(font, Vector2(x, baseline), value, HORIZONTAL_ALIGNMENT_LEFT, size.x - 8.0, font_size, color)


## Retrato simples: fundo, ombros, rosto e cabelo, variando com o número do avatar.
func _draw_portrait(r: Rect2) -> void:
	var skin: Color = SKIN[avatar % SKIN.size()]
	var hair: Color = HAIR[(avatar * 3 + 1) % HAIR.size()]
	var shirt := Color.from_hsv(fmod(avatar * 0.27, 1.0), 0.55, 0.8)
	draw_rect(r, BACK[avatar % BACK.size()])
	var c := r.position + Vector2(r.size.x * 0.5, r.size.y * 0.45)
	var body := PackedVector2Array()
	for i in 13:
		var a := PI + i * PI / 12.0
		body.append(c + Vector2(0, r.size.y * 0.55) + Vector2(cos(a) * 24.0, sin(a) * 16.0))
	draw_colored_polygon(body, shirt)
	var hair_long := avatar % 2 == 1
	if hair_long:
		draw_rect(Rect2(c + Vector2(-14, -6), Vector2(28, 22)), hair)
	draw_circle(c, 13.0, skin)
	var cap := PackedVector2Array()
	for i in 13:
		var a := PI + i * PI / 12.0
		cap.append(c + Vector2(0, -3) + Vector2(cos(a) * 14.0, sin(a) * 12.0))
	draw_colored_polygon(cap, hair)
	for x in [-5.0, 5.0]:
		draw_circle(c + Vector2(x, 2), 1.8, HudStyle.INK)
	draw_arc(c + Vector2(0, 5), 5.0, 0.3, PI - 0.3, 8, HudStyle.INK, 1.5)
	draw_rect(r, Color(0, 0, 0, 0.35), false, 1.5)


## Silhueta com interrogação para o cartão "Adicionar vizinho".
func _draw_unknown(r: Rect2) -> void:
	draw_rect(r, Color("b3e5fc"))
	var c := r.position + Vector2(r.size.x * 0.5, r.size.y * 0.42)
	draw_circle(c, 13.0, Color("4fc3f7"))
	var body := PackedVector2Array()
	for i in 13:
		var a := PI + i * PI / 12.0
		body.append(c + Vector2(0, r.size.y * 0.58) + Vector2(cos(a) * 22.0, sin(a) * 15.0))
	draw_colored_polygon(body, Color("4fc3f7"))
	var font := get_theme_default_font()
	draw_string(font, c + Vector2(-6, 8), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color.WHITE)


## Estrela azul com o nível do vizinho.
func _draw_level(c: Vector2, font: Font) -> void:
	var star := PackedVector2Array()
	for i in 10:
		var rad := 13.0 if i % 2 == 0 else 6.5
		var a := -PI * 0.5 + i * PI / 5.0
		star.append(c + Vector2(cos(a), sin(a)) * rad)
	draw_colored_polygon(star, Color("1e88e5"))
	var t := str(level)
	var w := font.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
	var pos := c + Vector2(-w * 0.5, 5)
	draw_string_outline(font, pos, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, 3, HudStyle.OUTLINE)
	draw_string(font, pos, t, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color.WHITE)
