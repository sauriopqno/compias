"""Linea de comandos: compias programa.cas [-o salida.S] [--hex salida.hex] [--sin-plegado]."""
import os

import pytest

from compias import xc8
from compias.compiler import main


def escribir(tmp_path, nombre, texto):
    ruta = tmp_path / nombre
    ruta.write_text(texto, encoding="utf-8")
    return str(ruta)


def test_imprime_el_ensamblador(tmp_path, capsys):
    ruta = escribir(tmp_path, "a.cas", "trisb = 0\nlatb.0 = 1\n")
    assert main([ruta]) == 0
    salida = capsys.readouterr().out
    assert "PROCESSOR 18F4550" in salida and "BSF     LATB, 0, a" in salida


def test_escribe_el_archivo_con_o(tmp_path, capsys):
    ruta = escribir(tmp_path, "a.cas", "trisb = 0\nlatb.0 = 1\n")
    destino = str(tmp_path / "a.S")
    assert main([ruta, "-o", destino]) == 0
    assert capsys.readouterr().out == ""
    assert "BSF     LATB, 0, a" in open(destino, encoding="utf-8").read()


def test_error_de_compilacion_devuelve_1_y_muestra_linea(tmp_path, capsys):
    ruta = escribir(tmp_path, "mal.cas", "u8 x = 1\nx = 3 @ 2\n")
    assert main([ruta]) == 1
    err = capsys.readouterr().err
    assert "Error en linea 2, columna 7" in err and "x = 3 @ 2" in err


def test_los_avisos_van_a_stderr_y_no_impiden_compilar(tmp_path, capsys):
    ruta = escribir(tmp_path, "a.cas", "latb.0 = 1\n")
    assert main([ruta]) == 0
    capturado = capsys.readouterr()
    assert "Aviso en linea 1" in capturado.err and "PROCESSOR 18F4550" in capturado.out


def test_archivo_inexistente(capsys):
    assert main(["no_existe.cas"]) == 1
    assert "no se pudo leer" in capsys.readouterr().err


def test_sin_plegado(tmp_path, capsys):
    ruta = escribir(tmp_path, "a.cas", "u16 y = 200 + 100\n")
    main([ruta])
    con = capsys.readouterr().out
    main([ruta, "--sin-plegado"])
    sin = capsys.readouterr().out
    assert "ADDWF" not in con and "ADDWF" in sin


def test_sin_argumentos_compila_el_ejemplo_integrado(capsys):
    assert main([]) == 0
    assert "PROCESSOR 18F4550" in capsys.readouterr().out


@pytest.mark.xc8
@pytest.mark.skipif(not xc8.disponible(), reason="falta MPLAB XC8 o el DFP PIC18Fxxxx")
def test_hex(tmp_path):
    ruta = escribir(tmp_path, "a.cas", "fosc = 8mhz\ntrisb = 0\nwhile True:\n    latb.0 = 1\n")
    salida = str(tmp_path / "a.hex")
    assert main([ruta, "--hex", salida]) == 0
    lineas = open(salida).read().splitlines()
    assert lineas[0].startswith(":") and lineas[-1] == ":00000001FF"
    assert not os.path.exists("startup.s")                 # no deja archivos intermedios en el directorio actual
