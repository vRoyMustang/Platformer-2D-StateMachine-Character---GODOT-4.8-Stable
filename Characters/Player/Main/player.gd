class_name Player
extends CharacterBody2D


## Onready Variables
@onready var locomotion_state_machine: StateMachine = %LocomationMachine
@onready var player_sprite: PlayerSprite = %PlayerSprite
@onready var player_input: PlayerInput = %PlayerInput
@onready var player_timer: Timer = %Timer


# Export Variables
@export var movement_data: PlayerMovementData


#---------------------------------------------------------------------------------------------------


func _ready() -> void:
	if !movement_data:
		push_error("ASIGNAR TRES MOVEMENT_DATA EN EL INSPECTOR DEL PLAYER")
		return


func _physics_process(_delta: float) -> void:
	player_input.update_input()
	locomotion_state_machine._physics_process(_delta)
	move_and_slide()


#---------------------------------------------------------------------------------------------------


func set_facing_direction() -> void:
	if player_input.horizontal_input > 0:
		player_sprite.flip_h = false
	elif player_input.horizontal_input < 0:
		player_sprite.flip_h = true
