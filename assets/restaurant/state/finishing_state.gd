extends GameState
## Check order for correctness and report score updates.

@export var next_state : GameState
@export var service_counter : ServiceCounter


func start():
	super()
	service_counter.calculate_score()


func physics_process(_delta: float) -> GameState:
	if service_counter.score.stars:
		return next_state
	return null
