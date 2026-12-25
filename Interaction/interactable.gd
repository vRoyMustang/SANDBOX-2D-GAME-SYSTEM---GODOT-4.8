class_name Interactable
extends Area2D

signal interacted (interacting_player: Player)

func interact(interacting_player: Player) -> void:
	interacted.emit(interacting_player)
