extends Control

var is_dragging = false
var offset = Vector2(0,0)

func _process(_delta)->void:
	if is_dragging:
		global_position = get_global_mouse_position() - offset

func close_menu()->void:
	self.hide()

func _on_close_button_pressed() -> void:
	close_menu()

func _on_apply_button_pressed() -> void:
	#TODO: fill update the game with the setting the character chose
	#THIS ONLY WORKS IF THE PLAYER CHANGED ANYTHING
	close_menu()

func _on_cancel_button_pressed() -> void:
	close_menu()

func _on_drag_button_down() -> void:
	is_dragging = true
	offset = get_global_mouse_position() - global_position

func _on_drag_button_up() -> void:
	is_dragging = false
