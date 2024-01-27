@tool
extends Control


@onready var input_button_scene = preload("res://addons/GMLMK2/input_button.tscn")
@onready var button_add_scene = preload("res://addons/GMLMK2/add_new_button.tscn")
@onready var event_list = $PanelContainer/MarginContainer/VBoxContainer/ScrollContainer/EventList

var is_adding = false
var is_mapping = false
var event_to_remap = Array()
var remapping_button = null



# Called when the node enters the scene tree for the first time.
func _ready():
	_create_event_list()
	_add_event_to_list()


func _add_event_to_list():
	var add_button = button_add_scene.instantiate()
	add_button.find_child("Label").text = "Add New Event"
	event_list.add_child(add_button)
	add_button.pressed.connect(_on_new_button_pressed.bind())
	

func _create_event_list():
	for item in event_list.get_children():
		item.queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_new_button_pressed():
	
	if is_adding != true:
		is_adding = true
		var button = input_button_scene.instantiate()
		var event_label = button.find_child("LabelEvent")
		var input_label = button.find_child("LabelInput")
		event_label.text = "New Event"
		event_label.editable = true
		input_label.text = ""
		
		var chord = Array()
		
		event_list.add_child(button)
		button.pressed.connect(_on_input_button_pressed.bind(button, chord))
	
	else:
		is_adding = false
		
	

func _on_input_button_pressed (button, chord):
	button.find_child("LabelEvent").editable = false
	if !is_mapping:
		is_mapping = true
		remapping_button = button
		
		button.find_child("LabelInput").text = "Play notes to bind..."
	else: 
		is_mapping = false
		
		var description = ""
		for event in event_to_remap.get_event():
			description = description + event_to_remap[event]
			chord.append(event_to_remap[event])
		
		button.find_child("LabelInput").text = description
		event_to_remap = Array()
	

func _input(event):
	if is_mapping && event is InputEventKey:
			event_to_remap.append(event)
		
	
