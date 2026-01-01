extends Node

const STARTING_HEALTH := 2000
var total_health := STARTING_HEALTH
var weapon_value := 1000
var weapon_handicap := 0
var deck := []
var clicked_cards = []
var just_ran = false

@onready var game_board: GameBoard = $GameBoard

func game_ends(outcome: String) -> void:
	if outcome == "loss":
		game_board.game_over("loss")
	
	if outcome == "win":
		game_board.game_over("win")

func check_conditions() -> void:
	if total_health <= 0:
		game_ends("loss")
		return

	if clicked_cards.size() == 3:
		game_board.replenish_cards(deck, clicked_cards)
		clicked_cards = []

	if deck.size() == 0 and game_board.num_of_active_cards() == 0:
		game_ends("win")

func fight_enemy(card: Card) -> void:
	var incoming_damage = card.value
	if weapon_handicap > card.value:
		incoming_damage = card.value - weapon_value
		weapon_handicap = card.value
	if incoming_damage < 0:
		incoming_damage = 0
	var temp_health = total_health - incoming_damage
	changeHealth(temp_health)

func swap_weapon(card: Card) -> void:
	weapon_value = card.value
	weapon_handicap = 1000
	game_board.change_weapon(weapon_value)

func connect_start_menu_buttons() -> void:
	game_board.get_start_menu().start_pressed.connect(start_game)

func run_away() -> void:
	if just_ran:
		return
	
	just_ran = true
	var active_cards = game_board.get_active_cards()
	for card in active_cards:
		deck.append({"type": card.type, "value": card.value})
	clicked_cards = [0,1,2,3]
	game_board.replenish_cards(deck, clicked_cards)
	clicked_cards = []

func _ready() -> void:
	connect_start_menu_buttons()
	
func handle_card_click(card: Card):
	if card.card_position < 5:
		clicked_cards.append(card.card_position)
		card.visible = false
	if card.type == "enemy":
		fight_enemy(card)
	if card.type == "potion":
		var temp_health = total_health
		temp_health += card.value
		if temp_health > STARTING_HEALTH:
			temp_health = STARTING_HEALTH
		changeHealth(temp_health)
	if card.type == "weapon":
		swap_weapon(card)
	if card.type == "run":
		run_away()
	else:
		just_ran = false
	check_conditions()

func start_game() -> void:
	changeHealth(STARTING_HEALTH)
	clicked_cards = []
	deck = generate_deck()
	game_board.start_game(deck)

func generate_deck() -> Array:
	var output_array := []
	for type in ["weapon", "potion", "enemy", "enemy"]:
		for value in [1,2,3,4,5,6,7,8,9,10,11,12,13]:
			if value > 10 and type in ["weapon", "potion"]:
				continue
			output_array.append({"type": type, "value": value})
	output_array.shuffle()
	return output_array

## Gets called by the cards to connect cards to the game engine
## Yes, this is the correct and recommended way to do this.
## Signals go up and pass along themselves, functions call down.
func register_card(card): 
	card.card_clicked.connect(handle_card_click)
	
func changeHealth(new_health: int) -> void:
	total_health = new_health
	game_board.change_health(total_health)
