extends State

func physics_update(delta: float):
	state_machine.player_base.apply_gravity(delta)
	state_machine.player_base.player_movement(delta)
	state_machine.player_base.buffer_jump(delta)
	var direction := Input.get_axis("left", "right")
	
	
	if state_machine.player_base.try_coyote_jump():
		state_machine.change_state("jump")
		
	
	if state_machine.player_base.is_on_floor() and direction:
		state_machine.change_state("move")
	if state_machine.player_base.is_on_floor() and not direction:
		state_machine.change_state("idle")
	if state_machine.player_base.velocity.y < 0:
		state_machine.change_state("jump")
