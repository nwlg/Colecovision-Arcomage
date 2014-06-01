;menu code

;main menu main loop
mmenu_main_loop:
	call	mmenu_keyboard_polling
	
	halt
	
	jr		mmenu_main_loop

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
	call	shop_display_init_screen
	
	ld		a,TUNE_SHOP
	call	start_music
	
	call	shop_main_loop
	ret

	
mmenu_init_battle:
	call	load_main_screen
	
	call	init_vars_for_battle
	
	call	display_two_digits_counters
	call	display_one_digits_counters
	call	display_towers_walls
	call	display_player_hand

	call	build_player_deck_for_battle
	
	ld		hl,enemy1_deck
	ld		[enemy_current_deck_pointer],hl
	call	setup_player_cpu_max_cards_masks

	call	clear_shop_card_deck_buffer
	
	call	init_player_and_cpu_hand
	
	ld		a,TUNE_BATTLE
	call	start_music
	
	call	battle_main_loop

	ret
	
clear_shop_card_deck_buffer:
	ld		hl,shop_card_deck_buffer
	xor		a
	ld		[hl],a	
	ld		de,shop_card_deck_buffer+1
	ld		bc,300
	ldir
	ret
	
