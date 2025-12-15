class_name QueueState extends PlayState
## Go get something from a queue.

@export var order_state : PlayState
@export var finished_state: PlayState
@export var destination : Marker2D


func start():
	if not queue.queue:
		push_error('Queue is empty and required.')
	if queue.current:
		customer = queue.current
		customer.is_active = true


func physics_process(_delta):
	if not queue.current:
		return finished_state
	if customer.position.x < destination.position.x:
		customer.arrive(destination.position)
	if customer.state == Customer2D.CustomerState.ORDER:
		return order_state
	return null
