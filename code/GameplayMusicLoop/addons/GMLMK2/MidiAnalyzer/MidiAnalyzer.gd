@tool
extends Node
class_name MidiAnalyzer

signal note_pressed(note_name)
signal note_released(note_name)
signal chord_detected(chordName)
signal melody_complete(melodyNumber)

static var playedChord = ""
static var playedMelody = ""

var pitch_names = Array()
var octave_number = 0

func _ready():
	OS.close_midi_inputs()
	OS.open_midi_inputs()
	_print_connected_midi_inputs()
	_create_pitch_name_array()

func _input(input_event):
	if input_event is InputEventMIDI and input_event.pitch != 0:
		_print_midi_info(input_event)

func _print_midi_info(midi_event: InputEventMIDI):
	if midi_event.message == 9:
		emit_signal("note_pressed", pitch_names[midi_event.pitch - 21])
	if midi_event.message == 8:
		emit_signal("note_released", pitch_names[midi_event.pitch - 21])

func _print_connected_midi_inputs():
	for n in OS.get_connected_midi_inputs().size():
		print(OS.get_connected_midi_inputs()[n] + " connected.")

func _create_pitch_name_array():
	pitch_names.append("A" + str(octave_number))
	pitch_names.append("Bb" + str(octave_number))
	pitch_names.append("B" + str(octave_number))
	octave_number = octave_number + 1
	for n in 7:
		pitch_names.append("C" + str(octave_number))
		n = n + 1
		pitch_names.append("C#" + str(octave_number))
		n = n + 1
		pitch_names.append("D" + str(octave_number))
		n = n + 1
		pitch_names.append("D#" + str(octave_number))
		n = n + 1
		pitch_names.append("E" + str(octave_number))
		n = n + 1
		pitch_names.append("F" + str(octave_number))
		n = n + 1
		pitch_names.append("F#" + str(octave_number))
		n = n + 1
		pitch_names.append("G" + str(octave_number))
		n = n + 1
		pitch_names.append("G#" + str(octave_number))
		n = n + 1
		pitch_names.append("A" + str(octave_number))
		n = n + 1
		pitch_names.append("Bb" + str(octave_number))
		n = n + 1
		pitch_names.append("B" + str(octave_number))
		octave_number = octave_number + 1
	pitch_names.append("C" + str(octave_number))

func _on_note_pressed(note_name):
	pass

func _on_note_released(note_name):
	pass

func _on_chord_analyzer_chord_detected(chordName):
	playedChord = chordName

func _on_melody_analyzer_melody_complete(melodyName):
	playedMelody = melodyName

static func get_played_chord():
	return playedChord
	playedChord = ""

static func get_played_melody():
	print(playedMelody)
	return playedMelody
	playedMelody = ""
