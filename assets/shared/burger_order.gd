class_name BurgerOrder extends Node

@export var ingredients : Array[Ingredient]
@export var customer : Customer2D
var rating : int = 1


func serve(food_tray: Array):
	customer.rate_order(rating)
