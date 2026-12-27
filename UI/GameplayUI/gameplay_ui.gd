class_name GameplayUI
extends CanvasLayer

@export var player: Player
@onready var hot_bar: HotBar = %HotBar

#---------------------------------------------------------------------------------------------------

func _ready() -> void:
	if player == null:
		push_error("ASIGNAR PLAYER EN EL INSPECTOR UI")
		return
	
	if not player.is_node_ready():
		await player.ready
	
	hot_bar.set_inventory(player.inventory)
