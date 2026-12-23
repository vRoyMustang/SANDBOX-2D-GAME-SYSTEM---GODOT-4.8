extends PlayerBaseState
## IDLE STATE

#---------------------------------------------------------------------------------------------------

func enter() -> void:
	print("Current State: %s" % self.name)
	p_sprite.play_anim(PlayerAnimations.IdleAnim)

#---------------------------------------------------------------------------------------------------

func on_process(_delta: float) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func on_physics_process(_delta: float) -> void:
	if p_input.movement_input != Vector2.ZERO:
		state_machine.change_to(PlayerStates.RunState)
		return

#---------------------------------------------------------------------------------------------------

func on_unhandled_input(_event: InputEvent) -> void:
	pass

#---------------------------------------------------------------------------------------------------

func exit() -> void:
	pass

#---------------------------------------------------------------------------------------------------
