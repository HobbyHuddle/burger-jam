class_name StoryBoard extends Control

signal story_finished

@export var narrator : Sprite2D
@export var label : Label
@export var chat : TextureRect
@export var story : Story
@export var is_active : bool = true

var queue : Array[String]
var current : String


func _ready():
	queue = story.text
	current = queue.pop_front()
	label.text = current
	chat.text = current
	narrator.show()


func _process(_delta):
	label.text = current
	chat.text = current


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
	hide_narrator()
	story_finished.emit()
	queue = story.text


func _on_order_rating_received(rating: String):
	current = rating


func hide_narrator():
	var tween = create_tween()
	tween.tween_property(narrator, 'modulate:a', 0, 1)
	tween.tween_callback(narrator.hide)
	tween.tween_property(narrator, 'modulate:a', 1, 0.1)
