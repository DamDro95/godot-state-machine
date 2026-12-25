extends CharacterBody3D
# The same player as player.gd, written WITHOUT a state machine.
# Everything lives in one script, and true/false flags track what the player is doing.

@export var run_speed: float = 6.0
@export var jump_velocity: float = 6.0
@export var turn_speed: float = 12.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var model: Node3D = $Armature
@onready var camera: Camera3D = $CameraArm/Camera3D

# Flags for the things that take more than one frame.
var is_jumping: bool = false
var is_attacking: bool = false


func _physics_process(delta: float) -> void:
	# Gravity applies no matter what we are doing.
	if not is_on_floor():
		velocity.y -= 9.8 * delta

	if is_jumping:
		# In the air: keep our sideways speed and wait until we land.
		if is_on_floor() and velocity.y <= 0:
			is_jumping = false

	elif is_attacking:
		# Don't move while punching.
		velocity.x = 0
		velocity.z = 0
		# When the punch animation is done, we can do other things again.
		if not animation_player.is_playing():
			is_attacking = false

	else:
		var direction: Vector3 = get_move_direction()

		if Input.is_action_just_pressed("jump"):
			# Start a jump: push up once and play the jump animation.
			is_jumping = true
			velocity.y = jump_velocity
			animation_player.play("Jump", 0.1)

		elif Input.is_action_just_pressed("jab") and direction == Vector3.ZERO:
			# Start a punch (only while standing still).
			is_attacking = true
			velocity.x = 0
			velocity.z = 0
			animation_player.play("Punch_Jab", 0.1)

		elif direction != Vector3.ZERO:
			# Run in the input direction.
			velocity.x = direction.x * run_speed
			velocity.z = direction.z * run_speed
			animation_player.play("Sprint", 0.1)

			# Turn the model to face the way we are running.
			# We turn the Armature (not the Player) so the camera doesn't spin with it.
			var target_angle: float = atan2(direction.x, direction.z)
			model.rotation.y = lerp_angle(model.rotation.y, target_angle, turn_speed * delta)

		else:
			# No input: stand still.
			velocity.x = 0
			velocity.z = 0
			animation_player.play("Idle", 0.1)

	# Actually move the character.
	move_and_slide()


# Turns WASD into a direction relative to where the camera is looking.
func get_move_direction() -> Vector3:
	var input: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	var forward: Vector3 = camera.global_basis.z
	var right: Vector3 = camera.global_basis.x

	# Ignore the camera's up/down tilt so we only move along the ground.
	forward.y = 0
	right.y = 0

	return (right * input.x + forward * input.y).normalized()
