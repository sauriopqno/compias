# Limitaciones

CompiAs está en una versión temprana (`0.1.0`). Esta es la lista de lo que **no** hace hoy, para que sepas si te sirve
antes de empezar.

## Dispositivo

- **Solo el PIC18F4550** (40 pines). El compilador escribe `PROCESSOR 18F4550` y los nombres de fuses de ese chip. Otros
  PIC18 (18F2550, 18F4455, 18F45K50...) no están soportados ni probados.
- El soporte de reloj con cristal y PLL **supone un cristal de 20 MHz** (`fosc = 24mhz`, `32mhz` o `48mhz`). Otros
  cristales con PLL requieren otro `PLLDIV` que aún no se calcula.

## Lenguaje

No existen:

- Funciones, subrutinas ni interrupciones.
- Números con signo (`i8`, `i16`, `i32`), decimales (`float`), caracteres ni cadenas, y arreglos.
- Periféricos con soporte de alto nivel: ADC, PWM, UART, I²C, SPI, temporizadores, USB. Se pueden manejar a mano
  escribiendo sus registros, pero solo los puertos (`porta`..`porte`, `lata`..`late`, `trisa`..`trise`) tienen nombre en
  el lenguaje.
- Paso en `range()` (`range(0, 10, 2)`), `else` en bucles, ni encadenar comparaciones (`a < b < c`).
- Asignar una variable a un pin (`latb.0 = x`): solo acepta constantes `0`, `1`, `on`, `off`, `true`, `false`.

Comportamientos que sorprenden:

- Una variable sin declarar toma el tipo del primer valor (`x = 5` es `u8`) y los valores mayores se truncan. Declara el
  tipo.
- Todas las operaciones envuelven al ancho del tipo (no hay detección de desbordamiento).
- `u32 * u32` y `**` se truncan a 32 bits.
- El plegado de constantes (activado por defecto) puede dar un resultado distinto al de calcular lo mismo con variables.
  Ver [`plegado`](lenguaje.md#plegado-de-constantes).

## Memoria

- Todas las variables y temporales van en la *Access RAM* baja: **96 bytes** en total (el PIC18F4550 tiene 2048 bytes de
  RAM, pero no se usan). Cuatro de esos bytes son el acumulador y otros son temporales de las expresiones y de los
  retardos. Un programa que excede ese límite da un error de compilación.
- No se controla en qué dirección de la flash queda el código (XC8 lo coloca al final de la memoria de programa).
- Los bits de configuración que CompiAs no define (protección de código, `PWRT`, `BOR`, `DEBUG`...) usan su valor por
  defecto.

## Eficiencia

El código generado es más grande y lento que el de un compilador de C optimizado. Cada sentencia se traduce por
separado: no hay propagación de constantes entre sentencias, asignación de registros ni eliminación de código muerto,
y los valores pasan por un acumulador en RAM. Medido en el simulador del proyecto:

| Operación | Palabras | Ciclos |
|---|---|---|
| `u8 + u8` | 10 | 10 |
| `u16 + u16` | 20 | 20 |
| `u32 + u32` | 40 | 40 |
| `u8 * u8` | 34 | 34 |
| `u16 * u16` | 99 | 99 |
| `u8 / u8` | 27 | 108 |
| `u16 / u16` | 46 | 303 |
| `u32 / u32` | 84 | 917 |

Un bucle `for i in range(100): s = s + i` cuesta unos 32 ciclos por vuelta. No se ha medido contra XC8; una estimación
razonable es que el código simple es de 2 a 4 veces más grande y lento que el de C con optimización.

## Verificación

- Las pruebas de hardware cubren un solo PIC18F4550 (ver [`pruebas_hardware/`](../pruebas_hardware/LEEME.md)).
- El simulador del proyecto implementa solo las 29 instrucciones que genera el compilador, y se comprobó contra los
  ejemplos del datasheet. No es un simulador de propósito general.
- Se prueba con MPLAB XC8 v4.00 y el DFP `PIC18Fxxxx 1.7.171`. Otras versiones pueden cambiar la sintaxis aceptada.

## Alcance del proyecto

CompiAs apunta a la enseñanza y a los prototipos. Para un producto comercial, o para un proyecto que necesite USB,
interrupciones o periféricos, usa [MPLAB XC8](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/xc8)
en C.
