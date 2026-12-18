extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -250.0
var friction = 15
var hard_friction = 300
var soft_friction = 10
var acceleration = 200

var actual_speed = 0

var direction = 0
var direction_no_zero = 0
var direction_movement = 0

var onbarra = false
var pre_grind_direction = 1
var grind_direction = 0
var has_momentum = false

# grind speed
var grind_min_speed = 160.0
var grind_speed = 0

enum state {
	IDLE,
	GRIND,
	JUMP,
	FALL
}

var cur_state = state.IDLE

func _physics_process(delta: float) -> void:
	
	
	
	# catch direction
	direction = Input.get_axis("ui_left", "ui_right")
	
	# catch speed
	actual_speed = abs(velocity.x)
	
	# catch various variables ; grind direction, direction no zero
	if  direction != 0:
		pre_grind_direction = direction
		direction_movement = sign(velocity.x)
		direction_no_zero = direction
	
	

	
	# default movements
	handle_jump(delta)

	# sprite
	handle_sprite(delta)

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	

	match cur_state:
		state.IDLE:
			handle_move(delta)
		state.GRIND:
			handle_grind()
		state.JUMP:
			pass
		state.FALL:
			pass

	move_and_slide()
	
func handle_grind():
	
	print (grind_speed , grind_direction ," grind")
	
	velocity.x = grind_speed * grind_direction
	has_momentum = true
	
	if is_on_wall():
		
		if sign(get_wall_normal().x) != grind_direction:
			grind_direction = sign(get_wall_normal().x)
	
	if not onbarra and is_on_floor():
		grind_speed = 0
		switch_state(state.IDLE)

func handle_move(delta):
	
	has_momentum = false
	
	if direction:
		if actual_speed <= SPEED:
			velocity.x = move_toward(velocity.x, direction * SPEED, acceleration * delta)
		if actual_speed > SPEED:
			if (sign(velocity.x) == sign(direction)):
				velocity.x = move_toward(velocity.x, 0, friction * delta)
			else:
				velocity.x = move_toward(velocity.x, 0, hard_friction * delta)

			pass
	else:
		velocity.x = move_toward(velocity.x, 0, delta * 100)
		
	print(velocity.x)

func handle_jump(delta):
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func handle_sprite(delta):
	
	match direction:
		1.0:
			$AnimatedSprite2D.flip_h = false
		-1.0:
			$AnimatedSprite2D.flip_h = true
	
	if actual_speed > 0 :
		$AnimatedSprite2D.play("run", actual_speed * delta)
	else:
		$AnimatedSprite2D.play("idle")

func switch_state(tostate: state):
	cur_state = tostate

# heredada
func _on_barra_sbarra() -> void:
	onbarra = false

# heredada
func _on_barra_barra() -> void:
	onbarra = true
	
	if not has_momentum:
		grind_direction = pre_grind_direction
		
	if actual_speed <= grind_min_speed:
		grind_speed = grind_min_speed
	else:
		grind_speed = actual_speed * 0.8 + grind_min_speed

	switch_state(state.GRIND)

# heredada de boost
func _on_boost_boost(boost_value: Variant, boost_direction: Variant) -> void:

	if abs(velocity.x) <= SPEED:
		velocity.x = SPEED * boost_direction.x
	
	if grind_speed > 0:
		grind_direction = boost_direction.x
		grind_speed += boost_value
	
	velocity.x += boost_value * boost_direction.x
	

# heredada
func _on_xboost_xboost(value: Variant) -> void:
	
	# REHACER, SIMPLE, MOVERSE EN LA DIRECCION EN LA QUE MIRO, NO EN LA QUE ME MUEVO
	
	
	if actual_speed <= SPEED:
		velocity.x = (SPEED + value) * direction_no_zero 
	else:
		velocity.x = (actual_speed + value) * direction_no_zero




		
	pass # Replace with function body.
