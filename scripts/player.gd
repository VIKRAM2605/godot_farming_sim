extends CharacterBody2D


const SPEED = 100.0
var last_direction = Vector2.DOWN
var is_acting = false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var axe_hitbox: Area2D = $hitbox_axe

var log_count: int = 0
var stone_count: int =0

func _ready() -> void:
	add_to_group("player")
	axe_hitbox.monitoring = false
	animated_sprite_2d.animation_finished.connect(_on_animation_finished)

func _physics_process(_delta: float) -> void:
	_process_movement()
	_process_animation()
	move_and_slide()

func _process_movement() -> void:
	if is_acting:
		velocity = Vector2.ZERO
		return

	var direction := Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down")
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		last_direction = direction
	else:
		velocity = Vector2.ZERO

func _process_animation() -> void:
	if Input.is_action_just_pressed("water"):
		is_acting = true
		_play_animation("watering", last_direction)
	elif Input.is_action_just_pressed("tilt"):
		is_acting = true
		_play_animation("tilling", last_direction)
	elif Input.is_action_just_pressed("chop"):
		_chop()
		is_acting = true
		_play_animation("chopping", last_direction)

	if is_acting and not animated_sprite_2d.is_playing():
		is_acting = false

	if not is_acting:
		if velocity != Vector2.ZERO:
			_play_animation("walk", last_direction)
		else:
			_play_animation("idle", last_direction)

func _play_animation(prefix: String, dir: Vector2) -> void:
	if dir.x > 0:
		animated_sprite_2d.play(prefix + "_right")
	elif dir.x < 0:
		animated_sprite_2d.play(prefix + "_left")
	elif dir.y > 0:
		animated_sprite_2d.play(prefix + "_front")
	elif dir.y < 0:
		animated_sprite_2d.play(prefix + "_back")

func _on_animation_finished() -> void:
	if animated_sprite_2d.animation.begins_with("chop"):
		axe_hitbox.monitoring = false
		_process_animation()

func _chop() -> void:
	_update_axe_hitbox()
	axe_hitbox.monitoring = true

func _update_axe_hitbox() -> void:
	if last_direction.x > 0:
		axe_hitbox.position = Vector2(10, -1)
	elif last_direction.x < 0:
		axe_hitbox.position = Vector2(-10, -1)
	elif last_direction.y < 0:
		axe_hitbox.position = Vector2(1, -21)
	elif last_direction.y > 0:
		axe_hitbox.position = Vector2(-1, 3)


func _on_hitbox_axe_area_entered(area: Area2D) -> void:
	if area.is_in_group("tree"):
		area.take_damage()
	elif area.is_in_group("rock"):
		area.take_damage()

func collect_logs() -> void:
	log_count += 1
	print(log_count)

func collect_stones()-> void:
	stone_count+=1
	print(stone_count)