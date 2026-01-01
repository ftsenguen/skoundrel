extends ColorRect
class_name Card

signal card_clicked(value: int, type: String, card_position: int)
@export var value: int
@export var type: String
@export var card_position: int
@export var is_active: = true
@onready var button_ref := $VBoxContainer/TextureButton
@onready var value_label_ref := $VBoxContainer/ValueLabel

func _ready() -> void:
	button_ref.pressed.connect(_on_click)
	var main := get_tree().get_first_node_in_group("main")
	main.register_card(self)
	
func _on_click() -> void:
	if self.type != "run":
		self.is_active = false
	card_clicked.emit(self) 

func update_card_image() -> void:
	button_ref.texture_normal = load("res://CardImages/" + self.type + "_" + str(self.value) + ".tres" )
	value_label_ref.text = str(self.value)
