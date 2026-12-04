
extends Node2D

@onready var close: TextureButton = $close
@onready var help: TextureButton = $help

@onready var foto_preta_1: Sprite2D = $FotoPreta1
@onready var foto_preta_2: Sprite2D = $FotoPreta2
@onready var foto_preta_3: Sprite2D = $FotoPreta3

@onready var main_title: Label = $MainTitle
@onready var icon: Sprite2D = $MainTitle/icon

@onready var title_foto_1: Label = $TitleFoto1
@onready var title_foto_2: Label = $TitleFoto2
@onready var title_foto_3: Label = $TitleFoto3

@onready var foto_1: TextureButton = $Foto1
@onready var foto_2: TextureButton = $Foto2
@onready var foto_3: TextureButton = $Foto3


var foto_selecionada: String = ""


func _ready() -> void:
	atualizar_album()


# Atualiza quais fotografias estão desbloqueadas
func atualizar_album() -> void:

	var foto_bebe := GameManager.fotos_coletadas.has("luiz_bebe")
	var foto_cocota := GameManager.fotos_coletadas.has("luiz_cocota")
	var foto_futebol := GameManager.fotos_coletadas.has("futebol")

	# Foto 1 - Luiz bebê
	foto_preta_1.visible = not foto_cocota
	foto_1.disabled = not foto_cocota
	title_foto_1.visible = foto_cocota

	# Foto 2 - Luiz ganhando a Cocota
	foto_preta_2.visible = not foto_futebol
	foto_2.disabled = not foto_futebol
	title_foto_2.visible = foto_futebol

	# Foto 3 - Luiz e Antônio no futebol
	foto_preta_3.visible = not foto_bebe
	foto_3.disabled = not foto_bebe
	title_foto_3.visible = foto_bebe

# Fecha o álbum
func _on_close_pressed() -> void:
	queue_free()


# Ajuda
func _on_help_pressed() -> void:
	print("Ajuda do álbum de fotografias")


# Seleciona a foto do Luiz bebê
func _on_foto_1_pressed() -> void:
	if foto_1.disabled:
		return

	foto_selecionada = "luiz_bebe"
	print("Fotografia selecionada: Luiz bebê")


# Seleciona a foto da Cocota
func _on_foto_2_pressed() -> void:
	if foto_2.disabled:
		return

	foto_selecionada = "luiz_cocota"
	print("Fotografia selecionada: chegada da Cocota")


# Seleciona a foto do futebol
func _on_foto_3_pressed() -> void:
	if foto_3.disabled:
		return

	foto_selecionada = "futebol"
	print("Fotografia selecionada: jogo de futebol")
