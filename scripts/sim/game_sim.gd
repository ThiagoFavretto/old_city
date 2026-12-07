class_name GameSim
extends Node
## Simulação do jogo: dona do estado da cidade e única que aplica as regras.
## A interface só lê o estado e pede ações com `execute()`. Na fase online, o servidor
## (TypeScript) faz este papel com o mesmo formato de estado e de ação
## (docs/design/online-e-servidor.md).

signal state_changed

const SAVE_VERSION := 4
const SAVE_PATH := "user://city_save.json"
const RESOURCES_DATA := "res://data/resources.json"
const NEIGHBORS_DATA := "res://data/neighbors.json"
const EXPANSIONS_DATA := "res://data/expansions.json"
const OBSTACLES_DATA := "res://data/obstacles.json"
const SHOP_DATA := "res://data/shop.json"
const START_DATA := "res://data/start_city.json"
const RESOURCE_KEYS: Array[String] = ["gold", "cash", "energy", "energy_max", "products", "products_max", "xp", "level"]

## Estado serializável: só tipos simples (números, textos, listas, dicionários).
var state: Dictionary = {}
## Protótipo (pedido do Thiago, 2026-12-07): o jogo começa sempre zerado, com a cidade inicial,
## sem carregar nem gravar o save. Volte para true quando o save for usado de novo.
const USE_SAVE := false

## Desligue em testes para não gravar arquivo.
var autosave := USE_SAVE

var _xp_to_next_level: Array[int] = []
## Regras das expansões (data/expansions.json) e das árvores-obstáculo (data/obstacles.json).
var _expansions := {}
var _obstacles := {}
## Itens da loja por id (data/shop.json), para validar as construções.
var _shop_items := {}
## Relógio em segundos Unix. Testes podem trocar por um relógio falso.
var _clock: Callable = func() -> int: return int(Time.get_unix_time_from_system())


func _ready() -> void:
	_load_balance()
	if not USE_SAVE or not load_game():
		new_game()


## Horário atual da simulação, em segundos Unix. Cronômetros guardam horários, nunca contam quadros.
func now() -> int:
	return _clock.call()


func set_clock(clock: Callable) -> void:
	_clock = clock


# --- Ações ---

## Aplica uma ação do jogador, ex.: {"action": "collect", "building": 12}.
## Devolve {"ok": true} ou {"ok": false, "error": "..."}; o estado só muda se ok.
func execute(command: Dictionary) -> Dictionary:
	var result: Dictionary
	match String(command.get("action", "")):
		"debug_set_resource":
			result = _debug_set_resource(command)
		"remove_neighbor":
			result = _remove_neighbor(command)
		"add_neighbor":
			result = _add_neighbor(command)
		"spawn_trees":
			result = _spawn_trees(command)
		"clear_tree":
			result = _clear_tree(command)
		"buy_expansion":
			result = _buy_expansion(command)
		"place_building":
			result = _place_building(command)
		"remove_building":
			result = _remove_building(command)
		"move_building":
			result = _move_building(command)
		"rotate_building":
			result = _rotate_building(command)
		_:
			result = _fail("ação desconhecida: %s" % command.get("action", ""))
	if result.get("ok", false):
		state["updated_at"] = now()
		if autosave:
			save_game()
		state_changed.emit()
	return result


## Só para a ponte de depuração e testes: muda um recurso direto.
func _debug_set_resource(command: Dictionary) -> Dictionary:
	var key := String(command.get("key", ""))
	if not key in RESOURCE_KEYS:
		return _fail("recurso desconhecido: %s" % key)
	state["resources"][key] = int(command.get("value", 0))
	return {"ok": true}


