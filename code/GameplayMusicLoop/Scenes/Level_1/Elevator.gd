extends Node

var movingUp = false
var atTop = false
var movingDown = false
var moving = false
var atBottom

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if((MidiAnalyzer.get_played_melody() == "Elevator-Melody" || Input.is_key_pressed(KEY_E))  && !movingUp && !atTop && !movingDown && !moving):
		atBottom = true
		moving = true
	if(moving && movingUp && self.position.y > 288):
		self.position.y -= 2
	if(moving && movingUp && self.position.y <= 288):
		atTop = true
		movingUp = false
	if(moving && atTop && $"../PlayChar".position.y > 380):
		atTop = false
		movingDown = true
	if(moving && movingDown && self.position.y < 480):
		self.position.y += 2
	if(moving && movingDown && self.position.y >= 480):
		movingDown = false
		atBottom = true
	if(moving && atBottom && ($"../PlayChar".position.x < self.position.x + 10 && $"../PlayChar".position.x > self.position.x - 10)):
		movingUp = true
		atBottom = false
