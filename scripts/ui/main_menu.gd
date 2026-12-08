extends Control
## Menu inicial (pedido do Thiago, 2026-12-08): Novo jogo, Continuar e Teste IA.
## Continuar = save do jogador; Novo jogo = cidade inicial do zero no save do jogador (pede confirmação se já existe um);
## Teste IA = save separado da IA, com construção livre e tempos instantâneos (GameSession).

const GAME_SCENE := "res://scenes/main.tscn"

var _buttons: Dictionary = {}
var _confirm: ConfirmationDialog


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var sky := ColorRect.new()
	sky.color = Color("7ec8e3")
	sky.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(sky)
	var ground := ColorRect.new()
	ground.color = Color("6aa84f")
	ground.anchor_top = 0.72
	ground.anchor_right = 1.0
	ground.anchor_bottom = 1.0
	add_child(ground)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 18)
	center.add_child(col)
	var title := HudStyle.outlined_label("OLD CITY", 72, HudStyle.YELLOW)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(title)
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 12)
	col.add_child(spacer)

	_add_button(col, "new", "Novo jogo", HudStyle.YELLOW, HudStyle.YELLOW_HOVER, HudStyle.ORANGE)
	var has_save := GameSession.has_player_save()
	var level := _saved_level()
	_add_button(col, "continue", "Continuar" + (" (nível %d)" % level if level >= 0 else ""), Color("43a047"), Color("66bb6a"), Color("2e7d32"))
	(_buttons["continue"] as Button).disabled = not has_save
	if not has_save:
		(_buttons["continue"] as Button).tooltip_text = "Ainda não há jogo salvo."
	_add_button(col, "test", "Teste IA", Color("607d8b"), Color("78909c"), Color("455a64"))
	var note := Label.new()
	note.text = "Teste IA: save separado para os testes da IA (construção livre e tempos instantâneos)."
	note.add_theme_font_size_override("font_size", 14)
	note.add_theme_color_override("font_color", HudStyle.INK)
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(note)

	_confirm = ConfirmationDialog.new()
	_confirm.title = "Novo jogo"
	_confirm.dialog_text = "Começar um jogo novo apaga a cidade salva do Continuar. Começar mesmo assim?"
	_confirm.ok_button_text = "Começar do zero"
	_confirm.cancel_button_text = "Cancelar"
	_confirm.confirmed.connect(_start.bind("new"))
	add_child(_confirm)

	# Com a ponte de depuração, a primeira abertura vai direto para o Teste IA (a IA nunca toca no save do Thiago).
	if GameSession.bridge_on() and not GameSession.menu_seen:
		GameSession.menu_seen = true
		_start.call_deferred("test")
	GameSession.menu_seen = true


func _add_button(parent: Control, id: String, text: String, bg: Color, hover: Color, pressed: Color) -> void:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(340, 60)
	b.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	b.add_theme_font_size_override("font_size", 26)
	HudStyle.style_button(b, bg, hover, pressed, 14)
	for key in ["font_color", "font_hover_color", "font_pressed_color"]:
		b.add_theme_color_override(key, Color.WHITE)
	b.pressed.connect(_on_pressed.bind(id))
	parent.add_child(b)
	_buttons[id] = b


func _on_pressed(id: String) -> void:
	if id == "new" and GameSession.has_player_save():
		_confirm.popup_centered()
		return
	_start(id)


func _start(mode: String) -> void:
	GameSession.mode = mode
	get_tree().change_scene_to_file(GAME_SCENE)


## Nível da cidade salva, para mostrar no botão Continuar (-1 se não houver save).
func _saved_level() -> int:
	for p: String in [GameSession.PLAYER_SAVE, GameSession.PLAYER_SAVE + ".bak"]:
		if FileAccess.file_exists(p):
			var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(p))
			if data is Dictionary and data.get("resources") is Dictionary:
				return int(data["resources"].get("level", 0))
	return -1


# --- Ponte de depuração da IA ---

## Centro na tela de cada botão do menu e se está ativo.
func bridge_menu() -> Dictionary:
	var out := {}
	for id: String in _buttons:
		var b: Button = _buttons[id]
		out[id] = {"pos": [b.get_global_rect().get_center().x, b.get_global_rect().get_center().y], "disabled": b.disabled}
	return out


## Abre o jogo no Teste IA pela ponte. Só o Teste IA: a IA não abre o save do jogador.
func bridge_start_test() -> bool:
	_start("test")
	return true
