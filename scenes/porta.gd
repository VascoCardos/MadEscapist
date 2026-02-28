extends StaticBody2D

@export var textura_aberta: Texture2D
@export var textura_fechada: Texture2D

func abrir_temporariamente():
	$Sprite2D.texture = textura_aberta
	await get_tree().create_timer(1.0).timeout # Espera 1 segundo
	$Sprite2D.texture = textura_fechada
