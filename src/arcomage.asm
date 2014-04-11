		OUTPUT "arcomage.rom"

	;defpage 0, $0000, $4000 
    defpage 1, $4000, $8000 
    ;defpage 2, $8000, $4000 
    defpage 3, $C000, $4000 


	page	1

;-----------------------------------------------
;- vram address labels
CHRTBL equ 0x0000
NAMTBL equ 0x1800
CLRTBL equ 0x2000
SPRTBL equ 0x3800
SPRATR equ 0x1B00

FORCLR equ 0xF3E9  ; Foreground color (+1 = background color , +1 border)

JIFFY  equ 0xFC9E

SNSMAT equ 0x0141  ; keyb bios call	

CLIKSW equ 0xF3DB  ; bios click switch


;-----------------------------------------------

NUMBER_OF_CARDS	equ	102

;screen locations for counters and widgets
PLAYER_TOWER   equ NAMTBL + 736;23-0 	
PLAYER_WALL    equ NAMTBL + 739;23-3	
CPU_TOWER 	   equ NAMTBL + 766;23-30	
CPU_WALL  	   equ NAMTBL + 763;23-27	

PLAYER_FOES    equ NAMTBL + 65;2-1		
PLAYER_DUNGEON equ NAMTBL + 97;3-1		
CPU_FOES       equ NAMTBL + 93;2-29		
CPU_DUNGEON    equ NAMTBL + 125;3-29	

PLAYER_GEMS    equ NAMTBL + 195;6-3		
PLAYER_MAGIC   equ NAMTBL + 225;7-1		
CPU_GEMS       equ NAMTBL + 219;6-27	
CPU_MAGIC      equ NAMTBL + 253;7-29	

PLAYER_BRICKS  equ NAMTBL + 74;2-10		
PLAYER_QUARRY  equ NAMTBL + 38;1-6		
CPU_BRICKS     equ NAMTBL + 84;2-20		
CPU_QUARRY     equ NAMTBL + 56;1-24		

PLAYER_MINICARDS   equ NAMTBL + 647;20-7 
PLAYER_CARD_DETAIL equ NAMTBL + 167;5-7	 
CPU_CARD_DETAIL    equ NAMTBL + 177;5-17 

DROP_TEXT_LOC	equ	NAMTBL + 593 ; 18-17


LCARDART_F_TILE		equ 208
RCARDART_F_TILE		equ 232


PLAYER_CARD_DETAIL_CH_BLK1 	equ CHRTBL + (LCARDART_F_TILE * 8)
CPU_CARD_DETAIL_CH_BLK1    	equ CHRTBL + (RCARDART_F_TILE * 8)
PLAYER_CARD_DETAIL_CH_BLK2 	equ CHRTBL + (LCARDART_F_TILE * 8) + (256*8)
CPU_CARD_DETAIL_CH_BLK2    	equ CHRTBL + (RCARDART_F_TILE * 8) + (256*8)
PLAYER_CARD_DETAIL_CH_BLK3 	equ CHRTBL + (LCARDART_F_TILE * 8) + (256*8)*2
CPU_CARD_DETAIL_CH_BLK3    	equ CHRTBL + (RCARDART_F_TILE * 8) + (256*8)*2

PLAYER_CARD_DETAIL_COL_BLK1 	equ CLRTBL + (LCARDART_F_TILE * 8)
CPU_CARD_DETAIL_COL_BLK1    	equ CLRTBL + (RCARDART_F_TILE * 8)
PLAYER_CARD_DETAIL_COL_BLK2 	equ CLRTBL + (LCARDART_F_TILE * 8) + (256*8)
CPU_CARD_DETAIL_COL_BLK2    	equ CLRTBL + (RCARDART_F_TILE * 8) + (256*8)
PLAYER_CARD_DETAIL_COL_BLK3 	equ CLRTBL + (LCARDART_F_TILE * 8) + (256*8)*2
CPU_CARD_DETAIL_COL_BLK3    	equ CLRTBL + (RCARDART_F_TILE * 8) + (256*8)*2

MINICARD_VRAM_0		equ	NAMTBL + (20*32) + 7
MINICARD_VRAM_1		equ	MINICARD_VRAM_0 + 3
MINICARD_VRAM_2		equ	MINICARD_VRAM_1 + 3
MINICARD_VRAM_3		equ	MINICARD_VRAM_2 + 3
MINICARD_VRAM_4		equ	MINICARD_VRAM_3 + 3
MINICARD_VRAM_5		equ	MINICARD_VRAM_4 + 3

MINICARD_GRAYOUT_OFFSET	equ	153


CURSOR_Y	equ 164
CURSOR_X_F	equ 60		;First



TOWER_HEIGHT_OFFSET		equ	0
WALL_HEIGHT_OFFSET		equ	1
FOES_VALUE_OFFSET		equ	2
DUNGEON_VALUE_OFFSET	equ	3
GEMS_VALUE_OFFSET		equ	4
MAGIC_VALUE_OFFSET		equ	5
BRICKS_VALUE_OFFSET		equ	6
QUARRY_VALUE_OFFSET		equ	7


;-----------------------------------------------
ASC_0			equ	48
ASC_A			equ	65
BIG_NUMBER_0	equ 114

TOWER_FRONT_TILE	equ	33
TOWER_BACK_TILE		equ	34
;player
P_WALL_FRONT_TILE	equ	39
P_WALL_BACK_TILE	equ	40
;cpu	
C_WALL_FRONT_TILE	equ	41
C_WALL_BACK_TILE	equ	42

CARD_TEXT_WIDTH		equ	8

BLUE_TILE			equ	7
BROWN_TILE			equ	16
GREEN_TILE			equ	25



BLUE_SQUARE_CORNER_NW	equ	181
BROWN_SQUARE_CORNER_NW	equ	189
GREEN_SQUARE_CORNER_NW	equ	197

SQUARE_OFFSET_CORNER_NE	equ	1
SQUARE_OFFSET_CORNER_SW	equ	2
SQUARE_OFFSET_CORNER_SE	equ	3
SQUARE_OFFSET_LEFT		equ 4
SQUARE_OFFSET_RIGHT		equ 5
SQUARE_OFFSET_UP		equ 6
SQUARE_OFFSET_DOWN		equ 7


CARD_REG_SIZE		equ	26 ;every single card reg size 

MAX_CARDS_GAME		equ 101 ;(0-MAX_CARDS_GAME)
MASK_MAX_CARDS_GAME equ 01111111b


