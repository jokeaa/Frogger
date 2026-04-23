extends CharacterBody2D

var direction:Vector2 = Vector2.ZERO
var speed:int = 150


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	direction = Input.get_vector("LEFT","RIGHT","UP","DOWN")
	velocity = direction * speed
	animation()
	move_and_slide()

func animation():
	if direction:
		$AnimatedSprite2D.flip_h = direction.x >0
		if direction.x != 0:
			$AnimatedSprite2D.animation = 'left'
		else:
			if direction.y <0:
				$AnimatedSprite2D.animation = 'up'
			if direction.y >0:
				$AnimatedSprite2D.animation = 'down'
	else:
		$AnimatedSprite2D.frame = 0
