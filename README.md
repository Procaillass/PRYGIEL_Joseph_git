# FroggyTheFrog

![Sprite de la grenouille](https://raw.githubusercontent.com/Procaillass/PRYGIEL_Joseph_git/main/PRYGIEL_Joseph_project/Images/Animals/frog.png)

Jeu de traversée en 2D sous **Godot**, réalisé par **Joseph Prygiel** pour le cours d’Outils créatifs B1L1 JV HD 20206-2027.

[**Journal de suivi sur Notion**](https://app.notion.com/p/Projet-de-jeu-Cours-Outils-Cr-atifs-3f0c02a8915f80c78ecdc494d6de047c) 

## Le jeu

Partir du bas de l’écran et guider la grenouille jusqu’à l'autre rive. Cinq voies font circuler des animaux dans les deux sens avec une zone de repos au milieu.

- **En place** · Déplacements, obstacles à vitesse variable, collisions et redémarrage après un Game Over.
- **À terminer** · La condition de victoire.

## Tester le prototype

1. [Télécharger**Télécharger le projet complet (.zip)**](https://github.com/Procaillass/PRYGIEL_Joseph_git/archive/refs/heads/main.zip).
2. Extraire du ZIP dans un **nouveau dossier dédié** puis ouvrir le sous-dossier `PRYGIEL_Joseph_project`.
3. Dans le gestionnaire de projets de **Godot**, cliquer sur **Importer** et sélectionner le fichier `project.godot` de ce sous-dossier.
4. Lancer le jeu avec **F5**.

Le fichier `project.godot` doit rester avec `main.tscn`, les scripts et le dossier `Images`. À la première ouverture, Godot génère automatiquement son cache `.godot` dans le dossier du projet.

| Commandes | Action |
| --- | --- |
| ← / → | Se déplacer le long d’une rangée |
| ↑ / ↓ | Passer à la rangée voisine |
| R | Recommencer après une collision |

## Critères du cours

| Critère | Où le retrouver |
| --- | --- |
| Modification des coordonnées en code | Déplacement de la grenouille avec `global_position` dans [player.gd](PRYGIEL_Joseph_project/player.gd) |
| Paramètre réglable à l’extérieur du nœud | Vitesse, intervalle, sens et texture exposés dans [spawner.gd](PRYGIEL_Joseph_project/spawner.gd) |
| Input paramétré | Action `restart` dans [project.godot](PRYGIEL_Joseph_project/project.godot), utilisée dans [gameover.gd](PRYGIEL_Joseph_project/gameover.gd) |
| Condition `if` | Choix du sens de circulation dans [spawner.gd](PRYGIEL_Joseph_project/spawner.gd) |
| Boucle `for` | Positionnement des rangées dans [rows.gd](PRYGIEL_Joseph_project/rows.gd) |
| Classe avec une variable et une fonction membres | Classe `Vehicule`, variable `vitesse` et fonction `_process()` dans [vehicule.gd](PRYGIEL_Joseph_project/vehicule.gd) |
| Énumération `enum` | `Sens` avec `DROITE` et `GAUCHE` dans [spawner.gd](PRYGIEL_Joseph_project/spawner.gd) |
| Signal connecté et émis | `game_over` émis dans [player.gd](PRYGIEL_Joseph_project/player.gd) et connecté dans [gameover.gd](PRYGIEL_Joseph_project/gameover.gd) |

## Crédits

Sprites des animaux par Kenney, [Animal Pack Remastered](https://kenney.nl/assets/animal-pack-remastered), sous licence [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).

Présentation de la page Github [https://readme.so/](https://readme.so/).

## Démonstration vidéo

[**Voir la démo de FroggyTheFrog** (MP4)](docs/demo-froggythefrog.mp4)
