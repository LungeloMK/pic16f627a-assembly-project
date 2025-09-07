; File: RunningLights.asm
; Target: PIC16F627A
; Author: ProjectCao
; Description: Button-controlled LED pattern system

    LIST    P=16F627A
    #include <P16F627A.INC>

    __CONFIG _CP_OFF & _WDT_OFF & _INTRC_OSC_NOCLKOUT & _MCLRE_OFF


TEMP    EQU     0x20

    ORG     0x00
    goto    START


START:
    bsf     STATUS, RP0        ; Switch to Bank 1
    movlw   b'00001111'        ; RA0–RA3 = input, RA4–RA7 = output (not used)
    movwf   TRISA
    movlw   b'00000000'        ; All PORTB (RB0–RB7) = output
    movwf   TRISB
    bcf     STATUS, RP0        ; Switch to Bank 0

    clrf    PORTB              ; Ensure all LEDs OFF at start


MAIN:
    movf    PORTA, W           ; Read buttons
    movwf   TEMP

    btfsc   TEMP, 0            ; Btn1 (RA0) pressed?
    goto    CLEAR_ALL

    btfsc   TEMP, 1            ; Btn2 (RA1) pressed?
    goto    PATTERN1

    btfsc   TEMP, 2            ; Btn3 (RA2) pressed?
    goto    PATTERN2

    btfsc   TEMP, 3            ; Btn4 (RA3) pressed?
    goto    ALL_ON

    goto    MAIN               ; If no button pressed, remain idle


CLEAR_ALL:
    clrf    PORTB              ; Turn OFF all LEDs
    goto    MAIN

PATTERN1:
    movlw   b'00010101'        ; Turn ON LED1 (RB0), LED3 (RB2), LED5 (RB4)
    movwf   PORTB
    goto    MAIN

PATTERN2:
    movlw   b'00101010'        ; Turn ON LED2 (RB1), LED4 (RB3), LED6 (RB5)
    movwf   PORTB
    goto    MAIN

ALL_ON:
    movlw   b'00111111'        ; Turn ON all LEDs (RB0–RB5)
    movwf   PORTB
    goto    MAIN

    END


