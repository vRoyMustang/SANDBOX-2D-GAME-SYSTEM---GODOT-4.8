class_name Inventory
extends Node

signal inventory_changed

@export_range(1, 100, 1) var slot_count: int = 50
var slots: Array[InventorySlot] = []

#---------------------------------------------------------------------------------------------------

func _ready() -> void:
	for slot_index: int in slot_count:
		slots.append(InventorySlot.new())
	


func add_item(item_data: ItemData, quantity: int) -> int:
	var remaining_quantity: int = quantity
	
	# 1. Completar/sumar los slots que ya tienen este objeto
	for slot: InventorySlot in slots:
		if remaining_quantity == 0: # Si ya esta lleno el slot paramos
			break
		
		if slot.item_data == item_data:
			remaining_quantity = slot.add_item_to_slot(item_data, remaining_quantity)
			
	
	# 2. Usar slots vacios por si sobra
	for slot: InventorySlot in slots:
		if remaining_quantity == 0: # Si ya esta lleno el slot paramos
			break
		
		if slot.is_empty():
			remaining_quantity = slot.add_item_to_slot(item_data, remaining_quantity)
		
	
	if remaining_quantity != quantity:
			inventory_changed.emit()
	
	return remaining_quantity












#
	
	
	
