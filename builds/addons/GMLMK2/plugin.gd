@tool
extends EditorPlugin

var interface = preload("res://addons/GMLMK2/Gameplay Music Loop.tscn").instantiate()

func _enter_tree():
	add_control_to_dock(EditorPlugin.DOCK_SLOT_LEFT_BL, interface)


func _exit_tree():
	remove_control_from_docks(interface)
	interface.free()
