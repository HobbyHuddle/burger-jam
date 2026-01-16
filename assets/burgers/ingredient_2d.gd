class_name Ingredient2D extends Sprite2D

@export var ingredient : Ingredient
@export var is_bun : bool


func init(item: Ingredient):
	texture = item.texture
	name = item.name
	ingredient = item
	is_bun = ingredient.is_bun


func _process(_delta):
	if ingredient and not texture:
		texture = ingredient.texture
