extends Node2D

func _ready():
	pass

func _die():
	queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	_die()
