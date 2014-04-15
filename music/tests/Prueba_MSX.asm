
                .filename "knightmare"
                .page	1
		.ROM
		

; AJUSTES INICIALES
		
		DI
		CALL	PLAYER_OFF
		


; MUSICA DATOS INICIALES

                LD      HL,$8000        	;* RESERVAR MEMORIA PARA BUFFER DE SONIDO!!!!!
                LD      [CANAL_A],HL		;RECOMENDABLE $10 O MAS BYTES POR CANAL. 
                				
                LD      HL,$8010        	
                LD      [CANAL_B],HL       	
            
                LD      HL,$8020       	
                LD      [CANAL_C],HL 

                LD      HL,$8030       	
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

.INCLUDE	"knightmare.mus.asm"		
						
SONG_0:		.INCBIN	"knightmare.mus"	;modulo del WYZplayer

TABLA_SONG:     DW      SONG_0;SONG_1		;tabla de etiquetas de los módulos. 

;código del player

.INCLUDE	"WYZProplay47aMSX.asm"		


