class_name Patron2D extends Node2D

enum CustomerState { IDLE, ENTER, ORDER, EXIT }

@export var customer : Customer
@export var order : Order
@export var comments : Array[String]
@export var speed : float = 8
@export var chat_bubble : ChatBubble

var state : CustomerState = CustomerState.IDLE
var destination : Vector2
var is_active := false
var feedback : String
var is_ordering : bool = false

@onready var audio : CustomerSFX = %AudioStreamPlayer2D
@onready var sprite : Sprite2D = %Sprite2D


func set_customer(new_customer: Customer):
	customer = new_customer
	sprite.texture = customer.avatar


func _physics_process(_delta):
	if customer:
		feedback = customer.name
	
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
			elif position.x >= destination.x:
				queue_free()
			is_active = false
		CustomerState.ORDER:
			if not order:
				get_order()


func arrive(pos: Vector2):
	state = CustomerState.ENTER
	destination = pos


func leave(pos: Vector2):
	state = CustomerState.EXIT
	destination = pos
	is_ordering = false


## Generate an order based on what they like.
func get_order() -> Order:
	is_ordering = true
	order = Order.new()
	order.burger = customer.burgers.pick_random()
	var count = randi_range(1, len(customer.favorites))
	for i in range(count):
		var item = customer.favorites.pick_random()
		order.ingredients.append(item)
	return order
