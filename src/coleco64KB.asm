

	



;"page0 routines"
/*
	COLECO
	45,46 	pag 3
	93,102	pag 2
	1-68	pag 2
	69-101	pag	3


   1  	 $FF90		second 16KB ROM block
   2	 $FFA0		third  16KB ROM block					cardart1
   3	 $FFB0		fourth 16KB ROM block					cardart2 + stuff use to be on MSX page 3

*/

setrompage0:
	push	hl

	ld		a,[card_number_for_bank]
	cp		44
	jr		z,.set_page_3
	cp		45
	jr		z,.set_page_3
	
	cp		77
	jr		z,.set_page_2
	cp		79
	jr		z,.set_page_2	
	cp		97
	jr		z,.set_page_2	
	cp		92
	jr		z,.set_page_2
	cp		101
	jr		z,.set_page_2
	
	cp		68					;C means a=1-68 else 69-101
	jr		c,.set_page_2
.set_page_3:
	;ld		hl,#FFB0
	ld		hl,SLOT_2
	jr		.cont
.set_page_2:
	;ld		hl,#FFA0
	ld		hl,SLOT_1
.cont:
	;switch page
	ld		a,[hl]			
	;ld		[hl],#ff
	ld		[current_coleco_page],hl

	pop		hl

	ret
	


;set default page 1 
recbios:
restore_ram_page3: ;return to the normal page (1)
	push	hl
	;ld		hl,#FF90
	ld		hl,SLOT_0
	ld		a,[hl]			
	;ld		[hl],#ff
	ld		[current_coleco_page],hl		
	pop		hl
	ret




activate_rom_page3:
	push	hl
	;actually is the 4th page
	;ld		hl,#FFB0
	ld		hl,SLOT_2
	ld		a,[hl]			
	;ld		[hl],#ff
	ld		[current_coleco_page],hl	
	pop		hl
	ret
	

	
	
SLOT_0: equ $fff8	;pag1
SLOT_1: equ $fff9	;pag2
SLOT_2: equ $fffa	;pag3
SLOT_3: equ $fffb
SLOT_4: equ $fffc
SLOT_5: equ $fffd
SLOT_6: equ $fffe
SLOT_7: equ $ffff	;fixed
