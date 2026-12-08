class_name GameSim
extends Node
## Simulação do jogo: dona do estado da cidade e única que aplica as regras.
## A interface só lê o estado e pede ações com `execute()`. Na fase online, o servidor
## (TypeScript) faz este papel com o mesmo formato de estado e de ação
## (docs/design/online-e-servidor.md).

signal state_changed

const SAVE_VERSION := 5
const SAVE_PATH := "user://city_save.json"
const RESOURCES_DATA := "res://data/resources.json"
const NEIGHBORS_DATA := "res://data/neighbors.json"
const EXPANSIONS_DATA := "res://data/expansions.json"
const OBSTACLES_DATA := "res://data/obstacles.json"
const SHOP_DATA := "res://data/shop.json"
const START_DATA := "res://data/start_city.json"
const COLLECT_DATA := "res://data/collect.json"
const MISSIONS_DATA := "res://data/missions.json"
const TERRAIN_DATA := "res://data/terrain.json"
const COLLECTIONS_DATA := "res://data/collections.json"
const RESOURCE_KEYS: Array[String] = ["gold", "cash", "energy", "energy_max", "products", "products_max", "xp", "level"]

## Estado serializável: só tipos simples (números, textos, listas, dicionários).
var state: Dictionary = {}
## Grava o save a cada ação. O menu inicial escolhe o arquivo (GameSession); sem menu (testes sem janela) não grava.
var autosave := false
## Arquivo do save em uso: o do jogador (Continuar / Novo jogo) ou o do Teste IA.
var save_path := SAVE_PATH
## Modo Teste IA (pedido do Thiago, 2026-12-08): constrói sem pagar nem desbloquear, sem limite de população,
## Energia sempre cheia, cronômetros, plantações e clientes instantâneos. Só no save da IA.
var test_mode := false

var _xp_to_next_level: Array[int] = []
## Regras das expansões (data/expansions.json) e das árvores-obstáculo (data/obstacles.json).
var _expansions := {}
var _obstacles := {}
## Itens da loja por id (data/shop.json), para validar as construções.
var _shop_items := {}
## Regras de coleta (data/collect.json) e dos limites (data/resources.json).
var _collect := {}
var _limits := {}
var _rng := RandomNumberGenerator.new()
## data/collections.json: coleções, chance de queda e nomes dos itens de inventário.
var _collections: Dictionary = {}
## Missões (data/missions.json): lista na ordem do arquivo e as linhas (personagem, cor).
var _missions: Array = []
var _mission_lines := {}
var _terrain := {}
## Só para testes e para a ponte: soma segundos ao relógio (adiantar o tempo).
var debug_time_offset := 0
## Relógio em segundos Unix. Testes podem trocar por um relógio falso.
var _clock: Callable = func() -> int: return int(Time.get_unix_time_from_system())


func _ready() -> void:
	_rng.randomize()
	_load_balance()
	match GameSession.resolved_mode():
		"continue":
			_use_save(GameSession.PLAYER_SAVE)
			if not load_game():
				new_game()
		"new":
			_use_save(GameSession.PLAYER_SAVE)
			new_game()
		"test":
			_use_save(GameSession.TEST_SAVE)
			test_mode = true
			if not load_game():
				new_game()
		_:
			new_game()


func _use_save(path: String) -> void:
	save_path = path
	autosave = true


## Duração de um cronômetro: no Teste IA tudo é instantâneo.
func _dur(seconds: int) -> int:
	return 0 if test_mode else seconds


## Horário atual da simulação, em segundos Unix. Cronômetros guardam horários, nunca contam quadros.
func now() -> int:
	return int(_clock.call()) + debug_time_offset


func set_clock(clock: Callable) -> void:
	_clock = clock


# --- Ações ---

## Aplica uma ação do jogador, ex.: {"action": "collect", "building": 12}.
## Devolve {"ok": true} ou {"ok": false, "error": "..."}; o estado só muda se ok.
func execute(command: Dictionary) -> Dictionary:
	_advance()
	var result := _apply(command)
	if result.get("ok", false):
		_count_mission_event(command, result)
		var levels := _level_up()
		if levels > 0:
			result["level_up"] = levels
		_recalc_limits()
		if levels > 0 or test_mode:
			# Subir de nível enche a Energia (DECIDIDO 2026-12-08). No Teste IA a Energia fica sempre cheia.
			resources()["energy"] = maxi(int(resources()["energy"]), int(resources()["energy_max"]))
		state["updated_at"] = now()
		if autosave:
			save_game()
		state_changed.emit()
	return result


## Confere se a ação daria certo agora, sem mudar nada (a interface usa antes da barrinha de 3 segundos).
func check(command: Dictionary) -> Dictionary:
	var saved := state.duplicate(true)
	var seed := _rng.state
	_advance()
	var result := _apply(command)
	state = saved
	_rng.state = seed
	return result


## Aplica as regras que dependem só do tempo (recarga da Energia, clientes dos negócios).
## A interface chama a cada segundo; o estado guarda horários, então nada se perde com o jogo fechado.
func tick() -> void:
	if _advance():
		state_changed.emit()


func _apply(command: Dictionary) -> Dictionary:
	var result: Dictionary
	match String(command.get("action", "")):
		"debug_set_resource":
			result = _debug_set_resource(command)
		"debug_set_collectibles":
			if not test_mode:
				result = _fail("só no Teste IA")
			else:
				state["collectibles"][String(command.get("id", ""))] = Array(command.get("counts", [0, 0, 0, 0, 0])).map(func(n: Variant) -> int: return int(n))
				result = {"ok": true}
		"buy_item":
			result = _buy_item(command)
		"build_step":
			result = _build_step(command)
		"inaugurate":
			result = _inaugurate(command)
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
		"collect":
			result = _collect_building(command)
		"supply":
			result = _supply(command)
		"plant":
			result = _plant(command)
		"harvest":
			result = _harvest(command)
		"clear_crop":
			result = _clear_crop(command)
		"accept_mission":
			result = _accept_mission(command)
		"claim_mission":
			result = _claim_mission(command)
		"trade_collection":
			result = _trade_collection(command)
		_:
			result = _fail("ação desconhecida: %s" % command.get("action", ""))
	return result


## Só para a ponte de depuração e testes: muda um recurso direto.
func _debug_set_resource(command: Dictionary) -> Dictionary:
	var key := String(command.get("key", ""))
	if not key in RESOURCE_KEYS:
		return _fail("recurso desconhecido: %s" % key)
	state["resources"][key] = int(command.get("value", 0))
	return {"ok": true}


# Vizinhos não podem ser removidos (DECIDIDO, Thiago, 2026-12-08): o menu do vizinho só tem Visitar e Presentear.

