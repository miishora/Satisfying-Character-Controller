extends State

func enter_state():
	state_machine.player_base.handle_jump()
	#state_machine.player_base.can_coyote_jump = false
func physics_update(delta: float):
	state_machine.player_base.make_jump_variable_height()
	state_machine.player_base.apply_gravity(delta)
	state_machine.player_base.player_movement(delta)
	
	
		
	if state_machine.player_base.velocity.y > 0:
		
		state_machine.change_state("fall")
	
			
