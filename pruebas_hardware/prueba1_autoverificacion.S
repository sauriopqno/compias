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
V_a16_0:        DS      1           ; a16 (u16) byte 0
V_a16_1:        DS      1           ; a16 (u16) byte 1
V_a32_0:        DS      1           ; a32 (u32) byte 0
V_a32_1:        DS      1           ; a32 (u32) byte 1
V_a32_2:        DS      1           ; a32 (u32) byte 2
V_a32_3:        DS      1           ; a32 (u32) byte 3
V_a8:           DS      1           ; a8 (u8) byte 0
V_b16_0:        DS      1           ; b16 (u16) byte 0
V_b16_1:        DS      1           ; b16 (u16) byte 1
V_b32_0:        DS      1           ; b32 (u32) byte 0
V_b32_1:        DS      1           ; b32 (u32) byte 1
V_b32_2:        DS      1           ; b32 (u32) byte 2
V_b32_3:        DS      1           ; b32 (u32) byte 3
V_b8:           DS      1           ; b8 (u8) byte 0
V_c8:           DS      1           ; c8 (u8) byte 0
V_i:            DS      1           ; i (u8) byte 0
V_j_0:          DS      1           ; j (u16) byte 0
V_j_1:          DS      1           ; j (u16) byte 1
V_k:            DS      1           ; k (u8) byte 0
V_ok:           DS      1           ; ok (u8) byte 0
V_s_0:          DS      1           ; s (u16) byte 0
V_s_1:          DS      1           ; s (u16) byte 1
V_s1:           DS      1           ; s1 (u8) byte 0
V_s2_0:         DS      1           ; s2 (u16) byte 0
V_s2_1:         DS      1           ; s2 (u16) byte 1
V_s3_0:         DS      1           ; s3 (u32) byte 0
V_s3_1:         DS      1           ; s3 (u32) byte 1
V_s3_2:         DS      1           ; s3 (u32) byte 2
V_s3_3:         DS      1           ; s3 (u32) byte 3
TMP0_0:         DS      1           ; Temporal nivel 0 byte 0
TMP0_1:         DS      1           ; Temporal nivel 0 byte 1
TMP0_2:         DS      1           ; Temporal nivel 0 byte 2
TMP0_3:         DS      1           ; Temporal nivel 0 byte 3
TMP1_0:         DS      1           ; Temporal nivel 1 byte 0
DIV_CNT_0:      DS      1           ; Auxiliar DIV_CNT byte 0
DIV_D_0:        DS      1           ; Auxiliar DIV_D byte 0
DIV_D_1:        DS      1           ; Auxiliar DIV_D byte 1
DIV_D_2:        DS      1           ; Auxiliar DIV_D byte 2
DIV_D_3:        DS      1           ; Auxiliar DIV_D byte 3
DIV_R_0:        DS      1           ; Auxiliar DIV_R byte 0
DIV_R_1:        DS      1           ; Auxiliar DIV_R byte 1
DIV_R_2:        DS      1           ; Auxiliar DIV_R byte 2
DIV_R_3:        DS      1           ; Auxiliar DIV_R byte 3
POW_E_0:        DS      1           ; Auxiliar POW_E byte 0
POW_E_1:        DS      1           ; Auxiliar POW_E byte 1
POW_E_2:        DS      1           ; Auxiliar POW_E byte 2
POW_E_3:        DS      1           ; Auxiliar POW_E byte 3
POW_R_0:        DS      1           ; Auxiliar POW_R byte 0
POW_R_1:        DS      1           ; Auxiliar POW_R byte 1
POW_R_2:        DS      1           ; Auxiliar POW_R byte 2
POW_R_3:        DS      1           ; Auxiliar POW_R byte 3
SCR_P_0:        DS      1           ; Auxiliar SCR_P byte 0
SCR_P_1:        DS      1           ; Auxiliar SCR_P byte 1
SCR_P_2:        DS      1           ; Auxiliar SCR_P byte 2
SCR_P_3:        DS      1           ; Auxiliar SCR_P byte 3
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
    ; [linea 4] trisb = 0
    ; --- TRISB = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, TRISB
    ; [linea 5] trisc = 0
    ; --- TRISC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, TRISC
    ; [linea 6] latb = 0
    ; --- LATB = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, LATB
    ; [linea 7] latc = 0
    ; --- LATC = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, LATC
    ; [linea 9] u8 ok = 0
    ; --- ok (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_ok
    ; [linea 10] u8 a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 11] u8 b8 = 0
    ; --- b8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b8
    ; [linea 12] u8 c8 = 0
    ; --- c8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_c8
    ; [linea 13] u16 a16 = 0
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a16_0
    CLRF    V_a16_1, a
    ; [linea 14] u16 b16 = 0
    ; --- b16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b16_0
    CLRF    V_b16_1, a
    ; [linea 15] u32 a32 = 0
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a32_0
    CLRF    V_a32_1, a
    CLRF    V_a32_2, a
    CLRF    V_a32_3, a
    ; [linea 16] u32 b32 = 0
    ; --- b32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b32_0
    CLRF    V_b32_1, a
    CLRF    V_b32_2, a
    CLRF    V_b32_3, a
    ; [linea 17] u16 s = 0
    ; --- s (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_s_0
    CLRF    V_s_1, a
    ; [linea 18] u8 s1 = 0xA5
    ; --- s1 (u8) = ... ---
    MOVLW   165
    MOVWF   ACC_0, a  ; literal 165
    MOVFF   ACC_0, V_s1
    ; [linea 19] u16 s2 = 0x5AA5
    ; --- s2 (u16) = ... ---
    MOVLW   165
    MOVWF   ACC_0, a  ; literal 23205
    MOVLW   90
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_s2_0
    MOVFF   ACC_1, V_s2_1
    ; [linea 20] u32 s3 = 0xDEADBEEF
    ; --- s3 (u32) = ... ---
    MOVLW   239
    MOVWF   ACC_0, a  ; literal 3735928559
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_s3_0
    MOVFF   ACC_1, V_s3_1
    MOVFF   ACC_2, V_s3_2
    MOVFF   ACC_3, V_s3_3
    ; [linea 23] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 24] a8 = 200
    ; --- a8 (u8) = ... ---
    MOVLW   200
    MOVWF   ACC_0, a  ; literal 200
    MOVFF   ACC_0, V_a8
    ; [linea 25] b8 = 7
    ; --- b8 (u8) = ... ---
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVFF   ACC_0, V_b8
    ; [linea 26] ok = ok and ((a8 + b8) == 207) and ((a8 - b8) == 193) and ((a8 * b8) == 1400)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_27
    GOTO    COND_F_25
COND_T_27:
    ; --- Condicion (==) en u8 ---
    ; --- Suma u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   207
    MOVWF   ACC_0, a  ; literal 207
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_29
    BRA     COND_T_28
COND_NE_29:
    GOTO    COND_F_25
COND_T_28:
    ; --- Condicion (==) en u8 ---
    ; --- Resta u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   193
    MOVWF   ACC_0, a  ; literal 193
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_31
    BRA     COND_T_30
COND_NE_31:
    GOTO    COND_F_25
COND_T_30:
    ; --- Condicion (==) en u16 ---
    ; --- Multiplicacion -> u16 ---
    MOVFF   V_a8, ACC_0
    CLRF    ACC_1, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b8, ACC_0
    CLRF    ACC_1, a
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVFF   SCR_P_0, ACC_0
    MOVFF   SCR_P_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   120
    MOVWF   ACC_0, a  ; literal 1400
    MOVLW   5
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_33
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_33
    BRA     COND_T_32
COND_NE_33:
    GOTO    COND_F_25
COND_T_32:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_26
COND_F_25:
    CLRF    ACC_0, a
COND_FIN_26:
    MOVFF   ACC_0, V_ok
    ; [linea 27] ok = ok and ((a8 / b8) == 28) and ((a8 % b8) == 4) and ((a8 & b8) == 0)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_66
    GOTO    COND_F_64
COND_T_66:
    ; --- Condicion (==) en u8 ---
    ; --- Division entera u8 (restauradora) ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, DIV_D_0
    CLRF    DIV_R_0, a
    MOVLW   8
    MOVWF   DIV_CNT_0, a
DIV_LOOP_34:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    DIV_R_0, F, a
    BC      DIV_SUB_35
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    BNC     DIV_NEXT_36
DIV_SUB_35:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_36:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_34
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   28
    MOVWF   ACC_0, a  ; literal 28
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_68
    BRA     COND_T_67
COND_NE_68:
    GOTO    COND_F_64
COND_T_67:
    ; --- Condicion (==) en u8 ---
    ; --- Modulo u8 (restauradora) ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, DIV_D_0
    CLRF    DIV_R_0, a
    MOVLW   8
    MOVWF   DIV_CNT_0, a
DIV_LOOP_46:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    DIV_R_0, F, a
    BC      DIV_SUB_47
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    BNC     DIV_NEXT_48
DIV_SUB_47:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_48:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_46
    MOVFF   DIV_R_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_70
    BRA     COND_T_69
COND_NE_70:
    GOTO    COND_F_64
COND_T_69:
    ; --- Condicion (==) en u8 ---
    ; --- AND u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    ANDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_72
    BRA     COND_T_71
COND_NE_72:
    GOTO    COND_F_64
COND_T_71:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_65
COND_F_64:
    CLRF    ACC_0, a
COND_FIN_65:
    MOVFF   ACC_0, V_ok
    ; [linea 28] ok = ok and ((a8 | b8) == 207) and ((a8 ^ b8) == 207) and ((~a8) == 55)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_99
    GOTO    COND_F_97
COND_T_99:
    ; --- Condicion (==) en u8 ---
    ; --- OR u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    IORWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   207
    MOVWF   ACC_0, a  ; literal 207
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_101
    BRA     COND_T_100
COND_NE_101:
    GOTO    COND_F_97
COND_T_100:
    ; --- Condicion (==) en u8 ---
    ; --- XOR u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   207
    MOVWF   ACC_0, a  ; literal 207
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_103
    BRA     COND_T_102
COND_NE_103:
    GOTO    COND_F_97
COND_T_102:
    ; --- Condicion (==) en u8 ---
    ; --- Complemento a 1 (~) ---
    MOVFF   V_a8, ACC_0
    COMF    ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   55
    MOVWF   ACC_0, a  ; literal 55
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_105
    BRA     COND_T_104
COND_NE_105:
    GOTO    COND_F_97
COND_T_104:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_98
COND_F_97:
    CLRF    ACC_0, a
COND_FIN_98:
    MOVFF   ACC_0, V_ok
    ; [linea 29] ok = ok and ((a8 >> 3) == 25) and ((b8 << 4) == 112) and ((-b8) == 249)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_136
    GOTO    COND_F_134
COND_T_136:
    ; --- Condicion (==) en u8 ---
    ; --- Desplazamiento >> u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_107
SHIFT_LOOP_106:
    BCF     STATUS, 0, a
    RRCF    TMP0_0, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_106
SHIFT_END_107:
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   25
    MOVWF   ACC_0, a  ; literal 25
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_138
    BRA     COND_T_137
COND_NE_138:
    GOTO    COND_F_134
COND_T_137:
    ; --- Condicion (==) en u8 ---
    ; --- Desplazamiento << u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_118
SHIFT_LOOP_117:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_117
SHIFT_END_118:
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   112
    MOVWF   ACC_0, a  ; literal 112
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_140
    BRA     COND_T_139
COND_NE_140:
    GOTO    COND_F_134
COND_T_139:
    ; --- Condicion (==) en u8 ---
    ; --- Negacion (complemento a 2, 8 bits) ---
    MOVFF   V_b8, ACC_0
    COMF    ACC_0, F, a
    INCF    ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   249
    MOVWF   ACC_0, a  ; literal 249
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_142
    BRA     COND_T_141
COND_NE_142:
    GOTO    COND_F_134
COND_T_141:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_135
COND_F_134:
    CLRF    ACC_0, a
COND_FIN_135:
    MOVFF   ACC_0, V_ok
    ; [linea 30] a8 = 255
    ; --- a8 (u8) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_a8
    ; [linea 31] b8 = 129
    ; --- b8 (u8) = ... ---
    MOVLW   129
    MOVWF   ACC_0, a  ; literal 129
    MOVFF   ACC_0, V_b8
    ; [linea 32] ok = ok and ((a8 / b8) == 1) and ((a8 % b8) == 126)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_164
    GOTO    COND_F_162
COND_T_164:
    ; --- Condicion (==) en u8 ---
    ; --- Division entera u8 (restauradora) ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, DIV_D_0
    CLRF    DIV_R_0, a
    MOVLW   8
    MOVWF   DIV_CNT_0, a
DIV_LOOP_143:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    DIV_R_0, F, a
    BC      DIV_SUB_144
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    BNC     DIV_NEXT_145
DIV_SUB_144:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_145:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_143
    MOVFF   TMP0_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_166
    BRA     COND_T_165
COND_NE_166:
    GOTO    COND_F_162
COND_T_165:
    ; --- Condicion (==) en u8 ---
    ; --- Modulo u8 (restauradora) ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, DIV_D_0
    CLRF    DIV_R_0, a
    MOVLW   8
    MOVWF   DIV_CNT_0, a
DIV_LOOP_155:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    DIV_R_0, F, a
    BC      DIV_SUB_156
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    BNC     DIV_NEXT_157
DIV_SUB_156:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_157:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_155
    MOVFF   DIV_R_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   126
    MOVWF   ACC_0, a  ; literal 126
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_168
    BRA     COND_T_167
COND_NE_168:
    GOTO    COND_F_162
COND_T_167:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_163
COND_F_162:
    CLRF    ACC_0, a
