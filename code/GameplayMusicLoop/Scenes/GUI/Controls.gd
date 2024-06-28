extends TabBar

@onready var input_button_scene = preload("res://Scenes/GUI/Resources/input_button_ingame.tscn")
@onready var button_add_scene = preload("res://Scenes/GUI/Resources/add_new_button_ingame.tscn")
@onready var section_label = preload("res://Scenes/GUI/Resources/section_names_ingame.tscn")
@onready var system_section = preload("res://Scenes/GUI/Resources/system_button_divider_ingame.tscn")
@onready var event_list = $PanelContainerM/MarginContainerM/VBoxContainerM/ScrollContainerM/EventList
@onready var err = config.load("res://addons/GMLMK2/Config.cfg")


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
	_create_event_list()
	_add_event_to_list()
	

func _add_event_to_list():
	
	var system_buttons = system_section.instantiate()
	event_list.add_child(system_buttons)

	var save_button = button_add_scene.instantiate()
	save_button.find_child("Label").text = "Save"
	system_buttons.add_child(save_button)
	save_button.pressed.connect(_on_save_button_pressed.bind())

func _create_event_list():
	for item in event_list.get_children():
		item.queue_free()
	
	config.load("res://addons/GMLMK2/Config.cfg")
	
	if err != OK:
		config.save("res://addons/GMLMK2/Saved_Data/Config.cfg")
	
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
	config.save("res://addons/GMLMK2/Config.cfg")
	config.load("res://addons/GMLMK2/Config.cfg")

#func _on_midi_analyzer_note_pressed(note_name):
#	if is_remapping:
#			event_to_remap.append(note_name)

#func _on_midi_analyzer_chord_detected(chordName):
#	chord_detected.emit(chordName)

#func _on_midi_analyzer_melody_complete(melodyName):
#	melody_complete.emit(melodyName)
