extends GameState
## Close the diner: show final score board, save progress.

@export var next_state : GameState
@export var next_level : Level


func start():
	super()
	node.close_restaurant()
	GameLoader.save_game(next_level)
