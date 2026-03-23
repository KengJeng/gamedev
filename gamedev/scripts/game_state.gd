extends Node

var lives: int = 3
var respawn_position: Vector2 = Vector2(38, 367)

func _ready():
	add_to_group("GameState")
	_update_gui()

# Call this for spikes: Just lose a life
func _hurt():
	lives -= 1
	_update_gui()
	_check_game_over()

# Call this for falling: Lose a life AND teleport
func _fell_off_map():
	lives -= 1
	print("FELL → Lives now:", lives)
	_update_gui()
	# Teleport the player immediately so they stop falling
	get_tree().call_group("Player", "move_to_checkpoint", respawn_position)
	_check_game_over()

func _check_game_over():
	if lives <= -1:
		lives = 3
		get_tree().change_scene_to_file("res://scenes/GameOver.tscn")

func set_checkpoint(pos):
	respawn_position = pos

func _update_gui():
	get_tree().call_group("GUI", "update_label", lives)
