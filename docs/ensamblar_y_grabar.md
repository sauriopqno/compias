# Ensamblar y grabar

CompiAs genera **ensamblador** (`.S`). Para obtener el archivo `.hex` que se graba en el PIC hace falta el ensamblador
de Microchip, que viene con **MPLAB XC8** (gratuito). Los pasos de esta página se probaron con XC8 v4.00 y el paquete
`PIC18Fxxxx_DFP 1.7.171` en Linux.

Si solo quieres ver el ensamblador (por ejemplo para estudiarlo), no necesitas instalar nada de esto: `compias programa.cas`
lo imprime y `compias programa.cas -o programa.S` lo guarda.

## 1. Instalar MPLAB XC8

Descárgalo de la [página de MPLAB XC8](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/xc8)
de Microchip. Es gratuito: según la
[guía de instalación de Microchip](https://developerhelp.microchip.com/xwiki/bin/view/software-tools/xc8/install/),
desde julio de 2026 los compiladores XC no tienen restricciones de licencia. No hace falta MPLAB X IDE para compilar,
pero sí es útil para grabar (MPLAB IPE viene incluido con MPLAB X).

En Linux queda en `/opt/microchip/xc8/<versión>/bin/xc8-cc`; en Windows, en `C:\Program Files\Microchip\xc8\<versión>\bin`.

## 2. Instalar el paquete del dispositivo (DFP)

XC8 v4 no incluye los archivos del PIC18F4550: se descargan aparte. Es un `.atpack`, que es un archivo zip.

1. Descarga `Microchip.PIC18Fxxxx_DFP.<versión>.atpack` desde
   [packs.download.microchip.com](https://packs.download.microchip.com/) (la `1.7.171` es la que se probó).
2. Descomprímelo en `~/mchp_packs/PIC18Fxxxx_DFP` (en Linux: `unzip Microchip.PIC18Fxxxx_DFP.1.7.171.atpack -d ~/mchp_packs/PIC18Fxxxx_DFP`).
   Debe quedar la carpeta `~/mchp_packs/PIC18Fxxxx_DFP/xc8`.

## 3. Generar el `.hex`

```sh
compias programa.cas --hex programa.hex
```

CompiAs busca `xc8-cc` en el `PATH` y en las carpetas de instalación habituales, y el DFP en
`~/mchp_packs/PIC18Fxxxx_DFP/xc8`. Si los instalaste en otro sitio, indícalos con variables de entorno:

```sh
export XC8_CC=/ruta/a/xc8-cc
export MCHP_DFP=/ruta/a/PIC18Fxxxx_DFP/xc8
```

El comando equivalente, sin usar CompiAs para el segundo paso, es:

```sh
compias programa.cas -o programa.S
xc8-cc -mcpu=18F4550 -mdfp=$HOME/mchp_packs/PIC18Fxxxx_DFP/xc8 programa.S -o programa.hex
```

Al ensamblar puede aparecer `warning: (1311) missing configuration setting for config word ...`. Es normal: son bits
de configuración que CompiAs no define (protección de código, `PWRT`, `BOR`, etc.) y usan su valor por defecto.

## 4. Grabar en el PIC

1. Abre **MPLAB IPE**, elige el dispositivo `PIC18F4550` y tu herramienta (PICkit 3/4, ICD, etc.).
2. Carga `programa.hex` y pulsa **Program**.
3. Los **bits de configuración** (reloj, `WDT`, `LVP`, `PBADEN`, `MCLRE`) van dentro del `.hex`: no hay que ajustarlos
   a mano.

Si usas un **bootloader USB** en vez de un programador, comprueba que respeta los bits de configuración del `.hex`:
los programas de CompiAs dependen de ellos (por ejemplo el reloj).

## Conexiones mínimas del PIC18F4550

| Pin | Conexión |
|---|---|
| 1 (MCLR) | Resistencia de 10 kΩ a +5 V |
| 11 y 32 (VDD) | +5 V, con un condensador de 100 nF a GND cerca del integrado |
| 12 y 31 (VSS) | GND |
| 13 y 14 (OSC1 y OSC2) | Cristal y dos condensadores, solo si `fosc` usa cristal (`20mhz`, `48mhz`...) |

Con `fosc = 8mhz` (oscilador interno) no hace falta cristal.

RB6 (PGC) y RB7 (PGD) también son las líneas de programación: si el programador falla, desconecta lo que tengas en esos
pines durante la grabación.

## Problemas frecuentes

| Síntoma | Causa probable |
|---|---|
| `compias --hex` dice que no encuentra `xc8-cc` o el DFP | Falta instalarlos o indicar `XC8_CC` y `MCHP_DFP` |
| El LED no enciende | Falta `trisb = 0` (CompiAs avisa), o la polaridad del LED está al revés |
| Un pin leído como entrada siempre da 0 | Es un pin analógico: CompiAs lo pone en digital solo si el programa lo lee con `porta`, `porte` (o `portb` con `pbaden = on`) |
| El chip no arranca | Con `fosc = 20mhz` o `48mhz` hace falta un cristal de 20 MHz; con otros valores del reloj interno no |
| Los retardos duran distinto a lo esperado | El oscilador interno del PIC tiene una tolerancia de ±2 % a 25 °C (datasheet); un cristal es más preciso |
