extends Node

const default_save : String = 'user://saved_game.tres'
var current_level : Node2D
var current_game : GameSave
var loading_message : String


func _enter_tree():
	if not current_game:
		load_game()


func save_game(next_level: Level):
	current_game.level = next_level
	current_game.save()


## Retrieve saved game or create initial save game.
func load_game():
	current_game = load(default_save)
	if not current_game:
		current_game = GameSave.new_game()
	
	var scene = get_tree().current_scene
	if scene is LevelManager or scene is Restaurant:
		current_level = get_tree().current_scene
		current_level.level = current_game.level
		prepare_kitchen()
		open_shop()


## Load menu, ingredients
func prepare_kitchen():
	var station = current_level.find_child('IngredientStation') as IngredientStation
	if not station:
		station = current_level.find_child('PrepStation') as PrepStation
	var menu : BurgerMenuContainer = current_level.find_child('BurgerMenu')
	station.ingredients = current_game.level.ingredients
	menu.inventory = current_game.level.menu


## Load customers and fill queue
func open_shop():
	var queue : Queue = current_level.find_child('*Queue')
	queue.customers = current_game.level.customers
	#queue.customer_min = current_game.level.min_customers
	#queue.customer_max = current_game.level.max_customers


func game_reset():
	load_game()
	#var queue : CustomerQueue = current_level.find_child('CustomerQueue')
	#queue._on_game_level_reset()
