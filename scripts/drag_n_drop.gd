extends Node

var dragging = false
var dragger
var joint

@export_range(0.0, 16.0, 0.1) var joint_softness: float = 1.0
@export_range(0.0, 0.9, 0.05) var joint_bias: float = 0.5
@export var draggable: CollisionObject2D

func _ready() -> void:
	draggable.input_pickable = true
	draggable.input_event.connect(_input_event)

func _input_event(_Viewport, event, _shape_idx):
	if event is InputEventMouseButton:
		if event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
			dragging = true
			createDragger()
			
func _input(event):
	if event is InputEventMouseMotion and dragging:
		dragger.position = draggable.get_global_mouse_position()
	
	if event is InputEventMouseButton:
		if !event.is_pressed() and dragging and event.button_index == MOUSE_BUTTON_LEFT:
			dragging = false
			dragger.queue_free()
			
func createDragger():
	dragger = StaticBody2D.new()
	joint = PinJoint2D.new()
	
	joint.softness = joint_softness
	joint.bias = joint_bias
	
	draggable.get_parent().add_child(dragger)
	dragger.global_position = draggable.get_global_mouse_position()
	
	dragger.add_child(joint)
	joint.node_a = dragger.get_path()
	joint.node_b = draggable.get_path()

# If item gets consumed, remove the helper body
func _exit_tree() -> void:
	if is_instance_valid(dragger):
		dragger.queue_free()
