class_name PrepStation extends Control

@export var ingredients : Array[Ingredient]
@export var ingredients_grid : Container
@export var button : PackedScene 


func _ready():
	prep_ingredients()


func prep_ingredients():
	for item in ingredients:
		var btn : IconKeyButton = button.instantiate()
		btn.ingredient = item
		ingredients_grid.add_child(btn)
