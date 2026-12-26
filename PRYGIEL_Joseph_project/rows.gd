@tool
extends Node2D

func _ready() -> void:
	organiser_rangees()
	get_viewport().size_changed.connect(organiser_rangees)


func organiser_rangees() -> void:
	var nombre_rangees = get_child_count()

	if nombre_rangees == 0:
		return

	# taille rangées
	var taille_ecran = get_viewport_rect().size
	var hauteur_rangee = taille_ecran.y / nombre_rangees

	for i in range(nombre_rangees):
		var rangee = get_child(i) as ColorRect

		if rangee == null:
			continue

		rangee.position = Vector2(0, i * hauteur_rangee)
		rangee.size = Vector2(taille_ecran.x, hauteur_rangee)
