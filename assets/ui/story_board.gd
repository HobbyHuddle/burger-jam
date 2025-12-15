class_name StoryBoard extends Control

signal story_finished

@export var label : Label
@export var story : Story
@export var is_active : bool = true

var queue : Array[String]
var current : String


func _ready():
	queue = story.text
	current = queue.pop_front()
	label.text = current

func _process(_delta):
	label.text = current


func _unhandled_input(event):
	if event is InputEventMouse:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_active:
			if not queue:
				#hide()
				is_active = false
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
