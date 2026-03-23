extends Area2D

# Launches the player upward when stepped on

@export var boost_force: float = -600.0  # Higher = stronger jump


func _on_body_entered(body: Node2D) -> void:
	
	if body.name == "Player":
		
		# Directly modify player's vertical velocity
		body.velocity.y = boost_force
		
		print("Jump pad activated!")

		# Optional animation
		if has_node("AnimationPlayer"):
			$AnimationPlayer.play("boost")
