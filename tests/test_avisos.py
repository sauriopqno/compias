"""Avisos (pines sin configurar como salida, pines que no existen) y comentarios con la linea fuente."""
import pytest

from compias import Aviso, compilar


def avisos_de(src):
    lista = []
    compilar(src, avisos=lista)
    return lista


# ---------------------------------------------------------------- avisos de TRIS
def test_aviso_de_pin_sin_tris():
    a = avisos_de("u8 x = 1\nlatb.0 = 1\n")
    assert len(a) == 1 and isinstance(a[0], Aviso)
    assert a[0].linea == 2 and a[0].columna == 1
    assert "RB0" in a[0].mensaje and "trisb.0 = 0" in a[0].mensaje and "LATB.0" in a[0].mensaje
    assert str(a[0]).startswith("Aviso en linea 2, columna 1:") and "latb.0 = 1" in str(a[0])


@pytest.mark.parametrize("src", [
    "trisb = 0\nlatb.0 = 1\n",                       # TRIS completo
    "trisb.0 = 0\nlatb.0 = 1\n",                     # TRIS del pin
    "trisb.0 = off\nlatb.0 = 1\n",
    "trisb.0 = false\nlatb.0 = 1\n",
    "latb.0 = 0\ntrisb.0 = 0\n",                     # precargar el latch antes de TRIS es valido
    "trisb = 0xF0\nlatb.3 = 1\n",                    # RB3 es salida (bit en 0)
    "u8 m = 0\ntrisb = m\nlatb.0 = 1\n",             # TRIS no constante: no se puede saber
    "u8 x = portb.0\n",                              # leer no genera aviso
    "trisb = 0\nlatb = 255\n",
    "trisb = 0\nportb = 255\n",
    "latb = 0\n",
])
def test_sin_aviso(src):
    assert avisos_de(src) == []


@pytest.mark.parametrize("src", ["trisb = 0xF0\nlatb.4 = 1\n", "trisb.0 = 1\nlatb.0 = 1\n"])
def test_con_aviso_cuando_el_pin_es_entrada(src):
    assert len(avisos_de(src)) == 1


def test_un_aviso_por_pin_y_en_orden():
    a = avisos_de("latb.2 = 1\nlatb.1 = 1\nlatb.2 = 0\n")
    assert [(x.linea, "RB%s" % x.mensaje.split("RB")[1][0]) for x in a] == [(1, "RB2"), (2, "RB1")]


def test_puertos_independientes():
    a = avisos_de("trisb = 0\nlatb.0 = 1\nlatc.0 = 1\n")
    assert len(a) == 1 and "RC0" in a[0].mensaje


def test_port_se_trata_como_lat():
    a = avisos_de("portb.1 = 1\n")
    assert len(a) == 1 and "LATB.1" in a[0].mensaje


def test_registro_completo_avisa_por_cada_bit_en_uno():
    a = avisos_de("latb = 5\n")
    assert len(a) == 2 and "RB0" in a[0].mensaje and "RB2" in a[1].mensaje


def test_dentro_de_bloques():
    a = avisos_de("u8 i = 0\nwhile i < 3:\n    if i == 1:\n        latd.5 = 1\n    i = i + 1\n")
    assert len(a) == 1 and a[0].linea == 4 and "RD5" in a[0].mensaje


def test_sin_lista_de_avisos_el_resultado_es_igual():
    assert compilar("trisb = 0\nlatb.0 = 1\n") == compilar("trisb = 0\nlatb.0 = 1\n", avisos=[])


# ---------------------------------------------------------------- pines que no pueden ser salida
@pytest.mark.parametrize("src,pin", [
    ("trisc = 0\nlatc.3 = 1\n", "RC3"), ("trisc = 0\nlatc.4 = 1\n", "RC4"), ("trisc = 0\nlatc.5 = 0\n", "RC5"),
    ("trise = 0\nlate.3 = 1\n", "RE3"), ("trise = 0\nlate.5 = 1\n", "RE5"),
])
def test_pines_que_no_pueden_ser_salida(src, pin):
    a = avisos_de(src)
    assert len(a) == 1 and pin in a[0].mensaje and a[0].linea == 2, [str(x) for x in a]


def test_pines_validos_de_portc_sin_aviso():
    assert avisos_de("trisc = 0\nlatc.6 = 1\nlatc.7 = 1\nlatc.0 = 1\n") == []
    assert len(avisos_de("trisc = 0\nlatc = 0x38\n")) == 3          # bits 3, 4 y 5


# ---------------------------------------------------------------- comentarios con la linea fuente
FUENTE = """u8 x = 3
if x == 1:
    latb.0 = 1
elif x == 2:
    x = 5
else:
    x = 7
for i in range(2):
    delay(1, ms)
while x < 9:
    x = x + 1
    break
# comentario del usuario
latb.1 = 0
"""


def test_cada_sentencia_lleva_su_linea_fuente():
    asm = compilar(FUENTE)
    esperadas = {1: "u8 x = 3", 2: "if x == 1:", 3: "latb.0 = 1", 5: "x = 5", 7: "x = 7", 8: "for i in range(2):",
                 9: "delay(1, ms)", 10: "while x < 9:", 11: "x = x + 1", 12: "break", 14: "latb.1 = 0"}
    for n, texto in esperadas.items():
        assert f"; [linea {n}] {texto}" in asm, (n, texto)
    assert "[linea 13]" not in asm and "[linea 4]" not in asm and "[linea 6]" not in asm


def test_el_comentario_va_justo_antes_del_codigo():
    lineas = compilar(FUENTE).split("\n")
    i = lineas.index("    ; [linea 14] latb.1 = 0")
    assert lineas[i + 1].strip().startswith("BCF     LATB, 1")


def test_sentencias_de_configuracion_no_dejan_comentario():
    asm = compilar("wdt = off\nplegado = on\nlatb.0 = 1\n")
    assert "[linea 1]" not in asm and "[linea 2]" not in asm and "[linea 3] latb.0 = 1" in asm


def test_caracteres_no_ascii():
    assert "; [linea 1] u8 x = 3 # año" in compilar("u8 x = 3 # año\n")
