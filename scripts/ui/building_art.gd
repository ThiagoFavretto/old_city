class_name BuildingArt
extends RefCounted
## Desenhos provisórios das construções e das abas da loja, feitos no código até existir arte final.
## Chame dentro do _draw() do nó, depois de draw_set_transform(centro, 0, escala).
## Desenhado para caber num raio de ~20 px.


static func draw(ci: CanvasItem, kind: String) -> void:
	match kind:
		"house": _house(ci)
		"business": _business(ci)
		"decoration": _decoration(ci)
		"farm": _farm(ci)
		"boat": _boat(ci)
		"public": _public(ci)
		"plot": _plot(ci)
		"buoy": _buoy(ci)
		"road": _road(ci)
		"barricade": _barricade(ci)
		"barn": _barn(ci)
		"mayor_house": _mayor_house(ci)
		"cafe": _cafe(ci)
		_: _unknown(ci)


static func _road(ci: CanvasItem) -> void:
	ci.draw_colored_polygon(PackedVector2Array([Vector2(0, -12), Vector2(22, 0), Vector2(0, 12), Vector2(-22, 0)]), Color("5a5a62"))
	for i in 3:
		var t := 0.2 + i * 0.3
		var p := Vector2(-11, -6).lerp(Vector2(11, 6), t)
		ci.draw_line(p, p + Vector2(4, 2.2), Color("fff59d"), 2.0)


static func _barricade(ci: CanvasItem) -> void:
	for x in [-14.0, 11.0]:
		ci.draw_rect(Rect2(x, -4, 3, 18), Color("5d4037"))
	var board := PackedVector2Array([Vector2(-17, -10), Vector2(17, -10), Vector2(17, 2), Vector2(-17, 2)])
	ci.draw_colored_polygon(board, Color.WHITE)
	for i in 4:
		var x := -17.0 + i * 9.0
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, 2), Vector2(x + 4.5, -10), Vector2(x + 9, -10), Vector2(x + 4.5, 2)]), Color("ef6c00"))
	var closed := board.duplicate()
	closed.append(board[0])
	ci.draw_polyline(closed, Color("3e2723"), 1.5)
	ci.draw_circle(Vector2(-12, -13), 2.5, Color("ffeb3b"))
	ci.draw_circle(Vector2(12, -13), 2.5, Color("ffeb3b"))


static func _barn(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-16, -4), Vector2(-10, -16), Vector2(10, -16), Vector2(16, -4), Vector2(16, 16), Vector2(-16, 16)]), Color("c62828"))
	_outline(ci, PackedVector2Array([Vector2(-18, -3), Vector2(-11, -18), Vector2(11, -18), Vector2(18, -3)]), Color("eceff1"))
	ci.draw_rect(Rect2(-8, 3, 16, 13), Color("8e2420"))
	ci.draw_line(Vector2(-8, 3), Vector2(8, 16), Color.WHITE, 1.5)
	ci.draw_line(Vector2(8, 3), Vector2(-8, 16), Color.WHITE, 1.5)
	ci.draw_rect(Rect2(-4, -12, 8, 6), Color("fff59d"))


static func _mayor_house(ci: CanvasItem) -> void:
	# Sobrado de paredes claras, telhado vinho, pórtico com colunas brancas e jardim ao lado.
	var garden := PackedVector2Array([Vector2(10, 10), Vector2(23, 10), Vector2(23, 17), Vector2(10, 17)])
	ci.draw_colored_polygon(garden, Color("66bb6a"))
	ci.draw_circle(Vector2(19, 6), 5.0, Color("388e3c"))
	ci.draw_circle(Vector2(14, 14), 2.0, Color("f06292"))
	ci.draw_circle(Vector2(20, 14), 2.0, Color("fff176"))
	_outline(ci, PackedVector2Array([Vector2(-17, -10), Vector2(11, -10), Vector2(11, 17), Vector2(-17, 17)]), Color("f5ede0"))
	_outline(ci, PackedVector2Array([Vector2(-20, -8), Vector2(-3, -21), Vector2(14, -8)]), Color("8e2430"))
	ci.draw_line(Vector2(-17, 3), Vector2(11, 3), Color("d7ccc8"), 1.5)
	for x in [-14.0, 4.0]:
		ci.draw_rect(Rect2(x, -6, 5, 6), Color("81d4fa"))
	# Pórtico: frontão claro sobre duas colunas brancas, com a porta ao fundo.
	ci.draw_rect(Rect2(-6, 7, 6, 10), Color("6d4c41"))
	_outline(ci, PackedVector2Array([Vector2(-11, 7), Vector2(-3, 1), Vector2(5, 7)]), Color("eeeeee"))
	for x in [-10.0, 2.0]:
		ci.draw_rect(Rect2(x, 7, 3, 10), Color.WHITE)
		ci.draw_rect(Rect2(x, 7, 3, 10), Color("9e9e9e"), false, 1.0)
	ci.draw_rect(Rect2(-12, 16, 18, 2), Color("bdbdbd"))


