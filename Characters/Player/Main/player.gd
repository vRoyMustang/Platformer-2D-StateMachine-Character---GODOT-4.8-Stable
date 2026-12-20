class_name Player
extends CharacterBody2D

var player_sprite: PlayerSprite
var player_input: PlayerInput
var player_physics: PlayerPhysics

#---------------------------------------------------------------------------------------------------


func _physics_process(_delta: float) -> void:
	player_input.update_input()


#---------------------------------------------------------------------------------------------------

func set_facing_direction() -> void:
	if player_input.move_direction == Vector2i.LEFT:
		player_sprite.flip_h = true
	elif player_input.move_direction == Vector2i.RIGHT:
		player_sprite.flip_h = false
