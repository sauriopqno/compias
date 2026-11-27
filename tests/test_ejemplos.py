"""Cada programa de examples/ compila sin avisos, hace lo que dice su comentario (en el simulador) y ensambla con XC8."""
import glob
import math
import os

import pytest

from compias import compilar, xc8
from compias.sim_pic18 import simular
from helpers import leer

RAIZ = os.path.join(os.path.dirname(__file__), "..", "examples")
EJEMPLOS = sorted(glob.glob(os.path.join(RAIZ, "*.cas")))


def fuente(nombre):
    with open(os.path.join(RAIZ, nombre), encoding="utf-8") as f:
        return f.read()


def traza_de(nombre, registro, max_ciclos, ram=None):
    t = []
    simular(compilar(fuente(nombre)), ram_inicial=ram, vigilar=[registro], traza=t, max_ciclos=max_ciclos,
            max_pasos=60_000_000)
    return t


def test_hay_ejemplos():
    assert len(EJEMPLOS) >= 7


@pytest.mark.parametrize("ruta", EJEMPLOS, ids=[os.path.basename(p) for p in EJEMPLOS])
def test_compila_sin_avisos(ruta):
    avisos = []
    with open(ruta, encoding="utf-8") as f:
        compilar(f.read(), avisos=avisos)
    assert not avisos, "\n".join(str(a) for a in avisos)


def test_01_parpadeo_1s():
    t = traza_de("01_parpadeo.cas", "LATB", 2_100_000)
    assert [v for _, _, v in t] == [1, 0, 1]
    assert abs((t[1][0] - t[0][0]) - 1_000_000) < 10          # 500 ms a 8 MHz = 1 000 000 ciclos
    assert abs((t[2][0] - t[1][0]) - 1_000_000) < 10


@pytest.mark.parametrize("porta,esperado", [(0, 0), (1, 1)])
def test_02_boton(porta, esperado):
    ram, _ = simular(compilar(fuente("02_boton_led.cas")), ram_inicial={"PORTA": porta}, max_ciclos=2_000)
    assert ram["LATB"] == esperado


def test_03_semaforo():
    t = traza_de("03_semaforo.cas", "LATB", 21_000_000)
    assert [v for _, _, v in t][:4] == [0b001, 0b100, 0b010, 0b001]
    assert abs((t[1][0] - t[0][0]) - 5 * 2_000_000) < 20       # 5 s
    assert abs((t[2][0] - t[1][0]) - 4 * 2_000_000) < 20       # 4 s
    assert abs((t[3][0] - t[2][0]) - 1 * 2_000_000) < 20       # 1 s


def test_04_contador_binario():
    t = traza_de("04_contador_binario.cas", "LATB", 1_500_000)
    assert [v for _, _, v in t][:6] == [1, 2, 3, 4, 5, 6]


def test_04_contador_envuelve_a_cero():
    src = fuente("04_contador_binario.cas").replace("delay(100, ms)", "delay(1, ciclos)")
    t = []
    simular(compilar(src), vigilar=["LATB"], traza=t, max_ciclos=40_000)
    valores = [v for _, _, v in t]
    assert valores[:3] == [1, 2, 3] and 255 in valores and valores[valores.index(255) + 1] == 0


def test_05_luz_que_recorre():
    t = traza_de("05_luz_que_recorre.cas", "LATB", 3_500_000)
    assert [v for _, _, v in t][:16] == [1, 2, 4, 8, 16, 32, 64, 128, 64, 32, 16, 8, 4, 2, 1, 2]


def test_06_calculos():
    ram, _ = simular(compilar(fuente("06_calculos.cas")), max_ciclos=100_000, max_pasos=5_000_000)
    a, b = 0, 1
    for _ in range(40):
        a, b = b, a + b
    assert leer(ram, "fact", "u32") == math.factorial(12) == 479001600
    assert leer(ram, "a", "u32") == a == 102334155
    assert ram["LATB"] == math.factorial(12) & 255 == 0x00
    assert ram["LATD"] == a & 255 == 0xCB


def test_07_reloj_48mhz():
    asm = compilar(fuente("07_reloj_48mhz.cas"))
    assert "HSPLL_HS" in asm and "PLLDIV = 5" in asm and "CPUDIV = OSC1_PLL2" in asm
    t = traza_de("07_reloj_48mhz.cas", "LATB", 2_500_000)
    assert abs((t[1][0] - t[0][0]) - 100 * 12_000) < 10         # 100 ms a 48 MHz = 1 200 000 ciclos


@pytest.mark.xc8
@pytest.mark.skipif(not xc8.disponible(), reason="falta MPLAB XC8 o el DFP PIC18Fxxxx")
@pytest.mark.parametrize("ruta", EJEMPLOS, ids=[os.path.basename(p) for p in EJEMPLOS])
def test_ensambla_con_xc8(ruta):
    with open(ruta, encoding="utf-8") as f:
        _, problemas, _ = xc8.ensamblar_texto("ejemplo", compilar(f.read()))
    assert not problemas, "\n".join(problemas)
