extends CharacterBody2D


@export var movement_speed : float = 150
var character_direcation : Vector2

func _physics_process(delta: float) -> void:
	character_direcation.x = Input.get_axis("move_left", "move_right")
	character_direcation.y = Input.get_axis("move_up", "move_down")
	
	if character_direcation:
		velocity = character_direcation * movement_speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, movement_speed)
	
	move_and_slide()
