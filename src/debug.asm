
debug_display_counters:	

	;player selected card number
	ld		a,[cursor_data+1]
	ld		d,0
	ld		e,a
	ld		hl,player_hand
	add		hl,de
	ld		a,[hl]									;selected card

	ld		de,NAMTBL+(12*32)
	call	display_debug_counter


;de	screen dest position
;a card number
;destroys hl,de,af,bc contents,debug_buffer1
;			
	
	ld		a,[play_again]
	ld		de,NAMTBL+(13*32)
	call	display_debug_counter
	

	ld		a,[forced_to_drop]
	ld		de,NAMTBL+(14*32)
	call	display_debug_counter
	
	
	;enemy deck
	ld		hl,cpu_hand
	ld		a,[hl]
	
	push	hl
	ld		de,NAMTBL+(12*32)+28
	call	display_debug_counter
	pop		hl
	inc		hl
	ld		a,[hl]

	push	hl
	ld		de,NAMTBL+(13*32)+28
	call	display_debug_counter
	pop		hl
	inc		hl
	ld		a,[hl]	

	push	hl
	ld		de,NAMTBL+(14*32)+28
	call	display_debug_counter
	pop		hl
	inc		hl
	ld		a,[hl]	

	push	hl
	ld		de,NAMTBL+(15*32)+28
	call	display_debug_counter
	pop		hl
	inc		hl
	ld		a,[hl]	

	push	hl
	ld		de,NAMTBL+(16*32)+28
	call	display_debug_counter
	pop		hl
	inc		hl
	ld		a,[hl]	

	push	hl
	ld		de,NAMTBL+(17*32)+28
	call	display_debug_counter
	pop		hl
	
	jr		debug_counter_end
		
;de	screen dest position
;a card number
;destroys hl,de,af,bc contents,debug_buffer1
;		
display_debug_counter:
	push	de
	ld		h,0
	ld		l,a
	ld		de,debug_buffer1

	call	Num2Dec
	
	ld		hl,debug_buffer1
	pop		de
	ld		bc,3
	call	0x005c

	ret
		
debug_counter_end:	

	ret
