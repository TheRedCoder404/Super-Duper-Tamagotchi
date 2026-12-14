extends Node2D

const BODY_NORMAL = preload("res://assets/pet/body-base.png")
const BODY_SKELETON = preload("res://assets/pet/body-skeleton.png")

const EYES_NORMAL = preload("res://assets/pet/eyes-normal.png")
const EYES_BLINK = preload("res://assets/pet/eyes-blink.png")
const EYES_DEAD = preload("res://assets/pet/eyes-dead.png")
const EYES_TIRED = preload("res://assets/pet/eyes-tired.png")
const EYES_DEPRESSED = preload("res://assets/pet/eyes-depressed.png")

const MOUTH_HAPPY = preload("res://assets/pet/mouth-happy.png")
const MOUTH_NEUTRAL = preload("res://assets/pet/mouth-neutral.png")
const MOUTH_HUNGRY = preload("res://assets/pet/mouth-hungry.png")
const MOUTH_DISGUSTED = preload("res://assets/pet/mouth-disgusted.png")
const MOUTH_DEPRESSED = preload("res://assets/pet/mouth-depressed.png")

@export var min_seconds_between_blinks: float = 2.0
@export var max_seconds_between_blinks: float = 5.0
@export var blink_duration: float = 0.15

@onready var body: Sprite2D = get_parent()
@onready var eyes: Sprite2D = $Eyes
@onready var mouth: Sprite2D = $Mouth

var seconds_until_next_blink: float = 0.0
var blink_time_left: float = 0.0


func _ready() -> void:
	wait_for_next_blink()


func _process(delta: float) -> void:
	update_blinking(delta)
	update_face()


func update_face() -> void:
	if is_dead():
		show_skeleton()
		return

	show_normal_body()

	if is_deathly_sick():
		show_face(EYES_DEAD, MOUTH_NEUTRAL)
	elif is_sick():
		show_face(EYES_TIRED, MOUTH_NEUTRAL)
	elif is_hungry():
		show_face(EYES_NORMAL, MOUTH_HUNGRY)
	elif is_tired():
		show_face(EYES_TIRED, MOUTH_NEUTRAL)
	elif is_dirty():
		show_face(EYES_NORMAL, MOUTH_DISGUSTED)
	elif is_depressed():
		show_face(EYES_DEPRESSED, MOUTH_DEPRESSED)
	elif is_bored():
		show_face(EYES_NORMAL, MOUTH_NEUTRAL)
	else:
		show_face(EYES_NORMAL, MOUTH_HAPPY)


func show_skeleton() -> void:
	body.texture = BODY_SKELETON
	eyes.visible = false
	mouth.visible = false


func show_normal_body() -> void:
	body.texture = BODY_NORMAL
	eyes.visible = true
	mouth.visible = true


func show_face(eyes_texture: Texture2D, mouth_texture: Texture2D) -> void:
	if eyes_texture == EYES_NORMAL and is_blinking():
		eyes_texture = EYES_BLINK

	eyes.texture = eyes_texture
	mouth.texture = mouth_texture


func update_blinking(delta: float) -> void:
	if is_blinking():
		blink_time_left -= delta
		return

	seconds_until_next_blink -= delta
	if seconds_until_next_blink <= 0:
		blink_time_left = blink_duration
		wait_for_next_blink()


func wait_for_next_blink() -> void:
	seconds_until_next_blink = randf_range(min_seconds_between_blinks, max_seconds_between_blinks)


func is_blinking() -> bool:
	return blink_time_left > 0


func is_dead() -> bool:
	return PetStats.healthState == PetStats.HealthState.DEAD


func is_deathly_sick() -> bool:
	return PetStats.getSicknessState() == PetStats.SicknessState.DEATHLY_SICK


func is_sick() -> bool:
	return PetStats.getSicknessState() == PetStats.SicknessState.SICK


func is_hungry() -> bool:
	var hunger_state = PetStats.getHungerState()
	return hunger_state in [PetStats.HungerState.HUNGRY, PetStats.HungerState.FAMISHED, PetStats.HungerState.STARVING]


func is_tired() -> bool:
	var sleep_state = PetStats.getSleepState()
	return sleep_state in [PetStats.SleepState.TIRED, PetStats.SleepState.SLEEP_DEPRIVED]


func is_dirty() -> bool:
	var dirty_state = PetStats.getDirtyState()
	return dirty_state in [PetStats.DirtyState.DIRTY, PetStats.DirtyState.REALLY_DIRTY, PetStats.DirtyState.DISGUSTING]


func is_depressed() -> bool:
	return PetStats.getfunState() == PetStats.FunState.DEPRESSED


func is_bored() -> bool:
	return PetStats.getfunState() == PetStats.FunState.BORED
