class_name CityMap
extends Node2D
## Grade isométrica da cidade: guarda as construções colocadas e desenha o mapa.
## PROTÓTIPO: as construções são colocadas direto, sem custo e sem salvar. Os tipos que podem ser
## colocados vêm de data/shop.json (itens com "paint": true); o tipo 0 é o lote vazio.
## Cada construção ocupa uma área de size.x por size.y quadrados, a partir do canto de cima (cell),
## e duas construções nunca ocupam o mesmo quadrado. Girada (rot = 1), a largura e a profundidade trocam.
## A cidade de um jogador novo começa com o layout de data/start_city.json.

signal buildings_changed

const SHOP_DATA := "res://data/shop.json"
const START_DATA := "res://data/start_city.json"
const EMPTY := 0
const GRASS := Color("5d8a3c")
const NO_BUILDING := 0
## Calçada da rua: lado do ladrilho em quadrados do jogo (2 ladrilhos = 1 de distância; é a régua das proporções da arte).
const SIDEWALK_TILE := 0.5
const SIDEWALK_COLOR := Color("e6dcc3")
const SIDEWALK_JOINT := Color("b9ab8c")

@export var map_size := Vector2i(96, 96)
@export var tile_size := Vector2(64, 32)

var hovered := Vector2i(-1, -1)
## Tipo que seria colocado sob o mouse (-1 = nenhum); mostra uma prévia.
var preview_kind := -1:
	set(value):
		preview_kind = value
		queue_redraw()
## Giro da prévia (0 ou 1).
var preview_rot := 0:
	set(value):
		preview_rot = value
		queue_redraw()

## Cor do destaque da construção sob o mouse (alfa 0 = sem destaque), para mover, girar e remover.
var highlight := Color(0, 0, 0, 0):
	set(value):
		highlight = value
		queue_redraw()
## Construções únicas aparecem em cinza no destaque (ex.: não podem ser removidas).
var highlight_blocks_unique := false

## Tipos: índice 0 = vazio; cada um é {id, name, art, color, size, unique}.
var kinds: Array[Dictionary] = [{
	"id": "", "name": "Vazio", "art": "", "color": GRASS, "size": Vector2i.ONE, "unique": false,
}]
## Construções colocadas, por id: {kind, cell, size (já girado), rot}.
var buildings: Dictionary = {}
var _next_id := 1
## Id da construção que ocupa cada quadrado (NO_BUILDING = livre).
var _occupied := PackedInt32Array()
## Centro (em quadrados) do layout inicial, para a câmera começar olhando para ele.
var start_focus := Vector2(-1, -1)
## Moradores andando nas calçadas (nó filho); o mapa os desenha junto com as construções, na ordem de profundidade.
var pedestrians: Pedestrians


func _ready() -> void:
	_load_kinds()
	_occupied.resize(map_size.x * map_size.y)
	_occupied.fill(NO_BUILDING)
	_place_start_city()


func _load_kinds() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(SHOP_DATA))
	if not data is Dictionary:
		push_error("CityMap: não consegui ler %s" % SHOP_DATA)
		return
	for tab: Dictionary in data.get("tabs", []):
		for item: Dictionary in tab.get("items", []):
			if item.get("paint", false):
				var size: Array = item.get("size", [1, 1])
				kinds.append({
					"id": String(item["id"]),
					"name": String(item["name"]),
					"art": String(item.get("art", "")),
					"color": Color(String(item.get("color", "9e9e9e"))),
					"size": Vector2i(maxi(1, int(size[0])), maxi(1, int(size[1]))),
					"unique": bool(item.get("unique", false)),
					"population": int(item.get("population", 0)),
				})


