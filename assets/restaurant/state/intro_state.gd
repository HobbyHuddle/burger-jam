extends GameState
## Handles all pre-game content: stories, introductions, videos, etc.

@export var next_state : GameState
@export_file('*.tres') var game_path : String

var current_game : GameSave


func start():
	load_game(game_path)
	if not current_game:
		new_game()


func end():
	current_game.save()


func process(_delta: float) -> GameState:
	if current_game.is_loaded():
		return next_state
	return null


func new_game():
	current_game = GameSave.new()
	current_game.stage = 1
	current_game.date = Time.get_date_string_from_system()
	current_game.name = 'Welcome'
	current_game.save()
	GameLoader.current_game = current_game


func load_game(_path: String = GameLoader.default_save):
	current_game = GameLoader.current_game
