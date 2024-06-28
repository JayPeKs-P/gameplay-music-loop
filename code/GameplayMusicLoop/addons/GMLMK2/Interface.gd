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

var is_addingChord = false
var is_addingMelody = false
var is_mapping = false

var is_deleting = false
var is_remapping = false
var button_to_change = null
var section_to_change = ""
var key_to_change = ""

var event_to_remap = Array()
var remapping_button = null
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
	var remap_button = button_add_scene.instantiate()
	var delete_button = button_add_scene.instantiate()
	
	addChord_button.find_child("Label").text = "Add New Chord"
	system_buttons.add_child(addChord_button)
	addChord_button.pressed.connect(_on_newChord_button_pressed.bind())
	
	addMelody_button.find_child("Label").text = "Add New Melody"
	system_buttons.add_child(addMelody_button)
	addMelody_button.pressed.connect(_on_newMelody_button_pressed.bind())
	
	remap_button.find_child("Label").text = "Remap"
	system_buttons.add_child(remap_button)
	remap_button.pressed.connect(_on_remap_button_pressed.bind(remap_button, delete_button))
	
	delete_button.find_child("Label").text = "Delete"
	system_buttons.add_child(delete_button)
	delete_button.pressed.connect(_on_delete_button_pressed.bind(remap_button, delete_button))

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
			var changeable = false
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
	
	if !is_addingChord:
		is_addingChord = true
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Event"
		event_label.editable = true
		input_label.text = ""
		
		var section = "Chords"
		var chord = Array()
		
		event_list.add_child(button)
		button.pressed.connect(_on_input_button_pressed.bind(button, chord, section))
	
	else:
		is_addingChord = false

func _on_newMelody_button_pressed():
	
	if !is_addingMelody:
		is_addingMelody = true
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Event"
		event_label.editable = true
		input_label.text = ""
		
		var section = "Melodies"
		var melody = Array()
		
		event_list.add_child(button)
		button.pressed.connect(_on_input_button_pressed.bind(button, melody, section))
	
	else:
		is_addingMelody = false

func _on_remap_button_pressed(remap_button, delete_button):
	if !is_remapping:
		is_remapping = true
		remap_button.find_child("Label").add_theme_color_override("font_color", Color.ORANGE)
		is_deleting = false
		delete_button.find_child("Label").remove_theme_color_override("font_color")
		for item in event_list.get_children():
			item.find_child("LabelEvent").editable = false
	
	else:
		is_remapping = false
		remap_button.find_child("Label").remove_theme_color_override("font_color")
		button_to_change = null
		section_to_change = ""
		key_to_change = ""
		
	event_to_remap = Array()

func _on_delete_button_pressed(remap_button, delete_button):
	if !is_deleting:
		is_deleting = true
		delete_button.find_child("Label").add_theme_color_override("font_color", Color.CRIMSON)
		is_remapping = false
		remap_button.find_child("Label").remove_theme_color_override("font_color")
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
		
	elif is_remapping && button_to_change == null:
		button.find_child("LabelEvent").editable = true
		button.find_child("LabelInput").text = "Play notes to bind..."
		
		event_to_remap = Array()
		button_to_change = button
		section_to_change = section
		key_to_change = key
		
	elif !label_event.is_empty() && !label_event.contains("Change name") && button_to_change == button:
		button.find_child("LabelEvent").editable = false
		
		config.erase_section_key(section, key)
		
		for item in event_to_remap:
			label_input = label_input + event_to_remap[counter] + "|"
			counter = counter + 1 
		
		config.set_value(section, label_event, event_to_remap)
		
		
		button.find_child("LabelInput").text = label_input
		event_to_remap = Array()
		button_to_change = null
		section_to_change = ""
		key_to_change = ""
		
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")
		
	elif label_event.is_empty():
			button.find_child("LabelEvent").text = "Change name"
	else:
		event_to_remap = Array()

func _on_input_button_pressed (button, notes, section):
	button.find_child("LabelEvent").editable = false
	
	if is_deleting:
		button.queue_free()
		
	elif !is_mapping:
		is_mapping = true
		remapping_button = button
		
		button.find_child("LabelInput").text = "Play notes to bind..."
	else: 
		is_mapping = false
		
		var description = ""
		var counter = 0
		for item in event_to_remap:
			description = description + "|" + event_to_remap[counter]
			notes.append(event_to_remap[counter])
			counter = counter + 1
		description = description + "|"
		config.set_value(section, button.find_child("LabelEvent").text, notes)
		
		button.find_child("LabelInput").text = description
		event_to_remap = Array()
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")

func _on_midi_analyzer_note_pressed(note_name):
	if is_mapping != is_remapping:
			event_to_remap.append(note_name)

func _on_midi_analyzer_chord_detected(chordName):
	chord_detected.emit(chordName)

func _on_midi_analyzer_melody_complete(melodyName):
	melody_complete.emit(melodyName)

