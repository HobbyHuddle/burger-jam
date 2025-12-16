class_name SpecialEvent extends Control


@export var label : Label
@export var image : TextureRect
@export var locations : Array[Marker2D]
@export var timer : Timer
@export var duration: float = 3
@export var messages : Dictionary[String, Array]

var current_message : String


func _process(_delta):
	label.text = current_message


func _on_order_manager_bonus_scored():
	current_message = messages.get('bonus').pick_random()
	label.show()
	# TODO: set random location and random image
	timer.start(duration)


func _on_order_manager_penalty_scored():
	current_message = messages.get('penalty').pick_random()
	label.show()
	timer.start(duration)


func _on_event_timer_timeout():
	timer.stop()
	label.hide()
	image.hide()
