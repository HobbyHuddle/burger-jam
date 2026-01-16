class_name StarsRow extends HBoxContainer

@export var left : TextureRect
@export var center : TextureRect
@export var right : TextureRect

var rating : int


func _physics_process(delta):
	show_stars(rating)


func show_stars(count: int):
	if count == 2:
		left.show()
		center.show()
		right.hide()
	if count == 1:
		left.show()
		center.hide()
		right.hide()
	if not count:
		left.hide()
		center.hide()
		right.hide()
	if count == 3:
		left.show()
		center.show()
		right.show()
