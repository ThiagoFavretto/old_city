class_name CityMap
extends Node2D
## Grade isométrica da cidade: guarda as construções colocadas e desenha o mapa.
## As construções vêm do estado da GameSim (set_buildings), que as guarda no save. Os tipos que podem ser
## colocados vêm de data/shop.json (itens com "paint": true); o tipo 0 é o lote vazio.
## Cada construção ocupa uma área de size.x por size.y quadrados, a partir do canto de cima (cell),
## e duas construções nunca ocupam o mesmo quadrado. Girada (rot = 1), a largura e a profundidade trocam.
## A cidade de um jogador novo começa com o layout de data/start_city.json.

signal buildings_changed

const SHOP_DATA := "res://data/shop.json"
const START_DATA := "res://data/start_city.json"
const TERRAIN_DATA := "res://data/terrain.json"
const EXPANSIONS_DATA := "res://data/expansions.json"
const OBSTACLES_DATA := "res://data/obstacles.json"
const EMPTY := 0
const GRASS := Color("6b9e35")
const NO_BUILDING := 0
## Calçada da rua: lado do ladrilho em quadrados do jogo (2 ladrilhos = 1 de distância; é a régua das proporções da arte).
const SIDEWALK_TILE := 0.5
const SIDEWALK_COLOR := Color("e6dcc3")
const SIDEWALK_JOINT := Color("b9ab8c")
## Tipos de chão de cada quadrado.
enum Ground { LAND, SAND, WATER }
## Quadros de textura do chão por quadrado da grade (a textura é gerada uma vez, no começo).
const GROUND_TEXELS := 10
const CLIFF_HEIGHT := 12.0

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
## Diz se uma construção (id da loja) recebe o bônus de decoração (crop = bônus de Produtos). A cena principal liga à GameSim.
var bonus_target: Callable = func(_id: String, _crop: bool) -> bool: return false
var _next_id := 1
## Id da construção que ocupa cada quadrado (NO_BUILDING = livre).
var _occupied := PackedInt32Array()
## Centro (em quadrados) do layout inicial, para a câmera começar olhando para ele.
var start_focus := Vector2(-1, -1)
## Moradores andando nas calçadas (nó filho); o mapa os desenha junto com as construções, na ordem de profundidade.
var pedestrians: Pedestrians
## Chão de cada quadrado (Ground), por linha: y * map_size.x + x.
var _ground := PackedByteArray()
## Faixas de areia e de água já prontas para desenhar (uma por trecho de linha), e os pedaços de encosta.
## Medidas da costa (data/terrain.json).
var _terrain := {}
## Textura do chão (terra, areia e água, liberados e bloqueados), a encosta e as linhas da grade só na terra e na areia, montados uma vez.
var _ground_texture: ImageTexture
## Curvas da praia (coordenadas locais) desenhadas por cima da textura, para a beira não ficar em degraus.
var _shore_curves: Array[Dictionary] = []
var _cliff_faces: Array[PackedVector2Array] = []
var _grid_lines: Array[PackedVector2Array] = []
## Imagem da textura do chão, guardada para repintar só a seção comprada numa expansão.
var _ground_image: Image
## Seções liberadas do terreno (Vector2i -> true), de sector_size quadrados de lado (data/expansions.json).
var _unlocked: Dictionary = {}
var sector_size := 16
## Área liberada num jogo novo, em quadrados (start_area de data/expansions.json); não segue as seções.
var start_rect := Rect2i()
## Árvores-obstáculo (Vector2i -> tipo), espelho do estado da GameSim.
var _trees: Dictionary = {}
## Destaca a árvore sob o mouse (sem ferramenta: clicar remove).
var highlight_trees := false
## Modo expansão: seções que podem ser compradas e o preço da próxima.
var expansion_mode := false:
	set(value):
		expansion_mode = value
		queue_redraw()
var expansion_buyable: Array[Vector2i] = []
var expansion_price := 0
## Textos que sobem e somem sobre o mapa (ex.: "+1 XP"): {pos, text, color, t}.
var _floats: Array[Dictionary] = []
## Situação de cada construção para desenhar (vem da GameSim pela cena principal), pelo canto de cima:
## {icon: "coin" | "bag" | "products" | "", text, crop_art, grown, withered}.
var status: Dictionary = {}
## Barrinhas de progresso das ações em andamento, pelo canto de cima: {label, progress 0..1}.
var jobs: Dictionary = {}


func _ready() -> void:
	_load_kinds()
	_occupied.resize(map_size.x * map_size.y)
	_occupied.fill(NO_BUILDING)
	# Textura do chão suavizada (a beira da curva fica sem degraus).
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	set_process(false)
	_load_start_sectors()
	_build_terrain()
	_load_start_focus()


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
					"water_only": bool(item.get("water_only", false)),
					# Bônus da decoração: Ouro (bonus) ou Produtos (crop_bonus) e o alcance em quadrados.
					"bonus": int(item.get("bonus", 0)),
					"crop_bonus": int(item.get("crop_bonus", 0)),
					"radius": int(item.get("radius", 0)),
				})


