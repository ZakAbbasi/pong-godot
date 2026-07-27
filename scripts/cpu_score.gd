extends Control

@onready var label = $Label

func _ready() -> void:
	label.text = str(GlobalVariables.cpu_score)
	EventBus.cpu_score_updated.connect(change_label)


func change_label(new_score: int) -> void:
	label.text = str(new_score)
