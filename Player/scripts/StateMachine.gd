class_name StateMachine
extends Node

var states: Dictionary
var player_base: player
var current_state : State:
	set(new_value):
		previous_state = current_state
		current_state = new_value
		#print (current_state)
var previous_state : State

func _ready() -> void:
	player_base = get_parent()
	for child: State in get_children():
		states.set(child.name.to_lower(), child)
		child.state_machine = self
	change_state("fall")
	
func _input(event: InputEvent) -> void:
	current_state.handle_input(event)

func _process(delta: float) -> void:
	current_state.update(delta)

func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)

func change_state(next_state: String):
	if current_state:
		current_state.exit_state()
		
	current_state = states.get(next_state.to_lower())
	
	if current_state:
		current_state.enter_state()
	
