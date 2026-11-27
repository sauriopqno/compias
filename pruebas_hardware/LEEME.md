# Pruebas en el PIC18F4550 real

Tres pruebas cortas (unos 20 minutos en total) que cubren: reloj y retardos, aritmética de 8/16/32 bits,
comparaciones, control de flujo, memoria, y entradas/salidas. Los `.hex` ya incluyen los bits de configuración
(fuses). Antes de publicarlos, las pruebas se corrieron en el simulador y se ensamblaron con XC8 sin advertencias.
Después se ejecutaron en un PIC18F4550 real con el resultado esperado.

## Material

- PIC18F4550 con alimentación de 5 V y condensador de desacople. Pin MCLR (RE3/pin 1) con resistencia de 10 kΩ a +5 V.
- Programador (PICkit 3/4 o similar) con MPLAB IPE. **No uses un bootloader USB** si no sabes que respeta los bits de
  configuración: estas pruebas dependen de ellos.
- 8 LEDs con resistencia en **RB0..RB7** y LEDs en **RC0, RC1, RC2, RC6, RC7**.
  (Pines que no se pueden usar como salida en este chip: **RC3 no existe; RC4 y RC5 son solo entrada**.)
- 2 pulsadores en **RA0** y **RA1**, con resistencia de pull-down (o pull-up) a cada uno. No los dejes flotando.
- Cronómetro (el del celular sirve). Osciloscopio o frecuencímetro (solo para la prueba 2).
- Si tus LEDs encienden con nivel bajo (activos en bajo), lee "apagado" donde diga "encendido" y al revés.

## Conexiones (PIC18F4550, encapsulado PDIP de 40 pines)

| Pin | Nombre | Conexión |
|---|---|---|
| 1 | MCLR | Resistencia de 10 kΩ a +5 V (y a la línea MCLR/VPP del programador) |
| 11 y 32 | VDD | +5 V |
| 12 y 31 | VSS | GND |
| 2 | RA0 | Pulsador entre +5 V y el pin, con 10 kΩ del pin a GND (pull-down). Sin pulsar = 0 |
| 3 | RA1 | Igual que RA0 |
| 33 a 40 | RB0 a RB7 | LED en cada uno: pin → resistencia de 330 Ω a 1 kΩ → LED → GND |
| 15 | RC0 | LED con resistencia a GND |
| 16 | RC1 | LED con resistencia a GND (solo prueba 1 y 2) |
| 17 | RC2 | LED con resistencia a GND (solo prueba 2) |
| 25 y 26 | RC6 y RC7 | LED con resistencia a GND (solo prueba 2) |

- Cada pin de PORTB, de izquierda a derecha en el integrado: pin 33 = RB0, 34 = RB1, 35 = RB2, 36 = RB3, 37 = RB4,
  38 = RB5, 39 = RB6, 40 = RB7.
- Pon un condensador de 100 nF entre VDD y VSS, cerca del integrado.
- La prueba 3 no necesita cristal: usa el oscilador interno de 8 MHz.
- RB6 (PGC) y RB7 (PGD) también son las líneas de programación. Si el PICkit falla al programar, desconecta
  esos dos LEDs durante la grabación (o usa una resistencia de 1 kΩ o más) y vuelve a conectarlos.
- Con pull-up en lugar de pull-down (botón a GND y 10 kΩ a +5 V) todo funciona, pero la lógica de RA0/RA1 se invierte.

## Cómo grabar

1. MPLAB IPE: elegir `PIC18F4550`, conectar la herramienta, cargar el `.hex` y pulsar **Program**.
2. Marcar "Run" (o reiniciar la placa) para que arranque. Los fuses salen del propio `.hex`.

---

## Prueba 1: autoverificación (2 minutos)  `prueba1_autoverificacion.hex`

El PIC calcula muchas operaciones, las compara contra el valor correcto y enciende un LED por grupo.
Termina en unos 15 ms.

