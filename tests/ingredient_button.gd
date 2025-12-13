class_name IngredientButton extends Button

signal ingredient_selected(item)


@export var food_name : String
@export var item : PackedScene


func _on_pressed():
	ingredient_selected.emit(item)
