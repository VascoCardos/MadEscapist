extends CharacterBody2D

@export var speed = 100.0 # Velocidade do boneco

func _physics_process(_delta):
	# 1. Pegar a direção das teclas WASD ou Setas
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# 2. Aplicar a velocidade
	if direction:
		velocity = direction * speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO, speed)

	# 3. Mover e deslizar nas colisões (Paredes que vocês criaram no TileMap)
	move_and_slide()
