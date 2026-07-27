## TODO --> PADDLE SHOULD BE STATIONARY AFTER RELEASE
class_name PlayerPaddle 

extends CharacterBody2D

var speed: int = 500
var input_direction: Vector2

func _ready() -> void:
	self.add_to_group("player_paddle")


func _process(_delta: float) -> void:
	movement()
	move_and_slide()

func movement() -> void:
	if Input.is_action_pressed("up"):
		input_direction = Vector2.UP
		velocity = speed * input_direction
	
	elif Input.is_action_pressed("down"):
		input_direction = Vector2.DOWN
		velocity = speed * input_direction
