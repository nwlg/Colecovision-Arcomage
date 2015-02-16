TUNE_MMENU		equ	0x00
TUNE_SHOP		equ	0x01
TUNE_BATTLE		equ	0x02


	
	
; Tabla de efectos
TABLA_SONIDOS: DW SONIDO0,SONIDO1,SONIDO2,SONIDO3,SONIDO4,SONIDO5,SONIDO6,SONIDO7,SONIDO8,SONIDO9,SONIDO10,SONIDO11,SONIDO12,SONIDO13
;Efectos
;Efecto 'Kick'
SONIDO0:	DB	252,60,0,0,87,1,255
;Efecto 'hihat'
SONIDO1:	DB	0,10,2,255
;Efecto 'Snare'
SONIDO2:	DB	208,44,0,46,57,1,0,86,7,255
;Efecto 'Toc'
SONIDO3:	DB	160,8,0,131,8,0,131,8,0,131,8,0,131,8,0,255
;Efecto 'splashA'
SONIDO4:	DB	210,25,0,175,8,0,225,25,0,160,8,0,167,25,0,255
;Efecto 'splashB'
SONIDO5:	DB	204,9,0,87,8,0,219,9,0,87,8,0,6,25,0,255
;Efecto 'Coin'
SONIDO6:	DB	105,8,0,105,8,0,105,8,0,105,8,0,79,8,0,79,8,0,79,8,0,79,8,0,79,8,0,52,7,0,52,7,0,52,6,0,52,5,0,52,5,0,52,5,0,255
;Efecto 'In'
SONIDO7:	DB	6,24,0,6,24,0,6,24,0,131,8,0,131,8,0,131,8,0,110,8,0,110,8,0,110,8,0,110,8,0,255
;Efecto 'Out'
SONIDO8:	DB	183,8,0,183,8,0,183,8,0,27,24,0,27,24,0,64,24,0,111,24,0,111,24,0,111,24,0,111,24,0,255
;Efecto 'Hit'
SONIDO9:	DB	131,8,1,6,24,0,196,24,0,202,40,0,209,56,0,255
;Efecto 'Derrumbe1'
SONIDO10:	DB	242,8,0,242,8,0,242,8,0,242,8,0,94,24,0,94,24,0,94,24,0,94,24,0,19,40,0,19,40,0,19,40,0,19,40,0,221,40,0,133,56,0,221,40,0,133,57,1,221,41,2,133,57,1,221,41,1,133,57,2,221,41,2,215,73,1,169,105,0,169,104,0,255
;Efecto 'Tiriri2'
SONIDO11:	DB	184,24,0,184,24,0,184,24,0,184,24,0,184,24,0,94,24,0,94,24,0,94,24,0,94,24,0,94,24,0,6,24,0,6,24,0,6,24,0,6,24,0,6,24,0,6,24,0,255
;Efecto 'Tic'
SONIDO12:	DB	117,8,0,117,8,0,117,8,0,117,8,0,255
;Efecto NotAllowed
SONIDO13:	DB	28,152,0,234,120,0,11,72,0,26,72,0,215,72,0,255

TABLA_PAUTAS0: DW PAUTA_01,PAUTA_11,PAUTA_21,PAUTA_31,PAUTA_41,PAUTA_51,PAUTA_61
TABLA_PAUTAS1: DW PAUTA_01,PAUTA_11,PAUTA_21,PAUTA_31,PAUTA_41,PAUTA_51,PAUTA_61
TABLA_PAUTAS2: DW PAUTA_01,PAUTA_11,PAUTA_21,PAUTA_31,PAUTA_41,PAUTA_51,PAUTA_61


;Pautas (instrumentos)
;Instrumento 'Bajo'
PAUTA_01:	DB	43,0,10,0,9,0,8,0,129
;Instrumento 'triririn'
PAUTA_11:	DB	8,0,74,0,11,0,43,0,10,0,72,0,8,0,40,0,8,0,132
;Instrumento 'chip1'
PAUTA_21:	DB	4,0,71,0,8,0,40,0,8,0,70,0,5,0,37,0,5,0,69,0,132
;Instrumento 'onda1'
PAUTA_31:	DB	7,0,9,0,10,0,11,0,10,0,9,0,8,0,7,0,129
;Instrumento 'Onda2'
PAUTA_41:	DB	7,0,8,0,8,0,7,0,129
;Instrumento 'Chip2'
PAUTA_51:	DB	3,0,69,0,5,0,36,0,3,0,2,0,129
;Instrumento 'Kui'
PAUTA_61:	DB	10,1,10,0,9,0,8,0,129




;----------------------- 1 END - BATTLE --------------------------


;Frecuencias para las notas
DATOS_NOTAS: DW 0,0
	DW 1711,1614,1524,1438,1358,1281,1210,1142,1078,1017
	DW 960,906,855,807,762,719,679,641,605,571
	DW 539,509,480,453,428,404,381,360,339,320
	DW 302,285,269,254,240,227,214,202,190,180
	DW 170,160,151,143,135,127,120,113,107,101
	DW 95,90,85,80,76,71,67,64,60,57	
	
	
	
	
	
	
	
	
;init music

init_music:



	DI
	CALL	PLAYER_OFF
	


; MUSICA DATOS INICIALES

	LD      HL,buffer_player        	;* RESERVAR MEMORIA PARA BUFFER DE SONIDO!!!!!
	LD      [CANAL_A],HL		;RECOMENDABLE $10 O MAS BYTES POR CANAL. 
					
	LD      HL,buffer_player + $10        	
	LD      [CANAL_B],HL       	

	LD      HL,buffer_player + $20       	
	LD      [CANAL_C],HL 

	LD      HL,buffer_player + $30       	
	LD      [CANAL_P],HL 

	;LD      A,0             	;REPRODUCIR LA CANCION Nº 0
	;CALL    CARGA_CANCION

	
;INICIA INTERRUPCIONES

	LD      HL,INICIO
	LD      [HOOK+1],HL
	LD      A,$C3
	LD      [HOOK],A
	EI

	ret


	
	
	
;a= tune (TUNE_MMENU || TUNE_SHOP || TUNE_BATTLE)
start_music:
	cp		TUNE_MMENU
	jr		z,start_song_TUNE_MMENU
	cp		TUNE_SHOP
	jr		z,start_song_TUNE_SHOP
	;TUNE_BATTLE
	ld		a,[music_onoff]								;battle music on/off?
	and		a
	ret		z
	ld		hl,SONG_0
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS0
	jr		start_song_end

start_song_TUNE_MMENU:
	ld		hl,SONG_1
	ld		de,music_buffer
	call	unpack
	
	ld		hl,music_buffer
	
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS1
	jr		start_song_end

start_song_TUNE_SHOP:
	ld		hl,SONG_2
	ld		de,music_buffer
	call	unpack
	
	ld		hl,music_buffer	
	
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS2
	jr		start_song_end

start_song_end:
	ld		de,TABLA_PAUTAS
	ld		bc,7*2
	ldir

	LD      A,0             	;REPRODUCIR LA CANCION Nº 0
	CALL    CARGA_CANCION
	
	ret
