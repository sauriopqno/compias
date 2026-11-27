# CompiAs

**Program a PIC18F4550 with a Python-like syntax and read the assembly it generates.**

[Español](README.md) · Language reference, build guide and limitations are in [`docs/`](docs/) (Spanish).

```python
# blink.cas
fosc = 8mhz          # internal oscillator at 8 MHz, no crystal needed
trisb = 0            # RB0..RB7 as outputs

while True:
    latb.0 = 1
    delay(500, ms)
    latb.0 = 0
    delay(500, ms)
```

CompiAs translates that program into readable PIC18 assembly, with your source line next to every instruction. MPLAB
XC8, which is free, turns the assembly into the `.hex` file you flash on the chip.

The name comes from **compi**ler + **as**sembly (`as` is also the classic Unix assembler). The command is `compias`
and programs use the `.cas` extension.

> CompiAs is an independent project and is not affiliated with Microchip Technology Inc. PIC, MPLAB and XC8 are
> registered trademarks of Microchip.

## Who it is for

Students and teachers of microcontroller courses, hobbyists prototyping with a PIC18F4550, and anyone who wants to see
how a high-level language maps to assembly. It is **not** an alternative to C for commercial products; see
[Limitations](docs/limitaciones.md) (Spanish).

## Status

- **PIC18F4550 only** (40-pin package).
- The tests in [`pruebas_hardware/`](pruebas_hardware/LEEME.md) (arithmetic and control-flow self-check, I/O, clock and
  delays) were run on a **real PIC18F4550** with correct results.
- Version `0.x`: the language may change between versions. The documentation and the compiler messages are in Spanish.

## Install

Python 3.10 or later (the tests run on 3.10 to 3.14). Install from [PyPI](https://pypi.org/project/compias/), preferably
inside a virtual environment:

```sh
python -m venv .venv
. .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install compias
compias --version
```

To work on the code, clone the repository and install it in editable mode: see [CONTRIBUTING.md](CONTRIBUTING.md).

## First program

```sh
compias blink.cas -o blink.S        # translate to assembly (no extra tools needed)
compias blink.cas --hex blink.hex   # also build the .hex (needs MPLAB XC8 and the device pack)
```

Install XC8 and the PIC18Fxxxx device pack as described in [Build and flash](docs/ensamblar_y_grabar.md) (Spanish),
then program `blink.hex` with MPLAB IPE and a programmer. Connect an LED with a resistor to RB0 (pin 33).

## What the language has

| | |
|---|---|
| Unsigned 8/16/32-bit variables | `u8`, `u16`, `u32` |
| Arithmetic and bit operations | `+ - * / % **`, `& \| ^ ~ << >>` |
| Conditions | `== != < > <= >=`, `and`, `or`, `not` |
| Control flow | `if/elif/else`, `while`, `for i in range(...)`, `break`, `continue` |
| Ports and pins | `portb`, `latb`, `trisb`, `porta.2`, `latc.0 = 1` |
| Cycle-exact delays | `delay(500, ms)`, `delay(2, s)`, `delay(1000, ciclos)` |
| Clock and fuses | `fosc = 8mhz`, `fosc = 48mhz`, `wdt = off` |

The compiler handles several PIC18F4550 details for you: it selects the oscillator fuse and writes `OSCCON`, sets
`ADCON1` to digital when you read `PORTA`/`PORTE`, writes to `LATx` instead of `PORTx`, and warns when you drive a pin
that was never configured as an output (or a pin that does not exist on this chip).

See [`examples/`](examples/) for seven complete programs (blink, button, traffic light, binary counter, scanner,
32-bit math, 48 MHz clock).

## Tests

```sh
pip install -e ".[test]"
pytest
```

About 240 cases: simulated arithmetic checked against Python, the simulator checked against the PIC18F4550 datasheet
examples, and every example program. The tests that need XC8 are skipped when it is not installed.

## License

[MIT](LICENSE). The PIC18F4550 datasheet and the XC8 tools belong to Microchip and are not distributed here.
