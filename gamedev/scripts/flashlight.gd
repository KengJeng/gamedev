extends Node2D

# This ONLY gives the item.
# The actual flashlight ON/OFF is handled in character.gd

func _on_area_2d_body_entered(body: Node2D) -> void:
	
	# Ensure it's the player touching the item
	if body.name == "Player":
		
		# Enable flashlight in global system
		Global.has_flashlight = true
		
		print("Flashlight collected!")

		# Remove the item from the world
		queue_free()
