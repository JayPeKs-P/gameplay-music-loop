extends CharacterBody2D


const SPEED = 300.0
var Cchord = false
var Cmchord = false

func _physics_process(delta):
	move_and_slide()
	velocity.y = 0
	if Cchord == true:
		velocity.x = SPEED
	elif Cmchord == true:
		velocity.x = -SPEED

func _on_gameplay_music_loop_chord_detected(chordName):
	if chordName == "C-Chord":
		Cchord = true
		Cmchord = false
	elif chordName == "Cm-Chord":
		Cmchord = true
		Cchord = false
