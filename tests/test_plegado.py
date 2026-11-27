"""Plegado de constantes: activado por defecto y desactivable ('plegado = off', plegado=False, --sin-plegado)."""
import pytest

from compias import ErrorCompilador, compilar
from compias.sim_pic18 import simular


def v(src, nombre, n, **kw):
    ram = simular(compilar(src, **kw))[0]
    return sum(ram[f"V_{nombre}" if n == 1 else f"V_{nombre}_{i}"] << (8 * i) for i in range(n))


def test_por_defecto_aritmetica_exacta():
    assert v("u16 y = 200 + 100\n", "y", 2) == 300
    assert "ADDWF" not in compilar("u16 y = 200 + 100\n")


def test_desactivado_desde_el_parametro():
    assert v("u16 y = 200 + 100\n", "y", 2, plegado=False) == 44          # u8 + u8 envuelve a 8 bits, como con variables
    assert "ADDWF" in compilar("u16 y = 200 + 100\n", plegado=False)
    assert v("u32 y = 0 - 1\n", "y", 4, plegado=False) == 255
    assert v("u32 h = 0xFFFFFFFF * 3\n", "h", 4, plegado=False) == (0xFFFFFFFF * 3) & 0xFFFFFFFF
    assert v("u8 r = 0\nif 200 + 100 > 250:\n    r = 1\n", "r", 1, plegado=False) == 0
    assert v("u8 r = 0\nif 200 + 100 > 250:\n    r = 1\n", "r", 1) == 1


def test_desde_el_codigo_con_efecto_desde_esa_linea():
    src = "u16 a = 200 + 100\nplegado = off\nu16 b = 200 + 100\nplegado = on\nu16 c = 200 + 100\n"
    assert (v(src, "a", 2), v(src, "b", 2), v(src, "c", 2)) == (300, 44, 300)
    assert v("plegado = off\nu32 y = 1 << 10\n", "y", 4) == 1024
    assert v("plegado = off\nu32 y = 2 ** 5 + ~0\n", "y", 4) == 32 + 255


def test_while_true_no_depende_del_plegado():
    a = compilar("plegado = off\nu8 n = 0\nwhile True:\n    n = n + 1\n    if n == 3:\n        break\n")
    assert "COND_T" in a                                                 # solo la del if
    assert simular(a)[0]["V_n"] == 3


def test_division_entre_cero_literal_sigue_siendo_error():
    with pytest.raises(ErrorCompilador) as e:
        compilar("plegado = off\nu8 x = 5 / 0\n")
    assert "Division entre cero" in e.value.mensaje
