class_name PlayerInput
extends Node

# Variables
var horizontal_input: float = 0.0
var vertical_input: float = 0.0

# Funciones
func update_input() -> void:
	horizontal_input = Input.get_axis("move_left", "move_right")
	vertical_input = Input.get_axis("move_up", "move_down")
