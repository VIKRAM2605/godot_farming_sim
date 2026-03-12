extends Area2D

signal activated
signal deactivated

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	add_to_group("door")	

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		animated_sprite_2d.stop()
		animated_sprite_2d.play("open_door")
		activated.emit()


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		animated_sprite_2d.play("close_door")
		await animated_sprite_2d.animation_finished
		animated_sprite_2d.play("default")
		deactivated.emit()