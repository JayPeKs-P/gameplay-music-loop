extends CharacterBody2D


const SPEED = 300.0
var Cchord = false
var Cmchord = false

func _physics_process(_delta):
	move_and_slide()
	velocity.y = 0
	if MidiAnalyzer.get_played_chord() == "C-Chord" || Input.is_key_pressed(KEY_D):
		velocity.x = SPEED
	elif MidiAnalyzer.get_played_chord() == "Cm-Chord" || Input.is_key_pressed(KEY_A):
		velocity.x = -SPEED
