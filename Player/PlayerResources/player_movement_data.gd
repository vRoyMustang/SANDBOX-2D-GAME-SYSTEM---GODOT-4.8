class_name PlayerMovementData
extends Resource

@export_category("Movement Variables")
@export_range(0.0, 100.0, 1.0, "suffix:px/s") var run_speed: float = 0.0
@export_range(0.0, 2000.0, 1.0, "suffix:px/s^2") var ground_acceleration: float = 0.0
@export_range(0.0, 2000.0, 1.0, "suffix:px/s^2") var ground_friction: float = 0.0
