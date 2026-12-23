extends PlayerBaseState
## RUN STATE

#---------------------------------------------------------------------------------------------------

func enter() -> void:
	print("Current State: %s" % self.name)
	p_sprite.play_anim(PlayerAnimations.RunAnim)

#---------------------------------------------------------------------------------------------------

func on_process(_delta: float) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func on_physics_process(delta: float) -> void:
	if p_input.movement_input == Vector2.ZERO and p_node.velocity == Vector2.ZERO:
		state_machine.change_to(PlayerStates.IdleState)
	
	var target_velocity: Vector2 = p_input.movement_input * p_node.movement_data.run_speed
	var velocity_change_rate: float = p_node.movement_data.ground_acceleration
	
	if p_input.movement_input == Vector2.ZERO:
		velocity_change_rate = p_node.movement_data.ground_friction
	
	p_node.velocity = p_node.velocity.move_toward(target_velocity, velocity_change_rate * delta)

#---------------------------------------------------------------------------------------------------

func on_unhandled_input(_event: InputEvent) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func exit() -> void:
	pass

#---------------------------------------------------------------------------------------------------
