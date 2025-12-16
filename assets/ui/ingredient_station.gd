class_name IngredientStation extends Control

signal ingredient_selected(ingredient: Ingredient)
signal order_complete
signal reset_burger

@export var ingredients : Array[Ingredient]

var active_ingredient : Ingredient


func _ready():
	for btn in find_children('*', 'IngredientButton', true):
		btn.ingredient_selected.connect(_on_ingredient_selected)


func _on_ingredient_selected(ingredient: Ingredient):
	active_ingredient = ingredient
	ingredient_selected.emit(ingredient)


func _on_top_bun_burger_served():
	order_complete.emit()


func _on_reset_pressed():
	reset_burger.emit()


func _on_menu_updated():
	pass
