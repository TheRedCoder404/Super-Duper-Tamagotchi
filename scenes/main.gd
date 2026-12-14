class_name MainLevel
extends Node

signal allReady()

func _ready() -> void:
	allReady.emit()

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			SavesData.saveData()
			get_tree().quit()
