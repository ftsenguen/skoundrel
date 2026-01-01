extends Node2D

class_name GameBoard

@onready var enemy_box: CanvasLayer = $EnemyBox
@onready var player_info:PlayerPanel = $PlayerInfoPanel 
@onready var start_menu: StartMenu = $StartMenuLayer

func get_start_menu() -> StartMenu:
	return start_menu

func populate_enemy_boxes(deck: Array) -> void:
	var cards = get_tree().get_nodes_in_group("cards")
	for index in cards.size():
		var card: Card = cards[index]
		if card.type == "run":
			continue
		var pulled_card = deck.pop_at(0)
		populate_enemy_box(card, pulled_card.type, pulled_card.value)

func populate_enemy_box(card: Card, type: String, value: int) -> void:
	card.type = type
	card.value = value
	card.update_card_image()

func change_health(new_value: int) -> void:
	player_info.change_health(new_value)

func change_weapon(new_value: int) -> void:
	player_info.change_weapon(new_value)

func start_game(deck: Array) -> void:
	var cards = get_tree().get_nodes_in_group("cards")
	for card in cards:
		card.visible = true
	start_menu.visible = false
	populate_enemy_boxes(deck)
	enemy_box.visible = true
	player_info.visible = true

func game_over(outcome: String) -> void:
	enemy_box.visible = false
	player_info.visible = false
	start_menu.visible = true
	if outcome == "loss":
		start_menu.change_label_message("You Lost!")
	if outcome == "win":
		start_menu.change_label_message("You Won!")

func replenish_cards(deck: Array, cards_to_replenish: Array) -> void:
	var cards = get_tree().get_nodes_in_group("cards")
	for index in cards_to_replenish:
		if deck.size() == 0:
			break
		var pulled_card = deck.pop_at(0)
		populate_enemy_box(cards[index], pulled_card.type, pulled_card.value)
		cards[index].visible = true

func num_of_active_cards() -> int:
	var cards := get_tree().get_nodes_in_group("cards")
	var counter := 0
	for card in cards:
		if card.visible:
			counter += 1
	return counter

func get_active_cards() -> Array:
	var return_array := []
	var cards = get_tree().get_nodes_in_group("cards")
	for card in cards:
		return_array.append({"value": card.value, "type": card.type})
	return return_array
