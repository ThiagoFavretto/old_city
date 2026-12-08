@tool
class_name ResourcePill
extends Control
## Cápsula de um recurso no HUD: ícone redondo à esquerda, barra opcional e texto no meio.
## Os ícones são desenhados no código até existir arte final do Old City.

enum Icon { GOLD, CASH, ENERGY, PRODUCTS, XP, POPULATION }

const PILL_HEIGHT := 34.0
const ICON_RADIUS := 26.0
## Os ícones são desenhados para raio 22 e escalados para ICON_RADIUS.
const ICON_BASE_RADIUS := 22.0
const FONT_SIZE := 19

@export var icon: Icon = Icon.GOLD:
	set(value):
		icon = value
		queue_redraw()
@export var text: String = "0":
	set(value):
		text = value
		queue_redraw()
## Barra de progresso dentro da cápsula; negativo = sem barra.
@export_range(-1.0, 1.0) var fill: float = -1.0:
	set(value):
		fill = value
		queue_redraw()
## Cor do texto (ex.: verde quando a Energia passa do máximo).
@export var text_color: Color = Color.WHITE:
	set(value):
		text_color = value
		queue_redraw()
@export var fill_color: Color = Color("f5a623"):
	set(value):
		fill_color = value
		queue_redraw()


func _init() -> void:
	custom_minimum_size = Vector2(180, 58)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _draw() -> void:
	var mid_y := size.y * 0.5
	var pill := Rect2(ICON_RADIUS, mid_y - PILL_HEIGHT * 0.5, size.x - ICON_RADIUS, PILL_HEIGHT)
	_draw_pill(pill)
	_draw_text(Rect2(pill.position.x + ICON_RADIUS, pill.position.y, pill.size.x - ICON_RADIUS - 8.0, pill.size.y))
	_draw_icon(Vector2(ICON_RADIUS + 2.0, mid_y))


func _draw_pill(r: Rect2) -> void:
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.13, 0.16, 0.22, 0.88)
	bg.set_corner_radius_all(int(r.size.y * 0.5))
	bg.set_border_width_all(2)
	bg.border_color = Color(1, 1, 1, 0.85)
	bg.draw(get_canvas_item(), r)
	if fill < 0.0:
		return
	var inner := r.grow(-4.0)
	inner.position.x += ICON_RADIUS * 0.6
	inner.size.x -= ICON_RADIUS * 0.6
	var bar := StyleBoxFlat.new()
	bar.set_corner_radius_all(int(inner.size.y * 0.5))
	bar.bg_color = Color(0, 0, 0, 0.35)
	bar.draw(get_canvas_item(), inner)
	if fill > 0.0:
		var filled := Rect2(inner.position, Vector2(maxf(inner.size.x * fill, inner.size.y), inner.size.y))
		bar.bg_color = fill_color
		bar.draw(get_canvas_item(), filled)
		# Brilho na metade de cima da barra.
		var shine := Rect2(filled.position + Vector2(4, 2), Vector2(filled.size.x - 8, filled.size.y * 0.35))
		if shine.size.x > 0:
			bar.bg_color = Color(1, 1, 1, 0.25)
			bar.draw(get_canvas_item(), shine)


func _draw_text(area: Rect2) -> void:
	var font := get_theme_default_font()
	var text_size := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE)
	var pos := Vector2(area.position.x + (area.size.x - text_size.x) * 0.5, area.position.y + (area.size.y + font.get_ascent(FONT_SIZE) - font.get_descent(FONT_SIZE)) * 0.5)
	draw_string_outline(font, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, 5, Color(0.05, 0.07, 0.12))
	draw_string(font, pos, text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, text_color)


func _draw_icon(at: Vector2) -> void:
	draw_set_transform(at, 0.0, Vector2.ONE * (ICON_RADIUS / ICON_BASE_RADIUS))
	var c := Vector2.ZERO
	match icon:
		Icon.GOLD:
			_draw_gold(c)
		Icon.CASH:
			_draw_cash(c)
		Icon.ENERGY:
			_draw_energy(c)
		Icon.PRODUCTS:
			_draw_products(c)
		Icon.XP:
			_draw_xp(c)
		Icon.POPULATION:
			_draw_population(c)
	draw_set_transform(Vector2.ZERO)


func _badge(c: Vector2, color: Color) -> void:
	draw_circle(c, ICON_BASE_RADIUS, Color.WHITE)
	draw_circle(c, ICON_BASE_RADIUS - 2.5, color)


