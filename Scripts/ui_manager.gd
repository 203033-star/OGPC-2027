extends Control

@onready var hotbar = %HotbarContainer
@onready var inventory = %InventoryContainer

var inventory_open: bool = false

func _ready():
	pass
	close_inventory()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		toggle_inventory()
	if event.is_action_pressed("exit"):
		close_inventory()

func toggle_inventory():
	if inventory_open:
		close_inventory()
	else:
		open_inventory()

func open_inventory():
	inventory_open = true
	hotbar.visible = false
	inventory.visible = true

func close_inventory():
	inventory_open = false
	hotbar.visible = true
	inventory.visible = false
