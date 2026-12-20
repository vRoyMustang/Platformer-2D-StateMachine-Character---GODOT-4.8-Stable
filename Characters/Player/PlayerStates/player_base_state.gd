class_name PlayerBaseState
extends StateBase

var player_node: Player:
	get:
		return controlled_node  as Player

func apply_gravity(delta: float) -> void:
	var gravity_acceleration: float = player_node.get_gravity().y
	
	player_node.velocity.y += gravity_acceleration * delta
	player_node.velocity.y = minf(player_node.velocity.y, player_node.movement_data.max_fall_speed)
