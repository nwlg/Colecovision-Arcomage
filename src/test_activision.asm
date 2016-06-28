CALC_OFFSET: equ $08c0
LOAD_ASCII: equ $1f7f
FILL_VRAM: equ $1f82
MODE_1: equ $1f85
PUT_VRAM: equ $1fbe
TURN_OFF_SOUND: equ $1fd6
WRITE_REGISTER: equ $1fd9
READ_REGISTER: equ $1fdc
WRITE_VRAM: equ $1fdf

; VRAM DEFAULT TABLES
VRAM_PATTERN: equ $0000
VRAM_NAME: equ $1800
VRAM_SPRATTR: equ $1B00
VRAM_COLOR: equ $2000
VRAM_SPRGEN: equ $3800


; 
;SLOT_0: equ $FF80
SLOT_1: equ $FF90
SLOT_2: equ $FFA0
SLOT_3: equ $FFB0


    output "test_activision.rom"   



    org $8000
    
    ; HEADER
    db $aa,$55 ; $55,$aa
    dw 0,0,0,0
    dw Start
rst_8:
    reti
    nop
rst_10:
    reti
    nop
rst_18:
    reti
    nop
rst_20:
    reti
    nop
rst_28:
    reti
    nop
rst_30:
    reti
    nop
rst_38:
    reti
    nop
    jp Nmi
    
    db "  BITVISION /SIMPLE TEST 64K/2016"

    ; PROGRAM
Start:
    im 1
    
    ; CLEAR VIDEO MEMORY
    ld  hl,$0000
    ld  de,$4000
    xor a
    call FILL_VRAM
    
    ; INIT DEFAULT SCREEN GRAPHIC MODE 1
    call MODE_1

    ; NO SOUND
    call TURN_OFF_SOUND

    ; DEFAULT FONT TO VIDEO MEMORY
    call LOAD_ASCII
    
    ; COLOR WHITE ON BLACK BACKGROUND
    ld  hl,VRAM_COLOR ; COLOR TABLE
    ld  de,32
    ld  a,$f0 ; WHITE ON BLACK
    call FILL_VRAM




	ld hl,SLOT_1
	call sel_slot
    ld  de,VRAM_NAME 
    call Write_text 
    
        
    
	ld hl,SLOT_2
	call sel_slot
    ld  de,VRAM_NAME + 32
    call Write_text 
	
	
	ld hl,SLOT_3
	call sel_slot
    ld  de,VRAM_NAME + 32 + 32
    call Write_text 
	
	
    ; 16KB VIDEO MEMORY, 16x16 NORMAL SPRITES, AND TURN ON SCREEN
    ld  bc,$01c2 ; $01e2 ; = AND ENABLE NMI EXECUTION
    call WRITE_REGISTER
    
TheEnd:
    jp  TheEnd
    
Static_Offset:
    ld  de,VRAM_NAME+10 ; VRAM NAME TABLE + OFFSET
    ret 

    
Write_text:
    ld  hl,#C000
    ld  bc,12 ; COUNT
    jp WRITE_VRAM


Nmi:
    ; RANDOM COLOR ON BLACK BACKGROUND
    ld  hl,VRAM_COLOR ; COLOR TABLE
    ld  de,32
    ld  a,r ; REFRESH MEMORY STATE USED AS A RANDOM VALUE
    and $f0 ; BLACK BACKGROUND
    call FILL_VRAM

    ; ABSOLUTELY NEEDED
    call READ_REGISTER
    retn
	
	
; general routines
; Slot selection
sel_slot:
	ld (slot),hl 
	ld a,(hl)
	ret

	
	ds	#c000 - $






page1:
	org $C000
    db "HELLO PAGE1!"
	ds	#10000 - $
page2:
	org $C000
    db "HELLO PAGE2!"
	ds	#10000 - $
page3:
	org $C000
    db "HELLO PAGE3!"
	ds	#10000 - $



	
PGMRAM			EQU	#7C00
slot				equ			PGMRAM ; 1



