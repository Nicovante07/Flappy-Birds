extends Node2D

signal game_started

@onready var obstacle_spawn_timer: Timer = $ObstacleSpawnTimer
@onready var score_label: Label = $Control/scoreLabel
@export var obstacle_scene : PackedScene
@onready var player: CharacterBody2D = $Player

var score := 0
var obstacle
var playing = false

func start_game():
	playing = true
	game_started.emit()
	obstacle_spawn_timer.start()
	player.position = Vector2(284, 132)
	player.velocity = Vector2.ZERO
	score = 0
	score_label.text = str(score)
	for obstacle in $Obstacles.get_children():
		obstacle.queue_free()

func _ready() -> void:
	score = 0
	score_label.text = str(score)
	obstacle_spawn_timer.stop()
	get_tree().paused = true

func _on_obstacle_scored() -> void:
	score += 1
	score_label.text = str(score)


func _on_obstacle_spawn_timer_timeout() -> void:
	obstacle = obstacle_scene.instantiate()
	obstacle.position = Vector2(1240, randi_range(200, 440))
	
	obstacle.connect("pointScored", Callable(self, "_on_obstacle_scored"))
	
	$Obstacles.add_child(obstacle)


func _on_button_pressed() -> void:
	get_tree().paused = false
	$StartMenu.hide()
	start_game()


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_player_death() -> void:
	get_tree().paused = true
	$GameOver.show()


func _on_retry_pressed() -> void:
	get_tree().paused = false
	$GameOver.hide()
	start_game()
