@tool
extends EditorPlugin

var interface = preload("res://addons/gml/Interface.tscn").instantiate()

func _enter_tree():
	add_control_to_bottom_panel(interface, "Gameplay Music Loop")


func _exit_tree():
	remove_control_from_bottom_panel(interface)
