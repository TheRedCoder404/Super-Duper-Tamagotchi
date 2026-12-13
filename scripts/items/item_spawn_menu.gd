extends CanvasLayer
class_name ItemSpawnMenu

@export var dropped_item_scene: PackedScene
@export_dir var items_folder: String = "res://data/items"

@export var spawn_area: Rect2 = Rect2(40, 70, 240, 10)

@onready var button_row: HBoxContainer = $ButtonRow

func _ready() -> void:
	var files := ResourceLoader.list_directory(items_folder)
	files.sort()

	for file in files:
		var item = load(items_folder + "/" + file)
		if item is Item:
			create_button(item)

func create_button(item: Item) -> void:
	var button := Button.new()
	button.icon = item.icon
	button.expand_icon = true
	button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.custom_minimum_size = Vector2(16, 16)
	button.focus_mode = Control.FOCUS_NONE
	button.tooltip_text = item.display_name
	button.pressed.connect(spawn_item.bind(item))
	button_row.add_child(button)

func spawn_item(item: Item) -> void:
	var dropped_item: DroppedItem = dropped_item_scene.instantiate()
	dropped_item.item = item

	var x := randf_range(spawn_area.position.x, spawn_area.end.x)
	var y := randf_range(spawn_area.position.y, spawn_area.end.y)
	dropped_item.position = Vector2(x, y)

	get_parent().add_child(dropped_item)
