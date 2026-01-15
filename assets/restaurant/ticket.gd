class_name Ticket extends Control

@export var order : Order
@export var burger_icon : TextureRect
@export var item_grid : GridContainer
@export var grid_icon : PackedScene
@export var icon_size : Vector2 = Vector2(150, 150)


func _ready():
	burger_icon.texture = order.burger.icon
	for item in order.ingredients:
		var icon : TextureRect = grid_icon.instantiate()
		icon.texture = item.icon
		icon.custom_minimum_size = icon_size
		item_grid.add_child(icon)
