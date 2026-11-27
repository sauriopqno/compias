"""Bateria de programas CompiAs que cubren todas las caracteristicas del lenguaje (para ensamblar con XC8)."""
from compias.compiler import EJEMPLO

PROGRAMAS = {
    "parpadeo": "fosc = 8mhz\ntrisb = 0\nwhile True:\n    latb.0 = 1\n    delay(500, ms)\n    latb.0 = 0\n    delay(500, ms)\n",
    "ejemplo_integrado": EJEMPLO,
    "aritmetica_u8": "u8 a = 200\nu8 b = 7\nu8 r = a + b\nr = a - b\nr = a * b\nr = a / b\nr = a % b\nr = a & b\nr = a | b\nr = a ^ b\nr = ~a\nr = -a\nr = a << 2\nr = a >> 3\n",
    "aritmetica_u16": "u16 a = 40000\nu16 b = 77\nu16 r = a + b\nr = a - b\nr = a * b\nr = a / b\nr = a % b\nr = a << b\nr = a >> 2\nr = -a\n",
    "aritmetica_u32": "u32 a = 4000000000\nu32 b = 77\nu32 r = a + b\nr = a - b\nr = a * b\nr = a / b\nr = a % b\nr = a ** 3\nr = a << 5\nr = a >> b\nr = ~a ^ b\n",
    "comparaciones": "u32 a = 5\nu32 b = 9\nu8 r = 0\nif a < b:\n    r = 1\nif a > b:\n    r = 2\nif a <= b:\n    r = 3\nif a >= b:\n    r = 4\nif a == b:\n    r = 5\nif a != b:\n    r = 6\n",
    "logicas": "u8 a = 1\nu8 b = 2\nu8 c = 3\nu8 r = 0\nif a < b and not (c == 1) or a == c:\n    r = 1\nu8 v = (a < b) + (b < c)\n",
    "if_elif_else": "u8 x = 3\nu8 r = 0\nif x < 2:\n    r = 10\nelif x < 4:\n    r = 20\nelif x == 5:\n    r = 30\nelse:\n    r = 40\n",
    "bucles": "u16 s = 0\nfor i in range(10):\n    if i == 3:\n        continue\n    if i == 7:\n        break\n    s = s + i\nu8 n = 0\nwhile n < 10:\n    n = n + 1\n    if n % 2 == 0:\n        continue\n",
    "for_u16": "u16 s = 0\nfor i in range(300):\n    s = s + 1\nu8 n = 7\nfor j in range(n):\n    s = s + j\n",
    "pines_y_puertos": "trisb = 0\ntrisa = 255\nportb.3 = 1\nlatb.1 = off\nporta.1 = off\nportc = 5\nu8 x = portb.3\nu8 y = porta.2\nu8 z = porte\n",
    "delay_largo": "fosc = 8mhz\ndelay(10, s)\ndelay(1, ms)\ndelay(5, ciclos)\ndelay(100000, ciclos)\n",
    "reloj_hs": "fosc = 20mhz\nlatb.0 = 1\ndelay(1, ms)\n",
    "reloj_xt": "fosc = 4mhz\nfosc_tipo = XT_XT\nlatb.0 = 1\n",
    "reloj_xt_auto": "fosc = 3mhz\nlatb.0 = 1\n",
    "reloj_ec": "fosc = 8mhz\nfosc_tipo = EC_EC\nlatb.0 = 1\n",
    "reloj_interno_io": "fosc = 4mhz\nfosc_tipo = INTOSCIO_EC\nlatb.0 = 1\n",
    "reloj_pll_48": "fosc = 48mhz\nlatb.0 = 1\ndelay(1, ms)\n",
    "reloj_pll_24": "fosc = 24mhz\nlatb.0 = 1\n",
    "reloj_interno_1mhz": "fosc = 1mhz\nlatb.0 = 1\n",
    "config": "wdt = off\nlvp = off\npbaden = on\nmclre = off\nu8 x = portb.2\n",
    "comentarios_unicode": "trisb = 0\nu8 x = 3  # año, señal\nif x == 3:  # ¿igual?\n    latb.0 = 1  # encender\n",
    "sin_plegado": "plegado = off\nu16 y = 200 + 100\nu32 h = 4000000000 * 3\n",
    # cuerpo grande: comprueba que los saltos largos funcionan (BC/BNZ solo alcanzan +-127 instrucciones)
    "salto_largo": "u32 a = 123456\nu32 b = 7\nu32 r = 0\nwhile r < 3:\n    r = r + 1\n    u32 t = a ** 3\n    t = t / b + a * b\n    t = t % 1000 + a ** 2\n    if t > 5:\n        t = (a ** 2) * (b ** 3) / (a + 1)\n        t = t ** 2\n",
}
