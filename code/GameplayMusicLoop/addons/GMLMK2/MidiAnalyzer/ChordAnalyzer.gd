@tool
extends Node

signal chord_detected(chord, chordName)

var noteDictionary = Dictionary()
var octave_number = 0
var chordNumber = 0
var chordDictionary = Dictionary()
var emitted = false

var config = ConfigFile.new()
var SETTINGS_FILE_PATH = "res://Scenes/GUI/Resources/game_settings.cfg"
var CONFIG_FILE_PATH = "res://addons/GMLMK2/Config.cfg"

# Called when the node enters the scene tree for the first time.
func _ready():
	_initiate_notedictionary()
	_initiate_chorddictionary()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _initiate_chorddictionary():
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.load(CONFIG_FILE_PATH)
		config.save(SETTINGS_FILE_PATH)
	config.load(SETTINGS_FILE_PATH)
	for key in config.get_section_keys("Chords"):
		chordDictionary[key] = config.get_value("Chords", key)
	chordNumber = config.get_section_keys("Chords").size()

func _initiate_notedictionary():
	noteDictionary["A" + str(octave_number)] = false
	noteDictionary["Bb" + str(octave_number)] = false
	noteDictionary["B" + str(octave_number)] = false
	octave_number = octave_number + 1
	for n in 7:
		noteDictionary["C" + str(octave_number)] = false
		n = n + 1
		noteDictionary["C#" + str(octave_number)] = false
		n = n + 1
		noteDictionary["D" + str(octave_number)] = false
		n = n + 1
		noteDictionary["D#" + str(octave_number)] = false
		n = n + 1
		noteDictionary["E" + str(octave_number)] = false
		n = n + 1
		noteDictionary["F" + str(octave_number)] = false
		n = n + 1
		noteDictionary["F#" + str(octave_number)] = false
		n = n + 1
		noteDictionary["G" + str(octave_number)] = false
		n = n + 1
		noteDictionary["G#" + str(octave_number)] = false
		n = n + 1
		noteDictionary["A" + str(octave_number)] = false
		n = n + 1
		noteDictionary["Bb" + str(octave_number)] = false
		n = n + 1
		noteDictionary["B" + str(octave_number)] = false
		octave_number = octave_number + 1
	noteDictionary["C" + str(octave_number)] = false

func _check_chords(chord, chordName):
	var noteCounter = 0
	for n in chord:
		if noteDictionary[n]:
			noteCounter = noteCounter + 1
	if noteCounter == chord.size():
		chord_detected.emit(chordName)


func _on_midi_analyzer_note_pressed(note_name):
	noteDictionary[note_name] = true
	for chord in chordDictionary:
		_check_chords(chordDictionary[chord], chord)



func _on_midi_analyzer_note_released(note_name):
	noteDictionary[note_name] = false


func _on_chord_detected(chordName):
	pass
