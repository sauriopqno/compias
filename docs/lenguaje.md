# Referencia del lenguaje

Un programa CompiAs es un archivo de texto (`.cas`) con una sentencia por línea. Los bloques (`if`, `while`, `for`) se
indican con dos puntos y sangría, como en Python; cualquier sangría consistente sirve (espacios o tabuladores). Los
comentarios empiezan con `#`. Las mayúsculas y minúsculas no importan: `Latb.0 = ON` y `latb.0 = on` son lo mismo.

Cada ejemplo de esta página se puede probar con `compias programa.cas`.

## Tipos y variables

Hay tres tipos de enteros **sin signo**:

| Tipo | Bits | Rango |
|---|---|---|
| `u8` | 8 | 0 a 255 |
| `u16` | 16 | 0 a 65 535 |
| `u32` | 32 | 0 a 4 294 967 295 |

```python
u8 contador = 0
u16 umbral = 1000
u32 total = 4000000000
```

- Las variables son **globales y estáticas** (viven en la RAM del PIC desde el arranque). No hay funciones ni ámbitos.
- Una variable sin declarar toma el tipo del primer valor que se le asigna: `x = 5` crea un `u8`. Si más adelante
  guardas `300` en ella, se **trunca a 8 bits** (queda 44). **Declara el tipo cuando el valor pueda crecer.**
- Usar una variable antes de asignarla es un error.
- Los nombres usan letras, números y `_`, y no pueden empezar con un número. No pueden coincidir con una palabra
  reservada (abajo) ni con un registro (`porta`, `latb`, `trisc`...).

### Desbordamiento

Las operaciones envuelven al ancho del tipo, como el hardware: `u8 x = 255` y `x = x + 1` deja `x = 0`; `0 - 1` en `u32`
da 4 294 967 295.

## Literales

| Forma | Ejemplo |
|---|---|
| Decimal | `255` |
| Hexadecimal | `0xFF` |
| Binario | `0b10101010` |
| Estado de pin | `on`, `off`, `true`, `false` (valen 1, 0, 1 y 0) |

Un literal toma el tipo más pequeño donde cabe (`200` es `u8`, `300` es `u16`, `70000` es `u32`). Los literales
mayores de 4 294 967 295 son un error.

## Operadores

De menor a mayor precedencia:

| Nivel | Operadores |
|---|---|
| 1 | `or` |
| 2 | `and` |
| 3 | `not` |
| 4 | `==  !=  <  >  <=  >=` (no se pueden encadenar: `1 < a < 3` es un error) |
| 5 | `\|` |
| 6 | `^` |
| 7 | `&` |
| 8 | `<<  >>` |
| 9 | `+  -` |
| 10 | `*  /  %` |
| 11 | `-x` (negación), `~x` (complemento a uno) |
| 12 | `**` (asociativo por la derecha: `2 ** 3 ** 2 = 512`) |

Los paréntesis agrupan. Un resultado de comparación o de `and`/`or`/`not` vale 0 o 1 y se puede usar como número:
`u8 r = (a < b) + (b < c)`.

### Ancho del resultado

| Operación | Tipo del resultado |
|---|---|
| `+ - / % & \| ^` | el del operando más ancho |
| `*` | el doble del operando más ancho: `u8 * u8` da `u16`, `u16 * u16` da `u32`, `u32 * u32` da `u32` (se trunca) |
| `**` | siempre `u32` |
| `<< >>` | el del operando izquierdo (si es un literal, `u32`). Desplazar una cantidad igual o mayor que el ancho da 0 |
| `-x`, `~x` | el del operando |
| comparaciones, `and`, `or`, `not` | `u8` (0 o 1) |

La cantidad de un desplazamiento solo usa el byte bajo del valor. Dividir o sacar el módulo entre cero **en ejecución**
no falla: `x / 0` da todos los bits en 1 y `x % 0` da `x`. Si el divisor es un literal 0, es un error de compilación.

## Sentencias

### Declaración y asignación

```python
u16 a = 100          # declara y asigna
a = a + 1            # asigna
```

### Registros y pines

Los registros de puertos son `porta` a `porte` (lectura de pines), `lata` a `late` (valor de salida) y `trisa` a
`trise` (dirección: bit en 0 = salida, 1 = entrada).

```python
trisb = 0            # todo PORTB como salida
latb = 0b10100101    # escribe los 8 bits
u8 x = portb         # lee los 8 bits
latb.3 = 1           # pone en 1 el pin RB3
u8 b = portb.3       # lee un pin: da 0 o 1
```

- **La asignación a un pin solo acepta `0`, `1`, `on`, `off`, `true` o `false`**, no una variable. Para depender de un
  valor usa un `if`:
  ```python
  if x == 1:
      latb.0 = 1
  else:
      latb.0 = 0
  ```
- Las escrituras a `portx` se convierten en escrituras a `latx`. Es lo correcto: escribir en el puerto directamente
  puede alterar otros bits (ver la nota de lectura-modificación-escritura del datasheet).
- Si el programa lee `porta` o `porte` (o `portb` con `pbaden = on`), el compilador pone `ADCON1 = 0x0F` al inicio para
  que esos pines sean digitales.
- Pines que existen en el PIC18F4550 de 40 pines: `RA0..RA6`, `RB0..RB7`, `RC0..RC2` y `RC4..RC7`, `RD0..RD7` y
  `RE0..RE3`. `RC4`, `RC5` y `RE3` son solo entrada; `RC3` no existe.

