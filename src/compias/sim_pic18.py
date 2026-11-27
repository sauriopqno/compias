"""Simulador mínimo de PIC18 (solo las instrucciones que genera el compilador) para verificar la aritmética."""
import re

DOS_PALABRAS = {"MOVFF", "GOTO"}


class Ram(dict):
    """Los registros de puertos no declarados valen 0; cualquier otro nombre inexistente es un error."""
    def __missing__(self, clave):
        if re.fullmatch(r"(PORT|LAT|TRIS)[A-E]|OSCCON|ADCON1|PRODL|PRODH", clave):
            return 0
        raise KeyError(clave)


def simular(asm, ram_inicial=None, max_pasos=5_000_000, w=0, c=0, z=0, devolver_estado=False,
            vigilar=None, traza=None, max_ciclos=None):
    """
    Devuelve (ram, ciclos); con devolver_estado=True devuelve (ram, ciclos, W, C, Z).
    vigilar/traza: nombres de registros a vigilar y lista donde se agregan (ciclos, nombre, valor) en cada cambio.
    max_ciclos: detiene la simulacion al alcanzar ese numero de ciclos (para programas que no terminan).
    """
    lineas, etiquetas, ram = [], {}, Ram()
    en_code = False
    for crudo in asm.splitlines():
        l = crudo.split(";")[0].strip()
        if not l:
            continue
        if l.upper().startswith("PSECT"):
            en_code = re.split(r"[ ,]+", l)[1].lower() == "code_main"
            continue
        if re.match(r"^\w+:\s*DS", l):
            ram[l.split(":")[0]] = 0
            continue
        if not en_code:
            continue
        m = re.match(r"^(\w+):$", l)
        if m:
            etiquetas[m.group(1)] = len(lineas)
            continue
        partes = l.replace(",", " ").split()
        lineas.append((partes[0].upper(), partes[1:]))
    ram.update({k: 0 for k in ("PRODL", "PRODH", "PORTA", "PORTB", "LATA", "LATB", "LATC", "OSCCON", "ADCON1")})
    ram.update(ram_inicial or {})
    W, C, Z = w, c, z
    pc, ciclos, pasos = etiquetas["_main"], 0, 0

    def val(x):
        return int(x) if re.fullmatch(r"\d+", x) else ram[x]

    def set_zn(v):
        nonlocal Z
        Z = 1 if (v & 0xFF) == 0 else 0

    def dest(args, v):
        nonlocal W
        v &= 0xFF
        if len(args) > 1 and args[1].upper() == "F":
            ram[args[0]] = v
        else:
            W = v

    previo = {k: ram[k] for k in (vigilar or [])}
    while True:
        for k in (vigilar or []):
            if ram[k] != previo[k]:
                previo[k] = ram[k]
                traza.append((ciclos, k, ram[k]))
        if max_ciclos is not None and ciclos >= max_ciclos:
            return (ram, ciclos, W, C, Z) if devolver_estado else (ram, ciclos)
        op, a = lineas[pc]
        pc += 1
        pasos += 1
        if pasos > max_pasos:
            raise RuntimeError("bucle infinito")
        ciclos += 2 if op in DOS_PALABRAS else 1
        if op == "BRA" and a[0] == "BUCLE_FINAL":
            return (ram, ciclos, W, C, Z) if devolver_estado else (ram, ciclos)
        if op == "MOVLW": W = int(a[0], 0)
        elif op == "MOVWF": ram[a[0]] = W
        elif op == "MOVFF": ram[a[1]] = ram[a[0]]
        elif op == "MOVF": v = ram[a[0]]; set_zn(v); dest(a, v)
        elif op == "CLRF": ram[a[0]] = 0; Z = 1
        elif op == "INCF": v = ram[a[0]] + 1; C = int(v > 255); set_zn(v); dest(a, v)
        elif op == "ADDWF": v = ram[a[0]] + W; C = int(v > 255); set_zn(v); dest(a, v)
        elif op == "ADDWFC": v = ram[a[0]] + W + C; C = int(v > 255); set_zn(v); dest(a, v)
        elif op == "SUBWF": v = ram[a[0]] - W; C = int(v >= 0); set_zn(v); dest(a, v)
        elif op == "SUBWFB": v = ram[a[0]] - W - (1 - C); C = int(v >= 0); set_zn(v); dest(a, v)
        elif op == "ANDWF": v = ram[a[0]] & W; set_zn(v); dest(a, v)
        elif op == "COMF": v = ~ram[a[0]] & 0xFF; set_zn(v); dest(a, v)
        elif op == "XORWF": v = ram[a[0]] ^ W; set_zn(v); dest(a, v)
        elif op == "IORWF": v = ram[a[0]] | W; set_zn(v); dest(a, v)
        elif op == "MULWF": p = W * ram[a[0]]; ram["PRODL"], ram["PRODH"] = p & 0xFF, p >> 8
        elif op == "RLCF": v = (ram[a[0]] << 1) | C; C = (v >> 8) & 1; set_zn(v); dest(a, v)
        elif op == "RRCF": x = ram[a[0]]; v = (x >> 1) | (C << 7); C = x & 1; set_zn(v); dest(a, v)
        elif op == "BCF":
            if a[0] == "STATUS": C = 0
            else: ram[a[0]] &= ~(1 << int(a[1]))
        elif op == "BSF": ram[a[0]] |= 1 << int(a[1])
        elif op in ("BTFSC", "BTFSS"):
            bit = (ram[a[0]] >> int(a[1])) & 1
            if bit == (op == "BTFSS"):
                sig = lineas[pc][0]
                ciclos += 2 if sig in DOS_PALABRAS else 1
                pc += 1
        elif op == "DECFSZ":
            v = (ram[a[0]] - 1) & 0xFF
            dest(a, v)
            if v == 0:
                sig = lineas[pc][0]
                ciclos += 2 if sig in DOS_PALABRAS else 1
                pc += 1
        elif op == "NOP": pass
        elif op in ("BNZ", "BZ", "BC", "BNC"):
            if {"BNZ": not Z, "BZ": Z, "BC": C, "BNC": not C}[op]:
                pc = etiquetas[a[0]]; ciclos += 1
        elif op == "BRA": pc = etiquetas[a[0]]; ciclos += 1
        elif op == "GOTO": pc = etiquetas[a[0]]
        else:
            raise NotImplementedError(op)
