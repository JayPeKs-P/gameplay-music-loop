extends GPUParticles2D

# Called when the node enters the scene tree for the first time.
func _ready():
	emitting = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if(MidiAnalyzer.get_played_melody() == "Rain-Melody" || Input.is_key_pressed(KEY_R)):
		await get_tree().create_timer(2).timeout
		emitting = true
