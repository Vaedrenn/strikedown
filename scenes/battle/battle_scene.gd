extends Node2D

@export var deck: CardDeck
@export var use_stagger_draw: bool = false

@onready var card_deck_manager: CardDeckManager = $CardDeckManager
@onready var hand: CardHand = $MarginContainer/MenuContainer/Hand
@onready var draw_pile: CardPile = $MarginContainer/DeckPiles/DeckBtn/Deck
@onready var discard_pile: CardPile = $MarginContainer/DeckPiles/DiscardPileBtn/DiscardPile



func _ready() -> void:
	CG.def_front_layout = LayoutID.CARD_FRONT
	CG.def_back_layout = LayoutID.CARD_BACK
#
	card_deck_manager.setup()
	deal()



func deal() -> void:
	var remaining_space := hand.get_remaining_space()
	var to_deal: int = remaining_space if remaining_space >= 0 else hand.max_hand_size
	
	if to_deal <= 0:
		return
	
	var pile_size: int = draw_pile.get_card_count()
	
	if pile_size >= to_deal:
		staggered_draw(draw_pile.draw_cards(to_deal))
	else:
		var overflow := to_deal - pile_size
		if pile_size > 0:
			staggered_draw(draw_pile.draw_cards(pile_size))
	
		discard_pile.move_all_to(draw_pile)
		draw_pile.shuffle()
	
		var new_pile_size := draw_pile.get_card_count()
		if new_pile_size > 0:
			staggered_draw(draw_pile.draw_cards(mini(overflow, new_pile_size)))



func staggered_draw(cards: Array[Card], hand: CardHand = hand, use_it: bool = use_stagger_draw):
	if use_it:
		for card in cards:
			hand.add_card(card)
			await get_tree().create_timer(.075).timeout
	else: hand.add_cards(cards)
	
	
	