| LED | Qué comprueba | Cantidad de comprobaciones |
|---|---|---|
| RB0 | `u8`: + − × ÷ % & \| ^ ~ − << >> y `**` | 15 |
| RB1 | `u16`: lo mismo, acarreo y préstamo entre bytes, divisor grande | 17 |
| RB2 | `u32`: lo mismo, acarreo a través de 3 bytes, producto truncado a 32 bits | 20 |
| RB3 | Comparaciones `== != < > <= >=` con valores que difieren solo en el byte alto o bajo (108 casos) | 108 |
| RB4 | `and`, `or`, `not`, paréntesis, comparación usada como valor (0/1), `if x:` con `u8/u16/u32` | 15 |
| RB5 | `if/elif/else`, `for` (con `range(300)`), `while`, `break`, `continue`, bucles anidados | 12 |
| RB6 | Desborde (255+1 = 0, 0−1 = 65535 y 4294967295), negación, plegado de constantes encendido/apagado | 6 |
| RB7 | Las variables guardadas al inicio **conservan su valor** tras todos los cálculos (la RAM no se pisa) | 3 |

**Resultado correcto:** los 8 LEDs de PORTB encendidos, **RC1 encendido** y **RC0 parpadeando** (250 ms encendido,
250 ms apagado).

| Lo que ves | Qué significa |
|---|---|
| Todo apagado, RC0 no parpadea | No arrancó: revisa alimentación, MCLR, reloj o que el `.hex` se grabó con los fuses |
| Algunos LEDs de PORTB apagados, RC0 parpadea | Fallaron esos grupos (la tabla de arriba dice cuál). Anota cuáles |
| RC0 no parpadea pero hay LEDs encendidos | El programa se colgó después del último grupo que encendió su LED |
| Todo bien salvo RB7 | Hay una variable que se corrompió: es el fallo más importante de reportar |

---

## Prueba 3: entradas y salidas (3 minutos)  `prueba3_entradas_salidas.hex`

- Un solo LED de PORTB se enciende y recorre los 8 pines, un paso cada 120 ms (una vuelta ≈ 1 s).
- **RA0** cambia el sentido. Con RA0 en nivel alto la luz va **RB0 → RB1 → … → RB7 → RB0**; con RA0 en nivel bajo va
  **RB0 → RB7 → RB6 → … → RB1 → RB0**. Pulsa y suelta el botón para ver los dos sentidos (cuál nivel corresponde a
  "pulsado" depende de si usas pull-up o pull-down).
- **RC0** sigue el nivel de **RA1**: alto en RA1 enciende RC0, bajo lo apaga.

Qué demuestra: lectura de pines que arrancan como analógicos (el compilador pone `ADCON1 = 0x0F`), escritura de un
registro completo (`latb = 1 << i`), aritmética con envolvimiento (`(i - 1) & 7`), `if/else` con entradas.
Si RA0/RA1 no tienen ningún efecto, el fallo está en la lectura de pines digitales (`ADCON1`).

---

## Prueba 2: reloj y retardos (10 minutos)  `prueba2_reloj_8MHz.hex`

Usa el oscilador interno a 8 MHz (no necesita cristal).

**Fase 1, cronómetro (el que más importa):**

1. Al energizar, **RC6 se enciende 10 s** y luego se apaga. Cronométralo.
2. Después **RC7 se enciende 2,5 s** y se apaga.

Esperado: 10,0 s y 2,5 s con una tolerancia de **±2 %** a 25 °C y 5 V (el oscilador interno del PIC lo garantiza así;
sube a ±5 % con temperatura extrema). Es decir, 9,8 a 10,2 s. Mide a mano con un par de repeticiones (reinicia con MCLR).
Esto prueba los retardos en `s` y `ms` con los tres contadores anidados y la configuración de `OSCCON`.

**Conexión del osciloscopio para la fase 2**

- Canal 1: punta en **RC1 (pin 16)**. Canal 2 (opcional): punta en **RC2 (pin 17)**.
- Pinza de tierra de cada punta en **VSS (pin 12 o 31)**, lo más corta posible. Tierra común con la fuente del PIC.
- Punta en **x10**, acoplamiento **DC**, y compensa la punta antes (con la señal de calibración del equipo).
- Si los LEDs de RC1 y RC2 están conectados, déjalos: no afectan la medida. Si usas sondas de x1, quítalos.
- La fase 2 empieza **12,5 s después de energizar** (termina la fase 1). Para repetir sin esperar, no hay atajo: reinicia
  con MCLR y espera, o dispara en modo "single/normal" y deja correr.

