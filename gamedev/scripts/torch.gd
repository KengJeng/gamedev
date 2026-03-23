extends Node2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.has_torch = true
		var darkness = get_tree().current_scene.find_child("CanvasModulate")
		if darkness:
			darkness.visible = false
		queue_free()
