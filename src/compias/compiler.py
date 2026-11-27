import re
import sys
from lark import Lark, Transformer, v_args
from lark.exceptions import UnexpectedInput, UnexpectedCharacters, UnexpectedToken, UnexpectedEOF, VisitError, LarkError
from lark.indenter import PythonIndenter, DedentError


class ErrorCompilador(Exception):
    """Error del programa fuente, con posición (línea y columna, base 1) cuando se conoce."""
    ETIQUETA = "Error"

    def __init__(self, mensaje, linea=None, columna=None, texto_linea=None):
        super().__init__(mensaje)
        self.mensaje = mensaje
        self.linea = linea
        self.columna = columna
        self.texto_linea = texto_linea

    def __str__(self):
        if self.linea is None:
            return f"{self.ETIQUETA}: {self.mensaje}"
        cabecera = (f"{self.ETIQUETA} en linea {self.linea}" + (f", columna {self.columna}" if self.columna else "")
                    + f": {self.mensaje}")
        if self.texto_linea is None:
            return cabecera
        texto = self.texto_linea.rstrip("\r\n").replace("\t", "    ")
        salida = [cabecera, f"    {texto}"]
        if self.columna:
            col = len(self.texto_linea[:self.columna - 1].replace("\t", "    "))
            salida.append("    " + " " * col + "^")
        return "\n".join(salida)


class Aviso(ErrorCompilador):
    """Advertencia: el programa compila, pero probablemente no hará lo que se espera. No se lanza, se acumula."""
    ETIQUETA = "Aviso"


def _pos(tok):
    """(línea, columna) de un token de lark."""
    return (getattr(tok, "line", None), getattr(tok, "column", None))

# =============================================================================
# 1. GRAMÁTICA
# =============================================================================
gramatica_pic_multilinea = r"""
    start: (_NL | sentencia)+

    ?sentencia: (declaracion | asignacion | asignacion_pin | config_wdt | config_lvp | config_pbaden | config_mclre | config_fosc | config_fosc_tipo | config_plegado | funcion_delay | sentencia_break | sentencia_continue) _NL
              | sentencia_if
              | sentencia_while
              | sentencia_for

    sentencia_break: BREAK
    sentencia_continue: CONTINUE

    TIPO_DATO.2: /u(8|16|32)\b/i

    declaracion: TIPO_DATO IDENTIFICADOR "=" expresion -> declaracion_tipada

    config_wdt: WDT "=" ESTADOS_CONFIG
    config_lvp: LVP "=" ESTADOS_CONFIG
    config_pbaden: PBADEN "=" ESTADOS_CONFIG
    config_mclre: MCLRE "=" ESTADOS_CONFIG
    config_fosc: FOSC "=" FRECUENCIA
    config_fosc_tipo: FOSC_TIPO "=" IDENTIFICADOR
    config_plegado: PLEGADO "=" ESTADOS_CONFIG

    funcion_delay: DELAY "(" INT "," UNIDAD_TIEMPO ")"

    sentencia_if: _IF expresion ":" bloque (_ELIF expresion ":" bloque)* (_ELSE ":" bloque)? -> crear_if
    sentencia_while: _WHILE expresion ":" bloque -> crear_while
    sentencia_for: for_cabecera ":" bloque -> crear_for
    for_cabecera: _FOR IDENTIFICADOR _IN _RANGE "(" expresion ("," expresion)? ")"

    bloque: _NL _INDENT sentencia+ _DEDENT

    OPERADOR: "==" | "!=" | "<=" | ">=" | "<" | ">"

    asignacion: REGISTRO "=" expresion -> asignacion_registro
              | IDENTIFICADOR "=" expresion -> asignacion_variable

    asignacion_pin: REGISTRO "." PIN "=" expresion_bit

    # Precedencia (de menor a mayor): or, and, not, comparacion, |, ^, &, << >>, + -, * / %, unarios, **
    ?expresion: or_test

    ?or_test: and_test
            | or_test _OR and_test      -> o_logico
    ?and_test: not_test
             | and_test _AND not_test   -> y_logico
    ?not_test: comparacion
             | _NOT not_test            -> no_logico
    ?comparacion: bit_or
                | bit_or OPERADOR bit_or -> comparar

    ?bit_or: bit_xor
           | bit_or "|" bit_xor         -> o_bits
    ?bit_xor: bit_and
            | bit_xor "^" bit_and       -> xor_bits
    ?bit_and: desplaz
            | bit_and "&" desplaz       -> y_bits
    ?desplaz: suma
            | desplaz SHL suma          -> desplazar_izq
            | desplaz SHR suma          -> desplazar_der

    ?suma: suma "+" termino             -> sumar
         | suma "-" termino             -> restar
         | termino

    ?termino: termino "*" unario        -> multiplicar
            | termino "/" unario        -> dividir
            | termino "%" unario        -> modulo
            | unario

    ?unario: "-" unario                 -> negar
           | "~" unario                 -> complemento
           | potencia

    ?potencia: factor "**" unario       -> potenciar
             | factor

    ?factor: HEX_NUMBER                 -> cargar_hex
           | BIN_NUMBER                 -> cargar_bin
           | INT                        -> cargar_numero
           | ESTADOS_PIN                -> cargar_estado_pin
           | REGISTRO "." PIN           -> cargar_pin_registro
           | REGISTRO                   -> cargar_registro
           | IDENTIFICADOR              -> cargar_variable
           | "(" expresion ")"

    ?expresion_bit: INT                 -> val_bit
                  | ESTADOS_PIN         -> val_bit

    HEX_NUMBER.2: /0x[0-9a-fA-F]+/
    BIN_NUMBER.2: /0b[01]+/
    FRECUENCIA.2: /[0-9]+(\.[0-9]+)?\s*(mhz|khz|hz)/i
    UNIDAD_TIEMPO.2: /(ciclos|ms|s)\b/i

    REGISTRO.2: /(tris|lat|port)[a-e]\b/i
    PIN: /[0-7]/

    SHL.2: "<<"
    SHR.2: ">>"

    _IF.2: /if\b/i
    _ELIF.2: /elif\b/i
    _ELSE.2: /else\b/i
    _WHILE.2: /while\b/i
    _FOR.2: /for\b/i
    _IN.2: /in\b/i
    _RANGE.2: /range\b/i
    BREAK.2: /break\b/i
    CONTINUE.2: /continue\b/i
    _AND.2: /and\b/i
    _OR.2: /or\b/i
    _NOT.2: /not\b/i
    DELAY.2: /delay\b/i
    WDT.2: /wdt\b/i
    LVP.2: /lvp\b/i
    PBADEN.2: /pbaden\b/i
    MCLRE.2: /mclre\b/i
    PLEGADO.2: /plegado\b/i
    FOSC_TIPO.3: /fosc_tipo\b/i
    FOSC.2: /fosc\b/i

    ESTADOS_CONFIG.2: /(on|off)\b/i
    ESTADOS_PIN.2: /(on|off|true|false)\b/i

    IDENTIFICADOR: /[a-zA-Z_][a-zA-Z0-9_]*/

    %import common.INT
    %import common.WS_INLINE
    %import common.SH_COMMENT

    _NL: /(\r?\n[ \t]*)+/

    %declare _INDENT _DEDENT
    %ignore WS_INLINE
    %ignore SH_COMMENT
"""


class IndentadorLark(PythonIndenter):
    NL_type = '_NL'
    OPEN_PAREN_types = []
    CLOSE_PAREN_types = []
    INDENT_type = '_INDENT'
    DEDENT_type = '_DEDENT'
    tab_len = 4


