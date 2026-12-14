class_name DeathScreen
extends CanvasLayer

func _ready() -> void:
	PetStats.petDied.connect(onDeath)
	visible = false


func onDeath():
	visible = true


func _on_restart_button_button_down() -> void:
	get_tree().paused = false
	PetStats.setDef
	get_tree().reload_current_scene()


func _on_quit_button_button_down() -> void:
	get_tree().quit()