;----------------------------------------------
;shop
SHOP_TITLE					equ	15
SHOP_CARDSINDECK			equ	90
SHOP_CARDSINDECK_COUNTER	equ	219
SHOP_CARDSOWNER				equ	314
SHOP_CARDSOWNER_COUNTER		equ	411
SHOP_COINS					equ	506
SHOP_COINS_COUNTER			equ	571
SHOP_CARD_DETAIL			equ	111
SHOP_FILTER_CARDS			equ	652
SHOP_FILTER					equ	625
SHOP_ACTION					equ	460-32-2

SHOP_TOKEN_BLUE_OFFSET		equ	0
SHOP_TOKEN_BROWN_OFFSET		equ	9
SHOP_TOKEN_GREEN_OFFSET		equ	18

SHOP_TOKEN_BLUE				equ	1
SHOP_TOKEN_BLUE_GREYOUT		equ	154

;----------------------------------------------
;main menu
MMENU_TITLE					equ	172
MMENU_SUBTITLE				equ	172+32
MMENU_CURSOR_START			equ	172-3+(32*7)			;it will be a sprite later on
MMENU_FIRST_OPTION_START	equ 172+32*7


;----------------------------------------------
CARD_NW_TILE				equ	94
CARD_NE_TILE				equ	95
CARD_SW_TILE				equ	96
CARD_SE_TILE				equ	97
CARD_TOP_TILE				equ	99
CARD_BOTTOM_TILE			equ	98
CARD_LEFT_TILE				equ	93
CARD_RIGHT_TILE				equ	91

;----------------------------------------------
;keys
KEY_ESC			equ 0x0407
KEY_RIGHT		equ 0x8008
KEY_DOWN		equ 0x4008
KEY_UP			equ 0x2008
KEY_LEFT		equ 0x1008
KEY_SPACE		equ 0x0108



