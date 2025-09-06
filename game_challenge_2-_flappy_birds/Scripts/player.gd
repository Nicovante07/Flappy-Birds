extends CharacterBody2D

signal death

enum state {ALIVE, DEAD}

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -250.0
var playerState
var max_angle = -0.35
var min_angle = 0.35
var angle = 25
var angle_up = 50

func _ready() -> void:
	animated_sprite_2d.play("alive")
	playerState = state.ALIVE
	print(playerState)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Handle jump.
	if Input.is_action_just_pressed("jump") and playerState == state.ALIVE:
		velocity.y = JUMP_VELOCITY
		if rotation >= max_angle:
			rotation += angle_up
			
	if velocity.y > 0:
		if rotation <= min_angle:
			rotation -= angle
		

	move_and_slide()

func playerDeath():
	playerState = state.DEAD
	animated_sprite_2d.play("dead")
	print("You died")
	death.emit()


func _on_sky_box_body_entered(_body: Node2D) -> void:
	playerDeath()


func _on_ground_box_body_entered(_body: Node2D) -> void:
	playerDeath()


func _on_collision_body_entered(body: Node2D) -> void:
	if body.is_in_group("Obstacle"):
		playerDeath()
	elif body.is_in_group("Pointarea"):
		print("Points")
		


func _on_main_game_started() -> void:
	playerState = state.ALIVE
	animated_sprite_2d.play("alive")
