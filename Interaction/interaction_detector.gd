class_name InteractionDetector
extends Area2D

## Variables ---------------------------------------------------------------------------------------

@onready var player: Player = owner as Player 

#---------------------------------------------------------------------------------------------------

## Funciones ---------------------------------------------------------------------------------------
func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_released("interact"): return
	
	var hovered_interactuable: Interactable = get_hovered_interactuable()
	
	if hovered_interactuable == null: return
	
	hovered_interactuable.interact(player)


func get_hovered_interactuable() -> Interactable:
	var candidates: Array[Area2D] = get_overlapping_areas()
	var mouse_position: Vector2 = get_global_mouse_position()
	var query := PhysicsPointQueryParameters2D.new()
	var selected: Interactable = null
	var closest_distance: float = INF
	
	if candidates.is_empty(): return
	
	query.position = mouse_position
	query.collision_mask = 2 # NUMERO IMAGINARIO: LOS OBJETOS ESTAN EN COLLISION MASK NUMERO 2
	query.collide_with_areas = true
	query.collide_with_bodies = false
	
	var hits: Array[Dictionary] = get_world_2d().direct_space_state.intersect_point(query, 32)
	
	for hit in hits:
		var interactuable: Interactable = hit.collider 
		
		if interactuable == null: return
		
		if not candidates.has(interactuable): continue
		
		var distance: float = mouse_position.distance_squared_to(interactuable.global_position)
		
		if distance < closest_distance:
			closest_distance = distance
			selected = interactuable
	
	return selected















	#
