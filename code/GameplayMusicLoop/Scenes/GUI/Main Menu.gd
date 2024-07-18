extends Control

var config = ConfigFile.new()
var SETTINGS_FILE_PATH = "user://game_settings.cfg"
var CONFIG_FILE_PATH = "res://addons/GMLMK2/Config.cfg"



func _ready():
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.set_value("Chords","C-Chord",["C5", "E5", "G5"])
		config.set_value("Chords","Cm-Chord",["C5", "D#5", "G5"])
		config.set_value("Chords","Door-Chord",["C#4", "F#4", "B4", "E5", "A5", "D6"])
		config.set_value("Chords","G-Chord",["G5", "B5", "D6"])
		config.set_value("Melodies","Rain-Melody",["C5", "D5", "E5", "F5", "G5", "G5", "A5", "A5", "A5", "A5", "G5"])
		config.set_value("Melodies","Elevator-Melody",["Bb5", "Bb5", "Bb5", "Bb5", "Bb5", "Bb5", "G#5", "Bb5"])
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
