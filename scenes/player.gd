extends CharacterBody2D

const SPEED = 300.0

# @onready garante que o código espera os nós carregarem antes de tentar usá-los
@onready var anim = $AnimationPlayer 
<<<<<<< HEAD
@onready var sprite = $Sprite2D
=======
>>>>>>> 1fc8678 (updates)

func _physics_process(_delta: float) -> void:
	# 1. PEGAR INPUT (WASD / SETAS)
	# O get_vector lê X e Y ao mesmo tempo e impede que andes mais rápido na diagonal
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# 2. MOVIMENTAÇÃO
	if direction != Vector2.ZERO:
		velocity = direction * SPEED
		atualizar_animacao(direction)
	else:
		# Abranda o boneco até parar
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
		# Opcional: anim.stop() ou anim.play("idle") se tiveres
	
	# 3. EXECUTAR MOVIMENTO E COLISÕES
	move_and_slide()

func atualizar_animacao(dir: Vector2):
	# Se o movimento vertical (Cima/Baixo) for mais forte que o lateral
	if abs(dir.y) > abs(dir.x):
		if dir.y > 0:
			anim.play("walk_down") # Olhando para a câmera (Frente)
		else:
			anim.play("walk_up")   # De costas para a câmera
	# Se o movimento lateral (Esquerda/Direita) for mais forte
	else:
		if dir.x > 0:
			print("Tentando tocar: walk_right")
			anim.play("walk_right")
		else:
			print("Tentando tocar: walk_left")
			anim.play("walk_left")