# =============================================================================
# 2. VALOR COMPILADO
# =============================================================================
class ValorCompilado:
    """
    Convención de la expresión compilada:
      * El resultado queda en ACC_0 (LSB) .. ACC_{bytes_cnt-1} (MSB), RAM de acceso.
      * Los bytes ACC_k con k >= bytes_cnt quedan indefinidos (se extienden a
        cero cuando otra operación los necesita).
      * depth: cuántos niveles de temporales TMP usa internamente.
      * val_literal: valor entero si la expresión es una constante conocida al compilar.
      * cond: si la expresión es una condición (comparación, and, or, not), función
        cond(etiqueta_falso) -> asm que salta a esa etiqueta si es falsa y continúa si es verdadera.
        Así 'if a < b:' no necesita calcular un 0/1.
    """
    def __init__(self, tipo="u8", bytes_cnt=1, asm="", depth=0, val_literal=None, cond=None):
        self.tipo = tipo
        self.bytes_cnt = bytes_cnt
        self.asm = asm
        self.depth = depth
        self.val_literal = val_literal
        self.cond = cond


# =============================================================================
# 3. TRANSFORMER
# =============================================================================
class CompiladorPIC18Multilinea(Transformer):
    MAPA_BYTES = {"u8": 1, "u16": 2, "u32": 4}
    TIPO_POR_BYTES = {1: "u8", 2: "u16", 4: "u32"}
    LIMITE_ACCESS_RAM = 0x60          # Access RAM baja: 0x00-0x5F (datasheet PIC18F4550, fig. 5-5)

    # Sentencias que reciben un comentario con la linea fuente en el ensamblador
    SENTENCIAS = {"declaracion_tipada", "asignacion_variable", "asignacion_registro", "asignacion_pin",
                  "funcion_delay", "sentencia_break", "sentencia_continue", "crear_if", "crear_while", "crear_for"}

    def __init__(self, plegado=True, fuente=None):
        super().__init__()
        self.plegado = plegado          # plegado de constantes: se puede cambiar con 'plegado = on/off' en el código
        self.fuente = fuente            # lista de lineas del programa (para los comentarios del ensamblador)
        self.avisos = []
        self.pines_escritos = {}        # (letra, bit) -> (linea, columna) de la primera escritura
        self.tris_salidas = {}          # letra -> bits que se configuran como salida (TRIS = 0)
        self.tris_desconocido = set()   # letras cuyo TRIS recibe un valor no constante
        self.label_count = 0
        self.tabla_simbolos = {}       # nombre -> tipo
        self.temporales = {}           # nivel -> bytes
        self.scratch = {}              # nombre -> bytes (registros auxiliares de mul/div/pow)

        self.wdt_estado = "OFF"
        self.lvp_estado = "OFF"
        self.pbaden_estado = "OFF"
        self.mclre_estado = "ON"

        self.frecuencia_hz = 8000000
        self.fosc_fuse = "INTOSC_EC"
        self.fosc_tipo_explicito = False
        self.pos_fosc = (None, None)
        self.pos_fosc_tipo = (None, None)
        self.delay_usado = False
        self.puertos_leidos = set()    # letras de PORTx leídos (para ADCON1)
        self.max_niveles_delay = 0

    # ------------------------------------------------------------------ comentarios con la linea fuente
    def _call_userfunc(self, tree, new_children=None):
        """Antepone '; [linea N] <codigo fuente>' al ensamblador de cada sentencia."""
        resultado = super()._call_userfunc(tree, new_children)
        if (tree.data in self.SENTENCIAS and self.fuente and isinstance(resultado, str) and resultado.strip()
                and not tree.meta.empty and 0 < tree.meta.line <= len(self.fuente)):
            texto = self.fuente[tree.meta.line - 1].strip()
            resultado = f"    ; [linea {tree.meta.line}] {texto}\n{resultado}"
        return resultado

    # ------------------------------------------------------------------ utilidades
    def _label(self, prefijo):
        self.label_count += 1
        return f"{prefijo}_{self.label_count}"

    @staticmethod
    def _acc(n):
        return [f"ACC_{i}" for i in range(n)]

    def _tmp(self, nivel, n):
        self.temporales[nivel] = max(self.temporales.get(nivel, 0), n)
        return [f"TMP{nivel}_{i}" for i in range(n)]

    def _scr(self, nombre, n):
        self.scratch[nombre] = max(self.scratch.get(nombre, 0), n)
        return [f"{nombre}_{i}" for i in range(n)]

    @staticmethod
    def _var(nombre, n):
        base = f"V_{nombre}"
        return [base] if n == 1 else [f"{base}_{i}" for i in range(n)]

    def _promover(self, a, b):
        n = max(a.bytes_cnt, b.bytes_cnt)
        return n, self.TIPO_POR_BYTES[n]

    @staticmethod
    def _ext(v, n):
        """Código de v con los bytes superiores de ACC puestos a cero hasta n bytes."""
        lineas = [v.asm]
        for k in range(v.bytes_cnt, n):
            lineas.append(f"    CLRF    ACC_{k}")
        return lineas

    def _binario(self, izq, der, n):
        """
        Evalúa izq -> guarda en TMP{nivel} -> evalúa der (queda en ACC).
        El nivel es der.depth para que la evaluación de der no pise a izq.
        """
        nivel = der.depth
        tmp = self._tmp(nivel, n)
        pasos = self._ext(izq, n)
        for i in range(n):
            pasos.append(f"    MOVFF   ACC_{i}, {tmp[i]}")
        pasos += self._ext(der, n)
        depth = max(izq.depth, der.depth + 1)
        return pasos, tmp, depth

    @staticmethod
    def _copiar(origen, destino):
        return [f"    MOVFF   {o}, {d}" for o, d in zip(origen, destino)]

    # ------------------------------------------------------------------ configuración
    def config_fosc_tipo(self, nodo):
        _, tipo = nodo
        self.fosc_fuse = str(tipo).upper()
        self.fosc_tipo_explicito = True
        self.pos_fosc_tipo = _pos(nodo[0])
        return ""

    def config_fosc(self, nodo):
        _, freq_str = nodo
        self.pos_fosc = _pos(nodo[0])
        if self.delay_usado:
            raise ErrorCompilador("'fosc' debe declararse antes de cualquier delay(), "
                                  "porque delay calcula los ciclos con esa frecuencia", *self.pos_fosc)
        raw = str(freq_str).lower().replace(" ", "")
        if "mhz" in raw:
            self.frecuencia_hz = int(float(raw.replace("mhz", "")) * 1000000)
        elif "khz" in raw:
            self.frecuencia_hz = int(float(raw.replace("khz", "")) * 1000)
        else:
            self.frecuencia_hz = int(float(raw.replace("hz", "")))
        return ""

    # Oscilador interno: IRCF2:IRCF0 de OSCCON (datasheet, registro 2-2)
    IRCF = {8000000: 7, 4000000: 6, 2000000: 5, 1000000: 4, 500000: 3, 250000: 2, 125000: 1}
    # Con cristal de 20 MHz, PLLDIV=5 -> PLL 96 MHz; CPUDIV divide (datasheet, tabla 2-3)
    CPUDIV_PLL = {48000000: "OSC1_PLL2", 32000000: "OSC2_PLL3", 24000000: "OSC3_PLL4", 16000000: "OSC4_PLL6"}

    # Valores validos de CONFIG FOSC (PIC18F4550, DFP de Microchip)
    FUSES_FOSC = {"HS", "HSPLL_HS", "XT_XT", "XTPLL_XT", "EC_EC", "ECIO_EC", "ECPLL_EC", "ECPLLIO_EC",
                  "INTOSC_HS", "INTOSC_XT", "INTOSC_EC", "INTOSCIO_EC"}

    def _resolver_reloj(self):
        """Devuelve (fuse FOSC, líneas CONFIG extra, código de inicialización)."""
        f = self.frecuencia_hz
        fuse = self.fosc_fuse
        pos = self.pos_fosc_tipo if self.fosc_tipo_explicito else self.pos_fosc

        def error(msg):
            return ErrorCompilador(msg, *pos)

        if not self.fosc_tipo_explicito:
            if f in self.IRCF:
                fuse = "INTOSC_EC"                       # oscilador interno
            elif f in self.CPUDIV_PLL and f > 20000000:
                fuse = "HSPLL_HS"                        # cristal 20 MHz + PLL
            elif f > 20000000:
                raise error(f"Frecuencia {f/1e6} MHz no soportada. Usa 24, 32 o 48 MHz (con PLL) o 20 MHz o menos")
            elif f > 4000000:
                fuse = "HS"
            else:
                fuse = "XT_XT"

        if fuse not in self.FUSES_FOSC:
            raise error(f"fosc_tipo '{fuse}' no existe en el PIC18F4550. Opciones: " + ", ".join(sorted(self.FUSES_FOSC)))

        cfg, init = [], []
        if "INTOSC" in fuse or "INTIO" in fuse or "INTHS" in fuse:
            if f not in self.IRCF:
                raise error(f"El oscilador interno no genera {f} Hz. Opciones: 8, 4, 2, 1 MHz, 500, 250 o 125 kHz")
            valor = (self.IRCF[f] << 4) | 0x02          # IRCF + SCS1 (reloj interno)
            init += [f"    ; --- Oscilador interno a {f/1e6} MHz (OSCCON: IRCF={self.IRCF[f]:03b}) ---",
                     f"    MOVLW   0x{valor:02X}", "    MOVWF   OSCCON"]
        elif "PLL" in fuse:
            if fuse != "HSPLL_HS":
                raise error(f"Con PLL solo se soporta HSPLL_HS (cristal de 20 MHz); '{fuse}' requiere otra configuracion de PLLDIV")
            if f not in self.CPUDIV_PLL:
                raise error(f"Con PLL solo se soportan 48, 32, 24 o 16 MHz (se pidio {f/1e6} MHz)")
            cfg += ["    CONFIG PLLDIV = 5          ; Cristal de 20 MHz -> 4 MHz a la PLL (96 MHz)",
                    f"    CONFIG CPUDIV = {self.CPUDIV_PLL[f]}"]
        elif f > 20000000:
            raise error(f"{f/1e6} MHz excede el maximo de {fuse} (20 MHz)")
        return fuse, cfg, init

    def config_plegado(self, nodo):
        """'plegado = off' desactiva el calculo de constantes al compilar desde esa linea (todo se calcula en el PIC)."""
        self.plegado = str(nodo[1]).upper() == "ON"
        return ""

    def config_wdt(self, nodo):
        self.wdt_estado = str(nodo[1]).upper()
        return ""

    def config_lvp(self, nodo):
        self.lvp_estado = str(nodo[1]).upper()
        return ""

    def config_pbaden(self, nodo):
        self.pbaden_estado = str(nodo[1]).upper()
        return ""

    def config_mclre(self, nodo):
        self.mclre_estado = str(nodo[1]).upper()
        return ""

    # ------------------------------------------------------------------ delay
    def funcion_delay(self, nodo):
        _, cantidad_token, unidad_token = nodo
        cantidad = int(str(cantidad_token))
        unidad = str(unidad_token).lower()
        self.delay_usado = True

        if unidad == "ciclos":
            ciclos = cantidad
        elif unidad == "ms":
            ciclos = cantidad * self.frecuencia_hz // 4000
        else:  # s
            ciclos = cantidad * self.frecuencia_hz // 4

        pasos = [f"    ; --- Retardo ({cantidad} {unidad} = {ciclos} ciclos de instruccion @ {self.frecuencia_hz/1e6} MHz) ---"]

        # Costo exacto (ciclos de instrucción):
        #   nivel k con contador c:  c*unidad_k + 1   (incluye MOVLW/MOVWF del contador)
        #   unidad_1 = 3 (DECFSZ+BRA, el último DECFSZ con salto cuesta 2)
        #   unidad_k = 256*unidad_{k-1} + 1 + 3   (recarga del contador interno + lazo interno completo)
        unidad_nivel = {1: 3}
        unidad_nivel[2] = 256 * unidad_nivel[1] + 1 + 3
        unidad_nivel[3] = 256 * unidad_nivel[2] + 1 + 3

        restante = ciclos
        for nivel in (3, 2, 1):
            u = unidad_nivel[nivel]
            while restante >= u + 1:
                c = min(256, (restante - 1) // u)
                restante -= c * u + 1
                pasos += self._bloque_delay(nivel, c)
                self.max_niveles_delay = max(self.max_niveles_delay, nivel)
        # Lo que sobra (0..3 ciclos) se rellena con NOP
        for _ in range(restante):
            pasos.append("    NOP")
        return "\n".join(pasos)

    def _bloque_delay(self, nivel, c):
        val = 0 if c == 256 else c
        lbl = {k: self._label(f"DELAY_L{k}") for k in range(1, nivel + 1)}
        p = [f"    MOVLW   {val}", f"    MOVWF   DELAY_CNT{nivel}"]
        for k in range(nivel, 0, -1):
            p.append(f"{lbl[k]}:")
            if k > 1:
                p += ["    MOVLW   0", f"    MOVWF   DELAY_CNT{k-1}"]
        # cierre de lazos de dentro hacia afuera
        for k in range(1, nivel + 1):
            p += [f"    DECFSZ  DELAY_CNT{k}, F", f"    BRA     {lbl[k]}"]
        return p

    # ------------------------------------------------------------------ bloques de control
    def bloque(self, sentencias):
        return "\n".join([s for s in sentencias if s and s.strip()])

    # ------------------------------------------------------------------ condiciones
    def _cond_de(self, v):
        """Devuelve cond(falso)->asm para cualquier expresión (verdadera si es distinta de cero)."""
        if v.cond is not None:
            return v.cond
        if v.val_literal is not None:
            return (lambda falso: "") if v.val_literal else (lambda falso: f"    GOTO    {falso}")

        def cond(falso):
            lt = self._label("COND_T")
            p = [v.asm, "    MOVF    ACC_0, W"]
            p += [f"    IORWF   ACC_{i}, W" for i in range(1, v.bytes_cnt)]
            p += [f"    BNZ     {lt}", f"    GOTO    {falso}", f"{lt}:"]
            return "\n".join(p)
        return cond

    def _valor_cond(self, cond, depth, literal=None):
        """Empaqueta una condición como valor u8 (0/1); el asm solo se usa si se necesita el valor."""
        lf, lfin = self._label("COND_F"), self._label("COND_FIN")
        asm = "\n".join([cond(lf), "    MOVLW   1", "    MOVWF   ACC_0", f"    BRA     {lfin}",
                         f"{lf}:", "    CLRF    ACC_0", f"{lfin}:"])
        return ValorCompilado("u8", 1, asm, depth, val_literal=literal, cond=cond)

    def comparar(self, nodos):
        izq, op, der = nodos
        return self._comparar(izq, str(op), der)

    def _comparar(self, izq, op, der):
        if self.plegado and izq.val_literal is not None and der.val_literal is not None:
            a, b = izq.val_literal, der.val_literal
            r = int({"==": a == b, "!=": a != b, "<": a < b, ">": a > b, "<=": a <= b, ">=": a >= b}[op])
            return self._literal(r)
        n, tipo_op = self._promover(izq, der)
        pasos_ev, tmp, depth = self._binario(izq, der, n)
        acc = self._acc(n)

        def cond(falso):
            lt = self._label("COND_T")
            pasos = [f"    ; --- Condicion ({op}) en {tipo_op} ---"] + pasos_ev
            if op in ("==", "!="):
                lf = self._label("COND_NE")
                for i in range(n):
                    pasos += [f"    MOVF    {tmp[i]}, W", f"    XORWF   {acc[i]}, W",
                              f"    BNZ     {lf if op == '==' else lt}"]
                if op == "==":
                    pasos += [f"    BRA     {lt}", f"{lf}:"]
                pasos += [f"    GOTO    {falso}", f"{lt}:"]
                return "\n".join(pasos)

            # Comparaciones por magnitud: resta multibyte dejando el resultado solo en W;
            # el acarreo final es C = (minuendo >= sustraendo).
            if op in ("<", ">="):
                minuendo, sustraendo = tmp, acc      # izq - der
            else:
                minuendo, sustraendo = acc, tmp      # der - izq
            for i in range(n):
                pasos += [f"    MOVF    {sustraendo[i]}, W", f"    {'SUBWF' if i == 0 else 'SUBWFB'}  {minuendo[i]}, W"]
            # <  : verdadero si C=0       >= : verdadero si C=1
            # >  : verdadero si C=0 (der<izq)   <= : verdadero si C=1 (der>=izq)
            pasos += [f"    {'BNC' if op in ('<', '>') else 'BC '}     {lt}", f"    GOTO    {falso}", f"{lt}:"]
            return "\n".join(pasos)

        return self._valor_cond(cond, depth)

    def y_logico(self, nodos):
        a, b = nodos
        ca, cb = self._cond_de(a), self._cond_de(b)
        return self._valor_cond(lambda falso: ca(falso) + "\n" + cb(falso), max(a.depth, b.depth))

    def o_logico(self, nodos):
        a, b = nodos
        ca, cb = self._cond_de(a), self._cond_de(b)

        def cond(falso):
            lb, lt = self._label("OR_B"), self._label("OR_T")
            return "\n".join([ca(lb), f"    BRA     {lt}", f"{lb}:", cb(falso), f"{lt}:"])
        return self._valor_cond(cond, max(a.depth, b.depth))

    def no_logico(self, nodos):
        (a,) = nodos
        if self.plegado and a.val_literal is not None:
            return self._literal(int(not a.val_literal))
        ca = self._cond_de(a)

        def cond(falso):
            lt = self._label("NOT_T")
            return "\n".join([ca(lt), f"    GOTO    {falso}", f"{lt}:"])
        return self._valor_cond(cond, a.depth)

    # ------------------------------------------------------------------ bucles y if
    def crear_if(self, nodos):
        """nodos = [cond0, bloque0, (cond_i, bloque_i)..., (bloque_else)?]"""
        hay_else = len(nodos) % 2 == 1
        ramas = [(nodos[i], nodos[i + 1]) for i in range(0, len(nodos) - (1 if hay_else else 0), 2)]
        fin = self._label("END_IF")
        p = []
        for k, (cond, cuerpo) in enumerate(ramas):
            siguiente = self._label("ELSE" if k == len(ramas) - 1 and hay_else else "NEXT_IF")
            p += [f"    ; --- {'IF' if k == 0 else 'ELIF'} ---", self._cond_de(cond)(siguiente), cuerpo]
            if k < len(ramas) - 1 or hay_else:
                p.append(f"    GOTO    {fin}")
            p.append(f"{siguiente}:")
        if hay_else:
            p += ["    ; --- ELSE ---", nodos[-1]]
        p.append(f"{fin}:")
        return "\n".join(x for x in p if x and x.strip())

    @staticmethod
    def _resolver_saltos(codigo, continuar, romper):
        codigo = re.sub(r"@@CONTINUE_\d+_\d+@@", continuar, codigo)
        return re.sub(r"@@BREAK_\d+_\d+@@", romper, codigo)

    def crear_while(self, nodos):
        cond, cuerpo = nodos
        inicio = self._label("WHILE_START")
        fin = self._label("WHILE_END")
        cuerpo = self._resolver_saltos(cuerpo, inicio, fin)
        return "\n".join([f"{inicio}:", self._cond_de(cond)(fin), "    ; --- Bloque WHILE ---",
                          cuerpo, f"    GOTO    {inicio}", f"{fin}:"])

    def sentencia_break(self, nodo):
        linea, col = _pos(nodo[0])
        return f"    GOTO    @@BREAK_{linea}_{col}@@"

    def sentencia_continue(self, nodo):
        linea, col = _pos(nodo[0])
        return f"    GOTO    @@CONTINUE_{linea}_{col}@@"

    def for_cabecera(self, nodos):
        """for i in range(stop) / range(start, stop). Se procesa antes del cuerpo para que 'i' ya exista en él."""
        ident = nodos[0]
        args = nodos[1:]
        nombre = str(ident).lower()
        inicio_v = args[0] if len(args) == 2 else self._literal(0)
        stop = args[-1]
        n, tipo_nec = self._promover(inicio_v, stop)
        if nombre in self.tabla_simbolos:
            tipo = self.tabla_simbolos[nombre]
            if self.MAPA_BYTES[tipo] < n:
                raise ErrorCompilador(f"La variable '{nombre}' ({tipo}) es muy pequena para el rango ({tipo_nec})", *_pos(ident))
        else:
            tipo = tipo_nec
            self.tabla_simbolos[nombre] = tipo
        p = [f"    ; --- FOR {nombre} in range ---", self._almacenar(nombre, tipo, inicio_v)]
        if stop.val_literal is not None:
            limite = stop
        else:
            oculto = self._label("for_fin")
            self.tabla_simbolos[oculto] = stop.tipo
            p.append(self._almacenar(oculto, stop.tipo, stop))
            limite = self._cargar_nombre(oculto)
        lbl = {k: self._label(f"FOR_{k}") for k in ("INICIO", "CONT", "FIN")}
        cmp = self._comparar(self._cargar_nombre(nombre), "<", limite)
        p += [f"{lbl['INICIO']}:", self._cond_de(cmp)(lbl["FIN"])]
        incremento = [f"    INCF    {self._var(nombre, self.MAPA_BYTES[tipo])[0]}, F"]
        resto = self._var(nombre, self.MAPA_BYTES[tipo])[1:]
        if resto:
            incremento.append("    MOVLW   0")
            incremento += [f"    ADDWFC  {v}, F" for v in resto]
        return {"cabecera": "\n".join(p), "lbl": lbl, "incremento": "\n".join(incremento)}

    def crear_for(self, nodos):
        cab, cuerpo = nodos
        lbl = cab["lbl"]
        cuerpo = self._resolver_saltos(cuerpo, lbl["CONT"], lbl["FIN"])
        return "\n".join([cab["cabecera"], cuerpo, f"{lbl['CONT']}:", cab["incremento"],
                          f"    GOTO    {lbl['INICIO']}", f"{lbl['FIN']}:"])

    # ------------------------------------------------------------------ programa
    def start(self, sentencias):
        codigo_cuerpo = "\n".join([s for s in sentencias if s and s.strip()])

        from . import __version__
        self._avisos_de_pines()

        suelto = re.search(r"@@(BREAK|CONTINUE)_(\d+)_(\d+)@@", codigo_cuerpo)
        if suelto:
            raise ErrorCompilador(f"'{suelto.group(1).lower()}' solo puede usarse dentro de un while o un for",
                                  int(suelto.group(2)), int(suelto.group(3)))

        decl = []
        total = 0

        def ds(nombre, comentario):
            nonlocal total
            total += 1
            decl.append(f"{nombre}:".ljust(16) + f"DS      1           ; {comentario}")

        for i in range(4):
            ds(f"ACC_{i}", f"Acumulador byte {i}")
        for var, tipo in sorted(self.tabla_simbolos.items()):
            for i, nombre in enumerate(self._var(var, self.MAPA_BYTES[tipo])):
                ds(nombre, f"{var} ({tipo}) byte {i}")
        for nivel, n in sorted(self.temporales.items()):
            for i in range(n):
                ds(f"TMP{nivel}_{i}", f"Temporal nivel {nivel} byte {i}")
        for nombre, n in sorted(self.scratch.items()):
            for i in range(n):
                ds(f"{nombre}_{i}", f"Auxiliar {nombre} byte {i}")
        for i in range(1, self.max_niveles_delay + 1):
            ds(f"DELAY_CNT{i}", f"Contador de retardo {i}")

        if total > self.LIMITE_ACCESS_RAM:
            raise ErrorCompilador(f"El programa necesita {total} bytes de RAM; la Access RAM baja solo tiene {self.LIMITE_ACCESS_RAM}. "
                                  "Reduce variables o el anidamiento de expresiones")

        declaracion_ram = "    PSECT udata_acs,class=COMRAM,space=1,noexec\n" + "\n".join(decl)
        codigo_cuerpo = self._agregar_bit_acceso(codigo_cuerpo)

        fuse, cfg_extra, init = self._resolver_reloj()
        extra_cfg = "".join(l + "\n" for l in cfg_extra)

        # Con PBADEN=OFF solo RA0-RA3, RA5 y RE0-RE2 arrancan analógicos; con PBADEN=ON también RB0-RB4.
        # Leer un pin analógico como digital siempre da 0, así que se pasan a digital (ADCON1 = 0x0F).
        analogicos = {"A", "E"} | ({"B"} if self.pbaden_estado == "ON" else set())
        if self.puertos_leidos & analogicos:
            init += ["    ; --- Pines analogicos -> digitales (ADCON1, PCFG=1111) ---",
                     "    MOVLW   0x0F", "    MOVWF   ADCON1"]
        init_asm = self._agregar_bit_acceso("\n".join(init))

        return f"""; =====================================================================
; Generado automaticamente por CompiAs {__version__}. No lo edites a mano: modifica el programa .cas.
; DISPOSITIVO: PIC18F4550 (Fosc: {self.frecuencia_hz/1e6} MHz)
; =====================================================================

    PROCESSOR 18F4550
    #include <xc.inc>

; ---- Configuracion de bits ----
    CONFIG FOSC = {fuse}
{extra_cfg}    CONFIG WDT = {self.wdt_estado}
    CONFIG LVP = {self.lvp_estado}
    CONFIG PBADEN = {self.pbaden_estado}
    CONFIG MCLRE = {self.mclre_estado}

; ---- Enlace con el arranque de XC8 ----
    FNCONF  udata_acs,?au_,?
    GLOBAL  _main
    GLOBAL  start_initialization
    PSECT param0,class=BANK0,space=1,noexec

; ---- Variables en Access RAM ----
{declaracion_ram}

; ---- Codigo de la aplicacion ----
; El arranque de XC8 coloca el vector de reset en 0x0000, salta a 'start' y de ahi a
; 'start_initialization'. Ese simbolo (y _main) se definen aqui, al inicio del programa.
    PSECT code_main,class=CODE,delta=1,reloc=2
start_initialization:
_main:
{init_asm}
{codigo_cuerpo}

BUCLE_FINAL:
    BRA     BUCLE_FINAL

    END
"""

    # Instrucciones con operando de registro de archivo; todas admiten el bit de acceso final.
    _CON_ACCESO = {"MOVWF", "MOVF", "CLRF", "INCF", "DECF", "ADDWF", "ADDWFC", "SUBWF", "SUBWFB", "XORWF",
                   "IORWF", "ANDWF", "COMF", "MULWF", "RLCF", "RRCF", "DECFSZ", "BTFSC", "BTFSS", "BSF", "BCF"}

    def _agregar_bit_acceso(self, codigo):
        """Pone ', a' (Access RAM) en cada instruccion con registro: sin él pic-as asume banco (BSR) para
        las variables y el programa leeria/escribiria en otra direccion."""
        salida = []
        for linea in codigo.split("\n"):
            m = re.match(r"^(\s+)([A-Z]+)(\s+)([^;]*?)(\s*)(;.*)?$", linea)
            if m and m.group(2) in self._CON_ACCESO and m.group(4):
                comentario = f"  {m.group(6)}" if m.group(6) else ""
                linea = f"{m.group(1)}{m.group(2)}{m.group(3)}{m.group(4)}, a{comentario}"
            salida.append(linea)
        return "\n".join(salida)

    # ------------------------------------------------------------------ declaraciones y asignaciones
    def declaracion_tipada(self, nodos):
        tipo_tok, var_tok, val_expr = nodos
        tipo = str(tipo_tok).lower()
        nombre = str(var_tok).lower()
        self.tabla_simbolos[nombre] = tipo
        return self._almacenar(nombre, tipo, val_expr)

    def asignacion_variable(self, nodos):
        var_tok, val_expr = nodos
        nombre = str(var_tok).lower()
        if nombre not in self.tabla_simbolos:
            self.tabla_simbolos[nombre] = val_expr.tipo   # sin declaración: toma el tipo de la expresión
        return self._almacenar(nombre, self.tabla_simbolos[nombre], val_expr)

    # ------------------------------------------------------------------ seguimiento de TRIS / LAT (avisos)
    def _registrar_tris(self, letra, bits_salida=None):
        """bits_salida: bits que se ponen como salida; None si el valor no es constante."""
        if bits_salida is None:
            self.tris_desconocido.add(letra)
        else:
            self.tris_salidas[letra] = self.tris_salidas.get(letra, 0) | bits_salida

    # Pines del PIC18F4550 (40 pines) que no pueden usarse como salida (datasheet, seccion 10.3 y 10.5)
    PINES_SIN_SALIDA = {
        ("C", 3): "RC3 no existe en el PIC18F4550",
        ("C", 4): "RC4 es solo entrada (es el pin USB D-)",
        ("C", 5): "RC5 es solo entrada (es el pin USB D+)",
        ("E", 3): "RE3 es solo entrada (es el pin MCLR)",
        **{("E", b): f"RE{b} no existe en el PIC18F4550" for b in range(4, 8)},
    }

    def _registrar_escritura(self, letra, bit, tok):
        if (letra, bit) in self.PINES_SIN_SALIDA and (letra, bit) not in self.pines_escritos:
            linea, col = _pos(tok)
            texto = self.fuente[linea - 1] if self.fuente and linea and linea <= len(self.fuente) else None
            self.avisos.append(Aviso(f"{self.PINES_SIN_SALIDA[(letra, bit)]}: escribir en LAT{letra}.{bit} no tiene efecto",
                                     linea, col, texto))
        self.pines_escritos.setdefault((letra, bit), _pos(tok))

    def _avisos_de_pines(self):
        """Pin escrito en LATx pero nunca configurado como salida: al reiniciar los pines son entradas."""
        for (letra, bit), (linea, col) in sorted(self.pines_escritos.items(), key=lambda kv: kv[1]):
            if (letra, bit) in self.PINES_SIN_SALIDA:        # ya se aviso al escribirlo
                continue
            if letra in self.tris_desconocido or (self.tris_salidas.get(letra, 0) >> bit) & 1:
                continue
            texto = self.fuente[linea - 1] if self.fuente and linea and linea <= len(self.fuente) else None
            self.avisos.append(Aviso(
                f"El pin R{letra}{bit} nunca se configura como salida: al reiniciar es una entrada, asi que escribir "
                f"en LAT{letra}.{bit} no cambia el nivel del pin. Agrega 'tris{letra.lower()}.{bit} = 0' "
                f"o 'tris{letra.lower()} = 0'", linea, col, texto))

    def asignacion_registro(self, nodos):
        reg_tok, val_expr = nodos
        nombre = str(reg_tok).upper()
        letra, constante = nombre[-1], val_expr.val_literal
        if nombre.startswith("TRIS"):
            self._registrar_tris(letra, None if constante is None else (~constante) & 0xFF)
        elif constante:                                       # LAT/PORT = valor constante: bits en 1
            for bit in range(8):
                if (constante >> bit) & 1:
                    self._registrar_escritura(letra, bit, reg_tok)
        reg = self._destino_escritura(str(reg_tok).upper())
        return "\n".join([f"    ; --- {reg} = ... ---", val_expr.asm, f"    MOVFF   ACC_0, {reg}"])

    @staticmethod
    def _destino_escritura(reg):
        """Las escrituras a PORTx van a LATx: BSF/BCF sobre PORTx lee los pines (no el latch) y puede corromper otros bits."""
        return "LAT" + reg[4:] if reg.startswith("PORT") else reg

    def _almacenar(self, nombre, tipo, v):
        n = self.MAPA_BYTES[tipo]
        destino = self._var(nombre, n)
        pasos = [f"    ; --- {nombre} ({tipo}) = ... ---", v.asm]
        for i in range(n):
            if i < v.bytes_cnt:
                pasos.append(f"    MOVFF   ACC_{i}, {destino[i]}")
            else:
                pasos.append(f"    CLRF    {destino[i]}")
        return "\n".join(pasos)

    def asignacion_pin(self, nodos):
        registro, pin, valor = nodos
        if str(valor).upper() not in ("0", "1", "ON", "OFF", "TRUE", "FALSE"):
            raise ErrorCompilador(f"Un pin solo puede valer 0, 1, on/off o true/false (se escribio '{valor}')", *_pos(registro))
        original, pin = str(registro).upper(), str(pin)
        letra = original[-1]
        if original.startswith("TRIS"):
            if str(valor).upper() in ("0", "OFF", "FALSE"):
                self._registrar_tris(letra, 1 << int(pin))
        else:
            self._registrar_escritura(letra, int(pin), registro)
        reg = self._destino_escritura(original)
        nota = f" ({original} -> {reg} para evitar lectura-modificacion-escritura)" if reg != original else ""
        if str(valor).upper() in ("1", "ON", "TRUE"):
            return f"    BSF     {reg}, {pin}          ; {reg}.{pin} = 1{nota}"
        return f"    BCF     {reg}, {pin}          ; {reg}.{pin} = 0{nota}"

    # ------------------------------------------------------------------ factores
    @v_args(inline=True)
    def val_bit(self, valor):
        return str(valor)

    def _literal(self, val, tok=None):
        if val > 0xFFFFFFFF:
            raise ErrorCompilador(f"El literal {val} no cabe en 32 bits (maximo 4294967295)", *_pos(tok))
        n = 1 if val <= 0xFF else (2 if val <= 0xFFFF else 4)
        asm = []
        for i in range(n):
            b = (val >> (8 * i)) & 0xFF
            asm.append(f"    CLRF    ACC_{i}" if b == 0 else f"    MOVLW   {b}\n    MOVWF   ACC_{i}")
        asm[0] += f"             ; literal {val}"
        return ValorCompilado(self.TIPO_POR_BYTES[n], n, "\n".join(asm), val_literal=val)

    @v_args(inline=True)
    def cargar_numero(self, valor):
        return self._literal(int(str(valor)), valor)

    @v_args(inline=True)
    def cargar_hex(self, valor):
        return self._literal(int(str(valor), 16), valor)

    @v_args(inline=True)
    def cargar_bin(self, valor):
        return self._literal(int(str(valor), 2), valor)

    @v_args(inline=True)
    def cargar_estado_pin(self, valor):
        return self._literal(1 if str(valor).upper() in ("ON", "TRUE") else 0)

    @v_args(inline=True)
    def cargar_pin_registro(self, registro, pin):
        reg, pin = str(registro).upper(), str(pin)
        self._marcar_lectura(reg)
        asm = f"    CLRF    ACC_0\n    BTFSC   {reg}, {pin}\n    INCF    ACC_0, F      ; ACC = {reg}.{pin}"
        return ValorCompilado("u8", 1, asm)

    @v_args(inline=True)
    def cargar_registro(self, nombre):
        reg = str(nombre).upper()
        self._marcar_lectura(reg)
        return ValorCompilado("u8", 1, f"    MOVFF   {reg}, ACC_0        ; ACC = {reg}")

    def _marcar_lectura(self, reg):
        if reg.startswith("PORT"):
            self.puertos_leidos.add(reg[4])

    @v_args(inline=True)
    def cargar_variable(self, nombre):
        tok = nombre
        nombre = str(nombre).lower()
        if nombre not in self.tabla_simbolos:
            raise ErrorCompilador(f"La variable '{nombre}' se usa sin haber sido declarada o asignada antes", *_pos(tok))
        return self._cargar_nombre(nombre)

    def _cargar_nombre(self, nombre):
        tipo = self.tabla_simbolos[nombre]
        n = self.MAPA_BYTES[tipo]
        asm = "\n".join(f"    MOVFF   {v}, ACC_{i}" for i, v in enumerate(self._var(nombre, n)))
        return ValorCompilado(tipo, n, asm)

    # ------------------------------------------------------------------ aritmética
    def _plegar(self, izq, der, f):
        """Si ambos operandos son constantes calcula el resultado al compilar (devuelve None si no se puede)."""
        if not self.plegado or izq.val_literal is None or der.val_literal is None:
            return None
        r = f(izq.val_literal, der.val_literal)
        return None if r < 0 else self._literal(r)

    def sumar(self, nodos):
        izq, der = nodos
        fold = self._plegar(izq, der, lambda a, b: a + b)
        if fold:
            return fold
        n, tipo = self._promover(izq, der)
        pasos, tmp, depth = self._binario(izq, der, n)
        pasos.insert(0, f"    ; --- Suma {tipo} ---")
        for i in range(n):
            pasos += [f"    MOVF    {tmp[i]}, W", f"    {'ADDWF ' if i == 0 else 'ADDWFC'}  ACC_{i}, F"]
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    def restar(self, nodos):
        izq, der = nodos
        fold = self._plegar(izq, der, lambda a, b: a - b)   # si da negativo se calcula en ejecucion (con envolvimiento)
        if fold:
            return fold
        n, tipo = self._promover(izq, der)
        pasos, tmp, depth = self._binario(izq, der, n)
        pasos.insert(0, f"    ; --- Resta {tipo} ---")
        for i in range(n):   # TMP = TMP - ACC
            pasos += [f"    MOVF    ACC_{i}, W", f"    {'SUBWF ' if i == 0 else 'SUBWFB'}  {tmp[i]}, F"]
        pasos += self._copiar(tmp, self._acc(n))
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    def _mul_asm(self, a, b, r, n):
        """r = a * b truncado a n bytes (r no debe solaparse con a ni b)."""
        p = [f"    CLRF    {x}" for x in r]
        for i in range(n):
            for j in range(n - i):
                k = i + j
                p += [f"    MOVF    {a[i]}, W", f"    MULWF   {b[j]}",
                      "    MOVF    PRODL, W", f"    ADDWF   {r[k]}, F"]
                if k + 1 < n:
                    p += ["    MOVF    PRODH, W", f"    ADDWFC  {r[k+1]}, F"]
                    if k + 2 < n:
                        p.append("    MOVLW   0")
                        p += [f"    ADDWFC  {r[m]}, F" for m in range(k + 2, n)]
        return p

    def multiplicar(self, nodos):
        izq, der = nodos
        fold = self._plegar(izq, der, lambda a, b: a * b)
        if fold:
            return fold
        n, _ = self._promover(izq, der)
        n = min(4, 2 * n)                 # el producto ensancha: u8*u8 -> u16, u16*u16 -> u32, u32*u32 -> u32 (truncado)
        tipo = self.TIPO_POR_BYTES[n]
        pasos, tmp, depth = self._binario(izq, der, n)
        pasos.insert(0, f"    ; --- Multiplicacion -> {tipo} ---")
        prod = self._scr("SCR_P", n)
        pasos += self._mul_asm(tmp, self._acc(n), prod, n)
        pasos += self._copiar(prod, self._acc(n))
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    def dividir(self, nodos):
        return self._division(nodos, resto=False)

    def modulo(self, nodos):
        return self._division(nodos, resto=True)

    def _division(self, nodos, resto):
        izq, der = nodos
        if der.val_literal == 0:
            raise ErrorCompilador("Division entre cero" if not resto else "Modulo entre cero")
        fold = self._plegar(izq, der, (lambda a, b: a % b) if resto else (lambda a, b: a // b))
        if fold:
            return fold
        n, tipo = self._promover(izq, der)
        pasos, tmp, depth = self._binario(izq, der, n)   # TMP = dividendo, ACC = divisor
        pasos.insert(0, f"    ; --- {'Modulo' if resto else 'Division entera'} {tipo} (restauradora) ---")
        d = self._scr("DIV_D", n)
        r = self._scr("DIV_R", n)
        cnt = self._scr("DIV_CNT", 1)[0]
        lbl_loop, lbl_sub, lbl_next = (self._label(x) for x in ("DIV_LOOP", "DIV_SUB", "DIV_NEXT"))

        pasos += self._copiar(self._acc(n), d)
        pasos += [f"    CLRF    {x}" for x in r]
        pasos += [f"    MOVLW   {8*n}", f"    MOVWF   {cnt}", f"{lbl_loop}:", "    BCF     STATUS, 0"]
        pasos += [f"    RLCF    {x}, F" for x in tmp]      # dividendo << 1, el bit alto pasa a C
        pasos += [f"    RLCF    {x}, F" for x in r]        # resto = resto<<1 | bit
        pasos.append(f"    BC      {lbl_sub}")             # el resto desbordó n bytes: seguro >= divisor
        for i in range(n):                                 # comparar resto - divisor (solo en W)
            pasos += [f"    MOVF    {d[i]}, W", f"    {'SUBWF ' if i == 0 else 'SUBWFB'}  {r[i]}, W"]
        pasos.append(f"    BNC     {lbl_next}")
        pasos.append(f"{lbl_sub}:")
        for i in range(n):
            pasos += [f"    MOVF    {d[i]}, W", f"    {'SUBWF ' if i == 0 else 'SUBWFB'}  {r[i]}, F"]
        pasos.append(f"    BSF     {tmp[0]}, 0")           # bit de cociente = 1
        pasos += [f"{lbl_next}:", f"    DECFSZ  {cnt}, F", f"    BRA     {lbl_loop}"]
        pasos += self._copiar(r if resto else tmp, self._acc(n))
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    # ------------------------------------------------------------------ bit a bit y unarios
    def _bitwise(self, nodos, nombre, instr, f):
        izq, der = nodos
        fold = self._plegar(izq, der, f)
        if fold:
            return fold
        n, tipo = self._promover(izq, der)
        pasos, tmp, depth = self._binario(izq, der, n)
        pasos.insert(0, f"    ; --- {nombre} {tipo} ---")
        for i in range(n):
            pasos += [f"    MOVF    {tmp[i]}, W", f"    {instr}  ACC_{i}, F"]
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    def y_bits(self, nodos):
        return self._bitwise(nodos, "AND", "ANDWF ", lambda a, b: a & b)

    def o_bits(self, nodos):
        return self._bitwise(nodos, "OR", "IORWF ", lambda a, b: a | b)

    def xor_bits(self, nodos):
        return self._bitwise(nodos, "XOR", "XORWF ", lambda a, b: a ^ b)

    def desplazar_izq(self, nodos):
        return self._desplazar(nodos, izquierda=True)

    def desplazar_der(self, nodos):
        return self._desplazar(nodos, izquierda=False)

    def _desplazar(self, nodos, izquierda):
        izq, _op, der = nodos
        fold = self._plegar(izq, der, (lambda a, b: a << b) if izquierda else (lambda a, b: a >> b)) \
            if (der.val_literal or 0) <= 64 else None
        if fold:
            return fold
        # El ancho es el del operando izquierdo; una constante a la izquierda se calcula en 32 bits
        n = 4 if izq.val_literal is not None else izq.bytes_cnt
        tipo = self.TIPO_POR_BYTES[n]
        pasos, tmp, depth = self._binario(izq, der, n)   # TMP = valor, ACC_0 = cantidad de posiciones
        pasos.insert(0, f"    ; --- Desplazamiento {'<<' if izquierda else '>>'} {tipo} ---")
        lbl_loop, lbl_end = self._label("SHIFT_LOOP"), self._label("SHIFT_END")
        pasos += ["    MOVF    ACC_0, W", f"    BZ      {lbl_end}", f"{lbl_loop}:", "    BCF     STATUS, 0"]
        orden = tmp if izquierda else list(reversed(tmp))
        pasos += [f"    {'RLCF' if izquierda else 'RRCF'}    {x}, F" for x in orden]
        pasos += ["    DECFSZ  ACC_0, F", f"    BRA     {lbl_loop}", f"{lbl_end}:"]
        pasos += self._copiar(tmp, self._acc(n))
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)

    def negar(self, nodos):
        (v,) = nodos
        n = v.bytes_cnt
        pasos = [f"    ; --- Negacion (complemento a 2, {n*8} bits) ---", v.asm]
        pasos += [f"    COMF    ACC_{i}, F" for i in range(n)]
        pasos.append("    INCF    ACC_0, F")
        if n > 1:
            pasos.append("    MOVLW   0")
            pasos += [f"    ADDWFC  ACC_{i}, F" for i in range(1, n)]
        return ValorCompilado(v.tipo, n, "\n".join(pasos), v.depth)

    def complemento(self, nodos):
        (v,) = nodos
        n = v.bytes_cnt
        pasos = [f"    ; --- Complemento a 1 (~) ---", v.asm] + [f"    COMF    ACC_{i}, F" for i in range(n)]
        lit = (~v.val_literal) & ((1 << (8 * n)) - 1) if (self.plegado and v.val_literal is not None) else None
        return ValorCompilado(v.tipo, n, "\n".join(pasos), v.depth, val_literal=lit)

    def potenciar(self, nodos):
        izq, der = nodos
        if self.plegado and izq.val_literal is not None and der.val_literal is not None and (der.val_literal <= 64 or izq.val_literal <= 1):
            fold = self._plegar(izq, der, lambda a, b: a ** b)
            if fold:
                return fold
        n, tipo = 4, "u32"               # la potencia crece muy rápido: siempre se calcula en 32 bits
        pasos, base, depth = self._binario(izq, der, n)  # TMP = base, ACC = exponente
        pasos.insert(0, f"    ; --- Potencia {tipo} (cuadrado y multiplicacion, truncada a {n*8} bits) ---")
        e = self._scr("POW_E", n)
        res = self._scr("POW_R", n)
        prod = self._scr("SCR_P", n)
        lbl_loop, lbl_skip, lbl_cont, lbl_end = (self._label(x) for x in ("POW_LOOP", "POW_SKIP", "POW_CONT", "POW_END"))

        pasos += self._copiar(self._acc(n), e)
        pasos += ["    MOVLW   1", f"    MOVWF   {res[0]}"] + [f"    CLRF    {x}" for x in res[1:]]
        pasos.append(f"{lbl_loop}:")
        pasos.append(f"    MOVF    {e[0]}, W")                       # exponente == 0 ?
        pasos += [f"    IORWF   {x}, W" for x in e[1:]]
        pasos += [f"    BNZ     {lbl_cont}", f"    GOTO    {lbl_end}", f"{lbl_cont}:"]
        pasos += [f"    BTFSS   {e[0]}, 0", f"    BRA     {lbl_skip}"]   # bit0 del exponente
        pasos += self._mul_asm(res, base, prod, n) + self._copiar(prod, res)
        pasos.append(f"{lbl_skip}:")
        pasos.append("    BCF     STATUS, 0")                          # exponente >>= 1
        pasos += [f"    RRCF    {x}, F" for x in reversed(e)]
        pasos += self._mul_asm(base, base, prod, n) + self._copiar(prod, base)   # base = base^2
        pasos += [f"    GOTO    {lbl_loop}", f"{lbl_end}:"]
        pasos += self._copiar(res, self._acc(n))
        return ValorCompilado(tipo, n, "\n".join(pasos), depth)


# =============================================================================
# 4. PRUEBA
# =============================================================================
_PARSER = None

# Nombres legibles de los terminales con nombre; los literales (":", "=", "+"...) se toman de su patrón.
NOMBRES_TERMINALES = {
    "$END": "el final del programa", "_NL": "un salto de linea", "_INDENT": "un bloque indentado",
    "_DEDENT": "el fin del bloque", "INT": "un numero", "HEX_NUMBER": "un numero hexadecimal",
    "BIN_NUMBER": "un numero binario", "IDENTIFICADOR": "un nombre de variable", "REGISTRO": "un registro (porta, latb, trisc...)",
    "PIN": "un numero de pin (0-7)", "OPERADOR": "un operador de comparacion (==, !=, <, >, <=, >=)",
    "TIPO_DATO": "un tipo (u8, u16, u32)", "ESTADOS_PIN": "on/off", "ESTADOS_CONFIG": "on/off",
    "FRECUENCIA": "una frecuencia (ej. 8mhz)", "UNIDAD_TIEMPO": "una unidad (ciclos, ms, s)",
    "_IF": "'if'", "_WHILE": "'while'", "DELAY": "'delay'", "_ELIF": "'elif'", "_ELSE": "'else'", "_FOR": "'for'",
    "_IN": "'in'", "_RANGE": "'range'", "BREAK": "'break'", "CONTINUE": "'continue'",
    "PLEGADO": "'plegado'", "_AND": "'and'", "_OR": "'or'", "_NOT": "'not'", "SHL": "'<<'", "SHR": "'>>'",
}


def _obtener_parser():
    global _PARSER
    if _PARSER is None:
        _PARSER = Lark(gramatica_pic_multilinea, parser='lalr', postlex=IndentadorLark(), propagate_positions=True)
    return _PARSER


def _nombre_terminal(parser, nombre):
    if nombre in NOMBRES_TERMINALES:
        return NOMBRES_TERMINALES[nombre]
    try:
        pat = parser.get_terminal(nombre).pattern
        if pat.type == "str":
            return f"'{pat.value}'"
    except Exception:
        pass
    return nombre.lower()


def _traducir_error_sintaxis(e, parser, lineas):
    """Convierte una excepción de lark en un ErrorCompilador en español."""
    def texto(n):
        return lineas[n - 1] if n and 0 < n <= len(lineas) else None

    if isinstance(e, UnexpectedCharacters):
        car = e.char
        msg = f"Caracter inesperado {car!r}"
        esperados = sorted({_nombre_terminal(parser, t) for t in (e.allowed or [])})
        if esperados:
            msg += ". Se esperaba " + ", ".join(esperados[:6]) + (", ..." if len(esperados) > 6 else "")
        return ErrorCompilador(msg, e.line, e.column, texto(e.line))
    if isinstance(e, UnexpectedToken):
        tok = e.token
        esperados = sorted({_nombre_terminal(parser, t) for t in (e.expected or [])})
        if tok.type == "$END":
            msg = "El programa termina antes de tiempo"
        elif tok.type == "_NL":
            msg = "La linea termina antes de tiempo"
        elif tok.type == "_INDENT":
            msg = "Indentacion inesperada (solo se indenta despues de 'if' o 'while')"
        elif tok.type == "_DEDENT":
            msg = "Bloque vacio o mal indentado"
        else:
            msg = f"No se esperaba '{tok}'"
        previa = texto(tok.line - 1) if tok.line and tok.line > 1 else None
        if tok.type not in ("_INDENT", "_DEDENT", "$END", "_NL") and previa and previa.split("#")[0].rstrip().endswith(":"):
            return ErrorCompilador("Falta el bloque indentado despues de ':'", tok.line, tok.column, texto(tok.line))
        if esperados and tok.type not in ("_INDENT",):
            msg += ". Se esperaba " + ", ".join(esperados[:6]) + (", ..." if len(esperados) > 6 else "")
        linea, col = tok.line, tok.column
        if tok.type in ("_INDENT", "_DEDENT") and getattr(tok, "end_line", None):
            linea, col = tok.end_line, tok.end_column     # el salto de linea ya paso: el problema esta en la linea siguiente
        return ErrorCompilador(msg, linea, col, texto(linea))
    if isinstance(e, UnexpectedEOF):
        return ErrorCompilador("El programa termina de forma inesperada (¿falta un bloque despues de ':'?)",
                               getattr(e, "line", None) if getattr(e, "line", -1) > 0 else len(lineas), None)
    return ErrorCompilador(str(e))


def compilar(codigo_fuente, plegado=True, avisos=None):
    """
    Traduce el código fuente a ensamblador. Lanza ErrorCompilador con línea y columna si hay un error.
    plegado: calcula al compilar las operaciones entre constantes (puede cambiarse en el código con 'plegado = on/off').
    avisos: lista opcional; se le agregan los Aviso (advertencias que no impiden compilar).
    """
    texto = codigo_fuente if codigo_fuente.endswith("\n") else codigo_fuente + "\n"
    lineas = texto.split("\n")
    parser = _obtener_parser()
    try:
        arbol = parser.parse(texto)
    except UnexpectedInput as e:
        raise _traducir_error_sintaxis(e, parser, lineas) from None
    except DedentError as e:
        raise ErrorCompilador("Indentacion inconsistente: el bloque no coincide con ningun nivel anterior") from None
    try:
        transformador = CompiladorPIC18Multilinea(plegado=plegado, fuente=lineas)
        asm = transformador.transform(arbol)
        if avisos is not None:
            avisos.extend(transformador.avisos)
        return asm
    except VisitError as ve:
        orig = ve.orig_exc
        if not isinstance(orig, ErrorCompilador):
            raise
        if orig.linea is None and getattr(ve.obj, "data", None) != "start":
            meta = getattr(ve.obj, "meta", None)
            if meta is not None and not meta.empty:
                orig.linea, orig.columna = meta.line, meta.column
        if orig.linea is not None and orig.texto_linea is None and orig.linea <= len(lineas):
            orig.texto_linea = lineas[orig.linea - 1]
        raise orig from None


EJEMPLO = """wdt = off
u16 umbral = 250

while portb.0 == 1:
    u16 lectura = porta.2 * 12
    if lectura > umbral:
        latc.0 = 1
    elif lectura < umbral:
        latc.0 = 0
    else:
        latc.0 = 1
    delay(200, ms)
"""


def main(argv=None):
    """Linea de comandos:  compias programa.cas [-o salida.S] [--sin-plegado] [--hex salida.hex]"""
    import argparse
    from . import __version__
    p = argparse.ArgumentParser(prog="compias", description="Traduce un programa CompiAs a ensamblador PIC18F4550.")
    p.add_argument("fuente", nargs="?", help="archivo .cas (si se omite, se compila un ejemplo integrado)")
    p.add_argument("-o", "--salida", help="archivo de ensamblador (.S) de salida (por defecto: imprime en pantalla)")
    p.add_argument("--hex", dest="hex", metavar="ARCHIVO.hex",
                   help="ademas ensambla con XC8 y genera el .hex (requiere xc8-cc y el DFP, ver docs/ensamblar_y_grabar.md)")
    p.add_argument("--sin-plegado", action="store_true", help="desactiva el calculo de constantes al compilar")
    p.add_argument("--version", action="version", version=f"compias {__version__}")
    args = p.parse_args(argv)

    try:
        if args.fuente:
            with open(args.fuente, encoding="utf-8") as f:
                fuente = f.read()
        else:
            fuente = EJEMPLO
    except OSError as e:
        print(f"Error: no se pudo leer '{args.fuente}': {e.strerror}", file=sys.stderr)
        return 1

    avisos = []
    try:
        asm = compilar(fuente, plegado=not args.sin_plegado, avisos=avisos)
    except ErrorCompilador as e:
        print(e, file=sys.stderr)
        return 1
    for a in avisos:
        print(a, file=sys.stderr)

    if args.salida:
        with open(args.salida, "w", encoding="utf-8") as f:
            f.write(asm)
    elif not args.hex:
        print(asm)

    if args.hex:
        import os
        import tempfile
        from . import xc8
        try:
            with tempfile.TemporaryDirectory() as d:
                ruta_asm = args.salida or os.path.join(d, "programa.S")
                if not args.salida:
                    with open(ruta_asm, "w", encoding="utf-8") as f:
                        f.write(asm)
                _, problemas = xc8.ensamblar(os.path.abspath(ruta_asm), os.path.abspath(args.hex), d)
        except xc8.XC8NoDisponible as e:
            print(f"Error: {e}", file=sys.stderr)
            return 1
        if problemas:
            print("Error al ensamblar con XC8:", *problemas, sep="\n  ", file=sys.stderr)
            return 1
    return 0
