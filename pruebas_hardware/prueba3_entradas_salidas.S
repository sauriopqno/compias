; =====================================================================
; Generado automaticamente por CompiAs 0.1.0. No lo edites a mano: modifica el programa .cas.
; DISPOSITIVO: PIC18F4550 (Fosc: 8.0 MHz)
; =====================================================================

    PROCESSOR 18F4550
    #include <xc.inc>

; ---- Configuracion de bits ----
    CONFIG FOSC = INTOSC_EC
    CONFIG WDT = OFF
    CONFIG LVP = OFF
    CONFIG PBADEN = OFF
    CONFIG MCLRE = ON

; ---- Enlace con el arranque de XC8 ----
    FNCONF  udata_acs,?au_,?
    GLOBAL  _main
    GLOBAL  start_initialization
    PSECT param0,class=BANK0,space=1,noexec

; ---- Variables en Access RAM ----
    PSECT udata_acs,class=COMRAM,space=1,noexec
ACC_0:          DS      1           ; Acumulador byte 0
ACC_1:          DS      1           ; Acumulador byte 1
ACC_2:          DS      1           ; Acumulador byte 2
ACC_3:          DS      1           ; Acumulador byte 3
V_i:            DS      1           ; i (u8) byte 0
TMP0_0:         DS      1           ; Temporal nivel 0 byte 0
TMP0_1:         DS      1           ; Temporal nivel 0 byte 1
TMP0_2:         DS      1           ; Temporal nivel 0 byte 2
TMP0_3:         DS      1           ; Temporal nivel 0 byte 3
DELAY_CNT1:     DS      1           ; Contador de retardo 1
DELAY_CNT2:     DS      1           ; Contador de retardo 2
DELAY_CNT3:     DS      1           ; Contador de retardo 3

; ---- Codigo de la aplicacion ----
; El arranque de XC8 coloca el vector de reset en 0x0000, salta a 'start' y de ahi a
; 'start_initialization'. Ese simbolo (y _main) se definen aqui, al inicio del programa.
    PSECT code_main,class=CODE,delta=1,reloc=2
start_initialization:
_main:
    ; --- Oscilador interno a 8.0 MHz (OSCCON: IRCF=111) ---
    MOVLW   0x72
    MOVWF   OSCCON, a
    ; --- Pines analogicos -> digitales (ADCON1, PCFG=1111) ---
    MOVLW   0x0F
    MOVWF   ADCON1, a
    ; [linea 3] trisb = 0
    ; --- TRISB = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, TRISB
    ; [linea 4] trisc = 0
    ; --- TRISC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, TRISC
    ; [linea 5] trisa = 0xFF
    ; --- TRISA = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, TRISA
    ; [linea 6] latb = 0
    ; --- LATB = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, LATB
    ; [linea 7] latc = 0
    ; --- LATC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, LATC
    ; [linea 8] u8 i = 0
    ; --- i (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_i
    ; [linea 9] while True:
WHILE_START_25:

    ; --- Bloque WHILE ---
    ; [linea 10] latb = 1 << i
    ; --- LATB = ... ---
    ; --- Desplazamiento << u32 ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_i, ACC_0
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_2
SHIFT_LOOP_1:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_1
SHIFT_END_2:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, LATB
    ; [linea 11] if porta.1 == 1:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    CLRF    ACC_0, a
    BTFSC   PORTA, 1, a
    INCF    ACC_0, F, a  ; ACC = PORTA.1
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_10
    BRA     COND_T_9
COND_NE_10:
    GOTO    ELSE_8
COND_T_9:
    ; [linea 12] latc.0 = 1
    BSF     LATC, 0, a  ; LATC.0 = 1
    GOTO    END_IF_7
ELSE_8:
    ; --- ELSE ---
    ; [linea 14] latc.0 = 0
    BCF     LATC, 0, a  ; LATC.0 = 0
END_IF_7:
    ; [linea 15] if porta.0 == 1:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    CLRF    ACC_0, a
    BTFSC   PORTA, 0, a
    INCF    ACC_0, F, a  ; ACC = PORTA.0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_18
    BRA     COND_T_17
COND_NE_18:
    GOTO    ELSE_16
COND_T_17:
    ; [linea 16] i = (i + 1) & 7
    ; --- i (u8) = ... ---
    ; --- AND u8 ---
    ; --- Suma u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVF    TMP0_0, W, a
    ANDWF   ACC_0, F, a
    MOVFF   ACC_0, V_i
    GOTO    END_IF_15
ELSE_16:
    ; --- ELSE ---
    ; [linea 18] i = (i - 1) & 7
    ; --- i (u8) = ... ---
    ; --- AND u8 ---
    ; --- Resta u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVF    TMP0_0, W, a
    ANDWF   ACC_0, F, a
    MOVFF   ACC_0, V_i
END_IF_15:
    ; [linea 19] delay(120, ms)
    ; --- Retardo (120 ms = 240000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   1
    MOVWF   DELAY_CNT3, a
DELAY_L3_21:
    MOVLW   0
    MOVWF   DELAY_CNT2, a
DELAY_L2_20:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_19:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_19
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_20
    DECFSZ  DELAY_CNT3, F, a
    BRA     DELAY_L3_21
    MOVLW   54
    MOVWF   DELAY_CNT2, a
DELAY_L2_23:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_22:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_22
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_23
    MOVLW   224
    MOVWF   DELAY_CNT1, a
DELAY_L1_24:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_24
    NOP
    GOTO    WHILE_START_25
WHILE_END_26:

BUCLE_FINAL:
    BRA     BUCLE_FINAL

    END
