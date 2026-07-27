extends Node

var player_score: int = 0

var cpu_score: int = 0

func get_player_score() -> int:
	return player_score


func get_cpu_score() -> int:
	return cpu_score

func reset_game() -> void:
	get_tree().reload_current_scene.call_deferred()

## First to win 9 points, wins the game
## Works off an emitted signal
func win_game() -> void:
	if player_score == 9:
		return
	
	if cpu_score == 9:
		return


func increment_player_score() -> void:
	player_score += 1
	print("Player Score: ", player_score)


func increment_cpu_score() -> void:
	cpu_score += 1
	print("CPU Score: ", cpu_score)
