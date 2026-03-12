extends Area2D

const MAX_HEALTH: int = 5
var health: int = MAX_HEALTH

func _ready() -> void:
	add_to_group("rock")

func take_damage() -> void:
	if health <= 0:
		return
	
	health -= 1
	print("rock:", health)
	if health <= 0:
		_drop_stone()
		queue_free()

func _drop_stone() -> void:
	var stone = preload("res://scenes/stone.tscn").instantiate()
	stone.global_position = global_position
	get_parent().add_child(stone)
