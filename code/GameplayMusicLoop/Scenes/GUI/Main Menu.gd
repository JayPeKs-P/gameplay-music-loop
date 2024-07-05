extends Control

var config = ConfigFile.new()
var SETTINGS_FILE_PATH = "res://Scenes/GUI/Resources/game_settings.cfg"
var CONFIG_FILE_PATH = "res://addons/GMLMK2/Config.cfg"



func _ready():
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.load(CONFIG_FILE_PATH)
		config.save(SETTINGS_FILE_PATH)
	config.load(SETTINGS_FILE_PATH)
	if config.get_value("Display", "Fullscreen"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_play_pressed():
	get_tree().change_scene_to_file("res://Scenes/Level_1/level_1.tscn")


func _on_options_pressed():
	get_tree().change_scene_to_file("res://Scenes/GUI/Options Menu.tscn")
 

func _on_quit_pressed():
	get_tree().quit()
