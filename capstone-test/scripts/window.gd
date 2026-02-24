extends Control

@onready var acessability_screen = preload("res://scenes/acessability_menu.tscn")

var is_closed = false;
var is_dragging = false
var offset = Vector2(0,0)

func _process(_delta)->void:
	if is_dragging:
		global_position = get_global_mouse_position() - offset
		
func _on_drag_button_down() -> void:
	is_dragging = true
	offset = get_global_mouse_position() - global_position
	
func _on_drag_button_up() -> void:
	is_dragging = false

func close_window() -> void:
	self.hide()

#hahah evil naming convention fuck you adam smith
func _on_close_button_button_down() -> void:
	close_window()
	is_closed = true

func _on_close_button_down() -> void:
	close_window()
	is_closed = true
	
func _on_start_button_down() -> void:
	if is_closed == true:
		get_tree().change_scene_to_file("res://scenes/world.tscn")

func _on_acessability_button_pressed() -> void:
	var menu_popup = acessability_screen.instantiate()
	add_child(menu_popup)