static func _cafe(ci: CanvasItem) -> void:
	# Lojinha de tijolo com toldo listrado, vitrine, mesinha na calçada e placa com uma xícara.
	_outline(ci, PackedVector2Array([Vector2(-16, -8), Vector2(12, -8), Vector2(12, 15), Vector2(-16, 15)]), Color("a1574a"))
	ci.draw_rect(Rect2(-17, -12, 30, 4), Color("5d4037"))
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("ffe0b2"))
	ci.draw_rect(Rect2(-13, 2, 12, 9), Color("4e342e"), false, 1.0)
	ci.draw_rect(Rect2(3, 3, 7, 12), Color("4e342e"))
	for i in 5:
		var x := -18.0 + i * 6.4
		var col := Color("2e7d32") if i % 2 == 0 else Color("fff8e1")
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -8), Vector2(x + 6.4, -8), Vector2(x + 6.4, -1), Vector2(x + 3.2, 1), Vector2(x, -1)]), col)
	# Placa com a xícara.
	ci.draw_circle(Vector2(-2, -18), 6.0, Color("fff8e1"))
	ci.draw_arc(Vector2(-2, -18), 6.0, 0, TAU, 16, Color("4e342e"), 1.5)
	ci.draw_rect(Rect2(-5, -19, 6, 4), Color("6d4c41"))
	ci.draw_arc(Vector2(2, -17), 1.6, -PI / 2, PI / 2, 6, Color("6d4c41"), 1.2)
	# Mesinha com guarda-sol do lado de fora.
	ci.draw_line(Vector2(18, 0), Vector2(18, 14), Color("5d4037"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(13, 1), Vector2(18, -5), Vector2(23, 1)]), Color("e53935"))
	ci.draw_rect(Rect2(15, 10, 6, 2), Color("8d6e63"))


static func _outline(ci: CanvasItem, pts: PackedVector2Array, fill: Color, line: Color = Color("3e2723")) -> void:
	ci.draw_colored_polygon(pts, fill)
	var closed := pts.duplicate()
	closed.append(pts[0])
	ci.draw_polyline(closed, line, 1.5)


static func _house(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-14, -2), Vector2(14, -2), Vector2(14, 16), Vector2(-14, 16)]), Color("fff3e0"))
	_outline(ci, PackedVector2Array([Vector2(-19, 0), Vector2(0, -17), Vector2(19, 0)]), Color("e53935"))
	ci.draw_rect(Rect2(-4, 5, 8, 11), Color("8d6e63"))
	ci.draw_rect(Rect2(-12, 3, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(6, 3, 6, 6), Color("81d4fa"))
	ci.draw_rect(Rect2(8, -15, 4, 9), Color("6d4c41"))


static func _business(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-16, -6), Vector2(16, -6), Vector2(16, 16), Vector2(-16, 16)]), Color("ffe0b2"))
	ci.draw_rect(Rect2(-13, 2, 12, 10), Color("81d4fa"))
	ci.draw_rect(Rect2(3, 2, 9, 14), Color("6d4c41"))
	for i in 5:
		var x := -18.0 + i * 7.2
		var col := Color("1e88e5") if i % 2 == 0 else Color.WHITE
		ci.draw_colored_polygon(PackedVector2Array([Vector2(x, -14), Vector2(x + 7.2, -14), Vector2(x + 7.2, -5), Vector2(x + 3.6, -2), Vector2(x, -5)]), col)
	ci.draw_rect(Rect2(-12, -19, 24, 5), Color("ffb300"))


