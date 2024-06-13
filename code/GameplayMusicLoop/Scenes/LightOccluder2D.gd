@tool

extends LightOccluder2D


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		self.occluder = $floor_block.polygon
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
