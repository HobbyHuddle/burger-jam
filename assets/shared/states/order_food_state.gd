class_name OrderFood extends PlayState

@export var served_state : PlayState
@export var timer : Timer


func start():
	super()
	timer.start(customer.customer.patience)


func physics_process(_delta: float) -> PlayState:
	if timer.time_left < 0.2:
		timer.stop()
		return served_state
		#current_customer.rate_order(1)
		#current_customer.leave(exit_marker.position)
		#update_score()
	return null
