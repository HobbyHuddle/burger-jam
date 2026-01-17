class_name LevelGenerator extends Node

var all_burgers : Array[Burger]
var all_ingredients : Array[Ingredient]
var all_customers : Array[Customer]


func load_game_resources(path: String) -> Array[Resource]:
	var results : Array
	var files = ResourceLoader.list_directory(path)
	for file in files:
		if file.ends_with('.tres'):
			var file_path = '%s/%s' % [path, file]
			results.append(load(file_path))
	return results


func create_level(menu: Array[Burger], ingredients: Array[Ingredient], customers: Array[Customer]) -> Level:
	var new_level : Level = Level.new()
	new_level
	
	return new_level


func find_burgers(ingredients: Array[Ingredient]) -> Array[Burger]:
	return []


func add_ingredients(count: int) -> Array[Ingredient]:
	return []
