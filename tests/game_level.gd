class_name GameLevel extends Node2D

signal score_updated(stats : Dictionary)

@export var customer_2d : PackedScene
@export var ingredient_2d : PackedScene
@export var ingredients_list : VBoxContainer
@export var customer_queue : CustomerQueue
@export var bun : Node2D
@export var order_request : Label
@export var burger : Array[Ingredient]
@export var customers_list : Array
@export var spawn_point : Marker2D
@export var marker : Marker2D
@export var exit_marker : Marker2D
@export var timer : Timer
@export var time_label : Label
@export var stack_height : int = 32
@export var customer_count : int = 5

@onready var audio : AudioStreamPlayer2D = $MusicPlayer
@onready var sfx : SFXPlayer = $SFXPlayer

var current_order : Array
var current_customer : Customer2D
var is_ordering : bool = true
var order_complete : bool = false
var score : int = 0
var player_stats : Dictionary = {'bonus': 0, 'penalty': 0, 'correct': 0, 'incorrect': 0, 'score': 0}
var is_last_order : bool = false


func _ready():
	for item in ingredients_list.find_children('*', 'IngredientButton', false):
		item.ingredient_selected.connect(_on_ingredient_selected)
	
	customers_list = customer_queue.get_children()


func _process(_delta):
	time_label.text = ':%02d' % timer.time_left


func _physics_process(_delta):
	if is_ordering and customers_list:
		current_customer = customers_list.pop_back()
		current_customer.is_active = true
		current_order = current_customer.order
		is_ordering = false
		timer.start()
		current_customer.arrive(marker.position)

	if current_customer.position.x >= marker.position.x:
		order_request.text = current_customer.order_text
	#check_order()

	if order_complete:
		update_score()
		if not customers_list and is_last_order:
			end_game()
		current_customer.leave(exit_marker.position)
	
	if not customers_list and not is_last_order:
		is_last_order = true


func update_score():
	is_ordering = true
	order_complete = false
	for item in bun.get_children():
		if item.ingredient in current_customer.customer.favorites:
			player_stats['bonus'] += (item.ingredient.value *2)
			player_stats['correct'] += 1
		elif item.ingredient in current_customer.customer.dislikes:
			player_stats['penalty'] -= (item.ingredient.value *2)
			player_stats['incorrect'] += 1
		else:
			player_stats['score'] += item.ingredient.value
	serve()


func check_order():
	current_order.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	burger.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	if burger == current_order:
		order_complete = true
	elif timer.time_left < 0.2:
		timer.stop()
		current_customer.leave(exit_marker.position)
		update_score()


## Clear the board to prepare for the next customer.
func serve():
	await get_tree().create_timer(0.25).timeout
	burger = []
	for item in bun.get_children():
		item.queue_free()


func end_game():
	score_updated.emit(player_stats)


func _on_ingredient_selected(item : Ingredient):
	var food = ingredient_2d.instantiate()
	food.init(item)
	bun.add_child(food)
	sfx.play_sfx(item.sfx)
	if not 'bun' in item.name.to_lower():
		burger.append(item)
	food.position.y -= (stack_height *len(burger))


func _on_top_bun_prep_finished():
	print_debug('Top bun finished!')
	check_order()


func _on_reset_burger():
	burger = []
	for item in bun.get_children():
		item.queue_free()
