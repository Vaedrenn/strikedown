## CardHand with multi-card selection. Click cards to select/deselect them.
## Selected cards get visually bumped upward. Used in the Balatro example.
##
## Important: always duplicate the selected array before moving cards to another
class_name player_hand extends CardHand



func _handle_clicked_card(card: Card) -> void:
	pass


func select(card: Card) -> void:
	card.position_offset = Vector2(0, -40)
	arrange_cards()


func deselect(card: Card) -> void:
	card.position_offset = Vector2.ZERO
	arrange_cards()


func _on_card_added(card: Card, _index: int) -> void:
	card.is_front_face = true
