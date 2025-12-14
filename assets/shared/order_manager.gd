class_name OrderManager extends Node2D
## Receives orders and checks that they're correct.

## Burger preparation tray display.
@export var food_tray : Node2D
var ingredients : Array[Ingredient]
var current_order : Array


func reset_order():
	pass


func _on_ingredient_station_ingredient_selected(ingredient: Ingredient):
	ingredients.append(ingredient)
	food_tray.add(ingredient)
