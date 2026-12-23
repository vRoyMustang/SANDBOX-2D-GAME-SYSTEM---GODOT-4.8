extends PlayerBaseState
## RUN STATE

#---------------------------------------------------------------------------------------------------

func enter() -> void:
	print("Current State: %s" % self.name)

#---------------------------------------------------------------------------------------------------

func on_process(_delta: float) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func on_physics_process(_delta: float) -> void:
	player_node.velocity.x = player_node.player_input.horizontal_input * player_node.movement_data.run_speed
	
	if player_node.player_input.movement_input == Vector2.ZERO and player_node.velocity.x == 0.0:
		state_machine.change_to(PlayerStates.IdleState)
		return

#---------------------------------------------------------------------------------------------------

func on_unhandle_input(_event: InputEvent) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func exit() -> void:
	pass

#---------------------------------------------------------------------------------------------------
