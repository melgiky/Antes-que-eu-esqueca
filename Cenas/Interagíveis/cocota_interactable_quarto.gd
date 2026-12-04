extends Sprite2D
@onready var interaction_area: interaction_area = $InteractionArea
@onready var player: CharacterBody2D = $Ysort/Player

func _ready() -> void:
	interaction_area.interact = Callable(self, "_on_interact")
	player.can_move = false


func _on_interact() -> void:
	pass
