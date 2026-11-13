@tool
extends GridContainer

@export var spawn_node_trigger: bool = false:
	set(value):
		spawn_node_trigger = value
		if value and Engine.is_editor_hint():
			spawn_node_trigger = false # Reset the toggle
			_spawn_children()

@export var inventory_slot: PackedScene
@export var rows: int = 4

func _spawn_children() -> void:
	if not inventory_slot:
		push_warning("No PackedScene assigned to spawn!")
		if not Engine.is_editor_hint():
			return
	
	for child in get_children():
		self.remove_child(child)
		child.queue_free()

	for i in range(rows * self.columns):
		# 2. Instantiate the packed scene
		var new_instance = inventory_slot.instantiate()
		
		# Optional: configure properties based on developer input
		new_instance.name = "InventorySlot_%d" % i
		
		# 3. Add as a child of this node (or target node)
		add_child(new_instance)
		
		# 4. CRITICAL for tool scripts: Set the owner to the edited scene root
		# Otherwise, the node won't be saved into the .tscn file!
		if Engine.is_editor_hint():
			new_instance.owner = get_tree().edited_scene_root
