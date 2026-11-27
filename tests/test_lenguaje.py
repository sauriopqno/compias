"""Operadores, condiciones, if/elif/else, for/while, break/continue, plegado en expresiones."""
import random

import pytest

from compias import ErrorCompilador, compilar
from helpers import MASK, NB, chequear


@pytest.mark.parametrize("tipo", ["u8", "u16", "u32"])
def test_operadores_con_variables(tipo):
    rng = random.Random(f"operadores-{tipo}")
    m, bits = MASK[tipo], 8 * NB[tipo]
    for _ in range(30):
        a, b = rng.randint(0, m), rng.randint(1, m)
        if rng.random() < .3:
            b = rng.randint(1, 15)
        k = rng.randint(0, bits - 1)
        decl = f"{tipo} a = {a}\n{tipo} b = {b}\nu8 k = {k}\n"
        casos = {"a % b": a % b, "a & b": a & b, "a | b": a | b, "a ^ b": a ^ b, "~a": ~a & m,
                 "-a": (-a) & m, "a << k": (a << k) & m, "a >> k": a >> k}
        for expr, esp in casos.items():
            chequear(decl + f"{tipo} r = {expr}\n", {("r", tipo): esp})


@pytest.mark.parametrize("k", [0, 1, 7, 8, 15, 31])
def test_desplazar_constante_por_variable_usa_32_bits(k):
    chequear(f"u8 k = {k}\nu32 r = 1 << k\n", {("r", "u32"): 1 << k})


def _gen(rng, prof):
    """Expresion aleatoria: (texto, valor si es constante, es_constante)."""
    if prof == 0 or rng.random() < .25:
        if rng.random() < .5:
            return rng.choice(["a", "b", "c"]), None, False
        v = rng.randint(0, 20)
        return str(v), v, True
    while True:
        i, j = _gen(rng, prof - 1), _gen(rng, prof - 1)
        op = rng.choice(["+", "-", "*", "&", "|", "^"])
        if i[2] and j[2] and op == "-" and i[1] < j[1]:
            continue          # constante negativa: se calcularia en 8 bits en lugar de modular en 32
        break
    const = i[2] and j[2]
    texto = f"({i[0]} {op} {j[0]})"
    return texto, (eval(texto) if const else None), const


def test_expresiones_aleatorias_contra_python():
    rng = random.Random("expresiones")
    for _ in range(60):
        a, b, c = (rng.randint(0, 100000) for _ in range(3))
        texto = _gen(rng, 3)[0]
        esperado = eval(texto, {"a": a, "b": b, "c": c}) % 2 ** 32
        chequear(f"u32 a = {a}\nu32 b = {b}\nu32 c = {c}\nu32 r = {texto}\n", {("r", "u32"): esperado})


def test_plegado_de_constantes_en_expresiones():
    chequear("u32 r = 3 + 4 * 5 % 7 << 2 | 1\n", {("r", "u32"): 3 + 4 * 5 % 7 << 2 | 1})
    chequear("u32 r = ~0 & 0xF0 ^ 3\n", {("r", "u32"): (~0 & 0xFF & 0xF0) ^ 3})
    asm = compilar("u32 r = 3 + 4 * 5 % 7 << 2 | 1\n")
    assert "MULWF" not in asm and "RLCF" not in asm
    assert "MULWF" not in compilar("u16 r = 200 * 200\n")


def test_condiciones_logicas():
    rng = random.Random("condiciones")
    for _ in range(60):
        a, b, c = (rng.randint(0, 6) for _ in range(3))
        casos = [
            ("a < b and not (c == 1) or a == c", (a < b and not (c == 1)) or a == c),
            ("not (a < b or b < c) and c != 3", (not (a < b or b < c)) and c != 3),
            ("a < b and (b < c or a == 0)", a < b and (b < c or a == 0)),
            ("not a", not a),
            ("a and b", bool(a and b)),
            ("a or b or c", bool(a or b or c)),
            ("a + b > 5 and c <= 2", a + b > 5 and c <= 2),
        ]
        decl = f"u8 a = {a}\nu8 b = {b}\nu8 c = {c}\n"
        for cond, esp in casos:
            chequear(f"{decl}u8 r = 0\nif {cond}:\n    r = 1\n", {("r", "u8"): int(esp)})
            chequear(f"{decl}u8 r = {cond}\n", {("r", "u8"): int(esp)})       # como valor 0/1


