class_name FinishedState extends PlayState

signal progress_saved

@export var load_state : PlayState
@export_file('*.tres') var next_level : String

var current_game : GameSave


func start():
	current_game = GameLoader.current_game
	get_next_level()


func end():
	GameLoader.game_reset()


func process(_delta: float) -> PlayState:
	if progress_saved:
		return load_state
	return null


func get_next_level():
	current_game.level = load(next_level)
	current_game.save()
	progress_saved.emit()
