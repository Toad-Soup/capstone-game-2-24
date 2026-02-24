extends Control

@onready var fav_panel = $button_layer/Panel
@onready var guild_site = preload("res://scenes/wesbite1.tscn")
@onready var magic_site = preload("res://scenes/website_3.tscn")
@onready var space_site = preload("res://scenes/website2.tscn")

var x_coord = 0
var y_coord = 155

var panel_showing: bool = false

func _ready() ->void:
	fav_panel.hide()

func _on_fav_button_pressed() -> void:
	if panel_showing == false:
		panel_showing = true
		fav_panel.show()
	else:
		fav_panel.hide()
		panel_showing = false

func _on_guild_button_pressed() -> void:
	var guild = guild_site.instantiate()
	add_child(guild)
	guild.position = Vector2(x_coord, y_coord)

func _on_magic_button_pressed() -> void:
	var magic = magic_site.instantiate()
	add_child(magic)
	magic.position = Vector2(x_coord, y_coord)

func _on_space_button_pressed() -> void:
	var space = space_site.instantiate()
	add_child(space)
	space.position = Vector2(x_coord, y_coord)
