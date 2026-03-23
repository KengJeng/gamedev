extends Area2D

func _checkpoint_on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# Instead of GameState.position, we tell the group to update the variable
		get_tree().call_group("GameState", "set_checkpoint", global_position)
		print("Checkpoint saved at: ", global_position)
		# Optional: Add a sound or animation here to show it's activated
