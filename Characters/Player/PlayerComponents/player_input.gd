class_name PlayerInput
extends Node

# Variables
var horizontal_input: float = 0.0

# Funciones
func update_input() -> void:
	horizontal_input = Input.get_axis("move_left", "move_right")


func jump_pressed() -> void:
	Input.is_action_just_pressed("jump")
