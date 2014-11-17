

;FUNCIONES DEL PLAYER DE FX
;___________________________

;INICIA FX
;REPRODUCE_EFECTO
;FIN_SONIDO


;VARIBLES Y FUNCIONES EXTERNAS
;_____________________________

;TABLA_EFECTOS		DW TABLA DE DIRECCIONES DE LOS EFECTOS
;INTERR			DB 
;EXT_WORD		FUNCION DE EXTRACCION DE LA DIRECCION DEL FX POR Nº DE ORDEN


; *** AJUSTAR CANAL DE EFECTOS ANTES DE INICIAR EL REPRODUCTOR / CANAL C POR DEFECTO
; *** LLAMAR EN CADA INTERRUPCION

; VARIABLES
;___________

;INTERR:         DB     00              ;INTERRUPTORES 1=ON 0=OFF       
                                        ;BIT 0=CARGA CANCION ON/OFF
                                        ;BIT 1=PLAYER ON/OFF
                                        ;BIT 2=SONIDOS ON/OFF
                                        
					;BIT 3=EFECTOS ON/OFF 
/*
SFX_0		EQU	0		;DEFINICION DE LOS SFX'S
SFX_1		EQU	1
SFX_DOWN	EQU	2
SFX_UP		EQU	3
SFX_MENU	EQU	4
*/

SFX_CURSOR_UPDOWN		EQU	0
SFX_CURSOR_LEFTRIGHT	EQU	1
SFX_ACTION				EQU	2
SFX_WALLUP_1			EQU 3
SFX_WALLUP_2			EQU 4
SFX_WALLDOWN_1			EQU 5
SFX_WALLDOWN_2			EQU 6
SFX_SHOPACTION			EQU 7

;TABLA_EFECTOS:	DW	SFXUPDOWN,SFXLEFTRIGHT,SFXACTION,SFXWALLUP,SFXWALLUP,SFXWALLDOWN,SFXWALLDOWN,SFXMONEDA
TABLA_EFECTOS:	DW	SFXSALTO,SFXMONEDA,SFXVIDAMENOS,SFXITEM,SFXDISPARO,SFXSALTO,SFXMONEDA,SFXVIDAMENOS


INICIA_EFECTO:	LD	A,B
				LD      HL,TABLA_EFECTOS
                CALL    EXT_WORD
                LD      [PUNTERO_EFECTO],HL
                LD      HL,INTERR
                SET     3,[HL]
                RET       

REPRODUCE_EFECTO:

                LD      HL,INTERR   
                BIT     3,[HL]          	;ESTA ACTIVADO EL EFECTO?
                RET     Z
                LD      HL,[PUNTERO_EFECTO]
                LD      A,[HL]
                CP      $FF
                JP      Z,FIN_EFECTO
                LD	B,A			;FRECUENCIA FINO
                INC     HL
                LD	A,[HL]
                RRCA
                RRCA
                RRCA
                RRCA
                AND     00001111B
                LD	C,A			;	FRECUENCIA GRAVE
		LD      A,10111000B		;	ELIMINA RUIDO
       		LD      [PSG_REG_SEC+7],A
                LD      A,[HL]
                INC	A			;	SUBIR O BAJAR VOLUMEN
                ;INC	A
                AND     00001111B

                LD	D,A			;VOLUMEN
                INC     HL			;INCREMENTA Y GUARDA EL PUNTERO
                LD      [PUNTERO_EFECTO],HL     
           	LD	IX,PSG_REG_SEC
                LD	A,1			;SELECCION DE CANAL ->> IMPORTANTE SELECCIONAR EL CANAL QUE MENOS 
                CP	1			;			INTERFIERA EN LA MÚSICA.
                JR	Z,RS_CANALA
                CP	2
		JR	Z,RS_CANALB
		
RS_CANALC:  	LD      [IX+4],B
		LD      [IX+5],C
                LD      [IX+10],D
                RET		
		
RS_CANALA:	LD      [IX+0],B
		LD      [IX+1],C
                LD      [IX+8],D
                RET
                
RS_CANALB:	LD      [IX+2],B
		LD      [IX+3],C
                LD      [IX+9],D
                RET
                
