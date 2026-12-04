extends VBoxContainer

@onready var inventory: Inv = Inv.new()
@onready var slots: Array = %InvContainer.get_children() + %HotbarContainer.get_children()
@onready var stick = preload("res://Inventory/Items/stick.tres")

func _ready():
	inventory.items.resize(slots.size())
	add_item(stick, 47)
	add_item(stick, 54)
	update_slots()

func update_slots():
	for i in range(slots.size()):
		slots[i].update(inventory.items[i])

func add_item(item: InvItem, amount: int = 1):
	for i in range(slots.size()):
		var c_item = inventory.items[i]
		var c_slot = slots[i]
		# If slot has an existing stack
		if c_item and c_item.name == item.name and c_slot.stack_size < item.max_stack_size:
			inventory.items[i] = item
			amount = c_slot.add_items(amount)
			if amount == 0:
				break
	for i in range(slots.size()):
		var c_item = inventory.items[i]
		var c_slot = slots[i]
		# If slot has an existing stack
		if !c_item:
			inventory.items[i] = item
			slots[i].update(item)
			amount = slots[i].add_items(amount)
			if amount == 0:
				break
		
