class_name InventorySlot
extends RefCounted

var item_data: ItemData = null
var quantity: int = 0

#---------------------------------------------------------------------------------------------------

func is_empty() -> bool:
	return item_data == null


func add_item_to_slot(new_item_data: ItemData, quantity_to_add: int) -> int:
	if not is_empty() and new_item_data != item_data:
		return quantity_to_add
	
	var free_space: int = new_item_data.max_stack_size - quantity
	var added_quantity: int = mini(quantity_to_add, free_space)
	
	item_data = new_item_data
	quantity += added_quantity
	 
	return quantity_to_add - added_quantity















#
