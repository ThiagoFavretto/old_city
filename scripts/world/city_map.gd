class_name CityMap
extends Node2D
## Grade isométrica da cidade: guarda o tipo de cada lote e desenha o mapa.

signal tile_changed(cell: Vector2i, kind: int)

enum Kind { EMPTY, ROAD, RESIDENTIAL, COMMERCIAL, INDUSTRIAL }

const KIND_NAMES := {
	Kind.EMPTY: "Demolir",
	Kind.ROAD: "Rua",
	Kind.RESIDENTIAL: "Residencial",
	Kind.COMMERCIAL: "Comercial",
	Kind.INDUSTRIAL: "Industrial",
}

const KIND_COLORS := {
	Kind.EMPTY: Color("5d8a3c"),
	Kind.ROAD: Color("5a5a62"),
	Kind.RESIDENTIAL: Color("4caf50"),
	Kind.COMMERCIAL: Color("3f7fd6"),
	Kind.INDUSTRIAL: Color("d6a43f"),
}

@export var map_size := Vector2i(48, 48)
@export var tile_size := Vector2(64, 32)

var hovered := Vector2i(-1, -1)
var _cells := PackedByteArray()


func _ready() -> void:
	_cells.resize(map_size.x * map_size.y)
	_cells.fill(Kind.EMPTY)


func in_bounds(cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.y >= 0 and cell.x < map_size.x and cell.y < map_size.y


func get_kind(cell: Vector2i) -> int:
	return _cells[cell.y * map_size.x + cell.x] if in_bounds(cell) else Kind.EMPTY


func set_kind(cell: Vector2i, kind: int) -> void:
	if not in_bounds(cell) or get_kind(cell) == kind:
		return
	_cells[cell.y * map_size.x + cell.x] = kind
	tile_changed.emit(cell, kind)
	queue_redraw()


## Centro do lote na tela (coordenadas locais).
func cell_to_local(cell: Vector2i) -> Vector2:
	return Vector2((cell.x - cell.y) * tile_size.x * 0.5, (cell.x + cell.y) * tile_size.y * 0.5)


func local_to_cell(p: Vector2) -> Vector2i:
	var a := p.x / (tile_size.x * 0.5)
	var b := p.y / (tile_size.y * 0.5)
	return Vector2i(roundi((a + b) * 0.5), roundi((b - a) * 0.5))


func map_center() -> Vector2:
	return cell_to_local(map_size) * 0.5


func set_hovered(cell: Vector2i) -> void:
	if cell != hovered:
		hovered = cell
		queue_redraw()


func _draw() -> void:
	var outline := Color(0, 0, 0, 0.18)
	for y in map_size.y:
		for x in map_size.x:
			var cell := Vector2i(x, y)
			var pts := _diamond(cell_to_local(cell))
			draw_colored_polygon(pts, KIND_COLORS[get_kind(cell)])
			draw_polyline(_closed(pts), outline, 1.0)
	if in_bounds(hovered):
		draw_polyline(_closed(_diamond(cell_to_local(hovered))), Color.WHITE, 2.0)


func _diamond(c: Vector2) -> PackedVector2Array:
	var hx := tile_size.x * 0.5
	var hy := tile_size.y * 0.5
	return PackedVector2Array([c + Vector2(0, -hy), c + Vector2(hx, 0), c + Vector2(0, hy), c + Vector2(-hx, 0)])


func _closed(pts: PackedVector2Array) -> PackedVector2Array:
	var out := pts.duplicate()
	out.append(pts[0])
	return out
