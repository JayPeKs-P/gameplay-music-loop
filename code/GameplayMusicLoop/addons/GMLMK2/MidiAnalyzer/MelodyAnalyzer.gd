@tool
extends Node

signal melodyComplete(melodyName)

var current_melody = null
var current_melody_name
var melodyDictionary = Dictionary()
var melodyNumber

var config = ConfigFile.new()
var SETTINGS_FILE_PATH = "res://Scenes/GUI/Resources/game_settings.cfg"
var CONFIG_FILE_PATH = "res://addons/GMLMK2/Config.cfg"

# Called when the node enters the scene tree for the first time.
func _ready():
	_initiate_melodydictionary()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_midi_analyzer_note_pressed(note_name):
	for melody in melodyDictionary:
		if current_melody != null && current_melody[0] != note_name && melody == current_melody_name:
			current_melody = null
		if melodyDictionary[melody].size() > 0 && (note_name == melodyDictionary[melody][0] || (current_melody != null && current_melody_name == melody)):
			if current_melody == null:
				current_melody = [] +  melodyDictionary[melody]
				current_melody_name = melody
			if current_melody[0] == note_name:
				current_melody.pop_at(0)
				$MelodyTimer.start()
			if current_melody.size() == 0:
				melodyComplete.emit(current_melody_name)

func _on_melody_timer_timeout():
	if current_melody != null:
		current_melody = null

func _on_melody_complete(melodyName):
	current_melody = null

func _initiate_melodydictionary():
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.load(CONFIG_FILE_PATH)
		config.save(SETTINGS_FILE_PATH)
	config.load(SETTINGS_FILE_PATH)
	for key in config.get_section_keys("Melodies"):
		melodyDictionary[key] = config.get_value("Melodies", key)
	melodyNumber = config.get_section_keys("Melodies").size()
