@tool
extends Control


@onready var input_button_scene = preload("res://addons/GMLMK2/input_button.tscn")
@onready var button_add_scene = preload("res://addons/GMLMK2/add_new_button.tscn")
@onready var event_list = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/EventList
@onready var err = config.load("res://addons/GMLMK2/Config.cfg")

signal chord_detected(chordName)
signal melody_complete(melodyNumber)

var is_addingChord = false
var is_addingMelody = false
var is_mapping = false
var event_to_remap = Array()
var remapping_button = null
var config = ConfigFile.new()



# Called when the node enters the scene tree for the first time.
func _ready():
	config.load("res://addons/GMLMK2/Config.cfg")
	visible = false
	_create_event_list()
	_add_event_to_list()

func _enter_tree():
	pass

func _add_event_to_list():
	var addChord_button = button_add_scene.instantiate()
	addChord_button.find_child("Label").text = "Add New Chord"
	event_list.add_child(addChord_button)
	addChord_button.pressed.connect(_on_newChord_button_pressed.bind())
	
	var addMelody_button = button_add_scene.instantiate()
	addMelody_button.find_child("Label").text = "Add New Melody"
	event_list.add_child(addMelody_button)
	addMelody_button.pressed.connect(_on_newMelody_button_pressed.bind())
	

func _create_event_list():
	config.load("res://addons/GMLMK2/Config.cfg")
	for item in event_list.get_children():
		item.queue_free()
	
	if err != OK:
		config.save("res://addons/GMLMK2/Saved_Data/config.cfg")
	
	for section in config.get_sections():
		for key in config.get_section_keys(section):
			var button = input_button_scene.instantiate()
			var action_label = button.find_child("LabelEvent")
			var input_label = button.find_child("LabelInput")
			action_label.text = key
			for note in config.get_value(section, key):
				input_label.text = input_label.text + "|" + note
			input_label.text = input_label.text + "|"
			event_list.add_child(button)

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
	

