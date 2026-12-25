extends State


func enter() -> void:
	player.animation_player.play("Sprint", 0.1)


func physics_update(delta: float) -> void:
	var direction: Vector3 = player.get_move_direction()

	# Move in that direction.
	player.velocity.x = direction.x * player.run_speed
	player.velocity.z = direction.z * player.run_speed

	# Turn the model to face the way we are running.
	# We turn the Armature (not the Player) so the camera doesn't spin with it.
	if direction != Vector3.ZERO:
		var target_angle: float = atan2(direction.x, direction.z)
		player.model.rotation.y = lerp_angle(player.model.rotation.y, target_angle, player.turn_speed * delta)

	# Check if we should switch to another state.
	if Input.is_action_just_pressed("jump"):
		player.change_state(player.jump_state)
	elif direction == Vector3.ZERO:
		player.change_state(player.idle_state)
	elif Input.is_action_just_pressed("dash"):
		player.change_state(player.dash_state)
