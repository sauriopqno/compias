"""
Utilidades para ensamblar con MPLAB XC8 (xc8-cc), la herramienta gratuita de Microchip.

CompiAs genera ensamblador; para obtener el .hex que se graba en el PIC hace falta XC8 y el paquete de soporte del
dispositivo (DFP). Variables de entorno opcionales:
  XC8_CC    ruta a xc8-cc            (por defecto: se busca en PATH y en /opt/microchip/xc8/*/bin)
  MCHP_DFP  ruta a la carpeta 'xc8' del DFP PIC18Fxxxx   (por defecto: ~/mchp_packs/PIC18Fxxxx_DFP/xc8)
"""
import glob
import os
import shutil
import subprocess
import tempfile

DISPOSITIVO = "18F4550"


class XC8NoDisponible(RuntimeError):
    pass


def localizar_xc8():
    """Ruta a xc8-cc, o None si no se encuentra."""
    ruta = os.environ.get("XC8_CC")
    if ruta:
        return ruta if os.path.exists(ruta) else None
    en_path = shutil.which("xc8-cc")
    if en_path:
        return en_path
    candidatos = sorted(glob.glob("/opt/microchip/xc8/*/bin/xc8-cc") +
                        glob.glob("C:/Program Files/Microchip/xc8/*/bin/xc8-cc.exe"))
    return candidatos[-1] if candidatos else None


def localizar_dfp():
    """Carpeta 'xc8' del DFP PIC18Fxxxx, o None si no existe."""
    ruta = os.environ.get("MCHP_DFP") or os.path.expanduser("~/mchp_packs/PIC18Fxxxx_DFP/xc8")
    return ruta if os.path.isdir(ruta) else None


def disponible():
    return localizar_xc8() is not None and localizar_dfp() is not None


def ensamblar(archivo_asm, archivo_hex, directorio_trabajo=None):
    """
    Ensambla y enlaza archivo_asm con xc8-cc y escribe archivo_hex.
    Devuelve (salida_completa, problemas): problemas son los errores/advertencias reales. Los avisos (1311)
    de bits de configuracion que el programa no define (usan su valor por defecto) se descartan.
    Lanza XC8NoDisponible si falta xc8-cc o el DFP.
    """
    xc8, dfp = localizar_xc8(), localizar_dfp()
    if not xc8 or not dfp:
        raise XC8NoDisponible("No se encontro xc8-cc o el DFP PIC18Fxxxx (ver XC8_CC y MCHP_DFP en docs/ensamblar_y_grabar.md)")
    r = subprocess.run([xc8, f"-mcpu={DISPOSITIVO}", f"-mdfp={dfp}", archivo_asm, "-o", archivo_hex],
                       capture_output=True, text=True, cwd=directorio_trabajo, stdin=subprocess.DEVNULL, timeout=300)
    salida = r.stdout + r.stderr
    problemas = [l for l in salida.splitlines()
                 if ("error" in l.lower() or "warning" in l.lower()) and "(1311)" not in l]
    if r.returncode != 0 and not problemas:
        problemas = [l for l in salida.splitlines() if l.strip()]
    return salida, problemas


def ensamblar_texto(nombre, asm):
    """Ensambla texto en un directorio temporal. Devuelve (salida, problemas, resumen de memoria)."""
    with tempfile.TemporaryDirectory() as d:
        ruta = os.path.join(d, nombre + ".S")
        with open(ruta, "w", encoding="utf-8") as f:
            f.write(asm)
        salida, problemas = ensamblar(ruta, os.path.join(d, nombre + ".hex"), d)
    resumen = next((l.strip() for l in salida.splitlines() if "Program space" in l), "")
    return salida, problemas, resumen
