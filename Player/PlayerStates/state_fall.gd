extends PlayerBaseState
## FALL STATE

var current_max_fall_speed: float = 0.0


func enter() -> void:
	print("Current State: %s" % name)
	current_max_fall_speed = player_node.movement_data.max_fall_speed


func on_physics_process(delta: float) -> void:
	update_max_fall_speed(delta)
	apply_gravity(delta, current_max_fall_speed)
	
	player_node.velocity.x = player_node.player_input.horizontal_input * player_node.movement_data.run_speed
	
	if player_node.is_on_floor() and player_node.player_input.horizontal_input == 0.0:
		state_machine.change_to(PlayerStates.IdleState)
		return
	
	if player_node.is_on_floor() and player_node.player_input.horizontal_input != 0.0:
		state_machine.change_to(PlayerStates.RunState)
		return


func update_max_fall_speed(delta: float) -> void:
	var is_holding_down: bool = player_node.player_input.vertical_input > 0.0
	var is_at_normal_max_speed: bool = player_node.velocity.y >= player_node.movement_data.max_fall_speed
	
	if is_holding_down and is_at_normal_max_speed:
		player_node.movement_data.max_fall_speed = player_node.movement_data.fast_max_fall_speed
	
	current_max_fall_speed = move_toward(current_max_fall_speed, player_node.movement_data.max_fall_speed, 
	player_node.movement_data.fast_fall_acceleration * delta)
#




















#
