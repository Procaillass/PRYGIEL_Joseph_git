# FroggyTheFrog

Petit jeu de traversée en 2D fait avec Godot, par Joseph Prygiel, pour le cours d'Outils créatifs B1L1 JV HD 2026-2027.

Journal de suivi : https://app.notion.com/p/Projet-de-jeu-Cours-Outils-Cr-atifs-3f0c02a8915f80c78ecdc494d6de047c

## Le jeu

La grenouille part du bas de l'écran et doit arriver de l'autre côté. Cinq voies font circuler des animaux dans les deux sens, avec une zone de repos au milieu.

Ce qui marche : les déplacements, les animaux qui traversent à des vitesses différentes, les collisions et le redémarrage après un game over. Il reste la condition de victoire à terminer.

## Tester

Télécharger le projet : https://github.com/Procaillass/PRYGIEL_Joseph_git/archive/refs/heads/main.zip

Extraire le zip dans un nouveau dossier, puis dans Godot cliquer sur Importer et choisir le fichier project.godot du dossier PRYGIEL_Joseph_project. Lancer avec F5.

Le fichier project.godot doit rester avec main.tscn, les scripts et le dossier Images. À la première ouverture, Godot crée tout seul son dossier .godot.

Contrôles : flèches gauche et droite pour se déplacer le long d'une rangée, flèches haut et bas pour changer de rangée, R pour recommencer après un game over.

## Critères du cours

- modification des coordonnées : déplacement de la grenouille avec global_position dans player.gd
- paramètre réglable à l'extérieur du nœud : vitesse, intervalle, sens et texture dans spawner.gd
- input paramétré : action restart dans project.godot, utilisée dans gameover.gd
- condition if : choix du sens de circulation dans spawner.gd
- boucle for : positionnement des rangées dans rows.gd
- classe avec une variable et une fonction membres : classe Vehicule, variable vitesse et fonction _process() dans vehicule.gd
- énumération enum : Sens avec DROITE et GAUCHE dans spawner.gd
- signal connecté et émis : game_over émis dans player.gd et connecté dans gameover.gd

## Crédits

Sprites des animaux par Kenney, Animal Pack Remastered, licence CC0 1.0 : https://kenney.nl/assets/animal-pack-remastered

## Démo

Vidéo de démonstration : docs/demo-froggythefrog.mp4
