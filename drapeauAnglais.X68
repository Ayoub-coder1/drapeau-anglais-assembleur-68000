        ORG    $1000

MENU_PRINCIPAL:
        LEA     MSG_DEBUT,A0 ;A0 contient l'adresse de premier caractere
        JSR     AFFCHAINE
        JSR     SAISCAR ;il lit un caractère de clavier dans D1
        CMP.B   #'1',D1 ; verification de choix (il doit etre entre 1 et 4)
        BLT     MENU_ERREUR
        CMP.B   #'4',D1
        BGT     MENU_ERREUR
        CMP     #'1',D1
        BEQ     JEU_3X3_2V2 ;si le choix egal à 1 alors 2V2 en grille 3X3
        CMP     #'2',D1
        BEQ     JEU_3X3_ORDI ;si le choix egal à 2 alors JVO en grille 3X3
        CMP     #'3',D1
        BEQ     JEU_5X5_2V2 ;si le choix egal à 3 alors 2V2 en grille 5X5
        CMP     #'4',D1
        BEQ     JEU_5X5_ORDI ;si le choix egal à 4 alors JVO en grille 5X5


MENU_ERREUR:
        LEA     MSG_DERREUR,A0 
        JSR     AFFCHAINE ;affichage de message d'erreur
        BRA MENU_PRINCIPAL ;recommencer 


; ============================================================
;   MODE 3x3 — 2 JOUEURS
; ============================================================

JEU_3X3_2V2:
        MOVE.B  #0,TOUR ;initialisation de nombre de tour à 0
        MOVE.B  #1,JOUEUR ;initialisation le joueur à 1 c'est le joueur X qui commence

        JSR     AFF_GRILLE_3X3 ;affichage de grille initialisée

BOUCLE_3X3_2V2:
        LEA     MSG,A0  
        JSR     AFFCHAINE ;affichage de message pour choisir une case

        JSR SAISCAR ;lire le choix de la case (un caractere en ASCII)

        SUB.B   #$30,D1 ;conversion de l'ASCII en un chiffre
        SUB.B   #1,D1 ;pour avoir des indices 0...8 

        CMP.B   #0,D1 ;D1 contient maintenant un indice de la case entre 0 et 8
        BLT     BOUCLE_3X3_2V2 ;si Less Then alors on retourne a la boucle pour redemander une case
        CMP.B   #8,D1
        BGT     BOUCLE_3X3_2V2 ;si Greater Then alors on retourne a la boucle egalement pour redemander la case

        LEA     TAB,A0 
        ADDA.W  D1,A0 ;A0 contient l'adresse de la case choisie
        
        ;verification de la case si elle est disponible si oui on retourne a la boucle
        
        CMP.B   #'X',(A0) 
        BEQ     BOUCLE_3X3_2V2
        CMP.B   #'O',(A0)
        BEQ     BOUCLE_3X3_2V2
        
        CMP.B   #1,JOUEUR 
        BNE     JOUEUR_O_3X3_2V2 ;si la variable JOUEUR <> 1 alors c'est au joueur O de jouer
        MOVE.B  #'X',(A0) ;on place X dans la case
        ADD.B   #1,JOUEUR on incremente le 1 (passer au joueur O)
        BRA     TOUR_SUIVANT_3X3_2V2 

JOUEUR_O_3X3_2V2:
        MOVE.B  #'O',(A0) ;on place O dans la case
        SUB.B   #1,JOUEUR ;on decremente le 2  (passer au joueur X)

TOUR_SUIVANT_3X3_2V2:
        ADD.B   #1,TOUR ;a chaque coup valide, on augmente le nombre de coups joués
        JSR     AFF_GRILLE_3X3 ;reaffichage de la grille

        JSR     TEST_GAGNANT_3X3 ;appeler la routine TEST_GAGNANT_3X3 pour verifier s'il y a un gagnant
        CMP.B   #1,D5
        BEQ     FIN_PARTIE_3X3_2V2 ;si un joueur a gagné ,le jeu s'arrête 

        CMP.B   #9,TOUR
        BEQ     FIN ;si la grille est remplie sans avoir un gangnt, le jeu s'arrête aussi
        BRA     BOUCLE_3X3_2V2

