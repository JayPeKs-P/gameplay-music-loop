extends Node

var movingUp = false
var atTop = false
var movingDown = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if(MidiAnalyzer.get_played_melody() == "Elevator-Melody"):
		movingUp = true
	if(movingUp && self.position.y > 288):
		self.position.y -= 3
	if(movingUp && self.position.y <= 288):
		atTop = true
		movingUp = false
	if(atTop && $"../PlayChar".position.y > 250):
		atTop = false
		movingDown = true
	if(movingDown && self.position.y < 480):
		self.position.y += 3
	if(movingDown && self.position.y >= 480):
		movingDown = false