FIN_EFECTO:     LD      HL,INTERR
                RES     3,[HL]			;DESACTIVA EFECTO
                RET         




;TEST1:
;	db	204,9,0,255

SFXUPDOWN:
	db	19,60,0,0,10,1,0,9,1,0,7,1,255;26,7,55,26,0,129,255

SFXLEFTRIGHT:
	db	9,0,25,12,0,129,255

	
SFXACTION:
	db	73,-26,57,7,89,6,57,9,132,$50,$05,255
	
SFXWALLUP:
	db	72,-7,40,0,130,255
	
SFXWALLDOWN:
	db	10,23,40,27,72,25,130,255
	

;SALTO
SFXSALTO:
		DB $00,$18
		DB $40,$19
		DB $00,$1A
		DB $C0,$09
		DB $00,$08
		DB $80,$06
		DB $40,$05
		DB $50,$05
		DB $FF


;MONEDA
SFXMONEDA:
		DB $10,$0C
		DB $28,$0D
		DB $28,$0D
		DB $28,$0F
		DB $28,$0E
		DB $28,$0D
		DB $28,$0B
		DB $28,$0D
		DB $28,$0C
		DB $18,$0B
		DB $18,$0A
		DB $18,$08
		DB $18,$0B
		DB $18,$0A
		DB $18,$09
		DB $18,$08
		DB $18,$06
		DB $18,$08
		DB $18,$07
		DB $18,$07
		DB $18,$08
		DB $18,$06
		DB $18,$05
		DB $18,$05
		DB $18,$04
		DB $FF


;UNA VIDA MENOS
SFXVIDAMENOS:
		DB $80,$0A
		DB $84,$0B
		DB $88,$0A
		DB $90,$0C
		DB $94,$0C
		DB $98,$0B
		DB $9A,$0A
		DB $A0,$08
		DB $A4,$06
		DB $A8,$04
		DB $90,$08
		DB $94,$09
		DB $98,$0A
		DB $A0,$0A
		DB $A4,$09
		DB $A8,$09
		DB $AA,$08
		DB $B0,$06
		DB $B4,$05
		DB $B8,$03
		DB $A0,$06
		DB $A4,$07
		DB $A8,$08
		DB $B0,$09
		DB $B4,$08
		DB $B8,$07
		DB $BA,$06
		DB $C0,$04
		DB $C4,$03
		DB $C8,$02
		DB $B0,$04
		DB $B4,$05
		DB $B8,$05
		DB $C0,$04
		DB $C4,$03
		DB $C8,$03
		DB $CA,$02
		DB $D0,$02
		DB $D4,$01
		DB $D8,$01
		DB $FF


;ITEM
SFXITEM:
		DB $E0,$09
		DB $E1,$0B
		DB $30,$0D
		DB $31,$0B
		DB $C0,$0E
		DB $C1,$0A
		DB $20,$0D
		DB $21,$0A
		DB $A0,$0C
		DB $A1,$0A
		DB $A0,$08
		DB $81,$0B
		DB $28,$0D
		DB $29,$0B
		DB $40,$0C
		DB $41,$0A
		DB $20,$0B
		DB $21,$08
		DB $30,$09
		DB $31,$07
		DB $A0,$06
		DB $81,$07
		DB $28,$08
		DB $29,$07
		DB $60,$07
		DB $61,$06
		DB $20,$06
		DB $21,$05
		DB $40,$04
		DB $41,$03
		DB $A0,$04
		DB $81,$05
		DB $28,$06
		DB $29,$05
		DB $60,$04
		DB $61,$03
		DB $FF
 

;DISPARA PARALIZADOR
SFXDISPARO:
		DB $B0,$0B
		DB $80,$0D
		DB $60,$0E
		DB $30,$0D
		DB $20,$0C
		DB $18,$0C
		DB $12,$0B
		DB $08,$0B
		DB $06,$0A
		DB $00,$00
		DB $00,$00
		DB $30,$06
		DB $20,$07
		DB $18,$07
		DB $12,$06
		DB $08,$06
		DB $06,$05
		DB $00,$00
		DB $00,$00
		DB $30,$04
		DB $20,$05
		DB $18,$05
		DB $12,$04
		DB $08,$03
		DB $06,$02
		DB $FF

