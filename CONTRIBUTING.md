# Contribuir a CompiAs

¡Gracias por el interés! Los reportes de errores, las preguntas y los programas de ejemplo son bienvenidos.

## Reportar un problema

Abre un *issue* con:

1. El programa `.cas` (lo más corto que reproduzca el problema).
2. Lo que esperabas y lo que pasó (mensaje del compilador, ensamblador generado o comportamiento en el chip).
3. La versión de CompiAs (`compias --version`), de Python, y si ensamblaste con XC8, su versión.

Si algo falló en un PIC real, indica el montaje (reloj, cristal, qué pines tienes conectados).

## Preparar el entorno

```sh
git clone https://github.com/sauriopqno/compias.git
cd compias
python -m venv .venv && . .venv/bin/activate
pip install -e ".[test]"
pytest
```

Las pruebas que necesitan MPLAB XC8 (`pytest -m xc8`) se omiten si no lo tienes instalado; ver
[Ensamblar y grabar](docs/ensamblar_y_grabar.md). El resto debe pasar siempre.

## Cómo está organizado el código

| Archivo | Qué hace |
|---|---|
| `src/compias/compiler.py` | Gramática (lark), generación de ensamblador, errores y avisos, y la línea de comandos |
| `src/compias/sim_pic18.py` | Simulador mínimo del PIC18: solo las instrucciones que genera el compilador |
| `src/compias/xc8.py` | Llamada a `xc8-cc` para obtener el `.hex` |
| `tests/` | Pruebas con `pytest` |
| `pruebas_hardware/` | Programas y guía para probar en un PIC real |

Ideas básicas del compilador (están explicadas en los comentarios de `compiler.py`):

- La gramática se transforma sentencia por sentencia. Cada expresión deja su resultado en un **acumulador de 4 bytes**
  (`ACC_0..ACC_3`) y usa temporales `TMPn_i` por nivel de anidamiento. Todo vive en la Access RAM del PIC.
- Las condiciones (`if`, `while`, `and`, `or`) se compilan como funciones que saltan a una etiqueta si son falsas, para no
  calcular un 0/1 cuando no hace falta.
- Los saltos de bucles y condiciones usan `GOTO` porque `BC`/`BNZ` solo alcanzan unas 127 instrucciones.

## Reglas para cambios

- **Una instrucción nueva en el ensamblador generado** debe agregarse al conjunto validado en
  `tests/test_simulador_datasheet.py` junto con una prueba contra el ejemplo del datasheet; la suite falla si el
  compilador emite una instrucción que no se verificó.
- **Una característica nueva del lenguaje** necesita pruebas en `tests/`, una explicación en
  `docs/lenguaje.md` y, si cambia el ensamblador, que `pytest -m xc8` siga pasando.
- Antes de usar un valor de un registro o un fuse, compruébalo en el datasheet del PIC18F4550 (DS39632E) o en el DFP;
  varios errores del proyecto vinieron de suponer nombres o comportamientos.
- Si cambias cómo se genera el ensamblador de los programas de `pruebas_hardware/`, vuelve a generarlos con
  `python pruebas_hardware/generar.py` y no los publiques como "probados en hardware" hasta repetir la prueba en el chip.

## Publicar una versión (para quien mantiene el proyecto)

Las versiones se publican en [PyPI](https://pypi.org/project/compias/) automáticamente al crear un *release* en GitHub
(workflow `.github/workflows/publicar.yml`, sin tokens). Cada número de versión se puede publicar **una sola vez**.

1. Cambia `__version__` en `src/compias/__init__.py` (es el único lugar donde está la versión) y haz commit en `main`.
2. Espera a que pasen las pruebas de GitHub Actions.
3. En GitHub: *Releases → Draft a new release*. Crea la etiqueta `v` + la versión (por ejemplo `v0.1.2`) y pulsa
   *Publish release*.
4. El workflow comprueba que la etiqueta coincide con `__version__`, corre las pruebas, construye el paquete y lo sube.
   Si algo falla, no se publica nada. Una casilla de *pre-release* marcada también evita la publicación.

Configuración única en PyPI (ya hecha si el proyecto lo tiene): *Manage → Publishing → Add a new publisher*, con
propietario `sauriopqno`, repositorio `compias`, workflow `publicar.yml` y entorno `pypi`.

## Estilo

Los mensajes al usuario y la documentación están en español. El código usa nombres en español para lo propio del
lenguaje (`compilar`, `ErrorCompilador`) y en inglés cuando viene de una librería.
