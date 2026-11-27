"""
El ensamblador generado se ensambla y enlaza con MPLAB XC8 (xc8-cc) sin errores ni advertencias.
Se omite si XC8 o el DFP PIC18Fxxxx no estan instalados (ver docs/ensamblar_y_grabar.md).
"""
import pytest

from compias import compilar, xc8
from programas import PROGRAMAS

pytestmark = [pytest.mark.xc8,
              pytest.mark.skipif(not xc8.disponible(), reason="falta MPLAB XC8 o el DFP PIC18Fxxxx")]


@pytest.mark.parametrize("nombre", sorted(PROGRAMAS))
def test_ensambla_sin_errores_ni_advertencias(nombre):
    _, problemas, resumen = xc8.ensamblar_texto(nombre, compilar(PROGRAMAS[nombre]))
    assert not problemas, "\n".join(problemas)
    assert "Program space" in resumen
