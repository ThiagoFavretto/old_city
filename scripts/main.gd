extends Node2D
## Cena principal: liga a ferramenta selecionada ao mapa e atualiza o HUD.

@onready var city_map: CityMap = $CityMap
@onready var camera: Camera2D = $CityCamera
@onready var sim: GameSim = $GameSim
@onready var hud_label: Label = $HUD/Panel/Label

var tool_kind: int = CityMap.Kind.ROAD
var _painting := false
var _mouse_screen := Vector2(-1e6, -1e6)

const TOOL_KEYS := {
	KEY_1: CityMap.Kind.ROAD,
	KEY_2: CityMap.Kind.RESIDENTIAL,
	KEY_3: CityMap.Kind.COMMERCIAL,
	KEY_4: CityMap.Kind.INDUSTRIAL,
	KEY_5: CityMap.Kind.EMPTY,
}


func _ready() -> void:
	camera.position = city_map.map_center()
	_update_hud()


func _process(_delta: float) -> void:
	# A câmera pode mover sem o mouse mexer, então recalcula o lote sob o cursor a cada quadro.
	_update_cursor()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if TOOL_KEYS.has(event.keycode):
			tool_kind = TOOL_KEYS[event.keycode]
			_update_hud()
		elif event.keycode == KEY_ESCAPE:
			get_tree().quit()
	elif event is InputEventMouseMotion:
		_mouse_screen = event.position
		_update_cursor()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_mouse_screen = event.position
		_painting = event.pressed
		_update_cursor()


func _update_cursor() -> void:
	var local: Vector2 = city_map.get_global_transform_with_canvas().affine_inverse() * _mouse_screen
	var cell := city_map.local_to_cell(local)
	city_map.set_hovered(cell)
	if _painting:
		city_map.set_kind(cell, tool_kind)


func _update_hud() -> void:
	hud_label.text = "Ferramenta: %s\n1 Rua  2 Residencial  3 Comercial  4 Industrial  5 Demolir\nClique/arraste: construir  |  WASD/meio do mouse: mover  |  Roda: zoom  |  Esc: sair" % CityMap.KIND_NAMES[tool_kind]


# --- Métodos para a ponte de depuração da IA (addons/game_bridge) ---

## Posição na tela (pixels da janela) do centro de um lote.
func bridge_cell_to_screen(x: int, y: int) -> Array:
	var p: Vector2 = city_map.get_global_transform_with_canvas() * city_map.cell_to_local(Vector2i(x, y))
	return [p.x, p.y]


## Resumo do estado: ferramenta atual e quantos lotes de cada tipo existem.
func bridge_state() -> Dictionary:
	var counts := {}
	for kind in CityMap.KIND_NAMES:
		counts[_state_name(kind)] = 0
	var painted := []
	for y in city_map.map_size.y:
		for x in city_map.map_size.x:
			var k := city_map.get_kind(Vector2i(x, y))
			counts[_state_name(k)] += 1
			if k != CityMap.Kind.EMPTY:
				painted.append({"cell": [x, y], "kind": CityMap.KIND_NAMES[k]})
	return {"tool": CityMap.KIND_NAMES[tool_kind], "counts": counts, "painted": painted, "camera": [camera.position.x, camera.position.y], "zoom": camera.zoom.x, "resources": sim.resources(), "xp_needed": sim.xp_needed()}


## Muda um recurso para testar o HUD (gold, cash, energy, energy_max, products, products_max, xp, level).
func bridge_set_resource(key: String, value: int) -> Dictionary:
	var result := sim.execute({"action": "debug_set_resource", "key": key, "value": value})
	if not result["ok"]:
		return result
	return sim.resources()


func _state_name(kind: int) -> String:
	return "Vazio" if kind == CityMap.Kind.EMPTY else CityMap.KIND_NAMES[kind]
