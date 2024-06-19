extends Node2D

var simultaneous_scene = preload("res://Scenes/Level_2.tscn").instantiate()

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_area_2d_body_entered(body):
	if(body.name == "PlayChar"):
		get_tree().change_scene_to_file("res://Scenes/Level_2.tscn")

func _add_a_scene_manually():
	# This is like autoloading the scene, only
	# it happens after already loading the main scene.
	get_tree().root.add_child(simultaneous_scene)
