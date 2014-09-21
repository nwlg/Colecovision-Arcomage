load_logo:
	;patterns
	ld		hl,logo_patterns
	ld		de,graphics_buffer
	call	unpack


	ld		hl,graphics_buffer
	ld		de,CHRTBL+(1*8)
	ld		bc,60*8
	call	0x5c

	;colors
	ld		hl,logo_patterns_colors
	ld		de,graphics_buffer
	call	unpack

	ld		hl,graphics_buffer
	ld		de,CLRTBL+(1*8)
	ld		bc,60*8
	call	0x5c

	ret




display_logo:
	ld		hl,logo_scr
	ld		de,graphics_buffer
	call	unpack
	
	ld		b,4
	ld		hl,graphics_buffer		
	ld		de,NAMTBL+6
	
display_logo_loop:
	push	bc	
	push	hl
	push	de
		
	ld		bc,19
	call	0x5c

	pop		hl		;de
	ld		de,32
	add		hl,de
	ex		de,hl
	
	pop		hl
	ld		bc,19
	add		hl,bc
		
	pop		bc
	djnz	display_logo_loop

	ret




	;card_detail_buffer LCARDART_F_TILE or RCARDART_F_TILE
	;card_detail_buffer+1 color flag
	;card_detail_buffer+2 card drawing begins 
battle_update_card_font_color:

	ld		hl,card_detail_buffer+1
	ld		a,[hl]
	and		00000111b										;just color flags
	
	bit		0,a
	jr		nz,battle_update_card_font_color_brown
	bit		1,a
	jr		nz,battle_update_card_font_color_blue
	;green
	ld		a,0x1C
	jr		battle_update_card_font_color_brownbluegreen_end
battle_update_card_font_color_brown:	
	ld		a,0x16
	jr		battle_update_card_font_color_brownbluegreen_end
battle_update_card_font_color_blue:
	ld		a,0x14
