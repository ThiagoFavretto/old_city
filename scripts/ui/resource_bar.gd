class_name ResourceBar
extends MarginContainer
## Barra do topo com os 5 recursos: Ouro, Grana, Energia, Produtos e XP.

const ENERGY_COLOR := Color("f5a623")
const XP_COLOR := Color("42a5f5")

@export var sim: GameSim

var _gold: ResourcePill
var _cash: ResourcePill
var _energy: ResourcePill
var _products: ResourcePill
var _xp: ResourcePill


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	for side in ["left", "right"]:
		add_theme_constant_override("margin_" + side, 14)
	add_theme_constant_override("margin_top", 6)

	var row := HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 10)
	add_child(row)

	_gold = _add_pill(row, ResourcePill.Icon.GOLD, 190)
	_cash = _add_pill(row, ResourcePill.Icon.CASH, 130)
	_add_spacer(row)
	_energy = _add_pill(row, ResourcePill.Icon.ENERGY, 270)
	_energy.fill_color = ENERGY_COLOR
	_add_spacer(row)
	_products = _add_pill(row, ResourcePill.Icon.PRODUCTS, 190)
	_add_spacer(row)
	_xp = _add_pill(row, ResourcePill.Icon.XP, 230)
	_xp.fill_color = XP_COLOR

	if sim:
		sim.state_changed.connect(_refresh)
		_refresh()
		# O tempo até a próxima Energia muda a cada segundo, mesmo sem ação do jogador.
		var timer := Timer.new()
		timer.wait_time = 1.0
		timer.autostart = true
		timer.timeout.connect(_refresh)
		add_child(timer)


func _add_pill(row: HBoxContainer, icon: ResourcePill.Icon, width: float) -> ResourcePill:
	var pill := ResourcePill.new()
	pill.icon = icon
	pill.custom_minimum_size.x = width
	row.add_child(pill)
	return pill


func _add_spacer(row: HBoxContainer) -> void:
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spacer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(spacer)


func _refresh() -> void:
	var r := sim.resources()
	if r.is_empty():
		return
	var energy: int = r["energy"]
	var energy_max: int = r["energy_max"]
	_gold.text = format_number(r["gold"])
	_cash.text = format_number(r["cash"])
	_energy.text = "%d/%d" % [energy, energy_max]
	var next := sim.energy_next_in()
	if next > 0:
		_energy.text += "  +1 em %s" % GameSim.format_time(next)
	_energy.fill = minf(1.0, float(energy) / energy_max) if energy_max > 0 else 0.0
	# Energia acima do máximo é permitida (prêmios, bônus): o texto fica verde, ex.: 14/10 (DECIDIDO 2026-12-08).
	_energy.text_color = Color("7CFC6A") if energy > energy_max else Color.WHITE
	_products.text = "%s/%s" % [format_number(r["products"]), format_number(r["products_max"])]
	_xp.text = "NÍVEL %d" % r["level"]
	_xp.fill = sim.level_progress()


## 71873 -> "71.873" (separador de milhar brasileiro).
static func format_number(value: int) -> String:
	var digits := str(absi(value))
	var out := ""
	while digits.length() > 3:
		out = "." + digits.right(3) + out
		digits = digits.left(digits.length() - 3)
	return ("-" if value < 0 else "") + digits + out
