extends Button

@onready var shutdown_button = $"../shut_down_button"

var can_hide = false

func _ready() ->void:
	shutdown_button.hide()

func _process(_delta):
	if Input.is_action_pressed("ui_click") and can_hide:
		print("hiding button")
		shutdown_button.hide()
		can_hide = false

func _on_start_button_down() -> void:
	shutdown_button.show()
	await get_tree().create_timer(.3).timeout
	can_hide = true

func _on_shut_down_button_down() -> void:
	SceneSwitcher.play_anim = true
	SceneSwitcher.start_tween = false
	if SceneSwitcher.previous_scene_path != "":
		get_tree().change_scene_to_file(SceneSwitcher.previous_scene_path)
#adding random code to test
