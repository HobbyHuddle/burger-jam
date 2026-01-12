class_name IngredientStation extends Control

signal ingredient_selected(ingredient: Ingredient)
signal order_complete
signal reset_burger

@export var ingredients : Array[Ingredient]
@export var list : Container
@export var reset_btn : Button

var active_ingredient : Ingredient


#func _ready():
	#for item in ingredients:
		#var btn = IngredientStation.add(item)
		#if 'top' in item.name.to_lower():
			#btn.is_top_bun = true
		#btn.ingredient_selected.connect(_on_ingredient_selected)
		#list.add_child(btn)
	#reset_btn.reparent(list)


func _process(_delta):
	if not ingredients:
		var game : GameSave = GameSettings.get_current_game()
		if game:
			ingredients = game.level.ingredients
			set_ingredients()


func set_ingredients():
	for item in ingredients:
		var btn = IngredientStation.add(item)
		if 'top' in item.name.to_lower():
			btn.is_top_bun = true
		btn.ingredient_selected.connect(_on_ingredient_selected)
		list.add_child(btn)
	reset_btn.reparent(list)


static func add(ingredient) -> IngredientButton:
	var button: IngredientButton = KitchenRegistry.ingredient_btn.instantiate()
	button.item = ingredient
	button.icon = GameMenuSettings.get_key_icon(ingredient)
	return button


func _on_ingredient_selected(ingredient: Ingredient):
	active_ingredient = ingredient
	ingredient_selected.emit(ingredient)


func _on_top_bun_burger_served():
	order_complete.emit()


func _on_reset_pressed():
	reset_burger.emit()


func _on_menu_updated():
	pass
