extends Resource
class_name Item

@export var id: String = ""
@export var display_name: String = "New Item"
@export var icon: Texture2D
@export var use_effect: PackedScene

@export_group("Stat Changes")
@export_range(-100, 100) var hunger_change: int = 0
@export_range(-100, 100) var health_change: int = 0
@export_range(-100, 100) var cleanliness_change: int = 0
@export_range(-100, 100) var fun_change: int = 0
@export_range(-100, 100) var sleep_change: int = 0

func apply_to_pet() -> void:
	if hunger_change != 0:
		PetStats.setHunger(PetStats.getHunger() + hunger_change)
	if health_change != 0:
		PetStats.setHealth(PetStats.getHealth() + health_change)
	if cleanliness_change != 0:
		PetStats.setCleanlyness(PetStats.getCleanlyness() + cleanliness_change)
	if fun_change != 0:
		PetStats.setFun(PetStats.getFun() + fun_change)
	if sleep_change != 0:
		PetStats.setSleep(PetStats.getSleep() + sleep_change)

# ToyItem changes this to false, so toys stay in the level.
func is_consumed_on_use() -> bool:
	return true
