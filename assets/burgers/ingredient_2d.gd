class_name Ingredient2D extends Sprite2D

@export var ingredient : Ingredient



func init(item: Ingredient):
	texture = item.texture
	name = item.name
	ingredient = item


func _process(_delta):
	if ingredient and not texture:
		texture = ingredient.texture
