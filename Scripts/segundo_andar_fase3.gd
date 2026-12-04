extends Node2D

#@onready var player: CharacterBody2D = $Ysort/Player
#@onready var spawn_cama: Marker2D = $SpawnCama
#@onready var spawn_escadas: Marker2D = $SpawnEscada
#
#
#var estado_cena: Dictionary = {}
#var descendo_escada := false
#
#
func _ready() -> void:
		GameManager.mudar_fase("fase_3")
	## Recupera o estado salvo deste ambiente
	#estado_cena = GameManager.obter_estado_cena(scene_file_path)
#
	## Define os valores iniciais na primeira visita
	#if estado_cena.is_empty():
		#estado_cena = {
			#"dialogo_concluido": false
		#}
#
	## Conecta o sinal do Dialogic
	#if not Dialogic.timeline_ended.is_connected(_dialogo_terminou):
		#Dialogic.timeline_ended.connect(_dialogo_terminou)
#
	## Inicia o diálogo somente se ainda não terminou
	#if not estado_cena["dialogo_concluido"]:
		#iniciar_dialogo()
	#else:
		#player.can_move = true
#
	## Define a posição inicial do jogador
	#if GameManager.proximo_spawn == "SpawnEscadas":
		#player.global_position = spawn_escadas.global_position
	#else:
		#player.global_position = spawn_cama.global_position
#
#
#func iniciar_dialogo() -> void:
	#player.can_move = false
	#Dialogic.start("segundoandar")
#
#
#func _dialogo_terminou() -> void:
	#estado_cena["dialogo_concluido"] = true
#
	#salvar_estado()
#
	#player.can_move = true
#
#
#func salvar_estado() -> void:
	#GameManager.salvar_estado_cena(
		#scene_file_path,
		#estado_cena
	#)
#
#
#func _on_area_2d_body_shape_entered(
	#body_rid: RID,
	#body: Node2D,
	#body_shape_index: int,
	#local_shape_index: int
#) -> void:
#
	## Confere se quem entrou foi o jogador
	#if body != player:
		#return
#
	## Evita iniciar a transição mais de uma vez
	#if descendo_escada:
		#return
#
	## Impede a descida antes de escovar os dentes
	#if not GameManager.objetivo_completo("escovar_dentes"):
		#player.can_move = false
		#Dialogic.start("descer_escada")
		#return
#
	#descendo_escada = true
	#player.can_move = false
#
	## Salva o estado da cena
	#salvar_estado()
#
	## Define o ponto de chegada
	#GameManager.proximo_spawn = "SpawnEscadas"
#
	## Avisa que deve concluir o objetivo ao chegar
	#GameManager.concluir_descer_escada_ao_entrar = true
#
	## Inicia a transição
	#Transitions.transition()
	#await Transitions.on_transition_finished
#
	## Troca para o primeiro andar
	#get_tree().change_scene_to_file(
		#"res://Cenas/Levels/primeiroandar.tscn"
	#)
