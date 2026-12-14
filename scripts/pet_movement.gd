extends RigidBody2D

const LEFT: int = -1
const RIGHT: int = 1

@export var hop_up_speed: float = 150.0
@export var hop_sideways_speed: float = 50.0

@export var min_seconds_between_hops: float = 1.0
@export var max_seconds_between_hops: float = 3.0

@export var stand_up_speed: float = 8.0

@onready var pet_sprite: Sprite2D = $CuteManticoreMouseHamster
@onready var drag_n_drop = $DragNDrop

var seconds_until_next_hop: float = 0.0


func _ready() -> void:
	lock_rotation = true

	# Needed so get_colliding_bodies() works
	contact_monitor = true
	max_contacts_reported = 4

	wait_for_next_hop()


func _physics_process(delta: float) -> void:
	if is_held_by_player():
		allow_dangling()
		return

	if is_tilted():
		stand_up()
		return

	prevent_tipping_over()

	if not is_standing_on_something():
		return

	seconds_until_next_hop -= delta
	if seconds_until_next_hop <= 0:
		hop()
		wait_for_next_hop()


func hop() -> void:
	var direction: int = [LEFT, RIGHT].pick_random()

	pet_sprite.flip_h = direction == RIGHT

	var hop_velocity: Vector2 = Vector2.UP * hop_up_speed + Vector2.RIGHT * direction * hop_sideways_speed
	apply_central_impulse(hop_velocity * mass)


func wait_for_next_hop() -> void:
	seconds_until_next_hop = randf_range(min_seconds_between_hops, max_seconds_between_hops)


func stand_up() -> void:
	lock_rotation = false
	angular_velocity = -rotation * stand_up_speed


func allow_dangling() -> void:
	lock_rotation = false


func prevent_tipping_over() -> void:
	lock_rotation = true
	angular_velocity = 0.0


func is_held_by_player() -> bool:
	return drag_n_drop.dragging


func is_tilted() -> bool:
	return abs(rotation) > 0.01


func is_standing_on_something() -> bool:
	return get_colliding_bodies().size() > 0
