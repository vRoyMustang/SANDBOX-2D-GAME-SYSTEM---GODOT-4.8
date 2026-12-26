class_name InteractionDetector
extends Area2D

## Variables ---------------------------------------------------------------------------------------

@onready var player: Player = owner as Player 

#---------------------------------------------------------------------------------------------------

## Funciones ---------------------------------------------------------------------------------------
func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"): return
	
	var hovered_interactuable: Interactable = get_hovered_interactuable()
	
	if hovered_interactuable == null: return
	
	hovered_interactuable.interact(player)


func get_hovered_interactuable() -> Interactable:
	# MOUSE POSITION - SETUP
	var mouse_position: Vector2 = get_global_mouse_position()
	
	
	# QUERY SETUP
	var query: PhysicsPointQueryParameters2D = PhysicsPointQueryParameters2D.new()
	query.position = mouse_position
	query.collision_mask = collision_mask
	query.collide_with_areas = true
	query.collide_with_bodies = false
	
	
	# INTERACTABLES SETUP - GET_WORLD_2D()
	var hits: Array[Dictionary] = get_world_2d().direct_space_state.intersect_point(query)
	var selected: Interactable = null
	var closest_distance: float = INF
	
	
	
	for hit: Dictionary in hits:
		var interactuable: Interactable = hit["collider"] as Interactable
		
		if interactuable == null or not overlaps_area(interactuable): continue
		
		var distance: float = mouse_position.distance_squared_to(interactuable.global_position)
		
		if distance < closest_distance:
			closest_distance = distance
			selected = interactuable
	
	return selected















	#