static func _decoration(ci: CanvasItem) -> void:
	ci.draw_rect(Rect2(-6, 2, 5, 14), Color("6d4c41"))
	ci.draw_circle(Vector2(-4, -6), 11.0, Color("43a047"))
	ci.draw_circle(Vector2(-9, -1), 6.0, Color("66bb6a"))
	ci.draw_circle(Vector2(1, -11), 6.0, Color("66bb6a"))
	var flower := Vector2(11, 9)
	ci.draw_line(flower, flower + Vector2(0, 8), Color("2e7d32"), 2.0)
	for i in 5:
		var a := i * TAU / 5.0
		ci.draw_circle(flower + Vector2(cos(a), sin(a)) * 4.0, 3.0, Color("ec407a"))
	ci.draw_circle(flower, 2.5, Color("ffeb3b"))


static func _farm(ci: CanvasItem) -> void:
	ci.draw_circle(Vector2(-7, -5), 7.0, Color("7cb342"))
	ci.draw_circle(Vector2(5, -7), 6.0, Color("e53935"))
	ci.draw_colored_polygon(PackedVector2Array([Vector2(9, -2), Vector2(18, -10), Vector2(14, 0)]), Color("fb8c00"))
	_outline(ci, PackedVector2Array([Vector2(-17, -1), Vector2(17, -1), Vector2(13, 16), Vector2(-13, 16)]), Color("c68642"))
	for y in [4.0, 10.0]:
		ci.draw_line(Vector2(-15, y), Vector2(15, y), Color("8a5525"), 1.2)


static func _boat(ci: CanvasItem) -> void:
	ci.draw_rect(Rect2(-4, -12, 12, 10), Color("eceff1"))
	ci.draw_rect(Rect2(-1, -9, 6, 4), Color("4fc3f7"))
	ci.draw_rect(Rect2(-12, -18, 3, 16), Color("5d4037"))
	_outline(ci, PackedVector2Array([Vector2(-19, -2), Vector2(19, -2), Vector2(13, 10), Vector2(-14, 10)]), Color("2e7d32"))
	ci.draw_line(Vector2(-18, 1), Vector2(18, 1), Color("c62828"), 2.5)
	for i in 3:
		ci.draw_arc(Vector2(-12 + i * 12, 15), 6.0, PI, TAU, 8, Color("29b6f6"), 2.0)


static func _public(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-18, -6), Vector2(0, -18), Vector2(18, -6)]), Color("cfd8dc"))
	ci.draw_rect(Rect2(-17, -6, 34, 4), Color("b0bec5"))
	for x in [-14.0, -6.0, 2.0, 10.0]:
		ci.draw_rect(Rect2(x, -2, 4, 14), Color("eceff1"))
	ci.draw_rect(Rect2(-19, 12, 38, 5), Color("90a4ae"))
	ci.draw_circle(Vector2(0, -10), 3.0, Color("ffca28"))


static func _plot(ci: CanvasItem) -> void:
	var pts := PackedVector2Array([Vector2(0, -12), Vector2(22, 0), Vector2(0, 12), Vector2(-22, 0)])
	_outline(ci, pts, Color("8d6e63"), Color("4e342e"))
	for i in 3:
		var t := (i + 1) / 4.0
		ci.draw_line(Vector2(-22, 0).lerp(Vector2(0, -12), t), Vector2(0, 12).lerp(Vector2(22, 0), t), Color("5d4037"), 1.5)


static func _buoy(ci: CanvasItem) -> void:
	var water := PackedVector2Array([Vector2(0, -10), Vector2(22, 2), Vector2(0, 14), Vector2(-22, 2)])
	ci.draw_colored_polygon(water, Color("4fc3f7"))
	ci.draw_arc(Vector2(0, 6), 9.0, 0, TAU, 16, Color("b3e5fc"), 1.5)
	ci.draw_colored_polygon(PackedVector2Array([Vector2(-6, 4), Vector2(6, 4), Vector2(3, -10), Vector2(-3, -10)]), Color("e53935"))
	ci.draw_rect(Rect2(-5, -4, 10, 3), Color.WHITE)
	ci.draw_line(Vector2(0, -10), Vector2(0, -17), Color("37474f"), 2.0)
	ci.draw_circle(Vector2(0, -17), 2.5, Color("ffeb3b"))


static func _unknown(ci: CanvasItem) -> void:
	_outline(ci, PackedVector2Array([Vector2(-14, -12), Vector2(14, -12), Vector2(14, 14), Vector2(-14, 14)]), Color("d7ccc8"))
	ci.draw_line(Vector2(-14, -12), Vector2(14, 14), Color("a1887f"), 1.5)
	ci.draw_line(Vector2(14, -12), Vector2(-14, 14), Color("a1887f"), 1.5)
