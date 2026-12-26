class_name Inventory
extends Node

signal inventory_changed

@export_range(1, 100, 1) var slot_count: int = 50
var slots: Array[InventorySlot] = []

#---------------------------------------------------------------------------------------------------

func _ready() -> void:
	for slot_index: int in slot_count:
		slots.append(InventorySlot.new())
	
	inventory_changed.connect(print_contents)


func add_item(item_data: ItemData, quantity: int) -> int:
	var remaining_quantity: int = quantity
	
	# 1. Completar/sumar los slots que ya tienen este objeto
	for slot: InventorySlot in slots:
		if remaining_quantity == 0: # Si ya esta lleno el slot paramos
			break
		
		if slot.item_data == item_data:
			remaining_quantity = slot.add_item_to_slot(item_data, quantity)
			
	
	# 2. Usar slots vacios por si sobra
	for slot: InventorySlot in slots:
		if remaining_quantity == 0: # Si ya esta lleno el slot paramos
			break
		
		if slot.is_empty():
			remaining_quantity = slot.add_item_to_slot(item_data, quantity)
		
	
	if remaining_quantity != quantity:
			inventory_changed.emit()
	
	return remaining_quantity


func print_contents() -> void:
	print("--- INVENTARIO ---")
	for slot_index: int in slots.size():
		var slot: InventorySlot = slots[slot_index]
		if not slot.is_empty():
			print("Espacio %d: %d de %s" % [slot_index, slot.quantity, slot.item_data.display_name])












#
	
	
	
