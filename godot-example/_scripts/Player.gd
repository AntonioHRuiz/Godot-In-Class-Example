extends CharacterBody2D


@export var SPEED = 300.0
@export var JUMP_VELOCITY = -400.0
@export var acceleration = 100

func restart_level() -> void:
	get_tree().reload_current_scene()

func _ready() -> void:
	$AnimatedSprite2D.play()

func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("move_right"):
		velocity.x = move_toward(velocity.x, SPEED, delta*acceleration)
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_h = false
	elif Input.is_action_pressed("move_left"):
		velocity.x = move_toward(velocity.x, -SPEED, delta*acceleration)
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_h = true
	else:
		velocity.x = 0
		$AnimatedSprite2D.animation = "idle"
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$AnimatedSprite2D.animation = "jump"
	
	
	if position.y > 600:
		restart_level()
		
	var number_of_collisions = get_slide_collision_count()
	for i in number_of_collisions:
		var collision_info = get_slide_collision(i)
		var collider = collision_info.get_collider()
		if collider.is_in_group("Hazards"):
			restart_level()

	move_and_slide()
