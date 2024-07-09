extends Area2D

@export var checkpoint: Node2D

func _on_body_entered(body):
	if body is Player:
		body.set_spawnpoint(checkpoint)
