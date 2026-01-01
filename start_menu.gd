extends CanvasLayer

class_name StartMenu

@onready var start_button: Button = %StartButton
@onready var message_label: Label = $StartMenu/PanelContainer/VBoxContainer/Message
signal start_pressed

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	
func _on_start_pressed() -> void:
	start_pressed.emit()

func change_label_message(message: String) -> void:
	message_label.text = message
