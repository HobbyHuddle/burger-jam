extends GameState
## Give the customer their order and clean the counter.

@export var next_state : GameState
@export var closed_state : GameState
@export var food_tray : FoodTray

var queue : Queue
var customer : Patron2D


func start():
	super()
	queue = node.find_child('*Queue') as ServiceQueue
	customer = queue.current
	await get_tree().create_timer(0.35).timeout
	food_tray.clean()


func physics_process(_delta: float) -> GameState:
	if customer.position.x < queue.exit.position.x:
		customer.leave(queue.exit.position)
		return next_state
	if queue.queue.is_empty:
		return closed_state
	return null
