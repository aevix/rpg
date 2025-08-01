extends Resource

class_name Inv
signal update

@export var slots: Array[InvSlot]

func insert(item: InvItem):
	var ItemSlots = slots.filter(func(slot): return slot.item == item)
	if !ItemSlots.is_empty():
		ItemSlots[0].amount += 1
	else:
		var emptyslots = slots.filter(func(slot): return slot.item == null)
		if !emptyslots.is_empty():
			emptyslots[0].item = item
			emptyslots[0].amount = 1
	update.emit()
		
