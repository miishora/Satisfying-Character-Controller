extends State

func enter_state():
	print ("in idle state")
	
func physics_update(delta: float):
	if state_machine.player_base.velocity.x:
		state_machine.player_base.player_decelerate(delta)
		
	if not state_machine.player_base.is_on_floor():
		state_machine.change_state("fall")
		
func handle_input(event: InputEvent):
	if event.is_action_pressed("jump") and state_machine.player_base.is_on_floor():
		state_machine.change_state("jump")
	if event.is_action_pressed("left") or event.is_action_pressed("right"):
		state_machine.change_state("move")
