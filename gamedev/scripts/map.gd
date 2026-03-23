extends Node2D


@onready var player = $Player

func _ready():
	if Global.use_spawn_position:
		player.global_position = Global.player_spawn_position
		Global.use_spawn_position = false # Reset it so it doesn't loop
