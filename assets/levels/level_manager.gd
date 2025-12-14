class_name LevelManager extends Node2D


@export var scoreboard : Container
@export var ingredients_list : Container
@export var customer_queue : CustomerQueue
@export var burger : Array[Ingredient]
@export var stack_height : int = 50
@export var state_machine : StateMachine
@export_category('Restaurant Options')
@export var entry_point : Marker2D
@export var exit_point : Marker2D
@export var animator : AnimationPlayer


func _ready():
	state_machine.init(self, animator)


func _process(delta: float):
	if state_machine.is_active:
		state_machine.process(delta)


func _physics_process(delta: float):
	if state_machine.is_active:
		state_machine.physics_process(delta)


func _unhandled_input(event: InputEvent):
	if state_machine.is_active:
		state_machine.input(event)
