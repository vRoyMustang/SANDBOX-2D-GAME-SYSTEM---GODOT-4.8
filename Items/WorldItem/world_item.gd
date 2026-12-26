class_name WorldItem
extends Area2D

@export var item_data: ItemData
@export_range(1, 999, 1) var quantity: int = 1

@onready var item_sprite: Sprite2D = %ItemSprite

#---------------------------------------------------------------------------------------------------

func _ready() -> void:
	if item_data == null:
		push_error("ASINAR EXPORT VAR ITEMDATA EN EL INSPECTOR")
		return
	
	item_sprite.texture = item_data.icon


func _on_body_entered(body: Node2D) -> void:
	var player: Player = body as Player
	
	if player == null: return
	
	print("Recogistes %d de %s " % [quantity, item_data.display_name])
	queue_free()
