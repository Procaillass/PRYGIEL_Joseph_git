extends Node2D

enum Sens { DROITE, GAUCHE }

@export var scene_vehicule: PackedScene
@export var vitesse: float = 120.0
@export var intervalle: float = 2.0
@export var sens: Sens = Sens.DROITE
@export var texture_animal: Texture2D

@onready var timer: Timer = $Timer
@onready var route: ColorRect = get_parent() as ColorRect


func _ready() -> void:
	if route == null or scene_vehicule == null:
		return

	timer.wait_time = intervalle
	timer.timeout.connect(creer_vehicule)
	timer.start()


func creer_vehicule() -> void:
	var vehicule = scene_vehicule.instantiate() as Vehicule

	if texture_animal != null:
		vehicule.texture = texture_animal

	# Adapter la taille du véhicule à la route
	var echelle = route.size.y * 0.8 / vehicule.texture.get_height()
	vehicule.scale = Vector2.ONE * echelle

	# Attribuer sa vitesse
	vehicule.vitesse = vitesse

	# Calculer la moitié de sa largeur
	var demi_largeur = vehicule.texture.get_width() * echelle / 2.0

	# Centrer verticalement le véhicule sur la route
	vehicule.position.y = route.size.y / 2.0

	# Définir son sens et son point de départ
	if sens == Sens.DROITE:
		vehicule.sens = 1
		vehicule.position.x = -demi_largeur
		vehicule.limite_sortie = route.size.x + demi_largeur

	else:
		vehicule.sens = -1
		vehicule.position.x = route.size.x + demi_largeur
		vehicule.limite_sortie = -demi_largeur

	# Ajouter le véhicule dans la scène
	add_child(vehicule)