## Centro da cidade inicial (data/start_city.json), para a câmera começar olhando para ele.
func _load_start_focus() -> void:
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
		if kind <= EMPTY:
			continue
		var c: Array = entry.get("cell", [0, 0])
		var cell := base + Vector2i(int(c[0]), int(c[1]))
		lo = lo.min(Vector2(cell))
		hi = hi.max(Vector2(cell + kind_size(kind, int(entry.get("rot", 0)) % 2)))
	if lo.x != INF:
		start_focus = (lo + hi) * 0.5 - Vector2(0.5, 0.5)


## Troca as construções pelas do estado da GameSim ([{id, cell: [x, y], rot}, ...]).
func set_buildings(list: Array) -> void:
	buildings.clear()
	_occupied.fill(NO_BUILDING)
	for b: Dictionary in list:
		var kind := kind_for_id(String(b.get("id", "")))
		if kind <= EMPTY:
			push_warning("CityMap: construção desconhecida no save: %s" % b.get("id", ""))
			continue
		_add_building(Vector2i(int(b["cell"][0]), int(b["cell"][1])), kind, int(b.get("rot", 0)) % 2, false)
	buildings_changed.emit()
	queue_redraw()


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
	var on_water: bool = kinds[kind]["water_only"]
	for y in s.y:
		for x in s.x:
			var id := building_id_at(origin + Vector2i(x, y))
			if id != NO_BUILDING and id != ignore:
				return false
			if on_water != is_water(origin + Vector2i(x, y)) or is_locked(origin + Vector2i(x, y)):
				return false
			if _trees.has(origin + Vector2i(x, y)):
				return false
	return true


## Se o quadrado é água. Construções water_only (boia) só vão na água; as outras, só em terra (areia conta como terra).
func is_water(cell: Vector2i) -> bool:
	return in_bounds(cell) and _ground[cell.y * map_size.x + cell.x] == Ground.WATER


## Quadrado fora das seções liberadas: aparece bloqueado e não dá para construir (compre a expansão na loja).
func is_locked(cell: Vector2i) -> bool:
	return not _is_unlocked_point(Vector2(cell) + Vector2(0.5, 0.5))


func _is_unlocked_point(p: Vector2) -> bool:
	if Rect2(start_rect).has_point(p):
		return true
	return _unlocked.has(Vector2i(floori(p.x / sector_size), floori(p.y / sector_size)))


func sector_of(cell: Vector2i) -> Vector2i:
	return Vector2i(floori(float(cell.x) / sector_size), floori(float(cell.y) / sector_size))


## Área liberada num jogo novo (data/expansions.json); as seções compradas vêm da GameSim.
func _load_start_sectors() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(EXPANSIONS_DATA))
	if not data is Dictionary:
		push_error("CityMap: não consegui ler %s" % EXPANSIONS_DATA)
		return
	sector_size = int(data.get("sector_size", 16))
	var a: Array = data.get("start_area", [0, 0, 0, 0])
	start_rect = Rect2i(int(a[0]), int(a[1]), int(a[2]), int(a[3]))


## Troca as seções liberadas (lista [[sx, sy], ...] da GameSim) e repinta só o chão das que mudaram.
func set_unlocked(sectors: Array) -> void:
	var next := {}
	for s: Array in sectors:
		next[Vector2i(int(s[0]), int(s[1]))] = true
	var changed: Array[Vector2i] = []
	for k: Vector2i in next:
		if not _unlocked.has(k):
			changed.append(k)
	for k: Vector2i in _unlocked:
		if not next.has(k):
			changed.append(k)
	if changed.is_empty():
		return
	_unlocked = next
	var cols := _ground_colors()
	for k in changed:
		_bake_region(_ground_image, cols, Rect2i(k * sector_size, Vector2i(sector_size, sector_size)).intersection(Rect2i(Vector2i.ZERO, map_size)))
	_ground_texture.update(_ground_image)
	_build_shore_curves()
	queue_redraw()


# --- Árvores-obstáculo ---

## Troca as árvores pelas da GameSim ([[x, y, tipo], ...]).
func set_trees(list: Array) -> void:
	_trees.clear()
	for t: Array in list:
		_trees[Vector2i(int(t[0]), int(t[1]))] = String(t[2])
	queue_redraw()


## Tipo da árvore no quadrado ("" = nenhuma).
func tree_at(cell: Vector2i) -> String:
	return _trees.get(cell, "")


func tree_count() -> Dictionary:
	var out := {"open": 0, "locked": 0}
	for c: Vector2i in _trees:
		out["locked" if is_locked(c) else "open"] += 1
	return out


