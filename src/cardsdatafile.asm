	output "cardsdata.bin"

	org	$000
	include "cardsart.asm"
	
	ds      0C000h-$,0FFh       ; Filled up 
	
	org $c000
	include "cards.asm"


