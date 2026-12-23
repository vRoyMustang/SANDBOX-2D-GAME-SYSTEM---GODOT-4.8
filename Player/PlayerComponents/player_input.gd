class_name PlayerInput
extends Node

# Variables
var movement_input: Vector2 = Vector2.ZERO

# Funciones
func update_input() -> void:
	movement_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
