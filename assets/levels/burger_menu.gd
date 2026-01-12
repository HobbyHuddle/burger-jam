class_name BurgerMenu extends VBoxContainer

@export var menu_item_2d : PackedScene
@export var inventory : Array[Burger]
@export var burgers : Array[Burger]
@export var menu_size : int = 3
@export var menu_max : int = 6


func post():
	for burger in inventory:
		if not len(burgers) > menu_size:
			var item = menu_item_2d.instantiate()
			item.burger = burger
			burgers.append(burger)
	print_debug("Menu created with %d burgers." % len(burgers))
