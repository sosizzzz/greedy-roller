extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -250.0

var actual_speed = 0

var direction = 0
var direction_no_zero = 0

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
	
	# catch grind direction & direction no zero
	if  direction != 0:
		pre_grind_direction = direction
		direction_no_zero = direction
	

	
	# default movements
	handle_jump(delta)

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# ver velocidad
	actual_speed = velocity.length()
	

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
	
	if grind_speed < SPEED:
		grind_speed = SPEED
	
	if grind_speed < grind_min_speed:
		grind_speed = grind_min_speed
	

	
	velocity.x = grind_speed * grind_direction
	has_momentum = true
	
	
	
	# REFACTORIZAR, FUNCIONA MAL
	if is_on_wall():
		grind_direction *= -1
	
	if not onbarra and is_on_floor():
		grind_speed = 0
		switch_state(state.IDLE)

func handle_move(delta):
	has_momentum = false
	
	if direction and velocity.x <= SPEED:
		velocity.x = move_toward(velocity.x, direction * SPEED, delta * 200)
	else:
		velocity.x = move_toward(velocity.x, 0, delta * 70)

func handle_jump(delta):
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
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

	switch_state(state.GRIND)

# heredada
func _on_boost_boost(boost_value: Variant, boost_direction: Variant) -> void:
	
	pre_grind_direction = boost_direction.x

	
	if (velocity.x * transform.x * boost_direction.x) < Vector2(0,0):
		velocity = boost_value * boost_direction
	else:
		velocity += boost_value * boost_direction
	
	pass # Replace with function body.

# heredada
func _on_xboost_xboost(value: Variant) -> void:
	if velocity.x < SPEED:
		velocity.x = value * direction_no_zero
	else:
		velocity.x += value * direction_no_zero
	pass # Replace with function body.
