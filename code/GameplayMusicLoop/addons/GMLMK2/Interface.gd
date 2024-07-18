@tool
extends Control

@onready var input_button_scene = preload("res://addons/GMLMK2/input_button.tscn")
@onready var button_add_scene = preload("res://addons/GMLMK2/add_new_button.tscn")
@onready var section_label = preload("res://addons/GMLMK2/section_names.tscn")
@onready var system_section = preload("res://addons/GMLMK2/system_button_divider.tscn")
@onready var compact_mode_button = $PanelContainer/MarginContainer/VBoxContainer/CheckBox
@onready var event_list = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/EventList


signal chord_detected(chordName)
signal melody_complete(melodyNumber)


var is_deleting = false
var is_recording = false
var button_to_change = null
var section_to_change = ""
var key_to_change = ""

var list_of_notes = Array()

var config = ConfigFile.new()
var settings = ConfigFile.new()
var CONFIG_FILE_PATH = "res://addons/GMLMK2/Config.cfg"
var SETTINGS_FILE_PATH = "user://game_settings.cfg"


func _ready():
	if !FileAccess.file_exists(CONFIG_FILE_PATH):
		config.set_value("Chords", "", "")
		config.set_value("Melodies", "", "")
	config.load(CONFIG_FILE_PATH)
	visible = false

	_add_system_buttons_to_list()
	_create_detailed_event_list()
	custom_minimum_size = Vector2(420,0)



func _clear_event_list():
	for item in event_list.get_children():
		item.queue_free()



func _add_system_buttons_to_list():
	var system_buttons = system_section.instantiate()
	event_list.add_child(system_buttons)
	
	var addChord_button = button_add_scene.instantiate()
	var addMelody_button = button_add_scene.instantiate()
	var record_button = button_add_scene.instantiate()
	var delete_button = button_add_scene.instantiate()
	
	addChord_button.find_child("Label").text = "Add Chord"
	system_buttons.add_child(addChord_button)
	addChord_button.pressed.connect(_on_newChord_button_pressed.bind())
	
	addMelody_button.find_child("Label").text = "Add Melody"
	system_buttons.add_child(addMelody_button)
	addMelody_button.pressed.connect(_on_newMelody_button_pressed.bind())
	
	record_button.find_child("Label").text = "Record"
	system_buttons.add_child(record_button)
	record_button.pressed.connect(_on_record_button_pressed.bind(record_button, delete_button))
	
	delete_button.find_child("Label").text = "Delete"
	system_buttons.add_child(delete_button)
	delete_button.pressed.connect(_on_delete_button_pressed.bind(record_button, delete_button))



func _create_detailed_event_list():
	config.load(CONFIG_FILE_PATH)
	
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
			
			action_label.text = key
			var value = config.get_value(section, key)
			settings.set_value(section, key, value)
			settings.save(SETTINGS_FILE_PATH)
			for note in config.get_value(section, key):
				input_label.text = input_label.text + "|" + note
			input_label.text = input_label.text + "|"
			
			event_list.add_child(button)
			
			button.pressed.connect(_select_button_to_change.bind(button, section, key))
	
	var category = section_label.instantiate()
	category.text = "Recently Added"
	event_list.add_child(category)



func _create_compact_event_list():
	config.load(CONFIG_FILE_PATH)
	
	for section in config.get_sections():
		if section == "Display":
			continue
		var category = section_label.instantiate()
		category.text = section
		event_list.add_child(category)
		
		for key in config.get_section_keys(section):
			var button = button_add_scene.instantiate()
			button.find_child("Label").text = key
			
			event_list.add_child(button)
			
			button.pressed.connect(_select_button_to_change.bind(button, section, key))



func _on_newChord_button_pressed():
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Chord"
		event_label.editable = true
		if is_recording: input_label.text = "Click Me"
		else: input_label.text = "Press Record"
		
		var section = "Chords"
		
		event_list.add_child(button)
		button.pressed.connect(_select_button_to_change.bind(button, section,event_label.text))



func _on_newMelody_button_pressed():
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Melody"
		event_label.editable = true
		if is_recording: input_label.text = "Click Me"
		else: input_label.text = "Press Record"
		
		var section = "Melodies"
		
		event_list.add_child(button)
		button.pressed.connect(_select_button_to_change.bind(button, section,event_label.text))



func _on_record_button_pressed(record_button, delete_button):
	var label_input = null
	var button = null
	if !is_recording:
		is_recording = true
		record_button.find_child("Label").add_theme_color_override("font_color", Color.ORANGE)
		is_deleting = false
		delete_button.find_child("Label").remove_theme_color_override("font_color")
	
	else:
		is_recording = false
		record_button.find_child("Label").remove_theme_color_override("font_color")
		button_to_change = null
		section_to_change = ""
		key_to_change = ""
		
		_clear_event_list()
		_add_system_buttons_to_list()
		_create_detailed_event_list()
		
	list_of_notes = Array()



func _on_delete_button_pressed(record_button, delete_button):
	if !is_deleting:
		is_deleting = true
		delete_button.find_child("Label").add_theme_color_override("font_color", Color.CRIMSON)
		is_recording = false
		record_button.find_child("Label").remove_theme_color_override("font_color")

	else: 
		config.save(CONFIG_FILE_PATH)
		settings.save(SETTINGS_FILE_PATH)
		config.load(CONFIG_FILE_PATH)
		settings.load(SETTINGS_FILE_PATH)
		
		is_deleting = false
		delete_button.find_child("Label").remove_theme_color_override("font_color")
		button_to_change = null
		section_to_change = ""
		key_to_change = ""



func _select_button_to_change(button, section, key):
	
	var label_event = button.find_child("LabelEvent").text
	var label_input = "|"
	var counter = 0
	
	DisplayServer.clipboard_set(label_event)
	
	if is_deleting:
		button.queue_free()
		config.erase_section_key(section, key)
		settings.erase_section_key(section, key)
		
	elif is_recording && button_to_change == null:
		button.find_child("LabelEvent").editable = true
		button.find_child("LabelInput").text = "Play notes to bind..."
		
		list_of_notes = Array()
		button_to_change = button
		section_to_change = section
		key_to_change = key
		
	elif !label_event.is_empty() && !label_event.contains("Change name") && button_to_change == button:
		button.find_child("LabelEvent").editable = false
		
		config.erase_section_key(section, key)
		
		for item in list_of_notes:
			label_input = label_input + list_of_notes[counter] + "|"
			counter = counter + 1 
		
		config.set_value(section, label_event, list_of_notes)
		
		
		button.find_child("LabelInput").text = label_input
		list_of_notes = Array()
		button_to_change = null
		section_to_change = ""
		key_to_change = ""
		
		config.save(CONFIG_FILE_PATH)
		config.load(CONFIG_FILE_PATH)
		
	elif label_event.is_empty():
			button.find_child("LabelEvent").text = "Change name"
	else:
		list_of_notes = Array()



func _on_midi_analyzer_note_pressed(note_name):
	if is_recording:
			list_of_notes.append(note_name)



func _on_midi_analyzer_chord_detected(chordName):
	chord_detected.emit(chordName)



func _on_midi_analyzer_melody_complete(melodyName):
	melody_complete.emit(melodyName)



func _on_check_box_toggled(button_pressed):
	if button_pressed:
		_clear_event_list()
		_create_compact_event_list()
		custom_minimum_size = Vector2(200,0)
	else:

		_clear_event_list()
		_add_system_buttons_to_list()
		_create_detailed_event_list()
		custom_minimum_size = Vector2(420,0)
