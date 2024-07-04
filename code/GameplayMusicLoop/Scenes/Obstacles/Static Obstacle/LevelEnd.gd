extends Node2D

var simultaneous_scene = preload("res://Scenes/Level_2/level_2.tscn").instantiate()



func _on_area_2d_body_entered(body):
	if(body.name == "PlayChar"):
		get_tree().change_scene_to_file("res://Scenes/Level_2/level_2.tscn")

func _add_a_scene_manually():
	# This is like autoloading the scene, only
	# it happens after already loading the main scene.
	get_tree().root.add_child(simultaneous_scene)
