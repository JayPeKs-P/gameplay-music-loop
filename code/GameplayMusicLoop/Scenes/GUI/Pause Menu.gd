extends Control

var is_paused = false

func _unhandled_input(event):
	if event.is_action_pressed("pause_game"):
		is_paused = set_paused(is_paused)

func set_paused(value):
	is_paused = !value
	get_tree().paused = is_paused
	show()

func _on_continue_button_pressed():
	get_tree().paused = false
	hide()


func _on_quit_button_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/GUI/Main Menu.tscn")
