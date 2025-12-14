class_name QueueState extends PlayState
## Go get something from a queue.

@export var queue : Array[Customer2D]
@export var current: Customer2D
@export var order_state : PlayState


func start():
	current = queue.pop_front()
	current.is_active = true


func physics_process(delta):
	
	return null
