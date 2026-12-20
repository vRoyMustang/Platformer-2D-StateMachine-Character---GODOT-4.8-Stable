class_name Player
extends CharacterBody2D


## Onready Variables
@onready var player_sprite: PlayerSprite = %PlayerSprite
@onready var player_input: PlayerInput = %PlayerInput


# Export Variables
@export var movement_data: PlayerMovementData


#---------------------------------------------------------------------------------------------------


func _physics_process(_delta: float) -> void:
	player_input.update_input()


#---------------------------------------------------------------------------------------------------


func set_facing_direction() -> void:
	if player_input.horizontal_input >= 0:
		player_sprite.flip_h = false
	elif player_input.horizontal_input <= 0:
		player_sprite.flip_h = true
