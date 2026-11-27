extends Area2D

@onready var player : Player

@export var move_speed : float = 100.0

var move_dir : Vector2 = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = %Player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_dir = (player.global_position - self.global_position).normalized()
	self.global_position += move_dir * delta * move_speed


func _on_area_entered(area: Area2D) -> void:
	if area is Player:
		print("AAAAAAAAAAAAAAAAAAAAAAAAA")