## Compra um item de inventário da loja (consumable), ex.: {"action": "buy_item", "id": "permit"}.
## Hoje só a Habilitação, que as expansões pedem a partir da segunda.
func _buy_item(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	var item: Dictionary = _shop_items.get(id, {})
	if item.is_empty() or not item.get("consumable", false):
		return _fail("item desconhecido: %s" % id)
	var paid := _pay(item)
	if not paid.is_empty():
		return paid
	var inv: Dictionary = state["inventory"]
	inv[id] = int(inv.get(id, 0)) + 1
	return {"ok": true}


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
	var permits := expansion_permits()
	var res := resources()
	if test_mode:
		price = 0
		permits = 0
	if int(res["gold"]) < price:
		return _fail("sem ouro")
	if item_count("permit") < permits:
		return _fail("sem habilitação")
	res["gold"] = int(res["gold"]) - price
	state["inventory"]["permit"] = item_count("permit") - permits
	state["expansions"].append([sector.x, sector.y])
	return {"ok": true}


# --- Construções do mapa ---
# Cada construção é {"id": id da loja, "cell": [x, y] (canto de cima), "rot": 0 ou 1}.
# A geometria (área livre, terra ou água, área liberada, árvores) é conferida pelo mapa (CityMap.can_place)
# antes de pedir a ação; na fase online o servidor também confere. Construir custa o preço da loja (as etapas de obra ainda não existem).

## Coloca uma construção da loja, ex.: {"action": "place_building", "id": "road", "cell": [30, 31], "rot": 0}.
func _place_building(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	var item: Dictionary = _shop_items.get(id, {})
	if item.is_empty() or not item.get("paint", false):
		return _fail("construção desconhecida: %s" % id)
	if item.get("unique", false):
		return _fail("construção única não é colocada de novo")
	if not is_item_available(id):
		return _fail("construção bloqueada")
	var cell := _cell_arg(command.get("cell", []))
	if cell.x < 0 or building_index_at(cell) >= 0:
		return _fail("lugar inválido")
	# A casa só é construída se os moradores dela couberem no limite de população (DECIDIDO 2026-12-07).
	var pop := int(item.get("population", 0))
	if not test_mode and category(id) == "residence" and pop > 0 and int(state.get("population", 0)) + pop > int(state.get("population_max", 0)):
		return _fail("sem população")
	var paid := _pay(item)
	if not paid.is_empty():
		return paid
	var b := {"id": id, "cell": [cell.x, cell.y], "rot": int(command.get("rot", 0)) % 2}
	_init_building(b, false)
	# Obra em etapas (DECIDIDO 2026-12-08): casas, negócios e edifícios públicos começam como canteiro de obras.
	# O edifício público ainda precisa ser inaugurado. No Teste IA tudo fica pronto (e inaugurado) na hora.
	if not test_mode and build_steps(id) > 0:
		b["build"] = 0
		if category(id) == "public":
			b["opened"] = false
	state["buildings"].append(b)
	return {"ok": true}


## Etapas de obra de um item da loja (data/collect.json, build_steps); 0 = fica pronto ao colocar.
func build_steps(id: String) -> int:
	var cat := category(id)
	if not cat in ["residence", "business", "public"]:
		return 0
	var rule: Dictionary = _collect.get("build_steps", {})
	var by_id: Dictionary = rule.get("by_id", {})
	if cat == "public" and by_id.has(id):
		return int(by_id[id])
	var price := int(_shop_items.get(id, {}).get("price", 0))
	for step: Array in rule.get("by_price", []):
		if price <= int(step[0]):
			return int(step[1])
	return 0


## A construção já saiu da obra.
func is_built(b: Dictionary) -> bool:
	return not b.has("build")


## Construída e, se for edifício público, inaugurada (as do começo do jogo e de saves antigos já vêm prontas).
func is_open(b: Dictionary) -> bool:
	return is_built(b) and bool(b.get("opened", true))


## Casas e negócios só funcionam ligados a Rua, Calçada ou Trilha (DECIDIDO 2026-12-08): pelo menos um lado da
## construção encosta (lado com lado, sem diagonal) numa delas. As outras construções não precisam.
## Negócio abastecido, ligado à rua e ainda sem todos os clientes: recebe clientes (e moradores andando até ele).
func wants_customers(b: Dictionary) -> bool:
	return category(b["id"]) == "business" and b.get("supplied", false) 		and float(b.get("served", 0.0)) < int(_shop_items.get(b["id"], {}).get("customers", 0)) and has_road(b)


func has_road(b: Dictionary) -> bool:
	if not category(b["id"]) in ["residence", "business"]:
		return true
	var r := building_rect(b)
	var wide := r.grow_individual(1, 0, 1, 0)
	var tall := r.grow_individual(0, 1, 0, 1)
	for d: Dictionary in buildings():
		if not _shop_items.get(d["id"], {}).get("connects", false):
			continue
		var dr := building_rect(d)
		if dr.intersects(wide) or dr.intersects(tall):
			return true
	return false


## Clique de etapa de obra, ex.: {"action": "build_step", "cell": [30, 31]}: gasta 1 de Energia e dá 1 XP.
## Na última etapa a casa começa o cronômetro e o negócio fica esperando ser abastecido.
func _build_step(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0 or is_built(buildings()[i]):
		return _fail("não há obra nesse lugar")
	var b: Dictionary = buildings()[i]
	var res := resources()
	var cost := int(_collect.get("build_energy", 1))
	if int(res["energy"]) < cost:
		return _fail("sem energia")
	res["energy"] = int(res["energy"]) - cost
	var xp := int(_collect.get("build_xp", 1))
	res["xp"] = int(res["xp"]) + xp
	b["build"] = int(b["build"]) + 1
	var done := int(b["build"]) >= build_steps(String(b["id"]))
	if done:
		b.erase("build")
		_init_building(b, false)
	return {"ok": true, "xp": xp, "done": done}


## Inaugura um edifício público construído, ex.: {"action": "inaugurate", "cell": [30, 31]}.
## Aumenta o limite de população e começa o cronômetro do imposto. PROVISÓRIO: ainda sem funcionários nem materiais.
func _inaugurate(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0:
		return _fail("não há construção nesse lugar")
	var b: Dictionary = buildings()[i]
	if category(String(b["id"])) != "public" or not is_built(b) or is_open(b):
		return _fail("não há edifício para inaugurar")
	b["opened"] = true
	b["t"] = now()
	return {"ok": true}


## Desconta o preço do item da loja (Ouro, ou Grana se ele tiver "cash"). Devolve {} se pagou, ou o erro.
func _pay(item: Dictionary) -> Dictionary:
	if test_mode:
		return {}
	var res := resources()
	if item.has("cash"):
		var cash := int(item["cash"])
		if int(res["cash"]) < cash:
			return _fail("sem grana")
		res["cash"] = int(res["cash"]) - cash
	else:
		var price := int(item.get("price", 0))
		if int(res["gold"]) < price:
			return _fail("sem ouro")
		res["gold"] = int(res["gold"]) - price
	return {}


## Campos de jogo de uma construção nova: cronômetro das casas, abastecimento dos negócios, plantação vazia.
## ready = já começa pronta para coletar (a cidade inicial).
func _init_building(b: Dictionary, ready: bool) -> void:
	var item: Dictionary = _shop_items.get(b["id"], {})
	match category(b["id"]):
		"residence", "public":
			if _has_timer(item):
				b["t"] = now() - (_dur(int(item["time"])) if ready else 0)
		"business":
			b["supplied"] = ready
			b["served"] = float(item.get("customers", 0)) if ready else 0.0
			b["served_at"] = now()
		"field":
			b["crop"] = ""
			b["planted_at"] = 0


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


# --- Coletas, abastecimento e plantações (docs/design/construcoes.md) ---
# Casas e edifícios públicos com cronômetro guardam "t" (início do cronômetro). Negócios guardam "supplied",
# "served" (clientes atendidos) e "served_at". Terrenos arados guardam "crop" (id da semente, "" = vazio) e "planted_at".

## Coleta o Ouro de uma casa, negócio ou edifício público pronto, ex.: {"action": "collect", "cell": [30, 31]}.
## Gasta 1 de Energia e dá XP; pode devolver Energia (sorteio de data/collect.json).
func _collect_building(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0:
		return _fail("não há construção nesse lugar")
	var b: Dictionary = buildings()[i]
	var item: Dictionary = _shop_items.get(b["id"], {})
	var cat := category(b["id"])
	if not is_open(b):
		return _fail("a construção ainda não está pronta")
	if not has_road(b):
		return _fail("sem rua")
	if cat == "business":
		if not b.get("supplied", false) or float(b.get("served", 0.0)) < int(item.get("customers", 0)):
			return _fail("ainda não está pronto")
	elif (cat == "residence" or cat == "public") and _has_timer(item):
		if now() < int(b.get("t", 0)) + _dur(int(item["time"])):
			return _fail("ainda não está pronto")
	else:
		return _fail("essa construção não tem coleta")
	var res := resources()
	var cost := int(_collect.get("collect_energy", 1))
	if int(res["energy"]) < cost:
		return _fail("sem energia")
	res["energy"] = int(res["energy"]) - cost
	# Bônus das decorações só nas Residências e nos Negócios; o imposto dos edifícios públicos não muda (DECIDIDO 2026-12-08).
	var pct := decoration_bonus(b, "bonus") if cat != "public" else 0
	var gold := int(item.get("gold", 0)) * (100 + pct) / 100
	res["gold"] = int(res["gold"]) + gold
	var xp := _roll(_collect.get("xp", {}).get(cat, []), 1)
	res["xp"] = int(res["xp"]) + xp
	var bonus := _roll(_collect.get("energy_bonus", {}).get(cat, []), 0)
	res["energy"] = int(res["energy"]) + bonus
	if cat == "business":
		b["supplied"] = false
		b["served"] = 0.0
		b["served_at"] = now()
	else:
		b["t"] = now()
	var result := {"ok": true, "gold": gold, "xp": xp, "energy_bonus": bonus, "bonus_pct": pct}
	_drop_collectible(String(b["id"]), result)
	return result


## Abastece um negócio com os Produtos do estoque, ex.: {"action": "supply", "cell": [30, 31]}. Não gasta Energia.
func _supply(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0 or category(buildings()[i]["id"]) != "business":
		return _fail("não há negócio nesse lugar")
	var b: Dictionary = buildings()[i]
	if not is_built(b):
		return _fail("a construção ainda não está pronta")
	if not has_road(b):
		return _fail("sem rua")
	if b.get("supplied", false):
		return _fail("já está abastecido")
	var need := int(_shop_items[b["id"]].get("products", 0))
	var res := resources()
	if int(res["products"]) < need:
		return _fail("sem produtos")
	res["products"] = int(res["products"]) - need
	b["supplied"] = true
	b["served"] = 0.0
	b["served_at"] = now()
	return {"ok": true, "products": need}


## Planta uma semente num terreno arado vazio, ex.: {"action": "plant", "cell": [30, 31], "seed": "tomato"}.
## Plantar não gasta Energia; a semente custa Ouro (ou Grana).
func _plant(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0 or category(buildings()[i]["id"]) != "field":
		return _fail("não há terreno arado nesse lugar")
	var b: Dictionary = buildings()[i]
	if String(b.get("crop", "")) != "":
		return _fail("o terreno já está plantado")
	var seed := String(command.get("seed", ""))
	var item: Dictionary = _shop_items.get(seed, {})
	if not item.get("seed", false):
		return _fail("semente desconhecida: %s" % seed)
	if not is_item_available(seed):
		return _fail("semente bloqueada")
	var paid := _pay(item)
	if not paid.is_empty():
		return paid
	b["crop"] = seed
	b["planted_at"] = now()
	return {"ok": true}


## Colhe uma plantação pronta, ex.: {"action": "harvest", "cell": [30, 31]}. Gasta Energia e enche os Produtos.
## Com o armazém cheio não colhe; com pouco espaço, o que não cabe se perde (DECIDIDO 2026-12-06).
func _harvest(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0 or category(buildings()[i]["id"]) != "field":
		return _fail("não há terreno arado nesse lugar")
	var b: Dictionary = buildings()[i]
	var stage := crop_stage(b)
	if stage != "ready":
		return _fail("a plantação não está pronta" if stage != "withered" else "a plantação estragou")
	var res := resources()
	var space := int(res["products_max"]) - int(res["products"])
	if space <= 0:
		return _fail("armazém cheio")
	var cost := int(_collect.get("harvest_energy", 1))
	if int(res["energy"]) < cost:
		return _fail("sem energia")
	# Animais decorativos: + Produtos nas colheitas dentro do alcance (DECIDIDO 2026-12-07).
	var pct := decoration_bonus(b, "crop_bonus")
	var amount := mini(space, int(_shop_items[b["crop"]].get("products", 0)) * (100 + pct) / 100)
	res["energy"] = int(res["energy"]) - cost
	res["products"] = int(res["products"]) + amount
	var xp := _roll(_collect.get("xp", {}).get("harvest", []), 1)
	res["xp"] = int(res["xp"]) + xp
	var bonus := _roll(_collect.get("energy_bonus", {}).get("harvest", []), 0)
	res["energy"] = int(res["energy"]) + bonus
	var result := {"ok": true, "products": amount, "xp": xp, "energy_bonus": bonus}
	_drop_collectible("crop:" + String(b["crop"]), result)
	b["crop"] = ""
	b["planted_at"] = 0
	return result


## Limpa uma plantação estragada, ex.: {"action": "clear_crop", "cell": [30, 31]}.
## Gasta Energia e devolve metade do preço da semente.
func _clear_crop(command: Dictionary) -> Dictionary:
	var i := building_index_at(_cell_arg(command.get("cell", [])))
	if i < 0 or category(buildings()[i]["id"]) != "field":
		return _fail("não há terreno arado nesse lugar")
	var b: Dictionary = buildings()[i]
	if crop_stage(b) != "withered":
		return _fail("a plantação não estragou")
	var res := resources()
	var cost := int(_collect.get("clear_energy", 1))
	if int(res["energy"]) < cost:
		return _fail("sem energia")
	var seed: Dictionary = _shop_items.get(b["crop"], {})
	var refund := int(int(seed.get("price", 0)) * float(_collect.get("clear_refund", 0.5)))
	res["energy"] = int(res["energy"]) - cost
	res["gold"] = int(res["gold"]) + refund
	b["crop"] = ""
	b["planted_at"] = 0
	return {"ok": true, "gold": refund}


# --- Coleções (docs/design/colecoes.md) ---
# state["collectibles"] = {id da coleção: [quantos de cada um dos 5 itens]}.

## Sorteia um item de coleção ao coletar (source = id da construção) ou colher (source = "crop:" + semente).
## Caiu: soma no estado e põe "collectible" = {collection, item, name} no resultado. No Teste IA sempre cai.
func _drop_collectible(source: String, result: Dictionary) -> void:
	var options: Array = []
	var anywhere: Array = []
	for c: Dictionary in _collections.get("collections", []):
		if source in c.get("sources", []):
			options.append(c)
		elif c.get("any", false):
			anywhere.append(c)
	var c: Dictionary = {}
	if not options.is_empty() and (test_mode or _rng.randf() * 100.0 < float(_collections.get("drop_chance", 15))):
		c = options[_rng.randi_range(0, options.size() - 1)]
	else:
		# Coleções que caem de qualquer coleta ou colheita (Cofrinho), cada uma com a chance dela.
		for a: Dictionary in anywhere:
			if _rng.randf() * 100.0 < float(a.get("drop_chance", 1)):
				c = a
				break
	if c.is_empty():
		return
	var weights: Array = _collections.get("weights", [1, 1, 1, 1, 1])
	var total := 0.0
	for w: Variant in weights:
		total += float(w)
	var pick := _rng.randf() * total
	var index := 0
	for k in weights.size():
		pick -= float(weights[k])
		if pick < 0.0:
			index = k
			break
	var counts := collection_counts(String(c["id"]))
	counts[index] += 1
	state["collectibles"][String(c["id"])] = counts
	result["collectible"] = {"collection": String(c["id"]), "item": index, "name": String(c["items"][index])}


## Quantos de cada item da coleção o jogador tem (sempre 5 números).
func collection_counts(id: String) -> Array:
	var saved: Array = state.get("collectibles", {}).get(id, [])
	var out: Array = []
	for k in 5:
		out.append(int(saved[k]) if k < saved.size() else 0)
	return out


func _collection_def(id: String) -> Dictionary:
	for c: Dictionary in _collections.get("collections", []):
		if String(c["id"]) == id:
			return c
	return {}


## Troca uma coleção completa pelo prêmio, ex.: {"action": "trade_collection", "id": "sugar_cane"}. Gasta 1 de cada item.
func _trade_collection(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	var c := _collection_def(id)
	if c.is_empty():
		return _fail("coleção desconhecida: %s" % id)
	var counts := collection_counts(id)
	if counts.min() < 1:
		return _fail("coleção incompleta")
	for k in 5:
		counts[k] -= 1
	state["collectibles"][id] = counts
	var reward: Dictionary = c.get("reward", {})
	var res := resources()
	res["gold"] = int(res["gold"]) + int(reward.get("gold", 0))
	res["cash"] = int(res["cash"]) + int(reward.get("cash", 0))
	res["xp"] = int(res["xp"]) + int(reward.get("xp", 0))
	# A Energia do prêmio pode passar do máximo (DECIDIDO 2026-12-08).
	res["energy"] = int(res["energy"]) + int(reward.get("energy", 0))
	var items: Dictionary = reward.get("items", {})
	for item: String in items:
		state["inventory"][item] = item_count(item) + int(items[item])
	return {"ok": true, "reward": reward, "text": reward_text(reward)}


## Texto do prêmio de uma coleção, ex.: "+2 Energias", "1.000 de Ouro", "1 Habilitação".
func reward_text(reward: Dictionary) -> String:
	var parts: Array[String] = []
	if int(reward.get("gold", 0)) > 0:
		parts.append("%s de Ouro" % _thousands(int(reward["gold"])))
	if int(reward.get("cash", 0)) > 0:
		parts.append("%d de Grana" % int(reward["cash"]))
	if int(reward.get("xp", 0)) > 0:
		parts.append("%d XP" % int(reward["xp"]))
	if int(reward.get("energy", 0)) > 0:
		parts.append("+%d Energia%s" % [int(reward["energy"]), "s" if int(reward["energy"]) > 1 else ""])
	var items: Dictionary = reward.get("items", {})
	for item: String in items:
		parts.append("%d %s" % [int(items[item]), item_name(item, int(items[item]))])
	return ", ".join(parts)


## Número com ponto de milhar, ex.: 1.200.
static func _thousands(n: int) -> String:
	var digits := str(absi(n))
	var out := ""
	while digits.length() > 3:
		out = "." + digits.right(3) + out
		digits = digits.left(digits.length() - 3)
	return ("-" if n < 0 else "") + digits + out


## Nome de um item de inventário (Habilitação, Cafezinho, materiais), no plural quando n > 1.
func item_name(id: String, n: int = 1) -> String:
	var name: String = String(_collections.get("item_names", {}).get(id, id))
	if n <= 1:
		return name
	# Plural na primeira palavra: Habilitação -> Habilitações, Placa de Bronze -> Placas de Bronze.
	var words := name.split(" ")
	words[0] = words[0].trim_suffix("ão") + "ões" if words[0].ends_with("ão") else words[0] + "s"
	return " ".join(words)


## Coleções para a janela, na ordem do arquivo: [{id, name, color, soon, counts, items, reward, reward_text, complete,
## sources: [{id, name, art, price, cash, lock}]}].
func collections_view() -> Array:
	var out: Array = []
	for c: Dictionary in _collections.get("collections", []):
		var sources: Array = []
		for src: String in c.get("sources", []):
			var item_id := src.trim_prefix("crop:")
			var item: Dictionary = _shop_items.get(item_id, {})
			if item.is_empty():
				continue
			var lock := ""
			if not is_item_available(item_id):
				lock = String(item.get("lock", ""))
				if lock == "Uma meta":
					lock = "Completar metas"
				elif lock == "":
					lock = "Nível %d" % int(item.get("level", 0))
			sources.append({"id": item_id, "name": String(item.get("name", "")), "art": String(item.get("art", item_id)),
				"price": int(item.get("price", 0)), "cash": int(item.get("cash", 0)), "lock": lock})
		var counts := collection_counts(String(c["id"]))
		out.append({"id": String(c["id"]), "name": String(c["name"]), "color": String(c.get("color", "90a4ae")),
			"soon": bool(c.get("soon", false)), "any": bool(c.get("any", false)), "counts": counts, "items": c.get("items", []),
			"reward": c.get("reward", {}), "reward_text": reward_text(c.get("reward", {})),
			"complete": counts.min() >= 1, "sources": sources})
	return out


## Sorteio de uma tabela [[valor, chance em %], ...]; sem tabela, devolve fallback.
func _roll(table: Array, fallback: int) -> int:
	if table.is_empty():
		return fallback
	var r := _rng.randf() * 100.0
	for entry: Array in table:
		r -= float(entry[1])
		if r < 0.0:
			return int(entry[0])
	return 0 if fallback == 0 else int(table[-1][0])


## Sobe de nível enquanto o XP passar do que o nível pede (xp guarda o progresso dentro do nível).
## Prêmio: Ouro = nível novo x 100 (PROPOSTA aprovada em progressao-e-expansao.md) e Energia cheia. Devolve quantos níveis subiu.
func _level_up() -> int:
	var res := resources()
	var count := 0
	while xp_needed() > 0 and int(res["xp"]) >= xp_needed():
		res["xp"] = int(res["xp"]) - xp_needed()
		res["level"] = int(res["level"]) + 1
		res["gold"] = int(res["gold"]) + int(res["level"]) * 100
		count += 1
	return count


## Regras que dependem só do tempo: recarga da Energia e clientes dos negócios abastecidos.
## Devolve true se algo mudou.
func _advance() -> bool:
	if state.is_empty():
		return false
	var changed := false
	var t := now()
	# Energia: +1 a cada energy_regen_seconds enquanto estiver abaixo do máximo (DECIDIDO 2026-12-08: 5 minutos).
	var res := resources()
	var period := maxi(1, int(_limits.get("energy_regen_seconds", 300)))
	if int(res["energy"]) >= int(res["energy_max"]):
		state["energy_at"] = t
	else:
		var gained := (t - int(state.get("energy_at", t))) / period
		if gained > 0:
			res["energy"] = mini(int(res["energy_max"]), int(res["energy"]) + gained)
			state["energy_at"] = int(state.get("energy_at", t)) + gained * period
			if int(res["energy"]) >= int(res["energy_max"]):
				state["energy_at"] = t
			changed = true
	# Clientes: a cada minuto 1 cliente para cada 10 moradores, divididos entre os negócios abertos (DECIDIDO 2026-12-07).
	var open: Array = []
	for b: Dictionary in buildings():
		if wants_customers(b):
			open.append(b)
	if not open.is_empty():
		var per_minute := float(state.get("population", 0)) / maxf(1.0, float(_collect.get("customers_per_residents", 10))) / open.size()
		for b: Dictionary in open:
			var elapsed := t - int(b.get("served_at", t))
			if elapsed <= 0 and not test_mode:
				continue
			var goal := float(_shop_items[b["id"]].get("customers", 0))
			var served := goal if test_mode else minf(goal, float(b.get("served", 0.0)) + per_minute * elapsed / 60.0)
			if int(served) != int(float(b.get("served", 0.0))):
				changed = true
			b["served"] = served
			b["served_at"] = t
	return changed


## Recalcula os limites pela cidade (DECIDIDO 2026-12-08): população = soma das residências;
## população máxima = base + edifícios públicos; limite de Produtos = base + armazéns; Energia máxima pelo nível.
func _recalc_limits() -> void:
	var pop := 0
	var pop_max := int(_limits.get("population_base", 120))
	var storage := int(_limits.get("products_base", 0))
	for b: Dictionary in buildings():
		var item: Dictionary = _shop_items.get(b["id"], {})
		if category(b["id"]) == "residence":
			pop += int(item.get("population", 0))
		if is_open(b):
			pop_max += int(item.get("adds_population", 0))
		storage += int(item.get("storage", 0))
	state["population"] = pop
	state["population_max"] = pop_max
	var res := resources()
	res["products_max"] = storage
	res["products"] = mini(int(res["products"]), storage)
	res["energy_max"] = energy_max_for_level(int(res["level"]))


## Energia máxima do nível (data/resources.json, energy_max_rule): 10 no nível 1, +1 a cada 2 níveis até 20,
## depois +1 a cada 4 níveis até 30 (DECIDIDO 2026-12-08).
func energy_max_for_level(level: int) -> int:
	var rule: Dictionary = _limits.get("energy_max_rule", {})
	var start := int(rule.get("start", 10))
	var cap := int(rule.get("cap", 20))
	var every := maxi(1, int(rule.get("every", 2)))
	var value := start + maxi(0, level - 1) / every
	if value <= cap:
		return value
	var cap_level := 1 + (cap - start) * every
	return mini(int(rule.get("cap2", 30)), cap + (level - cap_level) / maxi(1, int(rule.get("every2", 4))))


# --- Missões (docs/design/missoes-e-progressao.md) ---
# Uma missão aparece quando as anteriores (requires) estão concluídas, o nível chegou e, se tiver "sector",
# a seção do mapa foi comprada. O jogador aceita, cumpre as tarefas e recebe o prêmio.

## Item da loja liberado para o jogador: liberado por missão, ou com nível suficiente e sem bloqueio de meta.
func is_item_available(id: String) -> bool:
	if test_mode or id in unlocked_items():
		return true
	var item: Dictionary = _shop_items.get(id, {})
	return int(item.get("level", 0)) <= int(resources().get("level", 0)) and not item.has("lock")


## Itens da loja liberados por missões.
func unlocked_items() -> Array:
	return state.get("unlocked_items", [])


func _mission_def(id: String) -> Dictionary:
	for m: Dictionary in _missions:
		if String(m["id"]) == id:
			return m
	return {}


## Linha da missão: {name, character, color}.
func mission_line(line: String) -> Dictionary:
	return _mission_lines.get(line, {})


## Estado da missão: "done", "active", "new" (pode ser aceita) ou "" (ainda escondida).
func mission_state(id: String) -> String:
	var saved: Dictionary = state.get("missions", {}).get(id, {})
	if not saved.is_empty():
		return String(saved["state"])
	var m := _mission_def(id)
	if m.is_empty() or int(m.get("level", 0)) > int(resources().get("level", 0)):
		return ""
	for req: Variant in m.get("requires", []):
		if mission_state(String(req)) != "done":
			return ""
	if unlocked_sectors().size() < int(m.get("requires_expansions", 0)):
		return ""
	var sector: Array = m.get("sector", [])
	if sector.size() >= 2 and not is_sector_unlocked(Vector2i(int(sector[0]), int(sector[1]))):
		return ""
	return "new"


## Missões que aparecem na tela (novas e ativas), na ordem do arquivo:
## [{id, line, title, story, hint, state, tasks: [{text, count, done}], reward, ready}].
func visible_missions() -> Array:
	var out: Array = []
	for m: Dictionary in _missions:
		var st := mission_state(String(m["id"]))
		if st == "new" or st == "active":
			out.append(mission_view(String(m["id"])))
	return out


## Tudo o que a janela da missão mostra.
func mission_view(id: String) -> Dictionary:
	var m := _mission_def(id)
	var st := mission_state(id)
	var tasks: Array = []
	var ready := st == "active"
	var tasks_def: Array = m.get("tasks", [])
	for i in tasks_def.size():
		var task: Dictionary = tasks_def[i]
		var goal := int(task.get("count", 1))
		var n := mini(goal, _task_progress(id, i)) if st == "active" or _is_state_task(task) else 0
		tasks.append({"text": String(task.get("text", "")), "count": goal, "done": n, "future": String(task["type"]) in ["hire", "materials", "collect_boats"]})
		if n < goal:
			ready = false
	return {"id": id, "line": String(m.get("line", "")), "title": String(m.get("title", "")), "story": String(m.get("story", "")),
		"hint": String(m.get("hint", "")), "state": st, "tasks": tasks, "reward": m.get("reward", {}), "ready": ready}


## Tarefas que olham o estado atual da cidade (contam o que já existe) em vez de eventos.
func _is_state_task(task: Dictionary) -> bool:
	return String(task.get("type", "")) in ["have", "population", "products", "distinct_businesses", "inaugurate"]


func _task_progress(id: String, i: int) -> int:
	var task: Dictionary = _mission_def(id)["tasks"][i]
	var target: Variant = task.get("target", "")
	match String(task["type"]):
		"have", "inaugurate":
			# "Tenha" conta o que está no mapa (até em obra); "Inaugure" só o que já foi construído e inaugurado.
			var count := 0
			for b: Dictionary in buildings():
				if _matches_item(String(b["id"]), target) and (String(task["type"]) == "have" or is_open(b)):
					count += 1
			return count
		"population":
			return int(state.get("population", 0))
		"products":
			return int(resources().get("products", 0))
		"distinct_businesses":
			var kinds := {}
			for b: Dictionary in buildings():
				if category(String(b["id"])) == "business":
					kinds[b["id"]] = true
			return kinds.size()
	var saved: Dictionary = state.get("missions", {}).get(id, {})
	var progress: Array = saved.get("progress", [])
	return int(progress[i]) if i < progress.size() else 0


## O item combina com o alvo da tarefa: id, lista de ids, "tab:aba" ou "any".
func _matches_item(id: String, target: Variant) -> bool:
	if target is Array:
		return id in target
	var t := String(target)
	if t == "any" or t == "":
		return true
	if t.begins_with("tab:"):
		return String(_shop_items.get(id, {}).get("_tab", "")) == t.trim_prefix("tab:")
	return id == t


## Conta um evento (colocar, coletar, colher...) nas missões ativas.
func _count_mission_event(command: Dictionary, result: Dictionary) -> void:
	var action := String(command.get("action", ""))
	var types: Array = []
	var item_id := ""
	match action:
		"place_building":
			types = ["place"]
			item_id = String(command.get("id", ""))
			# Construção que fica pronta ao colocar (ou no Teste IA) conta também como construída.
			var placed := building_index_at(_cell_arg(command.get("cell", [])))
			if placed >= 0 and is_built(buildings()[placed]):
				types.append("build")
		"build_step":
			if not result.get("done", false):
				return
			types = ["build"]
			var i := building_index_at(_cell_arg(command.get("cell", [])))
			item_id = String(buildings()[i]["id"]) if i >= 0 else ""
		"collect", "supply", "harvest":
			types = [action]
			var i := building_index_at(_cell_arg(command.get("cell", [])))
			item_id = String(buildings()[i]["id"]) if i >= 0 else ""
		"plant":
			types = ["plant"]
			item_id = String(command.get("seed", ""))
		"clear_tree":
			types = ["clear_tree"]
		"buy_expansion":
			types = ["expand"]
		_:
			return
	var missions: Dictionary = state.get("missions", {})
	for id: String in missions:
		var saved: Dictionary = missions[id]
		if saved["state"] != "active":
			continue
		var tasks: Array = _mission_def(id).get("tasks", [])
		for i in tasks.size():
			var task: Dictionary = tasks[i]
			if not String(task["type"]) in types:
				continue
			var target: Variant = task.get("target", "any")
			var hit := false
			if action == "collect" and String(target) in ["residence", "business", "public"]:
				hit = category(item_id) == String(target)
			elif action == "buy_expansion":
				hit = _expansion_matches(command.get("sector", []), String(target))
			else:
				hit = _matches_item(item_id, target)
			if hit:
				saved["progress"][i] = int(saved["progress"][i]) + 1


## Expansão de praia (seção com areia) ou de água (seção com mar), pelas bordas de data/terrain.json.
func _expansion_matches(sector: Array, target: String) -> bool:
	if target != "beach" and target != "water":
		return true
	if sector.size() < 2:
		return false
	var r := _sector_rect(Vector2i(int(sector[0]), int(sector[1])))
	var lr := int(_terrain.get("land_right", 68))
	var lb := int(_terrain.get("land_bottom", 66))
	var bw := int(_terrain.get("beach_width", 5))
	var cliff := int(_terrain.get("cliff_bottom", 32))
	if target == "beach":
		var right_sand := r.end.x > lr and r.position.x < lr + bw and r.end.y > cliff
		var bottom_sand := r.end.y > lb and r.position.y < lb + bw
		return right_sand or bottom_sand
	return r.end.x > lr + bw or r.end.y > lb + bw


## Aceita uma missão nova, ex.: {"action": "accept_mission", "id": "welcome"}.
func _accept_mission(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	if mission_state(id) != "new":
		return _fail("missão indisponível")
	var m := _mission_def(id)
	var progress: Array = []
	for _task: Variant in m.get("tasks", []):
		progress.append(0)
	state["missions"][id] = {"state": "active", "progress": progress}
	for item: Variant in m.get("unlock_on_accept", []):
		if not String(item) in unlocked_items():
			state["unlocked_items"].append(String(item))
	return {"ok": true}


## Recebe o prêmio de uma missão com todas as tarefas feitas, ex.: {"action": "claim_mission", "id": "welcome"}.
func _claim_mission(command: Dictionary) -> Dictionary:
	var id := String(command.get("id", ""))
	if mission_state(id) != "active" or not mission_view(id)["ready"]:
		return _fail("a missão ainda não terminou")
	var reward: Dictionary = _mission_def(id).get("reward", {})
	var res := resources()
	res["gold"] = int(res["gold"]) + int(reward.get("gold", 0))
	res["xp"] = int(res["xp"]) + int(reward.get("xp", 0))
	res["energy"] = int(res["energy"]) + int(reward.get("energy", 0))
	for item: Variant in reward.get("unlock", []):
		if not String(item) in unlocked_items():
			state["unlocked_items"].append(String(item))
	state["missions"][id]["state"] = "done"
	return {"ok": true, "reward": reward}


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


## Quadrados que a construção ocupa (girada, largura e profundidade trocam).
func building_rect(b: Dictionary) -> Rect2i:
	var s: Array = _shop_items.get(b["id"], {}).get("size", [1, 1])
	var size := Vector2i(int(s[0]), int(s[1]))
	if int(b.get("rot", 0)) % 2 == 1:
		size = Vector2i(size.y, size.x)
	return Rect2i(int(b["cell"][0]), int(b["cell"][1]), size.x, size.y)


## Bônus das decorações numa construção, em %: soma, sem teto, o bônus (key = "bonus" para Ouro ou "crop_bonus"
## para Produtos) de cada decoração cujo alcance (a área dela aumentada em radius quadrados) pega pelo menos um
## quadrado da construção (DECIDIDO 2026-12-08).
func decoration_bonus(b: Dictionary, key: String = "bonus") -> int:
	var rect := building_rect(b)
	var total := 0
	for d: Dictionary in buildings():
		var item: Dictionary = _shop_items.get(d["id"], {})
		var pct := int(item.get(key, 0))
		if pct > 0 and building_rect(d).grow(int(item.get("radius", 0))).intersects(rect):
			total += pct
	return total


## Construções do mapa: [{id, cell: [x, y], rot}, ...].
func buildings() -> Array:
	return state.get("buildings", [])


## Papel da construção nas regras: "residence", "business", "public", "field" (terreno arado),
## "storage" (silos e celeiros) ou "other" (decorações, ruas...). Vem da aba da loja.
func category(id: String) -> String:
	var item: Dictionary = _shop_items.get(id, {})
	if item.get("unique", false) and not item.has("storage"):
		return "other"
	if item.has("storage"):
		return "storage"
	match String(item.get("_tab", "")):
		"residences":
			return "residence"
		"business":
			return "business"
		"public":
			return "public"
		"farming":
			return "field" if String(item.get("art", "")) == "plot" else "other"
	return "other"


## Item da loja pelo id (cópia de leitura).
func shop_item(id: String) -> Dictionary:
	return _shop_items.get(id, {})


func _has_timer(item: Dictionary) -> bool:
	return int(item.get("gold", 0)) > 0 and int(item.get("time", 0)) > 0


## Ouro da próxima coleta com o bônus das decorações, ex.: "115 de Ouro (+15%)". Edifício público não tem bônus.
func _gold_text(b: Dictionary, item: Dictionary) -> String:
	var pct := decoration_bonus(b, "bonus") if category(b["id"]) != "public" else 0
	var gold := int(item.get("gold", 0)) * (100 + pct) / 100
	return "%d de Ouro (+%d%%)" % [gold, pct] if pct > 0 else "%d de Ouro" % gold


## Fase da plantação de um terreno arado: "empty", "growing", "ready" ou "withered" (estragada).
func crop_stage(b: Dictionary) -> String:
	var crop := String(b.get("crop", ""))
	if crop == "":
		return "empty"
	var seed: Dictionary = _shop_items.get(crop, {})
	var grow := _dur(int(seed.get("time", 0)))
	var age := now() - int(b.get("planted_at", 0))
	if age < grow:
		return "growing"
	if not test_mode and not seed.get("never_spoils", false) and age >= grow + grow * int(_collect.get("spoil_factor", 2)):
		return "withered"
	return "ready"


## O que a interface mostra numa construção: {"icon": "coin" | "bag" | "products" | "",
## "action": ação do clique ("collect", "supply", "harvest", "clear_crop", "plant" ou ""),
## "text": texto ao passar o mouse, "crop": semente plantada, "grown": 0..1, "withered": bool}.
func building_status(b: Dictionary) -> Dictionary:
	var item: Dictionary = _shop_items.get(b["id"], {})
	var out := {"icon": "", "action": "", "text": "", "crop": "", "grown": 0.0, "withered": false, "site": false}
	if not is_built(b):
		var steps := build_steps(String(b["id"]))
		out["icon"] = "build"
		out["action"] = "build_step"
		out["site"] = true
		out["text"] = "Em obra: %d/%d etapas (1 de Energia cada)" % [int(b["build"]), steps]
		return out
	if not is_open(b):
		out["icon"] = "ribbon"
		out["action"] = "inaugurate"
		out["text"] = "Pronto para inaugurar"
		return out
	if not has_road(b):
		out["icon"] = "road"
		out["text"] = "Sem rua: ligue com Rua, Calçada ou Trilha"
		return out
	match category(b["id"]):
		"residence", "public":
			if _has_timer(item):
				var left := int(b.get("t", 0)) + _dur(int(item["time"])) - now()
				if left <= 0:
					out["icon"] = "coin" if category(b["id"]) == "residence" else "bag"
					out["action"] = "collect"
					out["text"] = "Pronto: %s" % _gold_text(b, item)
				else:
					out["text"] = "Pronto em %s" % format_time(left)
		"business":
			var goal := int(item.get("customers", 0))
			if not b.get("supplied", false):
				out["icon"] = "products"
				out["action"] = "supply"
				out["text"] = "Abastecer: %d Produtos" % int(item.get("products", 0))
			elif float(b.get("served", 0.0)) >= goal:
				out["icon"] = "bag"
				out["action"] = "collect"
				out["text"] = "Pronto: %s" % _gold_text(b, item)
			else:
				out["text"] = "Atendidos: %d/%d" % [int(float(b.get("served", 0.0))), goal]
		"field":
			var stage := crop_stage(b)
			out["crop"] = String(b.get("crop", ""))
			match stage:
				"empty":
					out["action"] = "plant"
					out["text"] = "Terreno vazio: clique para plantar"
				"growing":
					var seed: Dictionary = _shop_items.get(out["crop"], {})
					var grow := maxi(1, int(seed.get("time", 1)))
					var age := now() - int(b.get("planted_at", 0))
					out["grown"] = clampf(float(age) / grow, 0.0, 1.0)
					out["text"] = "%s: pronto em %s" % [seed.get("name", ""), format_time(grow - age)]
				"ready":
					out["grown"] = 1.0
					out["action"] = "harvest"
					out["text"] = "%s: pronto para colher" % _shop_items.get(out["crop"], {}).get("name", "")
				"withered":
					out["grown"] = 1.0
					out["withered"] = true
					out["action"] = "clear_crop"
					out["text"] = "Estragou: clique para limpar"
	return out


## 125 -> "2:05"; 3725 -> "1:02:05".
static func format_time(seconds: int) -> String:
	seconds = maxi(0, seconds)
	var h := seconds / 3600
	var m := (seconds % 3600) / 60
	var s := seconds % 60
	return "%d:%02d:%02d" % [h, m, s] if h > 0 else "%d:%02d" % [m, s]


## Segundos até a próxima Energia da recarga (0 = barra cheia).
func energy_next_in() -> int:
	var res := resources()
	if int(res.get("energy", 0)) >= int(res.get("energy_max", 0)):
		return 0
	var period := maxi(1, int(_limits.get("energy_regen_seconds", 300)))
	return period - (now() - int(state.get("energy_at", now()))) % period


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


## Habilitações que a próxima expansão pede: a primeira não pede nenhuma (data/expansions.json, permits).
func expansion_permits() -> int:
	var permits: Array = _expansions.get("permits", [0])
	var bought := unlocked_sectors().size()
	return int(permits[clampi(bought, 0, permits.size() - 1)])


## Quantos o jogador tem de um item de inventário (ex.: "permit" = Habilitações).
func item_count(id: String) -> int:
	return int(state.get("inventory", {}).get(id, 0))


## Cidade de um jogador novo (data/start_city.json), com a posição somada a "origin".
func _start_buildings() -> Array:
	var data := _read_json(START_DATA)
	var o: Array = data.get("origin", [0, 0])
	var out: Array = []
	for entry: Dictionary in data.get("buildings", []):
		var c: Array = entry.get("cell", [0, 0])
		var b := {"id": String(entry.get("id", "")), "cell": [int(o[0]) + int(c[0]), int(o[1]) + int(c[1])], "rot": int(entry.get("rot", 0)) % 2}
		# "ready": a construção já começa pronta para coletar (a cidade inicial já funciona).
		_init_building(b, bool(entry.get("ready", false)))
		out.append(b)
	return out


# --- Novo jogo, save e load ---

func new_game() -> void:
	var data := _read_json(RESOURCES_DATA)
	var start: Dictionary = data.get("start", {})
	var res := {}
	for key in RESOURCE_KEYS:
		res[key] = int(start.get(key, 1 if key == "level" else 0))
	state = {
		"version": SAVE_VERSION,
		"created_at": now(),
		"updated_at": now(),
		"resources": res,
		"population": 0,
		"population_max": 0,
		"energy_at": now(),
		"missions": {},
		"unlocked_items": [],
		"inventory": {},
		"collectibles": {},
		"neighbors": _default_neighbors(),
		"buildings": _start_buildings(),
		"expansions": [],
	}
	_recalc_limits()
	if autosave:
		save_game()
	state_changed.emit()


## Grava com segurança: arquivo temporário, guarda o anterior como .bak e renomeia.
func save_game(path: String = "") -> Error:
	if path == "":
		path = save_path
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
func load_game(path: String = "") -> bool:
	if path == "":
		path = save_path
	for p: String in [path, path + ".bak"]:
		if not FileAccess.file_exists(p):
			continue
		var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(p))
		if data is Dictionary and data.has("version") and data.has("resources"):
			if int(data["version"]) > SAVE_VERSION:
				push_error("GameSim: save de versão mais nova (%d)" % int(data["version"]))
				return false
			state = _normalize(data)
			_recalc_limits()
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
		var nb := {"id": String(b.get("id", "")), "cell": [int(b["cell"][0]), int(b["cell"][1])], "rot": int(b.get("rot", 0)) % 2}
		# Saves de antes da versão 5 não tinham cronômetros nem plantações: as construções começam do zero.
		_init_building(nb, false)
		for key: String in ["t", "served_at", "planted_at"]:
			if b.has(key) and nb.has(key):
				nb[key] = int(b[key])
		if b.has("served") and nb.has("served"):
			nb["served"] = float(b["served"])
		if b.has("supplied") and nb.has("supplied"):
			nb["supplied"] = bool(b["supplied"])
		if b.has("crop") and nb.has("crop"):
			nb["crop"] = String(b["crop"])
		list.append(nb)
	data["buildings"] = list
	data["energy_at"] = int(data.get("energy_at", now()))
	# Missões: {id: {state: "active" | "done", progress: [n, ...]}} (saves de antes da versão 5 começam sem missões).
	var missions := {}
	var saved_missions: Variant = data.get("missions", {})
	if saved_missions is Dictionary:
		for id: String in saved_missions:
			var m: Dictionary = saved_missions[id]
			var progress: Array = []
			for n: Variant in m.get("progress", []):
				progress.append(int(n))
			missions[id] = {"state": String(m.get("state", "active")), "progress": progress}
	data["missions"] = missions
	var unlocked: Array = []
	for id: Variant in data.get("unlocked_items", []):
		unlocked.append(String(id))
	data["unlocked_items"] = unlocked
	var inventory := {}
	var saved_inventory: Variant = data.get("inventory", {})
	if saved_inventory is Dictionary:
		for id: String in saved_inventory:
			inventory[id] = int(saved_inventory[id])
	data["inventory"] = inventory
	var collectibles := {}
	var saved_collectibles: Variant = data.get("collectibles", {})
	if saved_collectibles is Dictionary:
		for id: String in saved_collectibles:
			var counts: Array = []
			for n: Variant in saved_collectibles[id]:
				counts.append(int(n))
			collectibles[id] = counts
	data["collectibles"] = collectibles
	data["version"] = SAVE_VERSION
	# A população e os limites são recalculados pela cidade depois de carregar (_recalc_limits).
	for key: String in ["population", "population_max"]:
		data[key] = int(data.get(key, 0))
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
	_collect = _read_json(COLLECT_DATA)
	_limits = _read_json(RESOURCES_DATA)
	_terrain = _read_json(TERRAIN_DATA)
	_collections = _read_json(COLLECTIONS_DATA)
	var mdata := _read_json(MISSIONS_DATA)
	_missions = mdata.get("missions", [])
	_mission_lines = mdata.get("lines", {})
	_shop_items.clear()
	for tab: Dictionary in _read_json(SHOP_DATA).get("tabs", []):
		for item: Dictionary in tab.get("items", []):
			item["_tab"] = String(tab.get("id", ""))
			_shop_items[String(item.get("id", ""))] = item


func _read_json(path: String) -> Dictionary:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if data is Dictionary:
		return data
	push_error("GameSim: não consegui ler %s" % path)
	return {}
