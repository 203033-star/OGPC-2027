extends VBoxContainer

@onready var inventory: Inv = Inv.new()
@onready var slots: Array = %InvContainer.get_children() + %HotbarContainer.get_children()
@onready var stick = preload("res://Inventory/Items/stick.tres")

func _ready():
	inventory.items.resize(slots.size())
	update_slots()

func update_slots():
	for i in range(slots.size()):
		slots[i].update(inventory.items[i])

func add_item(item: InvItem):
	for i in range(slots.size()):
		if !inventory.items[i]:
			inventory.items[i] = item
			slots[i].update(item)
			break
