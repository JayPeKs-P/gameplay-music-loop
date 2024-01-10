extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_midi_analyzer_note_pressed(note_name):
	if "C" in note_name and "#" not in note_name:
		$C_Key.color = Color.SKY_BLUE
	if "D" in note_name and "#" not in note_name:
		$D_Key.color = Color.SKY_BLUE
	if "E" in note_name:
		$E_Key.color = Color.SKY_BLUE
	if "F" in note_name and "#" not in note_name:
		$F_Key.color = Color.SKY_BLUE
	if "G" in note_name and "#" not in note_name:
		$G_Key.color = Color.SKY_BLUE
	if "A" in note_name:
		$A_Key.color = Color.SKY_BLUE
	if "B" in note_name and "b" not in note_name:
		$B_Key.color = Color.SKY_BLUE
	if "C#" in note_name:
		$"C#_Key".color = Color.BLUE
	if "D#" in note_name:
		$"D#_Key".color = Color.BLUE
	if "F#" in note_name:
		$"F#_Key".color = Color.BLUE
	if "G#" in note_name:
		$"G#_Key".color = Color.BLUE
	if "Bb" in note_name:
		$"Bb_Key".color = Color.BLUE

func _on_midi_analyzer_note_released(note_name):
	if "C" in note_name:
		$C_Key.color = Color.WHITE
	if "D" in note_name:
		$D_Key.color = Color.WHITE
	if "E" in note_name:
		$E_Key.color = Color.WHITE
	if "F" in note_name:
		$F_Key.color = Color.WHITE
	if "G" in note_name:
		$G_Key.color = Color.WHITE
	if "A" in note_name:
		$A_Key.color = Color.WHITE
	if "B" in note_name:
		$B_Key.color = Color.WHITE
	if "C#" in note_name:
		$"C#_Key".color = Color.BLACK
	if "D#" in note_name:
		$"D#_Key".color = Color.BLACK
	if "F#" in note_name:
		$"F#_Key".color = Color.BLACK
	if "G#" in note_name:
		$"G#_Key".color = Color.BLACK
	if "Bb" in note_name:
		$"Bb_Key".color = Color.BLACK

func _on_midi_analyzer_chord_detected(chordName):
	$CanvasLayer/Label.visible = true
	$CanvasLayer/Label.text = chordName
	$CanvasLayer/TextTimer.start()


func _on_text_timer_timeout():
	$CanvasLayer/Label.visible = false


func _on_midi_analyzer_melody_complete(melodyNumber):
	$CanvasLayer/Label.visible = true
	$CanvasLayer/Label.text = "Melody " + str(melodyNumber) + " complete!"
	$CanvasLayer/TextTimer.start()
