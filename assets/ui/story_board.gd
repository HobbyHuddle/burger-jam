class_name StoryBoard extends Control

signal story_finished

@export var label : Label
@export var story : Story

var queue : Array[String]
var current : String
var is_active : bool = false


func _ready():
	queue = story.text
	current = queue.pop_front()
	label.text = current

func _process(_delta):
	label.text = current


func _unhandled_input(event):
	if event is InputEventMouse:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			if not queue:
				hide()
				reset_story()
			else:
				next()


func next():
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	if queue:
		current = queue.pop_front()
	label.text = current
	mouse_filter = Control.MOUSE_FILTER_PASS


func reset_story():
	story_finished.emit()
	queue = story.text


func _on_order_rating_received(rating: String):
	current = rating
