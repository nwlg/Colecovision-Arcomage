	output "cardsdata.bin"

	org	$000
	include "cardsart.asm"
	
	ds      04000h-$,0FFh       ; Filled up 
	
	;page	1
	org		0x4000
	byte "AB"
	word 0						;BEGIN
	word 0,0,0,0,0,0

	include	"cardsart2.asm"
	
	ds      0C000h-$,0FFh       ; Filled up 
	
	org $c000
	include "cards.asm"


