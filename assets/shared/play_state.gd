class_name PlayState extends Node

var actor : Node2D
var animator : AnimationPlayer
var queue : CustomerQueue
var customer : Customer2D


func start():
	if queue:
		customer = queue.current


func end():
	pass


## Similar to [method Node._process], but only called discretely instead of every frame.
func process(_delta: float) -> PlayState:
	return null


## Similar to [method Node._physics_process], but only called discretely instead of every frame.
func physics_process(_delta: float) -> PlayState:
	return null


## Similar to [method _unhandled_input], but only called discretely instead of every frame.
func input(_event: InputEvent) -> PlayState:
	return null
