extends CharacterBody2D


const SPEED = 50.0
var DoorChord = false
var y

func _ready():
	y = position.y

func _physics_process(_delta):
	move_and_slide()
	if DoorChord == true:
		velocity.y = -SPEED
		
	if(MidiAnalyzer.get_played_chord() == "Door-Chord" || Input.is_key_pressed(KEY_D)):
		DoorChord = true
