class_name IngredientButton extends Button

signal ingredient_selected(item : Ingredient)


@export var item : Ingredient


func _process(_delta):
	if not text == item.name:
		text = item.name


func _on_pressed():
	ingredient_selected.emit(item)