## Tira um vizinho da lista, ex.: {"action": "remove_neighbor", "id": "bot_lia"}.
func _remove_neighbor(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	var list: Array = state["neighbors"]
	for i in list.size():
		if list[i]["id"] == id:
			list.remove_at(i)
			return {"ok": true}
	return _fail("vizinho não encontrado: %s" % id)


## Traz de volta um bot que foi removido, ex.: {"action": "add_neighbor", "id": "bot_lia"}.
## Na fase online, também vai adicionar amigos da Steam.
func _add_neighbor(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	for bot: Dictionary in available_bots():
		if bot["id"] == id:
			state["neighbors"].append(bot)
			return {"ok": true}
	return _fail("bot indisponível: %s" % id)


## Põe as árvores-obstáculo do começo do jogo, ex.: {"action": "spawn_trees", "trees": [[x, y, "tree_pine"], ...]}.
## Só vale uma vez por cidade (jogo novo ou save de antes das árvores). O sorteio é do mapa (CityMap.generate_trees),
## que conhece o chão e a cidade inicial; na fase online, o servidor sorteia.
func _spawn_trees(command: Dictionary) -> Dictionary:
	if state.has("trees"):
		return _fail("a cidade já tem árvores")
	var list: Array = []
	for t: Variant in command.get("trees", []):
		if t is Array and t.size() >= 3:
			list.append([int(t[0]), int(t[1]), String(t[2])])
	state["trees"] = list
	return {"ok": true}


## Remove uma árvore-obstáculo, ex.: {"action": "clear_tree", "cell": [x, y]}.
## Gasta Energia, dá XP e só vale em seção liberada.
func _clear_tree(command: Dictionary) -> Dictionary:
	var cell: Array = command.get("cell", [])
	if cell.size() < 2:
		return _fail("quadrado inválido")
	var x := int(cell[0])
	var y := int(cell[1])
	var index := -1
	var list: Array = trees()
	for i in list.size():
		if int(list[i][0]) == x and int(list[i][1]) == y:
			index = i
			break
	if index < 0:
		return _fail("não há árvore nesse quadrado")
	if not is_cell_unlocked(x, y):
		return _fail("área bloqueada")
	var res := resources()
	var cost := tree_energy()
	if int(res["energy"]) < cost:
		return _fail("sem energia")
	res["energy"] = int(res["energy"]) - cost
	# Subir de nível pelo XP ainda está EM ABERTO (docs/design/progressao-e-expansao.md): por enquanto só acumula.
	res["xp"] = int(res["xp"]) + tree_xp()
	list.remove_at(index)
	return {"ok": true}


## Compra uma expansão do terreno, ex.: {"action": "buy_expansion", "sector": [4, 2]}.
## A seção precisa estar bloqueada e encostar (lado com lado) numa seção liberada.
func _buy_expansion(command: Dictionary) -> Dictionary:
	var s: Array = command.get("sector", [])
	if s.size() < 2:
		return _fail("seção inválida")
	var sector := Vector2i(int(s[0]), int(s[1]))
	if not can_buy_sector(sector):
		return _fail("essa seção não pode ser comprada")
	var price := expansion_price()
	var res := resources()
	if int(res["gold"]) < price:
		return _fail("sem ouro")
	res["gold"] = int(res["gold"]) - price
	state["expansions"].append([sector.x, sector.y])
	return {"ok": true}


# --- Construções do mapa ---
# Cada construção é {"id": id da loja, "cell": [x, y] (canto de cima), "rot": 0 ou 1}.
# A geometria (área livre, terra ou água, área liberada, árvores) é conferida pelo mapa (CityMap.can_place)
# antes de pedir a ação; na fase online o servidor também confere. PROTÓTIPO: construir ainda não custa nada.

## Coloca uma construção da loja, ex.: {"action": "place_building", "id": "road", "cell": [30, 31], "rot": 0}.
func _place_building(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	var item: Dictionary = _shop_items.get(id, {})
	if item.is_empty() or not item.get("paint", false):
		return _fail("construção desconhecida: %s" % id)
	if item.get("unique", false):
		return _fail("construção única não é colocada de novo")
	var cell := _cell_arg(command.get("cell", []))
	if cell.x < 0 or building_index_at(cell) >= 0:
		return _fail("lugar inválido")
	state["buildings"].append({"id": id, "cell": [cell.x, cell.y], "rot": int(command.get("rot", 0)) % 2})
	return {"ok": true}


## Remove a construção com o canto de cima em cell, ex.: {"action": "remove_building", "cell": [30, 31]}.
func _remove_building(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0:
		return _fail("não há construção nesse lugar")
	if _shop_items.get(buildings()[i]["id"], {}).get("unique", false):
		return _fail("construção única não pode ser removida")
	buildings().remove_at(i)
	return {"ok": true}


## Move uma construção (vale também para as únicas), ex.: {"action": "move_building", "from": [30, 31], "to": [40, 20], "rot": 1}.
func _move_building(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("from", [])))
	var to := _cell_arg(command.get("to", []))
	if i < 0 or to.x < 0:
		return _fail("não há construção nesse lugar")
	var b: Dictionary = buildings()[i]
	b["cell"] = [to.x, to.y]
	b["rot"] = int(command.get("rot", b["rot"])) % 2
	return {"ok": true}


## Gira uma construção no lugar, ex.: {"action": "rotate_building", "cell": [30, 31], "rot": 1}.
func _rotate_building(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0:
		return _fail("não há construção nesse lugar")
	buildings()[i]["rot"] = int(command.get("rot", 0)) % 2
	return {"ok": true}


func _cell_arg(value: Variant) -> Vector2i:
	if value is Array and value.size() >= 2:
		return Vector2i(int(value[0]), int(value[1]))
	return Vector2i(-1, -1)


func _fail(message: String) -> Dictionary:
	return {"ok": false, "error": message}


# --- Leitura (a interface usa estas funções, nunca muda o estado) ---

func resources() -> Dictionary:
	return state.get("resources", {})


## XP que falta acumular no nível atual para subir (0 = nível máximo da tabela).
## O jogo começa no nível 0, então a posição na tabela é o próprio nível.
func xp_needed() -> int:
	var i: int = int(resources().get("level", 0))
	return _xp_to_next_level[i] if i >= 0 and i < _xp_to_next_level.size() else 0


## Progresso do nível atual, de 0.0 a 1.0.
func level_progress() -> float:
	var needed := xp_needed()
	return 1.0 if needed <= 0 else clampf(float(resources().get("xp", 0)) / needed, 0.0, 1.0)


## População atual e máxima. Não é um dos 5 recursos (docs/design/recursos.md).
func population() -> Dictionary:
	return {"current": int(state.get("population", 0)), "max": int(state.get("population_max", 0))}


## Vizinhos: [{id, name, level, avatar, bot}]. Na fase local são bots (docs/design/interface.md).
func neighbors() -> Array:
	return state.get("neighbors", [])


## Bots que não estão na lista de vizinhos (foram removidos) e podem ser adicionados de novo.
func available_bots() -> Array:
	var current := {}
	for n: Dictionary in neighbors():
		current[n["id"]] = true
	return _default_neighbors().filter(func(bot: Dictionary) -> bool: return not current.has(bot["id"]))


## Construções do mapa: [{id, cell: [x, y], rot}, ...].
func buildings() -> Array:
	return state.get("buildings", [])


## Posição na lista da construção com o canto de cima em cell (-1 = nenhuma).
func building_index_at(cell: Vector2i) -> int:
	var list := buildings()
	for i in list.size():
		if int(list[i]["cell"][0]) == cell.x and int(list[i]["cell"][1]) == cell.y:
			return i
	return -1


## Árvores-obstáculo do mapa: [[x, y, tipo], ...]. Vazia se ainda não foram sorteadas (veja has_trees).
func trees() -> Array:
	return state.get("trees", [])


func has_trees() -> bool:
	return state.has("trees")


func tree_energy() -> int:
	return int(_obstacles.get("energy", 1))


func tree_xp() -> int:
	return int(_obstacles.get("xp", 1))


func sector_size() -> int:
	return int(_expansions.get("sector_size", 16))


func sector_of(x: int, y: int) -> Vector2i:
	return Vector2i(floori(float(x) / sector_size()), floori(float(y) / sector_size()))


## Área liberada num jogo novo, em quadrados (start_area de data/expansions.json). Não segue as seções.
func start_rect() -> Rect2i:
	var a: Array = _expansions.get("start_area", [0, 0, 0, 0])
	return Rect2i(int(a[0]), int(a[1]), int(a[2]), int(a[3]))


## O quadrado está liberado: na área inicial ou numa seção comprada.
func is_cell_unlocked(x: int, y: int) -> bool:
	return start_rect().has_point(Vector2i(x, y)) or is_sector_unlocked(sector_of(x, y))


func _sector_rect(sector: Vector2i) -> Rect2i:
	return Rect2i(sector * sector_size(), Vector2i(sector_size(), sector_size()))


## Seções compradas nas expansões: [[sx, sy], ...] (a área inicial não conta).
func unlocked_sectors() -> Array:
	return state.get("expansions", [])


func is_sector_unlocked(sector: Vector2i) -> bool:
	for s: Array in unlocked_sectors():
		if int(s[0]) == sector.x and int(s[1]) == sector.y:
			return true
	return false


## Não comprada, com parte bloqueada, dentro do mapa e encostada na área inicial ou numa seção comprada.
func can_buy_sector(sector: Vector2i) -> bool:
	var count: Array = _expansions.get("sectors", [6, 6])
	if sector.x < 0 or sector.y < 0 or sector.x >= int(count[0]) or sector.y >= int(count[1]):
		return false
	if is_sector_unlocked(sector):
		return false
	var rect := _sector_rect(sector)
	if start_rect().encloses(rect):
		return false
	if start_rect().intersects(rect):
		return true
	for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
		if is_sector_unlocked(sector + d):
			return true
	return false


## Seções que podem ser compradas agora.
func buyable_sectors() -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var count: Array = _expansions.get("sectors", [6, 6])
	for sy in int(count[1]):
		for sx in int(count[0]):
			if can_buy_sector(Vector2i(sx, sy)):
				out.append(Vector2i(sx, sy))
	return out


## Preço em Ouro da próxima expansão (sobe a cada compra).
func expansion_price() -> int:
	var prices: Array = _expansions.get("prices", [0])
	var bought := unlocked_sectors().size()
	return int(prices[clampi(bought, 0, prices.size() - 1)])


## Cidade de um jogador novo (data/start_city.json), com a posição somada a "origin".
func _start_buildings() -> Array:
	var data := _read_json(START_DATA)
	var o: Array = data.get("origin", [0, 0])
	var out: Array = []
	for entry: Dictionary in data.get("buildings", []):
		var c: Array = entry.get("cell", [0, 0])
		out.append({"id": String(entry.get("id", "")), "cell": [int(o[0]) + int(c[0]), int(o[1]) + int(c[1])], "rot": int(entry.get("rot", 0)) % 2})
	return out


# --- Novo jogo, save e load ---

func new_game() -> void:
	var data := _read_json(RESOURCES_DATA)
	var start: Dictionary = data.get("start", {})
	var res := {}
	for key in RESOURCE_KEYS:
		res[key] = int(start.get(key, 1 if key == "level" else 0))
	var pop: Dictionary = data.get("population_start", {})
	state = {
		"version": SAVE_VERSION,
		"created_at": now(),
		"updated_at": now(),
		"resources": res,
		"population": int(pop.get("population", 0)),
		"population_max": int(pop.get("population_max", 0)),
		"neighbors": _default_neighbors(),
		"buildings": _start_buildings(),
		"expansions": [],
	}
	if autosave:
		save_game()
	state_changed.emit()


## Grava com segurança: arquivo temporário, guarda o anterior como .bak e renomeia.
func save_game(path: String = SAVE_PATH) -> Error:
	var tmp := path + ".tmp"
	var f := FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		return FileAccess.get_open_error()
	if not f.store_string(JSON.stringify(state, "\t")):
		return ERR_FILE_CANT_WRITE
	f.close()
	if FileAccess.file_exists(path):
		DirAccess.rename_absolute(path, path + ".bak")
	return DirAccess.rename_absolute(tmp, path)


## Carrega o save (ou o .bak, se o principal estiver corrompido). Devolve false se não houver save válido.
func load_game(path: String = SAVE_PATH) -> bool:
	for p: String in [path, path + ".bak"]:
		if not FileAccess.file_exists(p):
			continue
		var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(p))
		if data is Dictionary and data.has("version") and data.has("resources"):
			if int(data["version"]) > SAVE_VERSION:
				push_error("GameSim: save de versão mais nova (%d)" % int(data["version"]))
				return false
			state = _normalize(data)
			state_changed.emit()
			return true
	return false


## O JSON da Godot lê todo número como float; volta os inteiros para int.
func _normalize(data: Dictionary) -> Dictionary:
	data["version"] = int(data["version"])
	var old_version: int = data["version"]
	for key: String in ["created_at", "updated_at"]:
		data[key] = int(data.get(key, 0))
	var res: Dictionary = data["resources"]
	for key in RESOURCE_KEYS:
		res[key] = int(res.get(key, 0))
	# Saves de antes da versão 3 não guardavam as construções: recebem a cidade inicial,
	# e as árvores são sorteadas de novo em volta dela.
	if int(data["version"]) < 3 or not data.has("buildings"):
		data["buildings"] = _start_buildings()
		data.erase("trees")
	var list: Array = []
	for b: Dictionary in data["buildings"]:
		list.append({"id": String(b.get("id", "")), "cell": [int(b["cell"][0]), int(b["cell"][1])], "rot": int(b.get("rot", 0)) % 2})
	data["buildings"] = list
	data["version"] = SAVE_VERSION
	# Saves de antes da população e dos vizinhos recebem os valores iniciais.
	var pop: Dictionary = _read_json(RESOURCES_DATA).get("population_start", {})
	for key: String in ["population", "population_max"]:
		data[key] = int(data.get(key, pop.get(key, 0)))
	# Saves de antes das expansões começam só com a área inicial. Até a versão 3 a área inicial eram as seções
	# 1..3 x 1..3 (48x48), guardadas como expansões: elas saem, porque agora a área inicial é start_area (37x37),
	# e as árvores são sorteadas de novo (spawn_trees) com a área nova.
	var old_start := Rect2i(1, 1, 3, 3)
	var sectors: Array = []
	for s: Array in data.get("expansions", []):
		var k := Vector2i(int(s[0]), int(s[1]))
		if old_version < 4 and old_start.has_point(k):
			continue
		sectors.append([k.x, k.y])
	if old_version < 4:
		data.erase("trees")
	data["expansions"] = sectors
	if data.has("trees"):
		var tree_list: Array = []
		for t: Array in data["trees"]:
			tree_list.append([int(t[0]), int(t[1]), String(t[2])])
		data["trees"] = tree_list
	if not data.has("neighbors"):
		data["neighbors"] = _default_neighbors()
	for n: Dictionary in data["neighbors"]:
		n["level"] = int(n.get("level", 1))
		n["avatar"] = int(n.get("avatar", 0))
	return data


func _default_neighbors() -> Array:
	var out: Array = []
	for bot: Dictionary in _read_json(NEIGHBORS_DATA).get("bots", []):
		out.append({"id": String(bot["id"]), "name": String(bot["name"]), "level": int(bot["level"]), "avatar": int(bot["avatar"]), "bot": true})
	return out


func _load_balance() -> void:
	_xp_to_next_level.clear()
	for value: Variant in _read_json(RESOURCES_DATA).get("xp_to_next_level", []):
		_xp_to_next_level.append(int(value))
	_expansions = _read_json(EXPANSIONS_DATA)
	_obstacles = _read_json(OBSTACLES_DATA)
	_shop_items.clear()
	for tab: Dictionary in _read_json(SHOP_DATA).get("tabs", []):
		for item: Dictionary in tab.get("items", []):
			_shop_items[String(item.get("id", ""))] = item


func _read_json(path: String) -> Dictionary:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if data is Dictionary:
		return data
	push_error("GameSim: não consegui ler %s" % path)
	return {}
