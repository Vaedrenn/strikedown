extends CardLayout

@onready var texture: TextureRect = %Texture
@onready var atk: = $SubViewport/MarginContainer/UnitStats/AttackBadge
@onready var hp: = $SubViewport/MarginContainer/UnitStats/HPBadge
@onready var cost: = $SubViewport/MarginContainer/CostBadge


var res

func _update_display() -> void:
	res = card_resource as UnitCardResource
	set_texture(res.face_image)
	set_values()


func set_texture(suit_texture: Texture2D) -> void:
	texture.texture = suit_texture
	

func set_values() -> void:
	atk.value = str(res.atk)
	hp.value = str(res.hp)
	cost.value = str(res.cost)
