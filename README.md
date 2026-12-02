# FroggyTheFrog

Prototype 2D réalisé sous Godot pour le cours d’Outils créatifs. Le but est de guider une grenouille depuis sa zone de départ jusqu’à l’autre côté de la route.

## Jouer au prototype

1. Dans Godot 4.7, importe le fichier [`PRYGIEL_Joseph_project/project.godot`](PRYGIEL_Joseph_project/project.godot).
2. Lance le jeu avec **F5**.
3. Utilise **←** et **→** pour te déplacer le long d’une rangée, puis **↑** et **↓** pour passer à la rangée voisine.

## État du projet

La scène principale dispose huit rangées, dont une zone de départ, une zone de repos et une rangée d’arrivée. La grenouille s’ajuste à la hauteur des rangées et reste dans les limites de l’écran.

Le prochain jalon consiste à faire circuler un premier animal sur une voie, puis à l’instancier avec un générateur réutilisable. Les collisions et la validation de l’arrivée restent à implémenter.

## Suivi du cours

La remise est prévue le **27 décembre 2026**. Les huit critères ci-dessous seront vérifiés avant le rendu.

[Journal de suivi du projet sur Notion](https://app.notion.com/p/Projet-de-jeu-Cours-Outils-Cr-atifs-3f0c02a8915f80c78ecdc494d6de047c?source=copy_link)

- [ ] Modification des coordonnées d’un objet de la scène en code
- [ ] Paramètre réglable à l’extérieur du nœud
- [ ] Input paramétré
- [ ] Condition `if`
- [ ] Boucle `for`
- [ ] Classe avec une variable membre et une fonction membre
- [ ] Énumération (`enum`)
- [ ] Signal connecté et émis

## Historique Git

Chaque commit commence par un type entre accolades, suivi des changements apportés. Par exemple, `{AJOUT} Ajoute un générateur d’obstacles pour la première voie`.

## Crédits

Sprites des animaux par Kenney, [Animal Pack Remastered](https://kenney.nl/assets/animal-pack-remastered), sous licence [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).
