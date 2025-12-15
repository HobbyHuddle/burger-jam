class_name FoodTray extends Sprite2D

@export var ingredient_2d : PackedScene
@export var stack_height : int = 50


func add(ingredient: Ingredient):
	var food: Ingredient2D = ingredient_2d.instantiate()
	food.init(ingredient)
	#sfx.play_sfx(item.sfx)
	if not 'bun' in food.ingredient.name.to_lower():
		food.position.y -= (stack_height *len(get_children()))
	else:
		food.position.y -= (stack_height * len(get_children())+1)
	add_child(food)


func clean():
	for ingredient in get_children():
		ingredient.queue_free()
