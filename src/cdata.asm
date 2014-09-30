logo_patterns:
	incbin	"binary_data/logo.bin.pletter.til"

logo_patterns_colors:
	incbin	"binary_data/logo.bin.pletter.col"

logo_scr:
	incbin	"binary_data/logo.bin.pletter.scr"

battle_patterns:
	incbin	"binary_data/battle_tiles.bin.pletter.til"

battle_patterns_colors:
	incbin	"binary_data/battle_tiles.bin.pletter.col"

battle_screen:
	incbin	"binary_data/battle_screen.bin.pletter.scr"

title_screen_tiles:
	incbin	"binary_data/title_screen.bin.pletter.til"

title_screen_colors:
	incbin	"binary_data/title_screen.bin.pletter.col"

left_blank_card:
	incbin	"binary_data/blank_left_card.bin.pletter.scr"

right_blank_card:
	incbin	"binary_data/blank_right_card.bin.pletter.scr"
	
shop_patterns:	
	incbin	"binary_data/shop_tiles.bin.pletter.til"

shop_patterns_colors:
	incbin	"binary_data/shop_tiles.bin.pletter.col"
	
shop_screen:
	incbin	"binary_data/shop_screen.bin.pletter.scr"
	
shop_red_card:
	incbin	"binary_data/shop_red_card.bin.pletter.scr"
	
shop_blue_card:
	incbin	"binary_data/shop_blue_card.bin.pletter.scr"

shop_green_card:
	incbin	"binary_data/shop_green_card.bin.pletter.scr"




minicard_brown:
	db	180,181,182, 183,184,185, 183,186,185, 187,188,189

minicard_blue:
	db	190,191,192, 193,194,195,  193,196,195, 197,198,199

minicard_green:
	db	200,201,202, 203,204,205, 203,206,205, 207,208,209
	

MGO	equ	MINICARD_GRAYOUT_OFFSET

minicard_brown_greyedout:
	db	180+MGO,181+MGO,182+MGO, 183+MGO,184+MGO,185+MGO, 183+MGO,186+MGO,185+MGO, 187+MGO,188+MGO,189+MGO

minicard_blue_greyedout:
	db	190+MGO,191+MGO,192+MGO, 193+MGO,194+MGO,195+MGO,  193+MGO,196+MGO,195+MGO, 197+MGO,198+MGO,199+MGO

minicard_green_greyedout:
	db	200+MGO,201+MGO,202+MGO, 203+MGO,204+MGO,205+MGO, 203+MGO,206+MGO,205+MGO, 207+MGO,208+MGO,209+MGO


shop_filter_all:
	db	1,2,3,23,13,  4,5,6,26,16,  4,7,6,26,16,  8,9,10,30,20
	
shop_filter_red
	db	1,2,3,3,3, 4,5,6,6,6, 4,7,6,6,6, 8,9,10,10,10

shop_filter_blue:
	db	21,22,23,23,23, 24,25,26,26,26, 24,27,26,26,26, 28,29,30,30,30

shop_filter_green:
	db	11,12,13,13,13, 14,15,16,16,16, 14,17,16,16,16, 18,19,20,20,20



shop_filter_all_greyout:
	db	31,32,33,53,43,  34,35,36,56,46,  34,37,36,56,46,  38,39,40,60,50

shop_filter_red_greyout:
	db	31,32,33,33,33,  34,35,36,36,36,  34,37,36,36,36,  38,39,40,40,40

shop_filter_blue_greyout:
	db	51,52,53,53,53, 54,55,56,56,56, 54,57,56,56,56, 58,59,60,60,60

shop_filter_green_greyout:
	db	41,42,43,43,43, 44,45,46,46,46, 44,47,46,46,46, 48,49,50,50,50


/*
shop_card_top:
	db	CARD_NW_TILE
	REPEAT	8
	db	CARD_TOP_TILE
	ENDREPEAT
	db	CARD_NE_TILE
	
shop_card_brown_topborder:
	db	BROWN_SQUARE_CORNER_NW
	REPEAT	6
	db	BROWN_SQUARE_CORNER_NW+SQUARE_OFFSET_UP
	ENDREPEAT
	db	BROWN_SQUARE_CORNER_NW+SQUARE_OFFSET_CORNER_NE
	
shop_card_blue_topborder:
	db	BLUE_SQUARE_CORNER_NW
	REPEAT	6
	db	BLUE_SQUARE_CORNER_NW+SQUARE_OFFSET_UP
	ENDREPEAT
	db	BLUE_SQUARE_CORNER_NW+SQUARE_OFFSET_CORNER_NE

shop_card_green_topborder:	
	db	GREEN_SQUARE_CORNER_NW
	REPEAT	6
	db	GREEN_SQUARE_CORNER_NW+SQUARE_OFFSET_UP
	ENDREPEAT
	db	GREEN_SQUARE_CORNER_NW+SQUARE_OFFSET_CORNER_NE
*/


drop_text:
	db	"-OUT-"

shop_filter_title:
	db	"FILTER"

shop_title_grp:
	db	93,"ARCOMAGE",91,93,"  SHOP  ",91,96,98,98,98,98,98,98,98,98,97
	
