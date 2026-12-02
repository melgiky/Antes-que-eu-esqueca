extends Node2D

@export var produto_id: String = "leite"
@onready var interaction_area: interaction_area = $InteractionArea


func _ready() -> void:
	# Se já foi coletado anteriormente, não aparece novamente
	if GameManager.compras.get("leite", false):
		queue_free()
		return

	interaction_area.interact = Callable(self, "_on_interact")


func _on_interact() -> void:
	if GameManager.coletar_produto("leite"):
		queue_free()
