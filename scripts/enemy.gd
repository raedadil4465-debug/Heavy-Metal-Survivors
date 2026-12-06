extends CharacterBody2D

@export var player_Reference : CharacterBody2D
var direction : Vector2
var speed: float= 75.0
@onready var sprite: Sprite2D = $Sprite2D
func _physics_process(delta: float) -> void:
	direction = global_position.direction_to(player_Reference.global_position)
	velocity = direction * speed
	
	move_and_collide(velocity * delta)
	
	if direction.x != 0:
		sprite.flip_h = direction.x <0
