class_name IngredientButton extends Button

signal ingredient_selected(item : Ingredient)
signal prep_finished


@export var item : Ingredient
@export var is_top_bun : bool


func _process(_delta):
	if not text == item.name:
		text = item.name


func _on_pressed():
	if is_top_bun:
		prep_finished.emit()
	ingredient_selected.emit(item)
