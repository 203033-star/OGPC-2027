extends TextureRect

@onready var item_display = %ItemDisplay

func update(item: InvItem):
	if item:
		item_display.visible = true
		item_display.texture = item.texture
	else:
		item_display.visible = false
		item_display.texture = null
