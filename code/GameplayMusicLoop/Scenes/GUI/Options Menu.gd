extends Control

@onready var input_button_scene = preload("res://Scenes/GUI/Resources/input_button_ingame.tscn")
@onready var button_add_scene = preload("res://Scenes/GUI/Resources/add_new_button_ingame.tscn")
@onready var section_label = preload("res://Scenes/GUI/Resources/section_names_ingame.tscn")
@onready var system_section = preload("res://Scenes/GUI/Resources/system_button_divider_ingame.tscn")
@onready var event_list = $PanelContainerM/MarginContainerM/VBoxContainerM/ScrollContainerM/EventList
@onready var full_screen_button = $PanelContainerM/MarginContainerM/VBoxContainerM/Fullscreen

signal chord_detected(chordName)
signal melody_complete(melodyNumber)

var is_remapping = false
var button_to_change = null
var section_to_change = ""
var key_to_change = ""

var event_to_remap = Array()
var remapping_button = null

var config = ConfigFile.new()
var SETTINGS_FILE_PATH = "res://Scenes/GUI/Resources/game_settings.cfg"

func _ready():
	config.load(SETTINGS_FILE_PATH)
	if config.get_value("Display", "Fullscreen"):
		full_screen_button.set_pressed_no_signal(true)
	_create_event_list()
	


func _create_event_list():
	for item in event_list.get_children():
		item.queue_free()
	
	config.load(SETTINGS_FILE_PATH)
	
	for section in config.get_sections():
		if section == "Display":
			continue
		var category = section_label.instantiate()
		category.text = section
		event_list.add_child(category)

		
		for key in config.get_section_keys(section):
			var button = input_button_scene.instantiate()
			var action_label = button.find_child("LabelEvent")
			var input_label = button.find_child("LabelInput")
			var notes = Array()
			
			action_label.text = key
			
			for note in config.get_value(section, key):
				input_label.text = input_label.text + "|" + note
				notes.append(note)
			input_label.text = input_label.text + "|"
			
			event_list.add_child(button)
			
			button.pressed.connect(_select_button_to_change.bind(button, section, key, notes))

func _select_button_to_change(button, section, key, notes):
	var label_input = "|"
	var counter = 0
	
	if !is_remapping:
		is_remapping = true
		
		button.find_child("LabelInput").text = "Play notes to bind..."
		
		event_to_remap = Array()
		button_to_change = button
		section_to_change = section
		key_to_change = key
	elif button_to_change != button:
		event_to_remap = Array()
	else:
		is_remapping = false
		
		for item in event_to_remap:
			label_input = label_input + event_to_remap[counter] + "|"
			counter = counter + 1 
		
		config.set_value(section, button.find_child("LabelEvent").text, event_to_remap)
		
		
		button.find_child("LabelInput").text = label_input
		event_to_remap = Array()
		button_to_change = null
		section_to_change = ""
		key_to_change = ""

func _on_save_button_pressed():
	config.save(SETTINGS_FILE_PATH)
	config.load(SETTINGS_FILE_PATH)
	get_tree().change_scene_to_file("res://Scenes/GUI/Main Menu.tscn")

func _on_midi_analyzer_note_pressed(note_name):
	if is_remapping:
			event_to_remap.append(note_name)

func _on_midi_analyzer_chord_detected(chordName):
	chord_detected.emit(chordName)

func _on_midi_analyzer_melody_complete(melodyName):
	melody_complete.emit(melodyName)


func _on_fullscreen_toggled(button_pressed):
	if button_pressed:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		config.set_value("Display", "Fullscreen", true)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		config.set_value("Display", "Fullscreen", false)
