extends State

@export var move_state : State
@export var fall_state : State
@export var jump_state : State
@export var player_base : PlayerBase


func enter_state() -> void:
	pass
	
func update(_delta : float) -> void:
	var horizontal_input := Input.get_axis("left", "right") 
	var direction = Vector2(horizontal_input, 0)
	
	
	if direction != Vector2.ZERO:
		switch_state.emit(move_state)
	if not player_base.is_on_floor():
		switch_state.emit(fall_state)
	if Input.is_action_just_pressed("jump"):
		switch_state.emit (jump_state)
