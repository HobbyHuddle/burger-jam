class_name OrderManager extends Node2D
## Receives orders and checks that they're correct.

signal served
signal rating_received(rating: String)
signal score_updated(scores: Dictionary[String, int])
signal bonus_scored
signal penalty_scored

## Burger preparation tray display.
@export var food_tray : FoodTray
@export var feedback : Label
@export var menu : Control
@export var order_delay : float = 0.25

var ingredients : Array[Ingredient]
var current_burger : Burger
var customer : Customer2D
var score : Dictionary[String, int] = {'bonus': 0, 'penalty': 0, 'correct': 0, 'incorrect': 0, 'score': 0}


## Compares the customer requests to the burger served.
func check_order():
	customer.order.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	ingredients.sort_custom(func (a,b): return a.name.naturalnocasecmp_to(b.name) < 0)
	if customer.order == ingredients:
		customer.rate_order(2)


func clean_up():
	food_tray.clean()
	ingredients.clear()
	

func get_score():
	var points = 0
	current_burger = customer.burger
	if is_burger():
		points += 2
	else:
		points -= 1
	for ingredient in ingredients:
		if ingredient in customer.customer.favorites:
			score['bonus'] += (ingredient.value *2)
			score['correct'] += 1
			points += 2
			bonus_scored.emit()
		elif ingredient in customer.customer.dislikes:
			score['penalty'] -= (ingredient.value *2)
			score['incorrect'] += 1
			points -= 1
			penalty_scored.emit()
		else:
			score['score'] += ingredient.value
	customer.rate_order(points)


## Checks that the order contains all the ingredients of the burger ordered.
func is_burger():
	if current_burger:
		return current_burger.ingredients.all(func(item): return item in ingredients)
	return true


func _on_ingredient_station_ingredient_selected(ingredient: Ingredient):
	print_debug('Added ', ingredient.name)
	food_tray.add(ingredient)
	ingredients.append(ingredient)
	await get_tree().create_timer(0.2).timeout


func _on_order_complete():
	await get_tree().create_timer(order_delay).timeout
	#check_order()
	get_score()
	clean_up()
	rating_received.emit(customer.feedback)
	#served.emit()


func _on_customer_queued(current_customer: Customer2D):
	customer = current_customer


func _on_game_state_game_ended():
	score_updated.emit(score)


func _on_reset_burger():
	clean_up()
