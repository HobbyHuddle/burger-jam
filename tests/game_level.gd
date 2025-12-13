class_name GameLevel extends Node2D

@export var ingredients_list : VBoxContainer
@export var bun : Node2D
@export var order_request : Label
@export var burger : Array[Ingredient]
@export var customers_list : Array[Customer2D]
@export var marker : Marker2D
@export var timer : Timer
@export var time_label : Label

var ingredients_count : int
var current_order : Array
var current_customer : Customer2D
var is_ordering : bool = true
var order_complete : bool = false


func _ready():
	for item in ingredients_list.find_children('*', 'IngredientButton', false):
		item.ingredient_selected.connect(_on_ingredient_selected)


func _process(delta):
	time_label.text = ':%02d' % timer.time_left


func _physics_process(_delta):
	# get next customer
	if is_ordering and customers_list:
		current_customer = customers_list.pop_back()
		is_ordering = false
		# start timer
		timer.start()
	
	if current_customer.position.x <= marker.position.x:
		current_customer.position.x += 5
	# display their request
	if current_customer.position.x >= marker.position.x:
		order_request.text = current_customer.order
	# check order accuracy: if burger contains requested ingredients
	if not order_complete:
		check_order()

	# score
	if order_complete:
		update_score()
	# repeat


func update_score():
	is_ordering = true
	#timer.stop()


func check_order():
	for item in current_order:
		if not item in burger:
			order_complete = false
			return
	order_complete = true


func _on_ingredient_selected(item):
	ingredients_count += 1
	var food = item.instantiate()
	bun.add_child(food)
	food.position.y -= (32 *ingredients_count)
	