Ajustes del osciloscopio:

| Señal | V/div | Base de tiempo | Disparo |
|---|---|---|---|
| RC1 (≈ 980 Hz) | 2 V | 200 µs/div (verás unas 5 divisiones por periodo) | Canal 1, flanco de subida, nivel 2,5 V |
| RC2 (cambia cada ≈ 0,51 s) | 2 V | 200 ms/div, o modo "roll" | Canal 2, flanco de subida, modo normal |

Con los cursores mide el tiempo en alto y en bajo de RC1 (o usa la medida automática de "ancho positivo/negativo"
y "frecuencia"). Si no tienes osciloscopio, un frecuencímetro o el multímetro en modo Hz en RC1 sirve: debe leer ≈ 980 Hz.

**Fase 2, osciloscopio (si tienes):** **RC1** es una onda cuadrada. Valores esperados (en ciclos exactos, tomados de la
simulación) para 8 MHz (1 ciclo = 0,5 µs):

| Medida | Esperado | Con ±2 % del oscilador |
|---|---|---|
| Tiempo en alto | 500,5 µs | 490 a 511 µs |
| Tiempo en bajo | 520,0 µs | 510 a 530 µs |
| Frecuencia | 980 Hz | 960 a 1000 Hz |

El tiempo en bajo es 39 ciclos mayor que el alto porque ahí corre el contador del programa. **RC2** cambia de nivel cada
500 vueltas (cada ≈ 0,51 s, un parpadeo lento de ≈ 1 Hz).

Lo útil de la medición no es el valor absoluto sino la **relación**: bajo/alto = 1,039 y RC2 ≈ 500 × el periodo de RC1.
Eso no depende de la precisión del oscilador.

### Variantes opcionales de la prueba 2

Son el mismo programa con otro reloj. El cronómetro debe dar **los mismos 10 s y 2,5 s** en todas; solo cambia la
frecuencia de RC1. Úsalas solo si tienes el cristal indicado (si no, el PIC no arranca: es normal).

| Archivo | Reloj | RC1 alto / bajo / frecuencia |
|---|---|---|
| `prueba2_reloj_1MHz.hex` | Interno 1 MHz | 4004 µs / 4160 µs / 122,5 Hz |
| `prueba2_reloj_4MHz.hex` | Interno 4 MHz | 1001 µs / 1040 µs / 490 Hz |
| `prueba2_reloj_20MHz_HS.hex` | **Cristal de 20 MHz** (HS) | 200,2 µs / 208,0 µs / 2450 Hz |
| `prueba2_reloj_48MHz_PLL.hex` | **Cristal de 20 MHz** con PLL a 48 MHz | 83,4 µs / 86,7 µs / 5880 Hz |

Si tu cristal es de otra frecuencia (por ejemplo 8 o 12 MHz), cambia el valor de `fosc` en `generar.py` y
usa `fosc_tipo` si hace falta (ver [la referencia del lenguaje](../docs/lenguaje.md#reloj)).

---

## Orden recomendado y qué anotar

1. Prueba 1 (LEDs RB0..RB7, RC0, RC1).
2. Prueba 3.
3. Prueba 2 fase 1 (cronómetro), luego fase 2 si hay osciloscopio.
4. Variantes opcionales de reloj, si hay tiempo.

Anota para reportar un problema en el repositorio: qué LEDs de la prueba 1 quedaron apagados, si RC0 parpadea, los tiempos del cronómetro
(10 s y 2,5 s), el comportamiento de RA0/RA1 en la prueba 3 y, si mediste, las formas de onda de RC1.

## Regenerar

`.venv/bin/python pruebas_hardware/generar.py` vuelve a crear los `.cas` (fuentes), `.S` y `.hex`, y los verifica en el
simulador.
