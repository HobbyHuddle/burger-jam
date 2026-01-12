class_name MenuItem extends HBoxContainer

@export var menu_item_name : String
@export var icon_2d : PackedScene
@export var row : Container
@export var burger : Burger

@onready var label : Label = $Label


func _ready():
	menu_item_name = burger.name
	label.text = menu_item_name
	for item in burger.ingredients:
		var food_icon : TextureRect = icon_2d.instantiate()
		food_icon.texture = item.icon
		row.add_child(food_icon)
