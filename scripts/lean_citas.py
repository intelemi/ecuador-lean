#!/usr/bin/env python3
"""F5: extractor determinista de citas del corpus de leyes de Ecuador.

Lee el texto de una unidad (campo `texto` de articulos.jsonl) y devuelve
sus citas con contexto, unidad citada y norma citada resuelta a slug.
No usa modelos ni puntuaciones difusas: tabla exacta de alias normalizados
(titulo y catalogo curado lean/datos/alias.tsv) con la coincidencia más larga.

Contextos (solo `normativo` entra en la lista de referencias rotas):
  normativo           cita del texto vigente de la unidad
  nota-editorial      dentro de un paréntesis con R.O. o «Reformado/Sustituido por...»
  texto-citado        dentro de comillas (texto que una reforma inserta o sustituye)
  instruccion-reforma el párrafo ordena reformar, sustituir, derogar... otra norma
  remision-historica  «artículos 57 a 60 vigentes con antelación a la reforma»: cita a texto anterior
Clases:
  interna   artículo o disposición de la misma norma
  externa   artículo o disposición de otra norma
  norma     mención de una norma entera, sin artículo
  relativa  «artículo anterior», «siguiente», «este artículo»... (se cuenta, no se comprueba)
Resolución:
  resuelta              la norma citada es un slug del corpus
  norma-no-reconocida   nombre de norma que no está en la tabla de alias
  homonimo-historico    nombre de una norma histórica ya sustituida (Constitución Política,
                        Código Penal, Código de Procedimiento Civil...): no se resuelve a la vigente
  anafora-sin-antecedente «de dicha Ley» sin norma previa en la unidad
  no-resuelta           cita sin destino expreso en una oración que nombra otra norma: no se sabe
                        si es interna, así que no se comprueba
  ambigua               el alias apunta a varias normas vigentes
"""
import re
import sys
import unicodedata
from pathlib import Path

def _slugify(s):
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode()
    s = re.sub(r"[^a-z0-9]+", "-", s.lower()).strip("-")
    return s


def art_key(num):
    n = num.lower().strip()
    n = re.sub(r"\s+", " ", n)
    if "innumerado" in n or "..." in n or n == "s/n":
        return None
    n = re.sub(r"\s*[\.\-]\s*", "-", n)
    n = re.sub(r"[()]", "", n)
    return _slugify(n)

VERSION_EXTRACTOR = "1.4.0"

# ---------------------------------------------------------------- normalización


def sin_acentos(s):
    s = unicodedata.normalize("NFD", s)
    return "".join(c for c in s if unicodedata.category(c) != "Mn")


def normalizar(s):
    """Minúsculas, sin acentos, solo [a-z0-9] y espacios simples."""
    s = sin_acentos(s.lower()).replace("º", "o").replace("°", "o")
    return " ".join(re.sub(r"[^a-z0-9]+", " ", s).split())


# ---------------------------------------------------------------- ordinales

_UNID = {"primer": 1, "primero": 1, "primera": 1, "segundo": 2, "segunda": 2, "tercer": 3, "tercero": 3,
         "tercera": 3, "cuarto": 4, "cuarta": 4, "quinto": 5, "quinta": 5, "sexto": 6, "sexta": 6,
         "septimo": 7, "septima": 7, "setimo": 7, "octavo": 8, "octava": 8, "noveno": 9, "novena": 9}
_DEC = {"decimo": 10, "decima": 10, "vigesimo": 20, "vigesima": 20, "trigesimo": 30, "trigesima": 30,
        "cuadragesimo": 40, "cuadragesima": 40, "quincuagesimo": 50, "quincuagesima": 50,
        "sexagesimo": 60, "sexagesima": 60, "septuagesimo": 70, "septuagesima": 70,
        "octogesimo": 80, "octogesima": 80, "nonagesimo": 90, "nonagesima": 90}
_ESP = {"undecimo": 11, "undecima": 11, "duodecimo": 12, "duodecima": 12, "unico": 0, "unica": 0}

ORD_PAL = sorted(list(_UNID) + list(_DEC) + list(_ESP), key=len, reverse=True)
_ACENTO = {"a": "[aá]", "e": "[eé]", "i": "[ií]", "o": "[oó]", "u": "[uúü]"}


def _con_acentos(pal):
    return "".join(_ACENTO.get(ch, ch) for ch in pal)


ORD_RE = r"(?:%s)" % "|".join(_con_acentos(p) for p in ORD_PAL)
# «décimo tercero», «decimotercera», «vigésimo-primera»
ORDS_RE = rf"{ORD_RE}(?:[\s\-]?{ORD_RE})?"


def ordinal_a_num(s):
    """'décimo tercero' -> 13; 'única' -> 0; None si no es ordinal."""
    n = normalizar(s).replace("-", " ")
    if n in _ESP:
        return _ESP[n]
    total = 0
    resto = n.replace(" ", "")
    for pal in sorted(_DEC, key=len, reverse=True):
        if resto.startswith(pal):
            total += _DEC[pal]
            resto = resto[len(pal):]
            break
    if resto:
        if resto in _UNID:
            total += _UNID[resto]
            resto = ""
        elif resto in _ESP:
            total += _ESP[resto]
            resto = ""
    return total if (total and not resto) else None


_ORD_FEM = {1: "primera", 2: "segunda", 3: "tercera", 4: "cuarta", 5: "quinta", 6: "sexta", 7: "septima",
            8: "octava", 9: "novena", 10: "decima", 11: "decima-primera", 12: "decima-segunda",
            20: "vigesima", 30: "trigesima", 40: "cuadragesima", 50: "quincuagesima", 60: "sexagesima",
            70: "septuagesima", 80: "octogesima", 90: "nonagesima"}

# ---------------------------------------------------------------- patrones de cita

ART_PAL = r"(?:art[íi]culos?|arts?\s*\.|art\b)"
# número de artículo: 15, 15.1, 15-A, 15 A, 15.a, 5 bis, 3°, 41.3.2
LETRA = r"(?:bis|ter|qu[aá]ter|quinquies|sexies|septies|octies|(?-i:[A-Z])(?![a-záéíóúñA-ZÁÉÍÓÚÑ\)]))"
NUM = rf"(?:\d+(?:[\.\-]\d+)*(?:\s*[\.\-]?\s*{LETRA}(?![\w]))?|\d+)\s*[°º]?"
NUM_O_ORD = rf"(?:{NUM}|{ORDS_RE}\b)"
SEP = r"(?:\s*,\s*y\s+|\s*,\s*e\s+|\s*,\s*|\s+y\s+|\s+e\s+|\s+o\s+)"
RANGO = r"(?:\s+(?:al|a|hasta(?:\s+el)?)\s+)"
# tras un separador, un ordinal seguido de «inciso», «numeral»... no es otro artículo («artículo 568, primer inciso»)
SIGUIENTE_ITEM = rf"(?:{NUM}|{ORDS_RE}\b(?!\s+(?:incisos?|p[aá]rrafos?|numerales?|literales?|ordinales?)\b))"
LISTA = rf"{NUM_O_ORD}(?:(?:{SEP}|{RANGO}){SIGUIENTE_ITEM})*"

SUB_PRE = (r"(?:(?P<subk>numeral(?:es)?|n[uú]meros?|nums?\.|literal(?:es)?|lits?\.|incisos?|p[aá]rrafos?)\s+"
           r"(?P<subv>[^,;:]{1,40}?)\s+(?:del|de\s+los)\s+)")

