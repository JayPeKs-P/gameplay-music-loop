extends Control



func _input(event):
	if event == "pause_game":
		get_tree().paused = false
		show()

func _on_continue_button_pressed():
	get_tree().paused = false
	hide()


func _on_quit_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/GUI/Main Menu.tscn")
