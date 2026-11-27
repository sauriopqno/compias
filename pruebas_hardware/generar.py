"""
Genera las pruebas para el PIC18F4550 real (fuentes .cas, ensamblador .S y .hex) y las verifica antes en el
simulador. Uso, desde la carpeta del proyecto:   .venv/bin/python pruebas_hardware/generar.py
"""
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(AQUI), "src"))      # permite ejecutarlo sin instalar el paquete

from compias import compilar, xc8                    # noqa: E402
from compias.sim_pic18 import simular                # noqa: E402

M32 = 0xFFFFFFFF


# =====================================================================================================
# PRUEBA 1: autoverificacion de aritmetica, comparaciones, control de flujo y memoria
#   Cada grupo enciende un LED de PORTB si todas sus comprobaciones dan el valor esperado.
# =====================================================================================================
class Grupo:
    def __init__(self, bit, nombre):
        self.bit, self.nombre, self.items = bit, nombre, []

    def paso(self, sentencia):
        self.items.append(("S", sentencia))

    def chk(self, expr, esperado):
        """expr se evalua en el PIC y se compara con el valor esperado (calculado aqui con Python)."""
        self.items.append(("C", f"(({expr}) == {esperado})"))

    def chk_cond(self, expr, verdadero):
        self.items.append(("C", f"({expr})" if verdadero else f"(not ({expr}))"))

    def texto(self):
        t = [f"# ---- RB{self.bit}: {self.nombre} ----", "ok = 1"]
        pendientes = []

        def vaciar():
            for i in range(0, len(pendientes), 3):
                t.append("ok = ok and " + " and ".join(pendientes[i:i + 3]))
            pendientes.clear()

        for tipo, x in self.items:
            if tipo == "C":
                pendientes.append(x)
            else:
                vaciar()
                t.append(x)
        vaciar()
        t += ["if ok:", f"    latb.{self.bit} = 1", ""]
        return "\n".join(t)


