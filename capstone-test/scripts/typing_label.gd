extends RichTextLabel

func _ready() -> void:
	display_text("please work")

func display_text(words: String):
	self.text = words
	self.visible_characters = 0

	# Calculate speed (e.g., 20 characters per second)
	var chars_per_second = 5
	var duration = text.length() / float(chars_per_second)

	# Create and configure the tween
	var tween = create_tween()
	tween.tween_property(self, "visible_characters", text.length(), duration)
