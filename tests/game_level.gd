class_name GameLevel extends Node2D

@export var ingredient_2d : PackedScene
@export var ingredients_list : VBoxContainer
@export var bun : Node2D
@export var order_request : Label
@export var burger : Array[Ingredient]
@export var customers_list : Array[Customer2D]
@export var marker : Marker2D
@export var exit_marker : Marker2D
@export var timer : Timer
@export var time_label : Label
@export var stack_height : int = 32

var ingredients_count : int
var current_order : Array
var current_customer : Customer2D
var is_ordering : bool = true
var order_complete : bool = false
var score : int = 0


func _ready():
	for item in ingredients_list.find_children('*', 'IngredientButton', false):
		item.ingredient_selected.connect(_on_ingredient_selected)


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
	check_order()

	if order_complete:
		update_score()
		current_customer.leave(exit_marker.position)


func update_score():
	is_ordering = true
	order_complete = false


func check_order():
	current_order.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	burger.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	if burger == current_order:
		order_complete = true
		serve()
	elif timer.time_left < 0.2:
		timer.stop()


func serve():
	burger = []
	for item in bun.find_children('*', 'Ingredient2D'):
		score += item.ingredient.value
		item.queue_free()


func _on_ingredient_selected(item : Ingredient):
	ingredients_count += 1
	var food = ingredient_2d.instantiate()
	food.init(item)
	bun.add_child(food)
	burger.append(item)
	food.position.y -= (stack_height *ingredients_count)
	
