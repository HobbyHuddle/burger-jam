class_name OrderFood extends PlayState

signal ingredient_added(ingredient: Ingredient)

@export var served_state : PlayState
@export var timer : Timer
@export var timer_label : Label
@export var story : StoryBoard
@export var food_shield : Control
@export var menu_key_map : Dictionary[String, Ingredient] = GameMenuSettings.IngredientsKeys
@export var station : IngredientStation
var is_time_up := false
var is_finished := false
var keylock := false
var elapsed : float


func start():
	super()
	timer.start(customer.customer.patience)
	food_shield.hide()


func end():
	food_shield.show()
	is_finished = false
	timer.stop()
	if is_time_up:
		is_time_up = false
		customer.rate_order(0)
		story.current = customer.feedback
	timer_label.label_settings.font_color = Color(Color.WHITE)


func physics_process(delta: float) -> PlayState:
	elapsed += delta
	if keylock and elapsed >= 0.2:
		keylock = false
		elapsed = 0
		
	timer_label.text = ':%02d' % timer.time_left
	if customer.order:
		story.current = '%s: %s' % [customer.customer.name, customer.order_text]
	
	if is_finished:
		return served_state
		
	if timer.time_left < 6.0:
		timer_label.label_settings.font_color = Color(Color.RED)
	
	if timer.time_left < 0.2:
		#timer.stop()
		is_time_up = true
		return served_state
	return null


func input(event: InputEvent) -> PlayState:
	if event is InputEventKey and not keylock:
		keylock = true
		#elapsed = 0
		if Input.is_physical_key_pressed(KEY_0):
			ingredient_added.emit(menu_key_map.get('0'))
		if Input.is_physical_key_pressed(KEY_1):
			ingredient_added.emit(menu_key_map.get('1'))
		if Input.is_physical_key_pressed(KEY_2):
			ingredient_added.emit(menu_key_map.get('2'))
		if Input.is_physical_key_pressed(KEY_3):
			ingredient_added.emit(menu_key_map.get('3'))
		if Input.is_physical_key_pressed(KEY_4):
			ingredient_added.emit(menu_key_map.get('4'))
		if Input.is_physical_key_pressed(KEY_5):
			ingredient_added.emit(menu_key_map.get('5'))
		if Input.is_physical_key_pressed(KEY_6):
			ingredient_added.emit(menu_key_map.get('6'))
		if Input.is_physical_key_pressed(KEY_7):
			ingredient_added.emit(menu_key_map.get('7'))
		if Input.is_physical_key_pressed(KEY_8):
			ingredient_added.emit(menu_key_map.get('8'))
		if Input.is_physical_key_pressed(KEY_9):
			ingredient_added.emit(menu_key_map.get('9'))
		if Input.is_physical_key_pressed(KEY_A):
			ingredient_added.emit(menu_key_map.get('a'))
		if Input.is_physical_key_pressed(KEY_B):
			ingredient_added.emit(menu_key_map.get('b'))
		if Input.is_physical_key_pressed(KEY_C):
			ingredient_added.emit(menu_key_map.get('c'))
		if Input.is_physical_key_pressed(KEY_D):
			ingredient_added.emit(menu_key_map.get('d'))
		if Input.is_physical_key_pressed(KEY_E):
			ingredient_added.emit(menu_key_map.get('e'))
		if Input.is_physical_key_pressed(KEY_F):
			ingredient_added.emit(menu_key_map.get('f'))
		if Input.is_physical_key_pressed(KEY_G):
			ingredient_added.emit(menu_key_map.get('g'))
		if Input.is_physical_key_pressed(KEY_H):
			ingredient_added.emit(menu_key_map.get('h'))
		if Input.is_physical_key_pressed(KEY_I):
			ingredient_added.emit(menu_key_map.get('i'))
		if Input.is_physical_key_pressed(KEY_J):
			ingredient_added.emit(menu_key_map.get('j'))
		if Input.is_physical_key_pressed(KEY_K):
			ingredient_added.emit(menu_key_map.get('k'))
		if Input.is_physical_key_pressed(KEY_L):
			ingredient_added.emit(menu_key_map.get('l'))
		if Input.is_physical_key_pressed(KEY_M):
			ingredient_added.emit(menu_key_map.get('m'))
		if Input.is_physical_key_pressed(KEY_N):
			ingredient_added.emit(menu_key_map.get('n'))
		if Input.is_physical_key_pressed(KEY_O):
			ingredient_added.emit(menu_key_map.get('o'))
		if Input.is_physical_key_pressed(KEY_P):
			ingredient_added.emit(menu_key_map.get('p'))
		if Input.is_physical_key_pressed(KEY_Q):
			ingredient_added.emit(menu_key_map.get('q'))
		if Input.is_physical_key_pressed(KEY_R):
			ingredient_added.emit(menu_key_map.get('r'))
		if Input.is_physical_key_pressed(KEY_S):
			ingredient_added.emit(menu_key_map.get('s'))
		if Input.is_physical_key_pressed(KEY_T):
			ingredient_added.emit(menu_key_map.get('t'))
		if Input.is_physical_key_pressed(KEY_U):
			ingredient_added.emit(menu_key_map.get('u'))
		if Input.is_physical_key_pressed(KEY_V):
			ingredient_added.emit(menu_key_map.get('v'))
		if Input.is_physical_key_pressed(KEY_W):
			ingredient_added.emit(menu_key_map.get('w'))
		if Input.is_physical_key_pressed(KEY_X):
			ingredient_added.emit(menu_key_map.get('x'))
		if Input.is_physical_key_pressed(KEY_Y):
			ingredient_added.emit(menu_key_map.get('y'))
		if Input.is_physical_key_pressed(KEY_Z):
			ingredient_added.emit(menu_key_map.get('z'))
		if not is_finished: 
			if Input.is_physical_key_pressed(KEY_SPACE):
				is_finished = true
				ingredient_added.emit(menu_key_map.get('space'))
	return null
