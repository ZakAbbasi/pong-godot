class_name PongBall

extends RigidBody2D

var speed: int = 500
var direction := Vector2(1,1)

func _ready() -> void:
	self.add_to_group("ball")
	var rand_seed: int = randi_range(-1, 1)
	
	while rand_seed == 0:
		rand_seed = randi_range(-1,1)
	
	linear_velocity = (direction * rand_seed) * speed


func _on_body_entered(body: Node) -> void:
	if body.is_in_group("cpu"):
		linear_velocity = -direction * speed
		GlobalVariables.increment_player_score()
		EventBus.player_score_updated.emit(GlobalVariables.get_player_score())
		GlobalVariables.reset_game()

	if body.is_in_group("player"):
		linear_velocity = direction * speed
		GlobalVariables.increment_cpu_score()
		EventBus.cpu_score_updated.emit(GlobalVariables.get_cpu_score())
		GlobalVariables.reset_game()


func ball_hit_fx() -> void:
	pass


func ball_trail_fx() -> void:
	pass
