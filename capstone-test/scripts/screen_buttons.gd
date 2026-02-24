extends Button

const MSN_SCREEN = preload("res://scenes/messenger.tscn")
var can_open_scene = true
var grandparent_node

func _ready() -> void:
	grandparent_node = get_parent().get_parent()
	if grandparent_node != null:
		print("grandparent found", grandparent_node.name)

func _on_button_down() -> void:
	print("MSN CLICKED")
	if can_open_scene == true:
		var MSN_SCREEN_INSTANTIATE = MSN_SCREEN.instantiate()
		MSN_SCREEN_INSTANTIATE.application = self
		grandparent_node.add_child(MSN_SCREEN_INSTANTIATE)
		can_open_scene = false
