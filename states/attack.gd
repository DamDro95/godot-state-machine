extends State


func enter() -> void:
	player.animation_player.play("Punch_Jab", 0.1)


func physics_update(delta: float) -> void:
	# Don't move while punching.
	player.velocity.x = 0
	player.velocity.z = 0

	# When the punch animation is done, go back to Idle.
	if not player.animation_player.is_playing():
		player.change_state(player.idle_state)