FIN_PARTIE_3X3_2V2:
        CMP.B #1,JOUEUR
        BEQ FIN_3X3_2V2_2
        LEA     MSG_JOUEUR1,A0
        JSR     AFFCHAINE
        JSR FINPRG ;FIN DE PROGRAMME
        
FIN_3X3_2V2_2:
        LEA     MSG_JOUEUR2,A0
        JSR     AFFCHAINE
        JSR FINPRG


; ============================================================
;   AFFICHAGE GRILLE 3x3
; ============================================================

AFF_GRILLE_3X3:
        LEA     LINE2,A0 
        JSR     AFFCHAINE ;affichage de premiere ligne 
        
        LEA     TAB,A0
        MOVE.B  0(A0),D1 ;on copie le contenu de la premiere case dans D1
        JSR     AFF_CASE_3X3 ;affichage de case sous forme: | <valeur>
        MOVE.B  1(A0),D1
        JSR     AFF_CASE_3X3
        MOVE.B  2(A0),D1
        JSR     AFF_CASE_3X3
        JSR     AFF_FIN_LIGNE_3X3 ;fermer la ligne avec |

        LEA     LINE,A0 ;LINE c'est la chaine pour la séparation entre les lignes de la grille
        JSR     AFFCHAINE

        LEA     TAB,A0
        MOVE.B  3(A0),D1
        JSR     AFF_CASE_3X3
        MOVE.B  4(A0),D1
        JSR     AFF_CASE_3X3
        MOVE.B  5(A0),D1
        JSR     AFF_CASE_3X3
        JSR     AFF_FIN_LIGNE_3X3

        LEA     LINE,A0
        JSR     AFFCHAINE

        LEA     TAB,A0
        MOVE.B  6(A0),D1
        JSR     AFF_CASE_3X3
        MOVE.B  7(A0),D1
        JSR     AFF_CASE_3X3
        MOVE.B  8(A0),D1
        JSR     AFF_CASE_3X3
        JSR     AFF_FIN_LIGNE_3X3

        LEA     LINE,A0
        JSR     AFFCHAINE
        RTS


AFF_CASE_3X3:
        MOVE.B  D1,D7       ; sauvegarde le caractère à afficher (X ou O)
        
        MOVE.B  #'|',D1     ; afficher le séparateur |
        JSR     AFFCAR

        MOVE.B  #' ',D1     ; afficher un espace
        JSR     AFFCAR

        MOVE.B  D7,D1       ; afficher le caractère du joueur
        JSR     AFFCAR

        MOVE.B  #' ',D1     ; afficher un autre espace
        JSR     AFFCAR

        RTS



AFF_FIN_LIGNE_3X3:
        MOVE.B  #'|',D1    ; afficher le séparateur final de la ligne
        JSR     AFFCAR

        MOVE.B  #13,D1     ; retour chariot (CR)
        JSR     AFFCAR

        MOVE.B  #10,D1     ; saut de ligne (LF)
        JSR     AFFCAR

        RTS


; ============================================================
;   TEST GAGNANT 3x3
; ============================================================

TEST_GAGNANT_3X3:
        LEA     TAB,A0
        
        ; Ligne 1 (0,1,2)
        MOVE.B  (A0),D0  ; charger la case 0 dans D0 
        CMP.B   1(A0),D0 ; comparer case 1 avec case 0
        BNE     TEST_LIGNE2_3X3 ;si différent,on passe à la ligne 2
        CMP.B   2(A0),D0 ; comparer case 2 avec case 0
        BNE     TEST_LIGNE2_3X3 ;si différent, passer à la ligne 2
        MOVE.B  #1,D5 ;Si toutes identiques ? gagnant
        RTS ;retour

