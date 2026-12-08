class_name Pedestrians
extends Node2D
## Moradores andando pelas calçadas das ruas. Só visual: não muda o estado do jogo (GameSim) e não segue regra de jogo.
## Aparecem de tempos em tempos num ponto aleatório da calçada, andam de esquina em esquina e somem depois de um tempo.
## Quantos andam ao mesmo tempo depende da população das casas colocadas no mapa.
## Desempenho: nenhum nó por pessoa; o CityMap desenha só os que estão na tela, intercalados com as construções pela profundidade.
## Quando a cidade fica pesada (muita gente), cada entidade passa a valer GROUP_SIZE pessoas e aparece como um grupo andando.
## Clientes: de tempos em tempos, cada negócio que está recebendo clientes faz nascer um morador numa calçada próxima,
## que já nasce com o destino, anda pelas calçadas até a frente do negócio e some ao chegar (como no CityVille).

## Pessoas andando para cada morador das casas do mapa.
const WALKERS_PER_RESIDENT := 0.5
## A partir de quantas pessoas na rua elas passam a andar em grupos.
const GROUP_THRESHOLD := 150
## Quantas pessoas cada grupo representa.
const GROUP_SIZE := 10
## Teto de entidades (pessoas ou grupos) na cidade, para nunca travar.
const MAX_ENTITIES := 400
## Velocidade em quadrados do jogo por segundo.
const SPEED := 0.55
## Distância da faixa de calçada até a borda da rua: meio ladrilho (o meio do ladrilho de 0,5).
const LANE := 0.25
## Tamanho do bonequinho: ~18 px de altura no zoom 100%, um pouco mais que um ladrilho da calçada.
const FIGURE_SCALE := 1.6
const SHIRTS: Array[Color] = [Color("e53935"), Color("1e88e5"), Color("43a047"), Color("fdd835"), Color("8e24aa"), Color("fb8c00"), Color("00acc1"), Color("f06292")]
## Segundos entre um cliente e outro de cada negócio (sorteado entre os dois).
const SHOP_INTERVAL := Vector2(4.0, 9.0)
## Clientes indo ao mesmo negócio ao mesmo tempo, no máximo.
const SHOP_MAX_EACH := 2
## Teto de clientes andando na cidade inteira.
const SHOP_MAX := 60
## Distância (em trechos de calçada) de onde o cliente nasce até o negócio.
const SHOP_HOPS := Vector2i(3, 10)
## Distância máxima, em quadrados, da calçada até a beira do negócio para servir de entrada.
const SHOP_REACH := 1.5
const SKINS: Array[Color] = [Color("f5cba7"), Color("d7a17a"), Color("a5714c"), Color("6d4530")]

@export var map: CityMap
## Retângulos (na grade) dos negócios que estão recebendo clientes; a cena principal liga isso à GameSim.
var shop_targets: Callable = func() -> Array[Rect2i]: return []

## Pontos de esquina da calçada (em quadrados do jogo) e vizinhos de cada um.
var _nodes: PackedVector2Array = PackedVector2Array()
var _links: Array[PackedInt32Array] = []
## Entidades andando: {from, to, t, life, shirt, skin, group, phase}.
## Clientes têm ainda: shop (canto do negócio), path (esquinas que faltam), end (ponto na beira do negócio) e final (último trecho).
var _walkers: Array[Dictionary] = []
## Negócios recebendo clientes (relidos a cada segundo) e quanto falta para o próximo cliente de cada um.
var _shops: Array[Rect2i] = []
var _shop_wait: Dictionary = {}
var _shop_refresh := 0.0
var _target_people := 0
var _spawn_wait := 0.0
var _rng := RandomNumberGenerator.new()


func _ready() -> void:
	_rng.randomize()
	if map:
		map.pedestrians = self
		map.buildings_changed.connect(_rebuild)
		_rebuild()


