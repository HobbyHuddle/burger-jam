class_name LevelManager extends Node2D

@export var storyboard : StoryBoard
@export var scoreboard : Control
@export var state_machine : StateMachine

@export_category('Restaurant Options')
@export var spawn_point : Marker2D
@export var entry_point : Marker2D
@export var exit_point : Marker2D
@export var animator : AnimationPlayer
@export var story_active : bool = true


func _ready():
	state_machine.init(self, animator)


func _process(delta: float):
	if story_active:
		state_machine.is_active = false
		storyboard.show()

	if state_machine.is_active:
		state_machine.process(delta)


func _physics_process(delta: float):
	if state_machine.is_active:
		state_machine.physics_process(delta)


func _unhandled_input(event: InputEvent):
	if state_machine.is_active:
		state_machine.input(event)


func _on_story_board_story_finished():
	story_active = false
	state_machine.is_active = true