TEST_LIGNE2_3X3:
        MOVE.B  3(A0),D0 ; charger la case 3 dans D0
        CMP.B   4(A0),D0
        BNE     TEST_LIGNE3_3X3
        CMP.B   5(A0),D0
        BNE     TEST_LIGNE3_3X3
        MOVE.B  #1,D5
        RTS

TEST_LIGNE3_3X3:
        MOVE.B  6(A0),D0 ; Case 6 dans D0
        CMP.B   7(A0),D0
        BNE     TEST_COLONNE1_3X3
        CMP.B   8(A0),D0
        BNE     TEST_COLONNE1_3X3
        MOVE.B  #1,D5
        RTS

TEST_COLONNE1_3X3:
        MOVE.B  (A0),D0
        CMP.B   3(A0),D0
        BNE     TEST_COLONNE2_3X3
        CMP.B   6(A0),D0
        BNE     TEST_COLONNE2_3X3
        MOVE.B  #1,D5
        RTS

TEST_COLONNE2_3X3:
        MOVE.B  1(A0),D0
        CMP.B   4(A0),D0
        BNE     TEST_COLONNE3_3X3
        CMP.B   7(A0),D0
        BNE     TEST_COLONNE3_3X3
        MOVE.B  #1,D5
        RTS

TEST_COLONNE3_3X3:
        MOVE.B  2(A0),D0
        CMP.B   5(A0),D0
        BNE     TEST_DIAGONALE1_3X3
        CMP.B   8(A0),D0
        BNE     TEST_DIAGONALE1_3X3
        MOVE.B  #1,D5
        RTS

TEST_DIAGONALE1_3X3:
        MOVE.B  (A0),D0
        CMP.B   4(A0),D0
        BNE     TEST_DIAGONALE2_3X3
        CMP.B   8(A0),D0
        BNE     TEST_DIAGONALE2_3X3
        MOVE.B  #1,D5
        RTS

TEST_DIAGONALE2_3X3:
        MOVE.B  2(A0),D0
        CMP.B   4(A0),D0
        BNE     AUCUN_GAGNANT_3X3
        CMP.B   6(A0),D0
        BNE     AUCUN_GAGNANT_3X3
        MOVE.B  #1,D5
        RTS

AUCUN_GAGNANT_3X3:
        MOVE.B  #0,D5
        RTS
; ============================================================
;   MODE 3x3 — CONTRE ORDINATEUR
; ============================================================

JEU_3X3_ORDI:

DEMARRAGE_3X3_ORDI:
        MOVE.B #0,TOUR
        MOVE.B #1,JOUEUR

        JSR AFF_GRILLE_3X3

BOUCLE_3X3_ORDI:
        CMP.B #2,JOUEUR
        BEQ SUITE
        LEA MSG,A0
        JSR AFFCHAINE
SUITE:
        CMP.B #1,JOUEUR
        BNE COUP_ORDI_3X3

        JSR SAISCAR

        SUB.B #$30,D1
        SUB.B #1,D1
        JSR VERIF_COUP_3X3_ORDI
        
COUP_ORDI_3X3:
        JSR RANDOM
        SUB.B #1,D1

VERIF_COUP_3X3_ORDI:
        CMP.B #0,D1
        BLT BOUCLE_3X3_ORDI
        CMP.B #8,D1
        BGT BOUCLE_3X3_ORDI

        LEA TAB,A0
        ADDA.W D1,A0

        CMP.B #'X',(A0)
        BEQ BOUCLE_3X3_ORDI
        CMP.B #'O',(A0)
        BEQ BOUCLE_3X3_ORDI

        CMP.B #1,JOUEUR
        BNE JOUEUR_O_3X3_ORDI
        MOVE.B #'X',(A0)
        ADD.B #1,JOUEUR
        BRA TOUR_SUIVANT_3X3_ORDI

JOUEUR_O_3X3_ORDI:
        MOVE.B #'O',(A0)
        SUB.B #1,JOUEUR

