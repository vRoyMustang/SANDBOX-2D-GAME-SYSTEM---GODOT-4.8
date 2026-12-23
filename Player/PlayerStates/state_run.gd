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
	p_sprite.play_anim(PlayerAnimations.RunAnim)
	p_node.velocity = p_input.movement_input * p_node.movement_data.run_speed
	
	if p_input.movement_input == Vector2.ZERO and p_node.velocity.x == 0.0:
		state_machine.change_to(PlayerStates.IdleState)
		return

#---------------------------------------------------------------------------------------------------

func on_unhandled_input(_event: InputEvent) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func exit() -> void:
	pass

#---------------------------------------------------------------------------------------------------
