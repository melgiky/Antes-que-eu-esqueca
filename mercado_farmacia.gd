
extends Node2D

var tutorial_scene = preload("res://Cenas/Outros/popup_tutorial.tscn")

@onready var luiz: CharacterBody2D = $Ysort/luiz
@onready var mensagem_coleta: Label = $CanvasLayer/Label

var tempo_mensagem := 2.0
var mensagem_atual := 0

var dialogo_ativo := false
var tutorial_mostrado := false


func _ready() -> void:
	GameManager.mudar_fase("fase_2")

	GameManager.produto_coletado.connect(_on_produto_coletado)

	Dialogic.timeline_ended.connect(_on_dialogo_terminou)

	iniciar_dialogo("mercado_entrar")


func mostrar_tutorial(posicao: Vector2) -> void:
	var tutorial = tutorial_scene.instantiate()

	# Mantém o Luiz parado enquanto o popup estiver aberto
	luiz.can_move = false

	add_child(tutorial)
	tutorial.definir_posicao(posicao)

	# Espera o popup ser fechado
	tutorial.tree_exited.connect(_on_tutorial_fechado)


func _on_tutorial_fechado() -> void:
	# Libera o Luiz somente depois de fechar o popup
	if not dialogo_ativo:
		luiz.can_move = true


# --------------------------------
# COLETA DE PRODUTOS
# --------------------------------

func _on_produto_coletado(produto: String) -> void:
	var nomes = {
		"leite": "Leite",
		"pao": "Pão",
		"ovo": "Ovos",
		"tomate": "Tomate",
		"cafe": "Café"
	}

	mostrar_mensagem_coleta(nomes.get(produto, produto))


func mostrar_mensagem_coleta(produto: String) -> void:
	mensagem_atual += 1
	var id_mensagem = mensagem_atual

	mensagem_coleta.text = "Você coletou: " + produto + "!"
	mensagem_coleta.show()

	await get_tree().create_timer(tempo_mensagem).timeout

	if id_mensagem == mensagem_atual:
		mensagem_coleta.hide()


# --------------------------------
# DIÁLOGOS
# --------------------------------

func iniciar_dialogo(nome: String) -> void:
	if dialogo_ativo:
		return

	dialogo_ativo = true
	luiz.can_move = false

	Dialogic.start(nome)


func _on_dialogo_terminou() -> void:
	dialogo_ativo = false

	if not tutorial_mostrado:
		tutorial_mostrado = true
		mostrar_tutorial(Vector2(640, 320))
	else:
		luiz.can_move = true


# --------------------------------
# VERIFICAR LISTA DE COMPRAS
# --------------------------------

func compras_completas() -> bool:
	for produto in GameManager.compras:
		if not GameManager.compras[produto]:
			return false

	return true


# --------------------------------
# SAÍDA DO MERCADO
# --------------------------------

func _on_saida_body_shape_entered(
	body_rid: RID,
	body: Node2D,
	body_shape_index: int,
	local_shape_index: int
) -> void:

	if not body.is_in_group("player"):
		return

	if dialogo_ativo:
		return

	if compras_completas():
		get_tree().change_scene_to_file(
			"res://Cenas/cutscenes/cutscene_mercado_casa.tscn"
		)

	else:
		iniciar_dialogo("saida_mercado")