TOUR_SUIVANT_3X3_ORDI:
        ADD.B #1,TOUR
        JSR AFF_GRILLE_3X3

        JSR TEST_GAGNANT_3X3
        CMP.B #1,D5
        BEQ FIN_PARTIE_3X3_ORDI

        CMP.B #9,TOUR
        BEQ FIN

        BRA BOUCLE_3X3_ORDI

FIN_PARTIE_3X3_ORDI:
        CMP.B #1,JOUEUR
        BEQ FIN_PARTIE_3X3_ORDI_2
        LEA     MSG_JOUEUR1,A0
        JSR     AFFCHAINE
        JSR FINPRG
        RTS
FIN_PARTIE_3X3_ORDI_2:
        LEA     MSG_ORDINATEUR,A0
        JSR     AFFCHAINE
        JSR FINPRG
        
; ============================================================
;   MODE 5x5 — 2 JOUEURS
; ============================================================

JEU_5X5_2V2:

DEMARRAGE_5X5_2V2:
        MOVE.B #0,TOUR
        MOVE.B #1,JOUEUR

        JSR AFF_GRILLE_5X5

BOUCLE_5X5_2V2:
        LEA MSG,A0
        JSR AFFCHAINE

        JSR SAISCAR

        SUB.B #96,D1
        SUB.B #1,D1

        CMP.B #0,D1
        BLT BOUCLE_5X5_2V2
        CMP.B #24,D1
        BGT BOUCLE_5X5_2V2

        LEA TAB5X5,A0
        ADDA.W D1,A0

        CMP.B #'X',(A0)
        BEQ BOUCLE_5X5_2V2
        CMP.B #'O',(A0)
        BEQ BOUCLE_5X5_2V2

        CMP.B #1,JOUEUR
        BNE JOUEUR_O_5X5_2V2
        MOVE.B #'X',(A0)
        ADD.B #1,JOUEUR
        BRA TOUR_SUIVANT_5X5_2V2

JOUEUR_O_5X5_2V2:
        MOVE.B #'O',(A0)
        SUB.B #1,JOUEUR

TOUR_SUIVANT_5X5_2V2:
        ADD.B #1,TOUR
        JSR AFF_GRILLE_5X5

        JSR TEST_GAGNANT_5X5
        CMP.B #1,D5
        BEQ FIN_PARTIE_5X5_2V2

        CMP.B #25,TOUR
        BEQ FIN

        BRA BOUCLE_5X5_2V2

FIN_PARTIE_5X5_2V2:
        CMP.B #1,JOUEUR
        BEQ FIN_PARTIE_5X5_2V2_2
        LEA     MSG_JOUEUR1,A0
        JSR     AFFCHAINE
        JMP FINPRG
FIN_PARTIE_5X5_2V2_2:
        LEA     MSG_JOUEUR2,A0
        JSR     AFFCHAINE


; ============================================================
;   AFFICHAGE GRILLE 5x5
; ============================================================