CITA = re.compile(
    rf"(?:{SUB_PRE})?(?P<art>{ART_PAL})\s*(?P<nums>{LISTA})(?![\w])",
    re.I)

DISP = re.compile(
    rf"(?:la|las)?\s*(?P<pal>disposici[oó]n(?:es)?)\s+(?P<tipo>general(?:es)?|transitoria(?:s)?|reformatoria(?:s)?|"
    rf"derogatoria(?:s)?|final(?:es)?|especial(?:es)?|interpretativa(?:s)?)\s+(?P<ord>{ORDS_RE})\b",
    re.I)

RELATIVA = re.compile(
    rf"\b(?:{ART_PAL})\s+(?:anterior(?:es)?|precedente(?:s)?|siguiente(?:s)?|que\s+antecede|innumerado\s+(?:anterior|siguiente))\b"
    rf"|\b(?:este|presente|dicho|mismo|referido|citado|indicado|mencionado|aludido|antedicho)\s+{ART_PAL}"
    rf"|\b(?:el|los)\s+{ART_PAL}\s+(?:innumerados?)\b",
    re.I)

# Destino tras la cita
INTERNA = re.compile(
    r"^\s*,?\s*(?:de|del)\s+(?:[eé]st[ae]|la\s+presente|el\s+presente|presente)\s+"
    r"(?:ley|c[oó]digo|constituci[oó]n|reglamento|cuerpo\s+(?:legal|normativo)|norma(?:tiva)?|decreto|estatuto|"
    r"codificaci[oó]n|ley\s+org[aá]nica|c[oó]digo\s+org[aá]nico|instrumento|libro)\b(?!\s+reformatori[ao])", re.I)
ANAFORA = re.compile(
    r"^\s*,?\s*(?:de|del)\s+(?:la|el)?\s*(?:dicha|dicho|misma|mismo|citada|citado|referida|referido|mencionada|"
    r"mencionado|indicada|indicado|antes\s+citad[ao]|aludid[ao])\s+(?:ley|c[oó]digo|cuerpo\s+legal|norma|reglamento|decreto)\b",
    re.I)
NORMA_TRAS = re.compile(r"^\s*,?\s*(?:(?:de|en)\s+(?:la|el)\s+|del\s+|de\s+)", re.I)
LIBRO_TRAS = re.compile(r"^\s*,?\s*del\s+libro\s+([ivxlc]+|\d+|primero|segundo|tercero|cuarto|quinto)\b", re.I)
SUBK_NUM = r"(?:numerales|numeral|n[uú]meros?|nums?\.|ordinales?)"
SUBK_NUM_PL = r"(?:numerales|n[uú]meros|nums\.|ordinales)"
SUBK_NUM_SG = r"(?:numeral|n[uú]mero|num\.|ordinal)"
SUBK_LIT = r"(?:literales|literal|lits?\.|letras?)"
SUBK_INC = r"(?:incisos?|p[aá]rrafos?)"
SUBK_INC_PL = r"(?:incisos|p[aá]rrafos)"
SUBK_INC_SG = r"(?:inciso|p[aá]rrafo)"
SUBK = rf"(?:{SUBK_NUM}|{SUBK_LIT}|{SUBK_INC})"
_SEP_SUB = r"\s*(?:,\s*y|,\s*e|,|y|e|o|al|a|hasta)\s*"
# Valores: numerales de 1-2 cifras («numerales 1, 2 y 7, 2072» -> 2072 es otro artículo), literales con letra.
SUBV_NUM = rf"(?:\d{{1,2}}(?:\.\d+)*(?![\d\w])(?:\s*[a-zñ]\))?|{ORDS_RE}\b)"
SUBV_LIT = r"(?:[a-zñ]\)|[a-zñ](?=\s*(?:[,;.]|\s(?:y|e|del?)\s)))"
SUBV_INC = rf"(?:{ORDS_RE}\b|final|[uú]ltimo|\d{{1,2}}(?![\d\w]))"
SUBV_LIST = (rf"(?:{SUBV_NUM}(?:{_SEP_SUB}{SUBV_NUM})*|{SUBV_LIT}(?:{_SEP_SUB}{SUBV_LIT})*|"
             rf"{SUBV_INC}(?:{_SEP_SUB}{SUBV_INC})*)")
# Con la palabra en singular («numeral 9, y 96 del COGEP», «inciso segundo, 22, 29») va un solo valor: lo que
# sigue son otros artículos. En plural, una lista. Los literales siempre admiten lista (una letra no es artículo).
SUB_ITEM = (rf"(?:{SUBK_NUM_PL}\s*{SUBV_NUM}(?:{_SEP_SUB}{SUBV_NUM})*|{SUBK_NUM_SG}\s*{SUBV_NUM}|"
            rf"{SUBK_LIT}\s*{SUBV_LIT}(?:{_SEP_SUB}{SUBV_LIT})*|"
            rf"{SUBK_INC_PL}\s*{SUBV_INC}(?:{_SEP_SUB}{SUBV_INC})*|{SUBK_INC_SG}\s*{SUBV_INC}|"
            rf"(?:{ORDS_RE}|[uú]ltimo)\s+(?:incisos?|p[aá]rrafos?|numerales?|literales?)\b)")
# una subunidad seguida de «del artículo» pertenece a la cita siguiente («artículo 3 y número 2 del artículo 58»)
DE_OTRA_CITA = (rf"(?!(?:(?:y|e|o)\s+)?(?:(?:{ORDS_RE}|[uú]ltimo)\s+(?:incisos?|p[aá]rrafos?)|"
                rf"(?:numeral(?:es)?|n[uú]meros?|incisos?|literal(?:es)?|letras?|p[aá]rrafos?)\s+[^,;.]{{1,20}}?)"
                rf"\s+(?:del|de\s+los)\s+art[íi]culos?\b)")
# Cola de una cita: lo que puede ir entre «artículo N» y su destino («de la Ley X»).
COLA = re.compile(
    r"\s*,?\s*(?:"
    rf"(?P<sub>{DE_OTRA_CITA}(?:(?:y|e)\s+|de(?:l|\s+la|\s+los)?\s+)?{SUB_ITEM})"         # numeral 4 literal d), primer inciso
    rf"|(?P<num>(?:y|e|o|al|a|hasta(?:\s+el)?)?\s*(?:(?<=\s)|(?<=,)){NUM}(?![\w])(?!\s*(?:%|d[ií]as|meses|a[ñn]os|horas|por\s+ciento|salarios|d[oó]lares)))"            # , 2072 / y 1444 / al 835
    r"|(?P<par>\(\s*(?:art[íi]?\.?|art[íi]culos?|arts?\.)?\s*\d+[^()]{0,24}\))"              # (851) (Art. 295) (120, num. 6)
    r"|(?P<sig>y\s+(?:siguientes|sgtes\.?|ss\.|concordantes|(?:dem[aá]s|m[aá]s)\s+(?:normas\s+|disposiciones\s+)?pertinentes))"
    rf"|(?P<est>(?:del|de\s+la|de\s+los)\s+(?:t[ií]tulo|cap[ií]tulo|secci[oó]n|par[aá]grafo|libro)\s+(?:[IVXLC]+\b|\d+|preliminar\b|{ORDS_RE}\b))"
    r"|(?P<pto>\.(?=\s+de[l\s]))"
    r")", re.I)
SUB_EN = re.compile(rf"(?P<subk>{SUBK})\s*(?P<subv>{SUBV_LIST})", re.I)


PAR_NUM = re.compile(r"\(\s*(?:art[íi]?\.?|art[íi]culos?|arts?\.)?\s*(\d+(?:[.\-]\d+)*)\s*\)$", re.I)


