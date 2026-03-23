extends Node 
# This script stores values shared across ALL scenes.
# Must be added in Project Settings → Autoload


# Respawn system
var player_spawn_position = Vector2.ZERO
var use_spawn_position = false

# Inventory system
var has_key: bool = false
var has_flashlight: bool = false
var has_torch: bool = false
