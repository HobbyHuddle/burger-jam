class_name ServiceCounter extends Sprite2D

signal score_ready(final_score: ScoreCard)

@export var chat_bubble : ChatBoard
@export var debug_label : Label
@export var debug : bool

var customer : Patron2D
var order : Order
var score : ScoreCard = ScoreCard.new()
var debug_text : String

@onready var food_tray : FoodTray = $FoodTray


func _process(_delta: float):
	if debug:
		debug_label.text = debug_text
		debug_label.show()
	else:
		debug_label.hide()


## Checks that the base burger matches the food tray ingredients.
func is_right_burger():
	if food_tray:
		return customer.order.burger.ingredients.all(func(item): return item in food_tray.ingredients)
	return true


## Check that ordered toppings are in the food tray.
func has_right_stuff():
	return customer.order.ingredients.all(func(item): return item in food_tray.ingredients)


## Star rating based on the proportion of perfect orders.
func get_star_rating() -> int:
	var rate: float = float(score.perfect_orders) / float(score.total_orders)
	if rate < 0.35:
		return 1
	if rate > 0.34 and rate < 0.75:
		return 2
	return 3


func calculate_score():
	score.total_orders += 1
	if is_right_burger() and has_right_stuff():
		score.perfect_orders += 1
		debug_text = 'Perfect!'
		
	if is_right_burger():
		score.points += 5
	if has_right_stuff():
		score.bonus += len(customer.order.ingredients)
	else:
		for item in customer.order.ingredients:
			if not item in food_tray.ingredients:
				score.pentalty += 1
	score.stars = get_star_rating()


func _on_serving_state_ingredient_added(ingredient: Ingredient):
	food_tray.add(ingredient)


func _on_service_queue_customer_arrived(new_customer: Patron2D):
	customer = new_customer
	order = customer.order


func _on_restaurant_closed():
	score_ready.emit(score)