def test_valores_como_condicion():
    chequear("u32 x = 256\nu8 r = 0\nif x:\n    r = 1\n", {("r", "u8"): 1})
    chequear("u32 x = 0\nu8 r = 5\nif x:\n    r = 1\n", {("r", "u8"): 5})


@pytest.mark.parametrize("x", range(9))
def test_if_elif_else(x):
    src = f"u8 x = {x}\nu8 r = 0\nif x < 2:\n    r = 10\nelif x < 4:\n    r = 20\nelif x == 5:\n    r = 30\nelse:\n    r = 40\n"
    chequear(src, {("r", "u8"): 10 if x < 2 else 20 if x < 4 else 30 if x == 5 else 40})


@pytest.mark.parametrize("x", range(6))
def test_if_anidado_con_elif(x):
    src = f"u8 x = {x}\nu8 r = 1\nif x == 1:\n    r = 2\nelif x == 2:\n    if x > 1:\n        r = 3\n    else:\n        r = 4\n"
    chequear(src, {("r", "u8"): {1: 2, 2: 3}.get(x, 1)})


def test_for():
    chequear("u16 s = 0\nfor i in range(10):\n    s = s + i\n", {("s", "u16"): 45, ("i", "u8"): 10})
    chequear("u16 s = 0\nfor i in range(3, 8):\n    s = s + i\n", {("s", "u16"): 25})
    chequear("u16 s = 0\nfor i in range(0):\n    s = s + 1\n", {("s", "u16"): 0})
    chequear("u16 s = 0\nfor i in range(300):\n    s = s + 1\n", {("s", "u16"): 300, ("i", "u16"): 300})
    # el limite se evalua una sola vez
    chequear("u8 n = 7\nu16 s = 0\nfor i in range(n):\n    s = s + 1\n    n = 100\n", {("s", "u16"): 7})


def test_break_continue_y_bucles_anidados():
    chequear("u16 s = 0\nfor i in range(10):\n    if i == 3:\n        continue\n    if i == 7:\n        break\n    s = s + i\n",
             {("s", "u16"): 0 + 1 + 2 + 4 + 5 + 6})
    chequear("u16 s = 0\nfor i in range(4):\n    for j in range(4):\n        if j > i:\n            break\n        s = s + 1\n",
             {("s", "u16"): 1 + 2 + 3 + 4})
    chequear("u8 s = 0\nfor i in range(3):\n    n = 0\n    while True:\n        n = n + 1\n        if n == 4:\n            break\n    s = s + n\n",
             {("s", "u8"): 12})


def test_while():
    chequear("u8 n = 0\nwhile True:\n    n = n + 1\n    if n == 9:\n        break\n", {("n", "u8"): 9})
    chequear("u8 n = 0\nu8 s = 0\nwhile n < 10:\n    n = n + 1\n    if n % 2 == 0:\n        continue\n    s = s + 1\n",
             {("s", "u8"): 5})
    chequear("u8 x = 0\nwhile 1 == 2:\n    x = 5\n", {("x", "u8"): 0})
    chequear("u8 x = 0\nwhile not False:\n    x = x + 1\n    if x == 3:\n        break\n", {("x", "u8"): 3})


@pytest.mark.parametrize("src,fragmento,linea", [
    ("u8 x = 1\nbreak\n", "dentro de un while o un for", 2),
    ("u8 x = 1\nif x == 1:\n    continue\n", "dentro de un while o un for", 3),
    ("u8 x = 5 / 0\n", "Division entre cero", 1),
    ("u8 a = 3\nu8 x = a % 0\n", "Modulo entre cero", 2),
    ("u8 i = 0\nfor i in range(300):\n    i = i\n", "muy pequena", 2),
    ("u8 x = 1\nelse:\n    x = 2\n", "No se esperaba", 2),
    ("u32 x = 1 << 40\n", "no cabe", 1),
])
def test_errores_del_lenguaje(src, fragmento, linea):
    with pytest.raises(ErrorCompilador) as e:
        compilar(src)
    assert fragmento in e.value.mensaje
    assert e.value.linea == linea
