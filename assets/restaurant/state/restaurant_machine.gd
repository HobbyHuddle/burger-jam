class_name RestuarantMachine extends Node

signal game_ended

@export var initial_state : GameState
@export var is_active : bool = true
@export var queue : Queue

var restaurant : Restaurant
var states : Dictionary[String, GameState]
var current_state : GameState


func init(_restaurant: Restaurant, _animation_player: AnimationPlayer=null):
	restaurant = _restaurant
	for state in find_children('*', 'GameState', true):
		state.node = restaurant
		states[state.name] = state
	transition(initial_state)


func process(delta: float) -> void:
	var next_state = current_state.process(delta)
	if next_state:
		transition(next_state)
	current_state.process(delta)


func physics_process(delta: float) -> void:
	var next_state = current_state.physics_process(delta)
	if next_state:
		transition(next_state)
	current_state.physics_process(delta)
	

func input(event: InputEvent) -> void:
	var next_state = current_state.input(event)
	if next_state:
		transition(next_state)
	current_state.input(event)


func transition(new_state: GameState):
	if current_state:
		current_state.end()
	current_state = new_state
	if current_state is EndState:
		game_ended.emit()
	current_state.start()
