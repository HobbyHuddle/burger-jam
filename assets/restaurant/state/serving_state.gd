extends GameState
## Customer has ordered, timer starts and meal prep begins.

signal ingredient_added(ingredient)
signal timer_expired

@export var next_state : GameState
@export var timer : GameTimer
@export var buffer : float = 0.1
@export var menu_key_map : Dictionary[String, Ingredient] = GameMenuSettings.IngredientsKeys

var served : bool
var keylocked : bool
var keylock_duration : float = 0.15
var elapsed : float
var is_time_up : bool


func start():
	super()
	if not timer:
		var found = find_child('OrderTimer')
		if found:
			timer = found
	timer.start(node.current_customer.customer.patience)


func end():
	super()
	timer.stop()
	if is_time_up:
		timer_expired.emit()
	elapsed = 0
	keylocked = false
	is_time_up = false
	served = false


func process(delta: float) -> GameState:
	elapsed += delta
	if keylocked and elapsed >= keylock_duration:
		keylocked = false
		elapsed = 0
	
	if served:
		return next_state

	if timer.time_left < buffer:
		is_time_up = true
		return next_state
	return null


func input(event: InputEvent) -> GameState:
	if event is InputEventKey and not keylocked:
		keylocked = true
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
		if Input.is_physical_key_pressed(KEY_SPACE):
			if not served: 
				ingredient_added.emit(menu_key_map.get('space'))
				served = true
	return null