def cola(tras):
    """Consume la cola de una cita. Devuelve [(fin, extra_nums, sub, tipo)] tras cada pieza, en orden.
    Un número solo entre paréntesis tras un artículo («Art. 386 (349) del Código Tributario») es la numeración
    vigente que el editor añade a una remisión con numeración anterior: reemplaza al número que le precede.
    En `extra` va como ("par", clave); el que llama reemplaza el último número de la cita."""
    out = []
    pos = 0
    extra, sub = [], {}
    while True:
        m = COLA.match(tras, pos)
        if not m or m.end() == pos:
            break
        if m.group("num"):
            n = re.search(r"\d.*", m.group("num")).group(0).strip().rstrip("°º").strip()
            k = art_key(n)
            if k:
                extra = extra + [f"art-{k}"]
        elif m.group("par") and PAR_NUM.search(m.group("par")):
            k = art_key(PAR_NUM.search(m.group("par")).group(1))
            if k:
                extra = extra + [("par", f"art-{k}")]
        elif m.group("sub"):
            sub = dict(sub)
            for sm in SUB_EN.finditer(m.group("sub")):
                for kk, vv in _sub(sm.group("subk"), sm.group("subv")).items():
                    sub.setdefault(kk, vv)
        pos = m.end()
        out.append((pos, extra, sub, m.lastgroup))
    return out


# Notas editoriales y comillas
EDITORIAL = re.compile(
    r"\((?:[^()]|\([^()]*\))*?(?:R\.\s*O\.|Registro\s+Oficial|Suplemento|"
    r"(?:Reformad|Sustituid|Agregad|A[ñn]adid|Derogad|Suprimid|Eliminad|Incorporad|Renumerad|Interpretad|Declarad|Expedid)[oa]s?\s+(?:por|mediante|en))"
    r"(?:[^()]|\([^()]*\))*\)", re.I)
COMILLAS = re.compile(r"[“«\"][^”»\"]*[”»\"]")
_INF_REF = (r"(?:sustituir|incluir|agregar|a[ñn]adir|insertar|suprimir|eliminar|derogar|reformar|reemplazar|incorporar|"
            r"intercalar|renumerar)")
# «deberán incorporar los siguientes requisitos» (COIP art. 49) es norma, no reforma
_MODALES = ["deber[aá]n", "deber[aá]", "deben", "debe", "podr[aá]n", "podr[aá]", "pueden", "puede",
            "tendr[aá]n que", "tendr[aá] que", "tienen que", "tiene que", "habr[aá]n de", "habr[aá] de"]
_SIN_MODAL = "".join(f"(?<!{m}\\s)" for m in _MODALES)
REFORMA = re.compile(
    # imperativo con enclítico: «Sustitúyase», «agréguense», «Refórmase», «póngase»; no el infinitivo «agregarse»
    r"\b(?:sustit[uú]y|reempl[aá]c|agr[eé]g|a[ñn][aá]d|incorp[oó]r|interc[aá]l|ins[eé]rt|der[oó]g|supr[ií]m|elim[ií]n|"
    r"ref[oó]rm|renum[eé]r|incl[uú]y|modif[ií]qu|enm[ií]end|c[aá]mbi|subst[ií]tu|p[oó]ng|interpr[eé]t|introd[uú]zc)[a-záéíóúñ]*"
    r"(?<![aeiáéí]r)(?:se|nse)\b"
    r"|\bder[oó]ga(?:n)?se\b|\bse\s+(?:deroga|derogan|reforma|reforman|sustituye|sustituyen|agrega|agregan|suprime|elimina)\b"
    r"|\befect[uú]e?n?se\s+(?:las?\s+siguientes?\s+)?(?:reformas?|modificaci|cambios|sustituci)"
    r"|\bdir[aá]n?\s*:"
    # «realícense / háganse / introdúcense las siguientes reformas», «efectúense los siguientes cambios»
    r"|\b[a-záéíóúñ]+(?:se|nse)\s+(?:las?|los|el)\s+siguientes?\s+(?:reformas?|cambios?|modificaci[oó]n(?:es)?|enmiendas?|sustituci[oó]n(?:es)?)\b"
    # infinitivo al inicio de oración, numeral o artículo, con el objeto de la reforma en la misma oración:
    # «Sustituir el numeral 3 del artículo 126», «A continuación del literal w) del artículo 54, agregar...»,
    # «Art. 2.- Incorporar...»
    r"|(?:^|\n|[.:;]\s)\s*(?:\d+\.\s*|[a-z]\)\s*|art(?:[íi]culo|\.)\s*[\w.\-]+?\s*\.?\s*-\s*)?"
    r"(?:a\s+continuaci[oó]n\s+de[l]?\s+[^.\n]{0,80}?,\s*)?"
    rf"{_INF_REF}\b[^.\n]{{0,160}}?\b(?:art[ií]culo|numeral|literal|inciso|p[aá]rrafo|disposici[oó]n)"
    # infinitivo a media oración seguido del texto que se inserta
    rf"|{_SIN_MODAL}\b{_INF_REF}\s+(?:el|la|los|las)\s+siguientes?\b"
    rf"|(?:,\s*|\by\s+){_SIN_MODAL}{_INF_REF}\b(?=[^.\n]{{0,160}}?(?:el\s+siguiente|la\s+siguiente|los\s+siguientes|las\s+siguientes|[“«\"]))",
    re.I)

# ---------------------------------------------------------------- tabla de normas

# Nombres históricos que NO deben resolverse a la norma vigente que los sustituyó.
HISTORICOS = [
    "constitucion politica", "constitucion politica de la republica", "constitucion politica del ecuador",
    "constitucion politica de la republica del ecuador", "constitucion de 1998",
    "codigo penal", "codigo de procedimiento penal", "codigo de procedimiento civil",
    "codigo de ejecucion de penas", "codigo de ejecucion de penas y rehabilitacion social",
    "ley organica de regimen municipal", "ley de regimen municipal", "ley organica de regimen provincial",
    "ley de regimen provincial", "ley organica de juntas parroquiales rurales", "ley organica de la funcion judicial",
    "ley organica de servicio civil y carrera administrativa", "ley organica de servicio civil y carrera administrativa y de unificacion y homologacion de las remuneraciones del sector publico",
    "ley de modernizacion del estado", "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada",
    "ley de control constitucional", "ley de la jurisdiccion contencioso administrativa", "ley de lo contencioso administrativo",
    "ley de casacion", "ley general de instituciones del sistema financiero", "ley de regimen monetario y banco del estado",
    "ley de regimen monetario", "ley organica de administracion financiera y control", "ley de presupuestos del sector publico",
    "ley organica de responsabilidad estabilizacion y transparencia fiscal", "ley de contratacion publica",
    "ley de consultoria", "ley de propiedad intelectual", "ley de mercado de valores", "ley general de seguros",
    "ley de cheques", "ley de transito y transporte terrestres", "ley de transito", "ley de tierras baldias y colonizacion",
    "ley de desarrollo agrario", "ley de aguas", "ley de gestion ambiental", "ley forestal y de conservacion de areas naturales y vida silvestre",
    "ley de prevencion y control de la contaminacion ambiental", "ley de defensa del artesano", "ley de educacion",
    "ley organica de educacion superior de 2000", "ley de cooperativas", "ley de discapacidades", "ley organica de discapacidades",
    "ley de la policia nacional", "ley de personal de la policia nacional", "ley organica de la policia nacional",
    "ley de seguridad nacional", "ley de registro civil identificacion y cedulacion", "ley de telecomunicaciones",
    "ley especial de telecomunicaciones", "ley de radiodifusion y television", "ley de aviacion civil", "codigo aeronautico",
    "ley de extradicion", "ley de deporte educacion fisica y recreacion", "ley del deporte educacion fisica y recreacion",
    "ley de fomento industrial", "ley de facilitacion de las exportaciones y del transporte acuatico",
    "ley organica de aduanas", "ley de zonas francas", "ley organica de la contraloria general del estado de 1977",
    "ley de hidrocarburos de 1971", "ley de mineria de 1991", "ley de elecciones", "ley organica de elecciones",
    "ley de partidos politicos", "ley organica de control del gasto electoral y de la propaganda electoral",
    "ley de sustancias estupefacientes y psicotropicas", "ley organica de salud de 1971", "codigo de la salud",
    "ley de arbitraje y mediacion de 1963", "ley del anciano", "codigo de menores", "ley de seguridad social de 1942",
    "ley de lavado de activos", "ley para reprimir el lavado de activos",
]