## Sorteia as árvores do começo do jogo (data/obstacles.json): só na terra (não na areia nem na água),
## longe das construções e umas das outras, mais densas nas áreas bloqueadas. Sempre o mesmo sorteio (seed).
func generate_trees() -> Array:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(OBSTACLES_DATA))
	if not data is Dictionary:
		push_error("CityMap: não consegui ler %s" % OBSTACLES_DATA)
		return []
	var rng := RandomNumberGenerator.new()
	rng.seed = int(data.get("seed", 1))
	var gap := int(data.get("min_gap", 2))
	var keep := int(data.get("building_gap", 1))
	var variants: Dictionary = data.get("variants", {"tree_pine": 1})
	var total := 0.0
	for v: String in variants:
		total += float(variants[v])
	var taken := {}
	var out: Array = []
	for y in map_size.y:
		for x in map_size.x:
			var cell := Vector2i(x, y)
			var chance := float(data.get("density_locked" if is_locked(cell) else "density_open", 0.0))
			var roll := rng.randf()
			var pick := rng.randf() * total
			if roll >= chance or not _tree_fits(cell, keep, gap, taken):
				continue
			var kind := ""
			for v: String in variants:
				pick -= float(variants[v])
				kind = v
				if pick < 0.0:
					break
			taken[cell] = true
			out.append([x, y, kind])
	return out


func _tree_fits(cell: Vector2i, keep: int, gap: int, taken: Dictionary) -> bool:
	if ground_at(cell) != Ground.LAND:
		return false
	var reach := maxi(maxi(keep, gap - 1), 1)
	for dy in range(-reach, reach + 1):
		for dx in range(-reach, reach + 1):
			var c := cell + Vector2i(dx, dy)
			if not in_bounds(c):
				continue
			var d := maxi(absi(dx), absi(dy))
			if d <= keep and building_id_at(c) != NO_BUILDING:
				return false
			if d < gap and taken.has(c):
				return false
			# Nem colada na areia ou na água: o tronco fica sempre na grama.
			if d <= 1 and ground_at(c) != Ground.LAND:
				return false
	return true


## Texto que sobe e some sobre o quadrado (ex.: "+1 XP").
## row empilha vários textos da mesma ação (ex.: Ouro, XP e Energia de uma coleta).
func float_text(cell: Vector2i, text: String, color: Color, row: int = 0) -> void:
	_floats.append({"pos": cell_to_local(cell) + Vector2(0, -60 + row * 26), "text": text, "color": color, "t": 0.0})
	set_process(true)


func _process(delta: float) -> void:
	for f: Dictionary in _floats:
		f["t"] += delta
	_floats.assign(_floats.filter(func(f: Dictionary) -> bool: return f["t"] < 1.2))
	if _floats.is_empty():
		set_process(false)
	queue_redraw()


func ground_at(cell: Vector2i) -> int:
	return _ground[cell.y * map_size.x + cell.x] if in_bounds(cell) else Ground.LAND


## Monta a água, a praia e a encosta pelas medidas de data/terrain.json, com bordas retas na direção da grade.
func _build_terrain() -> void:
	_ground.resize(map_size.x * map_size.y)
	_ground.fill(Ground.LAND)
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(TERRAIN_DATA))
	if not data is Dictionary:
		push_error("CityMap: não consegui ler %s" % TERRAIN_DATA)
		return
	_terrain = data
	for y in map_size.y:
		for x in map_size.x:
			_ground[y * map_size.x + x] = _ground_at_point(Vector2(x + 0.5, y + 0.5))
	_build_ground_shapes()


## Chão num ponto da grade (borda do quadrado 0 = 0). A terra principal vai até land_right e land_bottom, com o canto
## entre os dois arredondado; a areia é a faixa em volta dela; depois de land_right a terra vai só até cliff_bottom (encosta).
func _ground_at_point(p: Vector2) -> int:
	if p.x >= _t("land_right") and p.y < _t("cliff_bottom"):
		return Ground.LAND
	var d := _shore_distance(p)
	if d <= 0.0:
		return Ground.LAND
	if d <= _t("beach_width"):
		return Ground.SAND
	return Ground.WATER


## Distância do ponto até a terra principal (0 ou menos = dentro dela).
func _shore_distance(p: Vector2) -> float:
	var r := _t("corner_radius")
	var dx := maxf(p.x - (_t("land_right") - r), 0.0)
	var dy := maxf(p.y - (_t("land_bottom") - r), 0.0)
	return Vector2(dx, dy).length() - r


func _t(key: String) -> float:
	return float(_terrain.get(key, 0.0))


## Contorno da terra principal afastado "grow" quadrados para fora (a curva vira uma sequência de pontos).
func _shore_outline(grow: float) -> PackedVector2Array:
	var r := _t("corner_radius")
	var c := Vector2(_t("land_right") - r, _t("land_bottom") - r)
	var pts := PackedVector2Array([Vector2(0, 0), Vector2(c.x + r + grow, 0)])
	for i in 17:
		pts.append(c + Vector2.from_angle(PI * 0.5 * i / 16.0) * (r + grow))
	pts.append(Vector2(0, c.y + r + grow))
	return pts


