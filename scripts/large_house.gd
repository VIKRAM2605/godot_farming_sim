extends Node2D

func _ready() -> void:
	await get_tree().process_frame
	
	for door in get_tree().get_nodes_in_group("door"):
		door.activated.connect(_on_door_activated)
		door.deactivated.connect(_on_door_deactivated)

func _on_door_activated() -> void:
	print("door opened")



func _on_door_deactivated() -> void:
	print("door closed")