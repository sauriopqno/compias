from compias import compilar
from compias.sim_pic18 import simular

MASK = {"u8": 0xFF, "u16": 0xFFFF, "u32": 0xFFFFFFFF}
NB = {"u8": 1, "u16": 2, "u32": 4}


def leer(ram, nombre, tipo="u8"):
    """Valor de la variable de usuario 'nombre' (se guarda como V_nombre[_i]) en la RAM simulada."""
    n = NB[tipo]
    nombres = [f"V_{nombre}"] if n == 1 else [f"V_{nombre}_{i}" for i in range(n)]
    return sum(ram[x] << (8 * i) for i, x in enumerate(nombres))


def correr(src, **kw):
    """Compila y simula; devuelve la RAM final."""
    plegado = kw.pop("plegado", True)
    return simular(compilar(src, plegado=plegado), **kw)[0]


def chequear(src, esperados, **kw):
    """esperados: {(nombre, tipo): valor}."""
    ram = correr(src, **kw)
    for (nombre, tipo), valor in esperados.items():
        got = leer(ram, nombre, tipo)
        assert got == valor, f"{nombre}: obtenido {got}, esperado {valor}\n{src}"
