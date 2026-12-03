<p align="center">
  <img src="PRYGIEL_Joseph_project/Images/Animals/frog.png" width="104" alt="Grenouille de FroggyTheFrog">
</p>

<h1 align="center">FroggyTheFrog</h1>

<p align="center">Un jeu de traversée en 2D sous Godot 4.7, réalisé par Joseph Prygiel pour le cours d’Outils créatifs.</p>

<p align="center">
  <a href="https://app.notion.com/p/Projet-de-jeu-Cours-Outils-Cr-atifs-3f0c02a8915f80c78ecdc494d6de047c?source=copy_link"><strong>Journal de suivi sur Notion</strong></a>
  · <a href="#lancer-le-jeu">Lancer le jeu</a>
  · <a href="#critères-du-cours">Critères du cours</a>
</p>

## Le jeu

Guide la grenouille jusqu’à l’autre côté de la route. Cinq voies font circuler des obstacles dans les deux sens, avec une zone de repos au milieu. Une collision déclenche l’écran de fin de partie. La zone d’arrivée est en place et la validation de la victoire reste à implémenter.

## Lancer le jeu

1. Récupère le dépôt sur ton ordinateur.
2. Dans Godot 4.7, importe [`PRYGIEL_Joseph_project/project.godot`](PRYGIEL_Joseph_project/project.godot).
3. Lance le jeu avec **F5**.

| Touche | Action |
| --- | --- |
| **←** et **→** | Se déplacer le long d’une rangée |
| **↑** et **↓** | Passer à la rangée voisine |
| **R** | Recommencer après une collision |

## Critères du cours

**Remise le 27 décembre 2026.** Le tableau indique où retrouver chaque notion dans le projet pour préparer le rapport.

| Critère | Exemple dans le projet |
| --- | --- |
| Modifier les coordonnées d’un objet en code | Déplacement de la grenouille avec `global_position` dans [`player.gd`](PRYGIEL_Joseph_project/player.gd) |
| Paramètre réglable à l’extérieur du nœud | Vitesse, intervalle, sens et texture exposés dans [`spawner.gd`](PRYGIEL_Joseph_project/spawner.gd) |
| Input paramétré | Action `restart` définie dans le projet et utilisée dans [`gameover.gd`](PRYGIEL_Joseph_project/gameover.gd) |
| Condition `if` | Sens de circulation choisi à la création d’un véhicule dans [`spawner.gd`](PRYGIEL_Joseph_project/spawner.gd) |
| Boucle `for` | Positionnement des rangées dans [`rows.gd`](PRYGIEL_Joseph_project/rows.gd) |
| Classe avec une variable et une fonction membres | Classe `Vehicule`, variable `vitesse` et fonction `_process()` dans [`vehicule.gd`](PRYGIEL_Joseph_project/vehicule.gd) |
| Énumération `enum` | `Sens` avec `DROITE` et `GAUCHE` dans [`spawner.gd`](PRYGIEL_Joseph_project/spawner.gd) |
| Signal connecté et émis | `game_over` émis dans [`player.gd`](PRYGIEL_Joseph_project/player.gd) et connecté dans [`gameover.gd`](PRYGIEL_Joseph_project/gameover.gd) |

Le rapport doit porter le nom `PRYGIEL_Joseph_rapport.pdf`.

## Crédits

Sprites des animaux par Kenney, [Animal Pack Remastered](https://kenney.nl/assets/animal-pack-remastered), sous licence [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).

## Démonstration vidéo

[Voir la démo de FroggyTheFrog (MP4)](docs/demo-froggythefrog.mp4)
