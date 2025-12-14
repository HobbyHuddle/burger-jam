class_name Customer2D extends Sprite2D

enum CustomerState { IDLE, ENTER, ORDER, EXIT }

@export var customer : Customer
#@export var favorites : Array[Ingredient]
#@export var dislikes : Array[Ingredient]
@export var order : Array[Ingredient]
@export var order_text : String
@export var comments : Array[String]
@export var speed : float = 5

var state : CustomerState = CustomerState.IDLE
var destination : Vector2
var is_active := false


func _ready():
	order_random_burger()


func set_customer(new_customer: Customer):
	customer = new_customer
	texture = customer.avatar


func _physics_process(_delta):
	match state:
		CustomerState.IDLE:
			if is_active:
				state = CustomerState.ENTER
		CustomerState.ENTER:
			if position.x <= destination.x:
				position.x += speed
			if position.x >= destination.x:
				state = CustomerState.ORDER
		CustomerState.EXIT:
			if position.x <= destination.x:
				position.x += speed
		CustomerState.ORDER:
			get_order()


func arrive(pos: Vector2):
	state = CustomerState.ENTER
	destination = pos


func order_random_burger():
	var count = randi_range(1, len(customer.favorites))
	for i in range(count):
		var item = customer.favorites.pick_random()
		order.append(item)
	get_order_text()


func leave(pos: Vector2):
	state = CustomerState.EXIT
	destination = pos


## Randomly generate an order based on what they like.
func get_order():
	pass


func get_order_text():
	order_text = ''
	for item in order:
		order_text += '%s\n' % item.name