COND_FIN_163:
    MOVFF   ACC_0, V_ok
    ; [linea 33] a8 = 3
    ; --- a8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_a8
    ; [linea 34] b8 = 20
    ; --- b8 (u8) = ... ---
    MOVLW   20
    MOVWF   ACC_0, a  ; literal 20
    MOVFF   ACC_0, V_b8
    ; [linea 35] ok = ok and ((a8 ** b8) == 3486784401)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_179
    GOTO    COND_F_177
COND_T_179:
    ; --- Condicion (==) en u32 ---
    ; --- Potencia u32 (cuadrado y multiplicacion, truncada a 32 bits) ---
    MOVFF   V_a8, ACC_0
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b8, ACC_0
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, POW_E_0
    MOVFF   ACC_1, POW_E_1
    MOVFF   ACC_2, POW_E_2
    MOVFF   ACC_3, POW_E_3
    MOVLW   1
    MOVWF   POW_R_0, a
    CLRF    POW_R_1, a
    CLRF    POW_R_2, a
    CLRF    POW_R_3, a
POW_LOOP_169:
    MOVF    POW_E_0, W, a
    IORWF   POW_E_1, W, a
    IORWF   POW_E_2, W, a
    IORWF   POW_E_3, W, a
    BNZ     POW_CONT_171
    GOTO    POW_END_172
POW_CONT_171:
    BTFSS   POW_E_0, 0, a
    BRA     POW_SKIP_170
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    CLRF    SCR_P_2, a
    CLRF    SCR_P_3, a
    MOVF    POW_R_0, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVLW   0
    ADDWFC  SCR_P_2, F, a
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_0, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_0, W, a
    MULWF   TMP0_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_0, W, a
    MULWF   TMP0_3, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    POW_R_1, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_1, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_1, W, a
    MULWF   TMP0_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    POW_R_2, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    POW_R_2, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    POW_R_3, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVFF   SCR_P_0, POW_R_0
    MOVFF   SCR_P_1, POW_R_1
    MOVFF   SCR_P_2, POW_R_2
    MOVFF   SCR_P_3, POW_R_3
POW_SKIP_170:
    BCF     STATUS, 0, a
    RRCF    POW_E_3, F, a
    RRCF    POW_E_2, F, a
    RRCF    POW_E_1, F, a
    RRCF    POW_E_0, F, a
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    CLRF    SCR_P_2, a
    CLRF    SCR_P_3, a
    MOVF    TMP0_0, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVLW   0
    ADDWFC  SCR_P_2, F, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   TMP0_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   TMP0_3, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   TMP0_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   TMP0_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_3, W, a
    MULWF   TMP0_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVFF   SCR_P_0, TMP0_0
    MOVFF   SCR_P_1, TMP0_1
    MOVFF   SCR_P_2, TMP0_2
    MOVFF   SCR_P_3, TMP0_3
    GOTO    POW_LOOP_169
POW_END_172:
    MOVFF   POW_R_0, ACC_0
    MOVFF   POW_R_1, ACC_1
    MOVFF   POW_R_2, ACC_2
    MOVFF   POW_R_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   145
    MOVWF   ACC_0, a  ; literal 3486784401
    MOVLW   27
    MOVWF   ACC_1, a
    MOVLW   212
    MOVWF   ACC_2, a
    MOVLW   207
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_181
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_181
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_181
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_181
    BRA     COND_T_180
COND_NE_181:
    GOTO    COND_F_177
COND_T_180:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_178
COND_F_177:
    CLRF    ACC_0, a
COND_FIN_178:
    MOVFF   ACC_0, V_ok
    ; [linea 36] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_184
    GOTO    NEXT_IF_183
COND_T_184:
    ; [linea 37] latb.0 = 1
    BSF     LATB, 0, a  ; LATB.0 = 1
NEXT_IF_183:
END_IF_182:
    ; [linea 40] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 41] a16 = 40000
    ; --- a16 (u16) = ... ---
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 40000
    MOVLW   156
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 42] b16 = 777
    ; --- b16 (u16) = ... ---
    MOVLW   9
    MOVWF   ACC_0, a  ; literal 777
    MOVLW   3
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 43] ok = ok and ((a16 + b16) == 40777) and ((a16 - b16) == 39223) and ((a16 * b16) == 31080000)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_211
    GOTO    COND_F_209
COND_T_211:
    ; --- Condicion (==) en u16 ---
    ; --- Suma u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   73
    MOVWF   ACC_0, a  ; literal 40777
    MOVLW   159
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_213
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_213
    BRA     COND_T_212
COND_NE_213:
    GOTO    COND_F_209
COND_T_212:
    ; --- Condicion (==) en u16 ---
    ; --- Resta u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   55
    MOVWF   ACC_0, a  ; literal 39223
    MOVLW   153
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_215
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_215
    BRA     COND_T_214
COND_NE_215:
    GOTO    COND_F_209
COND_T_214:
    ; --- Condicion (==) en u32 ---
    ; --- Multiplicacion -> u32 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    CLRF    SCR_P_2, a
    CLRF    SCR_P_3, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVLW   0
    ADDWFC  SCR_P_2, F, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_3, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_3, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVFF   SCR_P_0, ACC_0
    MOVFF   SCR_P_1, ACC_1
    MOVFF   SCR_P_2, ACC_2
    MOVFF   SCR_P_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 31080000
    MOVLW   62
    MOVWF   ACC_1, a
    MOVLW   218
    MOVWF   ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_217
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_217
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_217
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_217
    BRA     COND_T_216
COND_NE_217:
    GOTO    COND_F_209
COND_T_216:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_210
COND_F_209:
    CLRF    ACC_0, a
COND_FIN_210:
    MOVFF   ACC_0, V_ok
    ; [linea 44] ok = ok and ((a16 / b16) == 51) and ((a16 % b16) == 373) and ((a16 & 0x0FF0) == 3136)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_250
    GOTO    COND_F_248
COND_T_250:
    ; --- Condicion (==) en u16 ---
    ; --- Division entera u16 (restauradora) ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    MOVLW   16
    MOVWF   DIV_CNT_0, a
DIV_LOOP_218:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    BC      DIV_SUB_219
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    BNC     DIV_NEXT_220
DIV_SUB_219:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_220:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_218
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   51
    MOVWF   ACC_0, a  ; literal 51
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_252
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_252
    BRA     COND_T_251
COND_NE_252:
    GOTO    COND_F_248
COND_T_251:
    ; --- Condicion (==) en u16 ---
    ; --- Modulo u16 (restauradora) ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    MOVLW   16
    MOVWF   DIV_CNT_0, a
DIV_LOOP_230:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    BC      DIV_SUB_231
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    BNC     DIV_NEXT_232
DIV_SUB_231:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_232:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_230
    MOVFF   DIV_R_0, ACC_0
    MOVFF   DIV_R_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   117
    MOVWF   ACC_0, a  ; literal 373
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_254
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_254
    BRA     COND_T_253
COND_NE_254:
    GOTO    COND_F_248
COND_T_253:
    ; --- Condicion (==) en u16 ---
    ; --- AND u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   240
    MOVWF   ACC_0, a  ; literal 4080
    MOVLW   15
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    ANDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ANDWF   ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 3136
    MOVLW   12
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_256
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_256
    BRA     COND_T_255
COND_NE_256:
    GOTO    COND_F_248
COND_T_255:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_249
COND_F_248:
    CLRF    ACC_0, a
COND_FIN_249:
    MOVFF   ACC_0, V_ok
    ; [linea 45] ok = ok and ((a16 | b16) == 40777) and ((a16 ^ b16) == 40777) and ((~a16) == 25535)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_283
    GOTO    COND_F_281
COND_T_283:
    ; --- Condicion (==) en u16 ---
    ; --- OR u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    IORWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    IORWF   ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   73
    MOVWF   ACC_0, a  ; literal 40777
    MOVLW   159
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_285
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_285
    BRA     COND_T_284
COND_NE_285:
    GOTO    COND_F_281
COND_T_284:
    ; --- Condicion (==) en u16 ---
    ; --- XOR u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   73
    MOVWF   ACC_0, a  ; literal 40777
    MOVLW   159
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_287
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_287
    BRA     COND_T_286
COND_NE_287:
    GOTO    COND_F_281
COND_T_286:
    ; --- Condicion (==) en u16 ---
    ; --- Complemento a 1 (~) ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    COMF    ACC_0, F, a
    COMF    ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   191
    MOVWF   ACC_0, a  ; literal 25535
    MOVLW   99
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_289
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_289
    BRA     COND_T_288
COND_NE_289:
    GOTO    COND_F_281
COND_T_288:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_282
COND_F_281:
    CLRF    ACC_0, a
COND_FIN_282:
    MOVFF   ACC_0, V_ok
    ; [linea 46] ok = ok and ((a16 >> 4) == 2500) and ((b16 << 5) == 24864) and ((-b16) == 64759)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_320
    GOTO    COND_F_318
COND_T_320:
    ; --- Condicion (==) en u16 ---
    ; --- Desplazamiento >> u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    CLRF    ACC_1, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_291
SHIFT_LOOP_290:
    BCF     STATUS, 0, a
    RRCF    TMP0_1, F, a
    RRCF    TMP0_0, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_290
SHIFT_END_291:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   196
    MOVWF   ACC_0, a  ; literal 2500
    MOVLW   9
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_322
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_322
    BRA     COND_T_321
COND_NE_322:
    GOTO    COND_F_318
COND_T_321:
    ; --- Condicion (==) en u16 ---
    ; --- Desplazamiento << u16 ---
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    CLRF    ACC_1, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_302
SHIFT_LOOP_301:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_301
SHIFT_END_302:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   32
    MOVWF   ACC_0, a  ; literal 24864
    MOVLW   97
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_324
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_324
    BRA     COND_T_323
COND_NE_324:
    GOTO    COND_F_318
COND_T_323:
    ; --- Condicion (==) en u16 ---
    ; --- Negacion (complemento a 2, 16 bits) ---
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    COMF    ACC_0, F, a
    COMF    ACC_1, F, a
    INCF    ACC_0, F, a
    MOVLW   0
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   247
    MOVWF   ACC_0, a  ; literal 64759
    MOVLW   252
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_326
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_326
    BRA     COND_T_325
COND_NE_326:
    GOTO    COND_F_318
COND_T_325:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_319
COND_F_318:
    CLRF    ACC_0, a
COND_FIN_319:
    MOVFF   ACC_0, V_ok
    ; [linea 47] a16 = 0x12FF
    ; --- a16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 4863
    MOVLW   18
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 48] b16 = 1
    ; --- b16 (u16) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_b16_0
    CLRF    V_b16_1, a
    ; [linea 49] ok = ok and ((a16 + b16) == 4864) and ((a16 - b16) == 4862)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_342
    GOTO    COND_F_340
COND_T_342:
    ; --- Condicion (==) en u16 ---
    ; --- Suma u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    CLRF    ACC_0, a  ; literal 4864
    MOVLW   19
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_344
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_344
    BRA     COND_T_343
COND_NE_344:
    GOTO    COND_F_340
COND_T_343:
    ; --- Condicion (==) en u16 ---
    ; --- Resta u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   254
    MOVWF   ACC_0, a  ; literal 4862
    MOVLW   18
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_346
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_346
    BRA     COND_T_345
COND_NE_346:
    GOTO    COND_F_340
COND_T_345:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_341
COND_F_340:
    CLRF    ACC_0, a
COND_FIN_341:
    MOVFF   ACC_0, V_ok
    ; [linea 50] a16 = 0x1300
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 4864
    MOVLW   19
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 51] ok = ok and ((a16 - b16) == 4863)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_353
    GOTO    COND_F_351
COND_T_353:
    ; --- Condicion (==) en u16 ---
    ; --- Resta u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 4863
    MOVLW   18
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_355
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_355
    BRA     COND_T_354
COND_NE_355:
    GOTO    COND_F_351
COND_T_354:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_352
COND_F_351:
    CLRF    ACC_0, a
COND_FIN_352:
    MOVFF   ACC_0, V_ok
    ; [linea 52] a16 = 0xFFFF
    ; --- a16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 65535
    MOVLW   255
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 53] b16 = 0x8001
    ; --- b16 (u16) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 32769
    MOVLW   128
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 54] ok = ok and ((a16 / b16) == 1) and ((a16 % b16) == 32766)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_377
    GOTO    COND_F_375
COND_T_377:
    ; --- Condicion (==) en u16 ---
    ; --- Division entera u16 (restauradora) ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    MOVLW   16
    MOVWF   DIV_CNT_0, a
DIV_LOOP_356:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    BC      DIV_SUB_357
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    BNC     DIV_NEXT_358
DIV_SUB_357:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_358:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_356
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_379
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_379
    BRA     COND_T_378
COND_NE_379:
    GOTO    COND_F_375
COND_T_378:
    ; --- Condicion (==) en u16 ---
    ; --- Modulo u16 (restauradora) ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    MOVLW   16
    MOVWF   DIV_CNT_0, a
DIV_LOOP_368:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    BC      DIV_SUB_369
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    BNC     DIV_NEXT_370
DIV_SUB_369:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_370:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_368
    MOVFF   DIV_R_0, ACC_0
    MOVFF   DIV_R_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   254
    MOVWF   ACC_0, a  ; literal 32766
    MOVLW   127
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_381
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_381
    BRA     COND_T_380
COND_NE_381:
    GOTO    COND_F_375
COND_T_380:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_376
COND_F_375:
    CLRF    ACC_0, a
COND_FIN_376:
    MOVFF   ACC_0, V_ok
    ; [linea 55] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_384
    GOTO    NEXT_IF_383
