

	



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

	ld		a,[card_number_for_bank]
	cp		45
	jr		z,.set_page_3
	cp		46
	jr		z,.set_page_3
	
	cp		93
	jr		z,.set_page_2
	cp		102
	jr		z,.set_page_2
	
	cp		69					;C means a=1-68 else 69-101
	jr		c,.set_page_2
.set_page_3:
	ld		hl,#FFB0
	jr		.cont
.set_page_2:
	ld		hl,#FFA0
.cont:
	;switch page
	ld		a,[hl]			
	ld		[current_coleco_page],hl

	ret
	


;set default page 1 
recbios:
restore_ram_page3: ;return to the normal page (1)
	ld		hl,#FF90
	ld		a,[hl]			
	ld		[current_coleco_page],hl		
	ret




activate_rom_page3:
	;actually is the 4th page
	ld		hl,#FFB0
	ld		a,[hl]			
	ld		[current_coleco_page],hl	
	ret
	

	
