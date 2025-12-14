class_name FoodTray extends Sprite2D

@export var ingredient_2d : PackedScene
@export var stack_height : int = 50


func add(ingredient: Ingredient):
	var food: Ingredient2D = ingredient_2d.instantiate()
	food.init(ingredient)
	#sfx.play_sfx(item.sfx)
	food.position.y -= (stack_height *len(get_children()))
	add_child(food)
