extends State


func enter() -> void:
	player.animation_player.play("Idle", 0.1)


func physics_update(delta: float) -> void:
	# Stand still.
	player.velocity.x = 0
	player.velocity.z = 0

	# Check if we should switch to another state.
	if Input.is_action_just_pressed("jump"):
		player.change_state(player.jump_state)
	elif Input.is_action_just_pressed("jab"):
		player.change_state(player.attack_state)
	elif player.get_move_direction() != Vector3.ZERO:
		player.change_state(player.run_state)
	elif Input.is_action_just_pressed("dash"):
		player.change_state(player.dash_state)
