extends Area2D

@onready var sprite: Sprite2D = $tree

const MAX_HEALTH = 3
var health = MAX_HEALTH
var player_nearby = false

func _ready() -> void:
	add_to_group("tree")
	_stop_shake()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = false

func take_damage() -> void:
	if health <= 0:
		return
	health -= 1
	_start_shake()
	await get_tree().create_timer(0.3).timeout
	_stop_shake()
	print("tree health", health)

	if health <= 0:
		_drop_log()
		queue_free()

func _start_shake() -> void:
	sprite.material.set_shader_parameter("shake_intensity", 1.0)

func _stop_shake() -> void:
	sprite.material.set_shader_parameter("shake_intensity", 0.0)

func _drop_log() -> void:
	var logs = preload("res://scenes/log.tscn").instantiate()
	logs.global_position = global_position
	get_parent().add_child(logs)
