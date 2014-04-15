
; Tabla de instrumentos
TABLA_PAUTAS: 
	DW 0,PAUTA_1,PAUTA_2,PAUTA_3,PAUTA_4

; Tabla de efectos
TABLA_SONIDOS: 
	DW SONIDO0,SONIDO1,SONIDO2,SONIDO3,SONIDO4

;Pautas (instrumentos)
;Instrumento 'Guitar 1'
PAUTA_1:	
	DB	11,0,10,0,10,0,10,0,9,0,8,1,8,1,8,-1,8,-1,8,0,8,0,134
;Instrumento 'Slap Bass'
PAUTA_2:	
	DB	43,0,11,2,10,-2,9,4,9,-4,8,0,129
;Instrumento 'Guitar 2'
PAUTA_3:	
	DB	11,0,10,0,10,0,10,0,9,0,8,1,8,0,8,0,8,-1,8,0,8,0,134
;Instrumento 'Eco guitar'
PAUTA_4:	
	DB	6,0,6,0,6,0,5,0,5,0,5,0,5,0,5,0,4,0,4,0,4,0,4,0,4,0,4,0,3,0,3,0,3,0,3,0,3,0,3,0,2,0,2,0,2,0,1,0,129

;Efectos
;Efecto 'bass drum'
SONIDO0:	
	DB	209,59,0,15,120,0,255
;Efecto 'drum'
SONIDO1:	
	DB	231,43,0,115,41,1,255
;Efecto 'hithat'
SONIDO2:	
	DB	0,9,1,255
;Efecto 'bass drum vol 2'
SONIDO3:	
	DB	186,56,0,0,100,0,255
;Efecto 'drum 2'
SONIDO4:	
	DB	19,60,0,0,10,1,0,9,1,0,7,1,255

;Frecuencias para las notas
DATOS_NOTAS: 
	DW 0,0
	DW 1711,1614,1524,1438,1358,1281,1210,1142,1078,1017
	DW 960,906,855,807,762,719,679,641,605,571
	DW 539,509,480,453,428,404,381,360,339,320
	DW 302,285,269,254,240,227,214,202,190,180
	DW 170,160,151,143,135,127,120,113,107,101
	DW 95,90,85,80,76,71,67,64,60,57
