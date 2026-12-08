
AFFCAR:
    MOVE #6,D0
    TRAP #15
    RTS
    
SAISCAR:
    MOVE #5,D0
    TRAP #15
    RTS
    
FINPRG:
    MOVE #9,D0
    TRAP #15
    
AFFCHAINE:
POUR:
    MOVE.B (A0)+,D1
    JSR AFFCAR
    CMP.B #0,D1
    BEQ FIN_POUR
    BRA POUR   
FIN_POUR:
    RTS
    
    
    
SAISCHAINE:
    MOVE.L #CHAINE,A0
POUR2:
    JSR SAISCAR
    MOVE.B D1,(A0)+
    CMP.B #$0D,D1
    BEQ FIN_POUR2
    BRA POUR2
FIN_POUR2:
    MOVE.B #0,-(A0) ;Pour retirer le retour à la ligne et finir la chaine par un \0
    MOVE.L #CHAINE,A0
CHAINE: DC.B 20
    RTS
    
;-----------------------------------------------------------
; GET_TIME
; Récupère le nombre de centièmes de secondes depuis minuit
; Retour : D0.L = centièmes de secondes
;-----------------------------------------------------------

GET_TIME:
        MOVE    #8,D0        ; Appel système GET_TIME
        TRAP    #15          ; Résultat dans D1.L
        RTS
RANDOM:
    JSR GET_TIME      ; D1 = centièmes depuis minuit
    MOVE.W D1,D0      ; copie dans D0 pour DIVU
    DIVU #10, D0      ; D0.W = quotient, D0.HI = reste
    SWAP   D0           ; échange  D0.W = reste
    ANDI.L #$FFFF, D0   ; on garde seulement le reste
    MOVE.L  D0,D1
    RTS 

RANDOM2:
    JSR GET_TIME          ; D1 = centièmes depuis minuit
    MOVE.W D1, D0         ; copie dans D0 pour DIVU
    DIVU   #26, D0        ; division par 121
    SWAP   D0             ; D0.W = reste (0–24)
    ANDI.L #$FFFF, D0     ; D0 = reste propre
    MOVE.L D0, D1         ; résultat final dans D1
    RTS
   
    



    




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
