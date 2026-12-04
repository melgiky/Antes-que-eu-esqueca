extends Node2D
@onready var peças: Node2D = $peças


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_jogo_da_velha_pressed() -> void:
	Transitions.transition()
	await Transitions.on_transition_finished
	get_tree().change_scene_to_file("res://Cenas/Mecânicas/jogodavelha.tscn")


func _on_damas_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/Mecânicas/jogodedamas.tscn")


func _on_jogo_da_velha_mouse_entered() -> void:
	pass # Replace with function body.