battle_update_card_font_color_brownbluegreen_end:

	push	af												;save color

	ld		hl,card_detail_buffer
	ld		a,[hl]
	cp		LCARDART_F_TILE
	jr		z,battle_update_card_font_color_leftcard			;zero = left card
	;right card
	pop		af
	ld		hl,RCARDART_VRAM_EDGE_B2_COLOR
	push	hl
	ld		hl,RCARDART_VRAM_EDGE_B1_COLOR
	push	hl

	ld		hl,RCARDART_VRAM_FONT_B2_COLOR + (21*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B2_COLOR + (17*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B2_COLOR + (5*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B2_COLOR
	push	hl

	ld		hl,RCARDART_VRAM_FONT_B1_COLOR + (21*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B1_COLOR + (17*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B1_COLOR + (5*8)
	push	hl
	ld		hl,RCARDART_VRAM_FONT_B1_COLOR
	push	hl


	jr		battle_update_card_font_color_leftorrightcardalreadyset
battle_update_card_font_color_leftcard:
	;left card
	pop		af
	ld		hl,LCARDART_VRAM_EDGE_B2_COLOR
	push	hl
	ld		hl,LCARDART_VRAM_EDGE_B1_COLOR
	push	hl

	ld		hl,LCARDART_VRAM_FONT_B2_COLOR + (21*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B2_COLOR + (17*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B2_COLOR + (5*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B2_COLOR
	push	hl

	ld		hl,LCARDART_VRAM_FONT_B1_COLOR + (21*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B1_COLOR + (17*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B1_COLOR + (5*8)
	push	hl
	ld		hl,LCARDART_VRAM_FONT_B1_COLOR
	push	hl


battle_update_card_font_color_leftorrightcardalreadyset:
	;font bank1
	pop		hl													;retrieves color
	push	af													;save a color
	;a set  , color
	;hl set , vram dest
	ld		bc,4*8
	call	0x56
	
	pop		af				
	pop		hl				
	push	af				
	ld		bc,10*8
	call	0x56

	pop		af				
	pop		hl				
	push	af				
	ld		bc,3*8
	call	0x56

	pop		af				
	pop		hl				
	push	af				
	ld		bc,27*8
	call	0x56

	
	
	;font bank2
	pop		af
	pop		hl													;retrieves color
	push	af													;save a color
	;a set  , color
	;hl set , vram dest
	ld		bc,4*8
	call	0x56
	
	pop		af				
	pop		hl				
	push	af				
	ld		bc,10*8
	call	0x56

	pop		af				
	pop		hl				
	push	af				
	ld		bc,3*8
	call	0x56

	pop		af				
	pop		hl				
	push	af				
	ld		bc,27*8
	call	0x56


	pop		af
	;;;;;;;;;;;;;;;;;;;;;;; TODO: Talk with SPOTA about this. Edges have reverse color
	ld		b,a
	sla		a
	sla		a
	sla		a
	sla		a
	
	sra		b
	sra		b
	sra		b
	sra		b
	
	or		b
	;;;;;;;;;;;;;;;;;;;;;;
	
	pop		hl
	push	af
	;edge bank1
	ld		bc,10*8			;10 tiles
	call	0x56

	pop		af
	pop		hl
	;edge bank2
	ld		bc,8*8			;8 tiles
	call	0x56


	ret





display_title_screen:

	ld		hl,title_screen_tiles
	ld		de,graphics_buffer
	call	unpack
	
	ld		hl,graphics_buffer
	ld		de,CHRTBL
	ld		bc,6144
	call	0x005c
	
	ld		hl,title_screen_colors
	ld		de,graphics_buffer
	call	unpack
	
	ld		hl,graphics_buffer
	ld		de,CLRTBL
	ld		bc,6144
	call	0x005c
	
display_title_screen_loop:	
	halt	
	ld		hl,KEY_SPACE
	call	get_keyboard
	and		a
	ret		nz
	jr		display_title_screen_loop







display_player_battle_wins:
	call	cls_screen
	call	hide_cursor_sprites

	ld		hl,battle_player_wins_text
	ld		de,BATTLE_PLAYER_WINS
	ld		bc,11
	call	0x005c
	
	halt


	ret
	


display_player_battle_loses:
	call	cls_screen
	call	hide_cursor_sprites

	ld		hl,battle_cpu_wins_text
	ld		de,BATTLE_PLAYER_LOSES
	ld		bc,12
	call	0x005c

	halt

	ret

	


display_update_shop:

	;filter
	call	display_filter

	;counters
	call	display_shop_counters

	;display deck
	call	shop_display_deck

	;action
	call	display_shop_action
	
	;card detail
	call	shop_display_card_detail
		
	ret



;a = card number
print_shop_action:
	
	ld		hl,player_deck_status
	ld		d,0
	ld		e,a
	add		hl,de
	;dec		hl
	
	ld		a,[hl]
	bit		6,a
	jr		nz,print_shop_action_owned
	;not owned
	ld		hl,shop_buy_text		;buy text
	jr		print_shop_action_end	

print_shop_action_owned:
	bit		7,a
	jr		nz,print_shop_action_in
	;is out
	ld		hl,shop_in_text
	jr		print_shop_action_end
	
print_shop_action_in:				;already in
	ld		hl,shop_out_text

print_shop_action_end:
	ld		de,shop_action
	ld		bc,0x0003
	ldir

	ret
	
	
;shop_action already set
display_shop_action:
	ld		hl,shop_action
	ld		de,NAMTBL + SHOP_ACTION
	ld		bc,0x0003
	call	0x005c
	ret

	
	

;print shop counters on mem
print_shop_counters:
	
	ld		a,[shop_cards_in_deck]
	ld		hl,shop_counters_buffer
	call	calc_three_digits_counter

	ld		a,[shop_cards_owned]
	ld		hl,shop_counters_buffer+3
	call	calc_three_digits_counter


	ld		hl,[shop_coins]
	;ld		a,h
	;ld		h,l
	;ld		l,a
	ld		de,shop_counters_buffer+6
	call	Num2Dec	
	;ld		hl,shop_counters_buffer+6
	;call	calc_three_digits_counter


	ret



;display on screen
display_shop_counters:


	ld		hl,shop_counters_buffer
	ld		de,NAMTBL+SHOP_CARDSINDECK_COUNTER
	call	print_three_digit_counter
	
	ld		hl,shop_counters_buffer+3
	ld		de,NAMTBL+SHOP_CARDSOWNER_COUNTER
	call	print_three_digit_counter
	
	ld		hl,shop_counters_buffer+6
	ld		de,NAMTBL+SHOP_COINS_COUNTER
	call	print_three_digit_counter

	ret

	






;leaves filter drawing on filter_buffer ready to print depending on shop_filter var
print_filter:
	
	ld		de,filter_buffer	
	ld		a,[shop_filter]
	and		a
	jr		nz,print_filter_pos1_greyout
	ld		hl,shop_filter_all
	jr		print_filter_print_pos1
print_filter_pos1_greyout:
	ld		hl,shop_filter_all_greyout
print_filter_print_pos1:	
	call	print_filter_color
	
	
	ld		de,filter_buffer+5
	ld		a,[shop_filter]
	dec		a
	jr		nz,print_filter_pos2_greyout
	ld		hl,shop_filter_brown
	jr		print_filter_print_pos2
print_filter_pos2_greyout:
	ld		hl,shop_filter_brown_greyout
print_filter_print_pos2:	
	call	print_filter_color
	
	
	ld		de,filter_buffer+10
	ld		a,[shop_filter]
	cp		2
	jr		nz,print_filter_pos3_greyout
	ld		hl,shop_filter_blue
	jr		print_filter_print_pos3
print_filter_pos3_greyout:
	ld		hl,shop_filter_blue_greyout
print_filter_print_pos3:	
	call	print_filter_color
	

	ld		de,filter_buffer+15
	ld		a,[shop_filter]
	cp		3
	jr		nz,print_filter_pos4_greyout
	ld		hl,shop_filter_green
	jr		print_filter_print_pos4
print_filter_pos4_greyout:
	ld		hl,shop_filter_green_greyout
print_filter_print_pos4:	
	call	print_filter_color

	ret



display_filter:
	ld		b,4
	ld		de,NAMTBL+SHOP_FILTER_CARDS
	ld		hl,filter_buffer
display_filter_loop:	
	push	bc
	push	hl
	push	de
	
	
	ld		bc,0x0014
	call	0x005C
			
	pop		hl
	ld		bc,0x0020
	add		hl,bc
	ex		de,hl	
	pop		hl
	ld		bc,0x0014
	add		hl,bc
		
	pop		bc
	djnz	display_filter_loop


	ret



;hl source
;de dest
print_filter_color:
	ld		b,4
print_filter_color_loop:
	push	bc
	push	hl
	push	de
	
	ld		bc,0x0005
	ldir	

	pop		hl
	ld		b,0
	ld		c,20
	add		hl,bc
	ex		de,hl		;de set
	pop		hl
	ld		b,0
	ld		c,5
	add		hl,bc		;hl	set
	
	pop		bc
	djnz	print_filter_color_loop

	ret




shop_display_init_screen:
	;title
	;///////////////////////////////////TODO: refactor in one function
	ld		b,3
	ld		hl,shop_title_grp
	ld		de,NAMTBL+SHOP_TITLE
shop_display_init_screen_loop_title:
	push	bc						;save counter

	push	hl
	push	de
	
	ld		bc,0x000a
	call	0x005c

	ld		h,0
	ld		l,32
	pop		de
	add		hl,de
	ex		de,hl
	pop		hl
	ld		b,0
	ld		c,0xa
	add		hl,bc

	pop		bc
	djnz	shop_display_init_screen_loop_title

	;cards in deck
	ld		b,6
	ld		hl,shop_cards_in_deck_grp
	ld		de,NAMTBL+SHOP_CARDSINDECK
shop_display_init_screen_loop_cardsindeck:
	push	bc						;save counter

	push	hl
	push	de
	
	ld		bc,0x0005
	call	0x005c

	ld		h,0
	ld		l,32
	pop		de
	add		hl,de
	ex		de,hl
	pop		hl
	ld		b,0
	ld		c,0x5
	add		hl,bc

	pop		bc
	djnz	shop_display_init_screen_loop_cardsindeck
	

	;cards owned
	ld		b,5
	ld		hl,shop_cards_owned_grp
	ld		de,NAMTBL+SHOP_CARDSOWNER
shop_display_init_screen_loop_cardsowned:
	push	bc						;save counter

	push	hl
	push	de
	
	ld		bc,0x0005
	call	0x005c

	ld		h,0
	ld		l,32
	pop		de
	add		hl,de
	ex		de,hl
	pop		hl
	ld		b,0
	ld		c,0x5
	add		hl,bc

	pop		bc
	djnz	shop_display_init_screen_loop_cardsowned
	

	;coins
	ld		b,4
	ld		hl,shop_coins_grp
	ld		de,NAMTBL+SHOP_COINS
shop_display_init_screen_loop_coins:
	push	bc						;save counter

	push	hl
	push	de
	
	ld		bc,0x0005
	call	0x005c

	ld		h,0
	ld		l,32
	pop		de
	add		hl,de
	ex		de,hl
	pop		hl
	ld		b,0
	ld		c,0x5
	add		hl,bc

	pop		bc
	djnz	shop_display_init_screen_loop_coins
	;////////////////////////////////////////END TODO

	;draw card detail
	;border
	ld		hl,NAMTBL+SHOP_CARD_DETAIL
	ld		a,CARD_NW_TILE
	call	0x004D
	
	ld		hl,NAMTBL+SHOP_CARD_DETAIL+1
	ld		bc,0x0008
	ld		a,CARD_TOP_TILE
	call	0x0056
	
	ld		hl,NAMTBL+SHOP_CARD_DETAIL+9
	ld		a,CARD_NE_TILE
	call	0x004D

	ld		b,14
	ld		hl,NAMTBL+SHOP_CARD_DETAIL
shop_display_init_screen_border_card_detail_loop:	
	push	bc
	push	hl
	ld		d,0
	ld		e,32
	add		hl,de
	ld		a,CARD_LEFT_TILE
	call	0x004D
	
	pop		hl
	push	hl
	
	ld		d,0
	ld		e,32+9
	add		hl,de
	
	ld		a,CARD_RIGHT_TILE
	call	0x004D	

	pop		hl
	ld		d,0
	ld		e,32
	add		hl,de
	pop		bc
	djnz	shop_display_init_screen_border_card_detail_loop

	ld		hl,NAMTBL+SHOP_CARD_DETAIL+(32*15)
	ld		a,CARD_SW_TILE
	call	0x004D
	
	ld		hl,NAMTBL+SHOP_CARD_DETAIL+(32*15)+1
	ld		bc,0x0008
	ld		a,CARD_BOTTOM_TILE
	call	0x0056
	
	ld		hl,NAMTBL+SHOP_CARD_DETAIL+(32*15)+9
	ld		a,CARD_SE_TILE
	call	0x004D
	;end border

	
	
	ld		hl,shop_card_list+3
	ld		a,[hl]											;middle card
		
	call	shop_print_card_detail
	call	shop_display_card_detail


	;filter title
	ld		hl,shop_filter_title
	ld		de,NAMTBL+SHOP_FILTER
	ld		bc,6
	call	0x005c
	
	;filter
	call	print_filter
	call	display_filter

	;counters
	call	print_shop_counters
	call	display_shop_counters


	;print/display deck
	call	shop_print_deck
	call	shop_display_deck

	;action
	ld		hl,shop_card_list+3
	ld		a,[hl]
	call	print_shop_action
	call	display_shop_action



	ret





;prints shop card detail on memory (and card art)
;a card number
shop_print_card_detail:
	call	get_card_address								;hl = card record address
	push	hl
												
	ld		e,LCARDART_F_TILE								;we use left card from the battle	
	ld		hl,tmp_buffer
	ld		[pointer_to_buffer],hl
	pop		hl
	push	hl
	call	print_card_mem
	
	pop		ix
	ld		a,LCARDART_F_TILE
	call	load_card_art_ram

	ret







shop_display_card_detail:
	ld		hl,tmp_buffer+1
	ld		de,NAMTBL+SHOP_CARD_DETAIL+32+1


	ld		a,14				;14 lines
shop_display_card_detail_card_loop:
	push	af
	ld		b,0
	ld		c,8
	push	hl					
	push	de					;save memsrc vramdest  

	call	0x005c
	ld		b,0
	ld		c,32

	pop		hl		;hl=de
	add		hl,bc	;de+(32)
	push	hl
	pop		de		;de=de+32

	ld		bc,0x8
	pop		hl
	add		hl,bc	;hl=hl+8

	pop		af
	dec		a
	jr		nz,shop_display_card_detail_card_loop

	ret




;just one card
;hl	buffer dest
;a card number
shop_print_card:

	ld		[tmp_buffer3],a			;save card number for a while
	ld		[tmp_buffer3+1],hl		;same hl (dest)
	
	call	get_card_address
	push	hl
	pop		iy						;iy	card

	
	
	ld		hl,player_deck_status
	ld		d,0
	ld		e,a
	add		hl,de
	;dec		hl
	ld		d,[hl]					;d=actual card status (owner , in deck)	

	ld		a,[iy+1]				;a=card flags
	;push	af						;(*3)
	and		00111111b				;delete default status flags 
	or		d						;or actual status flags

	ld		[tmp_buffer3+3],a		;saving flags
	
	
	
	
	ld		a,[iy+2]				
	ld		[tmp_buffer3+4],a		;saving weight (base price)

	ld		de,[tmp_buffer3+1]		;dest
	ld		hl,shop_card_top
	ld		bc,0x000a
	ldir							;prints card top			line1

	ld		hl,[tmp_buffer3+1]		;dest base
	ld		d,0
	ld		e,10
	add		hl,de					;hl points at second line dest
	xor		a
	ld		[hl],a
	inc		hl
	ld		[hl],a					;two blanks after top card bar , end of line1
	inc		hl
	
	ld		a,CARD_LEFT_TILE		;begin line2
	ld		[hl],a
	inc		hl	
	
	ld		d,[iy+21]
	ld		e,[iy+20]				;de pointer to card title
	push	de
	pop		ix						;ix src set
									;hl dest set				
	ld		a,1						;number of lines (just 1)	
	call	print_string0_mem		;		
	ld		[tmp_buffer3+5],a		;saving if zero was found in that text
				
				
	ld		hl,[tmp_buffer3+1]		;dest base
	ld		d,0
	ld		e,21	
	add		hl,de					;hl points at right card border (second card line)
	ld		a,CARD_RIGHT_TILE
	ld		[hl],a
	inc		hl						;hl next dest address to write 
	
	ld		a,[tmp_buffer3+3]		;a=flags
	bit		6,a						;owned?
	jr		z,shop_print_card_not_owned_line2
	;owned, color?
	bit		0,a
	jr		nz,shop_print_card_brown_line2
	bit		1,a
	jr		nz,shop_print_card_blue_line2
	;green
	ld		a,SHOP_TOKEN_GREEN_OFFSET
	jr		shop_print_card_owned_line2_in_or_out
shop_print_card_brown_line2:
	ld		a,SHOP_TOKEN_BROWN_OFFSET
	jr		shop_print_card_owned_line2_in_or_out
shop_print_card_blue_line2:
	ld		a,SHOP_TOKEN_BLUE_OFFSET

shop_print_card_owned_line2_in_or_out:
	push	af
	ld		a,[tmp_buffer3+3]		;a=flags
	ld		d,a						;d=flags
	bit		7,d						;in deck?
	jr		z,shop_print_card_owned_greyout_line2
	;is in deck
	ld		d,SHOP_TOKEN_BLUE
	jr		shop_print_card_owned_print_line2
shop_print_card_owned_greyout_line2:	
	;is not in deck
	ld		d,SHOP_TOKEN_BLUE_GREYOUT
	
shop_print_card_owned_print_line2:
	pop		af
	add		a,d						;base (d (grey or not) + (a offset)
	ld		[hl],a
	inc		a
	inc		hl
	ld		[hl],a
	jr		shop_print_card_line3

shop_print_card_not_owned_line2:	
	xor		a
	ld		[hl],a
	inc		hl
	ld		[hl],a

shop_print_card_line3:
	inc		hl						;don't forget it!!!
	ld		a,CARD_LEFT_TILE
	ld		[hl],a
	inc		hl	
	
	push	hl
	
	ld		h,[iy+21]
	ld		l,[iy+20]				;de pointer to card title
	
	ld		d,0
	ld		e,8
	
	add		hl,de
	push	hl
	pop		ix						;ix src set

	pop		hl
	;if [tmp_buffer2+5] contains zero, just erase 8 places
									;hl dest set			
	ld		a,[tmp_buffer3+5]
	and		a
	jr		z,shop_print_card_just_delete_title_line3
	
	ld		a,1						;number of lines (just 1)	
	call	print_string0_mem		;print title second line (card line 3)
	jr		shop_print_card_just_after_title_line3
	
shop_print_card_just_delete_title_line3:
	xor		a
	ld		[hl],a
	REPEAT	7						;TODO: optimize!	
	inc		hl
	ld		[hl],a
	ENDREPEAT
shop_print_card_just_after_title_line3:	
	
	ld		hl,[tmp_buffer3+1]		;dest base
	ld		d,0
	ld		e,33	
	add		hl,de					;hl points at right card border (second card line)
	ld		a,CARD_RIGHT_TILE
	ld		[hl],a
	inc		hl						;hl next dest address to write 

	
;--------------
	ld		a,[tmp_buffer3+3]		;a=flags
	bit		6,a						;owned?
	jr		z,shop_print_card_not_owned_line3
	;owned, color?
	bit		0,a
	jr		nz,shop_print_card_brown_line3
	bit		1,a
	jr		nz,shop_print_card_blue_line3
	;green
	ld		a,SHOP_TOKEN_GREEN_OFFSET+2
	jr		shop_print_card_owned_line3_in_or_out
shop_print_card_brown_line3:
	ld		a,SHOP_TOKEN_BROWN_OFFSET+2
	jr		shop_print_card_owned_line3_in_or_out
shop_print_card_blue_line3:
	ld		a,SHOP_TOKEN_BLUE_OFFSET+2

shop_print_card_owned_line3_in_or_out:
	push	af
	ld		a,[tmp_buffer3+3]		;a=flags
	ld		d,a						;d=flags
	bit		7,d						;in deck?
	jr		z,shop_print_card_owned_greyout_line3
	;is in deck
	ld		d,SHOP_TOKEN_BLUE
	jr		shop_print_card_owned_print_line3
shop_print_card_owned_greyout_line3:	
	;is not in deck
	ld		d,SHOP_TOKEN_BLUE_GREYOUT
	
shop_print_card_owned_print_line3:
	pop		af
	add		a,d						;base (d (grey or not) + (a offset)
	ld		[hl],a
	inc		a
	inc		hl
	ld		[hl],a
	jr		shop_print_card_line4

shop_print_card_not_owned_line3:	
;set cost pointer
	ld		a,[tmp_buffer3+4]		;a=card weight
	push	hl
	call	get_card_price
	pop		hl
	;hl is already set
	push	hl
	call	calc_two_digits_counter_dest_hl
	pop		hl
	inc		hl 						;move two digits (two mem positions), this is the first ...
shop_print_card_line4:
	inc		hl
	ld		a,CARD_LEFT_TILE		;begin line2
	ld		[hl],a
	inc		hl	

	ld		a,[tmp_buffer3+3]		;a=flags
	bit		0,a
	jr		nz,shop_print_card_brown_line4
	bit		1,a
	jr		nz,shop_print_card_blue_line4
	;green
	ld		a,GREEN_SQUARE_CORNER_NW
	jr		shop_print_card_colorbar_line4
shop_print_card_brown_line4:
	ld		a,BROWN_SQUARE_CORNER_NW
	jr		shop_print_card_colorbar_line4
shop_print_card_blue_line4:
	ld		a,BLUE_SQUARE_CORNER_NW

shop_print_card_colorbar_line4:
	ld		[hl],a
	push	af
	add		a,SQUARE_OFFSET_UP
	REPEAT	6
	inc		hl
	ld		[hl],a
	ENDREPEAT
	inc		hl	
	pop		af
	add		a,SQUARE_OFFSET_CORNER_NE				;may be inc a as well
	ld		[hl],a
	inc		hl
	ld		a,CARD_RIGHT_TILE
	ld		[hl],a
	inc		hl						
	xor		a
	ld		[hl],a
	inc		hl
	;and finally...
	ld		[hl],a	
	
	ret





;shop_card_list must be populated
;prints shop deck in shop_card_deck_buffer
shop_print_deck:

	ld		hl,shop_card_list
	push	hl
	pop		ix
	ld		a,[ix]				;ix=shopcard list

	push	ix
	ld		hl,shop_card_deck_buffer
	call	shop_print_card

	pop		ix
	push	ix
	inc		hl
	ld		a,[ix+1]
	call	shop_print_card

	pop		ix
	push	ix
	inc		hl
	ld		a,[ix+2]
	call	shop_print_card


	pop		ix
	push	ix
	inc		hl
	ld		a,[ix+3]
	call	shop_print_card


	pop		ix
	push	ix
	inc		hl
	ld		a,[ix+4]
	call	shop_print_card


	pop		ix
	inc		hl
	ld		a,[ix+5]
	call	shop_print_card
	
	ret


	;render from shop_card_deck_buffer (display)
shop_display_deck:

	ld		bc,0x1800			;24 lines
	
	ld		hl,shop_card_deck_buffer	
	ld		de,NAMTBL
shop_display_deck_loop:
	push	bc
	push	hl
	push	de
		
	ld		bc,0x000c			;12 tiles
	call 	0x005c
	
	
	ld		b,0
	ld		c,32
	pop		hl				;old de value
	add		hl,bc
	push	hl
	pop		de				;new dest
	
	pop		hl
	ld		b,0
	ld		c,12
	add		hl,bc			;src=src+12
	
	pop		bc
	djnz	shop_display_deck_loop

	ret






;updates cursor sprites
display_cursor:
	ld		hl,tmp_buffer3
	push	hl
	pop		ix				;ix=dest
	
	ld		hl,cursor_data
	xor		a
	cp		[hl]			;sprites color selection
	jr		z,display_cursor_play_selected
	ld		[ix+3],14		;selected
	ld		[ix+7],13		;grayed out
	jr		display_cursor_color_end		
	
display_cursor_play_selected:
	ld		[ix+3],13		;grayed out
	ld		[ix+7],14		;selected
display_cursor_color_end:	
							;sprites position selection	
	inc		hl				;hl pointing at mini card number (0-5)
	ld		b,24
	ld		c,[hl]
							;c=c*24
	push	bc
	pop		de				;de = bc 
	call	multiply		;hl = d * e
	push	hl
	pop		bc				;bc = c*24
							
							
	ld		hl,CURSOR_X_F
	add		hl,bc			;l = CURSOR_X final position sprites
	ld		[ix+1],l		
	ld		[ix+5],l		
	
	;cursor y (always the same) TODO: move to a loading routine
	ld		[ix],CURSOR_Y		
	ld		hl,CURSOR_Y
	ld		b,0
	ld		c,8
	add		hl,bc
	ld		[ix+4],l

	;sprite patterns
	ld		[ix+2],0
	ld		[ix+6],4
	
	ld 		hl,tmp_buffer3
	ld 		de,SPRATR
	ld 		bc,2*4 ;(2 sprites * 4 attributes)
	call 	0x005c		;copia a memoria de video
	ret


	ret

	
hide_cursor_sprites:
	ld		hl,tmp_buffer
	push	hl
	pop		ix
	
	ld		[ix],193					;>192
	ld		[ix+1],0
	ld		[ix+2],0
	ld		[ix+3],13
	
	ld		[ix+4],193					;>192
	ld		[ix+5],0
	ld		[ix+6],4
	ld		[ix+7],13

	ld 		hl,tmp_buffer
	ld 		de,SPRATR
	ld 		bc,2*4 ;(2 sprites * 4 attributes)
	call 	0x005c		;copia a memoria de video


	ret
	
	
	

;shows player minicards
display_player_hand:
	ld		ix,player_hand
	ld		a,[ix]
	
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	and		0x01
	ld		b,a
	pop		ix
	ld		a,[ix]
	ld		de,MINICARD_VRAM_0
	call	display_minicard


	ld		a,[ix+1]
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	ld		b,a
	pop		ix
	ld		a,[ix+1]
	ld		de,MINICARD_VRAM_1
	call	display_minicard


	ld		a,[ix+2]
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	ld		b,a
	pop		ix
	ld		a,[ix+2]
	ld		de,MINICARD_VRAM_2
	call	display_minicard


	ld		a,[ix+3]
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	ld		b,a
	pop		ix
	ld		a,[ix+3]	
	ld		de,MINICARD_VRAM_3
	call	display_minicard


	ld		a,[ix+4]
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	ld		b,a
	pop		ix
	ld		a,[ix+4]	
	ld		de,MINICARD_VRAM_4
	call	display_minicard


	ld		a,[ix+5]
	push	ix
	ld		hl,player_tower_height
	call	is_card_playable	
	cpl		
	ld		b,a
	pop		ix
	ld		a,[ix+5]	
	ld		de,MINICARD_VRAM_5
	call	display_minicard
	
	ret



;de vram dest address
;a card number
;b = 0 regular , 1 greyed out 
display_minicard:
	push	de				;(*1)
	
	ld		hl,tmp_buffer3
	ld		[hl],b
	push	hl
	pop		iy				;tmp_buffer contains flag to know whether greyed out or not 
	
	call	get_card_address

	;let's find out the card color
	inc		hl				;hl+1 is the flags byte
	ld		a,[hl]
	and		0x01			;TODO: bit comparison!!!
	cp		0x01			;brown?
	jr		z,display_minicard_brown
	ld		a,[hl]
	and		0x02
	cp		0x02			;blue?
	jr		z,display_minicard_blue
	;green
	bit		0,[iy]
	jr		nz,display_minicard_green_greyedout
	ld		hl,minicard_green
	jr		display_minicard_color_end
display_minicard_green_greyedout:
	ld		hl,minicard_green_greyedout
	jr		display_minicard_color_end

display_minicard_brown:	
	bit		0,[iy]
	jr		nz,display_minicard_brown_greyedout
	ld		hl,minicard_brown
	jr		display_minicard_color_end
display_minicard_brown_greyedout:
	ld		hl,minicard_brown_greyedout
	jr		display_minicard_color_end

	
display_minicard_blue:
	bit		0,[iy]
	jr		nz,display_minicard_blue_greyedout
	ld		hl,minicard_blue		
	jr		display_minicard_color_end	
display_minicard_blue_greyedout:	
	ld		hl,minicard_blue_greyedout
	
	
display_minicard_color_end:
	pop		de				;(*1)
	ld		bc,3
	ld		a,4				;a=number of rows	
display_minicard_loop:	
	push	hl				;
	push	de				;save hl,bc for later
	push	af
	call	0x05c			;draw row on vram
	pop		af
	dec		a
	jr		z,display_minicard_loop_end
	
	pop		hl
	ld		bc,32
	add		hl,bc		
	push	hl
	pop		de				;de ready	
	
	pop		hl
	ld		bc,3
	add		hl,bc			;hl	ready
							;bc already 3
	jr		display_minicard_loop
display_minicard_loop_end:
	pop		hl
	pop		de				;restore the stack

	ret







;a=LCARDART_F_TILE or RCARDART_F_TILE
;ix=pointing at the right card mem address
;doesn't modify VRAM, just gets ready for later use
;updating card_art_buffer and card_art_buffer_color buffers
;SAVES on card_art_buffer LCARDART_F_TILE or RCARDART_F_TILE  , card_art_buffer+1 starts actual graphics
load_card_art_ram:

	ld		hl,card_art_buffer
	ld		[hl],a							;saves whether right or left for render this buffer later on screen

	
;art graphics
	;unpack
	ld		h,[ix+25]		;			
	ld		l,[ix+24]		;
	inc		hl
	inc		hl				;hl=address where the card graphic begins
	
	push	ix
	
	di
	call	setrompage0
	
	ld		de,card_art_buffer+1
	call	unpack
	
	call	recbios
	ei

	pop		ix
;art colors

	;unpack
	ld		h,[ix+25]		;			
	ld		l,[ix+24]		;hl pointer to color table pointer
	push	hl
	pop		ix

	di
	call	setrompage0

	ld		h,[ix+1]		;			
	ld		l,[ix]		;hl where color table begins	

	ld		de,card_art_buffer_color
	
	call	unpack
	
	call	recbios
	ei

	ret




;Just moves to vram  graphics & color asap in order to display cart art
;so card_art_buffer & card_art_buffer_color MUST BE POPULATED
display_card_art:

	;left or right card?
	ld		hl,card_art_buffer
	ld		a,[hl]
	
	cp		LCARDART_F_TILE
	jr		z,display_card_updatevrampatternscolors_LCARDART_F_TILE
;colors
	ld		de,CPU_CARD_DETAIL_COL_BLK1	
	push	de
;patterns 
	ld		de,CPU_CARD_DETAIL_CH_BLK1	
	jr		display_card_updatevrampatternscolors_end

display_card_updatevrampatternscolors_LCARDART_F_TILE:	
;colors
	ld		de,PLAYER_CARD_DETAIL_COL_BLK1	
	push	de
;patterns
	ld		de,PLAYER_CARD_DETAIL_CH_BLK1	
display_card_updatevrampatternscolors_end:

	;character data dump
	;		de already holds vram dest ch bank1
	ld		hl,card_art_buffer+1				;first byte is just right or left card flag
	ld		bc,24*8
	call	0x005c

	pop		de
	;color data dump
	;		de already holds vram dest color bank1
	ld		hl,card_art_buffer_color
	ld		bc,24*8
	call	0x005c

	ret







card_dump:
	ld		hl,card_detail_buffer
	ld		a,[hl]
	cp		LCARDART_F_TILE	;left?	
	jr		z,card_dump_left_side_cardmem
	ld		de,CPU_CARD_DETAIL
	jr		card_dump_vram_dump	
card_dump_left_side_cardmem:	
	ld		de,PLAYER_CARD_DETAIL
card_dump_vram_dump:	
	;ld		hl,tmp_buffer
	ld		hl,card_detail_buffer+2

	ld		a,16				;16 lines
card_dump_vram_dump_loop:
	push	af
	ld		b,0
	ld		c,10
	push	hl					
	push	de					;save memsrc vramdest  

	call	0x005c
	ld		b,0
	ld		c,32

	pop		hl		;hl=de
	add		hl,bc	;de+(32)
	push	hl
	pop		de		;de=de+32

	ld		bc,10
	pop		hl
	add		hl,bc	;hl=hl+10

	pop		af
	dec		a
	jr		nz,card_dump_vram_dump_loop

	;clear flags left & right
	ld		a,[dump_flags]
	and		11111100b
	ld		[dump_flags],a


	ret






display_card:
	;change vram font & card color
	;card_detail_buffer has all info

	;card_detail_buffer LCARDART_F_TILE or RCARDART_F_TILE
	;card_detail_buffer+1 color flag
	;card_detail_buffer+2 card drawing begins 
	call	battle_update_card_font_color
	
	;art dump
	call	display_card_art

	;card dump
	call	card_dump
	

	ret





;a card number
;l (LCARDART_F_TILE or RCARDART_F_TILE)
;Updates card_detail_buffer with the 'a' card
print_card:
	;Left or right?
	push	af
	push	hl


	;set screen update flag
	ld		a,l
	cp		LCARDART_F_TILE
	jr		z,print_card_set_buffer_pointer_left
	ld		a,0x2						;right card dump flag 	
	jr		print_card_set_buffer_pointer_end
print_card_set_buffer_pointer_left:
	ld		a,0x1						;left card dump flag 
print_card_set_buffer_pointer_end:	
	
	
	;update display card flag in order to display new card on screen
	push	af
	ld		a,[dump_flags]
	ld		h,a
	pop		af
	or		h						;a=a or h (flag or current flags register)
	ld		[dump_flags],a
	;remember
	;0x1->left card
	;0x2->right card
	
	pop		hl
	pop		af
	
	push	hl	;(*1)


	;calc card mem right address
	ld		d,a
	ld		e,CARD_REG_SIZE
	call	multiply
	push	hl				;save despl=(card number * card reg size)

	ld		hl,cards_regs
	pop		bc				;ready for base(first card reg)+despl	
	add		hl,bc			;hl pointing at the right card mem address

	push	hl				;save right card mem address
	
	
	;save card mem address into the first two bytes of the buffer for later use
	ld		ix,card_detail_buffer
	ld		[ix],l
	ld		[ix+1],h		;tmp_buffer|shop_card_deck_buffer,tmp_buffer+1|shop_card_deck_buffer+1 has right reg card address
 
	pop		ix				;ix pointing at the right card mem address

	
	
	;update graphic art on ram
	pop		hl				;(*1);l=LCARDART_F_TILE or RCARDART_F_TILE
	ld		a,l
	push	af				;saved for later (**1)

	call	load_card_art_ram
	;card_art_buffer and card_art_buffer_color buffers updated

	pop		af	;(**1)		;a holds LCARDART_F_TILE or RCARDART_F_TILE
	

	ld		ix,card_detail_buffer
	ld		h,[ix+1]
	ld		l,[ix]			;hl card_record start


	ld		[ix],a			;card_detail_buffer tells if left or right card

	call	print_card_mem
							
	;at this point 
	;card_detail_buffer is LCARDART_F_TILE or RCARDART_F_TILE
	;card_detail_buffer+1 

	ret








;hl	card_record_start
;card_detail_buffer contains already LCARDART_F_TILE or RCARDART_F_TILE
;rewrites card_detail_buffer 
;card drawing begins at card_detail_buffer+2
;card_detail_buffer+1 will hold color flag for later render
print_card_mem:

	push	hl


	;redraw card from rom 
	ld		hl,card_detail_buffer
	ld		a,[hl]
	cp		LCARDART_F_TILE
	jr		z,print_card_mem_leftcard
	;right card
	ld		hl,right_blank_card
	ld		c,FONT_OFFSET_RIGHT_CARD
	jr		print_card_mem_leftorright_alreadyset	
print_card_mem_leftcard:
	ld		hl,left_blank_card
	ld		c,FONT_OFFSET_LEFT_CARD

print_card_mem_leftorright_alreadyset:
	ld		de,card_detail_buffer+2
	push	bc					;saves c for later use
	call	unpack
	pop		bc
	
	pop		iy					;card record start
	
	
	;save color flags
	ld		hl,card_detail_buffer+1
	ld		a,[iy+1]					;card flags
	ld		[hl],a						;saved on second byte of the buffer
	
	
	;write card title	
	ld		h,[iy+21]
	ld		l,[iy+20]					;hl=pointer to the title
	
	push	hl
	pop		ix							;ix title text address, src
	ld		hl,card_detail_buffer+2+11	;hl dest
										;c already set
	ld		a,2							;number of lines
	ld		b,2							;bytes to skip after every line
	
	push	bc							;save c for later use
	call	print_string0_mem_with_skip	;title
	pop		bc

	
	;write card text
	ld		h,[iy+23]
	ld		l,[iy+22]

	push	hl
	pop		ix							;ix src	
	ld		hl,card_detail_buffer+2+91	;hl dest
										;c already set
	ld		a,5							;number of lines
	ld		b,2							;bytes to skip at the end of every single line
	push	bc							;save c for later use (holds font offset)
	call	print_string0_mem_with_skip	;print txt in buffer
	pop		bc

	
	;write cost value
	ld		a,[iy+3]					;a=card cost
	ld		hl,graphics_buffer			;dest for two ascii digits
		
	call	calc_two_digits_counter_dest_hl			

	ld		hl,graphics_buffer+2
	xor		a
	ld		[hl],a						;set 0 to know when string is finished (if not it's gonna write a long line and not just two digits)
	;and send to buffer
	
	ld		hl,graphics_buffer
	push	hl
	pop		ix							;ix src	
	ld		hl,card_detail_buffer+2+141+6;hl dest
										;c already set
	ld		a,1							;number of lines
	ld		b,2							;bytes to skip at the end of every single line					;TODO: probably not needed
	call	print_string0_mem_with_skip	;print txt in buffer

	
	ret
	




;hl	dest
;a		lines
;ix	src
;returns a=0 if zero was found, a=1 if zero wasn't found
;all basic registers are modified
print_string0_mem:
print_string0_mem_line_loop:	
	ld		b,CARD_TEXT_WIDTH
	push	af	

print_string0_mem_char_loop:
	xor		a
	cp		[ix]
	jr		z,print_string0_mem_fill_0
	ld		a,[ix]
	ld		[hl],a
	inc		ix
	inc		hl
	djnz	print_string0_mem_char_loop

	pop		af
	dec		a
	jr		nz,print_string0_mem_line_loop
	jr		print_string0_mem_end

print_string0_mem_fill_0:	
	pop		af		;a=number of lines reamining to go
	ld		c,a
	push	bc		;save b (remaining chars to go)
	ld		b,0		;bc=a

	REPEAT	3
			sla		c
			rl		b
	ENDREPEAT					;d;bc=bc*8 2pow(3) ;bc=bc*8=a*8	

	pop		af		;a=old b
	dec		a
	add		a,c		;bc = a*8+(b-1)
	ld		c,a

	ld		a,0
	ld		[hl],a

	push	hl
	pop		de	
	inc		de		;de=hl+1
	ldir

	xor		a		;returns a=0 if 0 was found
	ret
print_string0_mem_end:	

	ld		a,1		;returns a=1 if 0 wasn't found
	ret





;a==0 left, a==1 right
;pointer_battle_backgrnd must be already set!

print_battle_background:

	push	af
	;buffer cleaning
	and		a
	jr		z,print_battle_background_clean_left_buffer
	ld		hl,right_backgrnd_buffer
	jr		print_battle_background_clean_end
print_battle_background_clean_left_buffer:
	ld		hl,left_backgrnd_buffer
print_battle_background_clean_end:	

	xor		a
	ld		[hl],a
	ld		d,h
	ld		e,l
	inc		de
	ld		bc,65
	ldir
	pop	af



	ld		hl,[pointer_battle_backgrnd]
	push	hl
	
	push	af
	and		a
	jr		z,print_battle_background_left
	;right
	ld		de,right_backgrnd_buffer+36-6
	ld		hl,battle_background1+5
	
	jr		print_battle_background_lower_line
	
print_battle_background_left:
	ld		de,left_backgrnd_buffer+36-6
	ld		hl,battle_background1+5+6
	

print_battle_background_lower_line:	
	ld		bc,6
	ldir
	
	pop		af
	and		a
	jr		z,print_battle_background_left_2
	;right
	ld		hl,right_backgrnd_buffer
	jr		print_battle_background_main
	
print_battle_background_left_2:
	ld		hl,left_backgrnd_buffer

print_battle_background_main:
	
	pop		de						;pointer to src
	ld		b,5

print_battle_background_main_loop:
	push	bc
	
	ex		de,hl
	
	ld		a,[hl]					;getting from src
	
	ex		de,hl					;hl now dest, de src
		
	push	de						;saving src
	
	ld		[hl],a
	ld		d,h
	ld		e,l
	inc		de
	ld		bc,5
	ldir

	inc		hl						;set dst pointer for next loop

	pop		de
	inc		de						;src=src +1
	
	pop		bc
	djnz	print_battle_background_main_loop


	ret


;a==0 left, a==1 right
;right_backgrnd_buffer or left_backgrnd_buffer must be ready
display_battle_background_tower_and_wall:
	
	and		a
	jr		z,display_battle_background_tower_and_wall_left
	ld		hl,right_backgrnd_buffer
	ld		de,NAMTBL+58								;right
	jr		display_battle_background_tower_and_wall_main

display_battle_background_tower_and_wall_left:
	ld		hl,left_backgrnd_buffer
	ld		de,NAMTBL+32								;left

display_battle_background_tower_and_wall_main:
	ld		b,11
display_battle_background_tower_and_wall_loop:	
	;hl set
	;de set
	push	bc
	ld		bc,6
	push	hl
	push	de
	call	0x005c
	pop		de
	pop		hl
	ld		bc,6

	add		hl,bc										;next vram line
	ex		de,hl
	ld		bc,32
	add		hl,bc
	ex		de,hl
	
	pop		bc
	djnz	display_battle_background_tower_and_wall_loop

	ret







print_towers_walls_on_background:

	ld		a,[player_tower_height]
	cp		0
	jr		z,print_towers_walls_on_background_after_ptower
	call	calc_tower_wall
	call	set_player_tower	
	call	print_tower_or_wall
print_towers_walls_on_background_after_ptower:

	ld		a,[cpu_tower_height]
	cp		0
	jr		z,print_towers_walls_on_background_after_ctower
	call	calc_tower_wall
	call	set_cpu_tower	
	call	print_tower_or_wall
print_towers_walls_on_background_after_ctower:

	ld		a,[player_wall_height]
	cp		0
	jr		z,print_towers_walls_on_background_after_pwall
	call	calc_tower_wall
	call	set_player_wall	
	call	print_tower_or_wall
print_towers_walls_on_background_after_pwall:

	ld		a,[cpu_wall_height]
	cp		0
	jr		z,print_towers_walls_on_background_after_cwall
	call	calc_tower_wall
	call	set_cpu_wall	
	call	print_tower_or_wall
print_towers_walls_on_background_after_cwall:

	ret


/*
;a = how much high
;de = lowest position in pattern table
;tmp_buffer = 2 bytes with the drawing per floor
print_tower_or_wall:
	ld		hl,tmp_buffer3+2
	ld		[hl],a

	ld		a,0
print_tower_or_wall_loop:	
	push	af
	ld		hl,tmp_buffer3+2
	cp		[hl]
	jr		z,print_tower_or_wall_buffer_to_delete
print_tower_or_wall_buffer_to_delete_end:	
	push	de
	ld		hl,tmp_buffer3
	ld		bc,2
	call 	0x005c

	ld		hl,32
	push	hl
	pop		de

	pop		hl			;hl=pattern table pos, de=32

	scf
	ccf					;carry flag = 0
	sbc		hl,de
	push	hl
	pop		de			;de=de-32

	pop		af			;get counter
	inc		a	
	cp		10		
	jr		nz,print_tower_or_wall_loop
	jr		print_tower_or_wall_end



print_tower_or_wall_buffer_to_delete:
	ld		hl,tmp_buffer3
	ld		[hl],0
	inc		hl
	ld		[hl],0
	jr		print_tower_or_wall_buffer_to_delete_end

print_tower_or_wall_end:
	ret

*/





;a = how much high
;de = lowest position in pattern table
;tmp_buffer = 2 bytes with the drawing per floor
print_tower_or_wall:
	
	ld		hl,tmp_buffer3+4
	ld		[hl],a

	ld		a,0
print_tower_or_wall_loop:	
	push	af
	ld		hl,tmp_buffer3+4
	cp		[hl]
	jr		z,print_tower_or_wall_end
print_tower_or_wall_buffer_to_delete_end:	
	push	de
	ld		hl,tmp_buffer3
	ld		bc,2
	ldir						;de dest to calulated buffer position, hl source (tmp_buffer3 first and second byte), bc count 2

	ld		hl,6				;dest buffer 11*6 ... 6 bytes backwards shall begin previous line
	push	hl
	pop		de

	pop		hl			;hl=pattern table pos, de=6

	scf
	ccf					;carry flag = 0
	sbc		hl,de
	push	hl
	pop		de			;de=de-6

	pop		af			;get counter
	inc		a	
	cp		10		
	jr		nz,print_tower_or_wall_loop

print_tower_or_wall_end:
	pop		af
	
	;de already set
	ld		hl,tmp_buffer3+2
	ld		bc,2
	ldir
	
	ret







;a=height
calc_tower_wall:
	ld		hl,tmp_buffer3
	call	binbcd

	ld		a,[tmp_buffer3]
	;inc		a						;a = how tall tower/wall must be in squares

	ret



set_player_tower:
	ld		hl,tmp_buffer3
	ld		[hl],TOWER_FRONT_TILE
	inc		hl
	ld		[hl],TOWER_BACK_TILE	
	inc		hl
	ld		[hl],TOWER_FRONT_TOP_TILE
	inc		hl
	ld		[hl],TOWER_BACK_TOP_TILE			;buffer has the right two patterns
	
	ld		de,left_backgrnd_buffer+(10*6) 	;dest pointer to buffer (tower/wall base)

	ret


set_cpu_tower:
	ld		hl,tmp_buffer3
	ld		[hl],TOWER_FRONT_TILE
	inc		hl
	ld		[hl],TOWER_BACK_TILE
	inc		hl
	ld		[hl],TOWER_FRONT_TOP_TILE
	inc		hl
	ld		[hl],TOWER_BACK_TOP_TILE			;buffer has the right two patterns

	ld		de,right_backgrnd_buffer+64 	;dest pointer to buffer (tower/wall base)

	ret


set_player_wall:
	ld		hl,tmp_buffer3
	ld		[hl],P_WALL_FRONT_TILE
	inc		hl
	ld		[hl],P_WALL_BACK_TILE	
	inc		hl
	ld		[hl],P_WALL_FRONT_TOP_TILE
	inc		hl
	ld		[hl],P_WALL_BACK_TOP_TILE			;buffer has the right two patterns
	
	ld		de,left_backgrnd_buffer+(10*6)+3 	;dest pointer to buffer (tower/wall base)

	ret


set_cpu_wall:
	ld		hl,tmp_buffer3
	ld		[hl],C_WALL_FRONT_TILE
	inc		hl
	ld		[hl],C_WALL_BACK_TILE	;tmp buffer has the right two patterns
	inc		hl
	ld		[hl],P_WALL_FRONT_TOP_TILE
	inc		hl
	ld		[hl],P_WALL_BACK_TOP_TILE			;buffer has the right two patterns
	
	ld		de,right_backgrnd_buffer+64-3 	;dest pointer to buffer (tower/wall base)

	ret




display_one_digits_counters:
	ld		a,[player_dungeon_value]
	call	calc_one_digit_big_counter
	ld		de,PLAYER_DUNGEON
	call	print_one_big_digit_counter

	ld		a,[cpu_dungeon_value]
	call	calc_one_digit_big_counter
	ld		de,CPU_DUNGEON
	call	print_one_big_digit_counter

	ld		a,[player_magic_value]
	call	calc_one_digit_big_counter
	ld		de,PLAYER_MAGIC
	call	print_one_big_digit_counter

	ld		a,[cpu_magic_value]
	call	calc_one_digit_big_counter
	ld		de,CPU_MAGIC
	call	print_one_big_digit_counter

	ld		a,[player_quarry_value]
	call	calc_one_digit_big_counter
	ld		de,PLAYER_QUARRY
	call	print_one_big_digit_counter

	ld		a,[cpu_quarry_value]
	call	calc_one_digit_big_counter
	ld		de,CPU_QUARRY
	call	print_one_big_digit_counter

	ret


;a holds the numer to display (<10)
;gets ready tmp_buffer (4 bytes)
calc_one_digit_big_counter:
	cp		10			
	ret		nc			;a>10
	ret		z			;a==10

;offset = a * 4 = a << 2
	sla		a
	sla		a
	add		BIG_NUMBER_0	;offset+base

	ld		hl,tmp_buffer3
	REPEAT	3
	ld		[hl],a
	inc		hl
	inc		a
	ENDREPEAT
	ld		[hl],a			;4 times	

	ret


;tmp_buffer must contain 2x2 values
;de init pattern table position
print_one_big_digit_counter:
	push	de

	ld		hl,tmp_buffer3
	ld		bc,2	
	call 	0x005c
;TODO: review if de & hl have the right value

	ld		hl,32

	pop		de
	add		hl,de			
	push	hl
	pop		de				;de=de+32

	ld		hl,tmp_buffer3+2	;hl=hl+2
	ld		bc,2
	call 	0x005c

	ret	


display_two_digits_counters:

	ld		a,[player_tower_height]
	call	calc_two_digits_counter
	ld		de,PLAYER_TOWER
	call	print_two_digit_counter

	ld		a,[player_wall_height]
	call	calc_two_digits_counter
	ld		de,PLAYER_WALL
	call	print_two_digit_counter

	ld		a,[cpu_tower_height]
	call	calc_two_digits_counter
	ld		de,CPU_TOWER
	call	print_two_digit_counter

	ld		a,[cpu_wall_height]
	call	calc_two_digits_counter
	ld		de,CPU_WALL
	call	print_two_digit_counter

	ld		a,[player_foes_value]
	call	calc_two_digits_counter
	ld		de,PLAYER_FOES
	call	print_two_digit_counter

	ld		a,[cpu_foes_value]
	call	calc_two_digits_counter
	ld		de,CPU_FOES
	call	print_two_digit_counter

	ld		a,[player_gems_value]
	call	calc_two_digits_counter
	ld		de,PLAYER_GEMS
	call	print_two_digit_counter

	ld		a,[cpu_gems_value]
	call	calc_two_digits_counter
	ld		de,CPU_GEMS
	call	print_two_digit_counter

	ld		a,[player_bricks_value]
	call	calc_two_digits_counter
	ld		de,PLAYER_BRICKS
	call	print_two_digit_counter

	ld		a,[cpu_bricks_value]
	call	calc_two_digits_counter
	ld		de,CPU_BRICKS
	call	print_two_digit_counter

	ret



;tmp_buffer must contain ascii codes
;de pattern table position
print_two_digit_counter:
	ld		hl,tmp_buffer3
	ld		bc,2

	call 	0x005c

	ret



;a contains the value (never higher than 99)
;tmp_buffer bytes 0 and 1 holds ascii values to be printed
calc_two_digits_counter:
	
	ld		hl,tmp_buffer3
	call	calc_two_digits_counter_dest_hl
	ret






;a contains the value (never higher than 99)
;hl pointer to leave counter text
;returns buffer pointed by hl & hl+1 with ascii digits for number 
calc_two_digits_counter_dest_hl:
	cp		100			
	ret		nc			;a>100
	ret		z			;a==100
		
	push	hl			;saving hl for later
	call	binbcd

	pop		hl			;restore hl
	ld		a,ASC_0
	add		a,[hl]
	ld		[hl],a

	inc		hl

	ld		a,ASC_0
	add		a,[hl]
	ld		[hl],a		

	ret








;tmp_buffer must contain ascii codes
;hl src
;de pattern table position
print_three_digit_counter:
	;ld		hl,tmp_buffer
	ld		bc,3

	call 	0x005c

	ret




;a contains the value (max 255 obviously)
;hl address dest buffer
;tmp_buffer bytes 0 1 & 2 holds ascii values to be printed
calc_three_digits_counter:
	cp		100			
	ret		nc			;a>100
	ret		z			;a==100
		
	;ld		hl,tmp_buffer
	push	hl
	call	binbcd_3digits
;[tmp_buffer]=first digit, [tmp_buffer+1]=second digit, [tmp_buffer+2]=third digit
	;ld		hl,tmp_buffer
	pop		hl
	ld		a,ASC_0
	add		a,[hl]
	ld		[hl],a

	inc		hl

	ld		a,ASC_0
	add		a,[hl]
	ld		[hl],a		

	inc		hl

	ld		a,ASC_0
	add		a,[hl]
	ld		[hl],a		

	ret



	
	
	
	
;main menu code	
;
init_main_menu:
	
	call	cls_screen
	
	;extra graphics here
	
	/*
	ld		hl,main_menu_title				;title
	ld		de,NAMTBL+MMENU_TITLE
	ld		bc,8
	call	0x005c
	ld		hl,main_menu_title+8			;title next line
	ld		de,NAMTBL+MMENU_TITLE+32
	ld		bc,5
	call	0x005c

	ld		hl,main_menu_subtitle			;subtitle
	ld		de,NAMTBL+MMENU_TITLE+(32*3)
	ld		bc,8
	call	0x005c
	ld		hl,main_menu_subtitle+8			;subtitle next line
	ld		de,NAMTBL+MMENU_TITLE+(32*4)
	ld		bc,9
	call	0x005c

	ld		hl,main_menu_subtitle2			;subtitle2
	ld		de,NAMTBL+MMENU_TITLE+(32*5)
	ld		bc,8
	call	0x005c
	ld		hl,main_menu_subtitle2+8		;subtitle2 next line
	ld		de,NAMTBL+MMENU_TITLE+(32*6)
	ld		bc,9
	call	0x005c
*/
	call	load_logo
	call	display_logo
	
	
	;options
	ld		hl,main_menu_option0_txt			
	ld		de,NAMTBL+MMENU_FIRST_OPTION_START
	ld		bc,10
	call	0x005c

	ld		hl,main_menu_option1_txt			
	ld		de,NAMTBL+MMENU_FIRST_OPTION_START+(32*2)
	ld		bc,4
	call	0x005c
	
	ld		hl,main_menu_option2_txt			
	ld		de,NAMTBL+MMENU_FIRST_OPTION_START+(32*4)
	ld		bc,10
	call	0x005c
	
	ld		hl,main_menu_option3_txt			
	ld		de,NAMTBL+MMENU_FIRST_OPTION_START+(32*6)
	ld		bc,4
	call	0x005c
	
	ld		hl,main_menu_option4_txt			
	ld		de,NAMTBL+MMENU_FIRST_OPTION_START+(32*8)
	ld		bc,4
	call	0x005c
		
	call	mmenu_display_cursor
	
	ld		a,TUNE_MMENU
	call	start_music
	
	ret
	
;TODO: /////////////this is temporary code. Final version will NEVER be like this	
;af,hl,bc,de modified	
mmenu_display_cursor:
	;we will use sprites rather than tiles, but this is a temporary quick solution
	;
	
	;delete all posible positions
	ld		b,5
	ld		hl,NAMTBL+MMENU_CURSOR_START
	ld		de,63
mmenu_display_cursor_loop:
	ld		a,0
	call	0x004d

	inc		hl
	ld		a,0
	call	0x004d
	
	add		hl,de
	djnz	mmenu_display_cursor_loop

	;calculate de reg value (dest at vram) based on MMENU_CURSOR_START and mmenu_position
	;de=MMENU_CURSOR_START + (64*mmenu_position)
	ld		h,0
	ld		a,[mmenu_option]
	ld		l,a								;hl=mmenu_position
	REPEAT	6
			sla		l
			rl		h
	ENDREPEAT
											;hl=mmenu_position*64
	ld		de,NAMTBL+MMENU_CURSOR_START
	add		hl,de
	
	ex		de,hl	
	ld		hl,main_menu_cursor
	ld		bc,2
	call	0x005c

	ret


;/////////////this is temporary code. Final version will NEVER be like this END
	
	
	
;main menu code END	
	
	


;2 digits version
;a value
;hl points at two position bytes on memory 

binbcd:
	ld		b,10
	call	bcd
	ld		[hl],a
	ret

bcd:
	ld		[hl],0xff
bcd_store:
	inc		[hl]
	sub		b
	jr		nc,bcd_store
	add		a,b
	inc		hl

	ret
	
	

; it was taken from :
; http://read.pudn.com/downloads178/sourcecode/others/826204/bin2bcd.asm__.htm
;a 		value
;hl		points at two position bytes on memory
binbcd_3digits: 
	ld		b,100  	
	call	bcd  	
	ld		b,10  	
	call	bcd  	
	ld		[hl],a	
	ret
 




;16 bit decimal to string
;just from 0-999 version
;original from http://baze.au.com/misc/z80bits.html#5.1
;adapted by bitvision
;Input: HL = number to convert, DE = location of ASCII string
;Output: ASCII string at (DE)
Num2Dec:
;	ld		bc,-10000
;	call	Num1
;	ld		bc,-1000
;	call	Num1
	ld		bc,-100
	call	Num1
	ld		c,-10
	call	Num1
	ld		c,b

Num1:
	ld		a,'0'-1
Num2:
	inc		a
	add		hl,bc
	jr		c,Num2
	sbc		hl,bc

	ld		[de],a
	inc		de
	ret










load_battle_screen:

	ld		hl,battle_screen
	ld		de,graphics_buffer
	call	unpack
	
	ld 		hl,graphics_buffer
	ld 		de,NAMTBL
	ld 		bc,24*32
	call 	0x005c		;copy to video memory

	ret





load_sprites:
	ld 		hl,sprt_play
	ld 		de,SPRTBL
	ld 		bc,2*32 ;(2 sprites 16x16)
	call 	0x005c		;copy to video memory
	ret
	


load_battle_patterns:

	ld		hl,battle_patterns
	ld		de,graphics_buffer
	call	unpack


	ld 		hl,graphics_buffer
	ld 		de,CHRTBL
	ld 		bc,2048 
	call 	0x005c		;copy to video memory

	ld 		hl,graphics_buffer+256*8
	ld 		de,CHRTBL+256*8
	ld 		bc,2048
	call 	0x005c		;copy to video memory

	ld 		hl,graphics_buffer+2*256*8
	ld 		de,CHRTBL+2*256*8
	ld 		bc,2048;1640
	call 	0x005c		;copy to video memory


;colors
	ld		hl,battle_patterns_colors
	ld		de,graphics_buffer
	call	unpack

	ld 		hl,graphics_buffer
	ld 		de,CLRTBL
	ld 		bc,2048 
	call 	0x005c		;copy to video memory

	ld 		hl,graphics_buffer+256*8
	ld 		de,CLRTBL+256*8
	ld 		bc,2048
	call 	0x005c		;copy to video memory

	ld 		hl,graphics_buffer+2*256*8
	ld 		de,CLRTBL+2*256*8
	ld 		bc,2048
	call 	0x005c		;copy to video memory

	ret




screen2x16:
;<<inicialisacion>>
; Set background and border
	ld      hl,FORCLR
	ld      [hl],15
	inc     hl
	ld      [hl],1
	inc		hl
	ld		[hl],1
	call    0x062

;click off	
	xor	a		
	ld	[CLIKSW],a
		
;- screen 2
	ld a,2
	call 0x005f

	ld b,0xe2
;ld b,0xe3 
	ld c,1
	call 0x47

	ret



cls_screen:
	ld		a,0
	ld		bc,3*256
	ld		hl,NAMTBL
	call	0x56

	ret


cls_sprites:
	ld		a,0
	ld		bc,4*64
	ld		hl,SPRATR
	call	0x56

	ret
