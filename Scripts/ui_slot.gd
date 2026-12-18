extends TextureRect

@onready var item_display = %ItemDisplay
@onready var amount_label = $AmountLabel
var max_stack_size: int = 0
var stack_size: int = 0

func update(slot: InvSlot):
	if slot and slot.item:
		max_stack_size = slot.item.max_stack_size
		update_amount(slot.amount)
		item_display.texture = slot.item.texture
		item_display.visible = true
		amount_label.visible = true
	else:
		item_display.texture = null
		item_display.visible = false
		amount_label.visible = false

func update_amount(amount):
	stack_size = amount
	amount_label.text = str(stack_size)
