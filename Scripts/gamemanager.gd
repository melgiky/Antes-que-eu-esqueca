extends Node

var fase_atual := "fase_1"
var indice_objetivo := 0

signal objetivo_atualizado

signal lista_compras_atualizada

signal produto_coletado(produto: String)

signal objetivo_concluido(objetivo: Dictionary)

var concluir_descer_escada_ao_entrar := false

var fotos_coletadas: Array[String] = []

var compras = {
	"leite": false,
	"pao": false,
	"ovo": false,
	"tomate": false,
	"cafe": false
}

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
			"id": "compras",
			"texto": "Faça as compras",
			"completo": false
		}
	],
		"fase_3": [
		{
			"id": "fotos",
			"texto": "Colete as fotos",
			"completo": false
		}
	]
}



func completar_objetivo(id: String):
	var objetivos_atuais = objetivos[fase_atual]

	if indice_objetivo >= objetivos_atuais.size():
		return

	var objetivo_atual = objetivos_atuais[indice_objetivo]

	if objetivo_atual["id"] != id:
		return

	if objetivo_atual["completo"]:
		return

	objetivo_atual["completo"] = true

	# A interface recebe o objetivo que acabou de ser concluído
	objetivo_concluido.emit(objetivo_atual)

func objetivo_completo(id: String) -> bool:
	for fase in objetivos:
		for objetivo in objetivos[fase]:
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
	
func coletar_produto(produto: String) -> bool:
	# Só permite coletar durante a fase das compras
	if fase_atual != "fase_2":
		return false

	# Verifica se o produto existe
	if not compras.has(produto):
		return false

	# Não permite coletar duas vezes
	if compras[produto]:
		return false

	compras[produto] = true
	
	produto_coletado.emit(produto)

	# Avisa a lista para atualizar as checkboxes
	lista_compras_atualizada.emit()

	# Verifica se todos os produtos foram coletados
	if todas_compras_concluidas():
		completar_objetivo("compras")

	return true


func todas_compras_concluidas() -> bool:
	for produto in compras:
		if not compras[produto]:
			return false

	return true
	
func mudar_fase(nova_fase: String) -> void:
	if not objetivos.has(nova_fase):
		return

	fase_atual = nova_fase
	indice_objetivo = 0

	objetivo_atualizado.emit()

func avancar_objetivo() -> void:
	var objetivos_atuais = objetivos[fase_atual]

	if indice_objetivo >= objetivos_atuais.size():
		return

	if not objetivos_atuais[indice_objetivo]["completo"]:
		return

	indice_objetivo += 1

	objetivo_atualizado.emit()
	
func coletar_foto(id_foto: String) -> bool:
	# Evita coletar a mesma fotografia duas vezes
	if fotos_coletadas.has(id_foto):
		return false

	# Registra a fotografia
	fotos_coletadas.append(id_foto)

	# Avisa que uma nova fotografia foi encontrada
	foto_coletada.emit(id_foto)

	return true

signal foto_coletada(id_foto: String)
