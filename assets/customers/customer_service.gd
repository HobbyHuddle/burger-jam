extends Node



func create_customer(burger: Burger, favorites: Array=[], dislikes: Array=[]) -> Customer:
	var new_customer : Customer = Customer.new()
	new_customer.burgers.append(burger)
	new_customer.favorites.append_array(favorites)
	new_customer.dislikes.append_array(dislikes)
	return new_customer


func get_random_avatar(customer: Customer, path: String ='res://assets/customers/textures/'):
	var avatars : Array = ResourceLoader.list_directory(path)
	customer.avatar = load('%s%s' % [path, avatars.pick_random()])
	return
