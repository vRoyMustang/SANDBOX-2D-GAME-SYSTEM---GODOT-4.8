class_name InventorySlotUI
extends Panel

@onready var item_icon: TextureRect = %ItemIcon
@onready var quantity_label: Label = %QuantityLabel

func display_slots(slot: InventorySlot ) -> void:
	if slot.is_empty():
		item_icon.texture = null
		quantity_label.text = ""
		return
	
	item_icon.texture = slot.item_data.icon
	quantity_label.text = str(slot.quantity)
