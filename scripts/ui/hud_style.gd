class_name HudStyle
extends RefCounted
## Cores e caixas do HUD do Old City, para todos os painéis terem a mesma cara.

const NAVY := Color(0.13, 0.16, 0.22, 0.92)
const NAVY_LIGHT := Color(0.2, 0.25, 0.34, 0.95)
const TEAL := Color("26a69a")
const CREAM := Color("f6f1e6")
const CREAM_HOVER := Color("fffaf0")
const CREAM_PRESSED := Color("e6dcc6")
const YELLOW := Color("f7b733")
const YELLOW_HOVER := Color("ffc94d")
const ORANGE := Color("ef7d22")
const INK := Color("23324a")
const OUTLINE := Color(0.05, 0.07, 0.12)


static func box(bg: Color, radius: int, border_width: int = 0, border: Color = Color.WHITE) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.set_corner_radius_all(radius)
	if border_width > 0:
		sb.set_border_width_all(border_width)
		sb.border_color = border
	sb.set_content_margin_all(6)
	return sb


## Aplica o visual de botão: fundo, borda e sombra, com estados de passar o mouse e apertar.
static func style_button(button: Button, bg: Color, hover: Color, pressed: Color, radius: int = 12) -> void:
	var normal := box(bg, radius, 2, Color(1, 1, 1, 0.9))
	normal.shadow_color = Color(0, 0, 0, 0.3)
	normal.shadow_size = 3
	normal.shadow_offset = Vector2(0, 2)
	var over := normal.duplicate() as StyleBoxFlat
	over.bg_color = hover
	var down := normal.duplicate() as StyleBoxFlat
	down.bg_color = pressed
	down.shadow_size = 0
	var off := normal.duplicate() as StyleBoxFlat
	off.bg_color = bg.darkened(0.25)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", over)
	button.add_theme_stylebox_override("pressed", down)
	button.add_theme_stylebox_override("disabled", off)
	button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	button.add_theme_color_override("font_color", INK)
	button.add_theme_color_override("font_hover_color", INK)
	button.add_theme_color_override("font_pressed_color", INK)


## Texto com contorno escuro, no estilo dos números da barra de recursos.
static func outlined_label(text: String, font_size: int, color: Color = Color.WHITE) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", OUTLINE)
	label.add_theme_constant_override("outline_size", maxi(4, font_size / 4))
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label
