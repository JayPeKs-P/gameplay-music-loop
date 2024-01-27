@tool
extends Node

signal melodyComplete(melodyNumber)

var melody1 = ["G5", "D#5", "F5", "C6", "C6"]
var current_melody
var current_melody_number

# Called when the node enters the scene tree for the first time.
func _ready():
		current_melody = [] + melody1
		current_melody_number = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_midi_analyzer_note_pressed(note_name):
	if current_melody.size() > 0 && note_name == current_melody[0]:
		current_melody.pop_at(0)
		$MelodyTimer.start()
		if current_melody.size() == 0:
			melodyComplete.emit(current_melody_number)

func _on_melody_timer_timeout():
	if(current_melody.size() > 0):
		current_melody = [] + melody1

func _on_melody_complete(melodyNumber):
	if melodyNumber == 1:
		print("Melody 1 Complete!")
