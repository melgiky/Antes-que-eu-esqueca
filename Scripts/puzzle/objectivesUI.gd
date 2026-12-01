
extends CanvasLayer

@onready var objetivo_label: Label = $VBoxContainer/objetivo
@onready var objetivos_aberto: Panel = $objetivos_aberto
@onready var title_label: Label = $VBoxContainer/title
@onready var detalhe: ColorRect = $detalhe

@onready var vbox: VBoxContainer = $VBoxContainer
@onready var botao_abrir: TextureButton = $abrir_objetivo
@onready var fechar_objetivo: TextureButton = $fechar_objetivo

@onready var abrir_fotos: TextureButton = $local_botoes_secundario/abrir_fotos
@onready var abrir_lista: TextureButton = $local_botoes_secundario/abrir_lista

@onready var local_botoes_secundario: Node2D = $local_botoes_secundario

var album_scene = preload("res://Cenas/Mecânicas/álbum_fotos.tscn")
var lista_scene = preload("res://Cenas/Outros/listas_compras.tscn")

var popup_aberto: Node = null


func _ready() -> void:
	GameManager.objetivo_atualizado.connect(atualizar_objetivo)
	GameManager.objetivo_atualizado.connect(atualizar_botoes_secundarios)

	atualizar_objetivo()
	atualizar_botoes_secundarios()

	objetivos_aberto.visible = true
	botao_abrir.visible = false

	local_botoes_secundario.position = Vector2(0, 0)

func atualizar_objetivo() -> void:
	var objetivo = GameManager.obter_objetivo_atual()

	if objetivo == null:
		objetivo_label.text = "Todos os objetivos concluídos!"
		return

	objetivo_label.text = "☐ " + objetivo["texto"]


func atualizar_botoes_secundarios() -> void:
	var jardim_concluido = GameManager.objetivo_completo("ir_jardim")
	var compras_concluido = GameManager.objetivo_completo("compras")

	# A lista aparece depois do jardim, mas desaparece após as compras
	abrir_lista.visible = jardim_concluido and not compras_concluido

	# As fotos aparecem depois das compras
	abrir_fotos.visible = compras_concluido


func _on_fechar_objetivo_pressed() -> void:
	fechar_objetivo.hide()
	objetivos_aberto.hide()
	vbox.hide()
	botao_abrir.show()
	detalhe.hide()

	local_botoes_secundario.position = Vector2(-137, 0)


func _on_abrir_objetivo_pressed() -> void:
	objetivos_aberto.show()
	vbox.show()
	botao_abrir.hide()
	fechar_objetivo.show()
	detalhe.show()

	local_botoes_secundario.position = Vector2(0, 0)


func abrir_popup(cena: PackedScene) -> void:
	if is_instance_valid(popup_aberto):
		return

	popup_aberto = cena.instantiate()
	get_tree().current_scene.add_child(popup_aberto)

	if popup_aberto is CanvasLayer:
		popup_aberto.layer = 10

	popup_aberto.tree_exited.connect(
		func():
			popup_aberto = null
	)


func _on_abrir_fotos_pressed() -> void:
	abrir_popup(album_scene)


func _on_abrir_lista_pressed() -> void:
	abrir_popup(lista_scene)
