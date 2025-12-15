class_name CustomerQueue extends Node2D

signal customer_waiting(current_customer: Customer2D)

@export var customer_2d : PackedScene
@export var customers : Array[Customer]
var queue : Array
var current : Customer2D


func _ready():
	if not customers:
		push_error('No customers have been defined in CustomerQueue.')
	build_queue()
	current = dequeue()


func build_queue():
	clear()
	for customer in customers:
		var c = customer_2d.instantiate()
		c.set_customer(customer)
		add_child(c)
		queue.append(c)


func clear():
	for c in find_children('*', 'Customer2D', true):
		c.queue_free()


func reset(pos: Vector2 = Vector2.ZERO):
	for customer in find_children('*', 'Customer2D', true):
		customer.position = pos


func dequeue():
	current = queue.pop_front()
	customer_waiting.emit(current)
	return current


func _on_game_level_reset():
	build_queue()
	current = dequeue()
