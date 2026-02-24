extends Label

@onready var time_label: Label = $"."

func _ready():
	# Get the initial time when the scene starts
	update_time_label()
	# Find the Timer node and connect its timeout signal (assuming you have one in the scene)
	$"../Timer".connect("timeout", Callable(self, "update_time_label"))
	$"../Timer".start() # Ensure the timer is running

func update_time_label():
	# Get the system time as a string (HH:MM:SS)
	var current_time = Time.get_time_dict_from_system()
	var extra = ""
	
	if current_time.hour > 12:
		extra = " PM"
		time_label.text = "%2d:%02d" % [current_time.hour - 12, current_time.minute] + extra
	else:
		extra = " AM"
		time_label.text = "%2d:%02d" % [current_time.hour, current_time.minute] + extra
