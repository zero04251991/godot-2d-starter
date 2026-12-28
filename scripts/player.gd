extends CharacterBody2D
## Player controller for the starter level.
##
## Features: left/right movement, jumping with coyote time and jump
## buffering (both make platforming feel much better), and a visual
## that flips to face the movement direction.
##
## Controls come from the Input Map in project.godot:
##   move_left  (A / Left arrow)
##   move_right (D / Right arrow)
##   jump       (Space / W / Up arrow)

const SPEED := 300.0
const JUMP_VELOCITY := -420.0
const COYOTE_TIME := 0.10 ## Grace period to still jump after leaving a ledge.
const JUMP_BUFFER := 0.10 ## Grace period for pressing jump just before landing.

var _gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")
var _coyote_timer := 0.0
var _jump_buffer_timer := 0.0

@onready var _visual: Polygon2D = $Visual


func _physics_process(delta: float) -> void:
	# Gravity and coyote time.
	if is_on_floor():
		_coyote_timer = COYOTE_TIME
	else:
		velocity.y += _gravity * delta
		_coyote_timer -= delta

	# Jump buffering: remember a press slightly before it can be used.
	if Input.is_action_just_pressed("jump"):
		_jump_buffer_timer = JUMP_BUFFER
	else:
		_jump_buffer_timer -= delta

	if _jump_buffer_timer > 0.0 and _coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		_jump_buffer_timer = 0.0
		_coyote_timer = 0.0

	# Horizontal movement.
	var direction := Input.get_axis("move_left", "move_right")
	if direction != 0.0:
		velocity.x = direction * SPEED
		_visual.scale.x = sign(direction)
	else:
		velocity.x = move_toward(velocity.x, 0.0, SPEED)

	move_and_slide()
