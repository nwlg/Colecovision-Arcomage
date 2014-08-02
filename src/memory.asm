


	
player_tower_height:	ds	1
player_wall_height:		ds	1
player_foes_value:		ds	1
player_dungeon_value:	ds	1
player_gems_value:		ds	1
player_magic_value:		ds	1
player_bricks_value:	ds	1
player_quarry_value:	ds	1


cpu_tower_height:		ds	1
cpu_wall_height:		ds	1
cpu_foes_value:			ds	1
cpu_dungeon_value:		ds	1
cpu_gems_value:			ds	1
cpu_magic_value:		ds	1
cpu_bricks_value:		ds	1
cpu_quarry_value:		ds	1	

player_hand:			ds	6
cpu_hand:				ds 	6

cursor_data:				ds	2	;+0=0/1 +1=0-5
turn:					ds	1	;0=player,1=cpu
prev_turn:				ds	1	;0=player,1=cpu
play_again:				ds	1
forced_to_drop:			ds	1	;0 not forced , 1 forced

keyboard_pressed:		ds	1
cpu_delay:				ds	1

card_number:			ds	1

seed:					ds  2

shop_card_list:			ds	7	;initialy 6 , future versions 7 (better scroll)


player_max_cards_mask:	ds	1
cpu_max_cards_mask:		ds	1
player_cards_deck:		ds	NUMBER_OF_CARDS	;max cards

enemy_current_deck_pointer	ds	2
shop_cards_in_deck:		ds	1
shop_cards_owned:		ds	1
shop_coins:				ds	2
shop_filter:			ds	1	;0 all, 1 brown 2 blue 3 green 
shop_action:			ds	5	;action message

mmenu_option:			ds	1	;0-first,..

quest_current_enemy		ds	1	;0-first evil mage, 1-second ....
quest_battle			ds	1	;0-training , 1-quest battle

pointer_to_buffer		ds	2	;will be tmpbuffer or shop_card_deck_buffer

card_detail_buffer:
tmp_buffer:				ds	300	;max 288 (shop cards)

shop_card_deck_buffer:	ds	300

filter_buffer:
tmp_buffer2:			ds	80	

tmp_buffer3:			ds	10

shop_counters_buffer:	ds	9 

player_deck_status:		ds	MAX_CARDS_GAME+1		;describes whether card is owned and in deck (&b01000000 and &b10000000 )

buffer_player:			ds	0x40		; buffer del player de WYZ

TABLA_SONG				ds	2
TABLA_PAUTAS:			ds	4*2

;TABLA_SONIDOS:			ds	3*2

graphics_buffer			ds	0xdff;1640

IF DEBUG_MODE==1
debug_buffer1			ds	3
ENDIF



;scroll text
dump_step:		ds	1
txt_ptr:		ds	2			;text-endtext
odd:			ds	1			;0=false, 1=true		
font_buffer:	ds	56*8		
text_buffer:	ds	32*24	
txtscrolllin:	ds	1			
;scroll text end
