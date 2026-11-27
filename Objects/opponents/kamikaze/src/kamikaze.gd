extends Area2D

@export var move_speed : float = 100.0
@export var damage : float = 50.0

@onready var player : Player
@onready var collision_shape : CollisionShape2D = $CollisionShape2D

var move_dir : Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = %Player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_dir = (player.global_position - self.global_position).normalized()
	self.global_position += move_dir * delta * move_speed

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

# checking if player entered the kamikaze area
func _on_area_entered(obj: Area2D) -> void:
	if obj is Player:
		obj.receive_damage(damage)
		self.deactivate()
