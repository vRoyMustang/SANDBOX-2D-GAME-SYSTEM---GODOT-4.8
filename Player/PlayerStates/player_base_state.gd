class_name PlayerBaseState
extends StateBase

var player_node: Player:
	get:
		return controlled_node  as Player

func apply_gravity(delta: float, max_fall_speed_limit: float) -> void:
	player_node.velocity.y = move_toward(player_node.velocity.y, max_fall_speed_limit,
	player_node.movement_data.gravity_acceleration * delta)
