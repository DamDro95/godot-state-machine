extends State


func enter() -> void:
	player.animation_player.play("Jump", 0.1)
	# Push the player up once, when the jump starts.
	player.velocity.y = player.jump_velocity


func physics_update(delta: float) -> void:
	# Once we are back on the ground, go back to Idle.
	if player.is_on_floor() and player.velocity.y <= 0:
		player.change_state(player.idle_state)
