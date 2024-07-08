extends Path2D

@export var loop = true
@export var needs_input_to_activate = false

@export_group("If Platform Is Loop")
@export var loop_speed = 2.0
@export var start_loop_input = "E"
@export var stop_loop_input = "Q"
@export_group("")

@export_group("If Platform Is No Loop")
@export var line_speed = 1.0
@export var activation_input = "H"
@export_group("")

@onready var path = $PathFollow2D
@onready var animation = $AnimationPlayer

var is_moving = false
var from_end = false

var time_passed = 0


func _ready():
	if !loop && !needs_input_to_activate:
		animation.play("move")
		animation.speed_scale = line_speed
		set_physics_process(false)



func _physics_process(_delta):
	if !needs_input_to_activate:
		path.progress += loop_speed
		
	elif loop && needs_input_to_activate:
		if is_moving:
			path.progress += loop_speed
		if ((MidiAnalyzer.get_played_melody() == stop_loop_input || MidiAnalyzer.get_played_chord() == stop_loop_input) || Input.is_key_pressed(KEY_Q)) && is_moving:
			is_moving = false
			await get_tree().create_timer(1).timeout
		if ((MidiAnalyzer.get_played_melody() == start_loop_input || MidiAnalyzer.get_played_chord() == start_loop_input) || Input.is_key_pressed(KEY_E)) && !is_moving:
			is_moving = true
			await get_tree().create_timer(1).timeout
		
	elif !loop && needs_input_to_activate:
		time_passed += 1
		if !is_moving && ((MidiAnalyzer.get_played_melody() == activation_input || MidiAnalyzer.get_played_chord() == activation_input) || Input.is_key_pressed(KEY_H)):
			time_passed = 0
			animation.play("move")
			animation.speed_scale = line_speed
			is_moving = true
		elif is_moving && time_passed == 120 / line_speed:
			animation.pause()
			is_moving = false
