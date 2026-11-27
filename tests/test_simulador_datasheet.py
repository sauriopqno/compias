"""
Comprueba el simulador (compias.sim_pic18) contra los ejemplos 'Before / After Instruction' y las tablas de ciclos del
datasheet PIC18F2455/2550/4455/4550 (DS39632E, seccion 26: Instruction Set). Cada caso cita la pagina del datasheet.
"""
import re

import pytest

from compias import compilar
from compias.sim_pic18 import simular
from programas import PROGRAMAS

PLANTILLA = """    PSECT udata_acs,class=COMRAM,space=1,noexec
REG:        DS 1
CNT:        DS 1
OUT:        DS 1
    PSECT code_main,class=CODE,delta=1,reloc=2
_main:
{codigo}
BUCLE_FINAL:
    BRA     BUCLE_FINAL
"""


def correr(codigo, ram=None, w=0, c=0, z=0):
    asm = PLANTILLA.format(codigo="\n".join("    " + l for l in codigo.strip().splitlines()))
    r, ciclos, W, C, Z = simular(asm, ram_inicial=ram or {}, w=w, c=c, z=z, devolver_estado=True)
    return r, ciclos - 1, W, C, Z          # se descuenta el BRA final (1 ciclo)


# (nombre, codigo, ram, w, c, z, esperado)
RESULTADOS = [
    ("ADDWF REG,0,0 (p.320)", "ADDWF REG, W, a", {"REG": 0xC2}, 0x17, 0, 0, {"W": 0xD9, "REG": 0xC2}),
    ("ADDWFC REG,0,1 (p.320)", "ADDWFC REG, W, a", {"REG": 0x02}, 0x4D, 1, 0, {"W": 0x50, "REG": 0x02, "C": 0}),
    ("ADDWFC acarreo de salida", "ADDWFC REG, F, a", {"REG": 0xFF}, 0x00, 1, 0, {"REG": 0x00, "C": 1, "Z": 1}),
    ("ANDWF REG,0,0", "ANDWF REG, W, a", {"REG": 0xC2}, 0x17, 0, 0, {"W": 0x02, "REG": 0xC2}),
    ("IORWF RESULT,0,1", "IORWF REG, W, a", {"REG": 0x13}, 0x91, 0, 0, {"W": 0x93, "REG": 0x13}),
    ("XORWF REG,1,0", "XORWF REG, F, a", {"REG": 0xAF}, 0xB5, 0, 0, {"REG": 0x1A, "W": 0xB5}),
    ("COMF REG,0,0", "COMF REG, W, a", {"REG": 0x13}, 0, 0, 0, {"W": 0xEC, "REG": 0x13}),
    ("CLRF FLAG_REG", "CLRF REG, a", {"REG": 0x5A}, 0, 0, 0, {"REG": 0x00, "Z": 1}),
    ("MOVF REG,0,0", "MOVF REG, W, a", {"REG": 0x22}, 0xFF, 0, 0, {"W": 0x22, "REG": 0x22}),
    ("MOVF afecta Z", "MOVF REG, W, a", {"REG": 0x00}, 0x55, 0, 0, {"W": 0x00, "Z": 1}),
    ("MOVFF REG1,REG2 (p.338)", "MOVFF REG, OUT", {"REG": 0x33, "OUT": 0x11}, 0, 0, 0, {"REG": 0x33, "OUT": 0x33}),
    ("MOVLW no cambia flags", "MOVLW 0", None, 0, 1, 0, {"W": 0, "C": 1, "Z": 0}),
    ("MOVWF no cambia flags", "MOVWF REG, a", None, 0, 1, 0, {"REG": 0, "C": 1, "Z": 0}),
    ("MULWF REG,1 (p.340)", "MULWF REG, a", {"REG": 0xB5}, 0xC4, 0, 0, {"PRODH": 0x8A, "PRODL": 0x94, "W": 0xC4, "REG": 0xB5}),
    ("INCF CNT,1,0 (p.334)", "INCF CNT, F, a", {"CNT": 0xFF}, 0, 0, 0, {"CNT": 0x00, "Z": 1, "C": 1}),
    ("INCF sin acarreo", "INCF CNT, F, a", {"CNT": 0x01}, 0, 1, 0, {"CNT": 0x02, "Z": 0, "C": 0}),
    ("RLCF REG,0,0 (p.347)", "RLCF REG, W, a", {"REG": 0b11100110}, 0, 0, 0, {"W": 0b11001100, "REG": 0b11100110, "C": 1}),
    ("RLCF mete el acarreo por abajo", "RLCF REG, W, a", {"REG": 0b1}, 0, 1, 0, {"W": 0b11, "C": 0}),
    ("RRCF REG,0,0 (p.349)", "RRCF REG, W, a", {"REG": 0b11100110}, 0, 0, 0, {"W": 0b01110011, "REG": 0b11100110, "C": 0}),
    ("RRCF mete el acarreo por arriba", "RRCF REG, W, a", {"REG": 0b1}, 0, 1, 0, {"W": 0b10000000, "C": 1}),
    ("SUBWF ej.1 REG,1,0 (p.349)", "SUBWF REG, F, a", {"REG": 3}, 2, 0, 0, {"REG": 1, "W": 2, "C": 1, "Z": 0}),
    ("SUBWF ej.2 REG,0,0", "SUBWF REG, W, a", {"REG": 2}, 2, 0, 0, {"REG": 2, "W": 0, "C": 1, "Z": 1}),
    ("SUBWF ej.3 REG,1,0", "SUBWF REG, F, a", {"REG": 1}, 2, 0, 0, {"REG": 0xFF, "W": 2, "C": 0, "Z": 0}),
    ("SUBWFB ej.1 REG,1,0 (p.350)", "SUBWFB REG, F, a", {"REG": 0x19}, 0x0D, 1, 0, {"REG": 0x0C, "W": 0x0D, "C": 1, "Z": 0}),
    ("SUBWFB ej.2 REG,0,0", "SUBWFB REG, W, a", {"REG": 0x1B}, 0x1A, 0, 0, {"REG": 0x1B, "W": 0x00, "C": 1, "Z": 1}),
    ("SUBWFB ej.3 REG,1,0", "SUBWFB REG, F, a", {"REG": 0x03}, 0x0E, 1, 0, {"REG": 0xF5, "W": 0x0E, "C": 0, "Z": 0}),
    ("BCF STATUS,0 borra C", "BCF STATUS, 0, a", None, 0, 1, 0, {"C": 0}),
    ("BSF REG,7 / BCF REG,7", "BSF REG, 7, a\nBSF REG, 0, a\nBCF REG, 7, a", None, 0, 0, 0, {"REG": 0x01}),
    # decisiones: DECFSZ, BTFSC/S (descripciones del datasheet)
    ("DECFSZ no salta si CNT-1 != 0", "DECFSZ CNT, F, a\nMOVLW 7\nMOVWF OUT, a", {"CNT": 3}, 0, 0, 0, {"CNT": 2, "OUT": 7}),
    ("DECFSZ salta si CNT-1 == 0", "DECFSZ CNT, F, a\nMOVLW 7\nMOVWF OUT, a", {"CNT": 1}, 0, 0, 0, {"CNT": 0, "OUT": 0}),
    ("DECFSZ desde 0 da 255 (256 vueltas)", "DECFSZ CNT, F, a", {"CNT": 0}, 0, 0, 0, {"CNT": 255}),
    ("DECFSZ no cambia flags", "DECFSZ CNT, F, a\nNOP", {"CNT": 1}, 0, 1, 0, {"C": 1, "Z": 0}),
    ("BTFSC salta si el bit es 0", "BTFSC REG, 3, a\nMOVLW 9\nMOVWF OUT, a", {"REG": 0b0000}, 0, 0, 0, {"OUT": 0}),
    ("BTFSC no salta si el bit es 1", "BTFSC REG, 3, a\nMOVLW 9\nMOVWF OUT, a", {"REG": 0b1000}, 0, 0, 0, {"OUT": 9}),
    ("BTFSS salta si el bit es 1", "BTFSS REG, 3, a\nMOVLW 9\nMOVWF OUT, a", {"REG": 0b1000}, 0, 0, 0, {"OUT": 0}),
    ("BTFSS no salta si el bit es 0", "BTFSS REG, 3, a\nMOVLW 9\nMOVWF OUT, a", {"REG": 0b0000}, 0, 0, 0, {"OUT": 9}),
] + [
    (f"{instr} c={c} z={z}", f"{instr} FIN\nMOVLW 5\nMOVWF OUT, a\nFIN:", None, 0, c, z, {"OUT": 0 if toma else 5})
    for instr, c, z, toma in (("BC", 1, 0, True), ("BC", 0, 0, False), ("BNC", 0, 0, True), ("BNC", 1, 0, False),
                              ("BZ", 0, 1, True), ("BZ", 0, 0, False), ("BNZ", 0, 0, True), ("BNZ", 0, 1, False))
]


