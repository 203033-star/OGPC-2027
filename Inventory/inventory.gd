extends Resource

class_name Inv

var slots: Array[InvSlot]

func _init(size: int = 40):
	slots.resize(size)
	for i in range(size):
		slots[i] = InvSlot.new()

func add_item(item: InvItem, amount: int = 1):
	for i in range(slots.size()):
		var c_item = slots[i].item
		# If slot has an existing stack
		if c_item and c_item == item and slots[i].amount < item.max_stack_size:
			amount = slots[i].update_amount(amount)
			if amount == 0:
				return
	for i in range(slots.size()):
		var c_item = slots[i].item
		# If slot has an existing stack
		if !c_item:
			amount = slots[i].update(item, amount)
			if amount == 0:
				return
