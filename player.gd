extends CharacterBody3D
class_name Player

@export var run_speed: float = 6.0
@export var jump_velocity: float = 6.0
@export var turn_speed: float = 12.0
@export var dash_speed: float = 14.0
@export var dash_time: float = 0.3

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var camera: Camera3D = $CameraArm/Camera3D
@onready var model: Node3D = $Armature

# One variable per state, so states can say: player.change_state(player.idle_state)
@onready var idle_state: State = $States/Idle
@onready var run_state: State = $States/Run
@onready var jump_state: State = $States/Jump
@onready var attack_state: State = $States/Attack
@onready var dash_state: State = $States/Dash

# The state that is running right now.
var current_state: State


func _ready() -> void:
	# Start in the Idle state.
	change_state(idle_state)


func _physics_process(delta: float) -> void:
	# Gravity applies no matter which state we are in.
	if not is_on_floor():
		velocity.y -= 9.8 * delta

	# Let the current state do its job.
	current_state.physics_update(delta)

	# Actually move the character.
	move_and_slide()


# Leave the old state and enter the new one.
func change_state(new_state: State) -> void:
	if current_state != null:
		current_state.exit()
	current_state = new_state
	current_state.enter()


# Turns WASD into a direction relative to where the camera is looking.
func get_move_direction() -> Vector3:
	var input: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")

	var forward: Vector3 = camera.global_basis.z
	var right: Vector3 = camera.global_basis.x

	# Ignore the camera's up/down tilt so we only move along the ground.
	forward.y = 0
	right.y = 0

	return (right * input.x + forward * input.y).normalized()
