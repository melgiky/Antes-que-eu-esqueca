extends Node

var player_atual: CharacterBody2D = null
var dialogo_ativo := false


func _ready() -> void:
	if not Dialogic.timeline_ended.is_connected(_ao_dialogo_terminar):
		Dialogic.timeline_ended.connect(_ao_dialogo_terminar)


func iniciar_dialogo(player: CharacterBody2D, timeline: String) -> void:
	if dialogo_ativo:
		return

	dialogo_ativo = true
	player_atual = player

	# Bloqueia o jogador
	if is_instance_valid(player_atual):
		player_atual.can_move = false

	# Pausa os áudios
	AudioManager.pausar_todos()

	# Inicia o diálogo
	Dialogic.start(timeline)


func _ao_dialogo_terminar() -> void:
	if not dialogo_ativo:
		return

	# Libera o jogador
	if is_instance_valid(player_atual):
		player_atual.can_move = true

	# Retoma os áudios
	AudioManager.retomar_todos()

	player_atual = null
	dialogo_ativo = false

func definir_estado_dialogo(ativo: bool) -> void:
	if not is_instance_valid(player_atual):
		return

	player_atual.can_move = not ativo

	if ativo:
		player_atual.velocity = Vector2.ZERO
		player_atual.update_animation(Vector2.ZERO)
