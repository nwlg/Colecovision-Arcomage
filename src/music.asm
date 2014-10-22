TUNE_MMENU		equ	0x00
TUNE_SHOP		equ	0x01
TUNE_BATTLE		equ	0x02


	
	

; Tabla de instrumentos
TABLA_PAUTAS1: DW PAUTA_0,0,PAUTA_2,PAUTA_3,PAUTA_4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,PAUTA_20


;------ 3 -----------
TABLA_PAUTAS3: DW PAUTA_03,0,PAUTA_23,PAUTA_33

; Tabla de efectos
TABLA_SONIDOS3: DW SONIDO03,SONIDO13,SONIDO23

;Pautas (instrumentos)
;Instrumento 'Bass'
PAUTA_03:	DB	12,0,11,0,8,0,0,129
;Instrumento 'Synth crescendo'
PAUTA_23:	DB	3,0,19,0,3,0,4,0,5,0,5,0,22,0,22,0,130
;Instrumento 'Synth Lead'
PAUTA_33:	DB	9,0,10,0,9,0,9,0,9,0,130


;Efectos
;Efecto 'Kick'
SONIDO03:	DB	252,62,0,0,89,1,255
;Efecto 'hihat'
SONIDO13:	DB	0,10,2,255
;Efecto 'Snare'
SONIDO23:	DB	208,46,0,46,59,1,0,87,7,255
;------ 3 end -----------



;--------- 2 -------------
;MENU
; Tabla de instrumentos
;TABLA_PAUTAS2: DW PAUTA_02,0,PAUTA_22,PAUTA_32

; Tabla de efectos
;TABLA_SONIDOS2: DW 0

;Pautas (instrumentos)
;Instrumento 'Piano'
;PAUTA_02:	DB	14,0,13,0,12,0,11,0,11,0,10,0,10,0,10,0,9,0,9,0,9,0,9,0,8,0,8,0,8,0,8,0,7,0,7,0,7,0,7,0,136
;Instrumento 'Piano +1'
;PAUTA_22:	DB	78,0,13,0,12,0,10,0,10,0,9,0,9,0,9,0,9,0,9,0,9,0,9,0,10,0,10,0,139
;Instrumento 'Piano eco'
;PAUTA_32:	DB	9,0,9,0,8,0,8,0,8,0,7,0,7,0,7,0,7,0,7,0,129




; Tabla de instrumentos
TABLA_PAUTAS2: DW PAUTA_02,PAUTA_12,PAUTA_22,PAUTA_32,PAUTA_42,PAUTA_52,PAUTA_62

; Tabla de efectos
TABLA_SONIDOS2: DW SONIDO02,SONIDO12,SONIDO22

;Pautas (instrumentos)
;Instrumento 'Bajo'
PAUTA_02:	DB	44,0,11,0,10,0,9,0,129
;Instrumento 'triririn'
PAUTA_12:	DB	8,0,74,0,11,0,43,0,10,0,72,0,8,0,40,0,8,0,132
;Instrumento 'chip1'
PAUTA_22:	DB	4,0,71,0,8,0,40,0,8,0,70,0,5,0,37,0,5,0,69,0,132
;Instrumento 'onda1'
PAUTA_32:	DB	7,0,9,0,10,0,11,0,10,0,9,0,8,0,7,0,129
;Instrumento 'Onda2'
PAUTA_42:	DB	5,0,6,0,7,0,7,0,5,0,5,0,129
;Instrumento 'Chip2'
PAUTA_52:	DB	3,0,69,0,5,0,36,0,3,0,2,0,129
;Instrumento 'Onda3'
PAUTA_62:	DB	43,0,12,0,12,0,12,0,12,0,11,0,11,0,11,0,11,0,10,0,10,0,10,0,10,0,11,0,11,0,11,0,11,0,144

;Efectos
;Efecto 'Kick'
SONIDO02:	DB	252,60,0,0,87,1,255
;Efecto 'hihat'
SONIDO12:	DB	0,10,2,255
;Efecto 'Snare'
SONIDO22:	DB	208,44,0,46,57,1,0,86,7,255




;--------- 2 end ---------



; Tabla de efectos
TABLA_SONIDOS: DW SONIDO0,SONIDO1,SONIDO2

;Pautas (instrumentos)
;Instrumento 'Piano'
PAUTA_20:	DB	11,0,10,0,9,0,8,0,129
;Instrumento 'Bass'
PAUTA_0:	DB	12,0,11,0,8,0,0,129
;Instrumento '0'
PAUTA_2:	DB	7,0,23,0,7,0,7,0,7,0,7,0,24,0,24,0,8,0,8,0,8,0,8,0,140
;Instrumento '1'
PAUTA_3:	DB	9,0,9,0,9,0,9,0,9,0,9,0,10,0,10,0,10,0,10,0,10,0,10,0,140
;Instrumento 'Arp0'
PAUTA_4:	DB	7,0,71,0,7,0,39,0,132


;Efectos
;Efecto 'Kick'
SONIDO0:	DB	252,60,0,0,87,1,255
;Efecto 'hihat'
SONIDO1:	DB	0,10,2,255
;Efecto 'Snare'
SONIDO2:	DB	208,44,0,46,57,1,0,86,7,255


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

	LD      A,0             	;REPRODUCIR LA CANCION Nº 0
	CALL    CARGA_CANCION

	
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
	ld		hl,SONG_0
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS1
	jr		start_song_end

start_song_TUNE_MMENU:
	ld		hl,SONG_1
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS2
	jr		start_song_end

start_song_TUNE_SHOP:
	ld		hl,SONG_2
	ld		[TABLA_SONG],hl
	ld		hl,TABLA_PAUTAS3
	jr		start_song_end

start_song_end:
	ld		de,TABLA_PAUTAS
	ld		bc,4*2
	ldir

	LD      A,0             	;REPRODUCIR LA CANCION Nº 0
	CALL    CARGA_CANCION
	
	ret