### `if`, `elif`, `else`

```python
if t < 100:
    latb = 1
elif t < 200:
    latb = 2
else:
    latb = 4
```

La condición puede ser cualquier expresión: es verdadera si es distinta de cero (`if x:` con un `u32` revisa los cuatro
bytes).

### `while`

```python
while porta.0 == 0:
    latb.0 = 1
```

`while True:` es un bucle infinito (no genera ninguna comprobación).

### `for`

```python
for i in range(10):          # 0, 1, ... 9
    s = s + i
for j in range(3, 8):        # 3, 4, ... 7
    latb = j
```

- No hay paso (`range` acepta uno o dos argumentos).
- El límite se evalúa **una sola vez**, antes del bucle.
- La variable del bucle se crea sola, con el tipo que necesita el rango (por ejemplo `u16` si el límite es 300), y sigue
  existiendo después. Si ya existe con un tipo demasiado pequeño, es un error.

### `break` y `continue`

Funcionan dentro de `while` y `for`, incluso anidados. Fuera de un bucle son un error.

### `delay`

```python
delay(500, ms)       # 500 milisegundos
delay(2, s)          # 2 segundos
delay(1000, ciclos)  # 1000 ciclos de instruccion
```

La cantidad debe ser un número literal. El retardo es **exacto al ciclo de instrucción** para la frecuencia
declarada con `fosc` (un ciclo de instrucción son 4 ciclos de reloj). `fosc` debe ir **antes** del primer `delay`.

## Configuración del chip

| Sentencia | Efecto |
|---|---|
| `fosc = 8mhz` | Frecuencia del reloj. Elige el fuse y configura el oscilador (ver abajo). También `khz` y `hz` |
| `fosc_tipo = HS` | Fuerza un fuse `FOSC` (útil si tienes un cristal externo de 8 MHz, por ejemplo) |
| `wdt = on` / `off` | Perro guardián (por defecto `off`) |
| `lvp = on` / `off` | Programación por bajo voltaje (por defecto `off`) |
| `pbaden = on` / `off` | Pines de PORTB analógicos al reiniciar (por defecto `off`) |
| `mclre = on` / `off` | El pin MCLR funciona como reset (por defecto `on`) |
| `plegado = on` / `off` | Cálculo de constantes en compilación (ver abajo) |

### Reloj

| Frecuencia pedida | Configuración |
|---|---|
| 8, 4, 2, 1 MHz, 500, 250 o 125 kHz | Oscilador interno (`INTOSC_EC`), escribe `OSCCON`. No necesita cristal |
| 24, 32 o 48 MHz | Cristal externo de **20 MHz** con PLL (`HSPLL_HS`, `PLLDIV = 5`, `CPUDIV` según la frecuencia) |
| Otra hasta 20 MHz | Cristal externo: `HS` (más de 4 MHz) o `XT_XT` (hasta 4 MHz) |
| Sin `fosc` | 8 MHz, oscilador interno |

Valores válidos de `fosc_tipo`: `HS`, `HSPLL_HS`, `XT_XT`, `XTPLL_XT`, `EC_EC`, `ECIO_EC`, `ECPLL_EC`, `ECPLLIO_EC`,
`INTOSC_HS`, `INTOSC_XT`, `INTOSC_EC`, `INTOSCIO_EC`. Con PLL solo está soportado `HSPLL_HS`.

### Plegado de constantes

Por defecto, las operaciones entre constantes se calculan al compilar con aritmética exacta de Python:
`u16 y = 200 + 100` guarda 300 y no genera ninguna suma. Es una optimización, pero cambia el resultado respecto a
calcular lo mismo con variables (donde `u8 + u8` envuelve a 8 bits y daría 44). Con `plegado = off` todo se calcula en
el PIC, con el mismo ancho y desbordamiento que las variables. Tiene efecto desde esa línea hacia abajo y se puede
volver a activar con `plegado = on`. También existen `compias --sin-plegado` y `compilar(fuente, plegado=False)`.

## Palabras reservadas

`u8 u16 u32 if elif else while for in range break continue and or not on off true false delay wdt lvp pbaden mclre
fosc fosc_tipo plegado` y los nombres de registros (`porta`..`porte`, `lata`..`late`, `trisa`..`trise`).

## Avisos y errores

El compilador distingue:

- **Errores** (no se genera código): sintaxis, variable sin declarar, literal fuera de rango, `break` fuera de un bucle,
  frecuencia o `fosc_tipo` imposibles, división entre un cero literal, más RAM de la disponible.
- **Avisos** (se genera el código): escribir un pin que no se configuró como salida con `trisx`, o un pin inexistente
  o solo de entrada.

Ambos indican línea y columna y muestran la línea del programa con un `^` en el punto del problema.

## Qué genera

Cada sentencia deja un comentario `; [linea N] <tu código>` en el ensamblador. Las variables aparecen como `V_nombre`
(`V_nombre_0`, `V_nombre_1`... para los bytes de un `u16` o `u32`, el 0 es el menos significativo). Las expresiones se
evalúan en un acumulador de 4 bytes (`ACC_0..ACC_3`) y temporales (`TMPn_i`); todo vive en la *Access RAM* del PIC.
