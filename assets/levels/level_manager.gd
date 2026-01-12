class_name LevelManager extends Node2D

signal level_reset

@export var level : Level
@export var storyboard : StoryBoard
@export var scoreboard : Control
@export var state_machine : StateMachine
@export var ui : CanvasLayer

@export_category('Restaurant Options')
@export var spawn_point : Marker2D
@export var entry_point : Marker2D
@export var exit_point : Marker2D
@export var animator : AnimationPlayer
@export var story_active : bool = true

var game_data : GameSave


func _ready():
	state_machine.init(self, animator)
	state_machine.game_ended.connect(_on_game_end)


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


func _on_order_manager_served():
	state_machine.transition(state_machine.served_state)


func _on_game_end():
	print_debug('Game ending...')
	game_data.score = scoreboard.scores.get('score')
	game_data.save()


func _on_quit_button_pressed():
	get_tree().change_scene_to_file("res://assets/levels/title_scene.tscn")


func _on_next_button_pressed():
	level_reset.emit()
	var tween = create_tween()
	tween.tween_property(self, 'modulate', Color(0,0,0), 1)
	tween.tween_callback(ui.hide)
	storyboard.reset_story()
	tween.tween_property(self, 'modulate', Color(1,1,1), 1)
	tween.tween_callback(ui.show)
	await get_tree().create_timer(0.5).timeout
	#get_tree().reload_current_scene()
	state_machine.transition(state_machine.initial_state)


func reset():
	level = game_data.level
	storyboard.story = game_data.level.story
	# reset: customer queue, ingredients, menu


func _on_tree_entered():
	storyboard.story = level.story