## Cidade de um jogador novo: as construções de data/start_city.json, com a posição somada a "origin".
## Vale também para as únicas (ex.: Casa do prefeito), que só entram no mapa por aqui.
func _place_start_city() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(START_DATA))
	if not data is Dictionary:
		push_error("CityMap: não consegui ler %s" % START_DATA)
		return
	var o: Array = data.get("origin", [0, 0])
	var base := Vector2i(int(o[0]), int(o[1]))
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	for entry: Dictionary in data.get("buildings", []):
		var kind := kind_for_id(String(entry.get("id", "")))
		var c: Array = entry.get("cell", [0, 0])
		var cell := base + Vector2i(int(c[0]), int(c[1]))
		var rot := int(entry.get("rot", 0)) % 2
		if kind <= EMPTY or not can_place(cell, kind, rot):
			push_warning("CityMap: %s não coube em %s no layout inicial" % [entry.get("id", ""), cell])
			continue
		_add_building(cell, kind, rot)
		lo = lo.min(Vector2(cell))
		hi = hi.max(Vector2(cell + kind_size(kind, rot)))
	if lo.x != INF:
		start_focus = (lo + hi) * 0.5 - Vector2(0.5, 0.5)


## Índice do tipo com esse id da loja, ou -1.
func kind_for_id(id: String) -> int:
	for i in kinds.size():
		if kinds[i]["id"] == id:
			return i
	return -1


func kind_name(kind: int) -> String:
	return kinds[kind]["name"] if kind >= 0 and kind < kinds.size() else ""


## Tamanho em quadrados; girada (rot = 1), largura e profundidade trocam.
func kind_size(kind: int, rot: int = 0) -> Vector2i:
	var s: Vector2i = kinds[kind]["size"] if kind >= 0 and kind < kinds.size() else Vector2i.ONE
	return Vector2i(s.y, s.x) if rot % 2 == 1 else s


func is_unique(kind: int) -> bool:
	return kind > EMPTY and kind < kinds.size() and kinds[kind]["unique"]


func in_bounds(cell: Vector2i) -> bool:
	return cell.x >= 0 and cell.y >= 0 and cell.x < map_size.x and cell.y < map_size.y


## Id da construção que ocupa o quadrado, ou NO_BUILDING.
func building_id_at(cell: Vector2i) -> int:
	return _occupied[cell.y * map_size.x + cell.x] if in_bounds(cell) else NO_BUILDING


## Tipo da construção que ocupa o quadrado (EMPTY se livre).
func get_kind(cell: Vector2i) -> int:
	var id := building_id_at(cell)
	return buildings[id]["kind"] if id != NO_BUILDING else EMPTY


## Canto de cima da área quando o mouse está no quadrado: o mouse fica no meio da construção.
func origin_for(cell: Vector2i, kind: int, rot: int = 0) -> Vector2i:
	var s := kind_size(kind, rot)
	return cell - Vector2i((s.x - 1) / 2, (s.y - 1) / 2)


## A área cabe no mapa e está toda livre (ou ocupada só pela construção "ignore").
func can_place(origin: Vector2i, kind: int, rot: int = 0, ignore: int = NO_BUILDING) -> bool:
	if kind <= EMPTY or kind >= kinds.size():
		return false
	var s := kind_size(kind, rot)
	if not in_bounds(origin) or not in_bounds(origin + s - Vector2i.ONE):
		return false
	for y in s.y:
		for x in s.x:
			var id := building_id_at(origin + Vector2i(x, y))
			if id != NO_BUILDING and id != ignore:
				return false
	return true


## Coloca uma construção com o canto de cima em origin. Construções únicas não são colocadas de novo.
func place(origin: Vector2i, kind: int, rot: int = 0) -> bool:
	if is_unique(kind) or not can_place(origin, kind, rot):
		return false
	_add_building(origin, kind, rot)
	return true


## Remove a construção inteira que ocupa o quadrado. Construções únicas não podem ser demolidas.
func remove_at(cell: Vector2i) -> bool:
	var id := building_id_at(cell)
	if id == NO_BUILDING or is_unique(buildings[id]["kind"]):
		return false
	_erase(id)
	return true


