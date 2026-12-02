class_name DebugMenu
extends CanvasLayer

@export var debugWindow: PanelContainer
@export var funStateLabel: Label
@export var sleepStateLabel: Label
@export var dirtyStateLabel: Label
@export var hungerStateLabel: Label
@export var sicknessStateLabel: Label

func _ready() -> void:
	debugWindow.visible = false
	
	PetStats.funStateChanged.connect(_on_fun_state_changed)
	PetStats.sleepStateChanged.connect(_on_sleep_state_changed)
	PetStats.dirtyStateChanged.connect(_on_dirty_state_changed)
	PetStats.hungerStateChanged.connect(_on_hunger_state_changed)
	PetStats.sicknessStateChanged.connect(_on_sickness_state_changed)
	
	funStateLabel.text = PetStats.FunState.keys()[PetStats.getfunState()]
	sleepStateLabel.text = PetStats.SleepState.keys()[PetStats.getSleepState()]
	dirtyStateLabel.text = PetStats.DirtyState.keys()[PetStats.getDirtyState()]
	hungerStateLabel.text = PetStats.HungerState.keys()[PetStats.getHungerState()]
	sicknessStateLabel.text = PetStats.SicknessState.keys()[PetStats.getSicknessState()]

func _on_fun_state_changed(to: PetStats.FunState):
	funStateLabel.text = PetStats.FunState.keys()[to]
	print("Change Fun State to: " + PetStats.FunState.keys()[to])

func _on_sleep_state_changed(to: PetStats.SleepState):
	sleepStateLabel.text = PetStats.SleepState.keys()[to]

func _on_dirty_state_changed(to: PetStats.DirtyState):
	dirtyStateLabel.text = PetStats.DirtyState.keys()[to]
	print("Change Dirty State to: " + PetStats.DirtyState.keys()[to])

func _on_hunger_state_changed(to: PetStats.HungerState):
	hungerStateLabel.text = PetStats.HungerState.keys()[to]

func _on_sickness_state_changed(to: PetStats.SicknessState):
	sicknessStateLabel.text = PetStats.SicknessState.keys()[to]

func _on_debug_button_down() -> void:
	debugWindow.visible = !debugWindow.visible
