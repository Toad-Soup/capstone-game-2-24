extends Control

@export var conversation: Conversation

@onready var history_rows = $ScrollContainer/rows
@onready var scrolls = $ScrollContainer
@onready var scrollbar
@onready var message = $ScrollContainer/rows/Text/message
@onready var receiver_typing = $"../Choicepanel/is_typing"
@onready var response = $ScrollContainer/rows/response/response
@onready var receiver_name = $ScrollContainer/rows/response/receiver
@onready var text = $ScrollContainer/rows/Text
@onready var response_text = $ScrollContainer/rows/response
@onready var user_typing = $"../Choicepanel/typing_label"

var message_counter = 1
var max_message_length = 10
var can_enter = true
var max_scroll_length := 0

func _ready()->void:
	#handle the scroll stuff
	scrollbar = scrolls.get_v_scroll_bar()
	scrollbar.connect("changed", handle_scroll_changed)
	max_scroll_length = scrollbar.max_value
	#handle the message stuff
	receiver_typing.hide()
	max_message_length = conversation.dialogue.size()
	message.text = conversation.dialogue[0]
	response.text = conversation.response[0]
	type_text(conversation.dialogue[1])
		
func handle_scroll_changed():
	if max_scroll_length != scrollbar.max_value:
		max_scroll_length = scrollbar.max_value
		scrolls.scroll_vertical = max_scroll_length
	
func check_enter():
	
	if can_enter:
		print("appenidng")
		receiver_typing.show();
		user_typing.text = ""
		#each time enter is pressed, the message node gets duplicated 
		#and appened as a child of rows
		var display_text = text.duplicate()
		var reciever_text = response_text.duplicate()
		
		#before its a child, set message.text to be conversation.dialogue[message_counter]
		display_text.get_node("message").text = conversation.dialogue[message_counter]
		reciever_text.get_node("response").text = conversation.response[message_counter]

		history_rows.add_child(display_text)
	
		
		can_enter = false 
		
		await get_tree().create_timer(1.5).timeout
		receiver_typing.hide()
		history_rows.add_child(reciever_text)
		history_rows.queue_sort()
		scrolls.scroll_vertical = scrollbar.max_value
		
		if message_counter != max_message_length:
			type_text(conversation.dialogue[message_counter+1])
		
		await get_tree().create_timer(1.5).timeout
		can_enter = true

		#after child is appended and logic finished, increment message_counter
		message_counter += 1
		
		#if message_counter = max length, end: (can_enter = false)
		if message_counter == max_message_length:
			can_enter = false;

func type_text(words: String):
	await get_tree().create_timer(.5).timeout
	user_typing.text = words
	user_typing.visible_characters = 0

	# Calculate speed (e.g., 20 characters per second)
	var chars_per_second = 10
	var duration = len(user_typing.text) / float(chars_per_second)

	# Create and configure the tween
	var tween = create_tween()
	tween.tween_property(user_typing, "visible_characters", user_typing.text.length(), duration)

func _on_send_button_pressed() -> void:
	check_enter()
