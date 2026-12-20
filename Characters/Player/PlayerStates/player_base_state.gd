class_name PlayerBaseState
extends StateBase

var player_node: Player:
	get:
		return controlled_node  as Player

func apply_gravity(_delta: float) -> void:
	pass
