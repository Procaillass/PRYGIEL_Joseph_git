extends CanvasLayer

@onready var message: Label = $Message
@onready var player = $"../Player"


func _ready() -> void:
	message.hide()
	player.game_over.connect(afficher_game_over)


func afficher_game_over() -> void:
	# pause jeu
	message.show()
	get_tree().paused = true


func _input(event: InputEvent) -> void:
	if message.visible and event.is_action_pressed("restart"):
		get_tree().paused = false
		get_tree().reload_current_scene()
