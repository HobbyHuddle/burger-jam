class_name OrderFood extends PlayState

@export var served_state : PlayState
@export var timer : Timer
@export var timer_label : Label
@export var story : StoryBoard
@export var food_shield : Control
var is_time_up := false


func start():
	super()
	timer.start(customer.customer.patience)
	food_shield.hide()


func end():
	food_shield.show()
	if is_time_up:
		is_time_up = false
		customer.rate_order(0)
		story.current = customer.feedback


func physics_process(_delta: float) -> PlayState:
	timer_label.text = ':%02d' % timer.time_left
	if customer.order:
		story.current = customer.order_text
	if timer.time_left < 0.2:
		timer.stop()
		is_time_up = true
		return served_state
	return null
