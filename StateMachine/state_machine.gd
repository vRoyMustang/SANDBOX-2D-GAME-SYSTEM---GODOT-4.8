class_name StateMachine  # StateMachine generica
extends Node

signal state_changed (previous_state_name: StringName, new_state_name : StringName)

@export var default_state: StateBase

var controlled_node: Node         
var current_state: StateBase     
var states: Dictionary[StringName, StateBase] = {}       


#---------------------------------------------------------------------------------------------------

#region - SETUP STATEMACHINE
func _ready() -> void:
	controlled_node = owner if owner != null else get_parent()
	
	if default_state == null:
		push_error("%s: SETEAR UN STATE POR DEFECTO EN EL INSPECTOR ANTES DE INICIAR" % name)
		return
	
	if default_state.get_parent() != self:
		push_error("DEFAULT_STATE NO ES HIJO DE LA MAQUINA")
		return
	
	
	_register_states()
	
	
	if not controlled_node.is_node_ready(): # ESPERAMOS QUE EL NODO CONTROLADOR ESTE LISTO ANTES DE INICIAR
		await controlled_node.ready
	
	
	_start_default_state()



func _register_states() -> void: # Damos acceso a los estados hijos al nodo controlado y s la maquina
	for child in get_children():
		if child is StateBase:
			states[child.name] = child
			child.controlled_node = controlled_node
			child.state_machine = self


func _start_default_state() -> void:
	current_state = default_state
	current_state.enter()
#endregion - SETUP STATEMACHINE

#---------------------------------------------------------------------------------------------------

#region - METODOS DE ESTADO
func _process(delta: float) -> void:
	if current_state:
		current_state.on_process(delta)


func _physics_process(delta: float) -> void:
	if current_state:
		current_state.on_physics_process(delta)


# unhandled: si hay un inventario/menu abierto que consuma el input, el estado no lo recibe
func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.on_unhandled_input(event)


## Uso: state_machine.change_to(PlayerStates.MoveState)
func change_to(new_state: StringName) -> void:	
	if !states.has(new_state):
		push_error("ESTADO ", new_state ," NO ENCONTRADO REVISAR HIJOS DEL STATEMACHINE")
		return
	
	var next_state: StateBase = states[new_state]
	
	if next_state == current_state:
		return
	
	if current_state == null:
		push_error("SETEAR UN ESTADO NUEVO EN LA FUNCION StateMachine.ChangeTo PARA CAMBIAR DE ESTADO")
		return
	
	state_changed.emit(current_state.name, next_state.name)
	
	current_state.exit()
	current_state = next_state
	current_state.enter()
#endregion - METODOS DE ESTADO
