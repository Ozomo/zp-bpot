extends CharacterBody2D


const SPEED = 400

func get_input():
	var input_direction = Input.get_vector("Move_Left", "Move_Right", "Move_Up", "Move_Down")
	velocity = input_direction * SPEED

func _physics_process(_delta):
	look_at(get_global_mouse_position())
	get_input()
	if get_parent().find_child("Inventory").visible == false:
		move_and_slide()
