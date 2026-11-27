"""Mensajes de error de sintaxis y semantica: texto, linea y columna."""
import pytest

from compias import ErrorCompilador, compilar

# (fuente, linea esperada, columna esperada o None, fragmento del mensaje)
CASOS = [
    ("u8 x = 1\nwhile x < 3\n    x = x + 1\n", 2, None, "Se esperaba"),                 # falta ':'
    ("u8 x = 1\nx = x + \n", 2, None, "termina antes"),                                # expresion incompleta
    ("u8 x = 1\nx = 3 @ 2\n", 2, 7, "Caracter inesperado"),                            # caracter invalido
    ("u8 x = 1\n    x = 2\n", 2, None, "Indentacion"),                                 # indentacion sobrante
    ("u8 x = 1\nif x == 1:\nx = 2\n", 3, None, "Falta el bloque"),                     # falta bloque
    ("u8 x = 1\nif x == 1:\n        x = 2\n    x = 3\n", None, None, "Indentacion"),  # dedent inconsistente
    ("u8 x = y + 1\n", 1, 8, "'y'"),                                                   # variable sin declarar
    ("u8 x = 1\nu32 z = 99999999999\n", 2, 9, "32 bits"),                              # literal enorme
    ("portb.0 = 5\n", 1, 1, "0, 1, on/off"),                                           # valor de pin invalido
    ("u8 a = 1\nfosc = 30mhz\nlatb.0 = 1\n", 2, 1, "no soportada"),                    # reloj imposible
    ("delay(1, ms)\nfosc = 4mhz\n", 2, 1, "antes de"),                                 # fosc tras delay
    ("fosc = 3mhz\nfosc_tipo = INTOSC_EC\n", 2, 1, "oscilador interno"),               # reloj interno invalido
    ("u8 a = 1\nporta.9 = 1\n", 2, None, ""),                                          # pin fuera de rango
]


@pytest.mark.parametrize("fuente,linea,columna,fragmento", CASOS)
def test_error(fuente, linea, columna, fragmento):
    with pytest.raises(ErrorCompilador) as e:
        compilar(fuente)
    assert fragmento in e.value.mensaje, str(e.value)
    if linea is not None:
        assert e.value.linea == linea, str(e.value)
    if columna is not None:
        assert e.value.columna == columna, str(e.value)


def test_el_mensaje_muestra_la_linea_y_el_marcador():
    with pytest.raises(ErrorCompilador) as e:
        compilar("u8 x = 1\nx = 3 @ 2\n")
    texto = str(e.value).splitlines()
    assert texto[0].startswith("Error en linea 2, columna 7")
    assert texto[1].strip() == "x = 3 @ 2"
    assert texto[2].strip() == "^" and texto[2].index("^") == texto[1].index("@")


def test_programa_valido_compila():
    assert "_main:" in compilar("u8 x = 1\nif x == 1:\n    x = 2\n")
