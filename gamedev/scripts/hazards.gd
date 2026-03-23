extends Area2D

var can_hurt = true

# Inside hazards.gd
func _spike_on_body_entered(body: Node2D) -> void:
	if body.name == "Player" and can_hurt:
		can_hurt = false
		body.get_node("hurt_audio").play()
		get_tree().call_group("GameState", "_hurt")
		
		body.velocity.y = -200 
		
		# ONLY create the timer if the game isn't currently switching scenes
		if get_tree() != null:
			await get_tree().create_timer(1.0).timeout
			can_hurt = true
