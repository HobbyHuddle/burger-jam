extends GameState
## Start customer queue, movement/animation.

@export var next_state : GameState
@export var closed_state : GameState

@export var queue: ServiceQueue
@export var customer : Patron2D


func start():
	#if queue:
	customer = queue.dequeue()
	customer.is_active = true


func physics_process(_delta):
	if not customer and queue.queue.is_empty():
		return closed_state
	if customer.position.x < queue.counter.position.x:
		customer.arrive(queue.counter.position)
	if customer.is_ordering:
		return next_state
	return null