@pytest.mark.parametrize("nombre,codigo,ram,w,c,z,esperado", RESULTADOS, ids=[r[0] for r in RESULTADOS])
def test_resultados_y_flags(nombre, codigo, ram, w, c, z, esperado):
    r, _, W, C, Z = correr(codigo, ram, w, c, z)
    real = dict(r, W=W, C=C, Z=Z)
    for k, v in esperado.items():
        assert real[k] == v, f"{nombre}: {k} = {real[k]:#x}, el datasheet dice {v:#x}"


# (codigo, ram, c, z, ciclos esperados)  -- Table 26-2 y descripciones de cada instruccion
CICLOS = [
    ("NOP", None, 0, 0, 1),
    ("MOVLW 1", None, 0, 0, 1),
    ("MOVFF REG, OUT", None, 0, 0, 2),                          # MOVFF: 2 ciclos, 2 palabras
    ("BRA FIN\nFIN:", None, 0, 0, 2),                           # BRA: 2 ciclos
    ("GOTO FIN\nFIN:", None, 0, 0, 2),                          # GOTO: 2 ciclos
    ("BC FIN\nFIN:", None, 1, 0, 2), ("BC FIN\nFIN:", None, 0, 0, 1),         # salto condicional: 1 (2)
    ("BNZ FIN\nFIN:", None, 0, 0, 2), ("BNZ FIN\nFIN:", None, 0, 1, 1),
    # saltos de instruccion: 1 (2 o 3): 2 si se salta una instruccion de 1 palabra, 3 si es de 2 palabras
    ("BTFSC REG, 0, a\nNOP", {"REG": 0}, 0, 0, 2),
    ("BTFSC REG, 0, a\nNOP", {"REG": 1}, 0, 0, 2),             # no salta: 1 + NOP
    ("BTFSC REG, 0, a\nMOVFF REG, OUT", {"REG": 0}, 0, 0, 3),
    ("BTFSC REG, 0, a\nGOTO FIN\nFIN:", {"REG": 0}, 0, 0, 3),
    ("DECFSZ CNT, F, a\nNOP", {"CNT": 1}, 0, 0, 2),
    ("DECFSZ CNT, F, a\nBRA FIN\nFIN:", {"CNT": 1}, 0, 0, 2),   # el caso de los retardos: DECFSZ+BRA salta = 2
    ("DECFSZ CNT, F, a\nBRA FIN\nFIN:", {"CNT": 5}, 0, 0, 3),   # sin salto: 1 + BRA(2)
]


