
                OUTPUT "testLo8Bits.rom"
                defpage 1, $4000 , $8000
                
                page 1
		



romheader:
	byte "AB"
	word BEGIN
	word 0,0,0,0,0,0


BEGIN:

; AJUSTES INICIALES
		
		DI
		CALL	PLAYER_OFF
		


; MUSICA DATOS INICIALES

                LD      HL,$8000        	;* RESERVAR MEMORIA PARA BUFFER DE SONIDO!!!!!
                LD      [CANAL_A],HL		;RECOMENDABLE $10 O MAS BYTES POR CANAL. 
                				
                LD      HL,$8100        	
                LD      [CANAL_B],HL       	
            
                LD      HL,$8200       	
                LD      [CANAL_C],HL 

                LD      HL,$8300       	
                LD      [CANAL_P],HL 


		

                LD      A,0             	;REPRODUCIR LA CANCION Nº 0
                CALL    CARGA_CANCION




		
;INICIA INTERRUPCIONES

                LD      HL,INICIO
                LD      [HOOK+1],HL
                LD      A,$C3
                LD      [HOOK],A
                EI


LOOP:		JP	LOOP


;archivo de instrumentos
	include 	"/home/bitvision/GAMES/MSX/tmp/def18s_main3.mus.asm"
	;include	"battle_track1.mus.asm"		
	;include	"short_battle.mus.asm"								
						
SONG_0:		incbin	"/home/bitvision/GAMES/MSX/tmp/def18s_main3.mus";incbin	"battle_track1.mus"	;modulo del WYZplayer
;SONG_0:		incbin	"short_battle.mus"	;modulo del WYZplayer

TABLA_SONG:     DW      SONG_0;SONG_1		;tabla de etiquetas de los módulos. 

;código del player

	include	"WYZPROPLAY47aMSX.asm"		


