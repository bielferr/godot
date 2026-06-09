extends CharacterBody2D

@export var step_size := 64.0  # tamanho de 1 “casa”

func _physics_process(_delta):
	var direction = Vector2.ZERO

	if Input.is_action_just_pressed("ui_right"):
		direction.x = 1
	elif Input.is_action_just_pressed("ui_left"):
		direction.x = -1
	elif Input.is_action_just_pressed("ui_down"):
		direction.y = 1
	elif Input.is_action_just_pressed("ui_up"):
		direction.y = -1

	if direction != Vector2.ZERO:
		global_position += direction * step_size
