extends Node

var raining = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if(MidiAnalyzer.get_played_melody() == "Rain-Melody" || Input.is_key_pressed(KEY_R)):
		raining = true
	if(raining && self.position.y > -90):
		self.position.y -= 0.2
