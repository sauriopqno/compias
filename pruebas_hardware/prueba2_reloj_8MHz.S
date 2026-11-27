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
V_n_0:          DS      1           ; n (u16) byte 0
V_n_1:          DS      1           ; n (u16) byte 1
TMP0_0:         DS      1           ; Temporal nivel 0 byte 0
TMP0_1:         DS      1           ; Temporal nivel 0 byte 1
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
    ; [linea 3] trisc = 0
    ; --- TRISC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, TRISC
    ; [linea 4] latc = 0
    ; --- LATC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, LATC
    ; [linea 6] latc.6 = 1
    BSF     LATC, 6, a  ; LATC.6 = 1
    ; [linea 7] delay(10, s)
    ; --- Retardo (10 s = 20000000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   101
    MOVWF   DELAY_CNT3, a
DELAY_L3_3:
    MOVLW   0
    MOVWF   DELAY_CNT2, a
DELAY_L2_2:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_1:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_1
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_2
    DECFSZ  DELAY_CNT3, F, a
    BRA     DELAY_L3_3
    MOVLW   50
    MOVWF   DELAY_CNT2, a
DELAY_L2_5:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_4:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_4
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_5
    MOVLW   53
    MOVWF   DELAY_CNT1, a
DELAY_L1_6:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_6
    NOP
    NOP
    ; [linea 8] latc.6 = 0
    BCF     LATC, 6, a  ; LATC.6 = 0
    ; [linea 9] latc.7 = 1
    BSF     LATC, 7, a  ; LATC.7 = 1
    ; [linea 10] delay(2500, ms)
    ; --- Retardo (2500 ms = 5000000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   25
    MOVWF   DELAY_CNT3, a
DELAY_L3_9:
    MOVLW   0
    MOVWF   DELAY_CNT2, a
DELAY_L2_8:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_7:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_7
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_8
    DECFSZ  DELAY_CNT3, F, a
    BRA     DELAY_L3_9
    MOVLW   76
    MOVWF   DELAY_CNT2, a
DELAY_L2_11:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_10:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_10
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_11
    MOVLW   141
    MOVWF   DELAY_CNT1, a
DELAY_L1_12:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_12
    NOP
    NOP
    ; [linea 11] latc.7 = 0
    BCF     LATC, 7, a  ; LATC.7 = 0
    ; [linea 13] u16 n = 0
    ; --- n (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_n_0
    CLRF    V_n_1, a
    ; [linea 14] while True:
WHILE_START_35:

    ; --- Bloque WHILE ---
    ; [linea 15] latc.1 = 1
    BSF     LATC, 1, a  ; LATC.1 = 1
    ; [linea 16] delay(1000, ciclos)
    ; --- Retardo (1000 ciclos = 1000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   1
    MOVWF   DELAY_CNT2, a
DELAY_L2_14:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_13:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_13
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_14
    MOVLW   75
    MOVWF   DELAY_CNT1, a
DELAY_L1_15:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_15
    NOP
    ; [linea 17] latc.1 = 0
    BCF     LATC, 1, a  ; LATC.1 = 0
    ; [linea 18] delay(1000, ciclos)
    ; --- Retardo (1000 ciclos = 1000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   1
    MOVWF   DELAY_CNT2, a
DELAY_L2_17:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_16:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_16
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_17
    MOVLW   75
    MOVWF   DELAY_CNT1, a
DELAY_L1_18:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_18
    NOP
    ; [linea 19] n = n + 1
    ; --- n (u16) = ... ---
    ; --- Suma u16 ---
    MOVFF   V_n_0, ACC_0
    MOVFF   V_n_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, V_n_0
    MOVFF   ACC_1, V_n_1
    ; [linea 20] if n == 500:
    ; --- IF ---
    ; --- Condicion (==) en u16 ---
    MOVFF   V_n_0, ACC_0
    MOVFF   V_n_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   244
    MOVWF   ACC_0, a  ; literal 500
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_34
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_34
    BRA     COND_T_33
COND_NE_34:
    GOTO    NEXT_IF_32
COND_T_33:
    ; [linea 21] n = 0
    ; --- n (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_n_0
    CLRF    V_n_1, a
    ; [linea 22] if latc.2 == 1:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    CLRF    ACC_0, a
    BTFSC   LATC, 2, a
    INCF    ACC_0, F, a  ; ACC = LATC.2
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_30
    BRA     COND_T_29
COND_NE_30:
    GOTO    ELSE_28
COND_T_29:
    ; [linea 23] latc.2 = 0
    BCF     LATC, 2, a  ; LATC.2 = 0
    GOTO    END_IF_27
ELSE_28:
    ; --- ELSE ---
    ; [linea 25] latc.2 = 1
    BSF     LATC, 2, a  ; LATC.2 = 1
END_IF_27:
NEXT_IF_32:
END_IF_31:
    GOTO    WHILE_START_35
WHILE_END_36:

BUCLE_FINAL:
    BRA     BUCLE_FINAL

    END
