extends Node

var fase_atual := "fase_1"
var indice_objetivo := 0

signal objetivo_atualizado

var objetivos = {
	"fase_1": [
		{
			"id": "escovar_dentes",
			"texto": "Escove os dentes",
			"completo": false
		},
		{
			"id": "descer_escada",
			"texto": "Desça as escadas",
			"completo": false
		},
		{
			"id": "ferver_agua",
			"texto": "Ligue a chaleira",
			"completo": false
		},
				{
			"id": "ir_jardim",
			"texto":"Vá para o jardim",
			"completo": false
		}
	],

	"fase_2": [
		{
			"id": "compras1",
			"texto": "Pegue pão",
			"completo": false
		},
		{
			"id": "compras2",
			"texto": "Pegue ração",
			"completo": false
		},
		{
			"id": "compras3",
			"texto": "Pegue maçãs",
			"completo": false
		},
		{
			"id": "compras4",
			"texto": "Pegue café",
			"completo": false
		},
		
	]
}


func completar_objetivo(id: String):
	var objetivos_atuais = objetivos[fase_atual]

	# Verifica se ainda existem objetivos
	if indice_objetivo >= objetivos_atuais.size():
		return

	var objetivo_atual = objetivos_atuais[indice_objetivo]

	# Só permite completar o objetivo atual
	if objetivo_atual["id"] != id:
		return

	# Completa o objetivo
	objetivo_atual["completo"] = true

	# Vai para o próximo objetivo
	indice_objetivo += 1

	# Avisa a UI
	objetivo_atualizado.emit()

func objetivo_completo(id: String) -> bool:
	for objetivo in objetivos[fase_atual]:
		if objetivo["id"] == id:
			return objetivo["completo"]

	return false


func obter_objetivo_atual():
	var objetivos_atuais = objetivos[fase_atual]

	if indice_objetivo >= objetivos_atuais.size():
		return null

	return objetivos_atuais[indice_objetivo]



# Estados guardados de cada ambiente

var proximo_spawn := "SpawnCama"

var estados_cenas: Dictionary = {}


func salvar_estado_cena(caminho: String, estado: Dictionary) -> void:
	estados_cenas[caminho] = estado.duplicate(true)


func obter_estado_cena(caminho: String) -> Dictionary:
	return estados_cenas.get(caminho, {}).duplicate(true)
