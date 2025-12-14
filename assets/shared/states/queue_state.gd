class_name QueueState extends PlayState
## Go get something from a queue.

@export var queue : CustomerQueue
@export var current: Customer2D
@export var destination : Marker2D
@export var order_state : PlayState


func start():
	if not queue.queue:
		push_error('Queue is empty and required.')
	current = queue.current
	current.is_active = true


func physics_process(delta):
	if current.position.x < destination.position.x:
		current.arrive(destination.position)
	return null
