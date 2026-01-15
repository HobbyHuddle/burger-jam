class_name Level extends Resource

@export var name : String
@export_multiline var summary : String
@export var story : Story
@export var menu : Array[Burger]
@export var ingredients : Array[Ingredient]
@export var customers : Array[Customer]
@export var min_patience : float = 20
@export var max_patience : float = 30
@export var min_customers : int = 12
@export var max_customers : int = 15