## Moeda de ouro com uma torre de relógio, o marco da Old City.
func _draw_gold(c: Vector2) -> void:
	draw_circle(c, ICON_BASE_RADIUS, Color("7a4b00"))
	draw_circle(c, ICON_BASE_RADIUS - 2.0, Color("f4b400"))
	draw_circle(c, ICON_BASE_RADIUS - 6.0, Color("ffd34d"))
	draw_arc(c, ICON_BASE_RADIUS - 6.0, 0, TAU, 32, Color("c98a00"), 1.5)
	var dark := Color("b07400")
	draw_rect(Rect2(c + Vector2(-4, -6), Vector2(8, 15)), dark)
	draw_colored_polygon(PackedVector2Array([c + Vector2(-6, -6), c + Vector2(0, -13), c + Vector2(6, -6)]), dark)
	draw_circle(c + Vector2(0, -1), 2.6, Color("ffd34d"))
	draw_rect(Rect2(c + Vector2(-9, 9), Vector2(18, 3)), dark)


## Duas cédulas verdes empilhadas.
func _draw_cash(c: Vector2) -> void:
	_badge(c, Color("2e7d32"))
	for i in 2:
		var o := c + Vector2(-2 + i * 3, -3 + i * 5)
		var pts := _rotated_rect(o, Vector2(28, 15), -0.35)
		draw_colored_polygon(pts, Color("8bd17c") if i == 1 else Color("5fae55"))
		draw_polyline(_closed(pts), Color("1b5e20"), 1.5)
	var center := c + Vector2(1, 2)
	draw_circle(center, 4.0, Color("1b5e20"))
	draw_circle(center, 2.5, Color("c8f2bd"))


## Raio amarelo sobre fundo laranja.
func _draw_energy(c: Vector2) -> void:
	_badge(c, Color("e65100"))
	var bolt := PackedVector2Array([
		c + Vector2(3, -15), c + Vector2(-9, 2), c + Vector2(-1, 2),
		c + Vector2(-4, 15), c + Vector2(9, -3), c + Vector2(1, -3), c + Vector2(5, -15),
	])
	draw_colored_polygon(bolt, Color("ffeb3b"))
	draw_polyline(_closed(bolt), Color("7a2a00"), 1.5)


## Caixote de madeira com uma maçã: comida guardada.
func _draw_products(c: Vector2) -> void:
	_badge(c, Color("5d4037"))
	var box := Rect2(c + Vector2(-11, -6), Vector2(22, 17))
	draw_rect(box, Color("c68642"))
	draw_rect(box, Color("6d3d14"), false, 1.5)
	for y in [box.position.y + 5.5, box.position.y + 11.0]:
		draw_line(Vector2(box.position.x, y), Vector2(box.end.x, y), Color("8a5525"), 1.2)
	var apple := c + Vector2(4, -9)
	draw_circle(apple, 6.0, Color("d32f2f"))
	draw_circle(apple + Vector2(-2, -2), 1.8, Color(1, 1, 1, 0.5))
	draw_line(apple + Vector2(0, -5), apple + Vector2(2, -9), Color("4e342e"), 1.5)
	draw_colored_polygon(PackedVector2Array([apple + Vector2(1, -7), apple + Vector2(6, -10), apple + Vector2(5, -6)]), Color("66bb6a"))


## Medalha azul com estrela.
func _draw_xp(c: Vector2) -> void:
	_badge(c, Color("1565c0"))
	var star := _star(c + Vector2(0, 1), 14.0, 6.0)
	draw_colored_polygon(star, Color("ffffff"))
	draw_colored_polygon(_star(c + Vector2(0, 1), 10.5, 4.5), Color("64b5f6"))


## Dois moradores sobre fundo verde-azulado: população da cidade.
func _draw_population(c: Vector2) -> void:
	_badge(c, Color("00897b"))
	for p: Array in [[Vector2(-6, 0), Color("b2dfdb")], [Vector2(5, 3), Color("ffffff")]]:
		var o: Vector2 = c + p[0]
		var col: Color = p[1]
		draw_circle(o + Vector2(0, -7), 5.0, col)
		var body := PackedVector2Array()
		for i in 13:
			var a := PI + i * PI / 12.0
			body.append(o + Vector2(0, 9) + Vector2(cos(a) * 8.5, sin(a) * 9.0))
		draw_colored_polygon(body, col)


func _star(c: Vector2, outer: float, inner: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in 10:
		var r := outer if i % 2 == 0 else inner
		var a := -PI * 0.5 + i * PI / 5.0
		pts.append(c + Vector2(cos(a), sin(a)) * r)
	return pts


func _rotated_rect(c: Vector2, s: Vector2, angle: float) -> PackedVector2Array:
	var h := s * 0.5
	var pts := PackedVector2Array()
	for p: Vector2 in [Vector2(-h.x, -h.y), Vector2(h.x, -h.y), Vector2(h.x, h.y), Vector2(-h.x, h.y)]:
		pts.append(c + p.rotated(angle))
	return pts


func _closed(pts: PackedVector2Array) -> PackedVector2Array:
	var out := pts.duplicate()
	out.append(pts[0])
	return out
