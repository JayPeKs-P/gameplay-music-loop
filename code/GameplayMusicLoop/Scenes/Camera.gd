extends Camera2D



# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
		if($"../PlayChar".position.y >= 324):
			self.position.y = 324
		else:
			self.position.y = $"../PlayChar".position.y
		if($"../PlayChar".position.x <= 576):
			self.position.x = 576
		else:
			self.position.x = $"../PlayChar".position.x
		
	
