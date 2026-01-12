class_name BurgerMenuContainer extends VBoxContainer

@export var menu_item_2d : PackedScene
@export var inventory : Array[Burger]
@export var burgers : Array[Burger]
@export var menu_size : int = 2
@export var menu_max : int = 6


func _process(delta):
	if not inventory: 
		var game : GameSave = GameSettings.get_current_game()
		if game:
			inventory = game.level.menu
			post()


func post():
	for burger in inventory:
		var item = menu_item_2d.instantiate()
		item.burger = burger
		burgers.append(burger)
		add_child(item)
	print_debug("Menu created with %d burgers." % len(burgers))
