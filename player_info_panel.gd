extends CanvasLayer

class_name PlayerPanel

@onready var player_health = %ActualHealth
@onready var weapon_value = %ActualWeapon

func change_health(new_health: int) -> void:
	player_health.text = str(new_health)
	
func change_weapon(new_weapon: int) -> void:
	weapon_value.text = str(new_weapon)