;------------------------
;original from Ramones (http://karoshi.auic.es/index.php?topic=628.0)
ENASLT:   		equ  024h
slotvar: 		equ 0E000h ; My Rom slot
RSLREG: 		equ 0138h
EXPTBL: 		equ 0FCC1h ; Bios Slot / Expansion Slot
;original from Ramones END
;-----------------------










romheader:
	byte "AB"
	word BEGIN
	word 0,0,0,0,0,0


BEGIN:


	di
	im 		1
	ld 		sp,0xF380
	call 	search_slotset


	call 	screen2x16
	call	load_patterns
	call	cls_sprites
	call	load_sprites

	call	init_vars

	call	init_player_deck_status
	
	;call	show_all_patterns
main_menu_entry_point:	
	call	init_main_menu
	jr.		mmenu_main_loop
	
	
	ret





;original from Ramones (http://karoshi.auic.es/index.php?topic=628.0)
; -----------------------
; SEARCH_SLOTSET
; Posiciona en pagina 2
; Nuestro ROM.
; -----------------------

search_slotset:
		call search_slot
		jp ENASLT


; -----------------------
; SEARCH_SLOT
; Busca slot de nuestro rom
; -----------------------

search_slot:

	call RSLREG
	rrca
	rrca
	and 3
	ld c,a
	ld b,0
	ld hl,0FCC1h
	add hl,bc
	ld a,(hl)
	and 080h
	or c
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 0Ch
	or c;
	ld h,080h
	ld (slotvar),a
	ret


;original from Ramones END







;shop routines



;copies from rom deck status to ram
init_player_deck_status:
	ld		b,MAX_CARDS_GAME+1
	
	ld		hl,cards_regs+1					;pointing at first card flag
	ld		de,player_deck_status
	
init_player_deck_status_loop:
	push	bc
	ld		a,[hl]
	and		11000000b
	ld		[de],a							;TODO: check if I can use LDI

	ld		b,0
	ld		c,CARD_REG_SIZE					;TODO: can I optimize this bit?

	add		hl,bc


	inc		de
	pop		bc	
	djnz	init_player_deck_status_loop


	ret


;inits cards owned and cards in deck vars
;destroys all basic regs
shop_init_counters:
	xor		a
	ld		[shop_cards_in_deck],a
	ld		[shop_cards_owned],a
	
	ld		b,MAX_CARDS_GAME+1
	ld		hl,player_deck_status

shop_init_counters_loop:	
	ld		a,[hl]
	bit		7,a
	jr		z,shop_init_counters_dont_add_indeck
	push	af
	ld		a,[shop_cards_in_deck]
	inc		a
	ld		[shop_cards_in_deck],a
	pop		af
shop_init_counters_dont_add_indeck:
	bit		6,a
	jr		z,shop_init_counters_dont_add_owned
	ld		a,[shop_cards_owned]
	inc		a
	ld		[shop_cards_owned],a
	inc		hl
shop_init_counters_dont_add_owned:	
	djnz	shop_init_counters_loop

	ret



shop_main_loop:
;Following Jon Cortazar advices 
	
	call	shop_keyboard_polling
	
	halt
	
	call	display_update_shop

	jr		shop_main_loop


	ret


;main menu main loop
mmenu_main_loop:
	call	mmenu_keyboard_polling
	
	halt
	
	jr		mmenu_main_loop

	ret


	
	
;battle main loop
battle_main_loop:
	xor		a
	ld		[prev_turn],a
	;push	af							;previous turn player , initially 0

battle_main_loop_loop:					;TODO:tidy this labels, initalization , etc up

	halt								;vdp int after painting screen (dump)

	;pop		af
	ld		a,[prev_turn]							
	and		a							;how was the previous player/cpu?
	jr		z,battle_main_loop_previous_player
	ld		a,[turn]					;previous was cpu
	dec		a							;if non zero flag => a was 0 => actual player is the player
	call	nz,update_player_turn_resources

	jr		battle_main_loop_previous_check_end
	
battle_main_loop_previous_player:		
	ld		a,[turn]
	dec		a							;if zero flag => a was 1 => actual player is cpu
	call	z,update_cpu_turn_resources



battle_main_loop_previous_check_end:
	ld		a,[turn]
	;save prevous player
	ld		[prev_turn],a
	;push	af
	
	and		a							;who's next?
	jr		nz,battle_main_loop_cpu_turn		

	call	keyboard_polling

battle_main_loop_not_keyboard_polling:


	ld		hl,cursor_data+1			;draw card TODO: make sub
	ld		a,[hl]
	ld		b,0
	ld		c,a
	ld		hl,player_hand
	add		hl,bc
	ld		a,[hl]
	ld		l,LCARDART_F_TILE
	call	display_card

	
	jr		battle_main_loop_turn_check_end

battle_main_loop_cpu_turn:						;cpu turn
	ld		a,[cpu_delay]
	dec		a
	ld		[cpu_delay],a
	jr		nz,battle_main_loop_turn_check_end	;delay (cpu logic will be apply later) (delay)
	call	cpu_turn
	ld		a,120							;reset delay
	ld		[cpu_delay],a
battle_main_loop_turn_check_end:


	;general refresh
	call	display_two_digits_counters
	call	display_one_digits_counters
	call	display_towers_walls


	call	display_cursor


	;delay

	ld		hl,0
battle_main_loop_delay:		
	ld		b,0
battle_main_loop_delay_2:
	
	djnz	battle_main_loop_delay_2
	dec		hl
	jr		nz,battle_main_loop_delay
	;;;;;;;;;;;;;;;
	
	call	display_player_hand						;TODO: without this sometimes is now properly rendered
													;I definitely need to refactor the battle main loop
													;following Jon Cortazar advices 
	
	jr		battle_main_loop_loop	
	
	ret

	
	
	

;main menu routines	
;if mmenu_option<5 then mmenu_position=mmenu_option+1 else mmenu_option=0
mmenu_update_next_option:
	ld		a,[mmenu_option]
	cp		4
	jr		z,mmenu_update_next_option_reset
	inc		a
	ld		[mmenu_option],a
	ret

mmenu_update_next_option_reset:
	xor		a
	ld		[mmenu_option],a	
	ret
	

	
	
mmenu_update_prev_option:
	ld		a,[mmenu_option]
	and		a									;0?
	jr		z,mmenu_update_prev_option_reset
	dec		a
	ld		[mmenu_option],a
	ret

mmenu_update_prev_option_reset:
	ld		a,4
	ld		[mmenu_option],a	
	ret
	
	

mmenu_perform_action:
	ld		a,[mmenu_option]
	cp		0
	jr		z,mmenu_perform_action_noactionyet
	
	cp		1
	jr		z,mmenu_init_shop
	
	cp		2
	jr		z,mmenu_init_battle
	
	cp		3
	jr		z,mmenu_perform_action_noactionyet
	
	cp		4
	jr		z,mmenu_perform_action_noactionyet
	
	
mmenu_perform_action_noactionyet:
	
	ret


mmenu_init_shop:
	call	cls_screen
	call	shop_init_counters
	call	shop_display_init_screen
	
	call	shop_main_loop
	ret

	
mmenu_init_battle:
	call	load_main_screen
	call	display_two_digits_counters
	call	display_one_digits_counters
	call	display_towers_walls
	call	display_player_hand

	call	build_player_deck_for_battle
	
	ld		hl,enemy1_deck
	ld		[enemy_current_deck_pointer],hl
	call	setup_player_cpu_max_cards_masks
	
	call	battle_main_loop

	ret
	
;main menu routines END		



	
	
	


;this routine must be called after shop_move_filter_right or shop_move_filter_left
;modifies all basic registers
shop_filter_leftright_common_code:

	;prints filter in memory
	call	print_filter

	ld		a,[shop_filter]
	and		a
	jr		z,shop_filter_leftright_common_code_all
	;populate shop card list depending on the color
	ld		a,[shop_filter]								;TODO: probably I don't need to do it ... a is not destroyed by and a
	call	search_firstcard_by_color					;a contains the card number on return
	ld		b,1
	jr		shop_filter_leftright_common_code_color
	
shop_filter_leftright_common_code_all:	
	ld		b,0											;no filter
	ld		a,[shop_card_list]							;first card for all filter will display first the current first card	

shop_filter_leftright_common_code_color:	
	;update card list
	call	populate_shop_card_list
	
	;update	card action
	ld		a,[shop_card_list+1]
	call	print_shop_action
	;print deck
	call	shop_print_deck
	;update	card detail
	ld		a,[shop_card_list+1]
	call	shop_print_card_detail



	ret




;moves shop_filter one pos towards right 
shop_move_filter_right:
	ld		hl,shop_filter
	ld		a,3
	cp		[hl]
	jr		z,shop_move_filter_right_reset
	inc		[hl]
	ret
shop_move_filter_right_reset:
	xor		a
	ld		[hl],a
	ret




;moves shop_filter one pos towards left
shop_move_filter_left:
	ld		hl,shop_filter
	xor		a
	cp		[hl]
	jr		z,shop_move_filter_left_reset
	dec		[hl]
	ret
shop_move_filter_left_reset:
	ld		a,3
	ld		[hl],a
	ret



;a = card weight
;return a value
;round ( ((x*64) + (x*32) + (x*4)) / 256 )
;modifies
;	a, hl, de at least
get_card_price:

	;a = weight
	ld		h,0
	ld		l,a
	
	REPEAT	2
			sla		l
			rl		h
	ENDREPEAT
	
	push	hl							;hl = a*4

	REPEAT	3
			sla		l
			rl		h
	ENDREPEAT
										;hl = a*32
	push	hl
	
	sla		l
	rl		h							;hl = a*64
	
	pop		de	
	add		hl,de						;hl = x * 64 + x * 32
	pop		de
	add		hl,de						;hl = hl + x*4
	; now to divide by 256 is shift right hl 8 times .... so , the result is h
	ld		a,h

	ret



;returns d=cards_in_deck , e=cards owned
;modifies a, bc, de, hl
calculate_cards_in_deck_and_owned:
	ld		b,CARD_REG_SIZE+1
	ld		hl,cards_regs+1				;poiting at flags
	ld		d,0
	ld		e,0
calculate_cards_in_deck_loop:
	push	bc
	ld		a,[hl]
	bit		7,a							
	jr		z,calculate_cards_in_deck_loop_not_in_deck
	inc		d							;another one in deck
calculate_cards_in_deck_loop_not_in_deck:	

	bit		6,a
	jr		z,calculate_cards_in_deck_loop_not_owned
	inc		e
calculate_cards_in_deck_loop_not_owned:	

	ld		b,0
	ld		c,CARD_REG_SIZE			
	add		hl,bc						;next record			
	pop		bc
	djnz	calculate_cards_in_deck_loop

	ret




;performs in/out/buy actions at shop
;a card number
;modifies all basic registers
shop_action_required:

	call	get_card_address
	inc		hl
	inc		hl
	ld		[tmp_buffer3],hl				;saving hl pointing at card weight

	ld		hl,player_deck_status
	ld		d,0
	ld		e,a
	add		hl,de
	;dec		hl
	push	hl
	
	ld		a,[hl]
	bit		6,a
	jr		z,shop_action_required_buy		;0 => not owned? => try to buy
	bit		7,a
	jr		z,shop_action_required_in		;not in deck -> include in deck
	;in deck -> exclude from deck
	res		7,a								;removed from deck
	push	af								;update shop_cards_in_deck counter
	ld		a,[shop_cards_in_deck]
	dec		a
	ld		[shop_cards_in_deck],a
	pop		af
	jr		shop_action_required_owned_done
shop_action_required_in:
	set		7,a								;in deck
	push	af								;update shop_cards_in_deck counter
	ld		a,[shop_cards_in_deck]
	inc		a
	ld		[shop_cards_in_deck],a
	pop		af	
shop_action_required_owned_done:
	ld		[hl],a							;done, already in deck

	;update counters
	call	print_shop_counters
	;update deck
	call	shop_print_deck
	;update shop action
	ld		hl,shop_card_list+3
	ld		a,[hl]
	call	print_shop_action	

	
	jr		shop_action_required_done
shop_action_required_buy:
	;money owned is two bytes (no more than 999)
	;money owned hi byte >0 => buy it
	;		else money owned lower byte >= card value => buy it
	;		else buying cancelled
	;
	
	ld		hl,[tmp_buffer3]
	ld		a,[hl]							;a card weight
	call	get_card_price					;a card price
	ld		c,a								;save card price on c
	ld		hl,[shop_coins]					;h higher value
	xor		a
	cp		h	
	jr		z,shop_action_required_money_lowerbyte
	jr		shop_action_required_can_buy
shop_action_required_money_lowerbyte:
	ld		a,c								;get card price from c
	cp		l								;a price  l lower money byte  , a-l
	jr		z,shop_action_required_can_buy
	jr		c,shop_action_required_can_buy
	;we cannot buy this card, not enough money...
	;any special action!!!!					TODO: do something (sound , message ,etc)
	jr		shop_action_required_done
	


shop_action_required_can_buy:
	; a holds price
	;let's subtract
	ld		d,0
	ld		e,c							;c holds card value
	ld		hl,[shop_coins]

	;ld		a,h
	;ld		h,l
	;ld		l,a

	;ex		de,hl						;hl = de - hl = de - a =  [shop_coins]-price
	and		a							;clear clarry flag
	sbc		hl,de

	;ld		a,h
	;ld		h,l
	;ld		l,a

	ld		[shop_coins],hl
	
	;update flags
	;already owned
	pop		hl
	ld		a,[hl]
	or		64							;owned flag set
	ld		[hl],a
	
	
	;update shop_cards_owned counter
	ld		a,[shop_cards_owned]
	inc		a							;one more
	ld		[shop_cards_owned],a

	
	;update counters
	call	print_shop_counters
	;update deck
	call	shop_print_deck
	;update shop action
	ld		hl,shop_card_list+3
	ld		a,[hl]
	call	print_shop_action	
	
	ret

shop_action_required_done:
	pop		hl

	ret









;a = shop_card_list +0
;b = 0 not filter, b = 1 filter (a card color)
populate_shop_card_list:
	dec		b
	jr		z,populate_shop_card_list_filter

	ld		hl,shop_card_list
	ld		[hl],a							;setting shop_card_list+0
	inc		hl
		
	ld		b,5								;repeat next block 5 times more

populate_shop_card_list_loop:	
	call	populate_shop_card_list_next
	ld		[hl],a							;setting shop_card_list+1 ...5
	inc		hl
	djnz	populate_shop_card_list_loop

	ret


populate_shop_card_list_filter:
	;a holds first filtered card

	ld		hl,shop_card_list
	ld		[hl],a							;setting shop_card_list+0

	ld		b,5								;counter , how many we must find to go

populate_shop_card_list_filter_loop:
	inc		hl
	push	hl
	push	bc
	call	populate_shop_card_list_next_filter
	pop		bc
	pop		hl
	ld		[hl],a
	djnz	populate_shop_card_list_filter_loop		
	
	ret



;a = current card
;return a = next card
populate_shop_card_list_next:
	cp		MAX_CARDS_GAME
	jr		z,populate_shop_card_list_next_equal

	inc		a
	ret

populate_shop_card_list_next_equal:
	xor		a

	ret
	

;a = current card
;return a = previous card
populate_shop_card_list_prev:
	cp		0
	jr		z,populate_shop_card_list_prev_reset
	dec		a						;easy , just the prev card in deck
	ret	

populate_shop_card_list_prev_reset:
	ld		a,MAX_CARDS_GAME		;last one
	ret





	


;a = current card
;return a = next filtered card
;destroy af, b, hl
populate_shop_card_list_next_filter:

	push	af
	call	get_card_address
	inc		hl
	ld		a,[hl]						;card flags on a

	and		0x07						;mask for 3 bits (one of those is set with color flag)
	ld		c,a							;saved on c
	
	;let's look for the next card with same color
populate_shop_card_list_next_filter_loop:
	pop		af							;a = card number
	
	call	populate_shop_card_list_next	
	;a has next card
	push	af
	push	bc							;save mask on c
	call	get_card_address
	pop		bc
	inc		hl
	ld		a,[hl]						;current flag set
	and		0x07						;just interested on color flags
	;let's compare mask on c with a
	and		c							;if it's not the same , zero flag is set
	jr		z,populate_shop_card_list_next_filter_loop
	
	pop		af	

	ret


;a=color (1 brown 2 blue 3 green )
;returns a=card number
;Beware! we should have at least a card of each color in deck
;modifies af,bc,de,hl
search_firstcard_by_color:
	ld		d,0							;first card counter
	cp		1
	jr		z,search_firstcard_by_color_brown
	cp		2
	jr		z,search_firstcard_by_color_blue
	;set green 
	ld		e,0x04
	jr		search_firstcard_by_color_selected
search_firstcard_by_color_brown:
	ld		e,0x01
	jr		search_firstcard_by_color_selected
search_firstcard_by_color_blue:
	ld		e,0x02
search_firstcard_by_color_selected:		
	ld		b,0
	ld		c,CARD_REG_SIZE	
	ld		hl,cards_regs+1				;first flags reg

search_firstcard_by_color_loop:	
	ld		a,[hl]
	and		0x07
	and		e
	jr		nz,search_firstcard_by_color_found
	inc		d
	add		hl,bc						;hl points next flag
	jr		search_firstcard_by_color_loop
	

search_firstcard_by_color_found:
	ld		a,d
	ret




;a = current card
;b = 0 not filtered, 1 filtered
;returns a = previous card
;modifies all basic regs
search_firstcard_backward:
	dec		b
	jr		z,search_firstcard_backward_filtered
	;not filter is needed
	call	populate_shop_card_list_prev
	ret
	
search_firstcard_backward_filtered:
	push	af
	call	get_card_address
	inc		hl
	ld		b,[hl]	
	ld		a,b
	and		0x07
	ld		b,a										;b holds color flags to compare

search_firstcard_backward_filtered_loop:	
	pop		af										
	call	populate_shop_card_list_prev			;next card (without taking into account color)
	push	af
	push	bc
	
	call	get_card_address
	
	pop		bc
	
	inc		hl										;hl pointing at flags mem address
	
	ld		a,[hl]									;flags on a
	and		b										;zero if it's not same color
	jr		z,search_firstcard_backward_filtered_loop
	;found!	, ret a
	
	pop		af										;set stack pointer in right mem address
	ret



;end shop routines




;Modifies all basic registers (af,bc,de,hl)
build_player_deck_for_battle:
	xor		a
	ld		[shop_cards_in_deck],a
	
	ld		b,MAX_CARDS_GAME
	ld		c,0
	ld		de,player_cards_deck
	ld		hl,player_deck_status
	
build_player_deck_for_battle_loop:	
	ld		a,[hl]
	bit		7,a
	jr		nz,build_player_deck_for_battle_include
	jr		build_player_deck_for_battle_next
build_player_deck_for_battle_include:
	ld		a,c
	ld		[de],a	
	inc		de
	push	hl												;updates shop_cards_in_deck
	ld		hl,shop_cards_in_deck
	inc		[hl]
	pop		hl
	
build_player_deck_for_battle_next:	
	inc		hl
	inc		c

	
	djnz	build_player_deck_for_battle_loop

	ret




;takes into account player_max_cards_mask
;returns a = card number
;Modifies all basic registers (af,bc,de,hl)
select_random_card_for_player:
	ld		a,[shop_cards_in_deck]
	ld		h,a
	
	ld		de,player_max_cards_mask
	ld		a,[de]
	ld		l,a
	call	rand_max
	
	ld		hl,player_cards_deck
	ld		d,0
	ld		e,a
	add		hl,de
	ld		a,[hl]

	ret
	
	


;takes into account cpu_max_cards_mask
;hl = enemy deck
;returns a=card number
select_random_card_for_ai:
	ld		a,[hl]
	push	hl
	ld		h,a						;h number of cards in deck
	
	ld		de,cpu_max_cards_mask
	ld		a,[de]
	ld		l,a
	call	rand_max
	
	pop		hl
	inc		hl						;pointing at first enemy's card
	ld		d,0
	ld		e,a
	add		hl,de
	ld		a,[hl]
	
	ret

;hl= enemy card deck
setup_player_cpu_max_cards_masks:

	;for cpu_max_cards_mask
	ld		a,[hl]						;hl is pointing at enemydeck. First byte is the deck length
	call	calc_mask
	ld		[cpu_max_cards_mask],a

	;for player_max_cards_mask
	ld		a,[shop_cards_in_deck]
	call	calc_mask
	ld		[player_max_cards_mask],a
	
	ret


;a=number
;ret a=mask
;TODO: do that with shifting bits
calc_mask:
	bit		7,a
	jr		nz,calc_mask_7
	bit		6,a
	jr		nz,calc_mask_6
	bit		5,a
	jr		nz,calc_mask_5
	bit		4,a
	jr		nz,calc_mask_4
	bit		3,a
	jr		nz,calc_mask_3
	bit		2,a
	jr		nz,calc_mask_3

		
calc_mask_7:
	ld		a,11111111b
	ret

calc_mask_6:
	ld		a,01111111b
	ret

calc_mask_5:
	ld		a,00111111b
	ret

calc_mask_4:
	ld		a,00011111b
	ret

calc_mask_3:
	ld		a,00001111b
	ret

calc_mask_2:
	ld		a,00000111b
	ret
	
	
;don't need to implement all






;player_foes_value = player_foes_value + player_dungeon_value
;player_gems_value = player_gems_value + player_magic_value
;player_bricks_value = player_bricks_value + player_quarry_value
; same for the cpu

update_player_turn_resources:
	ld		hl,player_foes_value
	ld		a,[player_dungeon_value]
	ld		bc,0x6300
	call	add_integer_value
	
	ld		hl,player_gems_value
	ld		a,[player_magic_value]
	ld		bc,0x6300
	call	add_integer_value

	ld		hl,player_bricks_value
	ld		a,[player_quarry_value]
	ld		bc,0x6300
	call	add_integer_value

	ret


;[hl] = [hl] + a 
;a value to add (or substract)
;bc b max value , c lower value
;hl	 mem address
;checks overflows
;doesn't modify hl.de



update_cpu_turn_resources:

	ld		hl,cpu_foes_value
	ld		a,[cpu_dungeon_value]
	ld		bc,0x6300
	call	add_integer_value

	ld		hl,cpu_gems_value
	ld		a,[cpu_magic_value]
	ld		bc,0x6300
	call	add_integer_value

	ld		hl,cpu_bricks_value
	ld		a,[cpu_quarry_value]
	ld		bc,0x6300
	call	add_integer_value

	ret









cpu_turn:

	call	ai_medium_play_card


    ld		a,[tmp_buffer]
    ld		b,0
    ld		c,a
    ld		hl,cpu_hand
    add		hl,bc					;hl pointing at cpu hand position
    ld		a,[hl]					;a holds card number
    
    push	af						;
									
	ld		a,[tmp_buffer+1]		;let's check if drop or play
	and		a
	ld		[tmp_buffer+113],a			;save whether discard or not //113 (f14*c8) card size on screen + 1
	jr		z,cpu_turn_discard		;z= discard
									;!z play card
	
	pop		af							
    push	af						;a = card number and saved
    ;turn must be 1!!!
    call	apply_card_effects
    ;a must be 0 if not ... error!!!
    
									;discard played card (without checks)	
	
	
cpu_turn_discard:	
	pop		af						;restore card number
	
	ld		b,a
	ld		a,[tmp_buffer]
	push	af						;save card position in hand
	
	ld		a,b
	ld		l,RCARDART_F_TILE
	call	display_card	


	ld		a,[tmp_buffer+113]
	and		a						;discard?
	jr		nz,cpu_turn_discard_not_FX
	;discard FX
	ld		hl,drop_text
	push	hl
	pop		ix
	ld		hl,tmp_buffer
	ld		a,1
	call	print_string0_mem
	
	ld		hl,tmp_buffer
	ld		de,DROP_TEXT_LOC
	ld		bc,4
	call	0x005c
	;
	jr		cpu_turn_discard_end


cpu_turn_discard_not_FX:
	;clean SFX
	ld		a,0
	ld		bc,6
	ld		hl,DROP_TEXT_LOC
	call	0x56		
	;
cpu_turn_discard_end:
	pop		af						;a = card position in hand
	call	discard_cpu_card

	ld		a,[play_again]
	and		a						;play again?;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	jr		nz,cpu_turn_end			;true => don't update turn (still same player (cpu)
	xor		a
	ld		[turn],a				;player turn

cpu_turn_end:
	ret


;a = card number
;returns hl, card mem address
;it modifies hl,bc,a,de
get_card_address:
	ld		d,a
	ld		e,CARD_REG_SIZE
	call	multiply		;hl=despl=(card number * card reg size)

	ld		bc,cards_regs
	
	add		hl,bc			;hl pointing at the right card mem address
	
	ret



;a - card number
;hl - base var address (player_tower_height or cpu_tower_height)
;return a=0 false, a=1 true and [tmp_buffer+2]=weight
is_card_playable:
	push	hl
	pop		ix				;ix base vars address

	ld		hl,tmp_buffer+2
	push	hl
	pop		iy				;iy address to save ia_weight
	
	call	get_card_address
	
	inc		hl				;flags
	ld		a,[hl]
	bit		0,a							;brown?
	jr		nz,is_card_playable_brown
	bit		1,a							;blue?
	jr		nz,is_card_playable_blue	
										;green
	ld		a,[ix+FOES_VALUE_OFFSET]	;a=var green value
	jr		is_card_playable_color_done
is_card_playable_brown:	
	ld		a,[ix+BRICKS_VALUE_OFFSET]	;a=var brown value
	jr		is_card_playable_color_done	
is_card_playable_blue:	
	ld		a,[ix+GEMS_VALUE_OFFSET]	;a=var blue value


is_card_playable_color_done:
	push	af							
	inc		hl
	ld		a,[hl]						;a=weight
	ld		[iy],a						;[tmp_buffer+1]=weight
	inc		hl							;hl points at card cost
	
	pop		af
	cp		[hl]						;a<[hl] =>  mem var < card cost?
	jr		c,is_card_playable_false
	
	ld		a,1							;ret true
	ret

is_card_playable_false:
	xor		a							;ret false
	ret






;look for heaviest playable card (have enough resources to play that) from cpu hand
;using tmp_buffer (card pos) and tmp_buffer+1 (weight) (initially 0,0 ) chosen card to play 
;return tmp_buffer+1 !=0 => tmp_buffer=card position in hand to play (tmp_buffer+1 holds weight(useless?))
;		tmp_buffer+1 ==0 => tmp_buffer=card position in hand to discard
;
ai_medium_play_card:
	ld		hl,tmp_buffer
	push	hl
	pop		ix
	ld		[ix],0	
	ld		[ix+1],0				;tmp_buffer, tmp_buffer+1
	ld		[ix+2],0
	
	ld		hl,cpu_hand+5	
	ld		b,6						;loop 6 times				
	
ai_medium_play_card_loop:	
	push	bc
	ld		a,[hl]					;card number
			
	push	hl						;saving hand current address	
	ld		hl,cpu_tower_height	
	push	ix
	call	is_card_playable		;a set, hl set , return a=0/1 [tmp_buffer+2]=weight
	pop		ix
	pop		hl
	pop		bc

	and		a						;playable?
	jr		z,ai_medium_play_card_next	;not playable ... check next card	
									;playable ... let's check it's weight vs maximum weight so far [tmp_buffer+1]<[tmp_buffer+2]?	
	ld		a,[tmp_buffer+2]
	ld		c,a
	ld		a,[tmp_buffer+1]		
	cp		c						;a<c ? [tmp_buffer+1] < [tmp_buffer+2] ? max weight < current_card_weight
	jr		c,ai_medium_play_card_newmax
	jr		ai_medium_play_card_next ;max weight is still max weight
	
ai_medium_play_card_newmax:
	push	bc						;save b counter
	ld		a,b
	dec		a
	ld		[ix],a					;save hand position (0-5)
	pop		bc						;restore b counter
	ld		[ix+1],c				;save weight on mem
	;jr		ia_medium_play_card_next

ai_medium_play_card_next:
	dec		hl						;next card in hand (counting down)
	djnz	ai_medium_play_card_loop
	
	;tmp_buffer (card pos) and tmp_buffer+1 (weight) at this point , (0,0) means ... no playable card (so , ia must discard this card)
	; in fact it will be (X,0) ... if tmp_buffer+1 == 0 {discard tmp_buffer will contain discard card position in hand}
	
	ld		a,[tmp_buffer+1]
	and		a						
	jr		z,ai_medium_play_card_discard					;discard?
	jr		ai_medium_play_card_end							;not discard , goto end

ai_medium_play_card_discard:
	;I presume all cards are suitable to be dropped 
	;just looking for higher cost tmp_buffer,tmp_buffer+1 must be 0,0
	ld		hl,cpu_hand+5	
	ld		b,6						;loop 6 times
	
ai_medium_play_card_discard_loop:	
	push	hl
	
	ld		a,[hl]
	push	bc
	call	get_card_address
	pop		bc
	push	hl
	pop		ix
	
	ld		a,[ix+3]				;cost
	ld		c,a						;c = card cost
	ld		a,[tmp_buffer+1]		;a = max cost
	cp		c						;a<c ?
	pop		hl						;restore  hand pointer
	jr		c,ai_medium_play_card_new_drop_candidate	
	jr		ai_medium_play_card_discard_next

ai_medium_play_card_new_drop_candidate:
	ld		a,b
	dec		a
	ld		[tmp_buffer],a			;position in hand updated
	ld		a,c
	ld		[tmp_buffer+1],a		;update new cost

ai_medium_play_card_discard_next:
	dec		hl						;new hand pointer
	djnz	ai_medium_play_card_discard_loop
	xor		a
	ld		[tmp_buffer+1],a		;set as discard (0 for tmp_buffer+1) ,[tmp_buffer] has the position to discard

ai_medium_play_card_end:	

	ret









;a	card number
;checks who's the card owner (turn 0 player , 1 cpu)
;returns
;a =0 if card effects couldn't be applied , a=1 if it could 
;updates play_again var always
apply_card_effects:

	push	af	
	call	check_can_play_card
	and		a				;return 0 (false)?
	jr		nz,apply_card_effects_enough_resources
	pop		af
	;TODO: sfx bad card selection!
	xor		a				;ret a=0 , it couldn't be applied
	ret
	
apply_card_effects_enough_resources:
	pop		af

	call	get_card_address														;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

	push	hl				
	pop		ix				;save pointer to card to ix
	
	ld		hl,turn
	ld		a,[hl]
	and		a				;0? player?
	jr		z,apply_card_effects_player
							;cpu owner
	ld		hl,cpu_tower_height 	;card owner vars pointer set on hl					
	ld		de,player_tower_height	;enemy owner vars pointer set on de
					
	jr		apply_card_effects_player_already_set
	
apply_card_effects_player:
							;player owner
	ld		hl,player_tower_height 	;card owner vars pointer set on hl					
	ld		de,cpu_tower_height		;enemy owner vars pointer set on de

apply_card_effects_player_already_set:

							;ix pointer to card
							;hl pointer to owner mem
							;de pointer to enemy mem		
	ld		a,[ix+1]		;flags
;updates play_again flag
	bit		3,a
	push	af
	jr		z,apply_card_effects_not_play_again
							;set play_again	
	ld		a,1
	ld		[play_again],a			;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
	jr		apply_card_effects_play_again_end
apply_card_effects_not_play_again:	
						;unset play_again
	xor		a		
	ld		[play_again],a			;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

apply_card_effects_play_again_end:	
	pop		af
	bit		0,a				;brown?
	jr		nz,apply_card_effects_brown
	bit		1,a				;blue?
	jr		nz,apply_card_effects_blue
							;green
	ld		c,FOES_VALUE_OFFSET
	jr		apply_card_effects_color_done
apply_card_effects_brown:
	ld		c,BRICKS_VALUE_OFFSET
	jr		apply_card_effects_color_done
apply_card_effects_blue:
	ld		c,GEMS_VALUE_OFFSET
	jr		apply_card_effects_color_done
apply_card_effects_color_done:								
	ld		a,[ix+3]				;cost
	set		7,a						;negative
	
	push	hl
	ld		b,0
	;c already set
	add		hl,bc
	ld		bc,0xff00				;a set, bc set , hl set
	call	add_integer_value
	pop		hl
	
	push	hl
	ld		a,[ix+4]				;owner tower
	ld		b,0
	ld		c,TOWER_HEIGHT_OFFSET
	push	bc	
	add		hl,bc
	ld		bc,0x6300				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0x6300
	ld		a,[ix+6]				;enemy tower
	call	add_integer_value
	pop		hl
	
	
	
	;
	
	
	push	hl
	ld		a,[ix+5]				;owner wall
	ld		b,0
	ld		c,WALL_HEIGHT_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0x6300				;a set, bc set , hl set
	push	de						;save de, hit_wall_and_tower modifies that
	call	hit_wall_and_tower
	pop		de
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0x6300
	ld		a,[ix+7]				;enemy wall
	call	hit_wall_and_tower	
	pop		hl
	
	
	;
	
	
	push	hl
	ld		a,[ix+8]				;owner bricks
	ld		b,0
	ld		c,BRICKS_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff00				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff00
	ld		a,[ix+9]				;enemy bricks
	call	add_integer_value	
	pop		hl

	push	hl
	ld		a,[ix+10]				;owner foes
	ld		b,0
	ld		c,FOES_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff00				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff00
	ld		a,[ix+11]				;enemy foes
	call	add_integer_value

	pop		hl

	push	hl
	ld		a,[ix+12]				;owner gems
	ld		b,0
	ld		c,GEMS_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff00				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff00
	ld		a,[ix+13]				;enemy gems
	call	add_integer_value	
	pop		hl	
	
	push	hl
	ld		a,[ix+14]				;owner quarry
	ld		b,0
	ld		c,QUARRY_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff01				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff01
	ld		a,[ix+15]				;enemy quarry
	call	add_integer_value	
	pop		hl	
		
	push	hl
	ld		a,[ix+16]				;owner dungeon
	ld		b,0
	ld		c,DUNGEON_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff01				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff01
	ld		a,[ix+17]				;enemy dungeon
	call	add_integer_value		
	pop		hl	
	
	push	hl
	ld		a,[ix+18]				;owner magic
	ld		b,0
	ld		c,MAGIC_VALUE_OFFSET
	push	bc
	add		hl,bc
	ld		bc,0xff01				;a set, bc set , hl set
	call	add_integer_value
	pop		bc
	ld		h,d
	ld		l,e
	add		hl,bc					;enemy var (de+bc)
	ld		bc,0xff01
	ld		a,[ix+19]				;enemy magic
	call	add_integer_value	
	pop		hl	

	ld		a,1						;ret a=1 , card applied
						
	ret





;a card number
;look int turn var to know whether player or cpu
;return a=0 false, a=1 true
check_can_play_card:
	
	call	get_card_address										;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
	inc		hl				; flags address

	ld		a,[turn]
	and		a				;player or cpu?
	
	jr		z,check_can_play_card_player
							;cpu
	ld		de,cpu_tower_height
	jr		check_can_play_card_playerorcpu_end
check_can_play_card_player:
							;player
	ld		de,player_tower_height
check_can_play_card_playerorcpu_end:
	push	de
	pop		ix				;ix holds base var address
	
	ld		a,[hl]
	bit		0,a
	jr		nz,check_can_play_card_brown
	bit		1,a
	jr		nz,check_can_play_card_blue
							;green
	ld		a,[ix+FOES_VALUE_OFFSET]	;how many foes has player/cpu?
	jr		check_can_play_card_color_end
check_can_play_card_brown:
	ld		a,[ix+BRICKS_VALUE_OFFSET]	;how many bricks has player/cpu?
	jr		check_can_play_card_color_end
check_can_play_card_blue:
	ld		a,[ix+GEMS_VALUE_OFFSET]	;how many gems has player/cpu?

check_can_play_card_color_end:
	inc		hl
	inc		hl							;hl points at card cost	
	cp		[hl]						;a<[hl] ? actual number of bricks/gems/foes < card cost?
	jr		c,check_can_play_card_false
	ld		a,1
	ret
check_can_play_card_false:
	xor		a
	ret






;a value to add (or substract)
;bc b max value , c lower value
;hl	 wall mem address
;modifies de,af
hit_wall_and_tower:
	bit		7,a
	jr		z,hit_wall_and_tower_add
	res		7,a				;positive
	
	push	af
	ld		a,[hl]
	pop		de
	cp		d				;a=parm:[hl]=currentwall < d=parm:a=value to add/substract	?
	jr		c,hit_wall_and_tower_hitwall
	ld		a,d				
	set		7,a				;a set, hl set, bc set
	jr		hit_wall_and_tower_add

hit_wall_and_tower_hitwall:
	ld		e,a				;e=currentwall (small value)
	ld		a,d				;a=hit value (big value)
	sub		e				
	set		7,a
	ld		[hl],0			;wall=0
	dec		hl				;pointing at tower
							;a set. hl set , bc set (parm)

hit_wall_and_tower_add:
	call	add_integer_value	;hit 
	ret





;[hl] = [hl] + a 
;a value to add (or substract)
;bc b max value , c lower value
;hl	 mem address
;checks overflows
;doesn't modify hl.de
add_integer_value:
	bit		7,a			;pos or neg?
	jr		nz,add_integer_value_neg
						;pos
	add		a,[hl]		
	jr		c,add_integer_value_top_overflow	;jmp if overflow
	cp		b
	jr		c,add_integer_value_top_ok
	jr		nz,add_integer_value_top_overflow
add_integer_value_top_ok:
	ld		[hl],a
	ret					
	
add_integer_value_top_overflow:
	ld		[hl],b	;top value
	ret

add_integer_value_neg:
						;neg	
	push	de
	push	af
	ld		a,[hl]		;big mem val
	pop		de			;d = original -a	
	res		7,d
	sub		a,d			;[hl]-a
	jr		c,add_integer_value_low_overflow	;jmp if overflow		
	cp		c
	jr		c,add_integer_value_low_overflow
	ld		[hl],a
	pop		de
	ret
	
add_integer_value_low_overflow:
	ld		[hl],c					;set lower val
	pop		de
	ret






;input
;h max rand 
;l power of 2 mask
;return
;a rand number between 0 and h
rand_max:
	push	hl
	call	rand
	and		l				;apply mask , so rand = rand AND mask = very close number
	pop		hl
	cp		h				;rand with mask > max rand?
	jr		nc,rand_max		;retry :-(

	ret



;return a=0 if player couldn't be played ,a!=0 if it could
play_player_selected_card:

	ld		hl,cursor_data+1
	ld		a,[hl]
	ld		hl,player_hand
	ld		b,0
	ld		c,a
	add		hl,bc
	
	ld		a,[hl]
	call	apply_card_effects
	
	;sfx and delay
	
	;discard
	push	af
	and		a									;apply_card_effects rets a=0 if card couldn't be played
	ld		a,0									;keep f reg, a=0 is don't check 'don't drop flag'
	call	nz,discard_player_selected_card		;discard card just if it was played
	;refresh
	;TODO get rid of excesive refresh
	call	display_two_digits_counters
	call	display_one_digits_counters
	call	display_towers_walls
	
	pop		af
	
	ret




; a=0 don't check drop flag, a=1 check it 
;returns a=0 if couldn't be dropped , a=1 if it could
discard_player_selected_card:
	
	ld		[tmp_buffer],a	
	
	;ld		h,MAX_CARDS_GAME
	;ld		l,MASK_MAX_CARDS_GAME
	;call	rand_max
	call	select_random_card_for_player
	
	
	push	af				;save random next card
	
	ld		hl,cursor_data+1
	ld		a,[hl]
	
	ld		hl,player_hand
	ld		b,0
	ld		c,a
	add		hl,bc
	
	push	hl

	; are we gonna check 'don't drop flag?'
	xor		a
	push	hl
	ld		hl,tmp_buffer	
	cp		[hl]
	pop		hl
	jr		z,discard_player_selected_card_drop		;don't check 'don't drop flag'

	;check that flag
	call	get_card_address															;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
	
	inc		hl				; flags address

	ld		a,[hl]
	bit		4,a
	jr		z,discard_player_selected_card_drop
	
	pop		hl
	pop		af				;stack restored
	xor		a				;ret a=0
	ret

discard_player_selected_card_drop:
	pop		hl
	pop		af				;restore random next card

	ld		[hl],a			
	
	;call	discard sfx ;TODO
	ld		[hl],a
	call	display_player_hand
	
	ld		a,1				;ret 1

	ret



;a = cpu hand position
discard_cpu_card:
	push	af
	
	;ld		h,MAX_CARDS_GAME
	;ld		l,MASK_MAX_CARDS_GAME
	;call	rand_max
	ld		hl,[enemy_current_deck_pointer]
	call	select_random_card_for_ai
	
	ld		d,a					;next random card on d
	
	pop		af					;restore a = hand position
	
	ld		hl,cpu_hand
	ld		b,0
	ld		c,a
	add		hl,bc				;hl pointing at cpu_hand right position
	
	;call	show_discard_card	;TODO:
	;call	sfx_cpu_drop
	ld		[hl],d

	ret




rand:
	push	hl
	ld		hl,[seed]
	add		hl,hl
	sbc		a,a
	and		0x83
	xor		l
	ld		l,a
	ld		[seed],hl
	pop		hl
	
	ret



init_rand:
	ld		a,[JIFFY]
	or		0x80
	ld		[seed],a
	
	ret








; this routine performs the operation HL=D*E
multiply:                        
	ld hl,0                        ; HL is used to accumulate the result
	ld a,d                         ; checking one of the factors; returning if it is zero
	or a
	ret z
	ld b,d                         ; one factor is in B
	ld d,h                         ; clearing D (H is zero), so DE holds the other factor
MulLoop:                         ; adding DE to HL exactly B times
	add hl,de
	djnz MulLoop
	
	ret








init_vars:

	ld		a,25
	ld		[player_tower_height],a

	ld		a,10
	ld		[player_wall_height],a

	ld		a,25
	ld		[cpu_tower_height],a

	ld		a,10
	ld		[cpu_wall_height],a

	ld		a,15
	ld		[player_foes_value],a

	ld		a,1
	ld		[player_dungeon_value],a

	ld		a,15
	ld		[cpu_foes_value],a

	ld		a,1
	ld		[cpu_dungeon_value],a

	ld		a,15
	ld		[player_gems_value],a

	ld		a,1
	ld		[player_magic_value],a

	ld		a,15
	ld		[cpu_gems_value],a

	ld		a,1
	ld		[cpu_magic_value],a

	ld		a,15
	ld		[player_bricks_value],a

	ld		a,1
	ld		[player_quarry_value],a

	ld		a,15
	ld		[cpu_bricks_value],a
		
	ld		a,1
	ld		[cpu_quarry_value],a

	ld		hl,player_hand
	ld		[hl++],0	
	ld		[hl++],81
	ld		[hl++],66
	ld		[hl++],17
	ld		[hl++],1
	ld		[hl++],17

	ld		hl,cpu_hand
	ld		[hl++],1	
	ld		[hl++],9
	ld		[hl++],11
	ld		[hl++],16
	ld		[hl++],2
	ld		[hl++],8
	
	ld		hl,cursor_data
	ld		[hl++],0
	ld		[hl],0
	
	xor		a
	ld		[turn],a
	ld		[play_again],a

	call	init_rand
	
	ld		hl,keyboard_pressed
	ld		[hl],0

	ld		hl,cpu_delay
	ld		[hl],120
	
	;shop
	ld		hl,shop_card_list
	xor		a

	REPEAT	6
	ld		[hl],a
	inc		hl
	inc		a
	ENDREPEAT
	
	ld		hl,shop_filter
	ld		a,0
	ld		[hl],a
	
	
	ld		hl,shop_coins
	ld		a,0x38					;824 dec = 0x0338 hex
	ld		[hl],a
	inc		hl
	ld		a,0x03
	ld		[hl],a	
	
	ld		a,0
	ld		[mmenu_option],a	
	
	ret





	include "keyboard.asm"

	include "display.asm"	

	include "cdata.asm"	
	include "cards.asm"



	page 3
	org	0xc000
	
	include	"memory.asm"