## Gira a construção do quadrado no mesmo lugar, se a área girada couber.
func rotate_at(cell: Vector2i) -> bool:
	var id := building_id_at(cell)
	if id == NO_BUILDING:
		return false
	var b: Dictionary = buildings[id]
	var rot := 1 - int(b["rot"])
	if not can_place(b["cell"], b["kind"], rot, id):
		return false
	_fill(b["cell"], b["size"], NO_BUILDING)
	b["rot"] = rot
	b["size"] = kind_size(b["kind"], rot)
	_fill(b["cell"], b["size"], id)
	buildings_changed.emit()
	queue_redraw()
	return true


## Tira a construção do quadrado do mapa para ser movida (vale também para as únicas).
## Devolve {kind, cell, rot} ou {} se não havia construção.
func pick_up(cell: Vector2i) -> Dictionary:
	var id := building_id_at(cell)
	if id == NO_BUILDING:
		return {}
	var b: Dictionary = buildings[id]
	_erase(id)
	return {"kind": b["kind"], "cell": b["cell"], "rot": b["rot"]}


## Põe no mapa uma construção que estava sendo movida, se a área estiver livre.
func put_down(origin: Vector2i, kind: int, rot: int = 0) -> bool:
	if not can_place(origin, kind, rot):
		return false
	_add_building(origin, kind, rot)
	return true


func _add_building(origin: Vector2i, kind: int, rot: int = 0) -> void:
	var id := _next_id
	_next_id += 1
	buildings[id] = {"kind": kind, "cell": origin, "size": kind_size(kind, rot), "rot": rot}
	_fill(origin, kind_size(kind, rot), id)
	buildings_changed.emit()
	queue_redraw()


func _erase(id: int) -> void:
	var b: Dictionary = buildings[id]
	_fill(b["cell"], b["size"], NO_BUILDING)
	buildings.erase(id)
	buildings_changed.emit()
	queue_redraw()


func _fill(origin: Vector2i, s: Vector2i, id: int) -> void:
	for y in s.y:
		for x in s.x:
			var c := origin + Vector2i(x, y)
			if in_bounds(c):
				_occupied[c.y * map_size.x + c.x] = id


## Centro do lote na tela (coordenadas locais).
func cell_to_local(cell: Vector2i) -> Vector2:
	return Vector2((cell.x - cell.y) * tile_size.x * 0.5, (cell.x + cell.y) * tile_size.y * 0.5)


