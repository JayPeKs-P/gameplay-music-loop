@tool
extends Control

@onready var input_button_scene = preload("res://addons/GMLMK2/input_button.tscn")
@onready var button_add_scene = preload("res://addons/GMLMK2/add_new_button.tscn")
@onready var section_label = preload("res://addons/GMLMK2/section_names.tscn")
@onready var system_section = preload("res://addons/GMLMK2/system_button_divider.tscn")
@onready var event_list = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/EventList
@onready var err = config.load("res://addons/GMLMK2/Config.cfg")

signal chord_detected(chordName)
signal melody_complete(melodyNumber)


var is_deleting = false
var is_recording = false
var button_to_change = null
var section_to_change = ""
var key_to_change = ""

var list_of_notes = Array()
var config = ConfigFile.new()



func _ready():
	config.load("res://addons/GMLMK2/Config.cfg")
	visible = false
	_add_event_to_list()
	_create_event_list()

func _enter_tree():
	pass

func _add_event_to_list():
	for item in event_list.get_children():
		item.queue_free()
	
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

func _create_event_list():
	config.load("res://addons/GMLMK2/Config.cfg")
	
	if err != OK:
		config.save("res://addons/GMLMK2/Saved_Data/config.cfg")
	
	for section in config.get_sections():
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
	
	var category = section_label.instantiate()
	category.text = "Recently Added"
	event_list.add_child(category)

func _on_newChord_button_pressed():
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Chord"
		event_label.editable = true
		if is_recording: input_label.text = "Click Me"
		else: input_label.text = "Press Record"
		
		var section = "Chords"
		var chord = Array()
		
		event_list.add_child(button)
		button.pressed.connect(_select_button_to_change.bind(button, section,event_label.text, chord))


func _on_newMelody_button_pressed():
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Melody"
		event_label.editable = true
		if is_recording: input_label.text = "Click Me"
		else: input_label.text = "Press Record"
		
		var section = "Melodies"
		var melody = Array()
		
		event_list.add_child(button)
		button.pressed.connect(_select_button_to_change.bind(button, section,event_label.text, melody))


func _on_record_button_pressed(record_button, delete_button):
	var label_input = null
	var button = null
	if !is_recording:
		is_recording = true
		record_button.find_child("Label").add_theme_color_override("font_color", Color.ORANGE)
		is_deleting = false
		delete_button.find_child("Label").remove_theme_color_override("font_color")
		#for item in event_list.get_children():
			#button = item
			#button.find_child("LabelEvent").editable = false
			#label_input = button.find_child("LabelInput")
			#label_input.text = "Click Me"
	
	else:
		is_recording = false
		record_button.find_child("Label").remove_theme_color_override("font_color")
		button_to_change = null
		section_to_change = ""
		key_to_change = ""
		
		#for item in event_list.get_children():
			#item.find_child("LabelEvent").editable = false
			#label_input = item.find_child("LabelInput")
			#if label_input.text.contains("Click Me"): label_input.text = "Press Record"
		
	list_of_notes = Array()

func _on_delete_button_pressed(record_button, delete_button):
	if !is_deleting:
		is_deleting = true
		delete_button.find_child("Label").add_theme_color_override("font_color", Color.CRIMSON)
		is_recording = false
		record_button.find_child("Label").remove_theme_color_override("font_color")
		for item in event_list.get_children():
			item.find_child("LabelEvent").editable = false
	else: 
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")
		
		is_deleting = false
		delete_button.find_child("Label").remove_theme_color_override("font_color")
		button_to_change = null
		section_to_change = ""
		key_to_change = ""

func _select_button_to_change(button, section, key, notes):
	
	var label_event = button.find_child("LabelEvent").text
	var label_input = "|"
	var counter = 0
	
	
	if is_deleting:
		button.queue_free()
		config.erase_section_key(section, key)
		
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
		
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")
		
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

