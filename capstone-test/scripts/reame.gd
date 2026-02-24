extends Control

@export var application:Button

var is_dragging = false
var offset = Vector2(0,0)

func _process(_delta)->void:
	if is_dragging:
		global_position = get_global_mouse_position() - offset

func close_window() -> void:
	re_enable_launcher()
	print("closing")
	self.hide()
	
func _on_close_button_button_down() -> void:
	close_window()

func _on_drag_button_button_down() -> void:
	is_dragging = true
	offset = get_global_mouse_position() - global_position
	
func _on_drag_button_button_up() -> void:
	is_dragging = false

func _on_ok_button_button_down() -> void:
	#wow these names are getting so fucked up lmfao
	self.hide()

func re_enable_launcher():
	if application:
		application.can_open_scene = true