SUFIJOS_PAIS = (" ecuatoriano", " ecuatoriana", " del ecuador", " de la republica del ecuador", " vigente")


def _variantes(nombre):
    """Variantes normalizadas de un título: sin paréntesis, sin «Codificación de», sin sufijo de país
    («Código Tributario ecuatoriano»), y «del» -> «de» tras Código/Ley Orgánica («Código de Trabajo»)."""
    out = set()
    n = normalizar(nombre)
    if n:
        out.add(n)
    sinpar = normalizar(re.sub(r"\([^)]*\)", " ", nombre))
    if sinpar:
        out.add(sinpar)
    for v in list(out):
        for pref in ("codificacion de la ", "codificacion del ", "codificacion de "):
            if v.startswith(pref):
                out.add(v[len(pref):])
    for v in list(out):
        for suf in SUFIJOS_PAIS:
            if v.endswith(suf):
                out.add(v[: -len(suf)])
    for v in list(out):
        m = re.match(r"^(codigo|ley organica|ley) del (.+)$", v)
        if m:
            out.add(f"{m.group(1)} de {m.group(2)}")
    return {v for v in out if len(v.split()) >= 2}


TEXTO_ACTUAL = [None]  # texto del que salen los tokens de _fin_nombre (para ver la puntuación entre ellos)
PROPIO = [None]  # slug de la norma que se está extrayendo (para la regla de prefijo)

CABEZAS = ("ley", "codigo", "constitucion", "codificacion", "reglamento", "decreto", "estatuto", "resolucion",
           "acuerdo", "convenio", "convencion", "tratado", "pacto", "ordenanza", "mandato", "protocolo", "instructivo")


class Tabla:
    """Alias normalizado -> slugs. Prefiere la norma vigente si hay varias."""

    def __init__(self, normas, extra=()):
        # normas: lista de dicts {slug, titulo, siglas: [..], alias: [..], estado}
        # extra: pares (nombre, slug) curados en lean/datos/alias.tsv
        self.normas = {n["slug"]: n for n in normas}
        self.alias = {}
        self.siglas = {}
        self.por_titulo = {}  # variante -> slugs cuyo TÍTULO la produce (manda sobre un alias de otra norma)
        for n in normas:
            for v in _variantes(n["titulo"]):
                self.por_titulo.setdefault(v, set()).add(n["slug"])
            for nombre in [n["titulo"], *n.get("alias", [])]:
                for v in _variantes(nombre):
                    self.alias.setdefault(v, set()).add(n["slug"])
            for sg in n.get("siglas", []):
                sg = sg.strip()
                if len(sg) >= 4 and re.fullmatch(r"[A-ZÁÉÍÓÚÑ]+", sg):
                    self.siglas.setdefault(sg, set()).add(n["slug"])
        # Si un nombre es el título de una norma y alias de otra (p. ej. la ley nueva lista como alias el
        # nombre de la ley que derogó), el nombre es de la norma que lo tiene por título.
        for v, ss in self.alias.items():
            if len(ss) > 1 and len(self.por_titulo.get(v, set()) & ss) == 1:
                self.alias[v] = self.por_titulo[v] & ss
        # Un nombre histórico no se resuelve a la norma vigente que lo sustituyó, salvo que el corpus lo declare
        # (título, o alias en el catalogo curado: «Ley de Mercado de Valores» es el Libro II del COMF). La lista solo
        # clasifica nombres que el corpus no tiene.
        self.historicos = {h for h in HISTORICOS if h not in self.alias}
        for nombre, slug in extra:
            if slug in self.normas:
                for v in _variantes(nombre):
                    self.alias.setdefault(v, set()).add(slug)
        self.max_pal = max(len(a.split()) for a in self.alias)
        self.cre = next((s for s in self.normas if s.startswith("constitucion-de-la-republica")), None)

    def elegir(self, slugs):
        slugs = sorted(slugs)
        if len(slugs) == 1:
            return slugs[0], "resuelta"
        vig = [s for s in slugs if self.normas[s]["estado"] == "vigente"]
        if len(vig) == 1:
            return vig[0], "resuelta"
        return (vig or slugs)[0], "ambigua"

    def nombre_en(self, texto):
        """Busca una norma al inicio de `texto` (lo que sigue a «de la»/«del»).
        Devuelve (slug|None, resolucion, nombre_superficie, largo_consumido)."""
        m = re.match(r"\s*([A-ZÁÉÍÓÚÑ]{4,})\b", texto)
        if m and m.group(1) in self.siglas:
            slug, res = self.elegir(self.siglas[m.group(1)])
            return slug, res, m.group(1), m.end()
        TEXTO_ACTUAL[0] = texto
        # Tokens con posición
        toks = [(t.group(0), t.start(), t.end()) for t in re.finditer(r"[^\W_]+", texto[:400])]
        norm_toks = [normalizar(t[0]) for t in toks]
        if not toks:
            return None, None, "", 0
        cab = norm_toks[0]
        if cab not in CABEZAS:
            return None, None, "", 0
        # Constitución sola o «de la República» (no «Política»)
        if cab == "constitucion":
            sig = norm_toks[1:4]
            if sig[:1] == ["politica"]:
                fin = self._fin_nombre(toks, norm_toks)
                return None, "homonimo-historico", texto[:toks[fin - 1][2]], toks[fin - 1][2]
            fin = 1
            if sig[:3] == ["de", "la", "republica"]:
                fin = 4
                if norm_toks[4:6] == ["del", "ecuador"]:
                    fin = 6
            return self.cre, "resuelta", texto[toks[0][1]:toks[fin - 1][2]], toks[fin - 1][2]
        # Coincidencia exacta más larga en la tabla de alias
        for k in range(min(self.max_pal, len(norm_toks)), 1, -1):
            cand = " ".join(norm_toks[:k])
            if cand in self.historicos and not self._sigue_nombre(norm_toks, k):
                return None, "homonimo-historico", texto[toks[0][1]:toks[k - 1][2]], toks[k - 1][2]
            if cand in self.alias and not self._sigue_nombre(norm_toks, k, toks):
                slug, res = self.elegir(self.alias[cand])
                return slug, res, texto[toks[0][1]:toks[k - 1][2]], toks[k - 1][2]
        # Sin coincidencia: nombre por heurística de mayúsculas
        if len(norm_toks) > 1 and norm_toks[1] in ("y", "e", "en", "a", "que", "con", "por", "sin", "al", "la", "el",
                                                    "los", "las", "o", "no", "nro", "n", "se"):
            if norm_toks[1] in ("no", "nro", "n") or (len(norm_toks) > 1 and norm_toks[1].isdigit()):
                fin = 2
                return None, "ley-por-numero", texto[toks[0][1]:toks[1][2]], toks[1][2]
            return None, None, "", 0
        if len(norm_toks) > 1 and norm_toks[1][:1].isdigit():
            return None, "ley-por-numero", texto[toks[0][1]:toks[1][2]], toks[1][2]
        fin = self._fin_nombre(toks, norm_toks)
        if fin <= 1:
            return None, None, "", 0
        nombre = texto[toks[0][1]:toks[fin - 1][2]]
        # «Codificación del Código de Trabajo» -> «Código de Trabajo»
        if cab == "codificacion" and len(norm_toks) > 2 and norm_toks[1] in ("de", "del"):
            salto = 3 if norm_toks[2] == "la" else 2
            s2, r2, n2, l2 = self.nombre_en(texto[toks[salto][1]:])
            if r2 in ("resuelta", "resuelta-prefijo", "homonimo-historico"):
                TEXTO_ACTUAL[0] = texto
                return s2, r2, texto[toks[0][1]:toks[salto][1] + l2], toks[salto][1] + l2
            TEXTO_ACTUAL[0] = texto
        # Nombre corto de una norma del corpus: prefijo (4+ palabras) de los alias de una sola norma
        nn = normalizar(nombre)
        if len(nn.split()) >= 4 and nn not in self.historicos:
            cands = set()
            for a, ss in self.alias.items():
                if a.startswith(nn + " "):
                    cands |= ss
            cands.discard(PROPIO[0])  # una ley no se cita a sí misma con un nombre recortado
            if cands:
                slug, res = self.elegir(cands)
                if res == "resuelta":
                    return slug, "resuelta-prefijo", nombre, toks[fin - 1][2]
        if normalizar(nombre) in self.historicos:
            return None, "homonimo-historico", nombre, toks[fin - 1][2]
        if cab not in ("ley", "codigo", "codificacion"):
            return None, "otro-instrumento", nombre, toks[fin - 1][2]
        return None, "norma-no-reconocida", nombre, toks[fin - 1][2]

    @staticmethod
    def _sigue_nombre(norm_toks, k, toks=None):
        """True si tras k tokens el nombre sigue sin puntuación de por medio con una palabra en mayúscula
        (entonces el alias corto no es la norma citada: «Ley de Compañías» ≠ «Ley de Compañías de Seguros»)."""
        if toks is None or k >= len(toks):
            return False
        texto = TEXTO_ACTUAL[0] or ""
        if re.search(r"[.,;:()\n\[\]“”«»\"]", texto[toks[k - 1][2]:toks[k][1]]):
            return False
        sig = toks[k][0]
        conect = ("de", "del", "la", "las", "los", "el", "y", "e", "para", "en", "a", "al", "sobre", "que", "con")
        if sig[:1].isupper() and not sig.isupper() and normalizar(sig) not in conect:
            return True
        if normalizar(sig) in ("de", "del", "para") and k + 1 < len(toks) and toks[k + 1][0][:1].isupper() \
                and not re.search(r"[.,;:()\n]", texto[toks[k][2]:toks[k + 1][1]]):
            return True
        return False

    @staticmethod
    def _fin_nombre(toks, norm_toks):
        conect = {"de", "del", "la", "las", "los", "el", "y", "e", "para", "en", "a", "al", "sobre", "que", "con",
                  "contra", "por", "sin"}
        fin = 1
        i = 1
        while i < len(toks):
            w = toks[i][0]
            hueco = texto_hueco = toks[i][1] - toks[i - 1][2]
            if hueco > 2 or (TEXTO_ACTUAL[0] is not None and re.search(r"[.,;:()\n\[\]“”«»\"]", TEXTO_ACTUAL[0][toks[i - 1][2]:toks[i][1]])):
                break
            if w[:1].isupper() or w.isdigit():
                fin = i + 1
            elif normalizar(w) in conect:
                pass
            else:
                break
            i += 1
        return fin


