extends CanvasLayer

@onready var label: Label = $Control/Label

func _ready() -> void:
	atualizar_tutorial()
	


func atualizar_tutorial() -> void:
	match GameManager.fase_atual:

		"fase_2":
			label.text = "Aperte [TAB] para abrir a lista ou\npressione no ícone de carrinho no\nmenu ao canto superior direito."

		"fase_3":
			label.text = "Aperte [TAB] para abrir o álbum de fotos ou\npressione no ícone de álbum no\nmenu ao canto superior direito."

		_:
			label.text = ""


func _on_button_pressed() -> void:
	queue_free()


func definir_posicao(posicao: Vector2) -> void:
	$Control.position = posicao
