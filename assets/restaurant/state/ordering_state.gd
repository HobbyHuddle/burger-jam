extends GameState
## Customer order handling (fulfill the request).

@export var next_state : GameState
@export var ticket_post : Control
@export var ticket_2d : PackedScene

var customer : Patron2D
var order : Order


func start():
	customer = node.current_customer
	order = customer.get_order()
	create_ticket()


func physics_process(_delta: float) -> GameState:
	if ticket_post.get_child_count():
		return next_state
	
	return null


func create_ticket():
	var ticket : Ticket = ticket_2d.instantiate()
	ticket.order = order
	ticket_post.add_child(ticket)