## Monta o caminho das calçadas a partir das ruas do mapa e recalcula quantos moradores andam.
func _rebuild() -> void:
	_nodes = PackedVector2Array()
	_links.clear()
	var index := {}
	var people := 0
	for b: Dictionary in map.buildings.values():
		people += int(map.kinds[b["kind"]].get("population", 0))
		if map.kinds[b["kind"]]["art"] != "road":
			continue
		var o: Vector2 = Vector2(b["cell"]) - Vector2(0.5, 0.5)
		var s: Vector2 = Vector2(b["size"])
		# As 4 esquinas de calçada da rua: NO, NE, SE, SO (x cresce para leste, y para sul na grade).
		var c := [o + Vector2(LANE, LANE), o + Vector2(s.x - LANE, LANE), o + Vector2(s.x - LANE, s.y - LANE), o + Vector2(LANE, s.y - LANE)]
		var ids: Array[int] = []
		for p: Vector2 in c:
			ids.append(_node_id(p, index))
		var cell: Vector2i = b["cell"]
		var size: Vector2i = b["size"]
		var open_n := _road_at(cell + Vector2i(size.x / 2, -1))
		var open_e := _road_at(cell + Vector2i(size.x, size.y / 2))
		var open_s := _road_at(cell + Vector2i(size.x / 2, size.y))
		var open_w := _road_at(cell + Vector2i(-1, size.y / 2))
		# Lado fechado: a calçada corre de uma esquina à outra. Lado aberto: emenda com a calçada da rua vizinha.
		if not open_n:
			_link(ids[0], ids[1])
		if not open_e:
			_link(ids[1], ids[2])
		if not open_s:
			_link(ids[2], ids[3])
		if not open_w:
			_link(ids[3], ids[0])
	# Emenda as esquinas de ruas vizinhas (ficam a meio quadrado de distância, na mesma faixa).
	for i in _nodes.size():
		for d: Vector2 in [Vector2(LANE * 2, 0), Vector2(0, LANE * 2)]:
			var j: int = index.get(_key(_nodes[i] + d), -1)
			if j >= 0:
				_link(i, j)
	_target_people = int(people * WALKERS_PER_RESIDENT)
	# Caminho mudou: quem estava num trecho que sumiu é tirado.
	var kept: Array[Dictionary] = []
	for w in _walkers:
		# Clientes têm o caminho inteiro calculado: com as calçadas mudadas, somem e nascem de novo.
		if w.has("shop"):
			continue
		if w["from"] < _nodes.size() and w["to"] < _nodes.size() and _links[w["from"]].has(w["to"]):
			kept.append(w)
	_walkers = kept


func _road_at(cell: Vector2i) -> bool:
	return map.in_bounds(cell) and map.kinds[map.get_kind(cell)]["art"] == "road"


func _key(p: Vector2) -> Vector2i:
	return Vector2i(roundi(p.x * 4.0), roundi(p.y * 4.0))


func _node_id(p: Vector2, index: Dictionary) -> int:
	var k := _key(p)
	if index.has(k):
		return index[k]
	_nodes.append(p)
	_links.append(PackedInt32Array())
	index[k] = _nodes.size() - 1
	return _nodes.size() - 1


func _link(a: int, b: int) -> void:
	if a == b or _links[a].has(b):
		return
	_links[a].append(b)
	_links[b].append(a)


## Andam em grupo quando a gente na rua passa do limite.
func is_grouped() -> bool:
	return _target_people > GROUP_THRESHOLD


func _target_entities() -> int:
	var n := _target_people / GROUP_SIZE if is_grouped() else _target_people
	return mini(n, MAX_ENTITIES)


func _process(delta: float) -> void:
	if _nodes.is_empty():
		_walkers.clear()
		return
	var grouped := is_grouped()
	# Aparecem aos poucos, em intervalos aleatórios, até chegar à quantidade da cidade.
	# Ao trocar entre pessoas e grupos, os do jeito antigo não somem de uma vez: andam até acabar o tempo deles.
	var same := 0
	for w in _walkers:
		if w["group"] == grouped and not w.has("shop"):
			same += 1
	_spawn_wait -= delta
	if _spawn_wait <= 0.0 and same < _target_entities() and _walkers.size() < MAX_ENTITIES:
		_spawn(grouped)
		_spawn_wait = _rng.randf_range(0.2, 1.2)
	_spawn_shoppers(delta)
	var alive: Array[Dictionary] = []
	for w in _walkers:
		# Os do jeito antigo envelhecem 4x mais rápido para a troca não demorar.
		w["life"] -= delta * (1.0 if w["group"] == grouped else 4.0)
		w["phase"] += delta * 8.0
		var leg := _leg(w)
		var length := maxf(leg[0].distance_to(leg[1]), 0.01)
		w["t"] += SPEED * delta / length
		while w["t"] >= 1.0:
			w["t"] -= 1.0
			if w.has("shop"):
				if not _next_shop_leg(w):
					w["life"] = 0.0
					break
			else:
				_next_leg(w)
		if w["life"] > 0.0:
			alive.append(w)
	_walkers = alive
	# O mapa desenha os moradores junto com as construções, na ordem de profundidade.
	map.queue_redraw()


