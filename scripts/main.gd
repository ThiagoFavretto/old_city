extends Node2D
## Cena principal: liga a ferramenta selecionada ao mapa e atualiza o HUD.

@onready var city_map: CityMap = $CityMap
@onready var camera: Camera2D = $CityCamera
@onready var hud_label: Label = $HUD/Panel/Label

var tool_kind: int = CityMap.Kind.ROAD
var _painting := false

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
	var cell := city_map.local_to_cell(city_map.get_local_mouse_position())
	city_map.set_hovered(cell)
	if _painting:
		city_map.set_kind(cell, tool_kind)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if TOOL_KEYS.has(event.keycode):
			tool_kind = TOOL_KEYS[event.keycode]
			_update_hud()
		elif event.keycode == KEY_ESCAPE:
			get_tree().quit()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_painting = event.pressed


func _update_hud() -> void:
	hud_label.text = "Ferramenta: %s\n1 Rua  2 Residencial  3 Comercial  4 Industrial  5 Demolir\nClique/arraste: construir  |  WASD/meio do mouse: mover  |  Roda: zoom  |  Esc: sair" % CityMap.KIND_NAMES[tool_kind]
