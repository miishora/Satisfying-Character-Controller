extends State

func physics_update(delta: float):
	state_machine.player_base.player_movement(delta)

func update(delta: float):
	
	if not state_machine.player_base.is_on_floor():
		state_machine.player_base.start_coyote_timer()

		state_machine.change_state("fall")
		
		
	if Input.is_action_just_released("left") or Input.is_action_just_released("right"):
		if not await state_machine.player_base.try_player_strafe():
			#print ("idle now ")
			state_machine.change_state("idle")
	
	
		
func handle_input(event: InputEvent):
	if event.is_action_pressed("jump") and state_machine.player_base.is_on_floor():
		state_machine.change_state("jump")
