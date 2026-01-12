extends Node


const IngredientsKeys : Dictionary[String, Ingredient] = {
	'm': preload('res://assets/burgers/ingredients/beef.tres'),
	'space': preload('res://assets/burgers/ingredients/bun_top.tres'),
	'c': preload('res://assets/burgers/ingredients/cheese.tres'),
	'n': preload('res://assets/burgers/ingredients/onion.tres'),
	'p': preload('res://assets/burgers/ingredients/pickle.tres'),
	'b': preload('res://assets/burgers/ingredients/bacon.tres'),
	'k': preload('res://assets/burgers/ingredients/chicken.tres'),
	'l': preload('res://assets/burgers/ingredients/lettuce.tres'),
	't': preload('res://assets/burgers/ingredients/tomato.tres'),
	'1': preload('res://assets/burgers/ingredients/ketchup.tres'),
	'2': preload('res://assets/burgers/ingredients/bbq_sauce.tres'),
	'3': preload('res://assets/burgers/ingredients/mayo.tres'),
	'4': preload('res://assets/burgers/ingredients/mustard.tres'),
}

const KeyboardIcons : Dictionary[String, Texture2D] = {
	'space': preload('res://assets/ui/icons/keyboard_space.png'),
	'm': preload('res://assets/ui/icons/keyboard_m.png'),
	'c': preload('res://assets/ui/icons/keyboard_c.png'),
	'n': preload('res://assets/ui/icons/keyboard_n.png'),
	'p': preload('res://assets/ui/icons/keyboard_p.png'),
	'b': preload('res://assets/ui/icons/keyboard_b.png'),
	'k': preload('res://assets/ui/icons/keyboard_k.png'),
	'l': preload('res://assets/ui/icons/keyboard_l.png'),
	't': preload('res://assets/ui/icons/keyboard_t.png'),
	'1': preload('res://assets/ui/icons/keyboard_1.png'),
	'2': preload('res://assets/ui/icons/keyboard_2.png'),
	'3': preload('res://assets/ui/icons/keyboard_3.png'),
	'4': preload('res://assets/ui/icons/keyboard_4.png'),
}


func get_key_icon(item: Ingredient) -> Texture2D:
	var key: String = IngredientsKeys.find_key(item)
	return KeyboardIcons.get(key)
