class_name OrderFood extends PlayState

@export var served_state : PlayState
@export var timer : Timer
@export var story : StoryBoard
@export var food_shield : Control

func start():
	super()
	timer.start(customer.customer.patience)
	food_shield.hide()


func end():
	food_shield.show()


func physics_process(_delta: float) -> PlayState:
	if customer.order:
		story.current = customer.order_text
	if timer.time_left < 0.2:
		timer.stop()
		return served_state
	return null
