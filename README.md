# CompiAs

**Programa un PIC18F4550 con una sintaxis parecida a Python, en español, y mira el ensamblador que genera.**

[English version](https://github.com/sauriopqno/compias/blob/main/README.en.md) · [Referencia del lenguaje](https://github.com/sauriopqno/compias/blob/main/docs/lenguaje.md) · [Ensamblar y grabar](https://github.com/sauriopqno/compias/blob/main/docs/ensamblar_y_grabar.md) · [Limitaciones](https://github.com/sauriopqno/compias/blob/main/docs/limitaciones.md)

```python
# parpadeo.cas
fosc = 8mhz          # oscilador interno a 8 MHz, no hace falta cristal
trisb = 0            # RB0..RB7 como salidas

while True:
    latb.0 = 1
    delay(500, ms)
    latb.0 = 0
    delay(500, ms)
```

CompiAs traduce ese programa a ensamblador PIC18 legible y comentado (con la línea de tu código junto a cada
instrucción). Con MPLAB XC8, que es gratuito, ese ensamblador se convierte en el `.hex` que se graba en el chip.

El nombre viene de **compi**lador + **as**sembly (`as` es también el nombre clásico del ensamblador en Unix). El comando
es `compias` y los programas usan la extensión `.cas`.

> CompiAs es un proyecto independiente y no está afiliado a Microchip Technology Inc. PIC, MPLAB y XC8 son marcas
> registradas de Microchip.

## Para quién es

- **Estudiantes y profesores de microcontroladores**, que quieren concentrarse en entender el hardware (puertos,
  temporizado, aritmética de bits) sin pelearse con `#include`, bits de configuración ni sintaxis de C.
- **Aficionados** que quieren hacer un prototipo rápido con un PIC18F4550.
- Quien quiera **ver cómo se traduce un lenguaje de alto nivel a ensamblador**: la salida es texto legible y cada
  sentencia lleva su línea de origen.

No es una alternativa a C para productos comerciales: ver [Limitaciones](https://github.com/sauriopqno/compias/blob/main/docs/limitaciones.md).

## Estado

- Solo soporta el **PIC18F4550** (encapsulado de 40 pines).
- Las pruebas de [`pruebas_hardware/`](https://github.com/sauriopqno/compias/blob/main/pruebas_hardware/LEEME.md) (autoverificación de aritmética y control de flujo,
  entradas y salidas, y reloj con retardos) se ejecutaron en un **PIC18F4550 real** con resultado correcto.
- Versión `0.x`: el lenguaje puede cambiar entre versiones.

## Instalación

Necesitas Python 3.10 o superior (las pruebas corren en las versiones 3.10 a 3.14). Se instala desde
[PyPI](https://pypi.org/project/compias/), de preferencia dentro de un entorno virtual:

```sh
python -m venv .venv
. .venv/bin/activate          # en Windows: .venv\Scripts\activate
pip install compias
compias --version
```

Para trabajar sobre el código, clona el repositorio e instálalo en modo editable:
ver [CONTRIBUTING.md](https://github.com/sauriopqno/compias/blob/main/CONTRIBUTING.md).

## Primer programa en 5 minutos

1. Guarda el programa de arriba como `parpadeo.cas`.
2. Tradúcelo a ensamblador:
   ```sh
   compias parpadeo.cas -o parpadeo.S
   ```
3. Genera el `.hex` (necesita [MPLAB XC8 y el paquete del dispositivo](https://github.com/sauriopqno/compias/blob/main/docs/ensamblar_y_grabar.md), que son gratuitos):
   ```sh
   compias parpadeo.cas --hex parpadeo.hex
   ```
4. Graba `parpadeo.hex` en el PIC con MPLAB IPE y un programador (PICkit u otro).
5. Conecta un LED con su resistencia a **RB0 (pin 33)** y a GND.

El paso 3 no cambia nada del compilador: solo ejecuta `xc8-cc` por ti. Los pasos 1 y 2 funcionan sin XC8 instalado,
por ejemplo para estudiar el ensamblador generado.

## Qué incluye el lenguaje

| Categoría | Ejemplo |
|---|---|
| Variables de 8, 16 y 32 bits sin signo | `u8 a = 5`, `u16 b = 1000`, `u32 c = 4000000000` |
| Aritmética | `+ - * / % **`, negación `-x` |
| Bits y desplazamientos | `& \| ^ ~ << >>` |
| Comparación y lógica | `== != < > <= >=`, `and`, `or`, `not`, paréntesis |
| Control de flujo | `if / elif / else`, `while`, `for i in range(...)`, `break`, `continue` |
| Puertos y pines | `portb`, `latb`, `trisb`, `porta.2`, `latc.0 = 1` |
| Retardos exactos | `delay(500, ms)`, `delay(2, s)`, `delay(1000, ciclos)` |
| Reloj y fuses | `fosc = 8mhz`, `fosc = 48mhz`, `wdt = off`, `lvp = off` |
| Literales | `255`, `0xFF`, `0b1010`, `on`, `off`, `true`, `false` |

La [referencia del lenguaje](https://github.com/sauriopqno/compias/blob/main/docs/lenguaje.md) describe cada construcción, los tipos y la precedencia.
En [`examples/`](https://github.com/sauriopqno/compias/tree/main/examples) hay siete programas completos: parpadeo, botón y LED, semáforo, contador binario, luz que
recorre, cálculos de 32 bits y reloj de 48 MHz.

## Lo que hace por ti

El compilador se encarga de varios detalles del PIC18F4550 que suelen causar horas de depuración:

- **Reloj:** `fosc = 8mhz` elige el fuse correcto y escribe `OSCCON`. `fosc = 48mhz` configura `PLLDIV` y `CPUDIV` para
  un cristal de 20 MHz. `delay()` calcula los ciclos con esa frecuencia y es **exacto al ciclo de instrucción**.
- **Pines analógicos:** si el programa lee `PORTA` o `PORTE`, pone `ADCON1` en modo digital (sin eso esos pines leen 0).
- **Escritura a `LATx`:** `portb.0 = 1` escribe en `LATB`, para no corromper otros bits (el problema de
  lectura-modificación-escritura).
- **Avisos útiles:** escribir en un pin que nunca se configuró como salida, o en un pin que no existe en este chip
  (`RC3`) o es solo entrada (`RC4`, `RC5`, `RE3`):
  ```
  Aviso en linea 7, columna 9: El pin RC0 nunca se configura como salida: al reiniciar es una entrada, ...
              latc.0 = 1
              ^
  ```
- **Errores en español** con línea, columna y el punto exacto del problema.

## Tamaño y velocidad

Medido en el simulador del proyecto (palabras de programa y ciclos de instrucción):

| Operación | Palabras | Ciclos |
|---|---|---|
| `u8 + u8` | 10 | 10 |
| `u16 + u16` | 20 | 20 |
| `u32 + u32` | 40 | 40 |
| `u16 * u16` (resultado `u32`) | 99 | 99 |
| `u16 / u16` | 46 | 303 |
| `u32 / u32` | 84 | 917 |

Tamaños reales en flash con XC8 (incluyen el arranque, unos 8 bytes):

| Programa | Flash | RAM |
|---|---|---|
| `01_parpadeo` | 124 B | 7 B |
| `04_contador_binario` | 106 B | 9 B |
| `05_luz_que_recorre` | 336 B | 13 B |
| `06_calculos` (12! y Fibonacci en 32 bits) | 656 B | 32 B |

El código generado es **más grande y lento que el de un compilador de C optimizado** (estimo de 2 a 4 veces en
operaciones simples, aunque no lo he medido contra XC8). Para el uso al que apunta CompiAs, el PIC18F4550 tiene
32 KB de flash y esto casi nunca importa, pero conviene saberlo.

## Pruebas

```sh
pip install -e ".[test]"
pytest
```

La suite (unos 240 casos) compara contra Python el resultado de cientos de operaciones simuladas, verifica el
simulador contra los ejemplos del datasheet del PIC18F4550 y comprueba que todos los ejemplos hacen lo que dicen.
Las pruebas que necesitan XC8 se omiten si no está instalado (ver
[Ensamblar y grabar](https://github.com/sauriopqno/compias/blob/main/docs/ensamblar_y_grabar.md)).

## Estructura del repositorio

```
src/compias/            el compilador (compiler.py), el simulador (sim_pic18.py) y la llamada a XC8 (xc8.py)
examples/             programas de ejemplo (.cas)
docs/                 referencia del lenguaje, guia de ensamblado y limitaciones
tests/                suite de pytest
pruebas_hardware/     programas y guia para probar en un PIC real
```

## Contribuir

Los reportes de errores, las ideas y los programas de ejemplo son bienvenidos. Mira
[CONTRIBUTING.md](https://github.com/sauriopqno/compias/blob/main/CONTRIBUTING.md) para saber cómo está organizado el código y cómo correr las pruebas.

## Licencia

[MIT](https://github.com/sauriopqno/compias/blob/main/LICENSE). El datasheet del PIC18F4550 y las herramientas XC8 son de Microchip y no se distribuyen aquí:
descárgalos de [microchip.com](https://www.microchip.com).
