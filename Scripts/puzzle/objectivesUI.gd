
extends CanvasLayer

@onready var objetivo_label: Label = $VBoxContainer/objetivo
@onready var title_label: Label = $VBoxContainer/title

@onready var bg: Sprite2D = $bg
@onready var bg2: Sprite2D = $bg2
@onready var icon_objetivo: Sprite2D = $icon_objetivo
@onready var square_check: Sprite2D = $"square-check"

@onready var vbox: VBoxContainer = $VBoxContainer

@onready var fechar_objetivo: TextureButton = $fechar_objetivo
@onready var botao_abrir: TextureButton = $abrir_objetivo

@onready var abrir_fotos: TextureButton = $abrir_fotos
@onready var abrir_lista: TextureButton = $abrir_lista

@onready var animacao_check: AnimatedSprite2D = $animacao_check

var album_scene = preload("res://Cenas/Mecânicas/álbum_fotos.tscn")
var lista_scene = preload("res://Cenas/Outros/listas_compras.tscn")

var popup_aberto: Node = null
var menu_aberto := true
var processando_objetivo := false


func _ready() -> void:
	animacao_check.stop()
	animacao_check.frame = 0
	animacao_check.hide()
	GameManager.objetivo_atualizado.connect(atualizar_objetivo)
	GameManager.objetivo_atualizado.connect(atualizar_botoes_secundarios)
	GameManager.objetivo_concluido.connect(ao_objetivo_concluido)

	atualizar_objetivo()
	atualizar_botoes_secundarios()

	# Estado inicial do menu
	menu_aberto = true
	atualizar_menu()

	await get_tree().process_frame

	print("PAI: ", abrir_lista.get_parent().name)
	print("POSIÇÃO: ", abrir_lista.position)
	print("ÂNCORAS: ", abrir_lista.anchor_left, " / ", abrir_lista.anchor_top)
	print("OFFSETS: ", abrir_lista.offset_left, " / ", abrir_lista.offset_top)
	print("ESCALA: ", abrir_lista.scale)
	print("Z INDEX: ", abrir_lista.z_index)

func atualizar_objetivo() -> void:
	var objetivo = GameManager.obter_objetivo_atual()

	if objetivo == null:
		objetivo_label.text = "Todos os objetivos concluídos!"
		return

	# Não precisa mais colocar o quadradinho no texto
	objetivo_label.text = objetivo["texto"]


func atualizar_botoes_secundarios() -> void:
	abrir_lista.hide()
	abrir_fotos.hide()

	if not menu_aberto:
		return

	match GameManager.fase_atual:
		"fase_1":
			pass

		"fase_2":
			abrir_lista.show()

		"fase_3":
			abrir_fotos.show()

		"fase_4":
			pass

	atualizar_visibilidade_icone()


func atualizar_visibilidade_icone() -> void:
	icon_objetivo.visible = (
		GameManager.fase_atual == "fase_1"
		and menu_aberto
	)

func atualizar_menu() -> void:
	bg.visible = menu_aberto
	bg2.visible = menu_aberto
	vbox.visible = menu_aberto
	fechar_objetivo.visible = menu_aberto
	square_check.visible = menu_aberto

	botao_abrir.visible = not menu_aberto
	atualizar_botoes_secundarios()
	atualizar_visibilidade_icone()


func _on_fechar_objetivo_pressed() -> void:
	menu_aberto = false
	atualizar_menu()


func _on_abrir_objetivo_pressed() -> void:
	menu_aberto = true
	atualizar_menu()


func ao_objetivo_concluido(objetivo: Dictionary) -> void:
	if processando_objetivo:
		return

	processando_objetivo = true

	objetivo_label.text = objetivo["texto"]

	if menu_aberto:
		animacao_check.show()
		animacao_check.frame = 0
		animacao_check.play("check")

		await animacao_check.animation_finished

		animacao_check.stop()
		animacao_check.frame = 0
		animacao_check.hide()

		await get_tree().create_timer(1.5).timeout

	else:
		animacao_check.stop()
		animacao_check.frame = 0
		animacao_check.hide()

	GameManager.avancar_objetivo()

	processando_objetivo = false

func abrir_popup(cena: PackedScene) -> void:
	if is_instance_valid(popup_aberto):
		return

	popup_aberto = cena.instantiate()
	add_child(popup_aberto)

	if popup_aberto is CanvasItem:
		popup_aberto.z_index = 100

	popup_aberto.tree_exited.connect(
		func():
			popup_aberto = null
	)


func _on_abrir_fotos_pressed() -> void:
	abrir_popup(album_scene)


func _on_abrir_lista_pressed() -> void:
	abrir_popup(lista_scene)
