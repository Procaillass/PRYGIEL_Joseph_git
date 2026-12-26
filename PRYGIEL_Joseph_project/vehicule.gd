class_name Vehicule
extends Sprite2D

var vitesse: float = 100.0
var sens: int = 1
var limite_sortie: float


func _process(delta: float) -> void:
	# avance
	position.x += vitesse * sens * delta

	# sortie écran
	if sens == 1 and position.x > limite_sortie:
		queue_free()

	elif sens == -1 and position.x < limite_sortie:
		queue_free()
