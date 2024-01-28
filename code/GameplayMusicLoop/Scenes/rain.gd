extends GPUParticles2D


# Called when the node enters the scene tree for the first time.
func _ready():
	emitting = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_gameplay_music_loop_melody_complete(melodyName):
	if melodyName == "Rain-Melody":
		emitting = true
