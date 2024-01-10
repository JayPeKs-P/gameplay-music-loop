extends CharacterBody2D

@export var speed = 600
@export var jump_strength = 1500
@export var maximum_jumps = 2
@export var double_jump_strength = 1200
@export var gravity = 4500

var jumps_made = 0


func _physics_process(delta):
	var horizontal_direction = (Input.get_action_strength("move_right") - Input.get_action_strength("move_left"))
	velocity.x = horizontal_direction * speed
	velocity.y += gravity * delta
	
	move_and_slide()
