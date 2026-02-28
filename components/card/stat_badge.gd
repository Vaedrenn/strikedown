extends TextureRect


@export var value: String = "99"
@export var text_size: int = 20
@export var icon_size: int = 30
@export var text_color: Color = "3696ff"

@onready var label = $Label

func _ready() -> void:
	size = Vector2(icon_size, icon_size)
	label.text = value
	label.add_theme_font_size_override("font_size",text_size)
	label.add_theme_color_override("font_color", Color(text_color))
	if texture:
		$Panel.hide()
	
