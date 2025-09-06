extends Area2D

var speed = 100 # Pixels per second

func _physics_process(delta):
	# Move the Area2D
	position -= Vector2(2, 0) * speed * delta
