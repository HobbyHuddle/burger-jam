class_name FoodTray extends Sprite2D

@export var ingredient_2d : PackedScene
@export var stack_height : int = 50

@export_category('Animation Options')
@export var trans : Tween.TransitionType = Tween.TransitionType.TRANS_ELASTIC
@export var ease_type : Tween.EaseType
@export var duration : float = 0.1
@export var delay : float = 1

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
	var sound_delay : float = 0
	food.init(ingredient)
	
	if ingredient.type == Ingredient.IngredientType.SAUCE:
		sound_delay = 0.5
	audio.play_sfx(ingredient.sfx, sound_delay)
	
	if not food.ingredient.is_bun:
		food.position.y -= (stack_height *len(get_children()))
	else:
		food.position.y -= (stack_height * len(get_children())+1)
	
	add_child(food)
	var tween : Tween = create_tween().set_trans(trans).set_ease(ease_type)
	tween.tween_property(food, 'scale', food.scale*1.5, duration)
	tween.tween_property(food, 'scale', food.scale, duration)


func clean():
	ingredients.clear()
	var items = find_children('*', 'Ingredient2D', true, false)
	for ingredient in items:
		ingredient.queue_free()
	bun_bottom = ingredient_2d.instantiate()
	add_child(bun_bottom)
	is_clean = true
