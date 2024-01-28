extends CharacterBody2D


const SPEED = 50.0
var DoorChord = false
var y

func _ready():
	y = position.y

func _physics_process(delta):
	move_and_slide()
	if DoorChord == true:
		velocity.y = -SPEED

func _on_gameplay_music_loop_chord_detected(chordName):
	if chordName == "Door-Chord":
		DoorChord = true
