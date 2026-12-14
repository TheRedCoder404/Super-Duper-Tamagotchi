class_name DeathScreen
extends CanvasLayer

func _ready() -> void:
	PetStats.petDied.connect(onDeath)

func onDeath():
	visible = true

func allReady():
	pass

func _on_restart_button_button_down() -> void:
	get_tree().paused = false
	PetStats.setDefaultStats()
	SavesData.saveData()
	get_tree().reload_current_scene()


func _on_quit_button_button_down() -> void:
	SavesData.removeData()
	get_tree().quit()


func _on_level_all_ready() -> void:
	visible = PetStats.getHealth() == 0
