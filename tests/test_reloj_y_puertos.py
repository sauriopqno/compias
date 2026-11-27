"""Reloj, retardos exactos al ciclo, ADCON1 y escritura a LAT."""
import pytest

from compias import compilar
from compias.sim_pic18 import simular


def asm_de(src):
    return compilar(src)


# ---------------------------------------------------------------- retardos: ciclos exactos
@pytest.mark.parametrize("ms,mhz", [(1, 8), (200, 8), (3, 4), (10, 20)])
def test_delay_en_ms_exacto(ms, mhz):
    esperado = ms * mhz * 1_000_000 // 4000
    _, c = simular(compilar(f"fosc = {mhz}mhz\ndelay({ms}, ms)\n"))
    extra = 2 if mhz in (8, 4) else 0            # MOVLW/MOVWF OSCCON del oscilador interno
    assert c - 1 - extra == esperado             # -1: el BRA final


@pytest.mark.parametrize("n", [1, 2, 3, 4, 5, 100, 769, 770, 5000, 200000])
def test_delay_en_ciclos_exacto(n):
    _, c = simular(compilar(f"delay({n}, ciclos)\n"))
    assert c - 1 - 2 == n                        # -1 BRA final, -2 OSCCON (8 MHz por defecto)


def test_delay_largo_en_segundos():
    _, c = simular(compilar("fosc = 8mhz\ndelay(10, s)\n"), max_pasos=60_000_000)
    assert c - 1 - 2 == 20_000_000


# ---------------------------------------------------------------- configuracion de reloj
def test_reloj_interno():
    a = asm_de("fosc = 8mhz\nlatb.0 = 1\n")
    assert "MOVLW   0x72" in a and "MOVWF   OSCCON" in a and "FOSC = INTOSC_EC" in a
    assert "MOVLW   0x42" in asm_de("fosc = 1mhz\nlatb.0 = 1\n")


def test_reloj_con_cristal():
    a = asm_de("fosc = 20mhz\nlatb.0 = 1\n")
    assert "FOSC = HS" in a and "OSCCON" not in a
    assert "FOSC = XT_XT" in asm_de("fosc = 3mhz\nlatb.0 = 1\n")
    a = asm_de("fosc = 8mhz\nfosc_tipo = HS\nlatb.0 = 1\n")
    assert "FOSC = HS" in a and "OSCCON" not in a


def test_reloj_con_pll():
    a = asm_de("fosc = 48mhz\nlatb.0 = 1\n")
    assert "HSPLL_HS" in a and "PLLDIV = 5" in a and "CPUDIV = OSC1_PLL2" in a
    assert "CPUDIV = OSC3_PLL4" in asm_de("fosc = 24mhz\nlatb.0 = 1\n")


@pytest.mark.parametrize("src,fragmento", [
    ("fosc = 30mhz\nlatb.0 = 1\n", "Frecuencia"),
    ("fosc = 3mhz\nfosc_tipo = INTOSC_EC\nlatb.0 = 1\n", "interno"),
    ("fosc = 8mhz\nfosc_tipo = XT\nlatb.0 = 1\n", "no existe"),
    ("delay(1, ms)\nfosc = 4mhz\n", "antes de"),
])
def test_reloj_invalido(src, fragmento):
    with pytest.raises(Exception) as e:
        asm_de(src)
    assert fragmento in str(e.value)


# ---------------------------------------------------------------- ADCON1 y LAT
def test_adcon1_solo_si_se_leen_pines_analogicos_por_defecto():
    assert "ADCON1" in asm_de("u8 x = porta.2\n")
    assert "ADCON1" in asm_de("u8 x = porte\n")
    assert "ADCON1" not in asm_de("u8 x = portb.2\n")             # PBADEN=OFF: PORTB ya es digital
    assert "ADCON1" in asm_de("pbaden = on\nu8 x = portb.2\n")
    assert "ADCON1" not in asm_de("latb.0 = 1\n")


def test_escrituras_a_port_van_a_lat():
    a = asm_de("portb.3 = 1\nporta.1 = off\nportc = 5\nu8 x = portb.3\n")
    assert "BSF     LATB, 3" in a and "BCF     LATA, 1" in a and "MOVFF   ACC_0, LATC" in a
    assert "BTFSC   PORTB, 3" in a and "BSF     PORTB" not in a and "BCF     PORTA" not in a
    assert "MOVFF   ACC_0, TRISB" in asm_de("trisb = 0\n")


def test_inicializacion_en_el_simulador():
    ram, _ = simular(asm_de("fosc = 8mhz\nu8 x = porta.2\n"))
    assert ram["OSCCON"] == 0x72 and ram["ADCON1"] == 0x0F
