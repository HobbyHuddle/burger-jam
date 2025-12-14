extends Node2D


func _on_game_start():
	get_tree().change_scene_to_file("res://tests/test_game.tscn")
