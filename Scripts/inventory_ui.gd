extends VBoxContainer

@onready var slots: Array = %InvContainer.get_children() + %HotbarContainer.get_children()
@onready var inventory: Inv = Inv.new(40)
@onready var stick: InvItem = load("res://Inventory/Items/stick.tres")

func _ready():
	inventory.add_item(stick, 10)
	inventory.add_item(stick, 50)
	inventory.add_item(stick, 41)
	update_slots()

func update_slots():
	for i in range(slots.size()):
		slots[i].update(inventory.slots[i])
		