## Ponto da grade (pode ser fracionário) em coordenadas locais.
func grid_to_local(g: Vector2) -> Vector2:
	return Vector2((g.x - g.y) * tile_size.x * 0.5, (g.x + g.y) * tile_size.y * 0.5)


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
	# Chão: um losango de grama do mapa todo e as linhas da grade (bem mais leve que um losango por quadrado).
	draw_colored_polygon(_area(Vector2i.ZERO, map_size), GRASS)
	for x in map_size.x + 1:
		draw_line(grid_to_local(Vector2(x - 0.5, -0.5)), grid_to_local(Vector2(x - 0.5, map_size.y - 0.5)), outline, 1.0)
	for y in map_size.y + 1:
		draw_line(grid_to_local(Vector2(-0.5, y - 0.5)), grid_to_local(Vector2(map_size.x - 0.5, y - 0.5)), outline, 1.0)
	# Construções de trás para a frente (pelo canto de baixo da área), para uma não cobrir a outra errado.
	var order := buildings.values()
	order.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		var ea: Vector2i = a["cell"] + a["size"]
		var eb: Vector2i = b["cell"] + b["size"]
		return ea.x + ea.y < eb.x + eb.y)
	# Só o que aparece na tela (com folga para os prédios altos), e os moradores intercalados pela profundidade:
	# quem está atrás de uma construção é desenhado antes dela e fica escondido.
	var view := (get_global_transform_with_canvas().affine_inverse() * get_viewport_rect()).grow(tile_size.x * 4.0)
	var people: Array[Dictionary] = pedestrians.visible_walkers(view) if pedestrians else []
	var next_person := 0
	for b: Dictionary in order:
		var center: Vector2 = Vector2(b["cell"]) + Vector2(b["size"]) * 0.5 - Vector2(0.5, 0.5)
		while next_person < people.size() and people[next_person]["depth"] < center.x + center.y:
			pedestrians.draw_walker(self, people[next_person])
			next_person += 1
		if view.has_point(grid_to_local(center)):
			_draw_building(b["cell"], b["kind"], 1.0, b["rot"])
	while next_person < people.size():
		pedestrians.draw_walker(self, people[next_person])
		next_person += 1
	if in_bounds(hovered):
		if preview_kind > EMPTY:
			var origin := origin_for(hovered, preview_kind, preview_rot)
			var ok := can_place(origin, preview_kind, preview_rot)
			_draw_building(origin, preview_kind, 0.55, preview_rot)
			var edge := Color.WHITE if ok else Color("ff5252")
			if not ok:
				draw_colored_polygon(_area(origin, kind_size(preview_kind, preview_rot)), Color(1, 0.2, 0.2, 0.35))
			draw_polyline(_closed(_area(origin, kind_size(preview_kind, preview_rot))), edge, 2.0)
		else:
			var id := building_id_at(hovered)
			if highlight.a > 0.0 and id != NO_BUILDING:
				# Mover/remover: destaca a construção inteira que está sob o mouse.
				var b: Dictionary = buildings[id]
				var area := _area(b["cell"], b["size"])
				var col := highlight
				if is_unique(b["kind"]) and highlight_blocks_unique:
					col = Color("9e9e9e")
				draw_colored_polygon(area, Color(col, 0.3))
				draw_polyline(_closed(area), col, 3.0)
			else:
				draw_polyline(_closed(_area(hovered, Vector2i.ONE)), Color.WHITE, 2.0)
	draw_set_transform(Vector2.ZERO)


## Chão colorido da construção e o desenho dela por cima, do tamanho da área.
func _draw_building(origin: Vector2i, kind: int, alpha: float, rot: int = 0) -> void:
	var s := kind_size(kind, rot)
	var area := _area(origin, s)
	draw_colored_polygon(area, Color(kinds[kind]["color"], alpha))
	# A rua não tem contorno, para os segmentos emendarem num asfalto contínuo.
	if String(kinds[kind]["art"]) != "road":
		draw_polyline(_closed(area), Color(0, 0, 0, 0.3 * alpha), 1.0)
	var c := grid_to_local(Vector2(origin) + Vector2(s) * 0.5 - Vector2(0.5, 0.5))
	match String(kinds[kind]["art"]):
		"road":
			# Ruas vizinhas em cada lado (o meio de cada borda): ali o asfalto continua, sem calçada.
			var open_w := _is_road(origin + Vector2i(-1, s.y / 2))
			var open_e := _is_road(origin + Vector2i(s.x, s.y / 2))
			var open_n := _is_road(origin + Vector2i(s.x / 2, -1))
			var open_s := _is_road(origin + Vector2i(s.x / 2, s.y))
			_draw_sidewalk(origin, s, alpha, open_w, open_e, open_n, open_s)
			# Faixa tracejada no meio do asfalto, no sentido das ruas vizinhas (as duas num cruzamento).
			var along_x := open_w or open_e
			var along_y := open_n or open_s
			var mid := Vector2(origin) + Vector2(s) * 0.5 - Vector2(0.5, 0.5)
			var dash := Color(1, 0.96, 0.6, 0.85 * alpha)
			var w := SIDEWALK_TILE
			if along_x or not along_y:
				var x0 := mid.x - s.x * 0.5 + (0.0 if open_w else w)
				var x1 := mid.x + s.x * 0.5 - (0.0 if open_e else w)
				draw_dashed_line(grid_to_local(Vector2(x0, mid.y)), grid_to_local(Vector2(x1, mid.y)), dash, 2.5, 8.0)
			if along_y:
				var y0 := mid.y - s.y * 0.5 + (0.0 if open_n else w)
				var y1 := mid.y + s.y * 0.5 - (0.0 if open_s else w)
				draw_dashed_line(grid_to_local(Vector2(mid.x, y0)), grid_to_local(Vector2(mid.x, y1)), dash, 2.5, 8.0)
		"plot":
			# Sulcos de um lado ao outro da área.
			var lines := s.y * 3
			for i in range(1, lines):
				var t := float(i) / lines
				var p := Vector2(origin) + Vector2(-0.5, -0.5 + s.y * t)
				draw_line(grid_to_local(p), grid_to_local(p + Vector2(s.x, 0)), Color(0.3, 0.2, 0.15, 0.7 * alpha), 1.5)
		_:
			# Desenho provisório (raio ~20 px) ampliado para ocupar a área.
			var k := (s.x + s.y) * 0.38
			# Girada, o desenho é espelhado (fica de frente para o outro lado).
			draw_set_transform(c + Vector2(0, -8 * k), 0.0, Vector2(-k if rot == 1 else k, k))
			BuildingArt.draw(self, String(kinds[kind]["art"]))
			draw_set_transform(Vector2.ZERO)
			if alpha < 1.0:
				# Véu sobre a prévia, para diferenciar do que já foi colocado.
				draw_colored_polygon(area, Color(1, 1, 1, 0.15))


