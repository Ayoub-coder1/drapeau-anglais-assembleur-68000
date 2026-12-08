# ❌⭕ Le Drapeau anglais : morpion en assembleur 68000

Jeu du **Drapeau anglais** (variante du morpion) entièrement programmé en **assembleur Motorola 68000**.
Projet réalisé en binôme dans le cadre d'une SAE en Licence Informatique à l'UPJV.

## Fonctionnalités

Au lancement, le joueur choisit un mode de jeu (1 à 4) :

1. Deux joueurs, grille 3×3
2. Joueur contre l'ordinateur, grille 3×3
3. Deux joueurs, grille 5×5
4. Joueur contre l'ordinateur, grille 5×5

- Le joueur 1 joue les **X**, le joueur 2 ou l'ordinateur joue les **O**
- On choisit une case avec un chiffre de 1 à 9 (grille 3×3) ou une lettre de a à y (grille 5×5)
- Une case déjà prise ne peut pas être rejouée, une saisie invalide est redemandée
- La grille est réaffichée après chaque coup
- Victoire détectée automatiquement (ligne, colonne ou diagonale), ou match nul quand la grille est pleine

## Technologies

- Assembleur Motorola 68000
- Simulateur **EASy68K**

## Structure

| Fichier | Rôle |
|---|---|
| `drapeauAnglais.X68` | Programme principal du jeu |
| `BIBLIO.X68` | Petite bibliothèque d'entrées / sorties (affichage, saisie, fin de programme) |
| `docs/Rapport_de_projet.pdf` | Rapport : consignes, algorithmes, difficultés rencontrées |

## Lancer le projet

1. Installer le simulateur [EASy68K](http://www.easy68k.com/)
2. Ouvrir `drapeauAnglais.X68` dans l'éditeur EASy68K (`BIBLIO.X68` doit être dans le même dossier)
3. Assembler (F9), puis exécuter dans le simulateur

## Auteurs

- Ayoub INSSI
- Melissa (binôme)

L3 Informatique, UPJV