COND_T_384:
    ; [linea 56] latb.1 = 1
    BSF     LATB, 1, a  ; LATB.1 = 1
NEXT_IF_383:
END_IF_382:
    ; [linea 59] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 60] a32 = 3000000000
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 3000000000
    MOVLW   94
    MOVWF   ACC_1, a
    MOVLW   208
    MOVWF   ACC_2, a
    MOVLW   178
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 61] b32 = 77777
    ; --- b32 (u32) = ... ---
    MOVLW   209
    MOVWF   ACC_0, a  ; literal 77777
    MOVLW   47
    MOVWF   ACC_1, a
    MOVLW   1
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 62] ok = ok and ((a32 + b32) == 3000077777) and ((a32 - b32) == 2999922223) and ((a32 / b32) == 38571)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_414
    GOTO    COND_F_412
COND_T_414:
    ; --- Condicion (==) en u32 ---
    ; --- Suma u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVF    TMP0_2, W, a
    ADDWFC  ACC_2, F, a
    MOVF    TMP0_3, W, a
    ADDWFC  ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   209
    MOVWF   ACC_0, a  ; literal 3000077777
    MOVLW   141
    MOVWF   ACC_1, a
    MOVLW   209
    MOVWF   ACC_2, a
    MOVLW   178
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_416
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_416
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_416
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_416
    BRA     COND_T_415
COND_NE_416:
    GOTO    COND_F_412
COND_T_415:
    ; --- Condicion (==) en u32 ---
    ; --- Resta u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, F, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   47
    MOVWF   ACC_0, a  ; literal 2999922223
    MOVLW   46
    MOVWF   ACC_1, a
    MOVLW   207
    MOVWF   ACC_2, a
    MOVLW   178
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_418
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_418
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_418
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_418
    BRA     COND_T_417
COND_NE_418:
    GOTO    COND_F_412
COND_T_417:
    ; --- Condicion (==) en u32 ---
    ; --- Division entera u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_405:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_406
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_407
DIV_SUB_406:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_407:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_405
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   171
    MOVWF   ACC_0, a  ; literal 38571
    MOVLW   150
    MOVWF   ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_420
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_420
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_420
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_420
    BRA     COND_T_419
COND_NE_420:
    GOTO    COND_F_412
COND_T_419:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_413
COND_F_412:
    CLRF    ACC_0, a
COND_FIN_413:
    MOVFF   ACC_0, V_ok
    ; [linea 63] ok = ok and ((a32 % b32) == 63333) and ((a32 & 0xF0F0F0F0) == 2966441984) and ((a32 | 0x0F0F0F0F) == 3219087119)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_450
    GOTO    COND_F_448
COND_T_450:
    ; --- Condicion (==) en u32 ---
    ; --- Modulo u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_421:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_422
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_423
DIV_SUB_422:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_423:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_421
    MOVFF   DIV_R_0, ACC_0
    MOVFF   DIV_R_1, ACC_1
    MOVFF   DIV_R_2, ACC_2
    MOVFF   DIV_R_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   101
    MOVWF   ACC_0, a  ; literal 63333
    MOVLW   247
    MOVWF   ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_452
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_452
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_452
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_452
    BRA     COND_T_451
COND_NE_452:
    GOTO    COND_F_448
COND_T_451:
    ; --- Condicion (==) en u32 ---
    ; --- AND u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   240
    MOVWF   ACC_0, a  ; literal 4042322160
    MOVLW   240
    MOVWF   ACC_1, a
    MOVLW   240
    MOVWF   ACC_2, a
    MOVLW   240
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    ANDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ANDWF   ACC_1, F, a
    MOVF    TMP0_2, W, a
    ANDWF   ACC_2, F, a
    MOVF    TMP0_3, W, a
    ANDWF   ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    CLRF    ACC_0, a  ; literal 2966441984
    MOVLW   80
    MOVWF   ACC_1, a
    MOVLW   208
    MOVWF   ACC_2, a
    MOVLW   176
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_454
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_454
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_454
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_454
    BRA     COND_T_453
COND_NE_454:
    GOTO    COND_F_448
COND_T_453:
    ; --- Condicion (==) en u32 ---
    ; --- OR u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   15
    MOVWF   ACC_0, a  ; literal 252645135
    MOVLW   15
    MOVWF   ACC_1, a
    MOVLW   15
    MOVWF   ACC_2, a
    MOVLW   15
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    IORWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    IORWF   ACC_1, F, a
    MOVF    TMP0_2, W, a
    IORWF   ACC_2, F, a
    MOVF    TMP0_3, W, a
    IORWF   ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   15
    MOVWF   ACC_0, a  ; literal 3219087119
    MOVLW   95
    MOVWF   ACC_1, a
    MOVLW   223
    MOVWF   ACC_2, a
    MOVLW   191
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_456
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_456
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_456
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_456
    BRA     COND_T_455
COND_NE_456:
    GOTO    COND_F_448
COND_T_455:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_449
COND_F_448:
    CLRF    ACC_0, a
COND_FIN_449:
    MOVFF   ACC_0, V_ok
    ; [linea 64] ok = ok and ((a32 ^ 0xFFFF0000) == 1294949888) and ((~a32) == 1294967295) and ((a32 >> 7) == 23437500)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_485
    GOTO    COND_F_483
COND_T_485:
    ; --- Condicion (==) en u32 ---
    ; --- XOR u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    CLRF    ACC_0, a  ; literal 4294901760
    CLRF    ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    MOVLW   255
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, F, a
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, F, a
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    CLRF    ACC_0, a  ; literal 1294949888
    MOVLW   94
    MOVWF   ACC_1, a
    MOVLW   47
    MOVWF   ACC_2, a
    MOVLW   77
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_487
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_487
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_487
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_487
    BRA     COND_T_486
COND_NE_487:
    GOTO    COND_F_483
COND_T_486:
    ; --- Condicion (==) en u32 ---
    ; --- Complemento a 1 (~) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    COMF    ACC_0, F, a
    COMF    ACC_1, F, a
    COMF    ACC_2, F, a
    COMF    ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 1294967295
    MOVLW   161
    MOVWF   ACC_1, a
    MOVLW   47
    MOVWF   ACC_2, a
    MOVLW   77
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_489
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_489
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_489
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_489
    BRA     COND_T_488
COND_NE_489:
    GOTO    COND_F_483
COND_T_488:
    ; --- Condicion (==) en u32 ---
    ; --- Desplazamiento >> u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_478
SHIFT_LOOP_477:
    BCF     STATUS, 0, a
    RRCF    TMP0_3, F, a
    RRCF    TMP0_2, F, a
    RRCF    TMP0_1, F, a
    RRCF    TMP0_0, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_477
SHIFT_END_478:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   188
    MOVWF   ACC_0, a  ; literal 23437500
    MOVLW   160
    MOVWF   ACC_1, a
    MOVLW   101
    MOVWF   ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_491
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_491
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_491
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_491
    BRA     COND_T_490
COND_NE_491:
    GOTO    COND_F_483
COND_T_490:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_484
COND_F_483:
    CLRF    ACC_0, a
COND_FIN_484:
    MOVFF   ACC_0, V_ok
    ; [linea 65] ok = ok and ((b32 << 12) == 318574592) and ((-b32) == 4294889519) and ((a32 >> 31) == 1)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_522
    GOTO    COND_F_520
COND_T_522:
    ; --- Condicion (==) en u32 ---
    ; --- Desplazamiento << u32 ---
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   12
    MOVWF   ACC_0, a  ; literal 12
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_493
SHIFT_LOOP_492:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_492
SHIFT_END_493:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    CLRF    ACC_0, a  ; literal 318574592
    MOVLW   16
    MOVWF   ACC_1, a
    MOVLW   253
    MOVWF   ACC_2, a
    MOVLW   18
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_524
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_524
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_524
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_524
    BRA     COND_T_523
COND_NE_524:
    GOTO    COND_F_520
COND_T_523:
    ; --- Condicion (==) en u32 ---
    ; --- Negacion (complemento a 2, 32 bits) ---
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    COMF    ACC_0, F, a
    COMF    ACC_1, F, a
    COMF    ACC_2, F, a
    COMF    ACC_3, F, a
    INCF    ACC_0, F, a
    MOVLW   0
    ADDWFC  ACC_1, F, a
    ADDWFC  ACC_2, F, a
    ADDWFC  ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   47
    MOVWF   ACC_0, a  ; literal 4294889519
    MOVLW   208
    MOVWF   ACC_1, a
    MOVLW   254
    MOVWF   ACC_2, a
    MOVLW   255
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_526
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_526
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_526
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_526
    BRA     COND_T_525
COND_NE_526:
    GOTO    COND_F_520
COND_T_525:
    ; --- Condicion (==) en u32 ---
    ; --- Desplazamiento >> u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   31
    MOVWF   ACC_0, a  ; literal 31
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    ACC_0, W, a
    BZ      SHIFT_END_515
SHIFT_LOOP_514:
    BCF     STATUS, 0, a
    RRCF    TMP0_3, F, a
    RRCF    TMP0_2, F, a
    RRCF    TMP0_1, F, a
    RRCF    TMP0_0, F, a
    DECFSZ  ACC_0, F, a
    BRA     SHIFT_LOOP_514
SHIFT_END_515:
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_528
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_528
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_528
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_528
    BRA     COND_T_527
COND_NE_528:
    GOTO    COND_F_520
COND_T_527:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_521
COND_F_520:
    CLRF    ACC_0, a
COND_FIN_521:
    MOVFF   ACC_0, V_ok
    ; [linea 66] a32 = 0x00FFFFFF
    ; --- a32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 16777215
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 67] b32 = 1
    ; --- b32 (u32) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_b32_0
    CLRF    V_b32_1, a
    CLRF    V_b32_2, a
    CLRF    V_b32_3, a
    ; [linea 68] ok = ok and ((a32 + b32) == 16777216)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_535
    GOTO    COND_F_533
COND_T_535:
    ; --- Condicion (==) en u32 ---
    ; --- Suma u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVF    TMP0_2, W, a
    ADDWFC  ACC_2, F, a
    MOVF    TMP0_3, W, a
    ADDWFC  ACC_3, F, a
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    CLRF    ACC_0, a  ; literal 16777216
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_537
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_537
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_537
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_537
    BRA     COND_T_536
COND_NE_537:
    GOTO    COND_F_533
COND_T_536:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_534
COND_F_533:
    CLRF    ACC_0, a
COND_FIN_534:
    MOVFF   ACC_0, V_ok
    ; [linea 69] a32 = 0x01000000
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 16777216
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 70] ok = ok and ((a32 - b32) == 16777215)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_544
    GOTO    COND_F_542
COND_T_544:
    ; --- Condicion (==) en u32 ---
    ; --- Resta u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, F, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 16777215
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_546
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_546
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_546
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_546
    BRA     COND_T_545
COND_NE_546:
    GOTO    COND_F_542
COND_T_545:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_543
COND_F_542:
    CLRF    ACC_0, a
COND_FIN_543:
    MOVFF   ACC_0, V_ok
    ; [linea 71] a32 = 123456
    ; --- a32 (u32) = ... ---
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 123456
    MOVLW   226
    MOVWF   ACC_1, a
    MOVLW   1
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 72] b32 = 7777
    ; --- b32 (u32) = ... ---
    MOVLW   97
    MOVWF   ACC_0, a  ; literal 7777
    MOVLW   30
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    CLRF    V_b32_2, a
    CLRF    V_b32_3, a
    ; [linea 73] ok = ok and ((a32 * b32) == 960117312)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_553
    GOTO    COND_F_551
COND_T_553:
    ; --- Condicion (==) en u32 ---
    ; --- Multiplicacion -> u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    CLRF    SCR_P_2, a
    CLRF    SCR_P_3, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVLW   0
    ADDWFC  SCR_P_2, F, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_3, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_3, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVFF   SCR_P_0, ACC_0
    MOVFF   SCR_P_1, ACC_1
    MOVFF   SCR_P_2, ACC_2
    MOVFF   SCR_P_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 960117312
    MOVLW   58
    MOVWF   ACC_1, a
    MOVLW   58
    MOVWF   ACC_2, a
    MOVLW   57
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_555
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_555
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_555
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_555
    BRA     COND_T_554
COND_NE_555:
    GOTO    COND_F_551
COND_T_554:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_552
COND_F_551:
    CLRF    ACC_0, a
COND_FIN_552:
    MOVFF   ACC_0, V_ok
    ; [linea 74] a32 = 0x10001
    ; --- a32 (u32) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 65537
    CLRF    ACC_1, a
    MOVLW   1
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 75] b32 = 0x10001
    ; --- b32 (u32) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 65537
    CLRF    ACC_1, a
    MOVLW   1
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 76] ok = ok and ((a32 * b32) == 131073)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_562
    GOTO    COND_F_560
COND_T_562:
    ; --- Condicion (==) en u32 ---
    ; --- Multiplicacion -> u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    CLRF    SCR_P_0, a
    CLRF    SCR_P_1, a
    CLRF    SCR_P_2, a
    CLRF    SCR_P_3, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_0, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_1, F, a
    MOVLW   0
    ADDWFC  SCR_P_2, F, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_0, W, a
    MULWF   ACC_3, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_1, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_2, F, a
    MOVLW   0
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_1, W, a
    MULWF   ACC_2, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_2, F, a
    MOVF    PRODH, W, a
    ADDWFC  SCR_P_3, F, a
    MOVF    TMP0_2, W, a
    MULWF   ACC_1, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVF    TMP0_3, W, a
    MULWF   ACC_0, a
    MOVF    PRODL, W, a
    ADDWF   SCR_P_3, F, a
    MOVFF   SCR_P_0, ACC_0
    MOVFF   SCR_P_1, ACC_1
    MOVFF   SCR_P_2, ACC_2
    MOVFF   SCR_P_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 131073
    CLRF    ACC_1, a
    MOVLW   2
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_564
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_564
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_564
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_564
    BRA     COND_T_563
