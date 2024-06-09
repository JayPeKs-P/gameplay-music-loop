extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if($"../PlayChar".position.y >= -10):
			self.position.y = -1
	else:
			self.position.y = $"../PlayChar".position.y
	if($"../PlayChar".position.x <= 10):
			self.position.x = 10
	else:
			self.position.x = $"../PlayChar".position.x
