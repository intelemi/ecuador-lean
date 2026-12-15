#!/usr/bin/env python3
"""Motor determinista del IR unificado de reglas (Capa B).

Extrae desde el texto limpio de `corpus/articulos/<slug>.jsonl`:
  1. Reglas cuantitativas tipadas (`plazo`, `porcentaje_tarifa`, `sancion`, `umbral`)
     con operadores exactos (`op_min`, `val_min`, `op_max`, `val_max`, `unidad`, `excluye`),
     detección de discordancias letras-cifras y abstención explícita L4 ante conceptos
     jurídicos abiertos («plazo razonable», «monto prudencial», «salvo causa justificada», etc.).
  2. Reglas deónticas y estructurales deterministas (`prohibicion`, `obligacion`,
     `competencia`, `definicion`, `vigencia`) y clasificación explícita `indeterminado_l4`
     para artículos declarativos/abiertos, garantizando cobertura completa de las 420 normas
     sin inventar lógica falsa.
  3. Detección determinista de tablas markdown de tramos para auditoría Z3.

Sin dependencias externas ni llamadas a servicios remotos; 100 % reproducible.
"""
from __future__ import annotations

import re
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lean_citas as lc  # noqa: E402

# ============================================================================
# 1. Números en español (cifras y letras)
# ============================================================================

_BASE = {
    "cero": 0, "un": 1, "uno": 1, "una": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5,
    "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10, "once": 11, "doce": 12,
    "trece": 13, "catorce": 14, "quince": 15, "dieciseis": 16, "diecisiete": 17,
    "dieciocho": 18, "diecinueve": 19, "veinte": 20, "veintiun": 21, "veintiuno": 21,
    "veintiuna": 21, "veintidos": 22, "veintitres": 23, "veinticuatro": 24,
    "veinticinco": 25, "veintiseis": 26, "veintisiete": 27, "veintiocho": 28,
    "veintinueve": 29,
}
_DECENAS = {
    "veinte": 20, "treinta": 30, "cuarenta": 40, "cincuenta": 50,
    "sesenta": 60, "setenta": 70, "ochenta": 80, "noventa": 90,
}
_CENTENAS = {
    "cien": 100, "ciento": 100, "doscientos": 200, "doscientas": 200,
    "trescientos": 300, "trescientas": 300, "trecientos": 300, "trecientas": 300,
    "cuatrocientos": 400, "cuatrocientas": 400, "quinientos": 500, "quinientas": 500,
    "seiscientos": 600, "seiscientas": 600, "setecientos": 700, "setecientas": 700,
    "ochocientos": 800, "ochocientas": 800, "novecientos": 900, "novecientas": 900,
}
_MULT = {"mil": 1000, "millon": 1_000_000, "millones": 1_000_000}
_PALABRAS = {**_BASE, **_DECENAS, **_CENTENAS, **_MULT}
_ACENTOS = str.maketrans("áéíóúü", "aeiouu")


def _re_pal(p: str) -> str:
    t = {"a": "[aá]", "e": "[eé]", "i": "[ií]", "o": "[oó]", "u": "[uú]"}
    return "".join(t.get(c, c) for c in p)


def _alt(ps) -> str:
    return r"(?:%s)\b" % "|".join(_re_pal(p) for p in sorted(ps, key=len, reverse=True))