COND_NE_564:
    GOTO    COND_F_560
COND_T_563:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_561
COND_F_560:
    CLRF    ACC_0, a
COND_FIN_561:
    MOVFF   ACC_0, V_ok
    ; [linea 77] a32 = 0xFFFFFFFF
    ; --- a32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 4294967295
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    MOVLW   255
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 78] b32 = 0x80000001
    ; --- b32 (u32) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 2147483649
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   128
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 79] ok = ok and ((a32 / b32) == 1) and ((a32 % b32) == 2147483646)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_586
    GOTO    COND_F_584
COND_T_586:
    ; --- Condicion (==) en u32 ---
    ; --- Division entera u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_565:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_566
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_567
DIV_SUB_566:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_567:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_565
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_588
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_588
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_588
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_588
    BRA     COND_T_587
COND_NE_588:
    GOTO    COND_F_584
COND_T_587:
    ; --- Condicion (==) en u32 ---
    ; --- Modulo u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_577:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_578
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_579
DIV_SUB_578:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_579:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_577
    MOVFF   DIV_R_0, ACC_0
    MOVFF   DIV_R_1, ACC_1
    MOVFF   DIV_R_2, ACC_2
    MOVFF   DIV_R_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   254
    MOVWF   ACC_0, a  ; literal 2147483646
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    MOVLW   127
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_590
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_590
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_590
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_590
    BRA     COND_T_589
COND_NE_590:
    GOTO    COND_F_584
COND_T_589:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_585
COND_F_584:
    CLRF    ACC_0, a
COND_FIN_585:
    MOVFF   ACC_0, V_ok
    ; [linea 80] a32 = 1000000
    ; --- a32 (u32) = ... ---
    MOVLW   64
    MOVWF   ACC_0, a  ; literal 1000000
    MOVLW   66
    MOVWF   ACC_1, a
    MOVLW   15
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 81] b32 = 7
    ; --- b32 (u32) = ... ---
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVFF   ACC_0, V_b32_0
    CLRF    V_b32_1, a
    CLRF    V_b32_2, a
    CLRF    V_b32_3, a
    ; [linea 82] ok = ok and ((a32 / b32) == 142857) and ((a32 % b32) == 1)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_612
    GOTO    COND_F_610
COND_T_612:
    ; --- Condicion (==) en u32 ---
    ; --- Division entera u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_591:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_592
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_593
DIV_SUB_592:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_593:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_591
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   9
    MOVWF   ACC_0, a  ; literal 142857
    MOVLW   46
    MOVWF   ACC_1, a
    MOVLW   2
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_614
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_614
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_614
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_614
    BRA     COND_T_613
COND_NE_614:
    GOTO    COND_F_610
COND_T_613:
    ; --- Condicion (==) en u32 ---
    ; --- Modulo u32 (restauradora) ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVFF   ACC_0, DIV_D_0
    MOVFF   ACC_1, DIV_D_1
    MOVFF   ACC_2, DIV_D_2
    MOVFF   ACC_3, DIV_D_3
    CLRF    DIV_R_0, a
    CLRF    DIV_R_1, a
    CLRF    DIV_R_2, a
    CLRF    DIV_R_3, a
    MOVLW   32
    MOVWF   DIV_CNT_0, a
DIV_LOOP_603:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    TMP0_1, F, a
    RLCF    TMP0_2, F, a
    RLCF    TMP0_3, F, a
    RLCF    DIV_R_0, F, a
    RLCF    DIV_R_1, F, a
    RLCF    DIV_R_2, F, a
    RLCF    DIV_R_3, F, a
    BC      DIV_SUB_604
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, W, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, W, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, W, a
    BNC     DIV_NEXT_605
DIV_SUB_604:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    MOVF    DIV_D_1, W, a
    SUBWFB  DIV_R_1, F, a
    MOVF    DIV_D_2, W, a
    SUBWFB  DIV_R_2, F, a
    MOVF    DIV_D_3, W, a
    SUBWFB  DIV_R_3, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_605:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_603
    MOVFF   DIV_R_0, ACC_0
    MOVFF   DIV_R_1, ACC_1
    MOVFF   DIV_R_2, ACC_2
    MOVFF   DIV_R_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_616
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_616
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_616
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_616
    BRA     COND_T_615
COND_NE_616:
    GOTO    COND_F_610
COND_T_615:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_611
COND_F_610:
    CLRF    ACC_0, a
COND_FIN_611:
    MOVFF   ACC_0, V_ok
    ; [linea 83] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_619
    GOTO    NEXT_IF_618
COND_T_619:
    ; [linea 84] latb.2 = 1
    BSF     LATB, 2, a  ; LATB.2 = 1
