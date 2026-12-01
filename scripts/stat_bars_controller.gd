class_name StatBarsController
extends CanvasLayer

@export var hungerBar: ProgressBar
@export var healthBar: ProgressBar
@export var cleanlynessBar: ProgressBar
@export var funBar: ProgressBar
@export var sleepBar: ProgressBar

func _ready() -> void:
	PetStats.funChanged.connect(onFunChanged)
	PetStats.sleepChanged.connect(onSleepChanged)
	PetStats.hungerChanged.connect(onHungerChanged)
	PetStats.healthChanged.connect(onHealthChanged)
	PetStats.cleanlynessChanged.connect(onCleanlynessChanged)

func onFunChanged(to: int) -> void:
	funBar.value = to

func onSleepChanged(to: int) -> void:
	sleepBar.value = to

func onHungerChanged(to: int) -> void:
	hungerBar.value = to

func onHealthChanged(to: int) -> void:
	healthBar.value = to

func onCleanlynessChanged(to: int) -> void:
	cleanlynessBar.value = to


func _on_hunger_debug_add_button_down() -> void:
	PetStats.setHunger(PetStats.getHunger() + 10)

func _on_hunger_debug_sub_button_down() -> void:
	PetStats.setHunger(PetStats.getHunger() - 10)

func _on_health_debug_add_button_down() -> void:
	PetStats.setHealth(PetStats.getHealth() + 10)

func _on_health_debug_sub_button_down() -> void:
	PetStats.setHealth(PetStats.getHealth() - 10)

func _on_cleanlyness_debug_add_button_down() -> void:
	PetStats.setCleanlyness(PetStats.getCleanlyness() + 10)

func _on_cleanlyness_debug_sub_button_down() -> void:
	PetStats.setCleanlyness(PetStats.getCleanlyness() - 10)

func _on_fun_debug_add_button_down() -> void:
	PetStats.setFun(PetStats.getFun() + 10)

func _on_fun_debug_sub_button_down() -> void:
	PetStats.setFun(PetStats.getFun() - 10)

func _on_sleep_debug_add_button_down() -> void:
	PetStats.setSleep(PetStats.getSleep() + 10)

func _on_sleep_debug_sub_button_down() -> void:
	PetStats.setSleep(PetStats.getSleep() - 10)
