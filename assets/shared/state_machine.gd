class_name StateMachine extends Node

signal game_ended


@export var initial_state : PlayState
@export var served_state : PlayState
@export var queue : CustomerQueue
@export var is_active : bool = true

var actor : Node2D
var states : Dictionary[String, PlayState]
var current_state : PlayState


func init(obj: Node2D, _animation_player: AnimationPlayer):
	actor = obj
	for state in find_children('*', 'PlayState', true):
		state.actor = actor
		state.queue = queue
		states[state.name] = state
	transition(initial_state)


func process(delta: float) -> void:
	var next_state = current_state.process(delta)
	if next_state:
		transition(next_state)
	current_state.process(delta)


func physics_process(delta: float) -> void:
	pass
	
	var next_state = current_state.physics_process(delta)
	if next_state:
		transition(next_state)
	current_state.physics_process(delta)
	

func input(event: InputEvent) -> void:
	var next_state = current_state.input(event)
	if next_state:
		transition(next_state)
	current_state.input(event)


func transition(new_state: PlayState):
	if current_state:
		current_state.end()
	current_state = new_state
	if current_state is FinishedState:
		game_ended.emit()
	current_state.start()
