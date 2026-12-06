extends CharacterBody2D

@export var speed: float = 200.0
@export var max_hp: float = 100.0
@onready var sprite: Sprite2D = $Sprite2D
var hp:float

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left","right","up","down")
	velocity = direction *speed
	move_and_slide()
	
	if direction.x != 0:
		sprite.flip_h = direction.x <0

func _ready() -> void:
	hp = max_hp
