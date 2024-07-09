extends Node2D

@export_file var simultaneous_scene 



func _on_area_2d_body_entered(body):
	if body is Player:
		get_tree().change_scene_to_file(simultaneous_scene)

func _add_a_scene_manually():
	# This is like autoloading the scene, only
	# it happens after already loading the main scene.
	get_tree().root.add_child(simultaneous_scene)
