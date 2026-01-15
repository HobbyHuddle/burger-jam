class_name FoodTray extends Sprite2D

@export var ingredient_2d : PackedScene
@export var stack_height : int = 50

var bun_bottom : Ingredient2D
var ingredients : Array[Ingredient]
var is_clean : bool

@onready var audio: SFXPlayer = %AudioStreamPlayer2D


func _ready():
	bun_bottom = ingredient_2d.instantiate()
	add_child(bun_bottom)


func add(ingredient: Ingredient):
	is_clean = false
	ingredients.append(ingredient)
	var food: Ingredient2D = ingredient_2d.instantiate()
	var delay : float = 0
	food.init(ingredient)
	if ingredient.name == 'mustard':
		delay = 0.5
	audio.play_sfx(ingredient.sfx, delay)
	if not 'bun' in food.ingredient.name.to_lower():
		food.position.y -= (stack_height *len(get_children()))
	else:
		food.position.y -= (stack_height * len(get_children())+1)
	add_child(food)


func clean():
	ingredients.clear()
	var stuff = get_children()
	var items = find_children('*', 'Ingredient2D', true, false)
	for ingredient in items:
		ingredient.queue_free()
		#if not 'bun' in ingredient.name:
			#ingredient.queue_free()
	bun_bottom = ingredient_2d.instantiate()
	add_child(bun_bottom)
	is_clean = true
