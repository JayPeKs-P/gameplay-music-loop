@tool

extends LightOccluder2D


# Called when the node enters the scene tree for the first time.
func _ready():
	if not Engine.is_editor_hint():
		var light_coll := LightOccluder2D.new()
		light_coll.polygon = $floor_block.polygon
		add_child(light_coll)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
