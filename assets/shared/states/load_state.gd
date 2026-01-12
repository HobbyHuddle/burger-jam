class_name LoadState extends PlayState

@export var next_state : PlayState
@export_file('*.tres') var game_path : String

var current_game : GameSave


func start():
	load_game(game_path)
	if not current_game:
		new_game()


func end():
	actor.level = current_game.level
	actor.game_data = current_game
	current_game.save()


func process(_delta: float) -> PlayState:
	if current_game.is_loaded():
		return next_state
	return null


func new_game():
	current_game = GameSave.new()
	current_game.stage = 1
	current_game.date = Time.get_date_string_from_system()
	current_game.name = 'Welcome'
	current_game.save()
	GameSettings.current_game = current_game


func load_game(path: String = GameSettings.game_save_path):
	current_game = GameLoader.current_game
	#if ResourceLoader.exists(path):
		#current_game = load(path)
		#GameSettings.current_game = current_game
