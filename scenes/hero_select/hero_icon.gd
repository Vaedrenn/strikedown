extends Button
class_name HeroIcon

@onready var border = $Border
@onready var icon_rect = $Border/Icon

var hover_entered_color = Color(0.0, 0.0, 0.0, 1.0)
var hover_exited_color = Color(1.0, 1.0, 1.0, 1.0)
var selected = false

func _ready():
	pass

func _on_mouse_entered() -> void:
	if not selected:
		border.color = hover_entered_color


func _on_mouse_exited() -> void:
	if not selected:
		border.color = hover_exited_color
	
	
func _pressed() -> void:
	if selected:
		selected = false
		border.color = hover_exited_color
	else:
		selected = true
		border.color = Color(0.859, 0.736, 0.437, 1.0)
	

func set_icon(icon):
	icon_rect.texture = icon
