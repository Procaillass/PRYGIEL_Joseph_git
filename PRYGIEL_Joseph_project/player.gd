extends Node2D
signal game_over

@export var vitesse: float = 200.0
@export var rows: Node2D
@export var sprite_2d_frog: Sprite2D

var ligne_actuelle: int = 0
var demi_largeur: float = 0.0
var largeur_ecran: float = 0.0
var est_mort: bool = false

func _ready() -> void:
	if rows == null or sprite_2d_frog == null:
		push_error("Rows ou Sprite2D_frog non assigné !")
		set_process(false)
		return

	if sprite_2d_frog.texture == null or rows.get_child_count() == 0:
		push_error("Texture manquante ou aucune rangée !")
		set_process(false)
		return

	# Initialisation du sprite
	sprite_2d_frog.centered = true
	sprite_2d_frog.position = Vector2.ZERO

	# Départ sur la dernière rangée
	ligne_actuelle = rows.get_child_count() - 1

	adapter_taille()
	get_viewport().size_changed.connect(adapter_taille)
	
	var hitbox = sprite_2d_frog.get_node("Hitbox")
	hitbox.area_entered.connect(_on_collision)

func _on_collision(_area: Area2D) -> void:
	if est_mort:
		return

	est_mort = true
	game_over.emit()
	print("GAME OVER")

func adapter_taille() -> void:
	# Récupérer la hauteur réelle d'une rangée
	var rangee = rows.get_child(0) as ColorRect

	if rangee == null:
		return

	var hauteur_rangee = rangee.get_global_rect().size.y

	# Adapter proportionnellement le sprite
	var hauteur_texture = sprite_2d_frog.texture.get_height()
	var echelle = hauteur_rangee / (hauteur_texture * abs(global_scale.y))

	sprite_2d_frog.scale = Vector2.ONE * echelle

	# Mettre à jour les limites horizontales
	largeur_ecran = get_viewport_rect().size.x

	demi_largeur = (
		sprite_2d_frog.get_rect().size.x
		* abs(sprite_2d_frog.global_scale.x)
		/ 2.0
	)

	# Recentrer dans la rangée actuelle
	centrer_sur_rangee()

	# Garder le joueur dans les limites horizontales
	global_position.x = clampf(
		global_position.x,
		demi_largeur,
		largeur_ecran - demi_largeur
	)


func centrer_sur_rangee() -> void:
	var rangee = rows.get_child(ligne_actuelle) as ColorRect

	if rangee == null:
		return

	global_position.y = rangee.get_global_rect().get_center().y


func _process(delta: float) -> void:
	# Déplacement horizontal fluide et limité
	var direction = Input.get_axis("ui_left", "ui_right")

	global_position.x = clampf(
		global_position.x + direction * vitesse * delta,
		demi_largeur,
		largeur_ecran - demi_largeur
	)

	# Déplacement vertical par rangée
	if Input.is_action_just_pressed("ui_up"):
		ligne_actuelle = maxi(ligne_actuelle - 1, 0)
		centrer_sur_rangee()

	elif Input.is_action_just_pressed("ui_down"):
		ligne_actuelle = mini(
			ligne_actuelle + 1,
			rows.get_child_count() - 1
		)
		centrer_sur_rangee()
