extends Sprite2D

@export var sick_color: Color = Color(0.8, 1.0, 0.7)
@export var deathly_sick_color: Color = Color(0.6, 0.9, 0.5)
@export var dirty_color: Color = Color(0.78, 0.62, 0.45)

@export_range(0.0, 1.0) var min_saturation: float = 0.5


func _process(_delta: float) -> void:
	if is_dead():
		show_normal_colors()
		return

	set_tint_color(get_tint_color())
	set_saturation(get_saturation_from_fun())


func get_tint_color() -> Color:
	var color: Color = Color.WHITE

	if is_deathly_sick():
		color *= deathly_sick_color
	elif is_sick():
		color *= sick_color

	if is_dirty():
		color *= dirty_color

	return color


func get_saturation_from_fun() -> float:
	var fun_percent: float = PetStats.getFun() / 100.0
	return lerp(min_saturation, 1.0, fun_percent)


func set_tint_color(color: Color) -> void:
	material.set_shader_parameter("tint_color", color)


func set_saturation(value: float) -> void:
	material.set_shader_parameter("saturation", value)


# The skeleton has its own colors and should not be tinted.
func show_normal_colors() -> void:
	set_tint_color(Color.WHITE)
	set_saturation(1.0)


func is_dead() -> bool:
	return PetStats.healthState == PetStats.HealthState.DEAD


func is_deathly_sick() -> bool:
	return PetStats.getSicknessState() == PetStats.SicknessState.DEATHLY_SICK


func is_sick() -> bool:
	return PetStats.getSicknessState() == PetStats.SicknessState.SICK


func is_dirty() -> bool:
	var dirty_state = PetStats.getDirtyState()
	return dirty_state in [PetStats.DirtyState.DIRTY, PetStats.DirtyState.REALLY_DIRTY, PetStats.DirtyState.DISGUSTING]
