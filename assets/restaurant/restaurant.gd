class_name Restaurant extends AnimatedScene

signal restaurant_closed

@export var level : Level
@export var state_machine : RestuarantMachine
@export var chatboard : ChatBoard
## Block player input from keyboard, mouse and touch.
@export var input_guard : Control
@export var debug_label : Label
@export var debug : bool

var current_customer : Patron2D
var input_active : bool


func _ready():
	state_machine.init(self)


func _process(delta: float):
	if debug:
		debug_label.show()
		debug_label.text = state_machine.current_state.name
	else:
		debug_label.hide()
	if not level:
		level = GameLoader.current_game.level
	if chatboard.is_active:
		state_machine.is_active = false
		chatboard.show()

	if state_machine.is_active:
		state_machine.process(delta)
		input_active = 'serv' in state_machine.current_state.name.to_lower()


func toggle_input():
	if input_active:
		input_guard.hide()
	else:
		input_guard.show()


## Objects use this event to trigger wrap up.
func close_restaurant():
	state_machine.is_active = false
	restaurant_closed.emit()


func _physics_process(delta: float):
	if state_machine.is_active:
		state_machine.physics_process(delta)


func _unhandled_input(event: InputEvent):
	if state_machine.is_active:
		state_machine.input(event)


func _on_service_queue_customer_arrived(new_customer: Patron2D):
	current_customer = new_customer
