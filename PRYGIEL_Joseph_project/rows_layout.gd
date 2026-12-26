extends Node2D

func _ready() -> void:
    organiser_rangees()
    get_viewport().size_changed.connect(organiser_rangees)


func organiser_rangees() -> void:
    var rangees: Array[ColorRect] = []

    for enfant in get_children():
        if enfant is ColorRect:
            rangees.append(enfant)

    if rangees.is_empty():
        return

    # taille rangées
    var taille_ecran = get_viewport_rect().size
    var hauteur_rangee = taille_ecran.y / float(rangees.size())

    for i in range(rangees.size()):
        var rangee = rangees[i]
        rangee.position = Vector2(0, i * hauteur_rangee)
        rangee.size = Vector2(taille_ecran.x, hauteur_rangee)
