extends Node2D

func _ready() -> void:
	GameManager.mudar_fase("fase_2")
	GameManager.produto_coletado.connect(_on_produto_coletado)

func _on_produto_coletado(produto: String) -> void:
	var nomes = {
		"leite": "Leite",
		"pao": "Pão",
		"ovo": "Ovos",
		"tomate": "Tomate",
		"cafe": "Café"
	}

	mostrar_mensagem_coleta(nomes.get(produto, produto))

@onready var mensagem_coleta: Label = $CanvasLayer/Label

var tempo_mensagem := 2.0
var mensagem_atual := 0

func mostrar_mensagem_coleta(produto: String) -> void:
	mensagem_atual += 1
	var id_mensagem = mensagem_atual

	mensagem_coleta.text = "Você coletou: " + produto + "!"
	mensagem_coleta.show()

	await get_tree().create_timer(tempo_mensagem).timeout

	# Evita que uma mensagem antiga esconda uma nova
	if id_mensagem == mensagem_atual:
		mensagem_coleta.hide()
