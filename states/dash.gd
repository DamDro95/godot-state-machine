extends State

var timer: float = 0.0


func enter() -> void:
	player.animation_player.play("Roll", 0.1)
	timer = player.dash_time
	# Launch forward, the way the model is facing.
	var forward: Vector3 = player.model.global_basis.z
	player.velocity.x = forward.x * player.dash_speed
	player.velocity.z = forward.z * player.dash_speed


func physics_update(delta: float) -> void:
	timer -= delta
	# When the dash is over, go back to Idle.
	if timer <= 0:
		player.change_state(player.idle_state)
