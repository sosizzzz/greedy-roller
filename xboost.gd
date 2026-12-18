extends Area2D

signal xboost(value)
var value = 180

var cd = 2.5
var cd_timer = 0

var active = true


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if not active:
		cd_timer += delta
		if cd_timer > cd:
			active = true
			$AnimatedSprite2D.play("redraw")
			$AnimatedSprite2D.show()
			
			
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		xboost.emit(value)
		$AnimatedSprite2D.play("collected")
		$AudioStreamPlayer2D.play()
		active = false
		cd_timer = 0
		
	pass # Replace with function body.


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "collected":
		$AnimatedSprite2D.hide()
		$CollisionShape2D.disabled = true
	
	if $AnimatedSprite2D.animation == "redraw":
		$CollisionShape2D.disabled = false
		$AnimatedSprite2D.play("idle")

	pass # Replace with function body.
