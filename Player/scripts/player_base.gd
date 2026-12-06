class_name player
extends CharacterBody2D

@export_category("Player Movement")
@export var player_speed := 300
@export var player_time_to_max_speed := 0.23
@export var player_time_to_min_speed := 0.2
@export var previous_direction := Vector2i.ZERO

@export_category("player jumping")
@export var gravity_multiplier: float = 2
@export var max_jump_height: float = 300
var can_buffer_jump:bool = false
var is_buffer_jumping : bool =false

@onready var strafe_timer: Timer = $strafeTimer
var jump_buffer_wait_timer: float = 0.23
var current_jump_buffer_time: float

@onready var body: MeshInstance2D = $body


#region HORIZONTAL MOVEMENT 
func player_movement(delta: float):
	var direction := Input.get_axis("left", "right")
	var acceleration: float = player_speed / player_time_to_max_speed
	
	if signf(direction) != signf(velocity.x) and direction and velocity.x:
		velocity.x *= 0.5
	
	if direction != 0:
		body.scale.x = abs(body.scale.x) * signf(direction)
	
		
	
	var target_velocity := move_toward(velocity.x, player_speed * direction, acceleration * delta) 
	
	
	velocity.x = target_velocity
	
func player_decelerate (delta: float):
	var acceleration: float = player_speed / player_time_to_min_speed
	#print(acceleration)
	var target_velocity := move_toward(velocity.x, 0, acceleration * delta) 
	
	velocity.x = target_velocity
	
	#print (velocity.x)
	
func try_player_strafe () -> bool:
	strafe_timer.start()
	await strafe_timer.timeout
	if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
		
		return true
	return false
#endregion

#region Y MOVEMENT

func apply_gravity(_delta):
	velocity += get_gravity() * _delta * gravity_multiplier


func handle_jump():
	
	var target_height := sqrt(max_jump_height * gravity_multiplier * get_gravity().y * 2)
	current_jump_buffer_time = current_jump_buffer_time
	is_buffer_jumping = false
	#print (target_height)
	velocity.y = -target_height
		
func make_jump_variable_height():
	if not Input.is_action_pressed("jump"):
		velocity.y *= 0.87

func buffer_jump(delta: float):
	if not can_buffer_jump:
		current_jump_buffer_time -= delta
		if current_jump_buffer_time <= 0:
			can_buffer_jump = true
		print (current_jump_buffer_time)
	else:
		if Input.is_action_just_pressed("jump"):
			is_buffer_jumping = true
			
		if is_on_floor() and is_buffer_jumping and Input.is_action_pressed("jump"):
			can_buffer_jump = false
			current_jump_buffer_time = current_jump_buffer_time
			is_buffer_jumping = false
			velocity.y = -0.01 #so that the jump state happens
			
			print("BUFFER JUMP")
			
#endregion

#region PHYSICS PROCESS
func _physics_process(delta: float) -> void:
	move_and_slide()
#endregion
