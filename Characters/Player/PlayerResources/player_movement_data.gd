class_name PlayerMovementData
extends Resource

@export_category("Movement Variables")
@export_range(0.0, 100.0, 1.0, "Velocidad") var run_speed: float = 0.0
@export_range(0.0, 100.0, 1.0, "Aceleracion") var ground_acceleration: float = 0.0
@export_range(0.0, 100.0, 1.0, "Friccion en el suelo") var ground_fiction: float = 0.0
@export_range(0.0, 100.0, 0.1, "Gravedad px/s") var gravity: float = 9.8
