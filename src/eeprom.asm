DEVICE_ADDRESS_24C00:   equ $0a
DEVICE_ADDRESS:         equ DEVICE_ADDRESS_24C00

EEPROM_OK:              equ $00
EEPROM_ERROR_COMMAND:   equ $01
EEPROM_ERROR_ADDRESS:   equ $02
EEPROM_ERROR_DATA:      equ $03
EEPROM_ERROR_TIMEOUT:   equ $04

SDA_INPUT:              equ $ff80
BANK1_HOTSPOT:          equ $ff90
BANK2_HOTSPOT:          equ $ffa0
BANK3_HOTSPOT:          equ $ffb0
SCL_HOTSPOT_LOW:        equ $ffc0
SCL_HOTSPOT_HIGH:       equ $ffd0
SDA_HOTSPOT_LOW:        equ $ffe0
SDA_HOTSPOT_HIGH:       equ $fff0

SCL0:   LD A,$FF
        LD (SCL_HOTSPOT_LOW),A
        RET

SCL1:   LD A,$FF
        LD (SCL_HOTSPOT_HIGH),A
        RET

SDA0:   LD A,$FF
        LD (SDA_HOTSPOT_LOW),A
        RET

SDA1:   LD A,$FF
        LD (SDA_HOTSPOT_HIGH),A
        RET

SDA_READ:
        LD A,$FF
        LD (SDA_INPUT),A
        LD A,(SDA_INPUT)
        AND 1
        PUSH AF
        LD A,$FF                ; Hard-wired to bank 1 to prevent crash
        LD (BANK1_HOTSPOT),A    ; with "dancing" signal
        POP AF
        RET

SDA_STOP:
        CALL SDA0
        CALL SCL1
        JR SDA1

SDA_START:
        CALL SDA_STOP
        CALL SDA0
        JR SCL0

SDA_CLOCK_OUT_BIT:
        CALL Z,SDA0
        CALL NZ,SDA1
        CALL SCL1
        JR SCL0

SDA_CLOCK_IN_BIT:
        CALL SDA1
        CALL SCL1
        CALL SDA_READ
        PUSH AF
        CALL SCL0
        POP AF
        RET

BYTE_READ:
        PUSH BC
        LD BC,$0800
.L1:     CALL SDA_CLOCK_IN_BIT
        SLA C
        OR C
        LD C,A
        DJNZ .L1
        POP BC
        RET

BYTE_WRITE:
        PUSH BC
        LD C,A
        LD B,$08
.L1:     XOR A
        SLA C
        ADC A,A
        CALL SDA_CLOCK_OUT_BIT
        DJNZ .L1
        CALL SDA_CLOCK_IN_BIT
        POP BC
        RET

        ; B = Device address
        ; C = Address
EEPROM_READ:
    if 0                ; For testing using RAM
        ld b,$60
        ld a,(bc)
        ld b,a
        xor a
        ret
    else
        CALL SDA_START
        LD A,B
        ADD A,A
        ADD A,A
        ADD A,A
        ADD A,A
        CALL BYTE_WRITE
        JR Z,.L1
.E1:    CALL SDA_STOP
        LD A,EEPROM_ERROR_COMMAND
        RET

.L1:     LD A,C
        CALL BYTE_WRITE
        JR Z,.L2
.E2:    CALL SDA_STOP
        LD A,EEPROM_ERROR_ADDRESS
        RET

.L2:     CALL SDA_START
        LD A,B
        ADD A,A
        ADD A,A
        ADD A,A
        ADD A,A
        INC A
        CALL BYTE_WRITE
        JR NZ,.E1
        CALL BYTE_READ
.E0:    PUSH AF
        CALL SDA_STOP
        POP BC
        XOR A   ; LD A,EEPROM_OK
        RET
    endif

        ; B = Device address
        ; C = Address
        ; A = Byte
EEPROM_WRITE:
    if 0        ; For testing using RAM
        ld b,$60
        ld (bc),a
        xor a
        ret
    else
        PUSH DE
        LD D,A
        CALL SDA_START
        LD A,B
        ADD A,A
        ADD A,A
        ADD A,A
        ADD A,A
        LD B,A
        CALL BYTE_WRITE
        LD A,C
        LD C,D
        POP DE
        JR NZ,EEPROM_READ.E1
        CALL BYTE_WRITE
        JR NZ,EEPROM_READ.E2
        LD A,C
        CALL BYTE_WRITE
        PUSH AF
        CALL SDA_STOP
        POP AF
        JR Z,.L3
        LD A,EEPROM_ERROR_DATA
        RET

.L3:     
        ;
        ; This ugly delay is needed for BlueMSX or programming fails for
        ; next byte.
        ;
        ; Obviously is a bug where it doesn't answer right to polling
        ;
;        LD C,0
;.6:     DEC C
;        JR NZ,.6
;.7:     DEC C
;        JR NZ,.7
        ; 5 milliseconds maximum write time per datasheet
        LD C,255
.L4:     CALL SDA_START
        LD A,B
        CALL BYTE_WRITE
        JR Z,EEPROM_READ.E0
        DEC C
        JR NZ,.L4
        CALL SDA_STOP
        LD A,EEPROM_ERROR_TIMEOUT
        RET

    endif