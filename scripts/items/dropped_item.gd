extends RigidBody2D
class_name DroppedItem

@export var item: Item
@export var consume_sound: AudioStream
@export var display_size: float = 16.0
@export var play_cooldown: float = 0.5

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

var is_used_up: bool = false
var can_play: bool = true

func _ready() -> void:
	setup_from_item()
	body_entered.connect(_on_body_entered)

# Sets the sprite and the collision size from the item data.
func setup_from_item() -> void:
	if item == null or item.icon == null:
		return

	sprite.texture = item.icon

	var icon_size: Vector2 = item.icon.get_size()
	var scale_factor: float = display_size / max(icon_size.x, icon_size.y)
	sprite.scale = Vector2(scale_factor, scale_factor)

	var shape := RectangleShape2D.new()
	shape.size = icon_size * scale_factor
	collision.shape = shape

func _on_body_entered(body: Node) -> void:
	if item == null:
		return
	if not body.is_in_group("pet"):
		return

	if item.is_consumed_on_use():
		consume()
	else:
		play()

# For food, medicine etc.: use and destroy item
func consume() -> void:
	if is_used_up:
		return
	is_used_up = true

	item.apply_to_pet()
	spawn_effect()
	play_consume_sound()
	queue_free()

# For Toys: use but dont destroy
func play() -> void:
	if not can_play:
		return
	can_play = false

	item.apply_to_pet()
	spawn_effect()

	await get_tree().create_timer(play_cooldown).timeout
	can_play = true

func spawn_effect() -> void:
	if item.use_effect == null:
		return

	var effect: Node2D = item.use_effect.instantiate()
	effect.position = position
	get_parent().add_child(effect)


func play_consume_sound() -> void:
	if consume_sound == null:
		return

	# The item gets deleted right away, so the sound needs its own player. it deletes itself when the sound is done.
	var player := AudioStreamPlayer.new()
	player.stream = consume_sound
	player.finished.connect(player.queue_free)
	get_parent().add_child(player)
	player.play()
