extends GameState
## Give the customer their order and clean the counter.

@export var next_state : GameState
@export var food_tray : FoodTray

var queue : Queue
var customer : Patron2D


func start():
	super()
	queue = node.find_child('*Queue') as ServiceQueue
	customer = queue.current
	food_tray.clean()


func physics_process(_delta: float) -> GameState:
	if customer.position.x < queue.exit.position.x:
		customer.leave(queue.exit.position)
	#elif customer.position.x >= queue.exit.position.x:
	if customer.state == Customer2D.CustomerState.EXIT:
		return next_state
	return null
