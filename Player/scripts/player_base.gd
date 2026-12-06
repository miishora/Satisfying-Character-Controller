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

@onready var strafe_timer: Timer = $strafeTimer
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
	#print (target_height)
	velocity.y = -target_height
		
func make_jump_variable_height():
	if not Input.is_action_pressed("jump"):
		velocity.y *= 0.87

#endregion

#region PHYSICS PROCESS
func _physics_process(delta: float) -> void:
	move_and_slide()
#endregion