# ---------------------------------------------------------------- extracción


def _expandir(nums_txt):
    """'15, 16 y 18' -> ['15','16','18']; '319 al 331' -> rango; ordinales a número."""
    partes = re.split(rf"({SEP}|{RANGO})", nums_txt, flags=re.I)
    vals, ops = [], []
    for i, p in enumerate(partes):
        if i % 2 == 0:
            p = p.strip().rstrip("°º").strip()
            o = ordinal_a_num(p) if re.fullmatch(ORDS_RE, normalizar(p)) else None
            vals.append(str(o) if o else p)
        else:
            ops.append("rango" if re.fullmatch(RANGO, p, flags=re.I) else "lista")
    out = [vals[0]]
    for op, v in zip(ops, vals[1:]):
        if op == "rango" and out[-1].isdigit() and v.isdigit() and 0 < int(v) - int(out[-1]) <= 300:
            out.extend(str(k) for k in range(int(out[-1]) + 1, int(v) + 1))
        else:
            out.append(v)
    return out


def _sub(kind, val):
    if not kind:
        return {}
    k = normalizar(kind)
    clave = ("numeral" if k.startswith(("num", "n", "ord")) else "literal" if k.startswith(("lit", "letra"))
             else "inciso")
    return {clave: val.strip()}


TIPOS_DISP = ("general", "transitoria", "reformatoria", "derogatoria", "final", "especial", "interpretativa")


def tipo_disp(t):
    t = normalizar(t)
    return next(x for x in TIPOS_DISP if t.startswith(x))


EDITORIAL_KW = re.compile(
    r"R\.\s*O\.|Registro\s+Oficial|Suplemento|"
    r"(?:Reformad|Sustituid|Agregad|A[ñn]adid|Derogad|Suprimid|Eliminad|Incorporad|Renumerad|Reenumerad|Interpretad|"
    r"Declarad|Expedid)[oa]s?\s+(?:por|mediante|en)", re.I)
ENUMERADOR = re.compile(r"(?:\blit|\bliteral|\bletra|\bnum|\bnumeral|\bn)\.?\s*(?:[a-zñ]|\d{1,2}|[ivxl]{1,5})$", re.I)
NOTA = re.compile(r"(?m)^[ \t]*Notas?\s*:.*$")


def _cierre(texto, i, tope=800):
    """Índice tras el «)» que cierra el «(» de la posición i. Un «)» de enumerador («lit. a)», «num. 1)»)
    no cierra. None si no cierra antes del tope."""
    prof = 0
    for j in range(i, min(len(texto), i + tope)):
        ch = texto[j]
        if ch == "(":
            prof += 1
        elif ch == ")":
            if prof == 1 and ENUMERADOR.search(texto[max(i + 1, j - 12):j]):
                continue
            prof -= 1
            if prof == 0:
                return j + 1
    return None


def mascaras(texto):
    """Rangos de nota editorial (paréntesis con R.O. o «Reformado por...», párrafos «Nota:») y de texto
    entre comillas."""
    ed = []
    for m in re.finditer(r"\(", texto):
        if _dentro(m.start(), ed):
            continue
        fin = _cierre(texto, m.start())
        if fin is None:
            # paréntesis sin cerrar: se toma el primer «)» como antes
            k = texto.find(")", m.start())
            fin = k + 1 if k >= 0 else None
        if fin and EDITORIAL_KW.search(texto[m.start():fin]):
            ed.append((m.start(), fin))
    ed += [(m.start(), m.end()) for m in NOTA.finditer(texto)]
    co = [(m.start(), m.end()) for m in COMILLAS.finditer(texto)]
    return ed, co


