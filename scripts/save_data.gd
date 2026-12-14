class_name SavesData
extends Resource

const savePath: String = "user://save_data.tres"

@export var timestamp: float

@export var funStat: float
@export var sleepStat: float
@export var hungerStat: float
@export var healthStat: float
@export var cleanlynessStat: float

@export var sicknessState: PetStats.SicknessState

func fillCurrentSaveData() -> void:
	timestamp = Time.get_unix_time_from_system()
	funStat = PetStats.getFun()
	sleepStat = PetStats.getSleep()
	hungerStat = PetStats.getHunger()
	healthStat = PetStats.getHealth()
	cleanlynessStat = PetStats.getCleanlyness()
	sicknessState = PetStats.getSicknessState()

static func saveData() -> void:
	print("Saving")
	var data: SavesData = SavesData.new()
	data.fillCurrentSaveData()
	print("Health: ", data.healthStat)
	
	var error = ResourceSaver.save(data, savePath)
	if error != OK:
		push_error("Failed to save resource: " + str(error))

static func loadData() -> SavesData:
	var data: SavesData
	
	if ResourceLoader.exists(savePath):
		data = ResourceLoader.load(savePath) as SavesData
	
	else:
		data = SavesData.new()
	
	return data

static func hasData() -> bool:
	return ResourceLoader.exists(savePath)

static func removeData() -> void:
	DirAccess.remove_absolute(savePath)