## Calçada de ladrilhos na borda da rua, por dentro da área dela (a rua continua 3x3).
## Cada ladrilho tem meio quadrado de lado: 2 ladrilhos = 1 de distância, 4 ladrilhos = 1 quadrado do jogo.
## Os lados com rua vizinha ficam abertos; os cantos têm sempre ladrilho (as esquinas de um cruzamento).
func _draw_sidewalk(origin: Vector2i, s: Vector2i, alpha: float, open_w: bool, open_e: bool, open_n: bool, open_s: bool) -> void:
	var fill := Color(SIDEWALK_COLOR, alpha)
	var joint := Color(SIDEWALK_JOINT, alpha)
	var nx := roundi(s.x / SIDEWALK_TILE)
	var ny := roundi(s.y / SIDEWALK_TILE)
	var o := Vector2(origin) - Vector2(0.5, 0.5)
	for i in nx:
		for j in ny:
			var w_edge := i == 0 and not open_w
			var e_edge := i == nx - 1 and not open_e
			var n_edge := j == 0 and not open_n
			var s_edge := j == ny - 1 and not open_s
			var corner := (i == 0 or i == nx - 1) and (j == 0 or j == ny - 1)
			if not (w_edge or e_edge or n_edge or s_edge or corner):
				continue
			var p := o + Vector2(i, j) * SIDEWALK_TILE
			var tile := PackedVector2Array([
				grid_to_local(p),
				grid_to_local(p + Vector2(SIDEWALK_TILE, 0)),
				grid_to_local(p + Vector2(SIDEWALK_TILE, SIDEWALK_TILE)),
				grid_to_local(p + Vector2(0, SIDEWALK_TILE)),
			])
			draw_colored_polygon(tile, fill)
			draw_polyline(_closed(tile), joint, 1.0)


func _is_road(cell: Vector2i) -> bool:
	return kinds[get_kind(cell)]["art"] == "road"


## Losango que cobre a área de s quadrados a partir de origin.
func _area(origin: Vector2i, s: Vector2i) -> PackedVector2Array:
	var o := Vector2(origin) - Vector2(0.5, 0.5)
	return PackedVector2Array([
		grid_to_local(o),
		grid_to_local(o + Vector2(s.x, 0)),
		grid_to_local(o + Vector2(s)),
		grid_to_local(o + Vector2(0, s.y)),
	])


func _closed(pts: PackedVector2Array) -> PackedVector2Array:
	var out := pts.duplicate()
	out.append(pts[0])
	return out
