extends Node2D
@onready var jardim: Node2D = $"."
@onready var player: CharacterBody2D = $Player

var mudando_de_cena := false


func _ready() -> void:
	Dialogic.timeline_ended.connect(_on_dialogo_terminou)
	iniciar_dialogo()


func iniciar_dialogo() -> void:
	player.can_move = false
	Dialogic.start("jardim_entrar")


func _on_dialogo_terminou() -> void:
	if mudando_de_cena:
		return
	GameManager.completar_objetivo("ir_jardim")
	mudando_de_cena = true

	Transitions.transition()
	await Transitions.on_transition_finished
	

	get_tree().change_scene_to_file(
		"res://Cenas/Levels/mercado_farmacia.tscn"
	)
