extends Resource

class_name InvSlot

var item: InvItem
var amount: int

func update(new_item: InvItem, update_amount: int = 0):
	update_item(new_item)
	return update_amount(update_amount)

func update_amount(update_amount: int):
	# DO NOT MOVE THIS LINE, IT WILL BREAK IF YOU EVALUATE THE LEFTOVER AFTER UPDATING THE AMOUNT
	var leftover = max(update_amount - (item.max_stack_size - amount), 0)
	amount = min(item.max_stack_size, amount + update_amount)
	return leftover

func update_item(new_item: InvItem):
	item = new_item
