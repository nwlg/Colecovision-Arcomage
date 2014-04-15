		OUTPUT "wyztest.rom"
		
	;defpage 0, $0000, $4000
    defpage 1, $4000, $8000 
    ;defpage 2, $8000, $4000 
    defpage 3, $C000, $4000 		
	
	
	page	1

SNSMAT equ 0x0141  ; keyb bios call	

KEY_DOWN		equ 0x4008


romheader:
	byte "AB"
	word BEGIN
	word 0,0,0,0,0,0



BEGIN:



	DI
	CALL	PLAYER_OFF
	


; MUSICA DATOS INICIALES

	LD      HL,BUFFER_PLAYER        	;* RESERVAR MEMORIA PARA BUFFER DE SONIDO!!!!!
	LD      [CANAL_A],HL		;RECOMENDABLE $10 O MAS BYTES POR CANAL. 
					
	LD      HL,BUFFER_PLAYER + $10        	
	LD      [CANAL_B],HL       	

	LD      HL,BUFFER_PLAYER + $20       	
	LD      [CANAL_C],HL 

	LD      HL,BUFFER_PLAYER + $30       	
	LD      [CANAL_P],HL 


	LD	B,SFX_SALTO		; seleccionamos el efecto de sonido del salto
	CALL	INICIA_EFECTO		; reproducir el efecto de sonido.


	LD      A,0             	;REPRODUCIR LA CANCION Nº 0
	CALL    CARGA_CANCION

	
;INICIA INTERRUPCIONES

	LD      HL,INICIO
	LD      [HOOK+1],HL
	LD      A,$C3
	LD      [HOOK],A
	EI


	xor		a
	ld		[PLAYING_SFX],a
	ld		[PLAYING_SFX+1],a
	
;	ld		a,[INTERR]
;	or		00001000b
;	ld		[INTERR],a
main_loop:
	ld		b,SFX_DISPARO
	call	INICIA_EFECTO
	
	halt
	/*
	ld		hl,[PLAYING_SFX]
	ld		a,h
	or		l
	jr		nz,main_loop_update_playing_sfx_counter
*/
	;check kb status
	ld		hl,KEY_DOWN					;cursor down pressed?
	call	get_keyboard
	and		a
	jr		nz,main_loop_sfx
	jr		main_loop
main_loop_sfx:
	ld		hl,0xffff
	ld		[PLAYING_SFX],hl			;counter set


	
	call	REPRODUCE_EFECTO
	
	jr	main_loop

	
main_loop_update_playing_sfx_counter:
	ld		hl,[PLAYING_SFX]
	dec		hl
	ld		[PLAYING_SFX],hl
	jr		main_loop


	jr		$
	

	
	
;hl keycode passed (from equs)
;ret a =0 no pressed  ,a=1 pressed
get_keyboard:
	ld 		a, l
	push 	hl
	call 	SNSMAT
	pop 	hl
	and 	h
	jr 		z, key_pressed
	xor 	a
	ret
key_pressed:
	ld a, 1
	ret
	
	
	
	

TABLA_SONG:     
	DW      SONG_0;SONG_1		;tabla de etiquetas de los módulos. 

	include	"WYZPROPLAY47aMSX.asm"
	include "sfx.asm"

SONG_0:		
	incbin	"jumping.mus"	;modulo del WYZplayer
	
	include	"jumping.mus.asm"
	
	
	page	3
PLAYING_SFX:
	ds	2
	
BUFFER_PLAYER:
	ds	$40		; buffer del player de WYZ	
PUNTERO_EFECTO:	ds	2	; DW : PUNTERO DEL SONIDO QUE SE REPRODUCE;REPRODUCE EFECTOS	
	