extends Area2D
class_name Pill

signal pill_sliced

@onready var collision_shape : CollisionShape2D = $CollisionShape2D

@export var score_points : float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# method that makes pills invisiable and not solid
func deactivate() -> void:
	self.set_deferred("visible", false)
	self.set_deferred("monitorable", false)
	self.set_deferred("monitoring", false)
	self.collision_shape.set_deferred("disabled", true)

# method that makes pills visiable and not solid
func activate() -> void:
	self.set_deferred("visible", true)
	self.set_deferred("monitorable", true)
	self.set_deferred("monitoring", true)
	self.collision_shape.set_deferred("disabled", false)

func sliced(slicer: Node2D, slice_pos : Vector2, slice_normal : Vector2) -> bool:
	#print("Pill is sliced at relative vector: ", slice_pos - global_position)
	slicer.receive_heal(score_points)
	#print(slicer.cur_life_time) 
	self.deactivate()
	pill_sliced.emit()
	#self.call_deferred("queue_free")
	return false