def _dentro(pos, rangos):
    return any(a <= pos < b for a, b in rangos)


def rangos_reforma(texto, tipo_unidad=""):
    """Párrafos que ordenan una reforma. Un párrafo que termina en «:» («Refórmase la Ley X así:») arrastra a los
    siguientes. Las disposiciones reformatorias y derogatorias son reforma enteras."""
    if tipo_unidad in ("disposicion-reformatoria", "disposicion-derogatoria"):
        return [(0, len(texto))]
    out = []
    arrastra = False
    pos = 0
    for par in texto.split("\n"):
        a, b = pos, pos + len(par)
        pos = b + 1
        if not par.strip():
            continue
        if arrastra or REFORMA.search(par):
            out.append((a, b + 1))
            arrastra = arrastra or par.rstrip().endswith(":")
    return out


HISTORICA = re.compile(
    r"[^.;\n]{0,80}?\b(?:vigentes?\s+con\s+antelaci[oó]n|vigentes?\s+antes\s+de|"
    r"antes\s+de\s+(?:la\s+)?(?:vigencia|expedici[oó]n|reforma|publicaci[oó]n)|"
    r"anteriores?\s+a\s+la\s+(?:reforma|vigencia|expedici[oó]n|publicaci[oó]n))", re.I)
MENCION = re.compile(
    r"\b(?:Ley|C[óo]digo|Constituci[óo]n|Reglamento|Decreto|Convenio|Convenci[óo]n|Tratado|Estatuto|Pacto|Protocolo|"
    r"Ordenanza|Codificaci[óo]n|Norma\s+Suprema|Carta\s+(?:Magna|Fundamental))\b")
MENCION_ANAFORA = re.compile(
    r"\b(?:dich[oa]s?|mencionad[oa]s?|citad[oa]s?|referid[oa]s?|aludid[oa]s?|indicad[oa]s?|antedich[oa]s?)\s+"
    r"(?:ley|c[oó]digo|convenio|convenci[oó]n|instrumento|cuerpo\s+(?:legal|normativo)|norma|reglamento|decreto|"
    r"tratado|acuerdo|estatuto)\b", re.I)
PROPIA = re.compile(r"(?:\b[eé]st[ae]|\bpresente|\bnuestr[ao])\s+$", re.I)
FRONTERA = re.compile(r"[;\n]|\.\s+(?=[A-ZÁÉÍÓÚÑ¿“\"«])")


def _oracion(texto, a, b):
    ini = 0
    for m in FRONTERA.finditer(texto, 0, a):
        ini = m.end()
    m = FRONTERA.search(texto, b)
    return ini, (m.start() if m else len(texto))


def otra_norma_en_oracion(texto, a, b, tabla, slug_propio):
    """True si la oración de la cita [a, b) nombra una norma que no es la propia (por nombre, sigla o anáfora)."""
    ini, fin = _oracion(texto, a, b)
    for m in MENCION.finditer(texto, ini, fin):
        if a <= m.start() < b or PROPIA.search(texto[max(ini, m.start() - 14):m.start()]):
            continue
        s2, r2, _, _ = tabla.nombre_en(texto[m.start():])
        if r2 and s2 == slug_propio:
            continue
        if r2 or texto[m.start():m.start() + 3] != "Ley" or re.match(r"Ley\s+(?:[A-ZÁÉÍÓÚÑ]|\d|No|N[°º.])",
                                                                       texto[m.start():]):
            return True
    if MENCION_ANAFORA.search(texto, ini, fin):
        return True
    for m in re.finditer(r"\b[A-ZÁÉÍÓÚÑ]{4,}\b", texto[ini:fin]):
        ss = tabla.siglas.get(m.group(0))
        if ss and slug_propio not in ss:
            return True
    return False


# ---------------------------------------------------------------- citas sin destino y otra norma en la oración (F5.1)
# Se comprueban como internas solo con evidencia: los números citados existen en la propia norma y la otra norma no
# se pega a esta cita, ni detrás, ni delante, ni a través de una cita coordinada. Si algo falla, `no-resuelta`.

_CABEZA = (r"(?:Ley|C[óo]digo|Constituci[óo]n|Reglamento|Decreto|Convenio|Convenci[óo]n|Tratado|Estatuto|Pacto|"
           r"Protocolo|Ordenanza|Codificaci[óo]n|Mandato|R[ée]gimen\s+de\s+Transici[óo]n|Resoluci[óo]n|Acuerdo|"
           r"[Ii]nstrumento|[Cc]uerpo\s+(?:legal|normativo)|[Nn]ormativa|Norma\s+Suprema|Carta\s+(?:Magna|Fundamental))")
# Lo que puede quedar entre la cola de la cita y la norma a la que se pega: «inclusive», paréntesis, «y Segunda»
SALTO = re.compile(
    rf"\s*,?\s*(?:inclusive\b|\([^()]{{0,90}}\)|(?:y|e|o)\s+(?:la\s+)?{ORDS_RE}\b(?!\s+(?:incisos?|p[aá]rrafos?|numerales?))|"
    rf"(?:{ORDS_RE}|[uú]ltimo)\s+(?:incisos?|p[aá]rrafos?)\b|(?:incisos?|p[aá]rrafos?)\b|"
    rf"(?:Libro|T[íi]tulo|Cap[íi]tulo|Secci[óo]n)\s+(?:[IVXLC]+\b|\d+|{ORDS_RE}\b)|"
    # inciso interpuesto: «, entre otros,», «, y relacionados a éstos,»
    r"entre\s+otr[oa]s\b\s*,?|(?:y\s+)?(?:(?:los|las)\s+)?(?:relacionad|concordant|conex)\w*"
    r"(?:\s+(?:a|con)\s+(?:[eé]st[eoa]s?|ell[oa]s?))?\b\s*,?)", re.I)
# Detrás: «de su reglamento», «de la vigente Ley X», «de la ley referida», «del Régimen de Transición», «ibídem».
# «de la Ley» a secas es la propia.
ATA_DETRAS = re.compile(
    r"\s*,?\s*(?:(?i:ib[ií]dem|[ií]dem|ejusdem)\b|(?i:de|del|en)\s+(?i:sus?)\b|(?i:de|del)\s+(?:(?i:la|el|los|las)\s+)?"
    r"(?:(?i:(?:dich|mism|citad|referid|mencionad|indicad|aludid|antedich|actual|nuev)[oa]s?|vigentes?)\s+(?:(?i:la|el)\s+)?"
    rf"(?:{_CABEZA}|(?i:ley))\b|(?:[IVX]+\s+)?(?!Ley\b){_CABEZA}\b|"
    r"(?i:ley)\b(?=\s+(?:[A-ZÁÉÍÓÚÑ]|\d|No\b|N[°º.]|s/n\b|(?i:de\b|referida|citada|mencionada|indicada|ib[ií]dem)))|[A-ZÁÉÍÓÚÑ]{4,}\b)|"
    r"\s+(?:la|el)\s+(?:(?:nuev[oa]|actual|vigente)\s+)?(?:Ley|C[óo]digo)\s+(?=(?:de\s+)?[A-ZÁÉÍÓÚÑ]))")
