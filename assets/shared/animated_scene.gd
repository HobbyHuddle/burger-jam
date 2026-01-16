class_name AnimatedScene extends Node2D

@export var animator : AnimationPlayer


func _on_tree_entered():
	animator.play('fade_from_black')
	await animator.animation_finished


func _on_tree_exiting():
	animator.play('fade_to_black')
	await animator.animation_finished
