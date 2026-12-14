class_name Pet
extends "res://scripts/pet_movement.gd"

@export_range(0.0, 25.0, 0.1) var testMultiplier: float = 1.0
@export_range(0.0, 16.0, 0.001) var hungerReduction: float = 1.0
@export_range(0.0, 16.0, 0.001) var sleepReduction: float = 1.0
@export_range(0.0, 16.0, 0.001) var cleanlynessReduction: float = 1.0
@export_range(0.0, 16.0, 0.001) var funReduction: float = 1.0


func _on_stat_timer_timeout() -> void:
	PetStats.reduceHunger(hungerReduction * testMultiplier)
	PetStats.reduceSleep(sleepReduction * testMultiplier)
	PetStats.reduceCleanlyness(cleanlynessReduction * testMultiplier)
	PetStats.reduceFun(funReduction * testMultiplier)
	PetStats.updateStats()
