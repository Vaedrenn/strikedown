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
	
	
	var cards: Array[CardResource] = []
	for i  in range(40):
		var test_card = UnitCardResource.new()
		test_card.atk = randi() % 10
		test_card.hp = randi() % 10
		test_card.cost = randi() % 10
		test_card.face_image = get_random_image_from_folder("res://art/enemy/")
		cards.append(test_card)
		
	var test_deck = CardDeck.new()
	test_deck.cards = cards
	
	card_deck_manager.setup(test_deck,draw_pile)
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
	
		#discard_pile.move_all_to(draw_pile)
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


func get_random_image_from_folder(folder_path: String) -> Texture2D:
	var dir = DirAccess.open(folder_path)
	if dir == null:
		return null

	var images = []
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if not dir.current_is_dir() and file_name.ends_with(".png") or file_name.ends_with(".jpg"):
			images.append(folder_path + "/" + file_name)
		file_name = dir.get_next()
	dir.list_dir_end()

	if images.is_empty():
		return null

	return load(images[randi() % images.size()])
	
	
