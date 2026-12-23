extends PlayerBaseState
## JUMP STATE

#---------------------------------------------------------------------------------------------------

func enter() -> void:
	print("Current State: %s" % self.name)

#---------------------------------------------------------------------------------------------------

func on_process(_delta: float) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func on_physics_process(_delta: float) -> void:
	if player_node.is_on_floor() and player_node.player_input.horizontal_input == 0.0:
		state_machine.change_to(PlayerStates.IdleState)
		return
	
	if player_node.is_on_floor() and player_node.player_input.horizontal_input != 0.0:
		state_machine.change_to(PlayerStates.RunState)
		return
	
	if !player_node.is_on_floor() and player_node.velocity.y > 0:
		state_machine.change_to(PlayerStates.FallState)
		return
#---------------------------------------------------------------------------------------------------

func on_handle_input(_event: InputEvent) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func exit() -> void:
	pass

#---------------------------------------------------------------------------------------------------
