extends Path2D

@export var needs_input_to_activate = false


@export var water_speed = 1.0
@export var activation_input = "H"


@onready var path = $PathFollow2D
@onready var animation = $AnimationPlayer
@onready var water_body = $AnimatableBody2D/Sprite2D

var is_moving = false
var from_end = false

var time_passed = 0


func _ready():
	if !needs_input_to_activate:
		animation.play("move")
		animation.speed_scale = water_speed
		set_physics_process(false)



func _physics_process(_delta):
	if needs_input_to_activate:
		time_passed += 1
		if !is_moving && ((MidiAnalyzer.get_played_melody() == activation_input || MidiAnalyzer.get_played_chord() == activation_input) || Input.is_key_pressed(KEY_H)):
			time_passed = 0
			animation.play("move")
			animation.speed_scale = water_speed
			is_moving = true
		elif is_moving && time_passed == 120 / water_speed:
			animation.pause()
			is_moving = false


func _on_area_2d_body_entered(body):
	if body is Player:
		body.handle_danger()
