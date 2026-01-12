extends Node

const game_save_path : String = 'user://default.tres'

var current_level : LevelManager
var current_game : GameSave


func _process(_delta):
	if not current_game:
		get_current_game()


func get_current_game():
	current_level = get_tree().current_scene
	current_game = current_level.game_data
	return current_game
