extends RigidBody2D

@export var move_speed : float = 100.0
@export var damage : float = 50.0

@onready var player : Player
@onready var area2d : Area2D = $Area2D
@onready var collision_shape : CollisionShape2D = $CollisionShape2D

var move_dir : Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = %Player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_dir = (player.global_position - self.global_position).normalized()
	move_and_collide(move_dir * delta * move_speed)
	#self.global_position += move_dir * delta * move_speed

# method that makes pills invisiable and not solid
func deactivate() -> void:
	self.area2d.set_deferred("visible", false)
	self.area2d.set_deferred("monitorable", false)
	self.area2d.set_deferred("monitoring", false)
	self.collision_shape.set_deferred("disabled", true)

# method that makes pills visiable and not solid
func activate() -> void:
	self.area2d.set_deferred("visible", true)
	self.area2d.set_deferred("monitorable", true)
	self.area2d.set_deferred("monitoring", true)
	self.collision_shape.set_deferred("disabled", false)

# checking if player entered the kamikaze area
func _on_area_2d_area_entered(obj: Area2D) -> void:
	if obj is Player:
		obj.receive_damage(damage)
		self.deactivate()
