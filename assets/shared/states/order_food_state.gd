class_name OrderFood extends PlayState

signal ingredient_added(ingredient: Ingredient)

@export var served_state : PlayState
@export var timer : Timer
@export var timer_label : Label
@export var story : StoryBoard
@export var food_shield : Control
@export var menu : Dictionary[String, Ingredient]
@export var station : IngredientStation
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


func input(event: InputEvent) -> PlayState:
	if event is InputEventKey:
		if Input.is_key_pressed(KEY_0):
			ingredient_added.emit(menu.get('0'))
		if Input.is_key_pressed(KEY_1):
			ingredient_added.emit(menu.get('1'))
		if Input.is_key_pressed(KEY_2):
			ingredient_added.emit(menu.get('2'))
		if Input.is_key_pressed(KEY_3):
			ingredient_added.emit(menu.get('3'))
		if Input.is_key_pressed(KEY_4):
			ingredient_added.emit(menu.get('4'))
		if Input.is_key_pressed(KEY_5):
			ingredient_added.emit(menu.get('5'))
		if Input.is_key_pressed(KEY_6):
			ingredient_added.emit(menu.get('6'))
		if Input.is_key_pressed(KEY_7):
			ingredient_added.emit(menu.get('7'))
		if Input.is_key_pressed(KEY_8):
			ingredient_added.emit(menu.get('8'))
		if Input.is_key_pressed(KEY_9):
			ingredient_added.emit(menu.get('9'))
		if Input.is_key_pressed(KEY_E):
			ingredient_added.emit(menu.get('E'))
		#if Input.is_key_pressed(KEY_B):
			#ingredient_added.emit(menu.get('B'))
			#station.order_complete.emit()
		#if Input.is_key_pressed(KEY_R):
			#ingredient_added.emit(menu.get('R'))
	return null
		
