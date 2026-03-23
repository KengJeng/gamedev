extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.has_key = true
		$AnimationPlayer.play("key_animation")
		# Wait for the animation to finish before deleting
		await $AnimationPlayer.animation_finished 
		queue_free()
