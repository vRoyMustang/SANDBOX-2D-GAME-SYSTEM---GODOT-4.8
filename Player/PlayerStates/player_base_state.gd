class_name PlayerBaseState
extends StateBase

# Helpers

var p_node: Player:
	get:
		return controlled_node as Player

var p_sprite: PlayerSprite:
	get:
		return p_node.player_sprite

var p_input: PlayerInput:
	get:
		return p_node.player_input