func _spawn(grouped: bool) -> void:
	var from := _rng.randi_range(0, _nodes.size() - 1)
	if _links[from].is_empty():
		return
	var to := _links[from][_rng.randi_range(0, _links[from].size() - 1)]
	_walkers.append({
		"from": from, "to": to, "t": _rng.randf(), "life": _rng.randf_range(20.0, 60.0),
		"shirt": _rng.randi_range(0, SHIRTS.size() - 1), "skin": _rng.randi_range(0, SKINS.size() - 1),
		"group": grouped, "phase": _rng.randf() * TAU,
	})


## Começo e fim do trecho que a entidade está andando (em quadrados do jogo).
func _leg(w: Dictionary) -> PackedVector2Array:
	var a := _nodes[w["from"]]
	var b: Vector2 = w["end"] if w.get("final", false) else _nodes[w["to"]]
	return PackedVector2Array([a, b])


## Cliente chegou numa esquina: segue o caminho; no fim, anda até a beira do negócio. Devolve false quando chegou (some).
func _next_shop_leg(w: Dictionary) -> bool:
	if w["final"]:
		return false
	var path: Array = w["path"]
	if path.is_empty():
		w["from"] = w["to"]
		w["final"] = true
	else:
		w["from"] = w["to"]
		w["to"] = path.pop_front()
	return true


## A cada intervalo, cada negócio que recebe clientes faz nascer um cliente numa calçada próxima.
func _spawn_shoppers(delta: float) -> void:
	_shop_refresh -= delta
	if _shop_refresh <= 0.0:
		_shop_refresh = 1.0
		_shops = shop_targets.call()
	var going := {}
	var total := 0
	for w in _walkers:
		if w.has("shop"):
			going[w["shop"]] = int(going.get(w["shop"], 0)) + 1
			total += 1
	var waits := {}
	for r in _shops:
		var wait: float = float(_shop_wait.get(r.position, _rng.randf_range(0.5, 3.0))) - delta
		if wait <= 0.0:
			wait = _rng.randf_range(SHOP_INTERVAL.x, SHOP_INTERVAL.y)
			if int(going.get(r.position, 0)) < SHOP_MAX_EACH and total < SHOP_MAX and _spawn_shopper(r):
				total += 1
		waits[r.position] = wait
	_shop_wait = waits


## Cria um cliente do negócio r: nasce numa esquina a alguns trechos da entrada e já sabe o caminho até lá.
func _spawn_shopper(r: Rect2i) -> bool:
	var area := Rect2(Vector2(r.position) - Vector2(0.5, 0.5), Vector2(r.size))
	# Entrada: a esquina de calçada mais perto da beira do negócio.
	var target := -1
	var best := SHOP_REACH
	for i in _nodes.size():
		var d := _nodes[i].distance_to(_closest_in(area, _nodes[i]))
		if d <= best and not _links[i].is_empty():
			best = d
			target = i
	if target < 0:
		return false
	# Distância de cada esquina até a entrada, andando pelas calçadas (busca em largura a partir da entrada).
	var dist := {target: 0}
	var parent := {}
	var queue: Array[int] = [target]
	var far: Array[int] = []
	var near: Array[int] = []
	while not queue.is_empty():
		var n: int = queue.pop_front()
		var dn: int = dist[n]
		if dn >= SHOP_HOPS.x:
			far.append(n)
		elif dn > 0:
			near.append(n)
		if dn >= SHOP_HOPS.y:
			continue
		for m in _links[n]:
			if not dist.has(m):
				dist[m] = dn + 1
				parent[m] = n
				queue.append(m)
	var pool := far if not far.is_empty() else near
	if pool.is_empty():
		return false
	var start: int = pool[_rng.randi_range(0, pool.size() - 1)]
	var path: Array[int] = []
	var n := start
	while n != target:
		n = parent[n]
		path.append(n)
	var to: int = path.pop_front()
	_walkers.append({
		"from": start, "to": to, "t": 0.0, "life": 300.0,
		"shirt": _rng.randi_range(0, SHIRTS.size() - 1), "skin": _rng.randi_range(0, SKINS.size() - 1),
		"group": false, "phase": _rng.randf() * TAU,
		"shop": r.position, "path": path, "end": _closest_in(area, _nodes[target]), "final": false,
	})
	return true


