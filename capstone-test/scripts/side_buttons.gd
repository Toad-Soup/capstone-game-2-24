extends Control

@onready var button_container = $"."

@onready var error_scene =  preload("res://scenes/error_popup.tscn")
@onready var internet_scene = preload("res://scenes/internet.tscn")

var x_coords = 400
var y_coords = 250

func _ready() -> void:
	var button_id = 1
	for button in button_container.get_children():
		# Connect the "pressed" signal to the "_on_button_pressed" function, 
		# binding a unique ID as an extra argument
		button.pressed.connect(_on_button_down.bind(button_id))
		button_id += 1
		
		#create the 

func _on_button_down(id: int) -> void:
	match id:
		1: 
			print("1")
			spawn_object(x_coords, y_coords, error_scene)
		2:
			print("2")
			spawn_object(x_coords, y_coords, error_scene)
		3: 
			print("3")
			print("internet opened")
			boot_internet(0, -10, internet_scene)
		4:
			print("4")
			spawn_object(x_coords, y_coords, error_scene)
			
			
func spawn_object(x: int, y: int, scene: PackedScene):
	var new_error = scene.instantiate()
	var spawn_pos = Vector2(x, y)
	new_error.position = spawn_pos
	new_error.z_index = 0
	add_child(new_error)

func boot_internet(x: int, y:int, scene: PackedScene):
	var new_internet = scene.instantiate()
	var spawn_pos = Vector2(x, y)
	new_internet.position = spawn_pos
	add_child(new_internet)
