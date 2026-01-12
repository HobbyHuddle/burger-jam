class_name ServedState extends PlayState

@export var queue_state : PlayState
@export var finished_state : PlayState
@export var destination : Marker2D
@export var order_mgr : OrderManager


func start():
	super()
	order_mgr._on_order_complete()
	#order_mgr.get_score()
	#order_mgr.clean_up()
	order_mgr.rating_received.emit(customer.feedback)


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
