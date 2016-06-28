	output "cardsdata.bin"

	org		#C000
	include "cardsart.asm"
	ds      10000h-$,0FFh       ; Filled up 
	
	
	org		#C000
	include	"cardsart2.asm"
	ds      10000h-$,0FFh       ; Filled up 
	
	org $c000
	include "cards.asm" 