NEXT_IF_618:
END_IF_617:
    ; [linea 87] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 88] a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 89] b8 = 0
    ; --- b8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b8
    ; [linea 90] ok = ok and (a8 == b8) and (not (a8 != b8)) and (not (a8 < b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_655
    GOTO    COND_F_653
COND_T_655:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_657
    BRA     COND_T_656
COND_NE_657:
    GOTO    COND_F_653
COND_T_656:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_659
    GOTO    NOT_T_658
COND_T_659:
    GOTO    COND_F_653
NOT_T_658:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_662
    GOTO    NOT_T_661
COND_T_662:
    GOTO    COND_F_653
NOT_T_661:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_654
COND_F_653:
    CLRF    ACC_0, a
COND_FIN_654:
    MOVFF   ACC_0, V_ok
    ; [linea 91] ok = ok and (not (a8 > b8)) and (a8 <= b8) and (a8 >= b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_689
    GOTO    COND_F_687
COND_T_689:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_691
    GOTO    NOT_T_690
COND_T_691:
    GOTO    COND_F_687
NOT_T_690:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_692
    GOTO    COND_F_687
COND_T_692:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_693
    GOTO    COND_F_687
COND_T_693:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_688
COND_F_687:
    CLRF    ACC_0, a
COND_FIN_688:
    MOVFF   ACC_0, V_ok
    ; [linea 92] a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 93] b8 = 255
    ; --- b8 (u8) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_b8
    ; [linea 94] ok = ok and (not (a8 == b8)) and (a8 != b8) and (a8 < b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_726
    GOTO    COND_F_724
COND_T_726:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_729
    BRA     COND_T_728
COND_NE_729:
    GOTO    NOT_T_727
COND_T_728:
    GOTO    COND_F_724
NOT_T_727:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_730
    GOTO    COND_F_724
COND_T_730:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_732
    GOTO    COND_F_724
COND_T_732:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_725
COND_F_724:
    CLRF    ACC_0, a
COND_FIN_725:
    MOVFF   ACC_0, V_ok
    ; [linea 95] ok = ok and (not (a8 > b8)) and (a8 <= b8) and (not (a8 >= b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_763
    GOTO    COND_F_761
COND_T_763:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_765
    GOTO    NOT_T_764
COND_T_765:
    GOTO    COND_F_761
NOT_T_764:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_766
    GOTO    COND_F_761
COND_T_766:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_768
    GOTO    NOT_T_767
COND_T_768:
    GOTO    COND_F_761
NOT_T_767:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_762
COND_F_761:
    CLRF    ACC_0, a
COND_FIN_762:
    MOVFF   ACC_0, V_ok
    ; [linea 96] a8 = 255
    ; --- a8 (u8) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_a8
    ; [linea 97] b8 = 0
    ; --- b8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b8
    ; [linea 98] ok = ok and (not (a8 == b8)) and (a8 != b8) and (not (a8 < b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_805
    GOTO    COND_F_803
COND_T_805:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_808
    BRA     COND_T_807
COND_NE_808:
    GOTO    NOT_T_806
COND_T_807:
    GOTO    COND_F_803
NOT_T_806:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_809
    GOTO    COND_F_803
COND_T_809:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_812
    GOTO    NOT_T_811
COND_T_812:
    GOTO    COND_F_803
NOT_T_811:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_804
COND_F_803:
    CLRF    ACC_0, a
COND_FIN_804:
    MOVFF   ACC_0, V_ok
    ; [linea 99] ok = ok and (a8 > b8) and (not (a8 <= b8)) and (a8 >= b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_838
    GOTO    COND_F_836
COND_T_838:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_839
    GOTO    COND_F_836
COND_T_839:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_841
    GOTO    NOT_T_840
COND_T_841:
    GOTO    COND_F_836
NOT_T_840:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_842
    GOTO    COND_F_836
COND_T_842:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_837
COND_F_836:
    CLRF    ACC_0, a
COND_FIN_837:
    MOVFF   ACC_0, V_ok
    ; [linea 100] a8 = 127
    ; --- a8 (u8) = ... ---
    MOVLW   127
    MOVWF   ACC_0, a  ; literal 127
    MOVFF   ACC_0, V_a8
    ; [linea 101] b8 = 128
    ; --- b8 (u8) = ... ---
    MOVLW   128
    MOVWF   ACC_0, a  ; literal 128
    MOVFF   ACC_0, V_b8
    ; [linea 102] ok = ok and (not (a8 == b8)) and (a8 != b8) and (a8 < b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_875
    GOTO    COND_F_873
COND_T_875:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_878
    BRA     COND_T_877
COND_NE_878:
    GOTO    NOT_T_876
COND_T_877:
    GOTO    COND_F_873
NOT_T_876:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_879
    GOTO    COND_F_873
COND_T_879:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_881
    GOTO    COND_F_873
COND_T_881:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_874
COND_F_873:
    CLRF    ACC_0, a
COND_FIN_874:
    MOVFF   ACC_0, V_ok
    ; [linea 103] ok = ok and (not (a8 > b8)) and (a8 <= b8) and (not (a8 >= b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_912
    GOTO    COND_F_910
COND_T_912:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_914
    GOTO    NOT_T_913
COND_T_914:
    GOTO    COND_F_910
NOT_T_913:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_915
    GOTO    COND_F_910
COND_T_915:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_917
    GOTO    NOT_T_916
COND_T_917:
    GOTO    COND_F_910
NOT_T_916:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_911
COND_F_910:
    CLRF    ACC_0, a
COND_FIN_911:
    MOVFF   ACC_0, V_ok
    ; [linea 104] a8 = 128
    ; --- a8 (u8) = ... ---
    MOVLW   128
    MOVWF   ACC_0, a  ; literal 128
    MOVFF   ACC_0, V_a8
    ; [linea 105] b8 = 127
    ; --- b8 (u8) = ... ---
    MOVLW   127
    MOVWF   ACC_0, a  ; literal 127
    MOVFF   ACC_0, V_b8
    ; [linea 106] ok = ok and (not (a8 == b8)) and (a8 != b8) and (not (a8 < b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_954
    GOTO    COND_F_952
COND_T_954:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_957
    BRA     COND_T_956
COND_NE_957:
    GOTO    NOT_T_955
COND_T_956:
    GOTO    COND_F_952
NOT_T_955:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_958
    GOTO    COND_F_952
COND_T_958:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_961
    GOTO    NOT_T_960
COND_T_961:
    GOTO    COND_F_952
NOT_T_960:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_953
COND_F_952:
    CLRF    ACC_0, a
COND_FIN_953:
    MOVFF   ACC_0, V_ok
    ; [linea 107] ok = ok and (a8 > b8) and (not (a8 <= b8)) and (a8 >= b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_987
    GOTO    COND_F_985
COND_T_987:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_988
    GOTO    COND_F_985
COND_T_988:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_990
    GOTO    NOT_T_989
COND_T_990:
    GOTO    COND_F_985
NOT_T_989:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_991
    GOTO    COND_F_985
COND_T_991:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_986
COND_F_985:
    CLRF    ACC_0, a
COND_FIN_986:
    MOVFF   ACC_0, V_ok
    ; [linea 108] a8 = 5
    ; --- a8 (u8) = ... ---
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVFF   ACC_0, V_a8
    ; [linea 109] b8 = 5
    ; --- b8 (u8) = ... ---
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVFF   ACC_0, V_b8
    ; [linea 110] ok = ok and (a8 == b8) and (not (a8 != b8)) and (not (a8 < b8))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1027
    GOTO    COND_F_1025
COND_T_1027:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1029
    BRA     COND_T_1028
COND_NE_1029:
    GOTO    COND_F_1025
COND_T_1028:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1031
    GOTO    NOT_T_1030
COND_T_1031:
    GOTO    COND_F_1025
NOT_T_1030:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_1034
    GOTO    NOT_T_1033
COND_T_1034:
    GOTO    COND_F_1025
NOT_T_1033:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1026
COND_F_1025:
    CLRF    ACC_0, a
COND_FIN_1026:
    MOVFF   ACC_0, V_ok
    ; [linea 111] ok = ok and (not (a8 > b8)) and (a8 <= b8) and (a8 >= b8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1061
    GOTO    COND_F_1059
COND_T_1061:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_1063
    GOTO    NOT_T_1062
COND_T_1063:
    GOTO    COND_F_1059
NOT_T_1062:
    ; --- Condicion (<=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BC      COND_T_1064
    GOTO    COND_F_1059
COND_T_1064:
    ; --- Condicion (>=) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BC      COND_T_1065
    GOTO    COND_F_1059
COND_T_1065:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1060
COND_F_1059:
    CLRF    ACC_0, a
COND_FIN_1060:
    MOVFF   ACC_0, V_ok
    ; [linea 112] a16 = 255
    ; --- a16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_a16_0
    CLRF    V_a16_1, a
    ; [linea 113] b16 = 256
    ; --- b16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 256
    MOVLW   1
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 114] ok = ok and (not (a16 == b16)) and (a16 != b16) and (a16 < b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1098
    GOTO    COND_F_1096
COND_T_1098:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1101
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1101
    BRA     COND_T_1100
COND_NE_1101:
    GOTO    NOT_T_1099
COND_T_1100:
    GOTO    COND_F_1096
NOT_T_1099:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1102
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1102
    GOTO    COND_F_1096
COND_T_1102:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1104
    GOTO    COND_F_1096
COND_T_1104:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1097
COND_F_1096:
    CLRF    ACC_0, a
COND_FIN_1097:
    MOVFF   ACC_0, V_ok
    ; [linea 115] ok = ok and (not (a16 > b16)) and (a16 <= b16) and (not (a16 >= b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1135
    GOTO    COND_F_1133
COND_T_1135:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1137
    GOTO    NOT_T_1136
COND_T_1137:
    GOTO    COND_F_1133
NOT_T_1136:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1138
    GOTO    COND_F_1133
COND_T_1138:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1140
    GOTO    NOT_T_1139
COND_T_1140:
    GOTO    COND_F_1133
NOT_T_1139:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1134
COND_F_1133:
    CLRF    ACC_0, a
COND_FIN_1134:
    MOVFF   ACC_0, V_ok
    ; [linea 116] a16 = 256
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 256
    MOVLW   1
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 117] b16 = 255
    ; --- b16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_b16_0
    CLRF    V_b16_1, a
    ; [linea 118] ok = ok and (not (a16 == b16)) and (a16 != b16) and (not (a16 < b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1177
    GOTO    COND_F_1175
COND_T_1177:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1180
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1180
    BRA     COND_T_1179
COND_NE_1180:
    GOTO    NOT_T_1178
COND_T_1179:
    GOTO    COND_F_1175
NOT_T_1178:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1181
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1181
    GOTO    COND_F_1175
COND_T_1181:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1184
    GOTO    NOT_T_1183
COND_T_1184:
    GOTO    COND_F_1175
NOT_T_1183:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1176
COND_F_1175:
    CLRF    ACC_0, a
COND_FIN_1176:
    MOVFF   ACC_0, V_ok
    ; [linea 119] ok = ok and (a16 > b16) and (not (a16 <= b16)) and (a16 >= b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1210
    GOTO    COND_F_1208
COND_T_1210:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1211
    GOTO    COND_F_1208
COND_T_1211:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1213
    GOTO    NOT_T_1212
COND_T_1213:
    GOTO    COND_F_1208
NOT_T_1212:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1214
    GOTO    COND_F_1208
COND_T_1214:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1209
COND_F_1208:
    CLRF    ACC_0, a
COND_FIN_1209:
    MOVFF   ACC_0, V_ok
    ; [linea 120] a16 = 4660
    ; --- a16 (u16) = ... ---
    MOVLW   52
    MOVWF   ACC_0, a  ; literal 4660
    MOVLW   18
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 121] b16 = 4660
    ; --- b16 (u16) = ... ---
    MOVLW   52
    MOVWF   ACC_0, a  ; literal 4660
    MOVLW   18
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 122] ok = ok and (a16 == b16) and (not (a16 != b16)) and (not (a16 < b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1250
    GOTO    COND_F_1248
COND_T_1250:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1252
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1252
    BRA     COND_T_1251
COND_NE_1252:
    GOTO    COND_F_1248
COND_T_1251:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1254
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1254
    GOTO    NOT_T_1253
COND_T_1254:
    GOTO    COND_F_1248
NOT_T_1253:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1257
    GOTO    NOT_T_1256
COND_T_1257:
    GOTO    COND_F_1248
NOT_T_1256:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1249
COND_F_1248:
    CLRF    ACC_0, a
COND_FIN_1249:
    MOVFF   ACC_0, V_ok
    ; [linea 123] ok = ok and (not (a16 > b16)) and (a16 <= b16) and (a16 >= b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1284
    GOTO    COND_F_1282
COND_T_1284:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1286
    GOTO    NOT_T_1285
COND_T_1286:
    GOTO    COND_F_1282
NOT_T_1285:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1287
    GOTO    COND_F_1282
COND_T_1287:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1288
    GOTO    COND_F_1282
COND_T_1288:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1283
COND_F_1282:
    CLRF    ACC_0, a
COND_FIN_1283:
    MOVFF   ACC_0, V_ok
    ; [linea 124] a16 = 4660
    ; --- a16 (u16) = ... ---
    MOVLW   52
    MOVWF   ACC_0, a  ; literal 4660
    MOVLW   18
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 125] b16 = 4661
    ; --- b16 (u16) = ... ---
    MOVLW   53
    MOVWF   ACC_0, a  ; literal 4661
    MOVLW   18
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 126] ok = ok and (not (a16 == b16)) and (a16 != b16) and (a16 < b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1321
    GOTO    COND_F_1319
COND_T_1321:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1324
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1324
    BRA     COND_T_1323
COND_NE_1324:
    GOTO    NOT_T_1322
COND_T_1323:
    GOTO    COND_F_1319
NOT_T_1322:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1325
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1325
    GOTO    COND_F_1319
COND_T_1325:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1327
    GOTO    COND_F_1319
COND_T_1327:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1320
COND_F_1319:
    CLRF    ACC_0, a
COND_FIN_1320:
    MOVFF   ACC_0, V_ok
    ; [linea 127] ok = ok and (not (a16 > b16)) and (a16 <= b16) and (not (a16 >= b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1358
    GOTO    COND_F_1356
COND_T_1358:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1360
    GOTO    NOT_T_1359
COND_T_1360:
    GOTO    COND_F_1356
NOT_T_1359:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1361
    GOTO    COND_F_1356
COND_T_1361:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1363
    GOTO    NOT_T_1362
COND_T_1363:
    GOTO    COND_F_1356
NOT_T_1362:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1357
COND_F_1356:
    CLRF    ACC_0, a
COND_FIN_1357:
    MOVFF   ACC_0, V_ok
    ; [linea 128] a16 = 65280
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 65280
    MOVLW   255
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 129] b16 = 255
    ; --- b16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_b16_0
    CLRF    V_b16_1, a
    ; [linea 130] ok = ok and (not (a16 == b16)) and (a16 != b16) and (not (a16 < b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1400
    GOTO    COND_F_1398
COND_T_1400:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1403
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1403
    BRA     COND_T_1402
COND_NE_1403:
    GOTO    NOT_T_1401
COND_T_1402:
    GOTO    COND_F_1398
NOT_T_1401:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1404
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1404
    GOTO    COND_F_1398
COND_T_1404:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1407
    GOTO    NOT_T_1406
COND_T_1407:
    GOTO    COND_F_1398
NOT_T_1406:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1399
COND_F_1398:
    CLRF    ACC_0, a
COND_FIN_1399:
    MOVFF   ACC_0, V_ok
    ; [linea 131] ok = ok and (a16 > b16) and (not (a16 <= b16)) and (a16 >= b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1433
    GOTO    COND_F_1431
COND_T_1433:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1434
    GOTO    COND_F_1431
COND_T_1434:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1436
    GOTO    NOT_T_1435
COND_T_1436:
    GOTO    COND_F_1431
NOT_T_1435:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1437
    GOTO    COND_F_1431
COND_T_1437:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1432
COND_F_1431:
    CLRF    ACC_0, a
COND_FIN_1432:
    MOVFF   ACC_0, V_ok
    ; [linea 132] a16 = 32768
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 32768
    MOVLW   128
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 133] b16 = 32767
    ; --- b16 (u16) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 32767
    MOVLW   127
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_b16_0
    MOVFF   ACC_1, V_b16_1
    ; [linea 134] ok = ok and (not (a16 == b16)) and (a16 != b16) and (not (a16 < b16))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1474
    GOTO    COND_F_1472
COND_T_1474:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1477
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1477
    BRA     COND_T_1476
COND_NE_1477:
    GOTO    NOT_T_1475
COND_T_1476:
    GOTO    COND_F_1472
NOT_T_1475:
    ; --- Condicion (!=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1478
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1478
    GOTO    COND_F_1472
COND_T_1478:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_1481
    GOTO    NOT_T_1480
COND_T_1481:
    GOTO    COND_F_1472
NOT_T_1480:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1473
COND_F_1472:
    CLRF    ACC_0, a
COND_FIN_1473:
    MOVFF   ACC_0, V_ok
    ; [linea 135] ok = ok and (a16 > b16) and (not (a16 <= b16)) and (a16 >= b16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1507
    GOTO    COND_F_1505
COND_T_1507:
    ; --- Condicion (>) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BNC     COND_T_1508
    GOTO    COND_F_1505
COND_T_1508:
    ; --- Condicion (<=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    BC      COND_T_1510
    GOTO    NOT_T_1509
COND_T_1510:
    GOTO    COND_F_1505
NOT_T_1509:
    ; --- Condicion (>=) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BC      COND_T_1511
    GOTO    COND_F_1505
COND_T_1511:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1506
COND_F_1505:
    CLRF    ACC_0, a
COND_FIN_1506:
    MOVFF   ACC_0, V_ok
    ; [linea 136] a32 = 16777215
    ; --- a32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 16777215
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 137] b32 = 16777216
    ; --- b32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 16777216
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 138] ok = ok and (not (a32 == b32)) and (a32 != b32) and (a32 < b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1544
    GOTO    COND_F_1542
COND_T_1544:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1547
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1547
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1547
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1547
    BRA     COND_T_1546
COND_NE_1547:
    GOTO    NOT_T_1545
COND_T_1546:
    GOTO    COND_F_1542
NOT_T_1545:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1548
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1548
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1548
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1548
    GOTO    COND_F_1542
COND_T_1548:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1550
    GOTO    COND_F_1542
COND_T_1550:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1543
COND_F_1542:
    CLRF    ACC_0, a
COND_FIN_1543:
    MOVFF   ACC_0, V_ok
    ; [linea 139] ok = ok and (not (a32 > b32)) and (a32 <= b32) and (not (a32 >= b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1581
    GOTO    COND_F_1579
COND_T_1581:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1583
    GOTO    NOT_T_1582
COND_T_1583:
    GOTO    COND_F_1579
NOT_T_1582:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1584
    GOTO    COND_F_1579
COND_T_1584:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1586
    GOTO    NOT_T_1585
COND_T_1586:
    GOTO    COND_F_1579
NOT_T_1585:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1580
COND_F_1579:
    CLRF    ACC_0, a
COND_FIN_1580:
    MOVFF   ACC_0, V_ok
    ; [linea 140] a32 = 16777216
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 16777216
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 141] b32 = 16777215
    ; --- b32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 16777215
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 142] ok = ok and (not (a32 == b32)) and (a32 != b32) and (not (a32 < b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1623
    GOTO    COND_F_1621
COND_T_1623:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1626
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1626
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1626
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1626
    BRA     COND_T_1625
COND_NE_1626:
    GOTO    NOT_T_1624
COND_T_1625:
    GOTO    COND_F_1621
NOT_T_1624:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1627
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1627
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1627
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1627
    GOTO    COND_F_1621
COND_T_1627:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1630
    GOTO    NOT_T_1629
COND_T_1630:
    GOTO    COND_F_1621
NOT_T_1629:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1622
COND_F_1621:
    CLRF    ACC_0, a
COND_FIN_1622:
    MOVFF   ACC_0, V_ok
    ; [linea 143] ok = ok and (a32 > b32) and (not (a32 <= b32)) and (a32 >= b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1656
    GOTO    COND_F_1654
COND_T_1656:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1657
    GOTO    COND_F_1654
COND_T_1657:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1659
    GOTO    NOT_T_1658
COND_T_1659:
    GOTO    COND_F_1654
NOT_T_1658:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1660
    GOTO    COND_F_1654
COND_T_1660:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1655
COND_F_1654:
    CLRF    ACC_0, a
COND_FIN_1655:
    MOVFF   ACC_0, V_ok
    ; [linea 144] a32 = 3735928559
    ; --- a32 (u32) = ... ---
    MOVLW   239
    MOVWF   ACC_0, a  ; literal 3735928559
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 145] b32 = 3735928559
    ; --- b32 (u32) = ... ---
    MOVLW   239
    MOVWF   ACC_0, a  ; literal 3735928559
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 146] ok = ok and (a32 == b32) and (not (a32 != b32)) and (not (a32 < b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1696
    GOTO    COND_F_1694
COND_T_1696:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1698
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1698
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1698
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1698
    BRA     COND_T_1697
COND_NE_1698:
    GOTO    COND_F_1694
COND_T_1697:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1700
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1700
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1700
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1700
    GOTO    NOT_T_1699
COND_T_1700:
    GOTO    COND_F_1694
NOT_T_1699:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1703
    GOTO    NOT_T_1702
COND_T_1703:
    GOTO    COND_F_1694
NOT_T_1702:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1695
COND_F_1694:
    CLRF    ACC_0, a
COND_FIN_1695:
    MOVFF   ACC_0, V_ok
    ; [linea 147] ok = ok and (not (a32 > b32)) and (a32 <= b32) and (a32 >= b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1730
    GOTO    COND_F_1728
COND_T_1730:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1732
    GOTO    NOT_T_1731
COND_T_1732:
    GOTO    COND_F_1728
NOT_T_1731:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1733
    GOTO    COND_F_1728
COND_T_1733:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1734
    GOTO    COND_F_1728
COND_T_1734:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1729
COND_F_1728:
    CLRF    ACC_0, a
COND_FIN_1729:
    MOVFF   ACC_0, V_ok
    ; [linea 148] a32 = 3735928559
    ; --- a32 (u32) = ... ---
    MOVLW   239
    MOVWF   ACC_0, a  ; literal 3735928559
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 149] b32 = 3735928558
    ; --- b32 (u32) = ... ---
    MOVLW   238
    MOVWF   ACC_0, a  ; literal 3735928558
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 150] ok = ok and (not (a32 == b32)) and (a32 != b32) and (not (a32 < b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1771
    GOTO    COND_F_1769
COND_T_1771:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1774
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1774
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1774
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1774
    BRA     COND_T_1773
COND_NE_1774:
    GOTO    NOT_T_1772
COND_T_1773:
    GOTO    COND_F_1769
NOT_T_1772:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1775
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1775
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1775
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1775
    GOTO    COND_F_1769
COND_T_1775:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1778
    GOTO    NOT_T_1777
COND_T_1778:
    GOTO    COND_F_1769
NOT_T_1777:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1770
COND_F_1769:
    CLRF    ACC_0, a
COND_FIN_1770:
    MOVFF   ACC_0, V_ok
    ; [linea 151] ok = ok and (a32 > b32) and (not (a32 <= b32)) and (a32 >= b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1804
    GOTO    COND_F_1802
COND_T_1804:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1805
    GOTO    COND_F_1802
COND_T_1805:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1807
    GOTO    NOT_T_1806
COND_T_1807:
    GOTO    COND_F_1802
NOT_T_1806:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1808
    GOTO    COND_F_1802
COND_T_1808:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1803
COND_F_1802:
    CLRF    ACC_0, a
COND_FIN_1803:
    MOVFF   ACC_0, V_ok
    ; [linea 152] a32 = 2147483648
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 2147483648
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   128
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 153] b32 = 2147483647
    ; --- b32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 2147483647
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    MOVLW   127
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 154] ok = ok and (not (a32 == b32)) and (a32 != b32) and (not (a32 < b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1845
    GOTO    COND_F_1843
COND_T_1845:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1848
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1848
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1848
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1848
    BRA     COND_T_1847
COND_NE_1848:
    GOTO    NOT_T_1846
COND_T_1847:
    GOTO    COND_F_1843
NOT_T_1846:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1849
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1849
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1849
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1849
    GOTO    COND_F_1843
COND_T_1849:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1852
    GOTO    NOT_T_1851
COND_T_1852:
    GOTO    COND_F_1843
NOT_T_1851:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1844
COND_F_1843:
    CLRF    ACC_0, a
COND_FIN_1844:
    MOVFF   ACC_0, V_ok
    ; [linea 155] ok = ok and (a32 > b32) and (not (a32 <= b32)) and (a32 >= b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1878
    GOTO    COND_F_1876
COND_T_1878:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1879
    GOTO    COND_F_1876
COND_T_1879:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1881
    GOTO    NOT_T_1880
COND_T_1881:
    GOTO    COND_F_1876
NOT_T_1880:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1882
    GOTO    COND_F_1876
COND_T_1882:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1877
COND_F_1876:
    CLRF    ACC_0, a
COND_FIN_1877:
    MOVFF   ACC_0, V_ok
    ; [linea 156] a32 = 65535
    ; --- a32 (u32) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 65535
    MOVLW   255
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    CLRF    V_a32_2, a
    CLRF    V_a32_3, a
    ; [linea 157] b32 = 65536
    ; --- b32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 65536
    CLRF    ACC_1, a
    MOVLW   1
    MOVWF   ACC_2, a
    CLRF    ACC_3, a
    MOVFF   ACC_0, V_b32_0
    MOVFF   ACC_1, V_b32_1
    MOVFF   ACC_2, V_b32_2
    MOVFF   ACC_3, V_b32_3
    ; [linea 158] ok = ok and (not (a32 == b32)) and (a32 != b32) and (a32 < b32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1915
    GOTO    COND_F_1913
COND_T_1915:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_1918
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_1918
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_1918
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_1918
    BRA     COND_T_1917
COND_NE_1918:
    GOTO    NOT_T_1916
COND_T_1917:
    GOTO    COND_F_1913
NOT_T_1916:
    ; --- Condicion (!=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_1919
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_T_1919
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_T_1919
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_T_1919
    GOTO    COND_F_1913
COND_T_1919:
    ; --- Condicion (<) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BNC     COND_T_1921
    GOTO    COND_F_1913
COND_T_1921:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1914
COND_F_1913:
    CLRF    ACC_0, a
COND_FIN_1914:
    MOVFF   ACC_0, V_ok
    ; [linea 159] ok = ok and (not (a32 > b32)) and (a32 <= b32) and (not (a32 >= b32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1952
    GOTO    COND_F_1950
COND_T_1952:
    ; --- Condicion (>) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BNC     COND_T_1954
    GOTO    NOT_T_1953
COND_T_1954:
    GOTO    COND_F_1950
NOT_T_1953:
    ; --- Condicion (<=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    MOVF    TMP0_1, W, a
    SUBWFB  ACC_1, W, a
    MOVF    TMP0_2, W, a
    SUBWFB  ACC_2, W, a
    MOVF    TMP0_3, W, a
    SUBWFB  ACC_3, W, a
    BC      COND_T_1955
    GOTO    COND_F_1950
COND_T_1955:
    ; --- Condicion (>=) en u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVFF   V_b32_0, ACC_0
    MOVFF   V_b32_1, ACC_1
    MOVFF   V_b32_2, ACC_2
    MOVFF   V_b32_3, ACC_3
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, W, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, W, a
    BC      COND_T_1957
    GOTO    NOT_T_1956
COND_T_1957:
    GOTO    COND_F_1950
NOT_T_1956:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_1951
COND_F_1950:
    CLRF    ACC_0, a
COND_FIN_1951:
    MOVFF   ACC_0, V_ok
    ; [linea 160] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_1960
    GOTO    NEXT_IF_1959
COND_T_1960:
    ; [linea 161] latb.3 = 1
    BSF     LATB, 3, a  ; LATB.3 = 1
NEXT_IF_1959:
END_IF_1958:
    ; [linea 164] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 165] a8 = 1
    ; --- a8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_a8
    ; [linea 166] b8 = 2
    ; --- b8 (u8) = ... ---
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, V_b8
    ; [linea 167] c8 = 3
    ; --- c8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_c8
    ; [linea 168] ok = ok and (a8 < b8 and not (c8 == 1) or a8 == c8) and (not (not (a8 < b8 or b8 < c8) and c8 != 3)) and (a8 < b8 and (b8 < c8 or a8 == 0))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2092
    GOTO    COND_F_2090
COND_T_2092:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2095
    GOTO    OR_B_2093
COND_T_2095:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2098
    BRA     COND_T_2097
COND_NE_2098:
    GOTO    NOT_T_2096
COND_T_2097:
    GOTO    OR_B_2093
NOT_T_2096:
    BRA     OR_T_2094
OR_B_2093:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_c8, ACC_0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2100
    BRA     COND_T_2099
COND_NE_2100:
    GOTO    COND_F_2090
COND_T_2099:
OR_T_2094:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2105
    GOTO    OR_B_2103
COND_T_2105:
    BRA     OR_T_2104
OR_B_2103:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_c8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2106
    GOTO    NOT_T_2102
COND_T_2106:
OR_T_2104:
    GOTO    NOT_T_2101
NOT_T_2102:
    ; --- Condicion (!=) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_T_2107
    GOTO    NOT_T_2101
COND_T_2107:
    GOTO    COND_F_2090
NOT_T_2101:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2109
    GOTO    COND_F_2090
COND_T_2109:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_c8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2112
    GOTO    OR_B_2110
COND_T_2112:
    BRA     OR_T_2111
OR_B_2110:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2114
    BRA     COND_T_2113
COND_NE_2114:
    GOTO    COND_F_2090
COND_T_2113:
OR_T_2111:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2091
COND_F_2090:
    CLRF    ACC_0, a
COND_FIN_2091:
    MOVFF   ACC_0, V_ok
    ; [linea 169] ok = ok and (not (a8 > b8 or c8 < b8)) and (not (not a8)) and (a8 and b8 and c8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2173
    GOTO    COND_F_2171
COND_T_2173:
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_2177
    GOTO    OR_B_2175
COND_T_2177:
    BRA     OR_T_2176
OR_B_2175:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2178
    GOTO    NOT_T_2174
COND_T_2178:
OR_T_2176:
    GOTO    COND_F_2171
NOT_T_2174:
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2181
    GOTO    NOT_T_2180
COND_T_2181:
    GOTO    NOT_T_2179
NOT_T_2180:
    GOTO    COND_F_2171
NOT_T_2179:
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2182
    GOTO    COND_F_2171
COND_T_2182:
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2183
    GOTO    COND_F_2171
COND_T_2183:
    MOVFF   V_c8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2184
    GOTO    COND_F_2171
COND_T_2184:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2172
COND_F_2171:
    CLRF    ACC_0, a
COND_FIN_2172:
    MOVFF   ACC_0, V_ok
    ; [linea 170] ok = ok and (((a8 < b8) + (b8 < c8)) == 2) and (((a8 > b8) + (b8 > c8)) == 0) and (((a8 and b8) + (a8 and 0)) == 1)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2230
    GOTO    COND_F_2228
COND_T_2230:
    ; --- Condicion (==) en u8 ---
    ; --- Suma u8 ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2187
    GOTO    COND_F_2185
COND_T_2187:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2186
COND_F_2185:
    CLRF    ACC_0, a
COND_FIN_2186:
    MOVFF   ACC_0, TMP1_0
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_c8, ACC_0
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2190
    GOTO    COND_F_2188
COND_T_2190:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2189
COND_F_2188:
    CLRF    ACC_0, a
COND_FIN_2189:
    MOVF    TMP1_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2232
    BRA     COND_T_2231
COND_NE_2232:
    GOTO    COND_F_2228
COND_T_2231:
    ; --- Condicion (==) en u8 ---
    ; --- Suma u8 ---
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_b8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_2202
    GOTO    COND_F_2200
COND_T_2202:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2201
COND_F_2200:
    CLRF    ACC_0, a
COND_FIN_2201:
    MOVFF   ACC_0, TMP1_0
    ; --- Condicion (>) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_c8, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_2205
    GOTO    COND_F_2203
COND_T_2205:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2204
COND_F_2203:
    CLRF    ACC_0, a
COND_FIN_2204:
    MOVF    TMP1_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2234
    BRA     COND_T_2233
COND_NE_2234:
    GOTO    COND_F_2228
COND_T_2233:
    ; --- Condicion (==) en u8 ---
    ; --- Suma u8 ---
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2219
    GOTO    COND_F_2217
COND_T_2219:
    MOVFF   V_b8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2220
    GOTO    COND_F_2217
COND_T_2220:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2218
COND_F_2217:
    CLRF    ACC_0, a
COND_FIN_2218:
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2223
    GOTO    COND_F_2221
COND_T_2223:
    GOTO    COND_F_2221
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2222
COND_F_2221:
    CLRF    ACC_0, a
COND_FIN_2222:
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2236
    BRA     COND_T_2235
COND_NE_2236:
    GOTO    COND_F_2228
COND_T_2235:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2229
COND_F_2228:
    CLRF    ACC_0, a
COND_FIN_2229:
    MOVFF   ACC_0, V_ok
    ; [linea 171] ok = ok and ((not a8) == 0)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2247
    GOTO    COND_F_2245
COND_T_2247:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2240
    GOTO    NOT_T_2239
COND_T_2240:
    GOTO    COND_F_2237
NOT_T_2239:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2238
COND_F_2237:
    CLRF    ACC_0, a
COND_FIN_2238:
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2249
    BRA     COND_T_2248
COND_NE_2249:
    GOTO    COND_F_2245
COND_T_2248:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2246
COND_F_2245:
    CLRF    ACC_0, a
COND_FIN_2246:
    MOVFF   ACC_0, V_ok
    ; [linea 172] a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 173] ok = ok and (not (a8)) and (not a8)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2265
    GOTO    COND_F_2263
COND_T_2265:
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2267
    GOTO    NOT_T_2266
COND_T_2267:
    GOTO    COND_F_2263
NOT_T_2266:
    MOVFF   V_a8, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2269
    GOTO    NOT_T_2268
COND_T_2269:
    GOTO    COND_F_2263
NOT_T_2268:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2264
COND_F_2263:
    CLRF    ACC_0, a
COND_FIN_2264:
    MOVFF   ACC_0, V_ok
    ; [linea 174] a16 = 0x0100
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 256
    MOVLW   1
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 175] ok = ok and (a16)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2272
    GOTO    COND_F_2270
COND_T_2272:
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVF    ACC_0, W, a
    IORWF   ACC_1, W, a
    BNZ     COND_T_2273
    GOTO    COND_F_2270
COND_T_2273:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2271
COND_F_2270:
    CLRF    ACC_0, a
COND_FIN_2271:
    MOVFF   ACC_0, V_ok
    ; [linea 176] a32 = 0x01000000
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 16777216
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    MOVLW   1
    MOVWF   ACC_3, a
    MOVFF   ACC_0, V_a32_0
    MOVFF   ACC_1, V_a32_1
    MOVFF   ACC_2, V_a32_2
    MOVFF   ACC_3, V_a32_3
    ; [linea 177] ok = ok and (a32)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2276
    GOTO    COND_F_2274
COND_T_2276:
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVF    ACC_0, W, a
    IORWF   ACC_1, W, a
    IORWF   ACC_2, W, a
    IORWF   ACC_3, W, a
    BNZ     COND_T_2277
    GOTO    COND_F_2274
COND_T_2277:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2275
COND_F_2274:
    CLRF    ACC_0, a
COND_FIN_2275:
    MOVFF   ACC_0, V_ok
    ; [linea 178] a32 = 0
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a32_0
    CLRF    V_a32_1, a
    CLRF    V_a32_2, a
    CLRF    V_a32_3, a
    ; [linea 179] ok = ok and (not (a32))
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2284
    GOTO    COND_F_2282
COND_T_2284:
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVF    ACC_0, W, a
    IORWF   ACC_1, W, a
    IORWF   ACC_2, W, a
    IORWF   ACC_3, W, a
    BNZ     COND_T_2286
    GOTO    NOT_T_2285
COND_T_2286:
    GOTO    COND_F_2282
NOT_T_2285:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2283
COND_F_2282:
    CLRF    ACC_0, a
COND_FIN_2283:
    MOVFF   ACC_0, V_ok
    ; [linea 180] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2289
    GOTO    NEXT_IF_2288
COND_T_2289:
    ; [linea 181] latb.4 = 1
    BSF     LATB, 4, a  ; LATB.4 = 1
NEXT_IF_2288:
END_IF_2287:
    ; [linea 184] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 185] s = 0
    ; --- s (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_s_0
    CLRF    V_s_1, a
    ; [linea 186] for i in range(10):
    ; --- FOR i in range ---
    ; --- i (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_i
FOR_INICIO_2290:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   10
    MOVWF   ACC_0, a  ; literal 10
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2296
    GOTO    FOR_FIN_2292
COND_T_2296:
    ; [linea 187] if i == 3:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2304
    BRA     COND_T_2303
COND_NE_2304:
    GOTO    NEXT_IF_2302
COND_T_2303:
    ; [linea 188] continue
    GOTO    FOR_CONT_2291
NEXT_IF_2302:
END_IF_2301:
    ; [linea 189] if i == 7:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2312
    BRA     COND_T_2311
COND_NE_2312:
    GOTO    NEXT_IF_2310
COND_T_2311:
    ; [linea 190] break
    GOTO    FOR_FIN_2292
NEXT_IF_2310:
END_IF_2309:
    ; [linea 191] s = s + i
    ; --- s (u16) = ... ---
    ; --- Suma u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   V_i, ACC_0
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, V_s_0
    MOVFF   ACC_1, V_s_1
FOR_CONT_2291:
    INCF    V_i, F, a
    GOTO    FOR_INICIO_2290
FOR_FIN_2292:
    ; [linea 192] ok = ok and ((s) == 18) and ((i) == 7)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2328
    GOTO    COND_F_2326
COND_T_2328:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   18
    MOVWF   ACC_0, a  ; literal 18
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2330
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2330
    BRA     COND_T_2329
COND_NE_2330:
    GOTO    COND_F_2326
COND_T_2329:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   7
    MOVWF   ACC_0, a  ; literal 7
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2332
    BRA     COND_T_2331
COND_NE_2332:
    GOTO    COND_F_2326
COND_T_2331:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2327
COND_F_2326:
    CLRF    ACC_0, a
COND_FIN_2327:
    MOVFF   ACC_0, V_ok
    ; [linea 193] s = 0
    ; --- s (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_s_0
    CLRF    V_s_1, a
    ; [linea 194] for j in range(300):
    ; --- FOR j in range ---
    ; --- j (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_j_0
    CLRF    V_j_1, a
FOR_INICIO_2333:
    ; --- Condicion (<) en u16 ---
    MOVFF   V_j_0, ACC_0
    MOVFF   V_j_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 300
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, W, a
    BNC     COND_T_2339
    GOTO    FOR_FIN_2335
COND_T_2339:
    ; [linea 195] s = s + 1
    ; --- s (u16) = ... ---
    ; --- Suma u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, V_s_0
    MOVFF   ACC_1, V_s_1
FOR_CONT_2334:
    INCF    V_j_0, F, a
    MOVLW   0
    ADDWFC  V_j_1, F, a
    GOTO    FOR_INICIO_2333
FOR_FIN_2335:
    ; [linea 196] ok = ok and ((s) == 300) and ((j) == 300)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2355
    GOTO    COND_F_2353
COND_T_2355:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 300
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2357
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2357
    BRA     COND_T_2356
COND_NE_2357:
    GOTO    COND_F_2353
COND_T_2356:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_j_0, ACC_0
    MOVFF   V_j_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 300
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2359
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2359
    BRA     COND_T_2358
COND_NE_2359:
    GOTO    COND_F_2353
COND_T_2358:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2354
COND_F_2353:
    CLRF    ACC_0, a
COND_FIN_2354:
    MOVFF   ACC_0, V_ok
    ; [linea 197] a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 198] b8 = 0
    ; --- b8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_b8
    ; [linea 199] while a8 < 20:
WHILE_START_2374:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   20
    MOVWF   ACC_0, a  ; literal 20
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2376
    GOTO    WHILE_END_2375
COND_T_2376:
    ; --- Bloque WHILE ---
    ; [linea 200] a8 = a8 + 1
    ; --- a8 (u8) = ... ---
    ; --- Suma u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, V_a8
    ; [linea 201] if a8 % 2 == 0:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    ; --- Modulo u8 (restauradora) ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, DIV_D_0
    CLRF    DIV_R_0, a
    MOVLW   8
    MOVWF   DIV_CNT_0, a
DIV_LOOP_2363:
    BCF     STATUS, 0, a
    RLCF    TMP0_0, F, a
    RLCF    DIV_R_0, F, a
    BC      DIV_SUB_2364
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, W, a
    BNC     DIV_NEXT_2365
DIV_SUB_2364:
    MOVF    DIV_D_0, W, a
    SUBWF   DIV_R_0, F, a
    BSF     TMP0_0, 0, a
DIV_NEXT_2365:
    DECFSZ  DIV_CNT_0, F, a
    BRA     DIV_LOOP_2363
    MOVFF   DIV_R_0, ACC_0
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2373
    BRA     COND_T_2372
COND_NE_2373:
    GOTO    NEXT_IF_2371
COND_T_2372:
    ; [linea 202] continue
    GOTO    WHILE_START_2374
NEXT_IF_2371:
END_IF_2370:
    ; [linea 203] b8 = b8 + 1
    ; --- b8 (u8) = ... ---
    ; --- Suma u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, V_b8
    GOTO    WHILE_START_2374
WHILE_END_2375:
    ; [linea 204] ok = ok and ((a8) == 20) and ((b8) == 10)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2392
    GOTO    COND_F_2390
COND_T_2392:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   20
    MOVWF   ACC_0, a  ; literal 20
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2394
    BRA     COND_T_2393
COND_NE_2394:
    GOTO    COND_F_2390
COND_T_2393:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   10
    MOVWF   ACC_0, a  ; literal 10
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2396
    BRA     COND_T_2395
COND_NE_2396:
    GOTO    COND_F_2390
COND_T_2395:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2391
COND_F_2390:
    CLRF    ACC_0, a
COND_FIN_2391:
    MOVFF   ACC_0, V_ok
    ; [linea 205] a8 = 0
    ; --- a8 (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a8
    ; [linea 206] while True:
WHILE_START_2403:

    ; --- Bloque WHILE ---
    ; [linea 207] a8 = a8 + 3
    ; --- a8 (u8) = ... ---
    ; --- Suma u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, V_a8
    ; [linea 208] if a8 > 20:
    ; --- IF ---
    ; --- Condicion (>) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   20
    MOVWF   ACC_0, a  ; literal 20
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_2402
    GOTO    NEXT_IF_2401
COND_T_2402:
    ; [linea 209] break
    GOTO    WHILE_END_2404
NEXT_IF_2401:
END_IF_2400:
    GOTO    WHILE_START_2403
WHILE_END_2404:
    ; [linea 210] ok = ok and ((a8) == 21)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2411
    GOTO    COND_F_2409
COND_T_2411:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   21
    MOVWF   ACC_0, a  ; literal 21
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2413
    BRA     COND_T_2412
COND_NE_2413:
    GOTO    COND_F_2409
COND_T_2412:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2410
COND_F_2409:
    CLRF    ACC_0, a
COND_FIN_2410:
    MOVFF   ACC_0, V_ok
    ; [linea 211] s = 0
    ; --- s (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_s_0
    CLRF    V_s_1, a
    ; [linea 212] for i in range(4):
    ; --- FOR i in range ---
    ; --- i (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_i
FOR_INICIO_2414:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_i, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2420
    GOTO    FOR_FIN_2416
COND_T_2420:
    ; [linea 213] for k in range(4):
    ; --- FOR k in range ---
    ; --- k (u8) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_k
FOR_INICIO_2421:
    ; --- Condicion (<) en u8 ---
    MOVFF   V_k, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2427
    GOTO    FOR_FIN_2423
COND_T_2427:
    ; [linea 214] if k > i:
    ; --- IF ---
    ; --- Condicion (>) en u8 ---
    MOVFF   V_k, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVFF   V_i, ACC_0
    MOVF    TMP0_0, W, a
    SUBWF  ACC_0, W, a
    BNC     COND_T_2433
    GOTO    NEXT_IF_2432
COND_T_2433:
    ; [linea 215] break
    GOTO    FOR_FIN_2423
NEXT_IF_2432:
END_IF_2431:
    ; [linea 216] s = s + 1
    ; --- s (u16) = ... ---
    ; --- Suma u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVF    TMP0_1, W, a
    ADDWFC  ACC_1, F, a
    MOVFF   ACC_0, V_s_0
    MOVFF   ACC_1, V_s_1
FOR_CONT_2422:
    INCF    V_k, F, a
    GOTO    FOR_INICIO_2421
FOR_FIN_2423:
FOR_CONT_2415:
    INCF    V_i, F, a
    GOTO    FOR_INICIO_2414
FOR_FIN_2416:
    ; [linea 217] ok = ok and ((s) == 10)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2440
    GOTO    COND_F_2438
COND_T_2440:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_s_0, ACC_0
    MOVFF   V_s_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   10
    MOVWF   ACC_0, a  ; literal 10
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2442
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2442
    BRA     COND_T_2441
COND_NE_2442:
    GOTO    COND_F_2438
COND_T_2441:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2439
COND_F_2438:
    CLRF    ACC_0, a
COND_FIN_2439:
    MOVFF   ACC_0, V_ok
    ; [linea 218] b8 = 1
    ; --- b8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_b8
    ; [linea 219] if b8 < 2:
    ; --- IF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2455
    GOTO    NEXT_IF_2454
COND_T_2455:
    ; [linea 220] c8 = 1
    ; --- c8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2453
NEXT_IF_2454:
    ; --- ELIF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2457
    GOTO    NEXT_IF_2456
COND_T_2457:
    ; [linea 222] c8 = 2
    ; --- c8 (u8) = ... ---
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2453
NEXT_IF_2456:
    ; --- ELIF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2460
    BRA     COND_T_2459
COND_NE_2460:
    GOTO    ELSE_2458
COND_T_2459:
    ; [linea 224] c8 = 3
    ; --- c8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2453
ELSE_2458:
    ; --- ELSE ---
    ; [linea 226] c8 = 4
    ; --- c8 (u8) = ... ---
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVFF   ACC_0, V_c8
END_IF_2453:
    ; [linea 227] ok = ok and ((c8) == 1)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2467
    GOTO    COND_F_2465
COND_T_2467:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2469
    BRA     COND_T_2468
COND_NE_2469:
    GOTO    COND_F_2465
COND_T_2468:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2466
COND_F_2465:
    CLRF    ACC_0, a
COND_FIN_2466:
    MOVFF   ACC_0, V_ok
    ; [linea 228] b8 = 3
    ; --- b8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_b8
    ; [linea 229] if b8 < 2:
    ; --- IF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2482
    GOTO    NEXT_IF_2481
COND_T_2482:
    ; [linea 230] c8 = 1
    ; --- c8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2480
NEXT_IF_2481:
    ; --- ELIF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2484
    GOTO    NEXT_IF_2483
COND_T_2484:
    ; [linea 232] c8 = 2
    ; --- c8 (u8) = ... ---
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2480
NEXT_IF_2483:
    ; --- ELIF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2487
    BRA     COND_T_2486
COND_NE_2487:
    GOTO    ELSE_2485
COND_T_2486:
    ; [linea 234] c8 = 3
    ; --- c8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2480
ELSE_2485:
    ; --- ELSE ---
    ; [linea 236] c8 = 4
    ; --- c8 (u8) = ... ---
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVFF   ACC_0, V_c8
END_IF_2480:
    ; [linea 237] ok = ok and ((c8) == 2)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2494
    GOTO    COND_F_2492
COND_T_2494:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2496
    BRA     COND_T_2495
COND_NE_2496:
    GOTO    COND_F_2492
COND_T_2495:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2493
COND_F_2492:
    CLRF    ACC_0, a
COND_FIN_2493:
    MOVFF   ACC_0, V_ok
    ; [linea 238] b8 = 5
    ; --- b8 (u8) = ... ---
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVFF   ACC_0, V_b8
    ; [linea 239] if b8 < 2:
    ; --- IF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2509
    GOTO    NEXT_IF_2508
COND_T_2509:
    ; [linea 240] c8 = 1
    ; --- c8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2507
NEXT_IF_2508:
    ; --- ELIF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2511
    GOTO    NEXT_IF_2510
COND_T_2511:
    ; [linea 242] c8 = 2
    ; --- c8 (u8) = ... ---
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2507
NEXT_IF_2510:
    ; --- ELIF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2514
    BRA     COND_T_2513
COND_NE_2514:
    GOTO    ELSE_2512
COND_T_2513:
    ; [linea 244] c8 = 3
    ; --- c8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2507
ELSE_2512:
    ; --- ELSE ---
    ; [linea 246] c8 = 4
    ; --- c8 (u8) = ... ---
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVFF   ACC_0, V_c8
END_IF_2507:
    ; [linea 247] ok = ok and ((c8) == 3)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2521
    GOTO    COND_F_2519
COND_T_2521:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2523
    BRA     COND_T_2522
COND_NE_2523:
    GOTO    COND_F_2519
COND_T_2522:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2520
COND_F_2519:
    CLRF    ACC_0, a
COND_FIN_2520:
    MOVFF   ACC_0, V_ok
    ; [linea 248] b8 = 9
    ; --- b8 (u8) = ... ---
    MOVLW   9
    MOVWF   ACC_0, a  ; literal 9
    MOVFF   ACC_0, V_b8
    ; [linea 249] if b8 < 2:
    ; --- IF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2536
    GOTO    NEXT_IF_2535
COND_T_2536:
    ; [linea 250] c8 = 1
    ; --- c8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2534
NEXT_IF_2535:
    ; --- ELIF ---
    ; --- Condicion (<) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    ACC_0, W, a
    SUBWF  TMP0_0, W, a
    BNC     COND_T_2538
    GOTO    NEXT_IF_2537
COND_T_2538:
    ; [linea 252] c8 = 2
    ; --- c8 (u8) = ... ---
    MOVLW   2
    MOVWF   ACC_0, a  ; literal 2
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2534
NEXT_IF_2537:
    ; --- ELIF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   V_b8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   5
    MOVWF   ACC_0, a  ; literal 5
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2541
    BRA     COND_T_2540
COND_NE_2541:
    GOTO    ELSE_2539
COND_T_2540:
    ; [linea 254] c8 = 3
    ; --- c8 (u8) = ... ---
    MOVLW   3
    MOVWF   ACC_0, a  ; literal 3
    MOVFF   ACC_0, V_c8
    GOTO    END_IF_2534
ELSE_2539:
    ; --- ELSE ---
    ; [linea 256] c8 = 4
    ; --- c8 (u8) = ... ---
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVFF   ACC_0, V_c8
END_IF_2534:
    ; [linea 257] ok = ok and ((c8) == 4)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2548
    GOTO    COND_F_2546
COND_T_2548:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_c8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   4
    MOVWF   ACC_0, a  ; literal 4
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2550
    BRA     COND_T_2549
COND_NE_2550:
    GOTO    COND_F_2546
COND_T_2549:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2547
COND_F_2546:
    CLRF    ACC_0, a
COND_FIN_2547:
    MOVFF   ACC_0, V_ok
    ; [linea 258] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2553
    GOTO    NEXT_IF_2552
COND_T_2553:
    ; [linea 259] latb.5 = 1
    BSF     LATB, 5, a  ; LATB.5 = 1
NEXT_IF_2552:
END_IF_2551:
    ; [linea 262] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 263] a8 = 255
    ; --- a8 (u8) = ... ---
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVFF   ACC_0, V_a8
    ; [linea 264] a16 = 0
    ; --- a16 (u16) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a16_0
    CLRF    V_a16_1, a
    ; [linea 265] a32 = 0
    ; --- a32 (u32) = ... ---
    CLRF    ACC_0, a  ; literal 0
    MOVFF   ACC_0, V_a32_0
    CLRF    V_a32_1, a
    CLRF    V_a32_2, a
    CLRF    V_a32_3, a
    ; [linea 266] ok = ok and ((a8 + 1) == 0) and ((a16 - 1) == 65535) and ((a32 - 1) == 4294967295)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2580
    GOTO    COND_F_2578
COND_T_2580:
    ; --- Condicion (==) en u8 ---
    ; --- Suma u8 ---
    MOVFF   V_a8, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    CLRF    ACC_0, a  ; literal 0
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2582
    BRA     COND_T_2581
COND_NE_2582:
    GOTO    COND_F_2578
COND_T_2581:
    ; --- Condicion (==) en u16 ---
    ; --- Resta u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 65535
    MOVLW   255
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2584
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2584
    BRA     COND_T_2583
COND_NE_2584:
    GOTO    COND_F_2578
COND_T_2583:
    ; --- Condicion (==) en u32 ---
    ; --- Resta u32 ---
    MOVFF   V_a32_0, ACC_0
    MOVFF   V_a32_1, ACC_1
    MOVFF   V_a32_2, ACC_2
    MOVFF   V_a32_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    CLRF    ACC_1, a
    CLRF    ACC_2, a
    CLRF    ACC_3, a
    MOVF    ACC_0, W, a
    SUBWF   TMP0_0, F, a
    MOVF    ACC_1, W, a
    SUBWFB  TMP0_1, F, a
    MOVF    ACC_2, W, a
    SUBWFB  TMP0_2, F, a
    MOVF    ACC_3, W, a
    SUBWFB  TMP0_3, F, a
    MOVFF   TMP0_0, ACC_0
    MOVFF   TMP0_1, ACC_1
    MOVFF   TMP0_2, ACC_2
    MOVFF   TMP0_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 4294967295
    MOVLW   255
    MOVWF   ACC_1, a
    MOVLW   255
    MOVWF   ACC_2, a
    MOVLW   255
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2586
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2586
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_2586
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_2586
    BRA     COND_T_2585
COND_NE_2586:
    GOTO    COND_F_2578
COND_T_2585:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2579
COND_F_2578:
    CLRF    ACC_0, a
COND_FIN_2579:
    MOVFF   ACC_0, V_ok
    ; [linea 267] b8 = 1
    ; --- b8 (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_b8
    ; [linea 268] ok = ok and ((-b8) == 255)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2593
    GOTO    COND_F_2591
COND_T_2593:
    ; --- Condicion (==) en u8 ---
    ; --- Negacion (complemento a 2, 8 bits) ---
    MOVFF   V_b8, ACC_0
    COMF    ACC_0, F, a
    INCF    ACC_0, F, a
    MOVFF   ACC_0, TMP0_0
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2595
    BRA     COND_T_2594
COND_NE_2595:
    GOTO    COND_F_2591
COND_T_2594:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2592
COND_F_2591:
    CLRF    ACC_0, a
COND_FIN_2592:
    MOVFF   ACC_0, V_ok
    ; [linea 269] a16 = 200 + 100
    ; --- a16 (u16) = ... ---
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 300
    MOVLW   1
    MOVWF   ACC_1, a
    MOVFF   ACC_0, V_a16_0
    MOVFF   ACC_1, V_a16_1
    ; [linea 271] b16 = 200 + 100
    ; --- b16 (u16) = ... ---
    ; --- Suma u8 ---
    MOVLW   200
    MOVWF   ACC_0, a  ; literal 200
    MOVFF   ACC_0, TMP0_0
    MOVLW   100
    MOVWF   ACC_0, a  ; literal 100
    MOVF    TMP0_0, W, a
    ADDWF   ACC_0, F, a
    MOVFF   ACC_0, V_b16_0
    CLRF    V_b16_1, a
    ; [linea 273] ok = ok and ((a16) == 300) and ((b16) == 44)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2611
    GOTO    COND_F_2609
COND_T_2611:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_a16_0, ACC_0
    MOVFF   V_a16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 300
    MOVLW   1
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2613
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2613
    BRA     COND_T_2612
COND_NE_2613:
    GOTO    COND_F_2609
COND_T_2612:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_b16_0, ACC_0
    MOVFF   V_b16_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   44
    MOVWF   ACC_0, a  ; literal 44
    CLRF    ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2615
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2615
    BRA     COND_T_2614
COND_NE_2615:
    GOTO    COND_F_2609
COND_T_2614:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2610
COND_F_2609:
    CLRF    ACC_0, a
COND_FIN_2610:
    MOVFF   ACC_0, V_ok
    ; [linea 274] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2618
    GOTO    NEXT_IF_2617
COND_T_2618:
    ; [linea 275] latb.6 = 1
    BSF     LATB, 6, a  ; LATB.6 = 1
NEXT_IF_2617:
END_IF_2616:
    ; [linea 278] ok = 1
    ; --- ok (u8) = ... ---
    MOVLW   1
    MOVWF   ACC_0, a  ; literal 1
    MOVFF   ACC_0, V_ok
    ; [linea 279] ok = ok and ((s1) == 165) and ((s2) == 23205) and ((s3) == 3735928559)
    ; --- ok (u8) = ... ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2645
    GOTO    COND_F_2643
COND_T_2645:
    ; --- Condicion (==) en u8 ---
    MOVFF   V_s1, ACC_0
    MOVFF   ACC_0, TMP0_0
    MOVLW   165
    MOVWF   ACC_0, a  ; literal 165
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2647
    BRA     COND_T_2646
COND_NE_2647:
    GOTO    COND_F_2643
COND_T_2646:
    ; --- Condicion (==) en u16 ---
    MOVFF   V_s2_0, ACC_0
    MOVFF   V_s2_1, ACC_1
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVLW   165
    MOVWF   ACC_0, a  ; literal 23205
    MOVLW   90
    MOVWF   ACC_1, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2649
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2649
    BRA     COND_T_2648
COND_NE_2649:
    GOTO    COND_F_2643
COND_T_2648:
    ; --- Condicion (==) en u32 ---
    MOVFF   V_s3_0, ACC_0
    MOVFF   V_s3_1, ACC_1
    MOVFF   V_s3_2, ACC_2
    MOVFF   V_s3_3, ACC_3
    MOVFF   ACC_0, TMP0_0
    MOVFF   ACC_1, TMP0_1
    MOVFF   ACC_2, TMP0_2
    MOVFF   ACC_3, TMP0_3
    MOVLW   239
    MOVWF   ACC_0, a  ; literal 3735928559
    MOVLW   190
    MOVWF   ACC_1, a
    MOVLW   173
    MOVWF   ACC_2, a
    MOVLW   222
    MOVWF   ACC_3, a
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2651
    MOVF    TMP0_1, W, a
    XORWF   ACC_1, W, a
    BNZ     COND_NE_2651
    MOVF    TMP0_2, W, a
    XORWF   ACC_2, W, a
    BNZ     COND_NE_2651
    MOVF    TMP0_3, W, a
    XORWF   ACC_3, W, a
    BNZ     COND_NE_2651
    BRA     COND_T_2650
COND_NE_2651:
    GOTO    COND_F_2643
COND_T_2650:
    MOVLW   1
    MOVWF   ACC_0, a
    BRA     COND_FIN_2644
COND_F_2643:
    CLRF    ACC_0, a
COND_FIN_2644:
    MOVFF   ACC_0, V_ok
    ; [linea 280] if ok:
    ; --- IF ---
    MOVFF   V_ok, ACC_0
    MOVF    ACC_0, W, a
    BNZ     COND_T_2654
    GOTO    NEXT_IF_2653
COND_T_2654:
    ; [linea 281] latb.7 = 1
    BSF     LATB, 7, a  ; LATB.7 = 1
NEXT_IF_2653:
END_IF_2652:
    ; [linea 283] if latb == 0xFF:
    ; --- IF ---
    ; --- Condicion (==) en u8 ---
    MOVFF   LATB, ACC_0        ; ACC = LATB
    MOVFF   ACC_0, TMP0_0
    MOVLW   255
    MOVWF   ACC_0, a  ; literal 255
    MOVF    TMP0_0, W, a
    XORWF   ACC_0, W, a
    BNZ     COND_NE_2662
    BRA     COND_T_2661
COND_NE_2662:
    GOTO    NEXT_IF_2660
COND_T_2661:
    ; [linea 284] latc.1 = 1
    BSF     LATC, 1, a  ; LATC.1 = 1
NEXT_IF_2660:
END_IF_2659:
    ; [linea 285] while True:
WHILE_START_2675:

    ; --- Bloque WHILE ---
    ; [linea 286] latc.0 = 1
    BSF     LATC, 0, a  ; LATC.0 = 1
    ; [linea 287] delay(250, ms)
    ; --- Retardo (250 ms = 500000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   2
    MOVWF   DELAY_CNT3, a
DELAY_L3_2665:
    MOVLW   0
    MOVWF   DELAY_CNT2, a
DELAY_L2_2664:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_2663:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2663
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_2664
    DECFSZ  DELAY_CNT3, F, a
    BRA     DELAY_L3_2665
    MOVLW   135
    MOVWF   DELAY_CNT2, a
DELAY_L2_2667:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_2666:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2666
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_2667
    MOVLW   168
    MOVWF   DELAY_CNT1, a
DELAY_L1_2668:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2668
    NOP
    ; [linea 288] latc.0 = 0
    BCF     LATC, 0, a  ; LATC.0 = 0
    ; [linea 289] delay(250, ms)
    ; --- Retardo (250 ms = 500000 ciclos de instruccion @ 8.0 MHz) ---
    MOVLW   2
    MOVWF   DELAY_CNT3, a
DELAY_L3_2671:
    MOVLW   0
    MOVWF   DELAY_CNT2, a
DELAY_L2_2670:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_2669:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2669
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_2670
    DECFSZ  DELAY_CNT3, F, a
    BRA     DELAY_L3_2671
    MOVLW   135
    MOVWF   DELAY_CNT2, a
DELAY_L2_2673:
    MOVLW   0
    MOVWF   DELAY_CNT1, a
DELAY_L1_2672:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2672
    DECFSZ  DELAY_CNT2, F, a
    BRA     DELAY_L2_2673
    MOVLW   168
    MOVWF   DELAY_CNT1, a
DELAY_L1_2674:
    DECFSZ  DELAY_CNT1, F, a
    BRA     DELAY_L1_2674
    NOP
    GOTO    WHILE_START_2675
WHILE_END_2676:

BUCLE_FINAL:
    BRA     BUCLE_FINAL

    END