# (b) en un reglamento o resolución, «de la Ley» a secas es la ley que desarrolla, no él mismo
DE_LA_LEY = re.compile(r"\s*,?\s*(?:de|del)\s+(?:la\s+)?(?:Ley|ley)\b")
# Delante: nombre de norma (palabras con mayúscula y sus enlaces; una palabra en minúscula lo termina)
_NOMBRE = (rf"(?:{_CABEZA}|\b[A-ZÁÉÍÓÚÑ]{{4,}}\b)(?:,?\s+[A-ZÁÉÍÓÚÑ0-9][\w°º\-]*|\s+(?:de|del|la|las|los|y|e|para|en|a|al|sobre|"
           r"con|contra|por|sin|el|No\.|N[º°]\.?)(?=\s))*")
APOSICION = re.compile(rf"(?P<nombre>{_NOMBRE})\s*[,:(]?\s*(?:(?:en|desde)\s+)?(?:(?:el|la|los|las)\s+)?$")
VERBO_NORMA = re.compile(
    rf"(?P<nombre>{_NOMBRE})[^,;:.]{{0,40}}?\b(?:establecen?|disponen?|prev[ée]n?|señalan?|determinan?|consagran?|contemplan?|"
    r"reconocen?|prescriben?)\s+en\s+(?:el|la|los|las)\s+$")
REMITE_ATRAS = re.compile(
    r"\b(?:con\s+excepci[oó]n\s+de|principalmente|especialmente|en\s+particular)\s+(?:lo|la|el|las|los)\s+\w+[oa]s?\s+"
    r"en\s+(?:el|la|los|las)\s+$", re.I)
POSESIVO = re.compile(r"\bsus?\s+$", re.I)
# Entre dos citas coordinadas: conjunción o coma, y a lo sumo la subunidad de la segunda («, primer inciso del»)
CONEXION = re.compile(
    r"\s*,?\s*(?:(?:y|e|o|u|ni|as[ií]\s+como|junto\s+(?:con|a)|en\s+concordancia\s+con|en\s+relaci[oó]n\s+con|"
    r"concordantes?\s+con|al|hasta)\b\s*,?\s*)?(?:(?:en|con|a|de|del|de\s+la)\s+)?(?:(?:lo\s+dispuesto\s+en\s+)?(?:el|la|los|las)\s+)?"
    rf"(?:(?:(?:{ORDS_RE}|[uú]ltimo|final)\s+(?:incisos?|p[aá]rrafos?)|(?:numeral(?:es)?|incisos?|literal(?:es)?|letras?|"
    rf"p[aá]rrafos?)\s+(?:{ORDS_RE}|[\w.]{{1,6}}\)?))\s+(?:del|de\s+la|de\s+los)\s+)?$",
    re.I)


# Texto pegado de la fuente («178y 179», «414.2y414.3dela»): solo para mirar qué sigue a la cita
PEGADO = re.compile(r"(?<=\d)(?=(?:y|dela|de)(?![^\W\d_]))|(?<=\dy)(?=\d)")
DECIMAL = re.compile(r"^\.\d{1,2}(?!\d)|(?<=\d)\.\d{1,2}(?!\d)")
LEY_SIN_NUMERO = re.compile(r"\s*,?\s*(?:de|del)\s+(?:la\s+)?[Ll]ey\s+s/n\b")
# «los artículos 56 y 57 de la Constitución, así como … previsto en el artículo 98»: coordinación a distancia
A_DISTANCIA = re.compile(
    r"[^;.\n]*\bas[ií]\s+como\b[^;.\n]*\b(?:previst|establecid|señalad|contemplad|determinad|dispuest|reconocid|"
    r"consagrad)[oa]s?\s+en\s+(?:el|la|los|las)\s+", re.I)


def ata_detras(tras, es_ley=True):
    """True si lo que sigue a la cita (tras su cola) es la norma a la que pertenece."""
    pegado = DECIMAL.sub("", PEGADO.sub(" ", tras))
    if pegado != tras:
        tras = re.sub(r"\bdela\b", "de la", pegado)
    pos = 0
    while True:
        m = COLA.match(tras, pos) or SALTO.match(tras, pos)
        if not m or m.end() == pos:
            break
        if ATA_DETRAS.match(tras, pos) or (not es_ley and DE_LA_LEY.match(tras, pos)):
            return True
        pos = m.end()
    return bool(ATA_DETRAS.match(tras, pos) or (not es_ley and DE_LA_LEY.match(tras, pos)))


def ata_delante(texto, a, tabla, slug_propio):
    """True si la norma nombrada antes de la cita la gobierna: «Ley X en su artículo», «Código Y, desde el artículo»,
    «la Constitución establece en el artículo», «..., con excepción de lo dispuesto en el artículo»."""
    antes = texto[_oracion(texto, a, a)[0]:a]
    if POSESIVO.search(antes):
        return True

    def ajena(m):
        if PROPIA.search(antes[max(0, m.start() - 14):m.start()]):
            return False
        nombre = m.group("nombre")
        if re.fullmatch(r"Ley(?:\s+(?:de|del|la|las|los|en|el|a|al|y|e|para|con|por|sin))*", nombre.strip()):
            return False  # «la Ley» a secas es la propia
        return tabla.nombre_en(texto[a - len(antes) + m.start():])[0] != slug_propio

    for patron in (APOSICION, VERBO_NORMA):
        m = patron.search(antes)
        if m and ajena(m):
            return True
    return bool(REMITE_ATRAS.search(antes) and any(MENCION.finditer(antes)))


def decidir_pendientes(texto, citas, pendientes, tabla, slug_propio, existe):
    """Pasa a `interna-implicita` las citas `no-resuelta` que lo son con evidencia. `citas` va en orden de
    aparición; `pendientes` son los índices con la cola completa de cada una."""
    orden = [i for i, c in enumerate(citas) if c["clase"] != "relativa" and c["destino"]["unidades"]]
    ajenas = {i for i in orden if i not in pendientes and citas[i]["destino"]["slug"] != slug_propio}
    libres = set()
    es_ley = tabla.normas.get(slug_propio, {}).get("tipo", "ley") not in ("reglamento", "resolucion")
    for i, tras in pendientes.items():
        c = citas[i]
        us = c["destino"]["unidades"]
        # solo en texto normativo: en una instrucción de reforma o en texto citado el destino suele ser la ley reformada
        if c["contexto"] == "normativo" and existe and us and None not in us and existe(us) and not ata_detras(tras, es_ley) \
                and not ata_delante(texto, c["inicio"], tabla, slug_propio):
            libres.add(i)
        else:
            ajenas.add(i)
    cambia = True
    while cambia:  # una cita coordinada con una ajena tampoco se sabe de quién es
        cambia = False
        for x, y in zip(orden, orden[1:]):
            if not CONEXION.match(texto[citas[x]["fin"]:citas[y]["inicio"]]):
                continue
            for i, j in ((x, y), (y, x)):
                if i in libres and j in ajenas:
                    libres.discard(i)
                    ajenas.add(i)
                    cambia = True
        for x, y in zip(orden, orden[1:]):
            if x in ajenas and y in libres and A_DISTANCIA.fullmatch(texto[citas[x]["fin"]:citas[y]["inicio"]]):
                libres.discard(y)
                ajenas.add(y)
                cambia = True
    for i in libres:
        citas[i]["resolucion"] = "resuelta"
        citas[i]["destino"]["slug"] = slug_propio


REGLAMENTO_DE = re.compile(r"\bReglamento(?:\s+General)?(?:\s+de\s+Aplicaci[oó]n)?\s+(?:a|de|para\s+la\s+aplicaci[oó]n\s+de)\s+"
                           r"(?:la|el)\s+$", re.I)


