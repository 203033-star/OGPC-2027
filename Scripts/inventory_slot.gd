extends TextureRect

@onready var item_display = %ItemDisplay
var max_stack_size: int = 0
var stack_size: int = 0

func update(item: InvItem):
	if item:
		max_stack_size = item.max_stack_size
		item_display.visible = true
		item_display.texture = item.texture
	else:
		item_display.visible = false
		item_display.texture = null

func add_items(amount):
	var leftover = max(amount - (max_stack_size - stack_size), 0)
	stack_size = min(max_stack_size, stack_size + amount)
	return leftover
