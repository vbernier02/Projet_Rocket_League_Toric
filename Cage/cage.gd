extends Area3D

@onready var score_label = get_node("/root/RL/player/boost_ui/score_label")

var compteur = 0

func _ready() -> void:
	score_label.text = "Score : 0"

func compteur_but(new_compteur: int) -> void:
	compteur = new_compteur
	score_label.text = "Score : " + str(compteur)

func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("balle"):
		compteur_but(compteur + 1)
		print(compteur)
