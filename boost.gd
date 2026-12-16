extends Area2D
signal boost(value, direction)

var boost_value = 150
var boost_direction = 0

var active = true

var cd = 4
var cd_timer = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	boost_direction = transform.x
	
	if not active:
		cd_timer += delta
		if cd_timer > cd:
			active = true
			$AnimatedSprite2D.play("idle")
			$AnimatedSprite2D.show()
			$CollisionShape2D.disabled = false
			
	
	
	
	pass


func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		boost.emit(boost_value, boost_direction)
		$AnimatedSprite2D.play("collected")
		$AudioStreamPlayer2D.play()
		active = false
		cd_timer = 0

	pass # Replace with function body.


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "collected":
		$AnimatedSprite2D.hide()
		$CollisionShape2D.disabled = true
		
		pass
	pass # Replace with function body.
