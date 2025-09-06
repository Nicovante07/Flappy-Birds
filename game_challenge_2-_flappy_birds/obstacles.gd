extends CharacterBody2D

signal pointScored

const SPEED = 300.0

func _process(delta: float) -> void:
	
	if position.x < -80:
		print("gone")
		queue_free()
		

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := -1
	if direction:
		velocity.x = direction * SPEED

	move_and_slide()


func _on_score_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		print("Points")
		pointScored.emit()
