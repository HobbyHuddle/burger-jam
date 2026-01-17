class_name GameTimer extends Timer

@export var label_text : String
@export var alert_threshold : float = 6

@onready var label : Label = $Label


func _process(_delta):
	label.text = ':%02d' % time_left

	if time_left < alert_threshold:
		label.label_settings.font_color = Color(Color.RED)
	else:
		label.label_settings.font_color = Color(Color.WHITE)
