class_name IconKeyButton extends Button
## Textured button mapped to a unique input (keyboard).

@export var ingredient : Ingredient
@export var key : TextureRect


func _ready():
	get_icon()


func get_icon():
	icon = ingredient.icon
	key.texture = GameMenuSettings.get_key_icon(ingredient)
