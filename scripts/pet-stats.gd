extends Node

enum FunState {EXCITED, NORMAL, BORED, DEPRESSED}
enum SleepState {WELL_RESTED, AWAKE, SLEEPY, TIRED, SLEEP_DEPRIVED}
enum DirtyState {CLEAN, A_BIT_DIRTY, DIRTY, REALLY_DIRTY, DISGUSTING}
enum HungerState {OVERSTUFFED, WELL_NOURISHED, NOURISHED, HUNGRY, FAMISHED, STARVING}
enum SicknessState {HEALTHY, SICK, DEATHLY_SICK}

@export var fun: int = 100
@export var sleep: int = 100
@export var hunger: int = 100
@export var health: int = 100
@export var cleanlyness: int = 100

var funStateValues: Dictionary[FunState, int] = {
	FunState.EXCITED: 90,
	FunState.NORMAL: 60,
	FunState.BORED: 30,
	FunState.DEPRESSED: 0,
}

var sleepStateValues: Dictionary[SleepState, int] = {
	SleepState.WELL_RESTED: 90,
	SleepState.AWAKE: 60,
	SleepState.SLEEPY: 30,
	SleepState.TIRED: 10,
	SleepState.SLEEP_DEPRIVED: 0,
}

var dirtyStateValues: Dictionary[DirtyState, int] = {
	DirtyState.CLEAN: 90,
	DirtyState.A_BIT_DIRTY: 70,
	DirtyState.DIRTY: 50,
	DirtyState.REALLY_DIRTY: 20,
	DirtyState.DISGUSTING: 0,
}

var hungerStateValues: Dictionary[HungerState, int] = {
	HungerState.OVERSTUFFED: 95,
	HungerState.WELL_NOURISHED: 80,
	HungerState.NOURISHED: 60,
	HungerState.HUNGRY: 30,
	HungerState.FAMISHED: 10,
	HungerState.STARVING: 0,
}

var funState: FunState
var sleepState: SleepState
var dirtyState: DirtyState
var hungerState: HungerState
var sicknessState: SicknessState = SicknessState.HEALTHY

signal funChanged(to: int)
signal sleepChanged(to: int)
signal hungerChanged(to: int)
signal healthChanged(to: int)
signal cleanlynessChanged(to: int)

signal funStateChanged(to: FunState)
signal sleepStateChanged(to: SleepState)
signal dirtyStateChanged(to: DirtyState)
signal hungerStateChanged(to: HungerState)
signal sicknessStateChanged(to: SicknessState)

func _ready() -> void:
	setFunState()
	setSleepState()
	setHungerState()
	setDirtyState()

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

func getfunState() -> FunState:
	return funState

func getSleepState() -> SleepState:
	return sleepState

func getDirtyState() -> DirtyState:
	return dirtyState

func getHungerState() -> HungerState:
	return hungerState

func getSicknessState() -> SicknessState:
	return sicknessState

func setFun(to: int) -> void:
	fun = clamp(to, 0, 100)
	setFunState()
	funChanged.emit(fun)

func setSleep(to: int) -> void:
	sleep = clamp(to, 0, 100)
	setSleepState()
	sleepChanged.emit(sleep)

func setHunger(to: int) -> void:
	hunger = clamp(to, 0, 100)
	setHungerState()
	hungerChanged.emit(hunger)

func setHealth(to: int) -> void:
	health = clamp(to, 0, 100)
	healthChanged.emit(health)

func setCleanlyness(to: int) -> void:
	cleanlyness = clamp(to, 0, 100)
	setDirtyState()
	cleanlynessChanged.emit(cleanlyness)

func getHigherEqualIndex(ranges: Array[int], value: int) -> int:
	for i in ranges.size():
		if value >= ranges[i]:
			return i
	return 0

func setFunState():
	var enumVal = getHigherEqualIndex(funStateValues.values(), fun)
	funState = FunState[FunState.keys()[enumVal]]
	funStateChanged.emit(funState)

func setSleepState():
	var enumVal = getHigherEqualIndex(sleepStateValues.values(), sleep)
	sleepState = SleepState[SleepState.keys()[enumVal]]
	sleepStateChanged.emit(sleepState)

func setDirtyState():
	print("Dirty State Change")
	var enumVal = getHigherEqualIndex(dirtyStateValues.values(), cleanlyness)
	dirtyState = DirtyState[DirtyState.keys()[enumVal]]
	dirtyStateChanged.emit(dirtyState)

func setHungerState():
	var enumVal = getHigherEqualIndex(hungerStateValues.values(), hunger)
	hungerState = HungerState[HungerState.keys()[enumVal]]
	hungerStateChanged.emit(hungerState)
