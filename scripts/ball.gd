extends CharacterBody2D


const SPEED_INC = 10
var speed = 100.0
var direction = Vector2(1, 1)
@onready var paddle: CharacterBody2D = $"../Paddle"

func _ready():
	velocity = Vector2(0, speed)
	

func _physics_process(delta: float) -> void:
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		
		var object_we_hit = collision_info.get_collider()
		
		if object_we_hit.has_method("hit"):
			object_we_hit.hit()
			speed += SPEED_INC
			velocity = velocity.bounce(collision_info.get_normal()).normalized() * speed
		elif object_we_hit.is_class("StaticBody2D"):
			velocity = velocity.bounce(collision_info.get_normal())
		elif object_we_hit.is_class("CharacterBody2D"):
			#velocity = velocity.bounce(collision_info.get_normal())
			velocity = (global_position - (paddle.global_position - Vector2(0, -80)))
			velocity.x += paddle.velocity.x * 0.5
			velocity = velocity.normalized() * speed
	else:
		position = position + velocity * delta
