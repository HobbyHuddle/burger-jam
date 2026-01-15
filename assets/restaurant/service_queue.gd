class_name ServiceQueue extends Queue

signal customer_arrived(new_customer: Patron2D)

@export var customer_2d : PackedScene
@export var customers : Array[Customer]

@export_category('Customers')
@export var entry : Marker2D
@export var counter : Marker2D
@export var exit: Marker2D

var queue : Array
var current : Patron2D :
	set(val):
		if val and not val == current:
			current = val
			customer_arrived.emit(current)
var customer_count : int 


func _ready():
	customer_count = randi_range(queue_min, queue_max)
	build_queue()
	#current = dequeue()


func size():
	return len(queue)


func build_queue():
	clear()
	for customer in customers:
		if not len(queue) > customer_count:
			var c: Patron2D = customer_2d.instantiate()
			#c.set_customer(customer)
			c.call_deferred('set_customer', customer)
			c.position = entry.position
			add_child(c)
			queue.append(c)
	queue.shuffle()


func clear():
	for c in find_children('*', 'Patron2D', true):
		c.queue_free()


func reset(pos: Vector2 = Vector2.ZERO):
	for customer in find_children('*', 'Patron2D', true):
		customer.position = pos


func dequeue():
	current = queue.pop_front()
	return current
