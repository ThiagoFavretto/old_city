class_name CityResources
extends Node
## Os 5 recursos da cidade: Ouro, Grana, Energia, Estoque e XP (docs/design/recursos.md).
## Guarda os valores e avisa pelo sinal `changed` quando qualquer um muda.

signal changed

const DATA_PATH := "res://data/resources.json"

var gold: int = 0
var cash: int = 0
var energy: int = 0
var energy_max: int = 0
var stock: int = 0
var stock_max: int = 0
var xp: int = 0
var level: int = 1

var _xp_to_next_level: Array[int] = []


func _ready() -> void:
	load_data(DATA_PATH)


func load_data(path: String) -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
	if not data is Dictionary:
		push_error("CityResources: não consegui ler %s" % path)
		return
	var start: Dictionary = data.get("start", {})
	gold = int(start.get("gold", 0))
	cash = int(start.get("cash", 0))
	energy_max = int(start.get("energy_max", 0))
	energy = int(start.get("energy", energy_max))
	stock_max = int(start.get("stock_max", 0))
	stock = int(start.get("stock", 0))
	xp = int(start.get("xp", 0))
	level = int(start.get("level", 1))
	_xp_to_next_level.clear()
	for value: Variant in data.get("xp_to_next_level", []):
		_xp_to_next_level.append(int(value))
	changed.emit()


## XP que falta acumular no nível atual para subir (0 = nível máximo da tabela).
func xp_needed() -> int:
	var i := level - 1
	return _xp_to_next_level[i] if i >= 0 and i < _xp_to_next_level.size() else 0


## Progresso do nível atual, de 0.0 a 1.0.
func level_progress() -> float:
	var needed := xp_needed()
	return 1.0 if needed <= 0 else clampf(float(xp) / needed, 0.0, 1.0)


func add_gold(amount: int) -> void:
	gold = maxi(gold + amount, 0)
	changed.emit()


func add_cash(amount: int) -> void:
	cash = maxi(cash + amount, 0)
	changed.emit()


func add_energy(amount: int) -> void:
	energy = clampi(energy + amount, 0, energy_max)
	changed.emit()


func add_stock(amount: int) -> void:
	stock = clampi(stock + amount, 0, stock_max)
	changed.emit()


## Soma XP e sobe de nível quantas vezes for preciso.
func add_xp(amount: int) -> void:
	xp = maxi(xp + amount, 0)
	while xp_needed() > 0 and xp >= xp_needed():
		xp -= xp_needed()
		level += 1
	changed.emit()


func to_dict() -> Dictionary:
	return {
		"gold": gold, "cash": cash,
		"energy": energy, "energy_max": energy_max,
		"stock": stock, "stock_max": stock_max,
		"xp": xp, "xp_needed": xp_needed(), "level": level,
	}


## Usado pela ponte de depuração para testar o HUD com outros valores.
func set_value(key: String, value: int) -> bool:
	if not key in ["gold", "cash", "energy", "energy_max", "stock", "stock_max", "xp", "level"]:
		return false
	set(key, value)
	changed.emit()
	return true
