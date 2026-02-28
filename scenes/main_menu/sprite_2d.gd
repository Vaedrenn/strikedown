extends Sprite2D

@export var max_offset := 20.0   # How far the bg can move
@export var smoothness := 5.0    # How fast it follows

var base_pos: Vector2

func _ready():
	base_pos = position

func _process(delta: float) -> void:
	var viewport_size = get_viewport_rect().size
	var mouse = get_viewport().get_mouse_position()

	# Normalize mouse to -1..1 range
	var norm = (mouse / viewport_size) * 2.0 - Vector2.ONE

	# Target offset
	var target = base_pos + norm * max_offset

	# Smooth follow
	position = position.lerp(target, smoothness * delta)
	
	print(position)
