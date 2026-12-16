extends Area2D

signal collected(value)

var value = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	


func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		
		$AnimatedSprite2D.play("collected")
		$AudioStreamPlayer2D.play()
		collected.emit(value)


func _on_animated_sprite_2d_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "collected":
		queue_free()
	pass # Replace with function body.
