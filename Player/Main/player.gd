class_name Player
extends CharacterBody2D


## Onready Variables
@onready var locomotion_state_machine: StateMachine = %LocomotionMachine
@onready var player_sprite: PlayerSprite = %PlayerSprite
@onready var player_input: PlayerInput = %PlayerInput

# Export Variables
@export var movement_data: PlayerMovementData


#---------------------------------------------------------------------------------------------------


func _ready() -> void:
	if !movement_data:
		push_error("ASIGNAR TRES MOVEMENT_DATA EN EL INSPECTOR DEL PLAYER")
		return


func _physics_process(_delta: float) -> void:
	player_input.update_input()
	set_facing_direction()
	move_and_slide()


#---------------------------------------------------------------------------------------------------

func set_facing_direction() -> void:
	var dead_mouse_zone := 5.0
	var diff_x = get_global_mouse_position().x - global_position.x
	
	if abs(diff_x) <= dead_mouse_zone:
		return
	
	if diff_x < 0:
		player_sprite.flip_h = true
	else:
		player_sprite.flip_h = false
























#
