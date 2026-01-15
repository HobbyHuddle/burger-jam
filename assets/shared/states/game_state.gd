class_name GameState extends Node

var node : Node2D


func start():
	pass


func end():
	pass


## Similar to [method Node._process], but only called discretely instead of every frame.
func process(_delta: float) -> GameState:
	return null


## Similar to [method Node._physics_process], but only called discretely instead of every frame.
func physics_process(_delta: float) -> GameState:
	return null


## Similar to [method _unhandled_input], but only called discretely instead of every frame.
func input(_event: InputEvent) -> GameState:
	return null