def prueba1():
    g = []

    # ---- RB0: u8 ----
    G = Grupo(0, "aritmetica u8"); g.append(G)
    a, b = 200, 7
    G.paso(f"a8 = {a}"); G.paso(f"b8 = {b}")
    G.chk("a8 + b8", a + b); G.chk("a8 - b8", a - b); G.chk("a8 * b8", a * b)          # producto ensanchado a u16
    G.chk("a8 / b8", a // b); G.chk("a8 % b8", a % b); G.chk("a8 & b8", a & b)
    G.chk("a8 | b8", a | b); G.chk("a8 ^ b8", a ^ b); G.chk("~a8", ~a & 0xFF)
    G.chk("a8 >> 3", a >> 3); G.chk("b8 << 4", (b << 4) & 0xFF); G.chk("-b8", -b & 0xFF)
    G.paso("a8 = 255"); G.paso("b8 = 129")
    G.chk("a8 / b8", 1); G.chk("a8 % b8", 126)                                          # divisor > mitad del rango
    G.paso("a8 = 3"); G.paso("b8 = 20")
    G.chk("a8 ** b8", 3 ** 20)                                                          # potencia: siempre u32

    # ---- RB1: u16 ----
    G = Grupo(1, "aritmetica u16"); g.append(G)
    a, b = 40000, 777
    G.paso(f"a16 = {a}"); G.paso(f"b16 = {b}")
    G.chk("a16 + b16", a + b); G.chk("a16 - b16", a - b); G.chk("a16 * b16", a * b)    # producto en u32
    G.chk("a16 / b16", a // b); G.chk("a16 % b16", a % b); G.chk("a16 & 0x0FF0", a & 0x0FF0)
    G.chk("a16 | b16", a | b); G.chk("a16 ^ b16", a ^ b); G.chk("~a16", ~a & 0xFFFF)
    G.chk("a16 >> 4", a >> 4); G.chk("b16 << 5", (b << 5) & 0xFFFF); G.chk("-b16", -b & 0xFFFF)
    G.paso("a16 = 0x12FF"); G.paso("b16 = 1")
    G.chk("a16 + b16", 0x1300); G.chk("a16 - b16", 0x12FE)                              # acarreo entre bytes
    G.paso("a16 = 0x1300")
    G.chk("a16 - b16", 0x12FF)                                                          # prestamo entre bytes
    G.paso("a16 = 0xFFFF"); G.paso("b16 = 0x8001")
    G.chk("a16 / b16", 1); G.chk("a16 % b16", 0x7FFE)

    # ---- RB2: u32 ----
    G = Grupo(2, "aritmetica u32"); g.append(G)
    a, b = 3000000000, 77777
    G.paso(f"a32 = {a}"); G.paso(f"b32 = {b}")
    G.chk("a32 + b32", a + b); G.chk("a32 - b32", a - b); G.chk("a32 / b32", a // b)
    G.chk("a32 % b32", a % b); G.chk("a32 & 0xF0F0F0F0", a & 0xF0F0F0F0); G.chk("a32 | 0x0F0F0F0F", a | 0x0F0F0F0F)
    G.chk("a32 ^ 0xFFFF0000", a ^ 0xFFFF0000); G.chk("~a32", ~a & M32); G.chk("a32 >> 7", a >> 7)
    G.chk("b32 << 12", (b << 12) & M32); G.chk("-b32", -b & M32); G.chk("a32 >> 31", 1)
    G.paso("a32 = 0x00FFFFFF"); G.paso("b32 = 1")
    G.chk("a32 + b32", 0x01000000)                                                      # acarreo a traves de 3 bytes
    G.paso("a32 = 0x01000000")
    G.chk("a32 - b32", 0x00FFFFFF)                                                      # prestamo a traves de 3 bytes
    G.paso("a32 = 123456"); G.paso("b32 = 7777")
    G.chk("a32 * b32", 123456 * 7777)
    G.paso("a32 = 0x10001"); G.paso("b32 = 0x10001")
    G.chk("a32 * b32", (0x10001 * 0x10001) & M32)                                       # el producto se trunca a 32 bits
    G.paso("a32 = 0xFFFFFFFF"); G.paso("b32 = 0x80000001")
    G.chk("a32 / b32", 1); G.chk("a32 % b32", 0x7FFFFFFE)
    G.paso("a32 = 1000000"); G.paso("b32 = 7")
    G.chk("a32 / b32", 1000000 // 7); G.chk("a32 % b32", 1000000 % 7)

    # ---- RB3: comparaciones multibyte ----
    G = Grupo(3, "comparaciones u8/u16/u32"); g.append(G)
    pares = {
        "8": [(0, 0), (0, 255), (255, 0), (127, 128), (128, 127), (5, 5)],
        "16": [(0x00FF, 0x0100), (0x0100, 0x00FF), (0x1234, 0x1234), (0x1234, 0x1235), (0xFF00, 0x00FF), (0x8000, 0x7FFF)],
        "32": [(0x00FFFFFF, 0x01000000), (0x01000000, 0x00FFFFFF), (0xDEADBEEF, 0xDEADBEEF),
               (0xDEADBEEF, 0xDEADBEEE), (0x80000000, 0x7FFFFFFF), (0x0000FFFF, 0x00010000)],
    }
    ops = {"==": lambda x, y: x == y, "!=": lambda x, y: x != y, "<": lambda x, y: x < y,
           ">": lambda x, y: x > y, "<=": lambda x, y: x <= y, ">=": lambda x, y: x >= y}
    for ancho, lista in pares.items():
        for x, y in lista:
            G.paso(f"a{ancho} = {x}"); G.paso(f"b{ancho} = {y}")
            for op, f in ops.items():
                G.chk_cond(f"a{ancho} {op} b{ancho}", f(x, y))

    # ---- RB4: logicas y valores 0/1 ----
    G = Grupo(4, "and / or / not / parentesis / valor 0-1"); g.append(G)
    G.paso("a8 = 1"); G.paso("b8 = 2"); G.paso("c8 = 3")
    G.chk_cond("a8 < b8 and not (c8 == 1) or a8 == c8", True)
    G.chk_cond("not (a8 < b8 or b8 < c8) and c8 != 3", False)
    G.chk_cond("a8 < b8 and (b8 < c8 or a8 == 0)", True)
    G.chk_cond("a8 > b8 or c8 < b8", False)
    G.chk_cond("not a8", False)
    G.chk_cond("a8 and b8 and c8", True)
    G.chk("(a8 < b8) + (b8 < c8)", 2)                                                   # una comparacion como valor
    G.chk("(a8 > b8) + (b8 > c8)", 0)
    G.chk("(a8 and b8) + (a8 and 0)", 1)
    G.chk("not a8", 0)
    G.paso("a8 = 0"); G.chk_cond("a8", False); G.chk_cond("not a8", True)
    G.paso("a16 = 0x0100"); G.chk_cond("a16", True)                                     # solo el byte alto distinto de cero
    G.paso("a32 = 0x01000000"); G.chk_cond("a32", True)
    G.paso("a32 = 0"); G.chk_cond("a32", False)

    # ---- RB5: control de flujo ----
    G = Grupo(5, "if/elif/else, for, while, break, continue"); g.append(G)
    G.paso("s = 0")
    G.paso("for i in range(10):\n    if i == 3:\n        continue\n    if i == 7:\n        break\n    s = s + i")
    G.chk("s", 0 + 1 + 2 + 4 + 5 + 6); G.chk("i", 7)
    G.paso("s = 0")
    G.paso("for j in range(300):\n    s = s + 1")                                      # j sera u16
    G.chk("s", 300); G.chk("j", 300)
    G.paso("a8 = 0"); G.paso("b8 = 0")
    G.paso("while a8 < 20:\n    a8 = a8 + 1\n    if a8 % 2 == 0:\n        continue\n    b8 = b8 + 1")
    G.chk("a8", 20); G.chk("b8", 10)
    G.paso("a8 = 0")
    G.paso("while True:\n    a8 = a8 + 3\n    if a8 > 20:\n        break")
    G.chk("a8", 21)
    G.paso("s = 0")
    G.paso("for i in range(4):\n    for k in range(4):\n        if k > i:\n            break\n        s = s + 1")
    G.chk("s", 10)
    for valor, esperado in ((1, 1), (3, 2), (5, 3), (9, 4)):
        G.paso(f"b8 = {valor}")
        G.paso("if b8 < 2:\n    c8 = 1\nelif b8 < 4:\n    c8 = 2\nelif b8 == 5:\n    c8 = 3\nelse:\n    c8 = 4")
        G.chk("c8", esperado)

    # ---- RB6: desbordes y plegado de constantes ----
    G = Grupo(6, "desborde (envolvimiento), negacion, plegado de constantes"); g.append(G)
    G.paso("a8 = 255"); G.paso("a16 = 0"); G.paso("a32 = 0")
    G.chk("a8 + 1", 0); G.chk("a16 - 1", 0xFFFF); G.chk("a32 - 1", M32)
    G.paso("b8 = 1"); G.chk("-b8", 255)
    G.paso("a16 = 200 + 100")                    # plegado activado (por defecto): aritmetica exacta
    G.paso("plegado = off")
    G.paso("b16 = 200 + 100")                    # plegado desactivado: se calcula en el PIC con envolvimiento a 8 bits
    G.paso("plegado = on")
    G.chk("a16", 300); G.chk("b16", 44)

    # ---- RB7: integridad de memoria (se comprueba al final) ----
    G = Grupo(7, "integridad de variables (RAM) tras todo lo anterior"); g.append(G)
    G.chk("s1", 0xA5); G.chk("s2", 0x5AA5); G.chk("s3", 0xDEADBEEF)

    fuente = """# PRUEBA 1 - autoverificacion. Resultado: PORTB (RB0..RB7). Todos encendidos = todo correcto.
# RC0 parpadea al terminar (si no parpadea el programa se colgo). RC1 se enciende si PORTB = 0xFF.
fosc = 8mhz
trisb = 0
trisc = 0
latb = 0
latc = 0

u8 ok = 0
u8 a8 = 0
u8 b8 = 0
u8 c8 = 0
u16 a16 = 0
u16 b16 = 0
u32 a32 = 0
u32 b32 = 0
u16 s = 0
u8 s1 = 0xA5
u16 s2 = 0x5AA5
u32 s3 = 0xDEADBEEF

""" + "\n".join(x.texto() for x in g) + """
if latb == 0xFF:
    latc.1 = 1
while True:
    latc.0 = 1
    delay(250, ms)
    latc.0 = 0
    delay(250, ms)
"""
    return fuente, g


# =====================================================================================================
# PRUEBA 2: reloj y retardos (cronometro + osciloscopio)
# =====================================================================================================
def prueba2(fosc, loop_solo=False):
    fase1 = """# Fase 1 (cronometro): RC6 encendido 10 s, luego RC7 encendido 2.5 s
latc.6 = 1
delay(10, s)
latc.6 = 0
latc.7 = 1
delay(2500, ms)
latc.7 = 0
"""
    bucle = """# Fase 2 (osciloscopio): RC1 = onda cuadrada con retardos de 1000 ciclos; RC2 cambia cada 500 vueltas
u16 n = 0
while True:
    latc.1 = 1
    delay(1000, ciclos)
    latc.1 = 0
    delay(1000, ciclos)
    n = n + 1
    if n == 500:
        n = 0
        if latc.2 == 1:
            latc.2 = 0
        else:
            latc.2 = 1
"""
    return f"# PRUEBA 2 - reloj y retardos a {fosc}\nfosc = {fosc}\ntrisc = 0\nlatc = 0\n" + ("" if loop_solo else fase1) + bucle


# =====================================================================================================
# PRUEBA 3: entradas y salidas interactivas
# =====================================================================================================
def prueba3(retardo_ms=120):
    return f"""# PRUEBA 3 - entradas/salidas. Luz que recorre PORTB; RA0 cambia el sentido; RA1 se refleja en RC0.
fosc = 8mhz
trisb = 0
trisc = 0
trisa = 0xFF
latb = 0
latc = 0
u8 i = 0
while True:
    latb = 1 << i
    if porta.1 == 1:
        latc.0 = 1
    else:
        latc.0 = 0
    if porta.0 == 1:
        i = (i + 1) & 7
    else:
        i = (i - 1) & 7
    delay({retardo_ms}, ms)
"""


# =====================================================================================================
# Verificacion en el simulador
# =====================================================================================================
def verificar_prueba1(fuente):
    asm = compilar(fuente)
    ram, _ = simular(asm, max_pasos=40_000_000, max_ciclos=5_000_000)
    assert ram["LATB"] == 0xFF, f"prueba 1 en el simulador: LATB = {ram['LATB']:08b}"
    assert ram["LATC"] & 0b10, "RC1 debia encenderse"
    return asm


def verificar_prueba1_detecta_fallos(fuente):
    """Prueba negativa: si se altera un valor esperado, el LED del grupo debe quedar apagado."""
    malo = fuente.replace("((a8 + b8) == 207)", "((a8 + b8) == 208)", 1)
    assert malo != fuente
    ram, _ = simular(compilar(malo), max_pasos=40_000_000, max_ciclos=5_000_000)
    assert ram["LATB"] == 0xFE, f"el fallo forzado debia apagar solo RB0, LATB = {ram['LATB']:08b}"


def tiempos_prueba2(fosc_hz):
    """Duraciones (us) de RC1 en alto/bajo y su periodo, obtenidas simulando el bucle."""
    traza = []
    simular(compilar(prueba2("8mhz", loop_solo=True)), vigilar=["LATC"], traza=traza, max_ciclos=60_000, max_pasos=20_000_000)
    rc1 = [(t, v & 2) for t, _, v in traza if True]
    cambios = []
    prev = None
    for t, v in rc1:
        if prev is None or v != prev:
            cambios.append((t, v)); prev = v
    # duraciones en ciclos de instruccion entre cambios consecutivos (se ignoran las primeras vueltas)
    altos, bajos = [], []
    for (t0, v0), (t1, _) in zip(cambios[1:], cambios[2:]):
        (altos if v0 else bajos).append(t1 - t0)
    alto, bajo = max(set(altos), key=altos.count), max(set(bajos), key=bajos.count)
    us = 4e6 / fosc_hz
    return alto, bajo, alto * us, bajo * us, (alto + bajo) * us


def verificar_prueba3():
    for porta, esperado in ((0b00, [1, 128, 64, 32, 16, 8, 4, 2, 1]), (0b01, [1, 2, 4, 8, 16, 32, 64, 128, 1])):
        traza = []
        simular(compilar(prueba3(1)), ram_inicial={"PORTA": porta}, vigilar=["LATB"], traza=traza, max_ciclos=40_000)
        secuencia = [v for _, _, v in traza][:len(esperado)]
        assert secuencia == esperado, f"PORTA={porta:02b}: {secuencia}"
    for porta, rc0 in ((0b00, 0), (0b10, 1)):
        ram, _ = simular(compilar(prueba3(1)), ram_inicial={"PORTA": porta}, max_ciclos=20_000)
        assert ram["LATC"] & 1 == rc0, f"RA1={porta >> 1}: LATC={ram['LATC']}"


# =====================================================================================================
# Ensamblado
# =====================================================================================================
def ensamblar(nombre, fuente):
    s_path = os.path.join(AQUI, nombre + ".S")
    with open(os.path.join(AQUI, nombre + ".cas"), "w", encoding="utf-8") as f:
        f.write(fuente)
    avisos = []
    asm = compilar(fuente, avisos=avisos)
    with open(s_path, "w", encoding="utf-8") as f:
        f.write(asm)
    hex_path = os.path.join(AQUI, nombre + ".hex")
    salida, problemas = xc8.ensamblar(s_path, hex_path, AQUI)
    assert not problemas, f"{nombre}: {problemas}"
    assert not avisos, f"{nombre}: el compilador emitio avisos: " + "; ".join(str(a) for a in avisos)
    memoria = re.search(r"Program space\s+used\s+(\S+)\s+\(\s*(\d+)\)", salida)
    ram = re.search(r"Data space\s+used\s+\S+\s+\(\s*(\d+)\)", salida)
    for ext in (".d", ".i", ".sdb", ".sym", ".cmf", ".elf", ".lst", ".rlf", ".o", ".hxl", ".map"):
        p = os.path.join(AQUI, nombre + ext)
        if os.path.exists(p):
            os.remove(p)
    for sobrante in ("startup.lst", "startup.o", "startup.rlf", "startup.s", "startup.sdb"):
        p = os.path.join(AQUI, sobrante)
        if os.path.exists(p):
            os.remove(p)
    return int(memoria.group(2)), int(ram.group(1)), avisos


def main():
    print("Prueba 1: simulando la autoverificacion...")
    f1, grupos = prueba1()
    verificar_prueba1(f1)
    verificar_prueba1_detecta_fallos(f1)
    print("   ok: en el simulador PORTB = 0xFF y un fallo forzado apaga solo su LED")
    print("Prueba 3: simulando el sentido y el espejo de entradas...")
    verificar_prueba3()
    print("   ok")

    construcciones = [("prueba1_autoverificacion", f1), ("prueba3_entradas_salidas", prueba3())]
    for etiqueta, fosc in (("8MHz", "8mhz"), ("1MHz", "1mhz"), ("4MHz", "4mhz"), ("20MHz_HS", "20mhz"), ("48MHz_PLL", "48mhz")):
        construcciones.append((f"prueba2_reloj_{etiqueta}", prueba2(fosc)))
    resumen = {}
    for nombre, fuente in construcciones:
        flash, ram, avisos = ensamblar(nombre, fuente)
        resumen[nombre] = (flash, ram)
        print(f"   {nombre:32s} flash={flash:5d} B  RAM={ram:3d} B  avisos={len(avisos)}")

    print("\nTiempos esperados (simulados) de la prueba 2, RC1:")
    for etiqueta, hz in (("8MHz", 8_000_000), ("1MHz", 1_000_000), ("4MHz", 4_000_000), ("20MHz_HS", 20_000_000), ("48MHz_PLL", 48_000_000)):
        alto, bajo, ua, ub, up = tiempos_prueba2(hz)
        print(f"   {etiqueta:10s} alto={alto} ciclos ({ua:.1f} us)  bajo={bajo} ciclos ({ub:.1f} us)  periodo={up:.1f} us  f={1e6/up:.1f} Hz")
    return 0


if __name__ == "__main__":
    sys.exit(main())