shop_cards_in_deck_grp:
	db	"CARDS  IN DECK ",94,99,99,99,95,93,0,0,0,101,96,98,98,98,97

shop_cards_owned_grp:
	db	"CARDSOWNED",94,99,99,99,95,93,0,0,0,101,96,98,98,98,97

shop_coins_grp:
	db	"COINS",94,99,99,99,95,93,0,0,0,101,96,98,98,98,97

shop_in_text:
	db	" IN"

shop_out_text:
	db	"OUT"

shop_buy_text:
	db	"BUY"

;TODO: it will be changed for something more graphical
main_menu_title:
	db	"ARCOMAGE  MSX"
main_menu_subtitle:
	db	"CODE:   BITVISION"

main_menu_subtitle2:
	db	"SOUND:  NELSON   "


	
main_menu_cursor:
	db	41,42
	
main_menu_option0_txt:
	db	"STORY MODE"
main_menu_option1_txt:
	db  "SHOP"
main_menu_option2_txt:
	db	"QUICK GAME"
main_menu_option3_txt:
	db	"SAVE"
main_menu_option4_txt:
	db	"LOAD"
	
	
battle_player_wins_text:
	db	"PLAYER WINS"

battle_cpu_wins_text:
	db  "PLAYER LOSES"
	
	
	
story_mode_title_txt:
	db	"QUEST"

;Enemies definitions
quest_enemy_list_ptr:
	dw	enemy1_name
	dw	enemy1_deck
	dw	enemy2_name
	dw	enemy2_deck
	dw	enemy3_name
	dw	enemy3_deck
	dw	enemy1_name
	dw	enemy1_deck
	dw	enemy2_name
	dw	enemy2_deck
	dw	enemy3_name
	dw	enemy3_deck
	dw	enemy1_name
	dw	enemy1_deck
	dw	enemy2_name
	dw	enemy2_deck
	dw	enemy3_name
	dw	enemy3_deck
	dw	enemy1_name
	dw	enemy1_deck
	
	
enemy1_name:
	db	"RAGUN",0
enemy1_deck:	
	db	30								;number of cards
	db	0,1,2,3,4,5,6,7,8,9, 37,38,39,40,41,42,43,44,45,46, 69,70,71,72,73,74,75,76,77,78
	;db	2
	;db	38,39;36,61,;,8;72,37,1
	;db	1
	;db	39

enemy2_name:
	db	"BAAHL",0
enemy2_deck:
	db	30								;number of cards
	db	10,11,12,13,14,15,16,17,18,19, 47,48,49,50,51,52,53,54,55,56, 79,80,81,82,83,84,85,86,87,88
	
enemy3_name:
	db	"ELOHIM",0
enemy3_deck:	
	db	30								;number of cards
	db	20,21,22,23,24,25,26,27,28,29, 57,58,59,60,61,62,63,64,65,66, 89,90,91,92,93,94,95,96,97,98
	
	

;Enemies training definitions
training_enemy_l1_list_ptr:								;l1 - 40 cards
	dw	training_enemy_deck_1
	dw	training_enemy_deck_2
	dw	training_enemy_deck_3
	
training_enemy_l2_list_ptr:								;l2  41-60
	dw	training_enemy_deck_1
	dw	training_enemy_deck_2
	dw	training_enemy_deck_3

training_enemy_l3_list_ptr:								;l3	 61-80
	dw	training_enemy_deck_1
	dw	training_enemy_deck_2
	dw	training_enemy_deck_3

training_enemy_l4_list_ptr:								;l4	81-
	dw	training_enemy_deck_1
	dw	training_enemy_deck_2
	dw	training_enemy_deck_3


	
training_enemy_deck_1:
	db	30								;number of cards
	db	0 , 1, 2, 3, 4, 5, 6, 7, 8, 9 
	db	37,38,39,40,41,42,43,44,45,46 
	db	69,70,71,72,73,74,75,76,77,78

training_enemy_deck_2
	db	30								;number of cards
	db	10,11,12,13,14,15,16,17,18,19 
	db	47,48,49,50,51,52,53,54,55,56 
	db	79,80,81,82,83,84,85,86,87,88

training_enemy_deck_3
	db	30								;number of cards
	db	20,21,22,23,24,25,26,27,28,29 
	db	57,58,59,60,61,62,63,64,65,66 
	db	89,90,91,92,93,94,95,96,97,98
	
	
sprt_play:
	db $00,$00,$00,$00,$00,$00,$E8,$A8
	db $E8,$8E,$00,$00,$00,$00,$00,$00
	db $00,$00,$00,$00,$00,$00,$EA,$AE
	db $E4,$A4,$00,$00,$00,$00,$00,$00

		
sprt_drop:
	db $00,$00,$00,$00,$00,$00,$CE,$AA
	db $AC,$CA,$00,$00,$00,$00,$00,$00
	db $00,$00,$00,$00,$00,$00,$EE,$AA
	db $AE,$E8,$00,$00,$00,$00,$00,$00
		
		
battle_background1:
	db	29,30,32,33,34
	;right lower line
	db	36,35,36,37,37,37
	;left lower line
	db	36,37,37,35,36,35


		