AFF_GRILLE_5X5:
        LEA LINE4,A0
        JSR AFFCHAINE

        LEA TAB5X5,A0
        MOVE.B 0(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 1(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 2(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 3(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 4(A0),D1
        JSR AFF_CASE_5X5
        JSR AFF_FIN_LIGNE_5X5

        LEA LINE3,A0
        JSR AFFCHAINE

        LEA TAB5X5,A0
        MOVE.B 5(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 6(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 7(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 8(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 9(A0),D1
        JSR AFF_CASE_5X5
        JSR AFF_FIN_LIGNE_5X5

        LEA LINE3,A0
        JSR AFFCHAINE

        LEA TAB5X5,A0
        MOVE.B 10(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 11(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 12(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 13(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 14(A0),D1
        JSR AFF_CASE_5X5
        JSR AFF_FIN_LIGNE_5X5

        LEA LINE3,A0
        JSR AFFCHAINE

        LEA TAB5X5,A0
        MOVE.B 15(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 16(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 17(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 18(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 19(A0),D1
        JSR AFF_CASE_5X5
        JSR AFF_FIN_LIGNE_5X5

        LEA LINE3,A0
        JSR AFFCHAINE

        LEA TAB5X5,A0
        MOVE.B 20(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 21(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 22(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 23(A0),D1
        JSR AFF_CASE_5X5
        MOVE.B 24(A0),D1
        JSR AFF_CASE_5X5
        JSR AFF_FIN_LIGNE_5X5

        LEA LINE3,A0
        JSR AFFCHAINE
        RTS


AFF_CASE_5X5:
        MOVE.B D1,D7
        MOVE.B #'|',D1
        MOVEQ #6,D0
        TRAP #15
        MOVE.B #' ',D1
        MOVEQ #6,D0
        TRAP #15
        MOVE.B D7,D1
        MOVEQ #6,D0
        TRAP #15
        MOVE.B #' ',D1
        MOVEQ #6,D0
        TRAP #15
        RTS


AFF_FIN_LIGNE_5X5:
        MOVE.B #'|',D1
        MOVEQ #6,D0
        TRAP #15
        MOVE.B #13,D1
        MOVEQ #6,D0
        TRAP #15
        MOVE.B #10,D1
        MOVEQ #6,D0
        TRAP #15
        RTS


; ============================================================
;   TEST GAGNANT 5x5
; ============================================================

TEST_GAGNANT_5X5:
        LEA TAB5X5,A0

; ======== LIGNES ========

TEST_LIGNE1_5X5:
        MOVE.B  (A0),D0
        CMP.B   1(A0),D0
        BNE     TEST_LIGNE2_5X5
        CMP.B   2(A0),D0
        BNE     TEST_LIGNE2_5X5
        CMP.B   3(A0),D0
        BNE     TEST_LIGNE2_5X5
        CMP.B   4(A0),D0
        BNE     TEST_LIGNE2_5X5
        MOVE.B  #1,D5
        RTS

TEST_LIGNE2_5X5:
        MOVE.B  5(A0),D0
        CMP.B   6(A0),D0
        BNE     TEST_LIGNE3_5X5
        CMP.B   7(A0),D0
        BNE     TEST_LIGNE3_5X5
        CMP.B   8(A0),D0
        BNE     TEST_LIGNE3_5X5
        CMP.B   9(A0),D0
        BNE     TEST_LIGNE3_5X5
        MOVE.B  #1,D5
        RTS

TEST_LIGNE3_5X5:
        MOVE.B 10(A0),D0
        CMP.B  11(A0),D0
        BNE    TEST_LIGNE4_5X5
        CMP.B  12(A0),D0
        BNE    TEST_LIGNE4_5X5
        CMP.B  13(A0),D0
        BNE    TEST_LIGNE4_5X5
        CMP.B  14(A0),D0
        BNE    TEST_LIGNE4_5X5
        MOVE.B #1,D5
        RTS

TEST_LIGNE4_5X5:
        MOVE.B 15(A0),D0
        CMP.B  16(A0),D0
        BNE    TEST_LIGNE5_5X5
        CMP.B  17(A0),D0
        BNE    TEST_LIGNE5_5X5
        CMP.B  18(A0),D0
        BNE    TEST_LIGNE5_5X5
        CMP.B  19(A0),D0
        BNE    TEST_LIGNE5_5X5
        MOVE.B #1,D5
        RTS

TEST_LIGNE5_5X5:
        MOVE.B 20(A0),D0
        CMP.B  21(A0),D0
        BNE    TEST_COLONNE1_5X5
        CMP.B  22(A0),D0
        BNE    TEST_COLONNE1_5X5
        CMP.B  23(A0),D0
        BNE    TEST_COLONNE1_5X5
        CMP.B  24(A0),D0
        BNE    TEST_COLONNE1_5X5
        MOVE.B #1,D5
        RTS


; ======== COLONNES ========

TEST_COLONNE1_5X5:
        MOVE.B  (A0),D0
        CMP.B   5(A0),D0
        BNE     TEST_COLONNE2_5X5
        CMP.B  10(A0),D0
        BNE     TEST_COLONNE2_5X5
        CMP.B  15(A0),D0
        BNE     TEST_COLONNE2_5X5
        CMP.B  20(A0),D0
        BNE     TEST_COLONNE2_5X5
        MOVE.B #1,D5
        RTS

TEST_COLONNE2_5X5:
        MOVE.B  1(A0),D0
        CMP.B   6(A0),D0
        BNE     TEST_COLONNE3_5X5
        CMP.B  11(A0),D0
        BNE     TEST_COLONNE3_5X5
        CMP.B  16(A0),D0
        BNE     TEST_COLONNE3_5X5
        CMP.B  21(A0),D0
        BNE     TEST_COLONNE3_5X5
        MOVE.B #1,D5
        RTS

TEST_COLONNE3_5X5:
        MOVE.B  2(A0),D0
        CMP.B   7(A0),D0
        BNE     TEST_COLONNE4_5X5
        CMP.B  12(A0),D0
        BNE     TEST_COLONNE4_5X5
        CMP.B  17(A0),D0
        BNE     TEST_COLONNE4_5X5
        CMP.B  22(A0),D0
        BNE     TEST_COLONNE4_5X5
        MOVE.B #1,D5
        RTS

TEST_COLONNE4_5X5:
        MOVE.B  3(A0),D0
        CMP.B   8(A0),D0
        BNE     TEST_COLONNE5_5X5
        CMP.B  13(A0),D0
        BNE     TEST_COLONNE5_5X5
        CMP.B  18(A0),D0
        BNE     TEST_COLONNE5_5X5
        CMP.B  23(A0),D0
        BNE     TEST_COLONNE5_5X5
        MOVE.B #1,D5
        RTS

TEST_COLONNE5_5X5:
        MOVE.B  4(A0),D0
        CMP.B   9(A0),D0
        BNE     TEST_DIAGONALE1_5X5
        CMP.B  14(A0),D0
        BNE     TEST_DIAGONALE1_5X5
        CMP.B  19(A0),D0
        BNE     TEST_DIAGONALE1_5X5
        CMP.B  24(A0),D0
        BNE     TEST_DIAGONALE1_5X5
        MOVE.B #1,D5
        RTS


; ======== DIAGONALES ========

TEST_DIAGONALE1_5X5:
        MOVE.B  (A0),D0
        CMP.B   6(A0),D0
        BNE     TEST_DIAGONALE2_5X5
        CMP.B  12(A0),D0
        BNE     TEST_DIAGONALE2_5X5
        CMP.B  18(A0),D0
        BNE     TEST_DIAGONALE2_5X5
        CMP.B  24(A0),D0
        BNE     TEST_DIAGONALE2_5X5
        MOVE.B #1,D5
        RTS

TEST_DIAGONALE2_5X5:
        MOVE.B  4(A0),D0
        CMP.B   8(A0),D0
        BNE     AUCUN_GAGNANT_5X5
        CMP.B  12(A0),D0
        BNE     AUCUN_GAGNANT_5X5
        CMP.B  16(A0),D0
        BNE     AUCUN_GAGNANT_5X5
        CMP.B  20(A0),D0
        BNE     AUCUN_GAGNANT_5X5
        MOVE.B #1,D5
        RTS

AUCUN_GAGNANT_5X5:
        MOVE.B #0,D5
        RTS
; ============================================================
;   MODE 5x5 — CONTRE ORDINATEUR
; ============================================================

JEU_5X5_ORDI:

DEMARRAGE_5X5_ORDI:
        MOVE.B #0,TOUR
        MOVE.B #1,JOUEUR

        JSR AFF_GRILLE_5X5

BOUCLE_5X5_ORDI:
        CMP.B #2,JOUEUR
        BEQ SUITE2
        LEA MSG,A0
        JSR AFFCHAINE
SUITE2:
        CMP.B #1,JOUEUR
        BNE COUP_ORDI_5X5

        JSR SAISCAR
        SUB.B #96,D1
        SUB.B #1,D1
        JSR VERIF_COUP_5X5_ORDI

COUP_ORDI_5X5:
        JSR RANDOM2
        SUB.B #1,D1

VERIF_COUP_5X5_ORDI:
        CMP.B #0,D1
        BLT BOUCLE_5X5_ORDI
        CMP.B #24,D1
        BGT BOUCLE_5X5_ORDI

        LEA TAB5X5,A0
        ADDA.W D1,A0

        CMP.B #'X',(A0)
        BEQ BOUCLE_5X5_ORDI
        CMP.B #'O',(A0)
        BEQ BOUCLE_5X5_ORDI

        CMP.B #1,JOUEUR
        BNE JOUEUR_O_5X5_ORDI
        MOVE.B #'X',(A0)
        ADD.B #1,JOUEUR
        BRA TOUR_SUIVANT_5X5_ORDI

JOUEUR_O_5X5_ORDI:
        MOVE.B #'O',(A0)
        SUB.B #1,JOUEUR

TOUR_SUIVANT_5X5_ORDI:
        ADD.B #1,TOUR
        JSR AFF_GRILLE_5X5

        JSR TEST_GAGNANT_5X5
        CMP.B #1,D5
        BEQ FIN_PARTIE_5X5_ORDI

        CMP.B #25,TOUR
        BEQ FIN

        BRA BOUCLE_5X5_ORDI

FIN_PARTIE_5X5_ORDI:
        CMP.B #1,JOUEUR
        BEQ FIN_PARTIE_5X5_ORDI_2
        LEA     MSG_JOUEUR1,A0
        JSR     AFFCHAINE
        JMP FINPRG
FIN_PARTIE_5X5_ORDI_2:
        LEA     MSG_ORDINATEUR,A0
        JSR     AFFCHAINE
        JSR FINPRG


FIN:
    LEA     MSG_MATCH_NUL,A0
    JSR     AFFCHAINE
    JMP FINPRG
; ============================================================
;   DONNÉES 
; ============================================================

        JMP FINPRG
        INCLUDE 'BIBLIO.X68'


        ORG $600

TAB:        DC.B '1','2','3','4','5','6','7','8','9'
TAB5X5:     DC.B 'a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y'

JOUEUR:     DC.B 1
TOUR:       DC.B 0

MSG_DEBUT:
        DC.B 10,13,'---------MENU PRINCIPALE---------',10,13,10,13
        DC.B 'Entrez 1 pour jouer à deux joueurs sur une grille 3X3.',10,13
        DC.B 'Entrez 2 pour jouer contre l’ordinateur sur une grille 3X3.',10,13
        DC.B 'Entrez 3 pour jouer à deux joueurs sur une grille 5×5.',10,13
        DC.B 'Entrez 4 pour jouer contre un ordinateur en 5X5.',13,10,0
        
MSG_DERREUR:    DC.B 13,10,13,10,' Erreur, entrez un nombre entre 1 et 4 ! ',13,10,0

MSG:    DC.B 10,13,'Choisissez une case: ',0

MSG_JOUEUR1:    DC.B 10,13,' Le joueur X a gagné ! ',10,13,0
MSG_JOUEUR2:    DC.B 10,13,' Le joueur O a gagné ',10,13,0
MSG_ORDINATEUR:    DC.B 10,13,' Vous avez perdu ! ',10,13,0
MSG_MATCH_NUL:    DC.B 10,13,' Match nul ! ',10,13,0



LINE:   DC.B '+---+---+---+',13,10,0
        
LINE2:  DC.B 13,10,'+---+---+---+',13,10,0
        
LINE3:  DC.B '+---+---+---+---+---+',13,10,0
        
LINE4:  DC.B 13,10,'+---+---+---+---+---+',13,10,0

        END $1000


*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
