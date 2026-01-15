class_name Customer extends Resource

@export var avatar : Texture2D
@export var name : String
@export var burgers : Array[Burger]
@export var favorites : Array[Ingredient]
@export var dislikes : Array[Ingredient]
## How long the customer is willing to wait for their food.
@export var patience : float
@export var openers : Array[String] = [
	'Hi, can I have %s with ', "I'd like to order %s with ", "Let me have the usual ...%s"
]


func save():
	ResourceSaver.save(self, 'res://assets/customers/resources/%s.tres' %name)
