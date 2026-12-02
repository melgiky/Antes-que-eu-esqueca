extends Node2D

@onready var check_leite: Sprite2D = $"check-leite"
@onready var check_pao: Sprite2D = $"check-pao"
@onready var check_ovo: Sprite2D = $"check-ovo"
@onready var check_tomate: Sprite2D = $"check-tomate"
@onready var check_cafe: Sprite2D = $"check-cafe"

var checks = {}


func _ready() -> void:
	checks = {
		"leite": check_leite,
		"pao": check_pao,
		"ovo": check_ovo,
		"tomate": check_tomate,
		"cafe": check_cafe
	}

	GameManager.lista_compras_atualizada.connect(atualizar_lista)

	# Recupera o progresso salvo no GameManager
	atualizar_lista()


func atualizar_lista() -> void:
	for produto in checks:
		checks[produto].visible = GameManager.compras[produto]


func _on_fechar_pressed() -> void:
	queue_free()