func _closest_in(area: Rect2, p: Vector2) -> Vector2:
	return Vector2(clampf(p.x, area.position.x, area.end.x), clampf(p.y, area.position.y, area.end.y))


## Chegou na esquina: segue para um vizinho ao acaso, sem voltar (a não ser num beco sem saída).
func _next_leg(w: Dictionary) -> void:
	var here: int = w["to"]
	var options := _links[here]
	var next: int = w["from"]
	if options.size() > 1:
		next = options[_rng.randi_range(0, options.size() - 1)]
		while next == w["from"]:
			next = options[_rng.randi_range(0, options.size() - 1)]
	w["from"] = here
	w["to"] = next


## Moradores dentro do retângulo visível (coordenadas do mapa), do fundo para a frente: [{depth, pos, walker}].
## depth = x + y na grade, na mesma régua que o mapa usa para ordenar as construções.
func visible_walkers(view: Rect2) -> Array[Dictionary]:
	var out: Array[Dictionary] = []
	for w in _walkers:
		var leg := _leg(w)
		var g: Vector2 = leg[0].lerp(leg[1], w["t"])
		var p := map.grid_to_local(g)
		if view.has_point(p):
			out.append({"depth": g.x + g.y, "pos": p, "walker": w})
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return a["depth"] < b["depth"])
	return out


## Desenha um morador (ou grupo) da lista de visible_walkers no CanvasItem do mapa.
func draw_walker(ci: CanvasItem, item: Dictionary) -> void:
	var w: Dictionary = item["walker"]
	if w["group"]:
		_draw_group(ci, item["pos"], w)
	else:
		_draw_person(ci, item["pos"], SHIRTS[w["shirt"]], SKINS[w["skin"]], w["phase"])


## Bonequinho de ~11 px (vezes FIGURE_SCALE): pernas que alternam ao andar, corpo com a cor da camisa e cabeça.
func _draw_person(ci: CanvasItem, p: Vector2, shirt: Color, skin: Color, phase: float) -> void:
	var step := sin(phase) * 1.5
	ci.draw_set_transform(p, 0.0, Vector2.ONE * FIGURE_SCALE)
	ci.draw_line(Vector2(-1, -3), Vector2(-1 + step, 0), Color("37474f"), 1.4)
	ci.draw_line(Vector2(1, -3), Vector2(1 - step, 0), Color("37474f"), 1.4)
	ci.draw_rect(Rect2(Vector2(-2.2, -8), Vector2(4.4, 5.5)), shirt)
	ci.draw_circle(Vector2(0, -9.8), 2.0, skin)
	ci.draw_set_transform(Vector2.ZERO)


## Grupo: uma entidade que vale por GROUP_SIZE pessoas, desenhada como 5 bonequinhos juntos.
func _draw_group(ci: CanvasItem, p: Vector2, w: Dictionary) -> void:
	var offsets := [Vector2(-9, -3), Vector2(0, -4), Vector2(9, -3), Vector2(-4, 3), Vector2(5, 3)]
	for i in offsets.size():
		var shirt := SHIRTS[(int(w["shirt"]) + i * 3) % SHIRTS.size()]
		var skin := SKINS[(int(w["skin"]) + i) % SKINS.size()]
		_draw_person(ci, p + offsets[i], shirt, skin, float(w["phase"]) + i)


## Para a ponte de depuração: quantas entidades andam, quantas pessoas elas representam e se estão em grupo.
func debug_state() -> Dictionary:
	var grouped := is_grouped()
	return {
		"entities": _walkers.size(),
		"people_walking": _walkers.reduce(func(acc: int, w: Dictionary) -> int: return acc + (GROUP_SIZE if w["group"] else 1), 0),
		"target_people": _target_people,
		"grouped": grouped,
		"sidewalk_points": _nodes.size(),
		"shoppers": _walkers.filter(func(w: Dictionary) -> bool: return w.has("shop")).size(),
		"shops_receiving": _shops.size(),
	}
