extends Node

enum FunState {EXCITED, NORMAL, BORED, DEPRESSED}
enum SleepState {WELL_RESTED, AWAKE, SLEEPY, TIRED, SLEEP_DEPRIVED}
enum DirtyState {CLEAN, A_BIT_DIRTY, DIRTY, REALLY_DIRTY, DISGUSTING}
enum HungerState {OVERSTUFFED, WELL_NOURISHED, NOURISHED, HUNGRY, FAMISHED, STARVING}
enum SicknessState {HEALTHY, SICK, DEATHLY_SICK}
enum HealthState {ALIVE, HURT, INJURED, SEVERELY_INJURED, DEAD}

var fun: float = 80
var sleep: float = 80
var hunger: float = 80
var health: float = 80
var cleanlyness: float = 80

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

var healthStateValues: Dictionary[HealthState, int] = {
	HealthState.ALIVE: 90,
	HealthState.HURT: 80,
	HealthState.INJURED:60,
	HealthState.SEVERELY_INJURED:1,
	HealthState.DEAD: 0
}

var funState: FunState
var sleepState: SleepState
var dirtyState: DirtyState
var hungerState: HungerState
var healthState: HealthState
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
signal healthStateChanged(to: HungerState)
signal sicknessStateChanged(to: SicknessState)
signal petDied()

func _ready() -> void:
	if SavesData.hasData():
		var data = SavesData.loadData()
		
		print("Loading: Health: ", data.healthStat)
		setFun(data.funStat)
		setSleep(data.sleepStat)
		setHunger(data.hungerStat)
		setHealth(data.healthStat)
		setCleanlyness(data.cleanlynessStat)
		
		setSicknessState(data.sicknessState)
	
	else :
		setFunState()
		setSleepState()
		setHungerState()
		setHealthState()
		setDirtyState()

func getFun() -> float:
	return fun

func getSleep() -> float:
	return sleep

func getHunger() -> float:
	return hunger

func getHealth() -> float:
	return health

func getCleanlyness() -> float:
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

func reduceHunger(amount: float) -> void:
	setHunger(hunger - amount)

func reduceSleep(amount: float) -> void:
	setSleep(sleep - amount)

func reduceCleanlyness(amount: float) -> void:
	setCleanlyness(cleanlyness - amount)

func reduceFun(amount: float) -> void:
	setFun(fun - amount)

func reduceHealth(amount: float) -> void:
	setHealth(health - amount)

func raiseHealth(amount: float) -> void:
	setHealth(health + amount)

func updateStats() -> void:
	updateOnHungerStat()
	updateSicknessState()
	updateOnSicknessStat()

func updateOnHungerStat() -> void:
	match hungerState:
		HungerState.OVERSTUFFED:
			raiseHealth(0.75)
			reduceSleep(0.5)
		
		HungerState.WELL_NOURISHED:
			raiseHealth(0.25)
		
		HungerState.HUNGRY:
			reduceFun(0.02)
		
		HungerState.FAMISHED:
			reduceHealth(0.045)
		
		HungerState.STARVING:
			reduceHealth(0.75)

func updateSicknessState():
	var randVal = randf()
	var chance: float = 0
	
	match hungerState:
		HungerState.FAMISHED:
			chance += 0.003
		
		HungerState.STARVING:
			chance += 0.006
		
		HungerState.WELL_NOURISHED:
			chance -= 0.006
	
	match dirtyState:
		DirtyState.DIRTY:
			chance += 0.001
		
		DirtyState.REALLY_DIRTY:
			chance += 0.008
		
		DirtyState.DISGUSTING:
			chance += 0.046
		
		DirtyState.CLEAN:
			chance -= 0.01
	
	match sleepState:
		SleepState.SLEEP_DEPRIVED:
			chance += 0.02
		
		SleepState.WELL_RESTED:
			chance -= 0.009
	
	match sicknessState:
		SicknessState.SICK:
			chance += 0.001
		
		SicknessState.DEATHLY_SICK:
			chance += 0.005
	
	if chance >= randVal:
		match sicknessState:
			SicknessState.HEALTHY:
				setSicknessState(SicknessState.SICK)
			
			SicknessState.SICK:
				setSicknessState(SicknessState.DEATHLY_SICK)
	
	if chance >= 0:
		return
	
	chance *= -1
	if chance >= randVal:
		match sicknessState:
			SicknessState.SICK:
				setSicknessState(SicknessState.HEALTHY)
			
			SicknessState.DEATHLY_SICK:
				setSicknessState(SicknessState.SICK)

func updateOnSicknessStat() -> void:
	match sicknessState:
		SicknessState.SICK:
			reduceHealth(0.1)
		
		SicknessState.DEATHLY_SICK:
			reduceHealth(0.5)

func setFun(to: float) -> void:
	fun = clamp(to, 0, 100)
	setFunState()
	funChanged.emit(fun)

func setSleep(to: float) -> void:
	sleep = clamp(to, 0, 100)
	setSleepState()
	sleepChanged.emit(sleep)

func setHunger(to: float) -> void:
	hunger = clamp(to, 0, 100)
	setHungerState()
	hungerChanged.emit(hunger)

func setHealth(to: float) -> void:
	health = clamp(to, 0, 100)
	setHealthState()
	healthChanged.emit(health)
	
	if healthState == HealthState.DEAD:
		setDeath()

func setCleanlyness(to: float) -> void:
	cleanlyness = clamp(to, 0, 100)
	setDirtyState()
	cleanlynessChanged.emit(cleanlyness)

func getHigherEqualIndex(ranges: Array[int], value: float) -> int:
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
	var enumVal = getHigherEqualIndex(dirtyStateValues.values(), cleanlyness)
	dirtyState = DirtyState[DirtyState.keys()[enumVal]]
	dirtyStateChanged.emit(dirtyState)

func setHungerState():
	var enumVal = getHigherEqualIndex(hungerStateValues.values(), hunger)
	hungerState = HungerState[HungerState.keys()[enumVal]]
	hungerStateChanged.emit(hungerState)

func setHealthState() -> void:
	var enumVal = getHigherEqualIndex(healthStateValues.values(), health)
	healthState = HealthState[HealthState.keys()[enumVal]]
	healthStateChanged.emit(healthState)

func setSicknessState(state: SicknessState) -> void:
	sicknessState = state
	sicknessStateChanged.emit(sicknessState)

func setDeath() -> void:
	print("Yo dieded...")
	SavesData.saveData()
	petDied.emit()
	get_tree().paused = true

func setDefaultStats():
	fun = 80
	sleep = 80
	hunger = 80
	health = 80
	cleanlyness = 80