func _to_local_shape(pts: PackedVector2Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p in pts:
		out.append(grid_to_local(p - Vector2(0.5, 0.5)))
	return out


func _rect(x0: float, y0: float, x1: float, y1: float) -> PackedVector2Array:
	return PackedVector2Array([Vector2(x0, y0), Vector2(x1, y0), Vector2(x1, y1), Vector2(x0, y1)])


func _build_ground_shapes() -> void:
	_cliff_faces.clear()
	_grid_lines.clear()
	var w := float(map_size.x)
	var h := float(map_size.y)
	var land_x := _t("land_right")
	var cliff_y := _t("cliff_bottom")
	var beach := _t("beach_width")
	var map_rect := _rect(0, 0, w, h)
	var main_land := _shore_outline(0.0)
	var cliff_land := _rect(land_x, 0, w, cliff_y)
	var sand: Array[PackedVector2Array] = Geometry2D.intersect_polygons(_shore_outline(beach), map_rect)
	_ground_texture = _bake_ground_texture()
	_build_shore_curves()
	# Encosta: a face da terra que cai na água, virada para a frente da tela.
	var drop := Vector2(0, CLIFF_HEIGHT)
	var a := grid_to_local(Vector2(land_x + beach, cliff_y) - Vector2(0.5, 0.5))
	var b := grid_to_local(Vector2(w, cliff_y) - Vector2(0.5, 0.5))
	_cliff_faces.append(PackedVector2Array([a, b, b + drop, a + drop]))
	# Linhas da grade só na terra e na areia.
	var buildable: Array[PackedVector2Array] = [cliff_land]
	buildable.append_array(Geometry2D.intersect_polygons(main_land, map_rect))
	buildable.append_array(sand)
	for i in map_size.x + 1:
		_clip_grid_line(Vector2(i, 0), Vector2(i, h), buildable)
	for i in map_size.y + 1:
		_clip_grid_line(Vector2(0, i), Vector2(w, i), buildable)


## Curvas da praia por cima da textura (só quando a curva toda está liberada).
func _build_shore_curves() -> void:
	_shore_curves.clear()
	for curve in [[_t("beach_width"), "sand_wet", 4.0], [0.0, "land", 3.0]]:
		var arc := _shore_outline(float(curve[0])).slice(2, 19)
		var key := String(curve[1])
		if _is_unlocked_point(arc[0]) and _is_unlocked_point(arc[-1]):
			_shore_curves.append({"points": _to_local_shape(arc), "color": _color(key), "width": float(curve[2])})


func _color(key: String) -> Color:
	return Color(String(_terrain.get("colors", {}).get(key, "ff00ff")))


## Gera a textura do chão vista de cima (sem a inclinação), GROUND_TEXELS pontos por quadrado.
## Areia liberada: granulada longe da água, fina e clara perto dela, e uma faixa fina de areia molhada na beira.
func _bake_ground_texture() -> ImageTexture:
	_ground_image = Image.create_empty(map_size.x * GROUND_TEXELS, map_size.y * GROUND_TEXELS, false, Image.FORMAT_RGB8)
	_bake_region(_ground_image, _ground_colors(), Rect2i(Vector2i.ZERO, map_size))
	return ImageTexture.create_from_image(_ground_image)


func _ground_colors() -> Dictionary:
	var cols := {}
	for key in ["land", "land_locked", "sand_coarse", "sand_fine", "sand_wet", "sand_locked", "water", "water_locked"]:
		cols[key] = _color(key)
	return cols


## Pinta na imagem do chão os quadrados da área (em quadrados da grade).
func _bake_region(img: Image, cols: Dictionary, area: Rect2i) -> void:
	var e := 0.01
	for y in range(area.position.y, area.end.y):
		for x in range(area.position.x, area.end.x):
			# Quadrado todo de um chão só (sem areia liberada): pinta de uma vez; senão, ponto a ponto.
			var first := _texel_color(Vector2(x + e, y + e), cols, 0, 0)
			var uniform := not _is_sand_open(Vector2(x + 0.5, y + 0.5))
			for p in [Vector2(x + 1 - e, y + e), Vector2(x + e, y + 1 - e), Vector2(x + 1 - e, y + 1 - e), Vector2(x + 0.5, y + 0.5)]:
				if not uniform or _texel_color(p, cols, 0, 0) != first or _is_sand_open(p):
					uniform = false
					break
			if uniform:
				img.fill_rect(Rect2i(x * GROUND_TEXELS, y * GROUND_TEXELS, GROUND_TEXELS, GROUND_TEXELS), first)
				continue
			for ty in range(y * GROUND_TEXELS, (y + 1) * GROUND_TEXELS):
				for tx in range(x * GROUND_TEXELS, (x + 1) * GROUND_TEXELS):
					var p := Vector2((tx + 0.5) / GROUND_TEXELS, (ty + 0.5) / GROUND_TEXELS)
					img.set_pixel(tx, ty, _texel_color(p, cols, tx, ty))


func _is_sand_open(p: Vector2) -> bool:
	return _ground_at_point(p) == Ground.SAND and _is_unlocked_point(p)


## Cor de um ponto da textura do chão.
func _texel_color(p: Vector2, cols: Dictionary, tx: int, ty: int) -> Color:
	var open := _is_unlocked_point(p)
	match _ground_at_point(p):
		Ground.WATER:
			return cols["water"] if open else cols["water_locked"]
		Ground.SAND:
			if not open:
				return cols["sand_locked"]
			var beach := _t("beach_width")
			var d := _shore_distance(p)
			if d > beach - 0.45:
				return cols["sand_wet"]
			var t := clampf((d - beach * 0.45) / (beach * 0.35), 0.0, 1.0)
			# Grãos: pontos mais claros e mais escuros, que somem conforme a areia fica fina.
			var grain := (_hash_noise(tx, ty) - 0.5) * 0.16 * (1.0 - t)
			if _hash_noise(tx / 2, ty / 2 + 7919) > 0.93 and t < 0.6:
				grain -= 0.08
			var c: Color = cols["sand_coarse"].lerp(cols["sand_fine"], t)
			return Color(c.r + grain, c.g + grain, c.b + grain * 0.5)
	return cols["land"] if open else cols["land_locked"]


## Ruído fixo de 0 a 1 por ponto da textura (o mesmo a cada vez que o jogo abre).
func _hash_noise(x: int, y: int) -> float:
	var n := (x * 374761393 + y * 668265263) & 0x7fffffff
	n = ((n ^ (n >> 13)) * 1274126177) & 0x7fffffff
	return float(n & 0xffff) / 65535.0


func _clip_grid_line(from: Vector2, to: Vector2, shapes: Array[PackedVector2Array]) -> void:
	for shape in shapes:
		for part: PackedVector2Array in Geometry2D.intersect_polyline_with_polygon(PackedVector2Array([from, to]), shape):
			_grid_lines.append(_to_local_shape(part))


## Tira a construção do quadrado do mapa para ser movida (vale também para as únicas).
## Devolve {kind, cell, rot} ou {} se não havia construção.
func pick_up(cell: Vector2i) -> Dictionary:
	var id := building_id_at(cell)
	if id == NO_BUILDING:
		return {}
	var b: Dictionary = buildings[id]
	_erase(id)
	return {"kind": b["kind"], "cell": b["cell"], "rot": b["rot"]}


## Põe de volta no mapa (só na tela) a construção que estava sendo movida e foi largada; o lugar novo vai pela GameSim.
func put_down(origin: Vector2i, kind: int, rot: int = 0) -> bool:
	if not can_place(origin, kind, rot):
		return false
	_add_building(origin, kind, rot)
	return true


func _add_building(origin: Vector2i, kind: int, rot: int = 0, notify: bool = true) -> void:
	var id := _next_id
	_next_id += 1
	buildings[id] = {"kind": kind, "cell": origin, "size": kind_size(kind, rot), "rot": rot}
	_fill(origin, kind_size(kind, rot), id)
	if notify:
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
	# Chão (terra, areia e água), a encosta e a grade só onde dá para construir.
	# A textura vista de cima é inclinada para a grade isométrica.
	var half := tile_size * 0.5
	draw_set_transform_matrix(Transform2D(Vector2(half.x, half.y), Vector2(-half.x, half.y), grid_to_local(Vector2(-0.5, -0.5))))
	draw_texture_rect(_ground_texture, Rect2(Vector2.ZERO, Vector2(map_size)), false)
	draw_set_transform_matrix(Transform2D.IDENTITY)
	for curve in _shore_curves:
		draw_polyline(curve["points"], curve["color"], curve["width"], true)
	for face in _cliff_faces:
		draw_colored_polygon(face, _color("cliff"))
	for line in _grid_lines:
		draw_polyline(line, outline, 1.0)
	# Construções de trás para a frente (pelo canto de baixo da área), para uma não cobrir a outra errado.
	# As árvores-obstáculo entram na mesma ordem, como construções de 1 quadrado.
	var order := buildings.values()
	for c: Vector2i in _trees:
		order.append({"tree": _trees[c], "cell": c, "size": Vector2i.ONE})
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
		if not view.has_point(grid_to_local(center)):
			continue
		if b.has("tree"):
			_draw_tree(b["cell"], b["tree"])
		elif status.get(b["cell"], {}).get("site", false):
			_draw_site(b)
		else:
			_draw_building(b["cell"], b["kind"], 1.0, b["rot"])
			_draw_crop(b)
	while next_person < people.size():
		pedestrians.draw_walker(self, people[next_person])
		next_person += 1
	if expansion_mode:
		_draw_expansions()
	if in_bounds(hovered) and not expansion_mode:
		if preview_kind > EMPTY:
			var origin := origin_for(hovered, preview_kind, preview_rot)
			var ok := can_place(origin, preview_kind, preview_rot)
			_draw_bonus_area(origin, preview_kind, preview_rot)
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
			elif highlight_trees and _trees.has(hovered):
				# Sem ferramenta: a árvore sob o mouse fica destacada (clicar remove).
				var col := Color("ffd54f") if not is_locked(hovered) else Color("9e9e9e")
				var tile := _area(hovered, Vector2i.ONE)
				draw_colored_polygon(tile, Color(col, 0.35))
				draw_polyline(_closed(tile), col, 3.0)
				_draw_tree(hovered, _trees[hovered])
			else:
				draw_polyline(_closed(_area(hovered, Vector2i.ONE)), Color.WHITE, 2.0)
	_draw_overlays()
	var font := ThemeDB.fallback_font
	for f: Dictionary in _floats:
		var t: float = f["t"] / 1.2
		var pos: Vector2 = f["pos"] + Vector2(0, -40.0 * t)
		var w := font.get_string_size(f["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x
		var col: Color = f["color"]
		draw_string_outline(font, pos - Vector2(w * 0.5, 0), f["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, 6, Color(0.1, 0.1, 0.1, 1.0 - t))
		draw_string(font, pos - Vector2(w * 0.5, 0), f["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(col, 1.0 - t))
	draw_set_transform(Vector2.ZERO)


## Plantação de um terreno arado: cresce de pequena até o tamanho cheio; estragada fica escurecida.
func _draw_crop(b: Dictionary) -> void:
	var st: Dictionary = status.get(b["cell"], {})
	var art := String(st.get("crop_art", ""))
	if art == "":
		return
	var c := grid_to_local(Vector2(b["cell"]) + Vector2(b["size"]) * 0.5 - Vector2(0.5, 0.5))
	var k := 0.6 + 1.0 * float(st.get("grown", 0.0))
	draw_set_transform(c + Vector2(0, -6 * k), 0.0, Vector2(k, k))
	BuildingArt.draw(self, art)
	draw_set_transform(Vector2.ZERO)
	if st.get("withered", false):
		draw_colored_polygon(_area(b["cell"], b["size"]), Color(0.35, 0.22, 0.1, 0.55))


## Tamanho dos ícones e barrinhas: o mesmo na tela com qualquer zoom (com limites).
func _ui_scale() -> float:
	return clampf(1.0 / maxf(get_global_transform_with_canvas().get_scale().x, 0.05), 0.8, 3.0)


## Ponto acima do desenho da construção, onde ficam o balão e a barrinha.
func _top_of(b: Dictionary) -> Vector2:
	var s: Vector2i = b["size"]
	var c := grid_to_local(Vector2(b["cell"]) + Vector2(s) * 0.5 - Vector2(0.5, 0.5))
	return c + Vector2(0, -(s.x + s.y) * 0.38 * 30.0)


## Balões de coleta, barrinhas de progresso e o texto da construção sob o mouse.
func _draw_overlays() -> void:
	var k := _ui_scale()
	var font := ThemeDB.fallback_font
	var hovered_id := building_id_at(hovered) if in_bounds(hovered) else NO_BUILDING
	for id: int in buildings:
		var b: Dictionary = buildings[id]
		var st: Dictionary = status.get(b["cell"], {})
		var top := _top_of(b)
		if jobs.has(b["cell"]):
			_draw_job(top + Vector2(0, 10 * k), jobs[b["cell"]], k)
		elif String(st.get("icon", "")) != "":
			_draw_bubble(top, String(st["icon"]), k)
		if id == hovered_id and String(st.get("text", "")) != "" and not jobs.has(b["cell"]):
			var text := String(st["text"])
			var size := int(15 * k)
			var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
			var p := top + Vector2(-w * 0.5, 34 * k)
			draw_string_outline(font, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, int(6 * k), Color(0.1, 0.1, 0.1))
			draw_string(font, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color.WHITE)


## Balão branco com borda azul e a ponta para baixo, com o ícone dentro (moeda, saco de dinheiro ou Produtos).
func _draw_bubble(tip: Vector2, icon: String, k: float) -> void:
	var c := tip + Vector2(0, -30 * k)
	var r := 17.0 * k
	var border := Color("2f7fc1")
	draw_colored_polygon(PackedVector2Array([c + Vector2(-9 * k, 12 * k), c + Vector2(9 * k, 12 * k), tip]), border)
	draw_circle(c, r + 3 * k, border)
	draw_colored_polygon(PackedVector2Array([c + Vector2(-6 * k, 12 * k), c + Vector2(6 * k, 12 * k), tip + Vector2(0, -5 * k)]), Color.WHITE)
	draw_circle(c, r, Color.WHITE)
	var font := ThemeDB.fallback_font
	match icon:
		"coin":
			draw_circle(c, 11 * k, Color("e0a10a"))
			draw_circle(c, 8.5 * k, Color("ffd54f"))
			_center_text(font, c, "$", int(15 * k), Color("a66d00"))
		"bag":
			draw_circle(c + Vector2(0, 3 * k), 10 * k, Color("4e9a3a"))
			draw_colored_polygon(PackedVector2Array([c + Vector2(-5 * k, -6 * k), c + Vector2(5 * k, -6 * k), c + Vector2(3 * k, -11 * k), c + Vector2(-3 * k, -11 * k)]), Color("4e9a3a"))
			draw_line(c + Vector2(-5 * k, -6 * k), c + Vector2(5 * k, -6 * k), Color("2e6b22"), 2.0 * k)
			_center_text(font, c + Vector2(0, 3 * k), "$", int(13 * k), Color.WHITE)
		"build":
			# Martelo: canteiro de obras esperando o clique da próxima etapa.
			draw_line(c + Vector2(-8, 9) * k, c + Vector2(5, -4) * k, Color("8d6e63"), 4.0 * k)
			draw_colored_polygon(PackedVector2Array([c + Vector2(0, -11) * k, c + Vector2(11, 0) * k, c + Vector2(7, 4) * k, c + Vector2(-4, -7) * k]), Color("607d8b"))
		"ribbon":
			# Fita de inauguração.
			draw_line(c + Vector2(-12, 0) * k, c + Vector2(12, 0) * k, Color("e53935"), 4.0 * k)
			draw_colored_polygon(PackedVector2Array([c, c + Vector2(-7, 10) * k, c + Vector2(-2, 10) * k]), Color("c62828"))
			draw_colored_polygon(PackedVector2Array([c, c + Vector2(7, 10) * k, c + Vector2(2, 10) * k]), Color("c62828"))
			draw_circle(c, 4 * k, Color("ffd54f"))
		"road":
			# Aviso de construção sem rua: placa vermelha com um trecho de rua.
			draw_circle(c, 12 * k, Color("e53935"))
			draw_rect(Rect2(c - Vector2(8, 4) * k, Vector2(16, 8) * k), Color("5a5a62"))
			draw_line(c - Vector2(5, 0) * k, c + Vector2(5, 0) * k, Color("ffd54f"), 1.5 * k)
		"products":
			var box := Rect2(c - Vector2(10, 9) * k, Vector2(20, 18) * k)
			draw_rect(box, Color("c58b4c"))
			draw_rect(box, Color("7a4f24"), false, 2.0 * k)
			draw_line(box.position, box.end, Color("7a4f24"), 1.5 * k)
			draw_line(Vector2(box.position.x, box.end.y), Vector2(box.end.x, box.position.y), Color("7a4f24"), 1.5 * k)


func _center_text(font: Font, c: Vector2, text: String, size: int, color: Color) -> void:
	var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	draw_string(font, c + Vector2(-w * 0.5, size * 0.35), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)


## Barrinha escura com o progresso em amarelo e o nome da ação (ex.: "Arrecadando").
func _draw_job(c: Vector2, job: Dictionary, k: float) -> void:
	var size := Vector2(124, 24) * k
	var r := Rect2(c - size * 0.5, size)
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.2, 0.2, 0.22, 0.92)
	bg.set_corner_radius_all(int(12 * k))
	bg.border_color = Color(1, 1, 1, 0.85)
	bg.set_border_width_all(maxi(1, int(2 * k)))
	draw_style_box(bg, r)
	var inner := r.grow(-3 * k)
	inner.size.x *= clampf(float(job.get("progress", 0.0)), 0.0, 1.0)
	if inner.size.x > 1.0:
		var fill := StyleBoxFlat.new()
		fill.bg_color = Color("f5b301")
		fill.set_corner_radius_all(int(9 * k))
		draw_style_box(fill, inner)
	var font := ThemeDB.fallback_font
	var fs := int(15 * k)
	var text := String(job.get("label", ""))
	var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var p := Vector2(r.get_center().x - w * 0.5, r.get_center().y + fs * 0.35)
	draw_string_outline(font, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, int(4 * k), Color(0.1, 0.1, 0.1))
	draw_string(font, p, text, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color.WHITE)


## Árvore-obstáculo com o tronco no meio do quadrado. Cada uma varia um pouco de tamanho e de lado (pela posição).
func _draw_tree(cell: Vector2i, kind: String) -> void:
	var h := absi(cell.x * 73856093 ^ cell.y * 19349663)
	var k := 1.1 + float(h % 5) * 0.05
	var flip := -1.0 if (h / 5) % 2 == 1 else 1.0
	draw_set_transform(cell_to_local(cell) + Vector2(0, 4), 0.0, Vector2(k * flip, k))
	BuildingArt.draw(self, kind)
	draw_set_transform(Vector2.ZERO)


## Pedaços bloqueados de uma seção: a seção menos a área inicial, em até 4 retângulos.
func locked_parts(sector: Vector2i) -> Array[Rect2i]:
	var s := Rect2i(sector * sector_size, Vector2i(sector_size, sector_size)).intersection(Rect2i(Vector2i.ZERO, map_size))
	var cut := s.intersection(start_rect)
	if cut.get_area() == 0:
		return [s]
	var out: Array[Rect2i] = []
	# Faixas de cima e de baixo na largura toda; faixas da esquerda e da direita na altura do corte.
	if cut.position.y > s.position.y:
		out.append(Rect2i(s.position.x, s.position.y, s.size.x, cut.position.y - s.position.y))
	if cut.end.y < s.end.y:
		out.append(Rect2i(s.position.x, cut.end.y, s.size.x, s.end.y - cut.end.y))
	if cut.position.x > s.position.x:
		out.append(Rect2i(s.position.x, cut.position.y, cut.position.x - s.position.x, cut.size.y))
	if cut.end.x < s.end.x:
		out.append(Rect2i(cut.end.x, cut.position.y, s.end.x - cut.end.x, cut.size.y))
	return out


## Modo expansão: as seções que dá para comprar ficam marcadas; a seção sob o mouse mostra o preço.
func _draw_expansions() -> void:
	var font := ThemeDB.fallback_font
	var hovered_sector := sector_of(hovered) if in_bounds(hovered) else Vector2i(-99, -99)
	for sector in expansion_buyable:
		var on := sector == hovered_sector
		# Só a parte bloqueada da seção é marcada (a área inicial pode cobrir um pedaço dela).
		var parts := locked_parts(sector)
		var biggest := Rect2i()
		for r in parts:
			var o := Vector2(r.position) - Vector2(0.5, 0.5)
			var area := PackedVector2Array([
				grid_to_local(o), grid_to_local(o + Vector2(r.size.x, 0)),
				grid_to_local(o + Vector2(r.size)), grid_to_local(o + Vector2(0, r.size.y)),
			])
			draw_colored_polygon(area, Color(1, 0.84, 0.31, 0.32 if on else 0.14))
			draw_polyline(_closed(area), Color("ffd54f") if on else Color(1, 1, 1, 0.7), 4.0 if on else 2.0)
			if r.get_area() > biggest.get_area():
				biggest = r
		var c := grid_to_local(Vector2(biggest.position) - Vector2(0.5, 0.5) + Vector2(biggest.size) * 0.5)
		var text := "Comprar: %s de Ouro" % ResourceBar.format_number(expansion_price) if on else "Expansão"
		# O texto fica do mesmo tamanho na tela com qualquer zoom.
		var size := int((20 if on else 15) / maxf(get_global_transform_with_canvas().get_scale().x, 0.05))
		var w := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
		draw_string_outline(font, c - Vector2(w * 0.5, 0), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, 8, Color(0.1, 0.1, 0.1))
		draw_string(font, c - Vector2(w * 0.5, 0), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color("ffd54f") if on else Color.WHITE)


## Chão colorido da construção e o desenho dela por cima, do tamanho da área.
## Canteiro de obras: chão de terra, o prédio apagado por trás e andaimes de madeira na frente.
func _draw_site(b: Dictionary) -> void:
	var s: Vector2i = b["size"]
	var area := _area(b["cell"], s)
	draw_colored_polygon(area, Color("a1887f"))
	draw_polyline(_closed(area), Color("6d4c41"), 1.5)
	_draw_building(b["cell"], b["kind"], 0.35, b["rot"])
	var o := Vector2(b["cell"]) - Vector2(0.5, 0.5)
	var wood := Color("8d6e63")
	var h := 26.0 + 6.0 * maxf(s.x, s.y)
	for corner: Vector2 in [o + Vector2(s.x, 0), o + Vector2(s), o + Vector2(0, s.y)]:
		var p := grid_to_local(corner)
		draw_line(p, p + Vector2(0, -h), wood, 3.0)
	var a := grid_to_local(o + Vector2(s.x, 0))
	var m := grid_to_local(o + Vector2(s))
	var z := grid_to_local(o + Vector2(0, s.y))
	for f in [0.35, 0.7]:
		draw_line(a + Vector2(0, -h * f), m + Vector2(0, -h * f), wood, 2.5)
		draw_line(m + Vector2(0, -h * f), z + Vector2(0, -h * f), wood, 2.5)
	draw_line(a + Vector2(0, -h * 0.35), m + Vector2(0, -h * 0.7), Color(wood, 0.8), 1.5)
	draw_line(m + Vector2(0, -h * 0.35), z + Vector2(0, -h * 0.7), Color(wood, 0.8), 1.5)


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
## Decoração escolhida na loja: o quadrado colorido do alcance e, dentro dele, as construções que ganham o bônus
## (casas e negócios para o Ouro; terrenos arados para os animais). Um quadrado dentro já basta (DECIDIDO 2026-12-08).
func _draw_bonus_area(origin: Vector2i, kind: int, rot: int) -> void:
	var k: Dictionary = kinds[kind]
	var crop := int(k["crop_bonus"]) > 0
	if int(k["radius"]) <= 0 or (int(k["bonus"]) <= 0 and not crop):
		return
	var r := int(k["radius"])
	var area := Rect2i(origin, kind_size(kind, rot)).grow(r)
	var tint := Color(0.55, 0.85, 0.3) if crop else Color(1.0, 0.84, 0.2)
	draw_colored_polygon(_area(area.position, area.size), Color(tint, 0.18))
	draw_polyline(_closed(_area(area.position, area.size)), Color(tint, 0.9), 2.0)
	for id: int in buildings:
		var b: Dictionary = buildings[id]
		if not Rect2i(b["cell"], b["size"]).intersects(area) or not bonus_target.call(String(kinds[b["kind"]]["id"]), crop):
			continue
		draw_polyline(_closed(_area(b["cell"], b["size"])), Color(tint, 1.0), 3.0)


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
