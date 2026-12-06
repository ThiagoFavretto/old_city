class_name GameSim
extends Node
## Simulação do jogo: dona do estado da cidade e única que aplica as regras.
## A interface só lê o estado e pede ações com `execute()`. Na fase online, o servidor
## (TypeScript) faz este papel com o mesmo formato de estado e de ação
## (docs/design/online-e-servidor.md).

signal state_changed

const SAVE_VERSION := 1
const SAVE_PATH := "user://city_save.json"
const RESOURCES_DATA := "res://data/resources.json"
const RESOURCE_KEYS: Array[String] = ["gold", "cash", "energy", "energy_max", "products", "products_max", "xp", "level"]

## Estado serializável: só tipos simples (números, textos, listas, dicionários).
var state: Dictionary = {}
## Desligue em testes para não gravar arquivo.
var autosave := true

var _xp_to_next_level: Array[int] = []
## Relógio em segundos Unix. Testes podem trocar por um relógio falso.
var _clock: Callable = func() -> int: return int(Time.get_unix_time_from_system())


func _ready() -> void:
	_load_balance()
	if not load_game():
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


func _fail(message: String) -> Dictionary:
	return {"ok": false, "error": message}


# --- Leitura (a interface usa estas funções, nunca muda o estado) ---

func resources() -> Dictionary:
	return state.get("resources", {})


## XP que falta acumular no nível atual para subir (0 = nível máximo da tabela).
func xp_needed() -> int:
	var i: int = int(resources().get("level", 1)) - 1
	return _xp_to_next_level[i] if i >= 0 and i < _xp_to_next_level.size() else 0


## Progresso do nível atual, de 0.0 a 1.0.
func level_progress() -> float:
	var needed := xp_needed()
	return 1.0 if needed <= 0 else clampf(float(resources().get("xp", 0)) / needed, 0.0, 1.0)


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
		"buildings": [],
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
	for key: String in ["created_at", "updated_at"]:
		data[key] = int(data.get(key, 0))
	var res: Dictionary = data["resources"]
	for key in RESOURCE_KEYS:
		res[key] = int(res.get(key, 0))
	if not data.has("buildings"):
		data["buildings"] = []
	return data


func _load_balance() -> void:
	_xp_to_next_level.clear()
	for value: Variant in _read_json(RESOURCES_DATA).get("xp_to_next_level", []):
		_xp_to_next_level.append(int(value))


func _read_json(path: String) -> Dictionary:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if data is Dictionary:
		return data
	push_error("GameSim: não consegui ler %s" % path)
	return {}
