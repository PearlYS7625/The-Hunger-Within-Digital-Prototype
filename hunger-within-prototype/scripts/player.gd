extends CharacterBody2D


@export var SPEED = 300.0
@export var acceleration = 100

func restart_level() -> void:
	get_tree().reload_current_scene()


func _physics_process(delta: float) -> void:
	
	velocity = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		velocity.x = SPEED
	elif Input.is_action_pressed("move_left"):
		velocity.x = -SPEED
	elif Input.is_action_pressed("move_up"):
		velocity.y = -SPEED
	elif Input.is_action_pressed("move_down"):
		velocity.y = SPEED
		
		
	var number_of_collisions = get_slide_collision_count()
	for i in number_of_collisions:
		var collision_info = get_slide_collision(i)
		var collider = collision_info.get_collider()
		if collider.is_in_group("Hazards"):
			restart_level()

	move_and_slide()
