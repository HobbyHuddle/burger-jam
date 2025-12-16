class_name CustomerQueue extends Node2D

signal customer_waiting(current_customer: Customer2D)

@export var customer_2d : PackedScene
@export var customers : Array[Customer]
@export var customer_min : int = 3
@export var customer_max : int = 8
var queue : Array
var current : Customer2D
var customer_count : int 


func _ready():
	customer_count = randi_range(customer_min, customer_max)
	build_queue()
	current = dequeue()


func build_queue():
	clear()
	for customer in customers:
		if not len(queue) > customer_count:
			var c = customer_2d.instantiate()
			c.set_customer(customer)
			add_child(c)
			queue.append(c)
	queue.shuffle()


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
