extends TextureRect

@export var value: String = "99":
	set(new_value):
		value = new_value
		if label:
			label.text = value

@export var text_size: int = 20:
	set(new_size):
		text_size = new_size
		if label:
			label.add_theme_font_size_override("font_size", text_size)

@export var text_color: Color = Color("3696ff"):
	set(new_color):
		text_color = new_color
		if label:
			label.add_theme_color_override("font_color", text_color)

@export var icon_size: int = 30:
	set(new_size):
		icon_size = new_size
		size = Vector2(icon_size, icon_size)

@onready var label = $Label

func _ready() -> void:
	size = Vector2(icon_size, icon_size)
	label.text = value
	label.add_theme_font_size_override("font_size", text_size)
	label.add_theme_color_override("font_color", text_color)
	if texture:
		$Panel.hide()