@pytest.mark.parametrize("codigo,ram,c,z,esperado", CICLOS, ids=[repr(x[0]) + f"-c{x[2]}z{x[3]}" for x in CICLOS])
def test_ciclos(codigo, ram, c, z, esperado):
    assert correr(codigo, ram, 0, c, z)[1] == esperado


# ---------------------------------------------------------------- cobertura
VALIDADAS = {"ADDWF", "ADDWFC", "ANDWF", "IORWF", "XORWF", "COMF", "CLRF", "MOVF", "MOVFF", "MOVLW", "MOVWF", "MULWF",
             "INCF", "RLCF", "RRCF", "SUBWF", "SUBWFB", "BCF", "BSF", "DECFSZ", "BTFSC", "BTFSS", "BC", "BNC", "BZ",
             "BNZ", "NOP", "BRA", "GOTO"}
DIRECTIVAS = {"PSECT", "CONFIG", "GLOBAL", "FNCONF", "PROCESSOR", "END", "TITLE"}


def test_el_compilador_solo_emite_instrucciones_validadas_contra_el_datasheet():
    emitidas = set()
    for fuente in PROGRAMAS.values():
        en_codigo = False
        for linea in compilar(fuente).splitlines():
            l = linea.split(";")[0].strip()
            if l.upper().startswith("PSECT"):
                en_codigo = re.split(r"[ ,]+", l)[1].lower() == "code_main"
            if not l or not en_codigo or l.endswith(":") or l.startswith("#"):
                continue
            m = l.split()[0].upper()
            if m not in DIRECTIVAS:
                emitidas.add(m)
    assert not (emitidas - VALIDADAS), f"instrucciones sin validar contra el datasheet: {sorted(emitidas - VALIDADAS)}"
    assert len(emitidas) >= 25, sorted(emitidas)
