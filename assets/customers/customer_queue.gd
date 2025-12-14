class_name CustomerQueue extends Node2D

@export var customer_2d : PackedScene
@export var customers : Array[Customer]


func _ready():
	if not customers:
		push_error('No customers have been defined in CustomerQueue.')
	for customer in customers:
		var c = customer_2d.instantiate()
		c.set_customer(customer)
		add_child(c)
