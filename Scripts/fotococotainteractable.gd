extends Sprite2D

@onready var interaction_area: interaction_area = $InteractionArea

func coletar_foto(id_foto: String) -> void:
	var coletou := GameManager.coletar_foto(id_foto)

	if coletou:
		print("Fotografia encontrada: ", id_foto)
		
func _ready() -> void:
	interaction_area.interact = Callable(self, "_on_interact")


func _on_interact() -> void:
	
	coletar_foto("luiz_cocota")
	queue_free()
