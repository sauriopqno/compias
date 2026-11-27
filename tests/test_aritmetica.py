"""Aritmetica y comparaciones de 8/16/32 bits: el ensamblador generado se simula y se compara con Python."""
import random

import pytest

from helpers import MASK, NB, chequear, correr, leer


def prueba(expr, tipo, esperado, extra=""):
    ram = correr(f"{extra}{tipo} r = {expr}\n")
    got = leer(ram, "r", tipo)
    assert got == esperado, f"{tipo} r = {expr}: obtenido {got}, esperado {esperado}"


@pytest.mark.parametrize("tipo", ["u8", "u16", "u32"])
def test_operaciones_aleatorias(tipo):
    rng = random.Random(f"aritmetica-{tipo}")
    m = MASK[tipo]
    for _ in range(40):
        a, b = rng.randint(0, m), rng.randint(1, m)
        if rng.random() < .3:
            b = rng.randint(1, 20)
        decl = f"{tipo} a = {a}\n{tipo} b = {b}\n"
        for expr, esp in (("a + b", (a + b) & m), ("a - b", (a - b) & m), ("a * b", (a * b) & m), ("a / b", a // b)):
            prueba(expr, tipo, esp, decl)
        e = rng.randint(0, 12)
        prueba(f"a ** {e}", tipo, pow(a, e, m + 1), decl)


@pytest.mark.parametrize("tipo", ["u8", "u16", "u32"])
def test_comparaciones_aleatorias(tipo):
    rng = random.Random(f"comparaciones-{tipo}")
    m = MASK[tipo]
    ops = {"==": lambda a, b: a == b, "!=": lambda a, b: a != b, "<": lambda a, b: a < b,
           ">": lambda a, b: a > b, "<=": lambda a, b: a <= b, ">=": lambda a, b: a >= b}
    for _ in range(30):
        a, b = rng.randint(0, m), rng.randint(1, m)
        if rng.random() < .3:
            b = a                                   # igualdad
        decl = f"{tipo} a = {a}\n{tipo} b = {b}\n"
        for op, f in ops.items():
            ram = correr(f"{decl}u8 r = 0\nif a {op} b:\n    r = 1\n")
            assert ram["V_r"] == int(f(a, b)), (tipo, a, op, b)


@pytest.mark.parametrize("tipo", ["u8", "u16", "u32"])
def test_igualdad_con_valores_iguales(tipo):
    v = MASK[tipo] - 3
    ram = correr(f"{tipo} a = {v}\n{tipo} b = {v}\nu8 r = 0\nif a == b:\n    r = 1\n")
    assert ram["V_r"] == 1


def test_mezcla_precedencia_y_literales():
    prueba("(a + 3) * 2 ** 3 - 10 / 3", "u32", (1000 + 3) * 8 - 3, "u16 a = 1000\n")
    prueba("200 * 200", "u16", 40000)                                   # u8 * u8 se ensancha a u16
    prueba("0xFFFF * 0x10001", "u32", (0xFFFF * 0x10001) & 0xFFFFFFFF)
    prueba("100000 / 7 + 0b101", "u32", 100000 // 7 + 5)
    prueba("2 ** 3 ** 2", "u16", 2 ** 9)                                # la potencia es asociativa por la derecha


def test_ancho_de_resultado_de_multiplicacion():
    chequear("u8 a = 200\nu8 b = 117\nu16 r = a * b\n", {("r", "u16"): 200 * 117})
    chequear("u16 a = 2000\nu16 b = 1171\nu32 r = a * b\n", {("r", "u32"): 2000 * 1171})
