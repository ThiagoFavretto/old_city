class_name IconButton
extends Button
## Botão do HUD com um ícone desenhado no código (até existir arte final do Old City).
## Com texto, o ícone fica à esquerda; sem texto, fica centralizado.

enum Glyph { NONE, MOVE, CHEST, SHOP, GEAR, PREV, PREV_PAGE, FIRST, NEXT, NEXT_PAGE, LAST, CLOSE }

## Os ícones são desenhados para raio 20 e escalados para caber no botão.
const BASE := 20.0

var glyph: Glyph = Glyph.NONE:
	set(value):
		glyph = value
		queue_redraw()
## Mostra um triângulo no canto: o botão abre um submenu.
var has_menu := false


func _init(g: Glyph = Glyph.NONE, label: String = "", font_size: int = 18) -> void:
	glyph = g
	text = label
	focus_mode = Control.FOCUS_NONE
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	add_theme_font_size_override("font_size", font_size)


func _draw() -> void:
	var push := Vector2(0, 2) if get_draw_mode() == DRAW_PRESSED else Vector2.ZERO
	var side := minf(size.x, size.y)
	var center := Vector2(side * 0.5 + 6.0, size.y * 0.5) if text != "" else size * 0.5
	var k := side * 0.36 / BASE
	draw_set_transform(center + push, 0.0, Vector2.ONE * k)
	match glyph:
		Glyph.MOVE: _draw_move()
		Glyph.CHEST: _draw_chest()
		Glyph.SHOP: _draw_shop()
		Glyph.GEAR: _draw_gear()
		Glyph.PREV: _draw_arrows(-1, 1, false)
		Glyph.PREV_PAGE: _draw_arrows(-1, 2, false)
		Glyph.FIRST: _draw_arrows(-1, 1, true)
		Glyph.NEXT: _draw_arrows(1, 1, false)
		Glyph.NEXT_PAGE: _draw_arrows(1, 2, false)
		Glyph.LAST: _draw_arrows(1, 1, true)
		Glyph.CLOSE: _draw_close()
	draw_set_transform(Vector2.ZERO)
	if has_menu:
		var t := Vector2(size.x - 10, 9)
		draw_colored_polygon(PackedVector2Array([t + Vector2(-5, 3), t + Vector2(5, 3), t + Vector2(0, -3)]), HudStyle.INK)


## Seta de cursor: mover, girar ou demolir.
func _draw_move() -> void:
	var pts := PackedVector2Array([
		Vector2(-9, -16), Vector2(-9, 10), Vector2(-3, 4), Vector2(2, 15),
		Vector2(7, 13), Vector2(2, 2), Vector2(10, 2),
	])
	draw_colored_polygon(pts, Color("37474f"))
	draw_polyline(_closed(pts), Color.WHITE, 2.0)


## Baú de madeira com fecho dourado: materiais e coleções.
func _draw_chest() -> void:
	var body := Rect2(-15, -3, 30, 17)
	draw_rect(body, Color("a0622d"))
	var lid := PackedVector2Array()
	for i in 13:
		var a := PI + i * PI / 12.0
		lid.append(Vector2(cos(a) * 15.0, -3.0 + sin(a) * 11.0))
	draw_colored_polygon(lid, Color("c17a3a"))
	for x in [-11.0, 8.0]:
		draw_rect(Rect2(x, -12, 3, 26), Color("6d3d14"))
	draw_rect(Rect2(-15, -4, 30, 3), Color("e0a526"))
	draw_rect(Rect2(-4, -5, 8, 9), Color("ffd54f"))
	draw_rect(Rect2(-4, -5, 8, 9), Color("8a5a00"), false, 1.2)


## Lojinha com toldo listrado: a loja de construções.
func _draw_shop() -> void:
	draw_rect(Rect2(-14, -4, 28, 18), Color("fff3e0"))
	draw_rect(Rect2(-14, -4, 28, 18), Color("5d4037"), false, 1.5)
	draw_rect(Rect2(-4, 3, 8, 11), Color("6d4c41"))
	draw_rect(Rect2(-12, 0, 6, 6), Color("81d4fa"))
	draw_rect(Rect2(6, 0, 6, 6), Color("81d4fa"))
	for i in 5:
		var x := -17.0 + i * 6.8
		var col := Color("e53935") if i % 2 == 0 else Color.WHITE
		draw_colored_polygon(PackedVector2Array([Vector2(x, -14), Vector2(x + 6.8, -14), Vector2(x + 6.8, -6), Vector2(x + 3.4, -3), Vector2(x, -6)]), col)
	draw_line(Vector2(-17, -14), Vector2(17, -14), Color("5d4037"), 2.0)


## Engrenagem: configurações.
func _draw_gear() -> void:
	var col := Color("546e7a")
	for i in 8:
		var a := i * TAU / 8.0
		var pts := PackedVector2Array()
		for p: Vector2 in [Vector2(-3.5, 10), Vector2(3.5, 10), Vector2(3, 17), Vector2(-3, 17)]:
			pts.append(p.rotated(a))
		draw_colored_polygon(pts, col)
	draw_circle(Vector2.ZERO, 12.0, col)
	draw_circle(Vector2.ZERO, 5.0, Color.WHITE)


## Setas do carrossel: count triângulos na direção dir; with_bar = ir até o fim.
func _draw_arrows(dir: int, count: int, with_bar: bool) -> void:
	var col := Color.WHITE
	var w := 11.0
	var start := -w * count * 0.5 + (2.5 * dir if with_bar else 0.0)
	for i in count:
		var x0 := start + i * w
		var tip := x0 + w if dir > 0 else x0
		var back := x0 if dir > 0 else x0 + w
		draw_colored_polygon(PackedVector2Array([Vector2(back, -10), Vector2(tip, 0), Vector2(back, 10)]), col)
	if with_bar:
		var bx := (start + w * count + 1.0) if dir > 0 else (start - 5.0)
		draw_rect(Rect2(bx, -10, 4, 20), col)


func _draw_close() -> void:
	for a in [PI * 0.25, -PI * 0.25]:
		var d := Vector2(cos(a), sin(a)) * 11.0
		draw_line(-d, d, Color.WHITE, 5.0)


func _closed(pts: PackedVector2Array) -> PackedVector2Array:
	var out := pts.duplicate()
	out.append(pts[0])
	return out