def extraer(texto, tabla, slug_propio, tipo_unidad="", existe=None):
    """Devuelve la lista de citas de una unidad. Cada cita es un dict del esquema IR.
    `existe(claves)` dice si esas unidades están en la propia norma; sin ella, una cita sin destino expreso en una
    oración que nombra otra norma queda siempre `no-resuelta`."""
    PROPIO[0] = slug_propio
    ed, co = mascaras(texto)
    # El verbo de reforma se busca en el texto crudo: hay comillas sin cerrar o mezcladas («“multas"»)
    rf = rangos_reforma(texto, tipo_unidad)
    citas = []
    ocupado = []
    pendientes = {}  # inicio -> texto que sigue a una cita sin destino en una oración que nombra otra norma
    ultima_norma = None  # antecedente para «dicha Ley»

    def contexto(pos, fin=None):
        if _dentro(pos, ed):
            return "nota-editorial"
        if _dentro(pos, co):
            return "texto-citado"
        if _dentro(pos, rf):
            return "instruccion-reforma"
        if fin is not None and HISTORICA.match(texto, fin):
            return "remision-historica"
        return "normativo"

    for m in RELATIVA.finditer(texto):
        citas.append({"texto": m.group(0), "inicio": m.start(), "fin": m.end(), "contexto": contexto(m.start()),
                      "clase": "relativa", "norma_citada": None, "destino": {"slug": None, "unidades": []},
                      "resolucion": "relativa"})
        ocupado.append((m.start(), m.end()))

    eventos = []
    for m in CITA.finditer(texto):
        eventos.append(("art", m))
    for m in DISP.finditer(texto):
        eventos.append(("disp", m))
    eventos.sort(key=lambda e: e[1].start())

    def destino(tras):
        """Destino expreso al inicio de `tras`: (slug, res, nombre, clase, largo) o None."""
        nonlocal ultima_norma
        mi = INTERNA.match(tras)
        if mi and re.search(r"c[oó]digo", mi.group(0), re.I) and not slug_propio.startswith("codigo") \
                and not slug_propio.startswith("constitucion"):
            # «de este Código» dentro de una ley que no es un código: remite al código citado antes en la unidad
            if ultima_norma and ultima_norma[0].startswith("codigo"):
                return (*ultima_norma, "externa", mi.end())
            return None, "anafora-sin-antecedente", None, "externa", mi.end()
        if mi:
            return slug_propio, "resuelta", None, "interna", mi.end()
        ma = ANAFORA.match(tras)
        if ma:
            if ultima_norma:
                return (*ultima_norma, "externa", ma.end())
            return None, "anafora-sin-antecedente", None, "externa", ma.end()
        nt = NORMA_TRAS.match(tras)
        if nt:
            s2, r2, nom2, largo = tabla.nombre_en(tras[nt.end():])
            if r2:
                if r2 in ("resuelta", "resuelta-prefijo"):
                    ultima_norma = (s2, r2, nom2)
                return s2, r2, nom2, ("interna" if s2 == slug_propio else "externa"), nt.end() + largo
        return None

    for kind, m in eventos:
        if any(a <= m.start() < b for a, b in ocupado):
            continue
        fin = m.end()
        tras = texto[fin:fin + 400]
        sub = {}
        if kind == "art":
            nums = _expandir(m.group("nums"))
            sub = _sub(m.group("subk"), m.group("subv") or "")
            unidades = []
            for n in nums:
                if not re.match(r"\d", n):
                    unidades.append(None)
                    continue
                k = art_key(n)
                unidades.append(f"art-{k}" if k else None)
        else:
            o = ordinal_a_num(m.group("ord"))
            unidades = [f"disp:{tipo_disp(m.group('tipo'))}:{o}"] if o is not None else [None]
        # Cola (numerales, literales, numeración antigua entre paréntesis, «y siguientes», «del Título XXVII»...)
        # y destino expreso tras ella. Se prueba desde la cola más larga a la más corta.
        piezas = [(0, [], {}, None)] + cola(tras)
        d = None
        for largo_cola, extra, sub2, _ in reversed(piezas):
            d = destino(tras[largo_cola:])
            if d:
                if kind == "art":
                    for x in extra:
                        if isinstance(x, tuple):
                            if unidades and unidades[-1] is not None:
                                unidades[-1] = x[1]
                        else:
                            unidades.append(x)
                    unidades = list(dict.fromkeys(unidades))
                for kk, vv in sub2.items():
                    sub.setdefault(kk, vv)
                fin += largo_cola + d[4]
                break
        if d:
            slug, res, nombre, clase = d[:4]
        else:
            # sin destino expreso: la cola de subunidades es de esta cita; si la oración nombra otra norma, no se
            # sabe a cuál remite
            largo_cola, sub2, extra = 0, {}, []
            for pz in piezas[1:]:
                if pz[3] not in ("sub", "sig", "num", "par"):
                    break
                largo_cola, extra, sub2 = pz[0], pz[1], pz[2]
            if kind == "art":
                for x in extra:
                    if isinstance(x, tuple):
                        if unidades and unidades[-1] is not None:
                            unidades[-1] = x[1]
                    else:
                        unidades.append(x)
                unidades = list(dict.fromkeys(unidades))
            for kk, vv in sub2.items():
                sub.setdefault(kk, vv)
            fin += len(tras[:largo_cola].rstrip(" ,"))
            nombre = None
            if LIBRO_TRAS.match(tras):
                slug, res, clase = slug_propio, "libro", "interna"
            elif LEY_SIN_NUMERO.match(texto, fin):  # «Art. 54 de la Ley s/n, R.O. …» es de esa ley, no propio
                slug, res, clase = None, "no-resuelta", "interna-implicita"
            elif otra_norma_en_oracion(texto, m.start(), fin, tabla, slug_propio):
                slug, res, clase = None, "no-resuelta", "interna-implicita"
                pendientes[m.start()] = tras
            else:
                slug, res, clase = slug_propio, "resuelta", "interna-implicita"
        citas.append({
            "texto": texto[m.start():fin],
            "inicio": m.start(), "fin": fin,
            "contexto": contexto(m.start(), fin),
            "clase": clase,
            "norma_citada": nombre,
            "destino": {"slug": slug, "unidades": unidades, **sub},
            "resolucion": res,
        })
        ocupado.append((m.start(), fin))

    # Menciones de normas sin artículo
    for m in re.finditer(r"\b(?:la|el|del|al|los|las)\s+(?=(?:Ley|C[óo]digo|Constituci[óo]n|Codificaci[óo]n)\b)", texto):
        p = m.end()
        if any(a <= p < b for a, b in ocupado):
            continue
        if REGLAMENTO_DE.search(texto[max(0, p - 60):p]):
            continue  # «Reglamento a la Ley X» cita el reglamento, no la ley
        s2, r2, nom2, largo = tabla.nombre_en(texto[p:])
        if not r2:
            continue
        if s2 == slug_propio:
            continue
        citas.append({
            "texto": texto[p:p + largo], "inicio": p, "fin": p + largo, "contexto": contexto(p, p + largo),
            "clase": "norma", "norma_citada": nom2, "destino": {"slug": s2, "unidades": []},
            "resolucion": r2,
        })
        ocupado.append((p, p + largo))
    citas.sort(key=lambda c: c["inicio"])
    if pendientes:
        idx = {i: pendientes[c["inicio"]] for i, c in enumerate(citas)
               if c["resolucion"] == "no-resuelta" and c["inicio"] in pendientes}
        decidir_pendientes(texto, citas, idx, tabla, slug_propio, existe)
    return citas
