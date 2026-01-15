class_name Customer2D extends Sprite2D

enum CustomerState { IDLE, ENTER, ORDER, EXIT }

@export var customer : Customer
@export var burger : Burger
@export var order : Array[Ingredient]
@export var order_text : String
@export var comments : Array[String]
@export var speed : float = 8

var state : CustomerState = CustomerState.IDLE
var destination : Vector2
var is_active := false
var feedback : String
var is_ordering : bool = false

@onready var audio : CustomerSFX = %AudioStreamPlayer2D


func set_customer(new_customer: Customer):
	customer = new_customer
	texture = customer.avatar


func _physics_process(_delta):
	match state:
		CustomerState.IDLE:
			if is_active:
				state = CustomerState.ENTER
		CustomerState.ENTER:
			if position.x < destination.x:
				position.x += speed
			if position.x >= destination.x:
				state = CustomerState.ORDER
		CustomerState.EXIT:
			if position.x <= destination.x:
				position.x += speed
		CustomerState.ORDER:
			if not order:
				order_random_burger()


func arrive(pos: Vector2):
	state = CustomerState.ENTER
	destination = pos


## Randomly generate an order based on what they like.
func order_random_burger():
	is_ordering = true
	burger = customer.burgers.pick_random()
	var count = randi_range(1, len(customer.favorites))
	for i in range(count):
		var item = customer.favorites.pick_random()
		order.append(item)
	get_order_text()


func leave(pos: Vector2):
	state = CustomerState.EXIT
	destination = pos


func rate_order(rating: int):
	if rating >= 2:
		feedback = 'So delicious! Thank you!'
		audio.play_sfx('surprised')
	elif rating < 1:
		feedback = 'Not good.'
		audio.play_sfx('angry')
	else:
		feedback = 'Thanks!'
		audio.play_sfx('happy')


func get_order_text():
	# TODO: Not all openers have a formatted string!
	var request = customer.openers.pick_random() % customer.burgers.pick_random().name
	order_text = ''
	for item in order:
		order_text += '%s\n' % item.name
	request += order_text
	order_text = request
