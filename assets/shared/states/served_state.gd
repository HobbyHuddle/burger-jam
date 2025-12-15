class_name ServedState extends PlayState

@export var queue_state : PlayState
@export var finished_state : PlayState
@export var destination : Marker2D


func start():
	super()


func end():
	super()
	customer = queue.dequeue()


func physics_process(_delta: float) -> PlayState:
	if customer.position.x < destination.position.x:
		customer.leave(destination.position)
		return queue_state
	if customer.state == Customer2D.CustomerState.EXIT:
		return finished_state
	
	return null
