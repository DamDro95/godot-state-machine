extends Node
class_name State

# The Player this state controls.
# "owner" is the root node of the scene, which is our Player.
@onready var player: Player = owner


# Called once when we switch INTO this state.
func enter() -> void:
	pass


# Called once when we switch OUT OF this state.
func exit() -> void:
	pass


# Called every physics frame while this state is active.
func physics_update(delta: float) -> void:
	pass
