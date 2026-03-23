extends CharacterBody2D

##############################################################
# CHARACTER SCRIPT (CLEAN + TEACHING VERSION)
##############################################################

# -------------------------
# CONFIGURATION (SAFE TO EDIT)
# -------------------------
const SPEED = 120.0
const JUMP_VELOCITY = -350.0
const WORLD_LIMIT = 700
const BOOST_MULTIPLIER = 2

@export var is_platformer: bool = false

# -------------------------
# NODE REFERENCES (DO NOT RENAME NODES)
# -------------------------
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# -------------------------
# READY
# -------------------------
func _ready() -> void:
	# Automatically switch to platformer mode if scene is "new_map"
	if get_tree().current_scene.name == "new_map":
		is_platformer = true


# -------------------------
# MAIN LOOP
# -------------------------
func _physics_process(delta):
	if is_platformer:
		platformer_movement(delta)
	else:
		top_down_movement()


# ============================================================
# TOP-DOWN MOVEMENT
# ============================================================
func top_down_movement():
	velocity = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		animated_sprite.play("walk_right")
		velocity.x = SPEED

	elif Input.is_action_pressed("move_left"):
		animated_sprite.play("walk_left")
		velocity.x = -SPEED

	elif Input.is_action_pressed("move_down"):
		animated_sprite.play("walk_front")
		velocity.y = SPEED

	elif Input.is_action_pressed("move_up"):
		animated_sprite.play("walk_back")
		velocity.y = -SPEED

	else:
		animated_sprite.play("idle")

	move_and_slide()


# ============================================================
# PLATFORMER MOVEMENT
# ============================================================
func platformer_movement(delta):

	# --- FALL CHECK (DEATH / RESET) ---
	if position.y > WORLD_LIMIT:
		$hurt_audio.play()
		get_tree().call_group("GameState", "_fell_off_map")
		return  # IMPORTANT: stops further execution

	# --- GRAVITY ---
	if not is_on_floor():
		velocity += get_gravity() * delta

	# --- JUMP ---
	if Input.is_action_just_pressed("jump") and is_on_floor():
		$jump_audio.play()
		velocity.y = JUMP_VELOCITY

	# --- HORIZONTAL MOVEMENT ---
	var direction := Input.get_axis("move_left", "move_right")

	if direction != 0:
		animated_sprite.flip_h = (direction < 0)

		if is_on_floor():
			animated_sprite.play("walk_right")  # Side movement animation

		velocity.x = direction * SPEED
	else:
		# Smooth stop
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# --- AIR ANIMATION ---
	if not is_on_floor():
		animated_sprite.play("jump")
	elif direction == 0:
		animated_sprite.play("idle")

	move_and_slide()


# ============================================================
# BOOST MECHANIC
# ============================================================
func _boost():
	# Extra jump force (used for special mechanics)
	velocity.y -= JUMP_VELOCITY * BOOST_MULTIPLIER


# ============================================================
# SCENE TRANSITIONS
# ============================================================

# HOLE AREA
func _on_secret_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/new_map.tscn")

# ENTER HOUSE
func _on_house_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if Global.has_key:
			get_tree().change_scene_to_file("res://scenes/house_interior.tscn")
		else:
			print("The door is locked.")

# ENTER CAVE
func _on_cave_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://scenes/cave_interior.tscn")

# EXIT CAVE
func _on_cave_1_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.player_spawn_position = Vector2(355, 418)
		Global.use_spawn_position = true

	get_tree().change_scene_to_file("res://scenes/map.tscn")

# EXIT HOUSE
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.player_spawn_position = Vector2(522, 587)
		Global.use_spawn_position = true

	get_tree().change_scene_to_file("res://scenes/map.tscn")

# BACK TO WORLD
func _on_backtoworld_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Global.player_spawn_position = Vector2(320, 604)
		Global.use_spawn_position = true

	get_tree().change_scene_to_file("res://scenes/map.tscn")


# ============================================================
# FLASHLIGHT SYSTEM
# ============================================================
func _input(event):
	if event.is_action_pressed("flashlight_toggle"):

		# Player must have flashlight OR torch
		if Global.has_flashlight or Global.has_torch:
			$PointLight2D.enabled = !$PointLight2D.enabled
		else:
			print("You don't have anything to light the way!")


# ============================================================
# CHECKPOINT SYSTEM
# ============================================================
func move_to_checkpoint(pos):
	global_position = pos

	# Prevent sliding after teleport
	velocity = Vector2.ZERO
