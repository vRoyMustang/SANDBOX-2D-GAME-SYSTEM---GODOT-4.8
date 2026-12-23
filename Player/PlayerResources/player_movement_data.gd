class_name PlayerMovementData
extends Resource

@export_category("Movement Variables")
@export_range(0.0, 100.0, 1.0, "suffix:px/s") var run_speed: float = 0.0
@export_range(0.0, 100.0, 1.0, "suffix:px/s^2") var ground_acceleration: float = 0.0
@export_range(0.0, 100.0, 1.0, "suffix:px/s^2") var ground_friction: float = 0.0

@export_category("Fall Variables")
@export_range(0.0, 5000.0, 1.0, "suffix:px/s²") var gravity_acceleration: float = 1800.0
@export_range(0.0, 1000.0, 1.0, "suffix:px/s") var max_fall_speed: float = 320.0
@export_range(0.0, 1000.0, 1.0, "suffix:px/s") var fast_max_fall_speed: float = 480.0
@export_range(0.0, 5000.0, 1.0, "suffix:px/s²") var fast_fall_acceleration: float = 600.0
