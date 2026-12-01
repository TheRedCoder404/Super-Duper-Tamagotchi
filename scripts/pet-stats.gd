extends Node

@export var fun: int = 100
@export var sleep: int = 100
@export var hunger: int = 100
@export var health: int = 100
@export var cleanlyness: int = 100

signal funChanged(to: int)
signal sleepChanged(to: int)
signal hungerChanged(to: int)
signal healthChanged(to: int)
signal cleanlynessChanged(to: int)

func getFun() -> int:
	return fun

func getSleep() -> int:
	return sleep

func getHunger() -> int:
	return hunger

func getHealth() -> int:
	return health

func getCleanlyness() -> int:
	return cleanlyness

func setFun(to: int) -> void:
	fun = clamp(to, 0, 100)
	funChanged.emit(fun)

func setSleep(to: int) -> void:
	sleep = clamp(to, 0, 100)
	sleepChanged.emit(sleep)

func setHunger(to: int) -> void:
	hunger = clamp(to, 0, 100)
	hungerChanged.emit(hunger)

func setHealth(to: int) -> void:
	health = clamp(to, 0, 100)
	healthChanged.emit(health)

func setCleanlyness(to: int) -> void:
	cleanlyness = clamp(to, 0, 100)
	cleanlynessChanged.emit(cleanlyness)
