class_name Ingredient extends Resource

enum IngredientType { SAUCE, BUN, VEGGIE, MEAT, NONE }
@export var type : IngredientType
@export var texture : Texture2D
@export var name : String
@export var icon : Texture2D
@export var value : int = 1
@export var is_bun : bool = false
@export var sfx : AudioStream
