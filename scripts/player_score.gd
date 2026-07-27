extends Control

@onready var label = $Label

func _ready() -> void:
	label.text = str(GlobalVariables.player_score)
	EventBus.player_score_updated.connect(change_label)


func change_label(new_score: int) -> void:
	label.text = str(new_score)
