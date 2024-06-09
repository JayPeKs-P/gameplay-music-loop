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
var button_to_delete = null
var section_to_delete = ""
var key_to_delete = ""

var event_to_remap = Array()
var remapping_button = null
var config = ConfigFile.new()



# Called when the node enters the scene tree for the first time.
func _ready():
	config.load("res://addons/GMLMK2/Config.cfg")
	visible = false
	_add_event_to_list()
	_create_event_list()
	

func _enter_tree():
	pass

#weird bug appears when trying to add a remap button on my laptop: the button gets added after 
#the "new chord" button, the "new melody" button however does not get added. instead a "new event" 
#button is added between remap and delete. -> seems to be win 11 related

func _add_event_to_list():
	for item in event_list.get_children():
		item.queue_free()
	
	var system_buttons = system_section.instantiate()
	event_list.add_child(system_buttons)
	
	var addChord_button = button_add_scene.instantiate()
	addChord_button.find_child("Label").text = "Add New Chord"
	system_buttons.add_child(addChord_button)
	addChord_button.pressed.connect(_on_newChord_button_pressed.bind())
	
	var addMelody_button = button_add_scene.instantiate()
	addMelody_button.find_child("Label").text = "Add New Melody"
	system_buttons.add_child(addMelody_button)
	addMelody_button.pressed.connect(_on_newMelody_button_pressed.bind())
	
	#var remap_button = button_add_scene.instantiate()
	#addMelody_button.find_child("Label").text = "Remap"
	#system_buttons.add_child(remap_button)
	#addMelody_button.pressed.connect(_on_remap_button_pressed.bind())
	
	var delete_button = button_add_scene.instantiate()
	delete_button.find_child("Label").text = "Delete Selected"
	system_buttons.add_child(delete_button)
	delete_button.pressed.connect(_on_delete_button_pressed.bind())
	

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
			
			action_label.text = key
			
			for note in config.get_value(section, key):
				input_label.text = input_label.text + "|" + note
			input_label.text = input_label.text + "|"
			
			event_list.add_child(button)
			
			button.pressed.connect(_select_button_to_delete.bind(button, section, key))
	
	var category = section_label.instantiate()
	category.text = "Recently Added"
	event_list.add_child(category)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_newChord_button_pressed():
	
	if is_addingChord != true:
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
	
	if is_addingMelody != true:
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
		
func _on_remap_button_pressed():
	pass


func _on_delete_button_pressed():
	if is_deleting:
		button_to_delete.queue_free()
		config.erase_section_key(section_to_delete, key_to_delete)
		
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")
		
		is_deleting = false
		button_to_delete = null
		section_to_delete = ""
		key_to_delete = ""

#this function lets you select a Chord/Meldody button, by changing the "editable" attribute of the
#label. furthermore, it erases the old key in the config and creates a new one. 
#it also prevents multiselect, by changing the attribute back, if another button is pressed.
func _select_button_to_delete(button, section, key):
	
	if !button.find_child("LabelEvent").editable:
		button.find_child("LabelEvent").editable = true
		if is_deleting:
			button_to_delete.find_child("LabelEvent").editable = false
		is_deleting = true
		button_to_delete = button
		section_to_delete = section
		key_to_delete = key
	else:
		button.find_child("LabelEvent").editable = false
		var key_value = config.get_value(section_to_delete, key_to_delete)
		config.set_value(section_to_delete, button.find_child("LabelEvent").text, key_value)
		config.erase_section_key(section_to_delete, key_to_delete)
		
		config.save("res://addons/GMLMK2/Config.cfg")
		config.load("res://addons/GMLMK2/Config.cfg")
		
		is_deleting = false
		button_to_delete = null
		section_to_delete = ""
		key_to_delete = ""


func _on_input_button_pressed (button, notes, section):
	button.find_child("LabelEvent").editable = false
	if !is_mapping:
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
	if is_mapping:
			event_to_remap.append(note_name)


func _on_midi_analyzer_chord_detected(chordName):
	chord_detected.emit(chordName)


func _on_midi_analyzer_melody_complete(melodyName):
	melody_complete.emit(melodyName)

