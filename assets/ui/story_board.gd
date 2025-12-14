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

func _process(delta):
	label.text = current


func _unhandled_input(event):
	if event is InputEventMouse:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			print_debug('Story mouse received.')
			if not queue:
				hide()
				reset_story()
			else:
				next()


func next():
	if queue:
		current = queue.pop_front()
	label.text = current


func reset_story():
	story_finished.emit()
	queue = story.text
