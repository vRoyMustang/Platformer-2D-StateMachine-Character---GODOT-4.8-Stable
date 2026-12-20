class_name PlayerInput
extends Node

# Variables
var move_direction: Vector2i = Vector2.ZERO
var facing_direction: Vector2i = Vector2.RIGHT


# CONST
const CONTROLLER_DEAD_ZONE := 5.0


# Funciones
func update_input() -> void:
	move_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down", CONTROLLER_DEAD_ZONE)
