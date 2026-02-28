extends StaticBody2D

# 1. Carrega a tua cena nova (Verifica se o nome do ficheiro está correto!)
@onready var cena_empregada = preload("res://scenes/empregada.tscn") 

var player_perto = false

func _on_area_2d_body_entered(body):
	if "player" in body.name.to_lower():
		player_perto = true
		print("Perto da sanita!")

func _on_area_2d_body_exited(body):
	if "player" in body.name.to_lower():
		player_perto = false

func _process(_delta):
	# Usando o SPACE (interact)
	if player_perto and Input.is_action_just_pressed("interact"):
		fazer_troca()

func fazer_troca():
	# Esconde a sanita limpa e mostra a suja
	$SanitaNormal.hide()
	$SanitaEntupida.show()
	
	# 2. Cria a nova empregada
	var nova_empregada = cena_empregada.instantiate()
	
	# 3. Adiciona-a à cena principal (Game)
	get_parent().add_child(nova_empregada)
	
	# 4. Define a posição (perto da sanita)
	nova_empregada.global_position = global_position + Vector2(60, 0)
	
	print("Consola: Sanita entupida e Nova Empregada apareceu via Spawn!")
