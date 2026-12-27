class_name HotBar
extends GridContainer

const SLOT_COUNT: int = 10

@export var slot_scene: PackedScene

var inventory: Inventory
var slot_interfaces: Array[InventorySlotUI] = []

#---------------------------------------------------------------------------------------------------

func set_inventory(new_inventory: Inventory) -> void:
	inventory = new_inventory
	_create_slot_interfaces()
	inventory.inventory_changed.connect(update_slots)
	update_slots()


func _create_slot_interfaces() -> void:
	for slot_index: int in SLOT_COUNT:
		var slot_interface : InventorySlotUI = slot_scene.instantiate() as InventorySlotUI
		add_child(slot_interface)
		slot_interfaces.append(slot_interface)


func update_slots() -> void:
	for slot_index : int in slot_interfaces.size():
		slot_interfaces[slot_index].display_slots(inventory.slots[slot_index])