_U = _alt(["un", "uno", "una", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve"])
_V = _alt([p for p, v in _BASE.items() if v == 0 or (v >= 10 and v != 20)])
_S100 = rf"(?:{_alt(_DECENAS)}(?:\s+y\s+{_U})?|{_alt(['diez'])}\s+y\s+{_alt(['seis', 'siete', 'ocho', 'nueve'])}|{_V}|{_U})"
_S1000 = rf"(?:{_alt(_CENTENAS)}(?:\s+{_S100})?|{_S100})"
_SMIL = rf"(?:(?:{_S1000}\s+)?mil\b(?:\s+{_S1000})?|{_S1000})"
_SMILL = rf"(?:{_SMIL}\s+mill(?:[oó]n|ones)\b(?:\s+{_SMIL})?|{_SMIL})"
LETRAS = (
    rf"(?:\bcero\b(?:\s+(?:coma|punto))?(?:\s+cero\b)*\s+{_S1000}|"
    rf"\b{_SMILL}(?:\s+(?:coma|punto)(?:\s+cero\b)*\s+{_S1000})?)"
)
CIFRAS = r"(?:(?<![\w.,])\d{1,3}(?:[\s ]\d{3})+(?:[.,]\d+)?(?![\d])|(?<![\w])\d+(?:[.,]\d+)*)"


def _entero_letras(palabras: list[str]) -> int:
    total, actual = 0, 0
    for p in palabras:
        if p == "y":
            continue
        v = _PALABRAS[p]
        if p in _MULT:
            if v == 1000:
                total += (actual or 1) * 1000
            else:
                total = (total + actual if total + actual else 1) * 1_000_000
            actual = 0
        else:
            actual += v
    return total + actual


def parse_letras(s: str) -> Fraction | None:
    p = s.lower().translate(_ACENTOS).split()
    if not p:
        return None
    ent = dec = None
    for sep in ("coma", "punto"):
        if sep in p:
            i = p.index(sep)
            ent, dec = p[:i], p[i + 1 :]
            break
    if ent is None and len(p) > 1 and p[0] == "cero":
        ent, dec = ["cero"], p[1:]
    if ent is None:
        ent, dec = p, []
    elif not ent or not dec:
        return None
    if any(x != "y" and x not in _PALABRAS for x in ent + dec):
        return None
    v = Fraction(_entero_letras(ent))
    if dec:
        ceros = 0
        while ceros < len(dec) - 1 and dec[ceros] == "cero":
            ceros += 1
        d = _entero_letras(dec[ceros:])
        v += Fraction(d, 10 ** (ceros + len(str(d))))
    return v


def parse_cifras(s: str, dinero: bool = False) -> tuple[Fraction | None, bool]:
    s = re.sub(r"[\s ]", "", s)
    puntos, comas = s.count("."), s.count(",")
    ambiguo = False
    if puntos and comas:
        dec = "." if s.rfind(".") > s.rfind(",") else ","
        mil = "," if dec == "." else "."
        s = s.replace(mil, "").replace(dec, ".")
        if s.count(".") > 1:
            return None, True
    elif puntos > 1 or comas > 1:
        sep = "." if puntos > 1 else ","
        grupos = s.split(sep)
        if any(len(g) != 3 for g in grupos[1:]):
            ambiguo = True
            if len(grupos[-1]) == 2 and all(len(g) == 3 for g in grupos[1:-1]):
                s = "".join(grupos[:-1]) + "." + grupos[-1]
            else:
                return None, True
        else:
            s = "".join(grupos)
    elif puntos or comas:
        sep = "." if puntos else ","
        ent, dec = s.split(sep)
        if len(dec) == 3 and ent != "0" and (sep == "." or dinero):
            ambiguo = sep == ","
            s = ent + dec
        else:
            ambiguo = len(dec) == 3 and ent != "0" and sep == "," and len(ent) > 1 and not ent.startswith("1")
            s = ent + "." + dec
    try:
        return Fraction(s), ambiguo
    except (ValueError, ZeroDivisionError):
        return None, True


def valor_a_json(v: Fraction | None):
    """Representa un Fraction de forma exacta: int si entero, float si decimal exacto, 'p/q' si periódico."""
    if v is None:
        return None
    if v.denominator == 1:
        return int(v.numerator)
    # Comprobar si el denominador tiene solo factores 2 y 5 (decimal finito exacto)
    d = v.denominator
    while d % 2 == 0:
        d //= 2
    while d % 5 == 0:
        d //= 5
    if d == 1:
        return float(v)
    return f"{v.numerator}/{v.denominator}"


def json_a_fraction(val) -> Fraction | None:
    if val is None:
        return None
    if isinstance(val, int):
        return Fraction(val)
    if isinstance(val, float):
        return Fraction(str(val))
    return Fraction(str(val))


# ============================================================================
# 2. Unidades, menciones, rangos y fracciones
# ============================================================================

_DE = r"(?:de\s+)?"
UNIDADES = [
    ("pct", r"\s*%(?!o(?![a-záéíóú])|\s?o\s*\)|0(?!\d))|\s*por\s+ciento\b(?:\s+\d+(?:[.,]\d+)?\s*%)?|\s+por\s+cien\b|\s+puntos?\s+porcentuales\b"),
    ("por_mil", r"\s*‰|\s*%o(?![a-záéíóú])|\s*%\s?o(?=\s*\))|\s*%0(?!\d)|\s*por\s+mil\b(?!\s+(?:d[oó]lares|sucres))|\s*[x×]\s*mil\b"),
    ("FB", rf"\s*(?:veces\s+(?:de\s+)?(?:la\s+|el\s+)?)?{_DE}fracci[oó]n(?:es)?\s+b[aá]sicas?(?:\s+(?:gravadas?|desgravadas?|exentas?))?"),
    ("SBU", r"\s*(?:veces\s+(?:de\s+)?(?:la\s+|el\s+)?)?(?:salarios?\s+b[aá]sicos?(?:\s+m[ií]nimos?)?(?:\s+unificados?)?|"
            r"remuneraci[oó]n(?:es)?\s+(?:mensual(?:es)?\s+)?(?:b[aá]sicas?(?:\s+m[ií]nimas?)?(?:\s+unificadas?)?|"
            r"unificadas?\s+b[aá]sicas?|m[ií]nimas?\s+unificadas?)|salarios?\s+unificados?|"
            r"(?-i:R\.?B\.?U\.?M?\.?s?|S\.?B\.?U\.?s?)(?![\w])|sueldos?\s+b[aá]sicos?(?:\s+unificados?)?|"
            r"salarios?\s+b[aá]sicos?)(?:\s+(?:del?\s+)?(?:(?:el|la)\s+)?(?:trabajador(?:es)?|obrero)(?:\s+(?:privado|en\s+general))*(?:\s+en\s+general)?)?"),
    ("SMV", r"\s*(?:salarios?|sueldos?)\s+m[ií]nimos?\s+v[ií]tales?(?:\s+generales?)?"),
    ("salarios", r"\s*salarios?\b(?!\s+m[ií]nimos?\s+v[ií]tales?)"),
    ("USD", rf"\s*{_DE}d[oó]lares(?:\s+(?:de\s+(?:los\s+)?(?:Estados\s+Unidos|EE\.?\s*UU\.?)(?:\s+de\s+(?:Norte\s*)?Am[eé]rica)?|americanos|estadounidenses))?|\s*USD(?![\w])|\s*US\$"),
    ("sucres", rf"\s*{_DE}sucres\b"),
    ("UVC", rf"\s*{_DE}(?:UVC\b|unidades\s+de\s+valor\s+constante)"),
    ("dias_habiles", r"\s*(?:primeros\s+|siguientes\s+)?d[ií]as?\s+(?:h[aá]bil(?:es)?|laborables?|laboral(?:es)?|[uú]til(?:es)?|de\s+labor|de\s+trabajo)\b|\s*jornadas?\s+laborables?\b"),
    ("dias", r"\s*(?:(?:primeros|siguientes|posteriores|[uú]ltimos|subsiguientes)\s+)?d[ií]as?\b(?:\s+(?:calendario|plazo|corridos|continuos|naturales|seguidos))?"),
    ("km", r"\s*(?:kil[oó]metros?|(?-i:[Kk]m|KM)\b)(?!\w|\s*(?:/|por\s+hora|cuadrados))"),
    ("horas", r"\s*(?:(?:primeras|siguientes)\s+)?horas?\b(?:\s+(?:h[aá]biles|laborables))?"),
    ("semanas", r"\s*(?:(?:primeras|siguientes)\s+)?semanas?\b"),
    ("meses", r"\s*(?:(?:primeros|siguientes|posteriores|[uú]ltimos)\s+)?mes(?:es)?\b"),
    ("anios", r"\s*(?:(?:primeros|siguientes|posteriores|[uú]ltimos)\s+)?a[ñn]os?\b"),
    ("remuneraciones", r"\s*(?:veces\s+(?:la\s+|su\s+)?)?(?:remuneraci[oó]n(?:es)?|sueldos?)\b(?:\s+mensual(?:es)?)?(?:\s+unificadas?)?"),
]
UNIDAD_RE = "|".join(f"(?P<u_{u}>{r})" for u, r in UNIDADES)
DINERO = {"USD", "sucres", "SBU", "SMV", "FB", "UVC", "remuneraciones", "salarios"}
TIEMPO = {"horas", "dias", "dias_habiles", "semanas", "meses", "anios"}

PREFIJO = r"(?P<pre>USD\s*\$?\.?|US\s*\$\.?|U\$S|US\$|\$\.?|S\s?/\.?)"
_NUM = rf"(?:{CIFRAS}|{LETRAS})"
_PAREN_TRAS = (
    r"\s*\(\s*(?:(?:USD|US)\s*\$?\.?|\$\.?|S/\.?)?\s*(?P<GRUPO>" + _NUM
    + r")\s*(?P<GRUPO_u>%\s?o(?=\s*\))|%0|%|USD|US\$|d[oó]lares|d[ií]as|meses|a[ñn]os|horas|SBUs?|RBUM?|SBU)?\s*\)"
)
MENCION = re.compile(
    rf"(?:{PREFIJO}\s*)?(?<![\w.,/-])(?P<n1>{_NUM})(?:{_PAREN_TRAS.replace('GRUPO', 'n2')})?"
    rf"(?P<mult>\s+(?:mil|mill[oó]n|millones)\b)?(?:(?:{UNIDAD_RE}))?(?:{_PAREN_TRAS.replace('GRUPO', 'n3')})?",
    re.I,
)

FRACCION = re.compile(
    r"\b(?:(?P<num>una|dos|tres|cuatro)\s+(?P<den>tercera|cuarta|quinta)s?\s+partes?|"
    r"(?P<mit>la\s+mitad)(?P<mas>\s+m[aá]s\s+uno)?|"
    r"(?P<tnum>un|dos)\s+tercios?(?!\s+(?:de\s+)?(?:segundo|minuto))|(?P<doz>doceava)\s+parte)\b",
    re.I,
)
_FR_NUM = {"una": 1, "dos": 2, "tres": 3, "cuatro": 4}
_FR_DEN = {"tercera": 3, "cuarta": 4, "quinta": 5}
FRACCION_RANGO = {
    r"un(?:o|a)?\s+a\s+dos\s+tercios?": (Fraction(100, 3), Fraction(200, 3)),
    r"una?\s+tercera\s+a\s+dos\s+terceras\s+partes?": (Fraction(100, 3), Fraction(200, 3)),
    r"un\s+tercio\s+a\s+la\s+mitad": (Fraction(100, 3), Fraction(50)),
    r"una\s+cuarta\s+a\s+(?:la\s+)?mitad": (Fraction(25), Fraction(50)),
}

# ============================================================================
# 3. Comparadores literales G6 + F7 y detección de negación / exclusión
# ============================================================================

SENALES_ANTES = [
    ("igual o mayor", ">=", "<", r"(?:igual(?:es)?\s+o\s+(?:mayor|superior)(?:es)?|(?:mayor|superior)(?:es)?\s+o\s+igual(?:es)?)(?:\s+que)?"),
    ("igual o menor", "<=", ">", r"(?:igual(?:es)?\s+o\s+(?:menor|inferior)(?:es)?|(?:menor|inferior)(?:es)?\s+o\s+igual(?:es)?)(?:\s+que)?"),
    ("no menos de", ">=", ">=", r"no\s+menos(?=\s+de)"),
    ("no mayor de", "<=", "<=", r"no\s+(?:mayor|superior)(?:es)?(?=\s+(?:de|del|a|al|que)\b)"),
    ("no exceda", "<=", "<=", r"no\s+(?:exced|sobrepas|super(?=a|e|ar|en|an))\w*"),
    ("más de", ">", "<=", r"m[aá]s\s+all[aá]|m[aá]s(?=\s+del?\b)"),
    ("mayor", ">", "<=", r"mayor(?:es)?(?=\s+(?:de|del|a|al|que)\b)"),
    ("superior", ">", "<=", r"superior(?:es)?(?=\s+(?:de|del|a|al|que|en)\b)"),
    ("exceder", ">", "<=", r"(?:exced|excedier|sobrepas)\w*|super(?:a|e|ar|en|an|ando|ar[aá]n?)\b|pas(?:e|en|ar|ar[aá]n?)(?=\s+del?\b)"),
    ("por encima", ">", "<=", r"por\s+encima"),
    ("menos de", "<", ">=", r"menos(?=\s+del?\b)"),
    ("menor", "<", ">=", r"menor(?:es)?(?=\s+(?:de|del|a|al|que)\b)"),
    ("inferior", "<", ">=", r"inferior(?:es)?(?=\s+(?:de|del|a|al|que|en)\b)"),
    ("por debajo", "<", ">=", r"por\s+debajo"),
    ("al menos", ">=", ">=", r"al\s+menos|por\s+lo\s+menos|cuando\s+menos|como\s+m[ií]nimo|(?:un\s+)?m[ií]nim[oa](?:\s+(?:de|legal|previa|del))*(?:\s+(?:ser[aá]|es|equivalente\s+a|continua\s+previa\s+de))?"),
    ("como máximo", "<=", "<=", r"(?:como|cuando)\s+m[aá]s|(?:como\s+m[aá]ximo|(?:un\s+)?m[aá]xim[oa](?:\s+(?:de|del))*(?:\s+(?:ser[aá]|es))?|tope(?:\s+de)?|l[ií]mite(?:\s+m[aá]ximo)?(?:\s+de)?|a\s+m[aá]s\s+tardar)"),
    ("hasta que cumpla", "<=", "<=", r"hasta\s+(?:que\s+(?:(?:se\s+)?(?:cumpl|transcurr)\w*)|(?:cumplir|completar))"),
    ("hasta", "<=", "<=", r"hasta(?!\s+(?:que|cuando)\b)(?:\s+(?:por|llegar\s+a|completar|alcanzar))?"),
    ("limitado a", "<=", "<=", r"(?:limitad[oa]s?|no\s+podr[aá]\s+exceder)(?:\s+(?:en\s+su\s+monto|a\s+un\s+m[aá]ximo\s+del?))*"),
    ("durante los últimos", "<=", "<=", r"(?:durante|en)\s+(?:los|las|uno\s+de\s+los)\s+(?:[uú]ltim[oa]s)"),
    ("bajar de", "<", ">=", r"baj(?:e|ar[aá]n?|en)\s+de"),
    ("desde", ">=", ">=", r"desde|a\s+partir\s+de(?:l)?\b"),
    ("dentro de", "<=", "<=", r"dentro\s+de(?:l)?|en\s+el\s+(?:transcurso|lapso)\s+de"),
    ("no antes de", ">=", ">=", r"no\s+antes\s+de"),
    ("antes de", "<", ">=", r"antes\s+de(?:l)?(?:\s+(?:expirar|vencer|transcurrir|cumplir(?:se)?))?"),
    ("anterior a", "<", ">=", r"anterior(?:es)?\s+a(?:l)?\b"),
    ("después de", ">", "<=", r"despu[eé]s\s+de(?:l)?|posterior(?:es|idad)?\s+a(?:l)?\b"),
    ("cumplido", ">=", "<", r"transcurrid[oa]s?|cumplid[oa]s?|cumple[n]?|cumpla[n]?|cumplir[e]?|cumpliere[n]?|pasad[oa]s?"),
    ("fracción de votos", ">=", ">=", r"(?:vot(?:o|os)(?:\s+(?:favorables?|conformes?|afirmativos?))?|decisi[oó]n|solicitud)\s+de\b"),
]
SENALES_ANTES_C = [(n, op, neg, re.compile(rf"\b(?:{rx})", re.I)) for n, op, neg, rx in SENALES_ANTES]

SENALES_DESPUES = [
    ("o más", ">=", r"(?:\s+(?:de\s+(?:edad|servicio|aportaciones|imposiciones|experiencia)|por\s+ciento|salarios?))?\s*,?\s*(?:(?:o|y)\s+m[aá]s\b(?!\s+(?:tardar\b|de\s+(?:\d|dos|tres|cuatro|cinco|diez|un)\b))|(?:o|y)\s+(?:mayor|superior)(?:es)?\b(?!\s+(?:a|al|de|que)\b))"),
    ("o menos", "<=", r"(?:\s+de\s+edad)?\s*,?\s*(?:(?:o|y)\s+menos\b(?!\s+de\b)|(?:o|y)\s+(?:menor|inferior)(?:es)?\b(?!\s+(?:a|al|de|que)\b))"),
    ("en adelante", ">=", r"(?:\s+de\s+edad|\s+salarios?)?\s*,?\s*en\s+adelante"),
    ("más uno", ">=", r"\s*m[aá]s\s+un[oa]\b"),
    ("como mínimo tras", ">=", r"(?:\s+de\s+(?:anticipaci[oó]n|antelaci[oó]n))?\s*,?\s*(?:por\s+lo\s+menos|como\s+m[ií]nimo|al\s+menos|cuando\s+menos)(?!\s+(?:de|del|el|la|los|las|un|una|\d))"),
    ("como máximo tras", "<=", r"\s*,?\s*como\s+m[aá]ximo"),
    ("de anticipación", ">=", r"\s*(?:\(\d+\)\s*)?(?:d[ií]as\s+)?(?:de\s+anticipaci[oó]n|de\s+antelaci[oó]n)"),
    ("antes del acto", ">=", r"\s*(?:antes|de\s+anterioridad|anteriores?\s+a)\b"),
]
SENALES_DESPUES_C = [(n, op, re.compile(rf"(?:{rx})", re.I)) for n, op, rx in SENALES_DESPUES]

ROTULOS_C = [
    ("rótulo máximo", "<=", re.compile(r"\b(?:(?:porcentaje|monto|valor|plazo|n[uú]mero|cuant[ií]a|l[ií]mite|tope)\s+m[aá]xim[oa]|m[aá]xim[oa]\s+(?:porcentaje|monto|valor|plazo|l[ií]mite)|l[ií]mites?\s*:|(?:no\s+)?(?:regir[aá]|exceder[aá])\s+el\s+l[ií]mite|m[aá]ximo\s+de\s+(?:trabajo|duraci[oó]n)|tiempo\s+m[aá]ximo)\b", re.I)),
    ("rótulo mínimo", ">=", re.compile(r"\b(?:(?:porcentaje|monto|valor|plazo|n[uú]mero|cuant[ií]a)\s+m[ií]nim[oa]|m[ií]nim[oa]\s+(?:porcentaje|monto|valor|plazo)|pensi[oó]n\s+m[ií]nima|impuesto\s+m[ií]nimo|personal\s+m[ií]nimo|mejora\s+m[ií]nima|duraci[oó]n\s+no\s+menor)\b", re.I)),
]

_REL = (
    r"(?:\s*(?:\b(?:de|del|a|al|los|las|el|la|lo|un|una|unos|unas|que|por|ser|en|valor|monto|equivalente|"
    r"equivalentes|plazo|t[eé]rmino|lapso|per[ií]odo|tiempo|edad|n[uú]mero|total|valores|ingresos|ventas|"
    r"cantidad|suma|multa|pena|tasa|tarifa|porcentaje|privativa|libertad|duraci[oó]n|capital|ejercicio|"
    r"equivalencia|aproximadamente|menos|mas|primeros|siguientes|[uú]ltimos|salarios?|remuneraci[oó]n(?:es)?|"
    r"sueldos?|b[aá]sicas?|b[aá]sicos?|unificad[oa]s?|mensual(?:es)?|durante|con|sus|su|cada|todo|conjunto|"
    r"inclusive|USD|US)\b|\$|\(|,|:|«|“|\"))*\s*"
)
RELLENO = re.compile(_REL, re.I)
NEGACION_COMP = re.compile(
    r"\b(?:no(?!\s+(?:justificad|permanente|econ[oó]mic|monetari|remunerad|profesional))|"
    r"ni|nunca|jam[aá]s|tampoco|ning[uú]n[ao]?|"
    r"sin(?!\s+(?:perjuicio|embargo|necesidad|justa|causa|motivo|justificaci)))\b",
    re.I,
)
NO_NIEGA = re.compile(r"\bno\s+(?:obstante|s[oó]lo|solamente)\b", re.I)
ENFASIS = re.compile(r",?\s*\ben\s+ning[uú]n\s+(?:caso|momento|supuesto|evento)\b\s*,?", re.I)
CORTE = re.compile(
    r"[;:]|,(?!\s*(?:en\s+ning|ni\b))|\b(?:cuando|cuy[oa]s?|si|siempre\s+que|salvo|excepto|"
    r"a\s+menos\s+que|mientras|pero|sino|que|quien(?:es)?)\b",
    re.I,
)
SIN_QUE = re.compile(r"\bsin\s+que\b|\ben\s+ning[uú]n\s+caso\s+que\b", re.I)
MONEDA_FINAL = re.compile(r"(?:USD|US\s*\$|U\$S|\$|S/\.?)\s*$", re.I)
NUMERO_RE = re.compile(rf"\d+(?:[.,´’']\d+)*|\b(?:{LETRAS})\b", re.I)
NO_CUENTA = re.compile(r"^(?:un|una|uno|primer|primero|primera)$", re.I)
UNIDAD_TRAS = re.compile(r"^\s*\)?\s*(?:%|por\s+ciento|d[ií]as?(?:\s+h[aá]biles)?|mes(?:es)?|a[ñn]os?|horas?|semanas?|d[oó]lares)?\)?", re.I)
COORDINADA = re.compile(r"\b(?:y|ni)\s+(?:de\s+|a\s+)?(?:(?:las|los)\s+)?$", re.I)
PERIODICIDAD = re.compile(r"(?:al\s+menos|por\s+lo\s+menos|como\s+m[ií]nimo|m[ií]nimo)\s+(?:una\s+vez\s+)?cada\s*$", re.I)

# Exclusión explícita (lección G6): «inadmisibles las que ofrezcan menos de...», «no se admitirán...»
EXCLUYE_CTX = re.compile(
    r"\b(?:no\s+ser[aá]n?\s+admisibles?|inadmisibles?|tampoco\s+(?:las|los)\s+que|quedan\s+excluid[oa]s|"
    r"se\s+excluir[aá]n?|se\s+rechazar[aá]n?|no\s+se\s+admitir[aá]n?)\b",
    re.I,
)

# ============================================================================
# 4. Conceptos jurídicos abiertos (Bommarito L4)
# ============================================================================

_MEDIDA = r"(?:plazo|t[eé]rmino|tiempo|lapso|per[ií]odo|monto|valor|cantidad|suma|multa|sanci[oó]n|garant[ií]a|porcentaje|cuant[ií]a|pensi[oó]n)"
_ABIERTO = r"(?:razonables?|prudencial(?:es)?|prudentes?|adecuad[oa]s?|suficientes?|proporcional(?:es)?|convenientes?|oportun[oa]s?|equitativ[oa]s?|just[oa]s?\b)"
CANTIDAD_ABIERTA = re.compile(
    rf"\b{_MEDIDA}\s+(?:\w+\s+){{0,2}}?{_ABIERTO}|"
    rf"\b{_MEDIDA}\s+que\s+(?:el|la)\s+(?:juez|jueza|autoridad|tribunal|superintendencia|director\w*)\s+(?:\w+\s+){{0,2}}?"
    r"(?:estime|considere|juzgue|determine|fije|señale)|\bprudencialmente\b",
    re.I,
)
_VERBO_CAMBIA = r"(?:prorrogables?|prorrogad[oa]|prorrogar(?:se)?|ampliad[oa]|ampliar(?:se)?|ampliaci[oó]n|extender(?:se)?|reducid[oa]|reducir(?:se)?)"
EXCEPCION_ABIERTA = re.compile(
    r"\b(?:salvo|excepto|a\s+menos\s+que|a\s+no\s+ser\s+que)\b[^.;]{0,80}?\b(?:justificad[oa]s?|justificadamente|justa\s+causa|"
    r"fuerza\s+mayor|caso\s+fortuito|excepcional(?:es)?|graves?|razonables?)\b|"
    rf"\b{_VERBO_CAMBIA}\b[^.;]{{0,90}}?(?:\b(?:justificad[oa]s?|justificadamente|excepcional(?:es|mente)?|motivad[oa]s?|"
    r"fuerza\s+mayor|razones?\s+de)\b|\ba\s+(?:criterio|juicio)\b)|"
    rf"\bexcepcional\w*\b[^.;]{{0,90}}?\b{_VERBO_CAMBIA}\b",
    re.I,
)

# ============================================================================
# 5. Contextos y filtros de exclusión
# ============================================================================

MULTA = re.compile(r"\bmulta|\bsanci[oó]n\s+corresponder[aá]\s+a\b|\bsanci[oó]n(?:es)?\s+pecuniaria|\bsancionad[oa]s?\s+con\b", re.I)
PENA = re.compile(
    r"\bpena\s+ser[aá]\b|\bcon\s+(?:la\s+)?pena\s+de\b|penas?\s+privativas?|privativ[oa]s?\s+de\s+(?:la\s+)?libertad|"
    r"privaci[oó]n\s+de\s+(?:la\s+)?libertad|\bprisi[oó]n|\breclusi[oó]n|(?:trabajo|servicio)\s+comunitario|"
    r"\bpena\s+(?:de(?!\s+(?:multa|suspensi|clausura|inhabilit|destituci))|no)\b",
    re.I,
)
EDAD_TRAS = re.compile(r"^\s*(?:o\s+m[aá]s\s+)?(?:o\s+menos\s+)?de\s+edad\b|^\s*cumplidos\b", re.I)
_PERSONA = (
    r"(?:persona|ni[ñn][oa]|adolescente|hij[oa]|ciudadan|adult|menor|mayor|trabajador|estudiante|afiliad|"
    r"residente|joven|j[oó]venes|mujer|hombre|extranjer|ecuatorian|beneficiari|aspirante|postulante|miembro)"
)
EDAD_ANTES = re.compile(
    r"(?:\bedad\s+(?:\w+\s+){0,3}(?:de|a)\s+(?:los\s+)?|\bcumpl(?:i(?:do|dos|da|das|r|re|eren|era|eran|ere)|a|an|e|en)\s+(?:(?:los|las)\s+)?|"
    r"(?:hij[oa]s?|ni[ñn][oa]s?)\b[^.;:()]{0,40}?\bhasta\s+(?:los\s+)?|"
    rf"{_PERSONA}\w*[^.;:()]{{0,70}}?\b(?:mayor|menor)(?:es)?\s+(?:de|a|que)\s+(?:los\s+)?)$",
    re.I,
)
TERMINO = re.compile(r"\bt[eé]rmino\b(?!\s+de\s+(?:la\s+)?distancia)", re.I)
TERMINO_TRAS = re.compile(r"^\s*\)?\s*,?\s*(?:el\s+)?t[eé]rmino\s+(?:que\s+(?:se\s+)?(?:correr|contar|cont)|para\s+\w+r\b)", re.I)
PLAZO_PAL = re.compile(r"\bplazo\b", re.I)
FECHA = re.compile(r"^\s*(?:\(\d+\)\s*)?del?\s+mes\s+de\b", re.I)
HORA_RELOJ = re.compile(r"^\s*(?:horas?\s*)?de(?:l|\s+cada)\s+d[ií]a\b", re.I)
NOMBRE_NORMA = re.compile(r"(?i:Ley|Fondo)\b[^.;]{0,60}(?:Distribuci[oó]n|Asignaci(?:[oó]n|ones))[^.;]{0,25}\bdel\s+$")
GEOGRAFIA = re.compile(
    r"\b(?:coordenadas?|r[ií]o|quebrada|estero|lindero|aguas\s+(?:arriba|abajo)|confluencia|loma|cordillera|"
    r"carretero|v[ií]a\s+(?:a|que)|rumbo|latitud|longitud|desde\s+este\s+punto)\b",
    re.I,
)
FRONTERA = re.compile(r"[;\n]|\.\s+(?=[A-ZÁÉÍÓÚÑ¿“\"«])")
CENTAVOS = re.compile(r"(?<![\w/])(\d{1,2})/100(?=\s*\()")
ENTRE = re.compile(
    r"^\s*(?:,\s*)?(?:a|y|hasta|al|-|–|ni\s+m[aá]s\s+de|y\s+hasta(?:\s+(?:el|la|por))?|y\s+menos\s+de|"
    r"(?:y|ni)\s+(?:no\s+)?(?:mayor|superior)\s+(?:a|de)|e\s+inferiores?\s+(?:a|al))\s*"
    r"(?:(?:el|la|los|las)\s+)?(?:(?:(?:un|el|como)\s+)?m[aá]ximo\s+(?:de\s+)?|(?:USD|US\$|\$)\s*)?$",
    re.I,
)
ABRE_RANGO = re.compile(
    r"\b(?:m[aá]s\s+de|superiores?\s+(?:a|al)|equivalentes?\s+(?:a|al)|de|entre|desde|del|menos\s+de|menor\s+(?:a|de))"
    r"(?:\s*:)?\s+(?:(?:el|la|los|las|un\s+m[ií]nimo\s+de)\s+)?(?:(?:USD|US\$|\$)\s*)?$",
    re.I,
)
_CONV = {
    ("meses", "anios"): ("meses", 1, 12), ("anios", "meses"): ("meses", 12, 1),
    ("dias", "meses"): None, ("semanas", "dias"): ("dias", 7, 1), ("dias", "semanas"): ("dias", 1, 7),
    ("horas", "dias"): ("horas", 1, 24), ("dias", "horas"): ("horas", 24, 1),
}
PCT_DE_SBU = re.compile(
    r"^\s*\)?\s*(?:de\s+(?:un[ao]?\s+(?:\(1\)\s+)?|la\s+|el\s+)?|del\s+)(?:salarios?\s+b[aá]sicos?(?:\s+unificados?)?|"
    r"remuneraci[oó]n(?:es)?\s+(?:mensual\s+)?b[aá]sicas?(?:\s+m[ií]nimas?)?(?:\s+unificadas?)?)"
    r"(?:\s+(?:del?\s+)?(?:(?:el|la)\s+)?trabajador(?:es)?(?:\s+en\s+general)?)?",
    re.I,
)
VOTO_ANTES = re.compile(
    r"\b(?:(?:(?:vot(?:o|os|aci[oó]n)|decisi[oó]n)(?:\s+(?!de\b)[\wáéíóú]+){0,3}|aprobaci[oó]n|solicitud|"
    r"mayor[ií]a|conformidad|acuerdo|asistencia|presencia|concurrencia|qu[oó]rum|cu[oó]rum|respaldo|voluntad|pedido)\s+"
    r"(?:de|del)|adoptad[oa]s?\s+por|represent(?:e|en|an|a)|se\s+requerir[aá]n?)\s+(?:al\s+menos\s+)?(?:(?:las|los|la)\s+)?$",
    re.I,
)
POR_ANTES = re.compile(r"\b(?:con|por)\s+(?:al\s+menos\s+)?(?:(?:las|los|la)\s+)?$", re.I)
MIEMBROS_TRAS = re.compile(
    r"^\s*(?:partes?\s+)?(?:de\s+(?:(?:las|los|sus)\s+)?)?(?:y\s+(?:las\s+)?)?(?:votos|miembros|integrantes|"
    r"asamble[ií]stas|juezas|jueces|consejeros|vocales)\b",
    re.I,
)
_CELDA_NUM = re.compile(r"^\s*(?:USD|US\$|\$)?\s*[\d.,´’']+\s*$")


def segmentos(texto: str) -> list[tuple[int, int]]:
    out = []
    pos = 0
    for linea in texto.split("\n"):
        ini_l = pos
        pos += len(linea) + 1
        if linea.lstrip().startswith("|"):
            cortes = [(0, len(linea))]
        else:
            cortes, a = [], 0
            for m in FRONTERA.finditer(linea):
                cortes.append((a, m.start() + 1))
                a = m.end()
            cortes.append((a, len(linea)))
        for a, b in cortes:
            while a < b and linea[a].isspace():
                a += 1
            while b > a and linea[b - 1].isspace():
                b -= 1
            if a < b:
                out.append((ini_l + a, ini_l + b))
    return out


def _valor(txt: str | None, dinero: bool):
    if txt is None:
        return None, None, False
    if txt[0].isdigit():
        v, amb = parse_cifras(txt, dinero)
        return v, "cifras", amb
    return parse_letras(txt), "letras", False


def menciones(texto: str) -> list[dict]:
    texto_n = re.sub(r"(?<=\d)[´’'](?=\d{3})", ".", texto)
    texto_n = re.sub(r"(?<=\d)\.\s(\d)(?=\s*(?:por\s+mil|por\s+ciento|%))", r",\1 ", texto_n)
    texto_n = re.sub(r"\b(dos|tres|cuatro|seis|ocho)(\s)(cientos)\b", lambda m: m.group(1) + m.group(3) + m.group(2), texto_n, flags=re.I)
    centavos = {x.start(): Fraction(int(x.group(1)), 100) for x in CENTAVOS.finditer(texto_n)}
    texto_n = CENTAVOS.sub(lambda x: " " * len(x.group(0)), texto_n)
    out = []
    pos = 0
    while True:
        m = MENCION.search(texto_n, pos)
        if not m:
            break
        pos = m.end() if m.end() > m.start() else m.start() + 1
        unidad = next((u for u, _ in UNIDADES if m.group(f"u_{u}") is not None), None)
        pre = m.group("pre")
        if pre:
            moneda = "sucres" if pre.upper().startswith("S") else "USD"
            if unidad is None or unidad == moneda:
                unidad = moneda
        dinero = unidad in DINERO
        v1, f1, amb1 = _valor(m.group("n1"), dinero)
        vc, vl, amb = (v1, None, amb1) if f1 == "cifras" else (None, v1, amb1)
        for g in ("n2", "n3"):
            v, f, a = _valor(m.group(g), dinero)
            if f == "cifras" and vc is None:
                vc, amb = v, amb or a
            elif f == "letras" and vl is None:
                vl = v
        if unidad is None:
            for g in ("n2", "n3"):
                pu = (m.group(f"{g}_u") or "").lower()
                if pu == "%":
                    unidad = "pct"
                elif pu.startswith(("sbu", "rbu")):
                    unidad = "SBU"
        if unidad is None:
            fin = m.end("n2") + 1 if m.group("n2") else m.end("n1")
        else:
            fin = m.end()
        while fin > m.start() and texto_n[fin - 1].isspace():
            fin -= 1
        if m.group("mult"):
            k = 1000 if m.group("mult").strip().lower() == "mil" else 1_000_000
            if vc is not None:
                vc *= k
            if vl is not None:
                vl *= k
        if vl == 100 and vc not in (None, 100) and texto_n[m.start() :].lower().startswith("ciento") \
                and texto_n[max(0, m.start() - 4) : m.start()].lower() == "por ":
            vl = None
        cent = sum(f for p, f in centavos.items() if m.start() < p < fin)
        if cent and vl is not None:
            vl += cent
        valor = vc if vc is not None else vl
        if valor is None and unidad is None:
            continue
        if unidad is None and not pre and not m.group("mult") and m.group("n1").lower() in ("un", "una") \
                and re.match(r"\s+(?:m[aá]ximo|m[ií]nimo)\b", texto_n[m.end("n1") : m.end("n1") + 12], re.I):
            continue
        out.append({
            "ini": m.start(), "fin": fin, "valor": valor, "cifras": vc, "letras": vl,
            "unidad": unidad, "ambiguo": amb,
            "literal": (m.group(f"u_{unidad}") or "").strip() if unidad and m.groupdict().get(f"u_{unidad}") else (pre or ""),
        })
    return out


def pct_de_salario(texto: str, ms: list[dict]) -> list[dict]:
    out, tope = [], -1
    for x in ms:
        if x["ini"] < tope:
            continue
        if out and x["unidad"] and out[-1]["unidad"] == x["unidad"] and out[-1]["valor"] == x["valor"] \
                and re.match(r"^[\s,()]*$", texto[out[-1]["fin"] : x["ini"]]):
            out[-1] = dict(out[-1], fin=x["fin"])
            continue
        if x["unidad"] == "pct" and x["valor"] is not None:
            m = PCT_DE_SBU.match(texto[x["fin"] : x["fin"] + 160])
            if m and re.search(
                r"unificad|trabajador|salario\s+b[aá]sico\s*$",
                m.group(0) + texto[x["fin"] + m.end() : x["fin"] + m.end() + 25],
                re.I,
            ) and not re.match(r"\s*del?\s+(?!trabajador)\w", texto[x["fin"] + m.end() : x["fin"] + m.end() + 25]):
                x = dict(
                    x, fin=x["fin"] + m.end(), unidad="SBU", valor=x["valor"] / 100,
                    cifras=None, letras=None, literal="% de salario básico",
                )
                tope = x["fin"]
        out.append(x)
    return out


def unir_rangos(texto: str, ms: list[dict]) -> list[dict]:
    out = []
    i = 0
    while i < len(ms):
        a = ms[i]
        b = ms[i + 1] if i + 1 < len(ms) else None
        hueco = texto[a["fin"] : b["ini"]].strip().lower() if b else ""
        valido = (
            b
            and not (hueco.startswith(",") and a["unidad"] is None)
            and not (
                hueco == "y"
                and not re.search(
                    r"\bentre\s+(?:(?:el|la|los|las)\s+)?(?:(?:USD|US\$|\$)\s*)?$",
                    texto[max(0, a["ini"] - 30) : a["ini"]],
                    re.I,
                )
            )
            and not (a["unidad"] is None and a["valor"] is not None and 1800 <= a["valor"] <= 2100 and b["unidad"] != a["unidad"])
        )
        if (
            valido
            and a["valor"] is not None
            and b["valor"] is not None
            and b["unidad"]
            and ENTRE.match(texto[a["fin"] : b["ini"]])
            and (
                ABRE_RANGO.search(texto[max(0, a["ini"] - 30) : a["ini"]])
                or (a["literal"] and a["unidad"] == b["unidad"] and re.match(r"^\s*[-–]\s*$", texto[a["fin"] : b["ini"]]))
            )
            and "\n" not in texto[a["ini"] : b["fin"]]
        ):
            ua = a["unidad"] or b["unidad"]
            ub = b["unidad"]
            if ua == "pct" and ub == "SBU" and b["literal"] == "% de salario básico":
                conv = ("SBU", Fraction(1, 100), 1)
            elif ua == ub:
                conv = (ub, 1, 1)
            else:
                conv = _CONV.get((ua, ub))
            if conv:
                u, ka, kb = conv
                lo_v, hi_v = a["valor"] * ka, b["valor"] * kb
                if not (hueco.startswith(",") and lo_v > hi_v):
                    r = dict(b)
                    r.update(
                        ini=a["ini"], fin=b["fin"], unidad=u,
                        rango=(lo_v, hi_v),
                        ambiguo=a["ambiguo"] or b["ambiguo"],
                        disc=[x for x in (a, b) if x["cifras"] is not None and x["letras"] is not None and x["cifras"] != x["letras"]],
                        valor=None, cifras=None, letras=None,
                    )
                    out.append(r)
                    i += 2
                    continue
        out.append(a)
        i += 1
    return out


def fracciones(texto: str) -> list[dict]:
    out = []
    for rx, (lo, hi) in FRACCION_RANGO.items():
        for m in re.finditer(rf"\b{rx}\b", texto, re.I):
            out.append({
                "ini": m.start(), "fin": m.end(), "valor": None, "rango": (lo, hi),
                "cifras": None, "letras": None, "unidad": "pct", "fraccion": True,
                "ambiguo": False, "literal": m.group(0), "mas_uno": False, "disc": [],
            })
    rangos = [(c["ini"], c["fin"]) for c in out]
    for m in FRACCION.finditer(texto):
        if any(a <= m.start() < b for a, b in rangos):
            continue
        if m.group("mit"):
            v = Fraction(50)
        elif m.group("tnum"):
            v = Fraction({"un": 1, "dos": 2}[m.group("tnum").lower()] * 100, 3)
        elif m.group("doz"):
            v = Fraction(100, 12)
        else:
            v = Fraction(_FR_NUM[m.group("num").lower()] * 100, _FR_DEN[m.group("den").lower()])
        out.append({
            "ini": m.start(), "fin": m.end(), "valor": v, "cifras": None, "letras": v,
            "unidad": "pct", "fraccion": True, "ambiguo": False, "literal": m.group(0),
            "mas_uno": bool(m.group("mas")),
        })
    return out


def _cortar_en_numero(antes: str) -> str:
    ult = 0
    for m in NUMERO_RE.finditer(antes):
        if not NO_CUENTA.match(m.group(0)):
            ult = m.end()
    return antes[ult:]


def _senal_pegada(antes: str, fraccion: bool = False):
    antes = MONEDA_FINAL.sub("", antes)
    antes = _cortar_en_numero(antes)
    mejor = None
    for nombre, op, neg, rx in SENALES_ANTES_C:
        if nombre == "fracción de votos" and not fraccion:
            continue
        for m in rx.finditer(antes):
            cola = antes[m.end() :]
            if not RELLENO.fullmatch(cola):
                continue
            if nombre in ("desde", "cumplido") and len(cola.strip()) > 30:
                continue
            if nombre == "más de" and re.search(r"\ba\s+$", antes[: m.start()], re.I) \
                    and re.match(r"\s+de(?:l\b|\s+(?:la|las|los|el)\b)", antes[m.end() :], re.I):
                continue
            clave = (m.end(), -m.start())
            if mejor is None or clave > mejor[0]:
                mejor = (clave, m.start(), nombre, op, neg)
    if mejor is None:
        return None
    _, ini, nombre, op, neg = mejor
    if neg != op:
        previo = SIN_QUE.sub(" nunca ", ENFASIS.sub(" nunca ", antes[:ini]))
        previo = CORTE.split(NO_NIEGA.sub(" ", previo)[-140:])[-1]
        if NEGACION_COMP.search(previo[-90:]):
            op = neg
            nombre = "no " + nombre
    return nombre, op


def senal_antes(antes: str, fraccion: bool = False):
    s = _senal_pegada(antes, fraccion)
    if s or not COORDINADA.search(antes):
        return s
    previos = [m for m in NUMERO_RE.finditer(antes) if not NO_CUENTA.match(m.group(0))]
    while previos and len(antes) - previos[-1].start() < 90:
        m = previos.pop()
        if antes[: m.start()].rstrip().endswith("("):
            continue
        s = senal_antes(antes[: m.start()], fraccion)
        return s if s and s[1] != "=" else None
    return None


def senal_despues(despues: str):
    for nombre, op, rx in SENALES_DESPUES_C:
        if rx.match(despues):
            return nombre, op
    return None


def senal_rotulo(texto: str):
    ops = {(n, op) for n, op, rx in ROTULOS_C if rx.search(texto)}
    if len({op for _, op in ops}) == 1:
        return sorted(ops)[0]
    return None


def leer_operador(oracion: str, i: int, j: int, es_rango: bool, en_tabla: bool, intro: str | None, es_frac: bool):
    if en_tabla:
        a = oracion.rfind("|", 0, i) + 1
        b = oracion.find("|", j)
        b = len(oracion) if b < 0 else b
        zona, zi, zj = oracion[a:b], i - a, j - a
    else:
        zona, zi, zj = oracion, i, j
    antes, despues = zona[:zi], zona[zj : zj + 90]
    if es_rango:
        frag = zona[zi:zj]
        nums = [m for m in NUMERO_RE.finditer(frag) if not NO_CUENTA.match(m.group(0))] or list(NUMERO_RE.finditer(frag))
        entre = frag[nums[0].end() : nums[-1].start()] if len(nums) > 1 else frag
        s = senal_antes(antes)
        op_min = s[1] if s and s[1] in (">", ">=") else ">="
        op_max = (
            "<"
            if re.search(r"menos\s+de|(?<!no\s)(?<!ni\s)\b(?:inferior(?:es)?|menor(?:es)?)\s+(?:a|al|de)\b", entre, re.I)
            and not re.search(r"\b(?:no|ni)\s+(?:m[aá]s|mayor|superior)", entre, re.I)
            else "<="
        )
        return op_min, op_max, (s[0] if s else "rango")
    if PERIODICIDAD.search(antes):
        return None, "<=", "periodicidad"
    # «treinta días a un año de prisión»
    if re.match(r"\s*a\s+[\wáéíóúñ]+(?:\s+\(\d+\))?\s+(?:a[ñn]os?|meses|d[ií]as)\s+de\s+(?:prisi|reclusi|privaci)", despues, re.I):
        return ">=", None, "desde_pena"
    d = senal_despues(despues) or senal_despues(UNIDAD_TRAS.sub("", despues, count=1))
    a = senal_antes(antes, fraccion=es_frac)
    if d and a and a[0] == "dentro de" and d[0] in ("antes del acto", "de anticipación"):
        d = None
    if a and a[0] == "hasta" and re.match(r"\s*antes\b", despues, re.I):
        return ">=", None, "hasta_antes"
    if d:
        op = d[1]
        return (op, None, d[0]) if op in (">", ">=") else (None, op, d[0])
    if a:
        op = a[1]
        return (op, None, a[0]) if op in (">", ">=") else (None, op, a[0])
    if es_frac:
        miembros = MIEMBROS_TRAS.match(despues)
        if VOTO_ANTES.search(antes[-90:]) or (POR_ANTES.search(antes[-90:]) and miembros):
            return ">=", None, "mayoria"
    if en_tabla:
        celdas, pos, mia = oracion.split("|"), 0, None
        for n, c in enumerate(celdas):
            if pos <= i < pos + len(c) + 1:
                mia = n
            pos += len(c) + 1
        if mia is not None and _CELDA_NUM.match(celdas[mia]) and re.search(r"\$|USD", oracion):
            if mia + 1 < len(celdas) and _CELDA_NUM.match(celdas[mia + 1]) and re.search(r"[.,]\d", celdas[mia + 1]):
                return ">=", None, "columna_desde"
            if mia > 0 and _CELDA_NUM.match(celdas[mia - 1]) and re.search(r"[.,]\d|^\s*[-–]\s*$", celdas[mia - 1]):
                return None, "<=", "columna_hasta"
    r = senal_rotulo(antes + " " + (intro or ""))
    if r:
        op = r[1]
        return (op, None, r[0]) if op in (">", ">=") else (None, op, r[0])
    return "=", "=", "exacto"


def _clasificar_cuantitativo(texto: str, ini_or: int, fin_or: int, intro: str | None, c: dict) -> tuple[str, str]:
    u = c["unidad"]
    antes = texto[ini_or : c["ini"]]
    ctx = (intro or "") + " " + texto[ini_or:fin_or]
    if u == "meses" and re.match(r"\s+de\s+edad\b", texto[c["fin"] : c["fin"] + 12], re.I):
        return "umbral", u
    if u == "anios" and not re.match(
        r"\s*(?:\(\d+\)\s*)?(?:o\s+m[aá]s\s+)?(?:de|en(?:\s+(?:el|la))?)\s+(?:aport|imposic|cotiz|servicio|trabajo|experiencia|ejercicio|labor|funci[oó]n)",
        texto[c["fin"] : c["fin"] + 40],
        re.I,
    ):
        tras = texto[c["fin"] : c["fin"] + 40]
        v = c["valor"] if c["valor"] is not None else c.get("rango", (0, 0))[1]
        if v <= 120 and (EDAD_TRAS.match(tras) or EDAD_ANTES.search(antes[-110:])):
            if not re.search(r"(?:plazo|per[ií]odo|pena|t[eé]rmino|prescri\w+|antig[uü]edad|experiencia|duraci[oó]n)\b[^,.;]{0,30}$", antes, re.I):
                return "umbral", "anios_edad"
        if (
            v <= 100
            and re.search(r"\bedad\b[^.;,]{0,60}$", antes, re.I)
            and not re.search(r"resid|labor|servi|trabaj|aport|ejerc|v[aá]lid|vigen", antes[-60:], re.I)
            and not re.search(r"(?:plazo|per[ií]odo|pena|tiempo|antig[uü]edad|experiencia)\b[^.;]{0,50}$", antes, re.I)
        ):
            return "umbral", "anios_edad"
        if v <= 100 and re.search(rf"{_PERSONA}\w*\s+(?:tuvier\w*|teng\w*|tien\w*)\s+(?:m[aá]s|menos)\s+de\s*$", antes, re.I):
            return "umbral", "anios_edad"
        if (
            10 <= v <= 100
            and re.search(r"(?<!no )\b(?:mayor|menor)(?:es)?\s+de\s+$", antes, re.I)
            and not re.search(r"(?:plazo|per[ií]odo|pena|tiempo|lapso|antig[uü]edad|experiencia|duraci[oó]n)\b[^.;]{0,50}$", antes, re.I)
            and not re.match(r"\s*(?:de\s+(?:experiencia|plazo|duraci)|contados)", tras, re.I)
        ):
            return "umbral", "anios_edad"
    if u in ("meses", "anios") and re.search(r"\bmulta\s+(?:equivalente\s+a|de)\s+(?:hasta\s+)?$", antes, re.I):
        return "sancion", u
    if u == "meses" and (
        re.match(r"\s+de(?:l)?\s+(?:remuneraci|pensi[oó]n|renta|sueldo|salario|canon|arriendo)", texto[c["fin"] : c["fin"] + 24], re.I)
        or re.search(r"(?:pensi[oó]n|renta|remuneraci[oó]n|sueldo|canon)(?:es)?\s+de\s*$", antes, re.I)
    ):
        return "umbral", u
    if u in TIEMPO:
        if re.match(r"\s*a\s+[\wáéíóúñ]+(?:\s+\(\d+\))?\s+(?:a[ñn]os?|meses|d[ií]as)\s+de\s+(?:prisi|reclusi|privaci)", texto[c["fin"] : c["fin"] + 60], re.I):
            return "sancion", u
        if re.match(r"^\s*(?:\(\d+\)\s*)?de\s+(?:privaci[oó]n\s+de\s+(?:la\s+)?libertad|prisi[oó]n|reclusi[oó]n)", texto[c["fin"] : c["fin"] + 50], re.I):
            return "sancion", u
        pn = None
        for mm in PENA.finditer(antes[-250:]):
            pn = mm
        if (pn and not re.search(r"\b(?:plazo|t[eé]rmino)\b", antes[-250:][pn.end() :], re.I)) or (intro and PENA.search(intro) and not PLAZO_PAL.search(antes)):
            return "sancion", u
        return "plazo", u
    if u == "km":
        return "umbral", u
    if u == "remuneraciones":
        return ("sancion", u) if MULTA.search(ctx) else ("umbral", u)
    if u in ("pct", "por_mil"):
        if re.search(r"(?:remisi[oó]n|condonaci[oó]n|exoneraci[oó]n|rebaja|reducci[oó]n|exenci[oó]n|descuento)\b[^.;]{0,90}$", antes, re.I):
            return "porcentaje_tarifa", u
        cerca = antes[-70:]
        if MULTA.search(cerca) and not re.search(r"correspond|distribu|destin|asign", cerca, re.I):
            return "sancion", u
        if intro and MULTA.search(intro) and not re.search(r"correspond|distribu|destin|asign", antes, re.I):
            return "sancion", u
        return "porcentaje_tarifa", u
    if re.search(r"\bsanci[oó]n\s+(?:de|con)\b[^.;]{0,30}$", antes, re.I):
        return "sancion", u
    antes_clean = re.sub(r"\b(?:intereses|recargos|tributos?)\s*(?:,|y|e)\s*(?:las\s+)?multas\b", " ", antes, flags=re.I)
    if (
        MULTA.search(antes_clean)
        or (intro and MULTA.search(intro))
        or re.search(r"\bde\s+multa\b", texto[c["fin"] : c["fin"] + 30], re.I)
        or re.match(r"^[^.;]{0,60}\bmulta\b", texto[c["fin"] : c["fin"] + 60], re.I)
    ):
        return "sancion", u
    return "umbral", u


def extraer_cuantitativos(texto: str, tipo_unidad: str = "") -> list[dict]:
    """Extrae reglas cuantitativas (y marcas L4 abiertas) con offsets exactos en `texto`."""
    ed, co = lc.mascaras(texto)
    rf = lc.rangos_reforma(texto, tipo_unidad)
    segs = segmentos(texto)
    ms = unir_rangos(texto, pct_de_salario(texto, menciones(texto)))
    cand = [c for c in ms if c["unidad"]] + fracciones(texto)
    cand.sort(key=lambda c: (c["ini"], c["fin"]))
    out = []
    ocupado = -1
    j = 0
    for c in cand:
        if c["ini"] < ocupado:
            continue
        if c["valor"] is None and "rango" not in c:
            continue
        if lc._dentro(c["ini"], ed) or lc._dentro(c["ini"], co) or lc._dentro(c["ini"], rf):
            continue
        if re.match(r"^\s+completos?\b", texto[c["fin"] : c["fin"] + 12]) and c["valor"] == 1 \
                and not re.search(r"\b(?:cabo\s+de|durad[oa]|durante|interrumpida)\s*$", texto[max(0, c["ini"] - 16) : c["ini"]], re.I):
            continue
        if c["unidad"] == "horas" and re.search(r"(?:desde|hasta|entre|a)\s+las\s*$", texto[max(0, c["ini"] - 30) : c["ini"]], re.I) \
                and HORA_RELOJ.match(texto[c["fin"] : c["fin"] + 20]):
            continue
        if c["unidad"] == "horas" and re.match(r"[^.;()]{0,20}\(\s*\d{1,2}\s*[hH:]\s*\d{2}", texto[c["fin"] : c["fin"] + 40]):
            continue
        if c["unidad"] in ("remuneraciones", "salarios") and re.match(r"una?\s+(?:remuneraci|sueldo|salario\b)", texto[c["ini"] : c["fin"]], re.I) \
                and not re.search(
                    r"(?:equivalente\s+(?:a|al)|multa\s+de|hasta|igual\s+a|\bcon|m[aá]s|menos\s+de|pago\s+de|indemnizaci[oó]n\s+de|m[aá]ximo\s+de|m[ií]nimo\s+de|reserva)\s+$",
                    texto[max(0, c["ini"] - 30) : c["ini"]],
                    re.I,
                ):
            continue
        if re.search(r"\ben\s+$", texto[max(0, c["ini"] - 4) : c["ini"]], re.I) and re.match(r"un\s+d[ií]a\s+h[aá]bil", texto[c["ini"] : c["fin"]], re.I):
            continue
        if c["unidad"] == "remuneraciones" and c["valor"] == 1 and re.match(r"\s+(?:equitativ|just|adecuad|digna)", texto[c["fin"] : c["fin"] + 20]):
            continue
        if c["unidad"] == "km" and GEOGRAFIA.search(texto[max(0, c["ini"] - 200) : c["fin"] + 200]):
            continue
        if c["unidad"] == "dias" and FECHA.match(texto[c["fin"] : c["fin"] + 25]):
            continue
        if NOMBRE_NORMA.search(texto[max(0, c["ini"] - 90) : c["ini"]]):
            continue
        while j < len(segs) and segs[j][1] <= c["ini"]:
            j += 1
        if j >= len(segs):
            continue
        a, b = segs[j]
        b = max(b, c["fin"])
        intro = None
        for ia, ib in reversed(segs[:j]):
            if texto[ib - 1] == ":":
                intro = texto[ia:ib]
                break
            if a - ia > 1500:
                break
        clase, um = _clasificar_cuantitativo(texto, a, b, intro, c)
        if clase == "umbral" and um == "SBU" and intro and re.match(r"\s*Personas\s+(?:naturales|jur[ií]dicas)", intro) \
                and MULTA.search(texto[max(0, a - 400) : a]):
            clase = "sancion"
        if um == "salarios":
            um = "SBU"
        antes = texto[a : c["ini"]]
        if um == "dias" and TERMINO.search(antes[-90:]):
            t = [x.start() for x in TERMINO.finditer(antes)]
            p = [x.start() for x in PLAZO_PAL.finditer(antes)]
            if not p or max(t) > max(p):
                um = "dias_habiles"
        tras_um = texto[c["fin"] : c["fin"] + 40]
        if um == "dias" and (re.match(r"^\s*(?:de\s+)?t[eé]rmino\b", tras_um, re.I) or TERMINO_TRAS.match(tras_um)):
            um = "dias_habiles"

        oracion = texto[a:b]
        en_tabla = oracion.startswith("|")
        es_rango = "rango" in c
        op_min, op_max, senal = leer_operador(
            oracion, c["ini"] - a, c["fin"] - a, es_rango, en_tabla, intro, bool(c.get("fraccion"))
        )
        excluye = bool(EXCLUYE_CTX.search(antes[-100:]) and not re.search(r"\b(?:salvo|excepto)\b", antes[-50:], re.I))

        indet = None
        if CANTIDAD_ABIERTA.search(oracion):
            indet = "l4_cantidad_abierta"
        elif EXCEPCION_ABIERTA.search(oracion):
            indet = "l4_excepcion_abierta"

        discrepancia = False
        val_cifras = None
        val_letras = None
        if es_rango:
            lo, hi = c["rango"]
            val_min, val_max = lo, hi
            if c.get("disc"):
                discrepancia = True
                val_cifras, val_letras = c["disc"][0]["cifras"], c["disc"][0]["letras"]
        else:
            v = c["valor"]
            if op_min == "=" and op_max == "=":
                val_min, val_max = v, v
            elif op_min is not None:
                val_min, val_max = v, None
            else:
                val_min, val_max = None, v
            if not c.get("fraccion") and c["cifras"] is not None and c["letras"] is not None and c["cifras"] != c["letras"]:
                discrepancia = True
                val_cifras, val_letras = c["cifras"], c["letras"]

        out.append({
            "ini": c["ini"], "fin": c["fin"], "oracion_ini": a, "oracion_fin": b,
            "oracion": oracion, "fragmento": texto[c["ini"] : c["fin"]], "intro": intro or "",
            "clase": "indeterminado_l4" if indet else clase,
            "clase_base": clase,
            "op_min": None if indet else op_min,
            "val_min": None if indet else val_min,
            "op_max": None if indet else op_max,
            "val_max": None if indet else val_max,
            "unidad": None if indet else um,
            "excluye": False if indet else excluye,
            "senal": senal,
            "indeterminado": indet,
            "discrepancia": discrepancia,
            "val_cifras": val_cifras,
            "val_letras": val_letras,
            "en_tabla": en_tabla,
        })
        ocupado = c["fin"]
    return out


# ============================================================================
# 6. Ámbito, sujeto y clasificación deóntica/estructural + L4
# ============================================================================

AMBITO_POR_SLUG = [
    ("constitucional", re.compile(r"constitucion|garantias-jurisdiccionales|control-constitucional|corte-constitucional|defensoria-del-pueblo", re.I)),
    ("electoral", re.compile(r"electoral|organizaciones-politicas|participacion-ciudadana|consejo-nacional-electoral", re.I)),
    ("tributario", re.compile(r"tributari|impuesto|aduana|arancel|fiscal|finanzas-publicas|reactivacion-de-la-economia|eficiencia-economica|fomento-productivo|sostenibilidad-fiscal", re.I)),
    ("laboral", re.compile(r"trabajo|laboral|servicio-publico|carrera|salario|empleo|artesano|joven|amazonica", re.I)),
    ("penal", re.compile(r"penal|extincion-de-dominio|lavado-de-activos|drogas|estupefacientes|crimen|inteligencia|seguridad-publica", re.I)),
    ("familia", re.compile(r"civil|ninez|adolescencia|familia|mujer|violencia|identidad|registro-civil|adulto-mayor", re.I)),
    ("seguridad_social", re.compile(r"seguridad-social|pension|jubilacion|iess|isspol|issfa|policia-nacional", re.I)),
    ("militar_policial", re.compile(r"fuerzas-armadas|defensa-nacional|policia|militar|disciplina", re.I)),
    ("financiero", re.compile(r"monetario|financiero|bancos|mercado-de-valores|seguros|economia-popular|cooperativ", re.I)),
    ("societario", re.compile(r"companias|mercantil|comercio|competencia|consumidor|emprendimiento|propiedad-intelectual|conocimientos", re.I)),
    ("transito", re.compile(r"transporte|transito|movilidad|aeronautica|aviacion|maritim|navegacion|puertos", re.I)),
    ("salud", re.compile(r"salud|medicamentos|tabaco|alimentos|sanitari|donacion|trasplante|discapacidades", re.I)),
    ("ambiental", re.compile(r"ambient|agua|recursos-hidricos|forestal|biodiversidad|mineria|hidrocarburos|energia|galapagos|tierras", re.I)),
    ("administrativo", re.compile(r"administrativo|organizacion-territorial|cootad|contratacion-publica|contraloria|funcion-legislativa|funcion-judicial|notarial|procesos|comunicacion|educacion|cultura|canton|universidad", re.I)),
]


def inferir_ambito(slug: str, titulo: str) -> str:
    txt = f"{slug} {titulo}"
    for amb, rx in AMBITO_POR_SLUG:
        if rx.search(txt):
            return amb
    return "general"


SUJETOS_RE = [
    ("cne", re.compile(r"\b(?:consejo\s+nacional\s+electoral|CNE|junta\s+provincial\s+electoral|[oó]rganos?\s+administrativos?\s+electorales?)\b", re.I)),
    ("tce", re.compile(r"\b(?:tribunal\s+contencioso\s+electoral|TCE)\b", re.I)),
    ("empleador", re.compile(r"\b(?:empleador(?:es|a|as)?|patrono|empresa\s+industrial)\b", re.I)),
    ("trabajador", re.compile(r"\b(?:trabajador(?:es|a|as)?|aprendiz|aprendices|obrero|servidor(?:es|a|as)?\s+p[uú]blic)\b", re.I)),
    ("juez", re.compile(r"\b(?:juez|jueza|jueces|tribunal|corte|fiscal|fiscal[ií]a|autoridad\s+judicial)\b", re.I)),
    ("contribuyente", re.compile(r"\b(?:contribuyente|sujeto\s+pasivo|agente\s+de\s+retenci[oó]n|postor)\b", re.I)),
    ("institucion_financiera", re.compile(r"\b(?:instituci[oó]n\s+financiera|entidad(?:es)?\s+financiera|banco|cooperativa\s+de\s+ahorro)\b", re.I)),
    ("administracion", re.compile(r"\b(?:administraci[oó]n|ministerio|superintendencia|agencia|municipio|gobierno\s+aut[oó]nomo|GAD|estado|autoridad\s+(?:competente|nacional|rectora)|servicio\s+de\s+rentas)\b", re.I)),
    ("militar_policial", re.compile(r"\b(?:militar|fuerzas\s+armadas|polic[ií]a\s+nacional|uniformado)\b", re.I)),
    ("beneficiario", re.compile(r"\b(?:beneficiari[oa]|afiliad[oa]|pensionista|viud[oa]|derechohabiente|adoptante|adoptado|ni[ñn][oa]|adolescente)\b", re.I)),
    ("persona_juridica", re.compile(r"\b(?:persona\s+jur[ií]dica|compa[ñn][ií]a|sociedad|operador|medio\s+de\s+comunicaci[oó]n)\b", re.I)),
    ("persona_natural", re.compile(r"\b(?:persona\s+natural|ciudadan[oa]|ecuatorian[oa]|persona\s+retornada|consumidor|usuario)\b", re.I)),
]


def inferir_sujeto(texto: str) -> str:
    for suj, rx in SUJETOS_RE:
        if rx.search(texto):
            return suj
    return "general"


RE_VIGENCIA_ID = re.compile(r"^disposicion-(?:final|derogatoria|reformatoria|transitoria)", re.I)
RE_VIGENCIA_TXT = re.compile(r"\b(?:entrar[aá]\s+en\s+vigencia|der[oó]g(?:ase|anse|uense)|ref[oó]rmase|sustit[uú]yase|a\s+partir\s+de\s+su\s+publicaci[oó]n\s+en\s+el\s+registro\s+oficial)\b", re.I)
RE_DEFINICION = re.compile(r"\b(?:para\s+(?:los\s+)?efectos\s+de\s+esta\s+ley\s*,?\s*se\s+entiende|se\s+entiende\s+por|se\s+define\s+como|se\s+denominar[aá]|definiciones\b)\b", re.I)
RE_PROHIBICION = re.compile(r"\b(?:se\s+proh[ií]be[n]?|queda[n]?\s+prohibid[oa]s?|es\s+prohibid[oa]|en\s+ning[uú]n\s+caso\s+podr[aá]n?|no\s+podr[aá]n?\s+(?:ser|ejercer|realizar|exigir|cobrar|contratar|superar|exceder|celebrar|adoptar|admitir))\b", re.I)
RE_COMPETENCIA = re.compile(r"\b(?:son\s+(?:atribuciones|competencias|funciones|facultades)|corresponde\s+a(?:l|\s+la)|le\s+compete|ejercer[aá]\s+la\s+rector[ií]a|ser[aá]\s+competente|tendr[aá]\s+(?:como\s+)?(?:atribuci[oó]n|competencia))\b", re.I)
RE_OBLIGACION = re.compile(r"\b(?:deber[aá]n?|est[aá]n?\s+obligad[oa]s?|es\s+obligatori[oa]|tendr[aá]n?\s+la\s+obligaci[oó]n|tiene[n]?\s+el\s+deber|son\s+obligaciones)\b", re.I)
RE_ABIERTO_GRAL = re.compile(
    r"\b(?:buena\s+fe|plazo\s+razonable|inter[eé]s\s+(?:superior|p[uú]blico|social)|debida\s+diligencia|"
    r"principios?\s+(?:rectores|fundamentales|generales)|objeto\s+de\s+esta\s+ley|finalidad\s+de\s+esta\s+ley)\b",
    re.I,
)


def primera_oracion_limpia(texto: str) -> str:
    """Devuelve una subcadena exacta verificable (<= 400 chars) del texto del artículo."""
    segs = segmentos(texto)
    for a, b in segs:
        s = texto[a:b]
        if len(s) >= 12:
            return s if len(s) <= 400 else s[:400]
    t = texto.strip()
    return t if len(t) <= 400 else t[:400]


def clasificar_estructural(uid: str, texto: str) -> tuple[str, str, str]:
    """Clasifica un artículo sin regla cuantitativa en clase deóntica/estructural o indeterminado_l4.

    Retorna (clase, condicion, cita_literal) con garantía `cita_literal in texto`.
    """
    segs = segmentos(texto)

    def buscar_cita(rx: re.Pattern) -> str | None:
        for a, b in segs:
            s = texto[a:b]
            if rx.search(s):
                return s if len(s) <= 400 else s[:400]
        return None

    if RE_VIGENCIA_ID.match(uid):
        c = buscar_cita(RE_VIGENCIA_TXT) or primera_oracion_limpia(texto)
        return "vigencia", "disposicion_temporal_o_modificatoria", c
    if (c := buscar_cita(RE_DEFINICION)) is not None:
        return "definicion", "definicion_legal", c
    if (c := buscar_cita(RE_PROHIBICION)) is not None:
        return "prohibicion", "prohibicion_expresa", c
    if (c := buscar_cita(RE_COMPETENCIA)) is not None:
        return "competencia", "atribucion_competencia", c
    if (c := buscar_cita(RE_OBLIGACION)) is not None:
        return "obligacion", "mandato_obligatorio", c
    if (c := buscar_cita(RE_VIGENCIA_TXT)) is not None:
        return "vigencia", "clausula_vigencia_o_reforma", c
    if (c := buscar_cita(RE_ABIERTO_GRAL)) is not None:
        return "indeterminado_l4", "l4_principio_o_concepto_abierto", c
    return "indeterminado_l4", "l4_declarativo_o_abierto", primera_oracion_limpia(texto)


# ============================================================================
# 7. Tablas markdown de tramos (para auditoría Z3)
# ============================================================================

def _num_celda(s: str) -> Fraction | None:
    s = s.strip().strip("*").replace("USD", "").replace("US$", "").replace("$", "").replace("%", "").strip()
    if re.fullmatch(CIFRAS, s):
        return parse_cifras(s, dinero=True)[0]
    return None


def extraer_tablas_tramos(texto: str) -> list[dict]:
    bloques, actual, pos = [], [], 0
    for linea in texto.split("\n"):
        if linea.lstrip().startswith("|"):
            actual.append((pos, linea))
        elif linea.strip():
            if actual:
                bloques.append(actual)
                actual = []
        pos += len(linea) + 1
    if actual:
        bloques.append(actual)
    out = []
    for b in bloques:
        filas = [[c.strip() for c in l.strip().strip("|").split("|")] for _, l in b]
        filas = [(f, b[i]) for i, f in enumerate(filas) if not all(re.fullmatch(r":?-{2,}:?|", c) for c in f)]
        if len(filas) < 3:
            continue
        cab = filas[0][0]
        cab_txt = " ".join(cab).lower()
        if not re.search(r"fracci[oó]n\s+b[aá]sica|exceso\s+hasta|desde.*hasta|impuesto|rango|tramo|cuant[ií]a", cab_txt):
            continue
        parsed_rows = []
        for f, (off, raw_line) in filas[1:]:
            vals = [_num_celda(c) for c in f]
            if any(v is not None for v in vals):
                parsed_rows.append({"linea": raw_line, "offset": off, "valores": vals})
        if len(parsed_rows) >= 3:
            out.append({"ini": b[0][0], "cabecera": cab, "filas": parsed_rows})
    return out
