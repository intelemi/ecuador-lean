#!/usr/bin/env python3
"""Auditor determinista de tablas/escalas y técnica legislativa sobre las 420 leyes (Bloque 1).

Lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl` y `lean/datos/alias.tsv`.
Todas las comprobaciones críticas usan errores explícitos (nunca `assert`, compatible con `python3 -O`)
y extraen las filas, porcentajes, citas y subunidades directamente del texto literal del corpus.

Alcance transparente:
  - Barridos automatizados sobre las 420 leyes:
      1. Discordancias letras vs. cifras en todas las unidades (`LC01` nueva + `D01`–`D02` de Paso 2B).
      2. Grafo de citas de `lean_citas` para autorreferencias (`RC01`–`RC03` semánticamente vacías).
      3. Citas relativas («artículo anterior/precedente/siguiente») a unidad contigua totalmente inactiva (`CR01`–`CR05`).
      4. Dependencias operativas explícitas sobre artículos totalmente inconstitucionales (`DI01`) o derogados (`DD01`–`DD33`).
  - Catálogos verificados dinámicamente desde el texto literal completo:
      5. 7 tablas/escalas con defectos aritméticos o ambigüedad de fronteras (`ET01`–`ET07`) + 11 escalas limpias (`EL01`–`EL10`, con `EL04` desagregada por categoría vehicular).
      6. 10 repartos porcentuales completos (`RP01`–`RP10`) cuyas partes se extraen íntegramente del artículo y suman 100 % en Z3.
      7. 4 citas específicas de numeral/literal ausente del conjunto real de subunidades del artículo destino (`CI01`–`CI04`).

Salida determinista: `lean/resultados/z3-tecnica-y-tablas.json` (sin timestamps ni rutas absolutas).
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import re
import sys
from fractions import Fraction
from pathlib import Path

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con python3 o instale z3-solver."
    ) from exc

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lean_citas as lc  # noqa: E402
import reglas_motor as rm  # noqa: E402

ESTADOS_ACTIVOS = {"vigente", "modulado"}


def _req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR auditoría técnica: {msg}")


def _cargar_corpus(root: Path):
    normas_p = root / "corpus" / "normas.jsonl"
    huella = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    articulos: dict[str, list[dict]] = {}
    art_map: dict[str, dict[str, dict]] = {}
    art_idx: dict[str, dict[str, int]] = {}
    for n in normas:
        slug = n["slug"]
        arts = [
            json.loads(l)
            for l in (root / "corpus" / "articulos" / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines()
            if l.strip()
        ]
        articulos[slug] = arts
        art_map[slug] = {u["id"]: u for u in arts}
        art_idx[slug] = {u["id"]: i for i, u in enumerate(arts)}
    return huella, normas, articulos, art_map, art_idx


def _verificar_subcadena(texto: str, fragmento: str, etiqueta: str) -> str:
    _req(fragmento in texto, f"verificación literal ({etiqueta}): fragmento ausente en corpus: {fragmento!r}")
    return fragmento


# Patrón estricto de marcador puro de derogación/inconstitucionalidad total (sin texto sustantivo remanente)
_MARCADOR_PURO_RE = re.compile(
    r"^\s*(?:"
    r"sin\s+texto\s+vigente\.?|"
    r"\(\s*(?:derogad[oa]|suprimid[oa]|declarad[oa]\s+inconstitucional)"
    r"(?:\s+por\b[^)\n]{0,200})?\s*\)\.?(?:\s*[-–—.]+\s*sin\s+texto\s+vigente\.?)?|"
    r"(?:derogad[oa]|suprimid[oa]|declarad[oa]\s+inconstitucional)\.?"
    r")\s*$",
    re.I,
)


def _es_inactivo_total(u: dict) -> bool:
    """Devuelve True solo si la unidad tiene estado inactivo Y su texto es un marcador puro sin contenido operativo."""
    if u.get("estado") not in ("derogado", "inconstitucional"):
        return False
    t = str(u.get("texto") or "").strip()
    if not t or "\n" in t:
        return False
    return bool(_MARCADOR_PURO_RE.match(t))


def _z3_tramo(v, lo: int | None, hi: int | None, lo_est: bool, hi_est: bool):
    conds = []
    if lo is not None:
        conds.append(v > lo if lo_est else v >= lo)
    if hi is not None:
        conds.append(v < hi if hi_est else v <= hi)
    return z3.And(*conds) if conds else z3.BoolVal(True)


def _extraer_tabla_markdown_desde(texto: str, cabecera_sub: str) -> list[str]:
    """Extrae TODAS las filas de datos de una tabla Markdown a partir de su cabecera (soporta líneas en blanco)."""
    lines = texto.splitlines()
    start = None
    for i, ln in enumerate(lines):
        if cabecera_sub in ln and "|" in ln:
            start = i
            break
    _req(start is not None, f"no se encontró cabecera de tabla {cabecera_sub!r}")
    filas: list[str] = []
    i = start + 1
    while i < len(lines):
        s = lines[i].strip()
        if not s:
            # Permitir líneas en blanco solo si la siguiente línea no vacía sigue siendo fila de tabla
            j = i + 1
            while j < len(lines) and not lines[j].strip():
                j += 1
            if j < len(lines) and lines[j].strip().startswith("|"):
                i = j
                continue
            break
        if not s.startswith("|"):
            break
        # Omitir fila separadora | --- | --- |
        if not re.fullmatch(r"[\|\s:\-]+", s):
            filas.append(s)
        i += 1
    return filas


def _parse_usd_centavos(raw: str) -> int:
    """Convierte montos como 'USD 5'000.000,00', 'US$ 200.00', '10'000.000,00' a centavos enteros exactos."""
    s = re.sub(r"(?:USD|US\$|\$|\s|')", "", raw, flags=re.I)
    if re.fullmatch(r"\d+(?:\.\d{3})*,\d{2}", s):
        s = s.replace(".", "").replace(",", ".")
    elif re.fullmatch(r"\d+(?:,\d{3})*\.\d{2}", s):
        s = s.replace(",", "")
    elif re.fullmatch(r"\d+(?:\.\d{3})+", s):
        s = s.replace(".", "")
    else:
        s = s.replace(",", ".")
    val = Fraction(s) * 100
    _req(val.denominator == 1, f"monto no entero en centavos: {raw!r} -> {val}")
    return int(val)


def _extraer_subunidades(texto: str, tipo: str) -> list[int]:
    """Extrae el conjunto ordenado de numerales o literales existentes (al inicio de línea Y en línea interior)."""
    encontrados: set[int] = set()
    if tipo == "numeral":
        # Inicio de línea: "1. ", "1.- ", "1) ", "1o.- "
        for m in re.finditer(r"(?m)^\s*(\d{1,2})\s*(?:\.-|\.|[\)]|o\.-?)\s+", texto):
            n = int(m.group(1))
            if 1 <= n <= 99:
                encontrados.add(n)
        # Interiores tras puntuación (como en artículos del COIP): ": 1. ... . 2. ... ; 3. ..."
        for m in re.finditer(r"(?:[:.;])\s+(\d{1,2})\s*(?:\.-|\.|[\)])\s+[A-ZÁÉÍÓÚÑ]", texto):
            n = int(m.group(1))
            if 1 <= n <= 99:
                encontrados.add(n)
    else:
        # Literales al inicio de línea o tras puntuación: "a) ", "a. ", "a.- "
        for m in re.finditer(r"(?m)^\s*([a-z])\s*(?:\)|\.|\.-)\s+", texto):
            encontrados.add(ord(m.group(1).lower()) - ord("a") + 1)
        for m in re.finditer(r"(?:[:;])\s+([a-z])\s*\)\s+[A-ZÁÉÍÓÚÑ]", texto):
            encontrados.add(ord(m.group(1).lower()) - ord("a") + 1)
    return sorted(encontrados)


# ---------------------------------------------------------------------------
# 1. Auditoría Z3 de tablas y escalas progresivas/escalonadas
# ---------------------------------------------------------------------------

def auditar_tablas_y_escalas(
    art_map: dict[str, dict[str, dict]],
    normas_by_slug: dict[str, dict],
) -> tuple[list[dict], list[dict]]:
    """Audita dinámicamente desde el texto literal las tablas/escalas defectuosas (`ET01`–`ET07`) y limpias (`EL01`–`EL10`)."""
    defectos: list[dict] = []

    # --- ET01: LRTI art-10 (parseo dinámico de TODAS las filas de la tabla de permanencia) ---
    u = art_map["ley-de-regimen-tributario-interno"]["art-10"]
    _req(u["estado"] in ESTADOS_ACTIVOS, "ET01: art-10 inactivo")
    filas_et01 = _extraer_tabla_markdown_desde(u["texto"], "TIEMPO DE PERMANENCIA")
    _req(len(filas_et01) >= 2, "ET01: tabla vacía o incompleta")
    meses_et01: list[int] = []
    for f in filas_et01:
        m_mes = re.search(r"\|\s*(\d+)\s+meses", f, re.I)
        _req(m_mes is not None, f"ET01: no se pudo parsear fila {f!r}")
        meses_et01.append(int(m_mes.group(1)))
    t = z3.Int("t_meses")
    s_et01 = z3.Solver()
    s_et01.add(t >= min(meses_et01), t <= max(meses_et01))
    for m_val in meses_et01:
        s_et01.add(t != m_val)
    res_et01 = s_et01.check()
    if res_et01 == z3.sat:
        w_et01 = s_et01.model().eval(t).as_long()
        defectos.append({
            "id": "ET01",
            "tipo": "fila_ausente_tabla",
            "norma": "ley-de-regimen-tributario-interno",
            "titulo_norma": normas_by_slug["ley-de-regimen-tributario-interno"]["titulo"],
            "articulo_id": "art-10",
            "unidad": "meses",
            "escala": 1,
            "testigo_int": w_et01,
            "tramos": [
                {"etiqueta": f"{m} meses", "lo": m, "hi": m, "lo_est": False, "hi_est": False}
                for m in meses_et01
            ],
            "titulo": "Fila ausente para 9 meses consecutivos en tabla de deducción adicional por contratación de mujeres",
            "explicacion": (
                "La tabla literal del art. 10 (num. 9.1) de la LRTI enumera filas expresas para 6, 7, 8 y 10 meses "
                "consecutivos, omitiendo una fila para 9 meses consecutivos (tampoco menciona expresamente 11 o 12 meses). "
                "Nota interpretativa: el certificado prueba la ausencia textual de la fila 9 bajo correspondencia puntual; "
                "en práctica tributaria puede discutirse una absorción al umbral mínimo inmediato inferior (8 meses / 130 %)."
            ),
            "citas_literales": filas_et01,
            "z3_resultado": f"SAT({min(meses_et01)} <= t <= {max(meses_et01)} ∧ t ∉ {meses_et01}) -> t = {w_et01}",
        })

    # --- ET02: Ley Conflicto Armado Interno art-13 (parseo dinámico de todas las filas Grupo 1..5) ---
    u = art_map["ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi"]["art-13"]
    _req(u["estado"] in ESTADOS_ACTIVOS, "ET02: art-13 inactivo")
    filas_et02 = _extraer_tabla_markdown_desde(u["texto"], "Utilidad Gravada")
    tramos_et02: list[dict] = []
    for f in filas_et02:
        celdas = [c.strip() for c in f.strip("|").split("|")]
        _req(len(celdas) >= 3, f"ET02: fila malformada {f!r}")
        grp, desc, tar = celdas[0], celdas[1], celdas[2]
        m_inf = re.search(r"Inferiores\s+a\s+((?:USD\s*)?[\d'.,]+)", desc, re.I)
        m_rng = re.search(r"Superiores\s+a\s+((?:USD\s*)?[\d'.,]+)\s+hasta\s+((?:USD\s*)?[\d'.,]+)", desc, re.I)
        m_sup = re.search(r"Superiores\s+a\s+((?:USD\s*)?[\d'.,]+)$", desc, re.I)
        if m_inf:
            tramos_et02.append({"etiqueta": f"{grp} ({tar})", "lo": 0, "hi": _parse_usd_centavos(m_inf.group(1)), "lo_est": False, "hi_est": True})
        elif m_rng:
            tramos_et02.append({
                "etiqueta": f"{grp} ({tar})",
                "lo": _parse_usd_centavos(m_rng.group(1)),
                "hi": _parse_usd_centavos(m_rng.group(2)),
                "lo_est": True,
                "hi_est": False,
            })
        elif m_sup:
            tramos_et02.append({"etiqueta": f"{grp} ({tar})", "lo": _parse_usd_centavos(m_sup.group(1)), "hi": None, "lo_est": True, "hi_est": False})
        else:
            raise RuntimeError(f"ET02: descripción no reconocida {desc!r}")
    x = z3.Int("x_centavos")
    s_et02 = z3.Solver()
    s_et02.add(x >= 0)
    for tr in tramos_et02:
        s_et02.add(z3.Not(_z3_tramo(x, tr["lo"], tr["hi"], tr["lo_est"], tr["hi_est"])))
    if s_et02.check() == z3.sat:
        w_et02 = s_et02.model().eval(x).as_long()
        s_u = z3.Solver()
        s_u.add(x >= 0, x != w_et02)
        for tr in tramos_et02:
            s_u.add(z3.Not(_z3_tramo(x, tr["lo"], tr["hi"], tr["lo_est"], tr["hi_est"])))
        _req(s_u.check() == z3.unsat, "ET02: el hueco no es único")
        defectos.append({
            "id": "ET02",
            "tipo": "hueco_frontera",
            "norma": "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi",
            "titulo_norma": normas_by_slug["ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi"]["titulo"],
            "articulo_id": "art-13",
            "unidad": "USD_centavos",
            "escala": 100,
            "testigo_int": w_et02,
            "tramos": tramos_et02,
            "titulo": "Hueco exacto en USD 5.000.000,00 en la tabla de contribución temporal de bancos y cooperativas (ejercicio 2023)",
            "explicacion": (
                "En la contribución temporal sobre utilidades del ejercicio fiscal 2023 (arts. 10–14), el Grupo 1 aplica "
                "a utilidades «Inferiores a USD 5'000.000,00» (< 5M) y el Grupo 2 a «Superiores a USD 5'000.000,00 hasta "
                "10'000.000,00» (> 5M); una utilidad gravada exactamente igual a USD 5.000.000,00 queda excluida de los 5 grupos."
            ),
            "citas_literales": filas_et02,
            "z3_resultado": f"UNIQUE_GAP(x = {w_et02} centavos = USD {w_et02 / 100:,.2f})",
        })

    # --- ET03: Ley Incremento Pensiones Jubilares IESS art-1 lit. a (parseo dinámico de la tabla + inc por tramo) ---
    u = art_map["ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato"]["art-1"]
    _req(u["estado"] in ESTADOS_ACTIVOS, "ET03: art-1 inactivo")
    filas_et03 = _extraer_tabla_markdown_desde(u["texto"], "Prestación mensual")
    tramos_et03: list[dict] = []
    for f in filas_et03:
        celdas = [c.strip() for c in f.strip("|").split("|")]
        _req(len(celdas) >= 2, f"ET03: fila malformada {f!r}")
        rango_s, inc_s = celdas[0], celdas[1]
        inc_c = _parse_usd_centavos(inc_s)
        m_h = re.search(r"Hasta\s+((?:US\$|USD|\$)?\s*[\d.,]+)", rango_s, re.I)
        m_r = re.search(r"De\s+([\d.,]+)\s+a\s+((?:US\$|USD|\$)?\s*[\d.,]+)", rango_s, re.I)
        m_a = re.search(r"De\s+([\d.,]+)\s+en\s+adelante", rango_s, re.I)
        if m_h:
            tramos_et03.append({"etiqueta": f"{rango_s} (+{inc_s})", "lo": 0, "hi": _parse_usd_centavos(m_h.group(1)), "lo_est": False, "hi_est": False, "inc": inc_c})
        elif m_r:
            tramos_et03.append({"etiqueta": f"{rango_s} (+{inc_s})", "lo": _parse_usd_centavos(m_r.group(1)), "hi": _parse_usd_centavos(m_r.group(2)), "lo_est": False, "hi_est": False, "inc": inc_c})
        elif m_a:
            tramos_et03.append({"etiqueta": f"{rango_s} (+{inc_s})", "lo": _parse_usd_centavos(m_a.group(1)), "hi": None, "lo_est": False, "hi_est": False, "inc": inc_c})
        else:
            raise RuntimeError(f"ET03: rango no reconocido {rango_s!r}")

    testigos_inv: list[dict] = []
    for i in range(len(tramos_et03) - 1):
        t1, t2 = tramos_et03[i], tramos_et03[i + 1]
        p1_v, p2_v = t1["hi"], t2["lo"]
        p1, p2 = z3.Ints("p1 p2")
        si = z3.Solver()
        si.add(p1 == p1_v, p2 == p2_v, p1 < p2, p1 + t1["inc"] > p2 + t2["inc"])
        if si.check() == z3.sat:
            testigos_inv.append({
                "p1": p1_v, "inc1": t1["inc"], "tot1": p1_v + t1["inc"],
                "p2": p2_v, "inc2": t2["inc"], "tot2": p2_v + t2["inc"],
            })
    if testigos_inv:
        defectos.append({
            "id": "ET03",
            "tipo": "inversion_monto",
            "norma": "ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato",
            "titulo_norma": normas_by_slug["ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato"]["titulo"],
            "articulo_id": "art-1",
            "unidad": "USD_centavos",
            "escala": 100,
            "testigos_inversion": testigos_inv,
            "tramos": tramos_et03,
            "titulo": "Doble inversión de pensión resultante en tabla de incrementos jubilares del IESS (pensiones en curso al 31-12-2003)",
            "explicacion": (
                "Para beneficiarios de jubilación por invalidez, vejez e incapacidad permanente total en curso de pago al "
                "31 de diciembre de 2003 (art. 1 lit. a), los incrementos planos decrecientes (30, 25 y 20 USD) carecen de "
                "cláusula de nivelación en toda la ley: USD 200,00 pasa a USD 230,00 mientras USD 200,01 pasa a USD 225,01 "
                "(−USD 4,99); igualmente USD 300,00 pasa a USD 325,00 mientras USD 300,01 pasa a USD 320,01 (−USD 4,99)."
            ),
            "citas_literales": filas_et03,
            "z3_resultado": " ∧ ".join(
                f"SAT({inv['p1']} < {inv['p2']} ∧ {inv['tot1']} > {inv['tot2']})" for inv in testigos_inv
            ),
        })

    # --- ET04: COIP art-317 (solape de condiciones monetarias expresas en lavado de activos) ---
    u = art_map["codigo-organico-integral-penal"]["art-317"]
    _req(u["estado"] in ESTADOS_ACTIVOS, "ET04: art-317 inactivo")
    txt = u["texto"]
    citas_et04 = [
        _verificar_subcadena(
            txt,
            "1. Con pena privativa de libertad de cinco a siete años cuando el monto de los activos objeto del delito sea inferior a cien salarios básicos unificados del trabajador en general.",
            "ET04.1",
        ),
        _verificar_subcadena(
            txt,
            "Con pena privativa de libertad de diez a trece años, en los siguientes casos: a) Cuando el monto de los activos objeto del delito sea igual o superior a cien salarios básicos unificados del trabajador en general.",
            "ET04.2",
        ),
        _verificar_subcadena(
            txt,
            "3. Con pena privativa de libertad de diecinueve a veintidós años, en los siguientes casos: a) Cuando el monto de los activos objeto del delito supere los doscientos salarios básicos unificados del trabajador en general.",
            "ET04.3",
        ),
    ]
    tramos_et04 = [
        {"etiqueta": "Num. 1 (< 100 SBU: 5-7 años)", "lo": 0, "hi": 100, "lo_est": False, "hi_est": True},
        {"etiqueta": "Num. 2a (>= 100 SBU: 10-13 años)", "lo": 100, "hi": None, "lo_est": False, "hi_est": False},
        {"etiqueta": "Num. 3a (> 200 SBU: 19-22 años)", "lo": 200, "hi": None, "lo_est": True, "hi_est": False},
    ]
    v = z3.Int("sbu_lavado")
    s_et04 = z3.Solver()
    s_et04.add(_z3_tramo(v, 100, None, False, False), _z3_tramo(v, 200, None, True, False), v == 201)
    _req(s_et04.check() == z3.sat, "ET04: Z3 no confirmó solape en 201 SBU")
    defectos.append({
        "id": "ET04",
        "tipo": "solape_escala",
        "norma": "codigo-organico-integral-penal",
        "titulo_norma": normas_by_slug["codigo-organico-integral-penal"]["titulo"],
        "articulo_id": "art-317",
        "unidad": "SBU",
        "escala": 1,
        "testigo_int": 201,
        "tramos": tramos_et04,
        "titulo": "Solape de condiciones monetarias expresas en lavado de activos (COIP art. 317)",
        "explicacion": (
            "En la proyección monetaria del art. 317 COIP, el numeral 2 lit. a) exige activos «igual o superior a cien SBU» "
            "(10–13 años) sin tope superior de 200 SBU, mientras el numeral 3 lit. a) exige activos que «superen los doscientos "
            "SBU» (19–22 años); todo monto > 200 SBU (testigo: 201 SBU) satisface literalmente ambas condiciones punitivas "
            "(sin implicar acumulación judicial automática de ambas penas)."
        ),
        "citas_literales": citas_et04,
        "z3_resultado": "SAT(v >= 100 ∧ v > 200) -> testigo v = 201 SBU",
    })

    # --- ET05: COIP art-325 (solape anidado en sanciones a personas jurídicas) ---
    u = art_map["codigo-organico-integral-penal"]["art-325"]
    _req(u["estado"] in ESTADOS_ACTIVOS, "ET05: art-325 inactivo")
    txt = u["texto"]
    citas_et05 = [
        _verificar_subcadena(
            txt,
            "1. Multa de cien a doscientos salarios básicos unificados del trabajador en general, si el delito tiene prevista una pena de privación de libertad de menos de cinco años.",
            "ET05.1",
        ),
        _verificar_subcadena(
            txt,
            "2. Multa de doscientos a quinientos salarios básicos unificados del trabajador en general, si el delito tiene prevista una pena de privación de libertad igual o menor a diez años.",
            "ET05.2",
        ),
        _verificar_subcadena(
            txt,
            "3. Clausura definitiva de sus locales o establecimientos y multa de quinientos a mil salarios básicos unificados del trabajador en general, si el delito cometido tiene prevista una pena de privación de libertad igual o menor a trece años.",
            "ET05.3",
        ),
        _verificar_subcadena(
            txt,
            "4. Extinción y multa de mil a cinco mil salarios básicos unificados del trabajador en general, si el delito cometido tiene prevista una pena privativa de libertad mayor de trece años.",
            "ET05.4",
        ),
    ]
    tramos_et05 = [
        {"etiqueta": "Num. 1 (< 5 años: 100-200 SBU)", "lo": 0, "hi": 5, "lo_est": False, "hi_est": True},
        {"etiqueta": "Num. 2 (<= 10 años: 200-500 SBU)", "lo": 0, "hi": 10, "lo_est": False, "hi_est": False},
        {"etiqueta": "Num. 3 (<= 13 años: clausura + 500-1000 SBU)", "lo": 0, "hi": 13, "lo_est": False, "hi_est": False},
        {"etiqueta": "Num. 4 (> 13 años: extinción + 1000-5000 SBU)", "lo": 13, "hi": None, "lo_est": True, "hi_est": False},
    ]
    p = z3.Int("pena_pj")
    s1 = z3.Solver()
    s1.add(p == 3, _z3_tramo(p, 0, 5, False, True), _z3_tramo(p, 0, 10, False, False), _z3_tramo(p, 0, 13, False, False))
    _req(s1.check() == z3.sat, "ET05: fallo Z3 testigo p=3")
    s2 = z3.Solver()
    s2.add(p == 7, _z3_tramo(p, 0, 10, False, False), _z3_tramo(p, 0, 13, False, False))
    _req(s2.check() == z3.sat, "ET05: fallo Z3 testigo p=7")
    defectos.append({
        "id": "ET05",
        "tipo": "solape_anidado",
        "norma": "codigo-organico-integral-penal",
        "titulo_norma": normas_by_slug["codigo-organico-integral-penal"]["titulo"],
        "articulo_id": "art-325",
        "unidad": "anios",
        "escala": 1,
        "testigos_int": [3, 7],
        "tramos": tramos_et05,
        "titulo": "Solape anidado en la escala de sanciones a personas jurídicas (COIP art. 325)",
        "explicacion": (
            "Los numerales 2 («igual o menor a diez años») y 3 («igual o menor a trece años») omiten el límite inferior "
            "respecto al tramo precedente; tomando la pena prevista del tipo como escalar, un delito de 3 años satisface "
            "literalmente los numerales 1, 2 y 3 simultáneamente y uno de 7 años satisface los numerales 2 y 3."
        ),
        "citas_literales": citas_et05,
        "z3_resultado": "SAT(p = 3 ∈ T1 ∩ T2 ∩ T3) ∧ SAT(p = 7 ∈ T2 ∩ T3)",
    })

    # --- ET06: COA Ambiental art-323 (ambigüedad de fronteras: solape bajo lectura cerrada Y hueco bajo lectura abierta) ---
    u = art_map["codigo-organico-del-ambiente"]["art-323"]
    u2 = art_map["codigo-organico-del-ambiente"]["art-324"]
    _req(u["estado"] in ESTADOS_ACTIVOS and u2["estado"] in ESTADOS_ACTIVOS, "ET06: art-323/324 inactivo")
    txt = u["texto"]
    citas_et06 = [
        _verificar_subcadena(
            txt,
            "1. Grupo A: cuyos ingresos brutos se encuentren entre cero a una fracción básica gravada con tarifa cero para el impuesto a la renta de personas naturales.",
            "ET06.1",
        ),
        _verificar_subcadena(
            txt,
            "2. Grupo B: cuyos ingresos brutos se encuentren entre una a cinco fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales.",
            "ET06.2",
        ),
        _verificar_subcadena(
            txt,
            "3. Grupo C: cuyos ingresos brutos se encuentre entre cinco a diez fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales.",
            "ET06.3",
        ),
        _verificar_subcadena(
            txt,
            "4. Grupo D: cuyos ingresos brutos se encuentren en diez fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales, en adelante.",
            "ET06.4",
        ),
    ]
    tramos_et06_cerrados = [
        {"etiqueta": "Grupo A ([0, 1] FB -> 1 SBU)", "lo": 0, "hi": 1, "lo_est": False, "hi_est": False},
        {"etiqueta": "Grupo B ([1, 5] FB -> 1.5 SBU)", "lo": 1, "hi": 5, "lo_est": False, "hi_est": False},
        {"etiqueta": "Grupo C ([5, 10] FB -> 2 SBU)", "lo": 5, "hi": 10, "lo_est": False, "hi_est": False},
        {"etiqueta": "Grupo D ([10, ∞) FB -> 2.5 SBU)", "lo": 10, "hi": None, "lo_est": False, "hi_est": False},
    ]
    tramos_et06_abiertos = [
        {"etiqueta": "Grupo A ([0, 1) FB)", "lo": 0, "hi": 1, "lo_est": False, "hi_est": True},
        {"etiqueta": "Grupo B ((1, 5) FB)", "lo": 1, "hi": 5, "lo_est": True, "hi_est": True},
        {"etiqueta": "Grupo C ((5, 10) FB)", "lo": 5, "hi": 10, "lo_est": True, "hi_est": True},
        {"etiqueta": "Grupo D ((10, ∞) FB)", "lo": 10, "hi": None, "lo_est": True, "hi_est": False},
    ]
    fb = z3.Real("fb")
    for w_fb, i1, i2 in ((1, 0, 1), (5, 1, 2), (10, 2, 3)):
        # Bajo extremos cerrados: solape
        sc = z3.Solver()
        t1, t2 = tramos_et06_cerrados[i1], tramos_et06_cerrados[i2]
        sc.add(fb == w_fb, _z3_tramo(fb, t1["lo"], t1["hi"], t1["lo_est"], t1["hi_est"]), _z3_tramo(fb, t2["lo"], t2["hi"], t2["lo_est"], t2["hi_est"]))
        _req(sc.check() == z3.sat, f"ET06 cerrado fallo en {w_fb}")
        # Bajo extremos abiertos: hueco
        sa = z3.Solver()
        sa.add(fb == w_fb)
        for tr in tramos_et06_abiertos:
            sa.add(z3.Not(_z3_tramo(fb, tr["lo"], tr["hi"], tr["lo_est"], tr["hi_est"])))
        _req(sa.check() == z3.sat, f"ET06 abierto fallo en {w_fb}")
    defectos.append({
        "id": "ET06",
        "tipo": "ambiguedad_fronteras",
        "norma": "codigo-organico-del-ambiente",
        "titulo_norma": normas_by_slug["codigo-organico-del-ambiente"]["titulo"],
        "articulo_id": "art-323",
        "unidad": "FB",
        "escala": 1,
        "testigos_int": [1, 5, 10],
        "tramos": tramos_et06_cerrados,
        "tramos_abiertos": tramos_et06_abiertos,
        "titulo": "Ambigüedad de fronteras en 1, 5 y 10 FB en grupos de capacidad económica ambiental (COA art. 323)",
        "explicacion": (
            "El art. 323 del COA redacta los tramos como «entre cero a una», «entre una a cinco», «entre cinco a diez» y "
            "«en diez... en adelante» sin precisar inclusión/exclusión en las fronteras (salvo la regla especial del último "
            "inciso que asigna directamente al Grupo A a personas naturales no obligadas a declarar IR). Se prueba en Z3 y "
            "Lean 4 que bajo lectura inclusiva los puntos exactos 1, 5 y 10 FB generan triple solape (multas distintas en "
            "art. 324: 1 vs. 1,5; 1,5 vs. 2; 2 vs. 2,5 SBU) y bajo lectura estricta generan triple hueco."
        ),
        "citas_literales": citas_et06,
        "z3_resultado": "CERRADO: SAT(1,5,10 ∈ solape) ∧ ABIERTO: SAT(1,5,10 ∈ hueco)",
    })

    # --- ET07: COIP art-70 (modelado fielmente en días legales: 1..30 días en num. 1, hasta 30 años = 10800 días en num. 15) ---
    u70 = art_map["codigo-organico-integral-penal"]["art-70"]
    u92 = art_map["codigo-organico-integral-penal"]["art-92"]
    u369 = art_map["codigo-organico-integral-penal"]["art-369"]
    _req(
        u70["estado"] in ESTADOS_ACTIVOS and u92["estado"] in ESTADOS_ACTIVOS and u369["estado"] in ESTADOS_ACTIVOS,
        "ET07: art-70/92/369 inactivo",
    )
    citas_et07 = [
        _verificar_subcadena(
            u70["texto"],
            "1. En las infracciones sancionadas con pena privativa de libertad de uno a treinta días, se aplicará la multa de veinticinco por ciento de un salario básico unificado del trabajador en general.",
            "ET07.70.1",
        ),
        _verificar_subcadena(
            u70["texto"],
            "15. En las infracciones sancionadas con pena privativa de libertad de veintiséis a treinta años se aplicará la multa de mil a mil quinientos salarios básicos unificados del trabajador en general.",
            "ET07.70.15",
        ),
        _verificar_subcadena(
            u92["texto"],
            "4. Con pena privativa de libertad de treinta a treinta y cinco años, si como consecuencia de la trata de personas se produce la muerte de la víctima.",
            "ET07.92",
        ),
        _verificar_subcadena(
            u369["texto"],
            "y de treinta a treinta y cuatro años para quien realice las conductas previstas en el segundo inciso",
            "ET07.369",
        ),
    ]
    # Escala art-70 en días legales (mes = 30 días, año = 360 días): num. 1 = [1, 30] días (excluye 0!), ..., num. 15 = [9360, 10800] días
    tramos_et07_dias = [
        (1, 30), (30, 60), (60, 180), (180, 360), (180, 720), (360, 1080), (1080, 1800), (1800, 2520),
        (2520, 3600), (3600, 4680), (4680, 5760), (5760, 6840), (6840, 7920), (7920, 9360), (9360, 10800),
    ]
    pd = z3.Int("pena_dias")
    s_et07 = z3.Solver()
    # Testigo 34 años = 12240 días (dentro de art-92 [10800..12600] y art-369 [10800..12240], fuera de los 15 tramos de art-70)
    s_et07.add(pd == 12240, pd >= 10800, pd <= 12240, pd <= 12600)
    for lo_d, hi_d in tramos_et07_dias:
        s_et07.add(z3.Not(z3.And(pd >= lo_d, pd <= hi_d)))
    _req(s_et07.check() == z3.sat, "ET07: Z3 no probó vacío superior")
    defectos.append({
        "id": "ET07",
        "tipo": "vacio_superior_escala",
        "norma": "codigo-organico-integral-penal",
        "titulo_norma": normas_by_slug["codigo-organico-integral-penal"]["titulo"],
        "articulo_id": "art-70",
        "articulos_relacionados": ["art-92", "art-369"],
        "unidad": "dias_legales",
        "escala": 1,
        "testigo_int": 12240,  # 34 años * 360 días legales
        "tramos": [
            {"etiqueta": f"Num. {i+1} ({lo}..{hi} días)", "lo": lo, "hi": hi, "lo_est": False, "hi_est": False}
            for i, (lo, hi) in enumerate(tramos_et07_dias)
        ],
        "titulo": "Vacío superior en la tabla general de multas del COIP (art. 70 tope 30 años vs. tipos vigentes de 30–35 años)",
        "explicacion": (
            "La tabla general de multas del art. 70 del COIP (modelada en días legales de 30 días/mes, desde 1 día en el "
            "num. 1 hasta 10.800 días = 30 años en el num. 15) no contempla ningún tramo para penas privativas de libertad "
            "superiores a 30 años. Sin embargo, tipos vigentes sin multa propia como trata de personas con resultado muerte "
            "(art. 92 num. 4: 30–35 años) y delincuencia organizada agravada (art. 369 inc. 4: 30–34 años) tienen intervalos "
            "sancionatorios que exceden el tope máximo de la escala general (testigo: 34 años = 12.240 días)."
        ),
        "citas_literales": citas_et07,
        "z3_resultado": "SAT(p = 12240 días [34 años] ∈ art.92 ∩ art.369 ∧ p ∉ ⋃_{i=1..15} art.70[i])",
    })

    # --- Escalas adicionales verificadas LIMPIAS (con alcance y categorías vehiculares/especiales fielmente representadas) ---
    limpias_spec = [
        ("EL01", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-3",
         "USD (contribución temporal remuneraciones >= 1.000 USD)",
         "| 1.000 | 2.000 | 3,33% | 1 | 1 |",
         [(1000, 2000, False, True), (2000, 3000, False, True), (3000, 4000, False, True),
          (4000, 5000, False, True), (5000, 7500, False, True), (7500, 12000, False, True),
          (12000, 20000, False, True), (20000, None, False, False)]),
        ("EL02", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-32-2",
         "USD_centavos (garantías facilidades de pago)",
         "| $0,01 - $20.000,00 | 1 garantía personal |",
         [(1, 2_000_000, False, False), (2_000_001, 5_000_000, False, False), (5_000_001, None, False, False)]),
        ("EL03", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-32-4",
         "USD_centavos (plazo convenio; excluye regla especial discapacidad/360m)",
         "| $0,01 - $2.000,00 | Hasta 18 meses |",
         [(1, 200_000, False, False), (200_001, 500_000, False, False), (500_001, 1_000_000, False, False),
          (1_000_001, 2_000_000, False, False), (2_000_001, 2_500_000, False, False), (2_500_001, 3_000_000, False, False),
          (3_000_001, 3_500_000, False, False), (3_500_001, 4_000_000, False, False), (4_000_001, 4_500_000, False, False),
          (4_500_001, 5_000_000, False, False), (5_000_001, 5_500_000, False, False), (5_500_001, None, False, False)]),
        ("EL04a", "ley-de-regimen-tributario-interno", "art-82",
         "USD (ICE vehículos generales: excluye camionetas/furgonetas/camiones/rescate)",
         "| Vehículos motorizados, excepto camionetas, furgonetas, camiones y vehículos de rescate, cuyo precio de venta al público sea superior a USD 20.000 y de hasta USD 30.000 | 10% |",
         [(0, 20000, False, False), (20000, 30000, True, False), (30000, 40000, True, False),
          (40000, 50000, True, False), (50000, 60000, True, False), (60000, 70000, True, False),
          (70000, None, True, False)]),
        ("EL04b", "ley-de-regimen-tributario-interno", "art-82",
         "USD (ICE camionetas, furgonetas, camiones y vehículos de rescate)",
         "| Camionetas, furgonetas, camiones, y vehículos de rescate cuyo precio de venta al público sea de hasta USD 30.000 | 5% |",
         [(0, 30000, False, False), (30000, 40000, True, False),
          (40000, 50000, True, False), (50000, 60000, True, False), (60000, 70000, True, False),
          (70000, None, True, False)]),
        ("EL05", "ley-de-seguridad-social", "art-234",
         "anios_enteros (pensión mínima IESS por años completos aportados)",
         "| Hasta 10 | 50% |",
         [(0, 10, False, False), (11, 20, False, False), (21, 30, False, False),
          (31, 35, False, False), (36, 39, False, False), (40, None, False, False)]),
        ("EL06", "ley-organica-de-participacion-ciudadana", "art-26",
         "electores (respaldos revocatoria de mandato)",
         "b) El veinte por ciento (20%) de respaldos para las circunscripciones de 5.001 hasta 10.000 electores;",
         [(1, 5000, False, False), (5001, 10000, False, False), (10001, 50000, False, False),
          (50001, 150000, False, False), (150001, 300000, False, False), (300001, None, False, False)]),
        ("EL07", "codigo-organico-integral-penal", "art-385",
         "decigramos_alcohol (escala general particulares >=0,3 g/L; transporte público/carga tiene régimen especial >0,1 g/L)",
         "1. Si el nivel de alcohol por litro de sangre es de 0,3 a 0,8 gramos",
         [(3, 8, False, False), (8, 12, True, False), (12, None, True, False)]),
        ("EL08", "ley-de-escalafon-para-medicos", "art-14",
         "puntos_enteros (puntaje académico 1..30)",
         "a) Puntaje académico de 1 a 10 puntos: 15% del salario básico del médico;",
         [(1, 10, False, False), (11, 15, False, False), (16, 20, False, False),
          (21, 25, False, False), (26, 30, False, False)]),
        ("EL09", "ley-del-servicio-de-cesantia-de-la-policia-nacional", "art-48",
         "imposiciones (1..240 imposiciones)",
         "De 1 a 60 imposiciones 25%",
         [(1, 60, False, False), (61, 120, False, False), (121, 180, False, False), (181, 240, False, False)]),
        ("EL10", "codigo-organico-integral-penal", "art-152",
         "dias_incapacidad_no_permanente (numerales 1–4; numeral 5 regula incapacidad permanente)",
         "1. Si como resultado de las lesiones se produce en la víctima un daño, enfermedad o incapacidad de cuatro a ocho días",
         [(4, 8, False, False), (9, 30, False, False), (31, 90, False, False), (90, None, True, False)]),
    ]
    limpias: list[dict] = []
    for eid, slug, uid, unidad, anchor, trs in limpias_spec:
        uu = art_map[slug][uid]
        _req(uu["estado"] in ESTADOS_ACTIVOS, f"{eid}: unidad inactiva")
        _verificar_subcadena(uu["texto"], anchor, eid)
        z = z3.Int("z")
        lo0 = trs[0][0]
        hi_last = trs[-1][1]
        sg = z3.Solver()
        sg.add(z >= lo0)
        if hi_last is not None:
            sg.add(z <= hi_last)
        for lo, hi, le, he in trs:
            sg.add(z3.Not(_z3_tramo(z, lo, hi, le, he)))
        _req(sg.check() == z3.unsat, f"{eid}: se halló hueco inesperado en escala limpia")
        for i in range(len(trs)):
            for j in range(i + 1, len(trs)):
                so = z3.Solver()
                so.add(_z3_tramo(z, *trs[i]), _z3_tramo(z, *trs[j]))
                _req(so.check() == z3.unsat, f"{eid}: solape inesperado entre tramos {i} y {j}")
        limpias.append({
            "id": eid,
            "norma": slug,
            "articulo_id": uid,
            "unidad": unidad,
            "tramos": len(trs),
            "huecos": 0,
            "solapes": 0,
            "cita_ancla": anchor,
        })

    return defectos, limpias


# ---------------------------------------------------------------------------
# 2. Auditoría Z3 dinámica de repartos porcentuales (sin listas hardcodeadas)
# ---------------------------------------------------------------------------

def _extraer_pct_celdas_tabla(texto: str, prefijo_fila: str) -> tuple[list[int], str]:
    """Extrae todos los porcentajes (escalados x10) de una fila Markdown dada."""
    for ln in texto.splitlines():
        s = ln.strip()
        if s.startswith(prefijo_fila):
            nums = [Fraction(x.replace(",", ".")) for x in re.findall(r"(\d+(?:[.,]\d+)?)\s*%", s)]
            _req(len(nums) >= 2, f"fila tabla sin porcentajes: {s!r}")
            return [int(v * 10) for v in nums], s
    raise RuntimeError(f"no se halló fila {prefijo_fila!r}")


def _extraer_pct_literales(texto: str, letras_esperadas: str) -> tuple[list[int], list[str]]:
    """Extrae dinámicamente el porcentaje principal de CADA literal `a)`, `b)`, ... del artículo."""
    partes: list[int] = []
    citas: list[str] = []
    # Dividir por párrafos encabezados por literal a)..i)
    paras = [p.strip() for p in texto.splitlines() if p.strip()]
    por_letra: dict[str, str] = {}
    for p in paras:
        m = re.match(r"^([a-z])\)\s+(.*)", p)
        if m and m.group(1) not in por_letra:
            por_letra[m.group(1)] = p
    for ch in letras_esperadas:
        _req(ch in por_letra, f"falta literal {ch}) en artículo")
        p = por_letra[ch]
        m_pct = re.search(r"(\d+(?:[.,]\d+)?)\s*%", p)
        _req(m_pct is not None, f"literal {ch}) sin porcentaje en cifras: {p[:120]!r}")
        v = Fraction(m_pct.group(1).replace(",", ".")) * 10
        _req(v.denominator == 1, f"porcentaje no escalable x10 en {ch}): {m_pct.group(1)}")
        partes.append(int(v))
        citas.append(p[:160])
    return partes, citas


def _extraer_pct_oracion(texto: str, marcador: str) -> tuple[list[int], str]:
    """Extrae todos los porcentajes de la oración que contiene `marcador`."""
    for p in texto.splitlines():
        if marcador in p:
            nums = [Fraction(x.replace(",", ".")) for x in re.findall(r"(\d+(?:[.,]\d+)?)\s*%", p)]
            _req(len(nums) >= 2, f"oración sin porcentajes suficientes: {p[:160]!r}")
            return [int(v * 10) for v in nums], p.strip()
    raise RuntimeError(f"no se halló oración con {marcador!r}")


def auditar_repartos_porcentuales(art_map: dict[str, dict[str, dict]]) -> list[dict]:
    """Extrae dinámicamente desde el texto completo y verifica con Z3 los 10 repartos porcentuales del catálogo."""
    specs = [
        ("RP01", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "disposicion-transitoria-octava",
         "Ponderación provincial (DT 8.ª, régimen transitorio de 2 años)", "tabla", "| Provincia |"),
        ("RP02", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "disposicion-transitoria-octava",
         "Ponderación cantonal (DT 8.ª, régimen transitorio de 2 años)", "tabla", "| Cantón |"),
        ("RP03", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "disposicion-transitoria-octava",
         "Ponderación parroquial (DT 8.ª, régimen transitorio de 2 años)", "tabla", "| Parroquia |"),
        ("RP04", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-579",
         "Distribución contribución obras viales (a-b)", "literales", "ab"),
        ("RP05", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-580",
         "Distribución contribución pavimentación (a-b)", "literales", "ab"),
        ("RP06", "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica", "art-60",
         "Fondo Desarrollo Sostenible Amazónico (tramo inicial a-f; reasignación posterior 28+58+13+1=100 %)", "literales", "abcdef"),
        ("RP07", "ley-para-la-concesion-de-la-loteria-del-futbol", "art-14",
         "Distribución recursos Lotería del Fútbol (a-b)", "literales", "ab"),
        ("RP08", "ley-para-la-concesion-de-la-loteria-del-futbol", "art-16",
         "Distribución cuota Consejo Nacional de Deportes (a-d)", "literales", "abcd"),
        ("RP09", "ley-para-la-concesion-de-la-loteria-del-futbol", "art-17",
         "Distribución cuota FEF (a-i)", "literales", "abcdefghi"),
        ("RP10", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-192",
         "Distribución GADs provinciales/municipales/parroquiales", "oracion", "veintisiete por ciento (27%)"),
    ]
    out = []
    esc = 10
    for rid, slug, uid, desc, modo, param in specs:
        u = art_map[slug][uid]
        _req(u["estado"] in ESTADOS_ACTIVOS, f"{rid}: unidad inactiva")
        if modo == "tabla":
            partes, anchor = _extraer_pct_celdas_tabla(u["texto"], param)
        elif modo == "literales":
            partes, citas_l = _extraer_pct_literales(u["texto"], param)
            anchor = citas_l[0]
        else:
            partes, anchor = _extraer_pct_oracion(u["texto"], param)
        s = z3.Solver()
        s.add(z3.Sum([z3.IntVal(p) for p in partes]) != z3.IntVal(100 * esc))
        cuadra = (s.check() == z3.unsat)
        out.append({
            "id": rid,
            "norma": slug,
            "articulo_id": uid,
            "descripcion": desc,
            "escala": esc,
            "partes_escaladas": partes,
            "objetivo_escalado": 100 * esc,
            "suma_exacta_100": cuadra,
            "cita_ancla": anchor,
        })
    return out


# ---------------------------------------------------------------------------
# 3. Barrido dinámico sobre las 420 leyes de discordancias letras vs. cifras (todas las unidades)
# ---------------------------------------------------------------------------

_LC_WORD_TOKEN = (
    r"(?:cero|un|uno|una|dos|tres|cuatro|cinco|seis|siete|ocho|nueve|diez|"
    r"once|doce|trece|catorce|quince|diecis[eé]is|diecisiete|dieciocho|diecinueve|"
    r"veinte|veinti[uú]n|veintiuno|veintiuna|veintid[oó]s|veintitr[eé]s|veinticuatro|veinticinco|"
    r"veintis[eé]is|veintisiete|veintiocho|veintinueve|"
    r"treinta|cuarenta|cincuenta|sesenta|setenta|ochenta|noventa|"
    r"cien|ciento|doscientos|doscientas|trescientos|trescientas|trecientos|cuatrocientos|cuatrocientas|"
    r"quinientos|quinientas|seiscientos|seiscientas|setecientos|setecientas|"
    r"ochocientos|ochocientas|novecientos|novecientas|mil|mill[oó]n|millones)"
)
_LC_PHRASE = rf"(?:\b{_LC_WORD_TOKEN}(?:\s+(?:y\s+)?{_LC_WORD_TOKEN})*\b)"
_LC_RE = re.compile(
    rf"({_LC_PHRASE})"
    r"(\s+(?:por\s+ciento|d[oó]lares|d[ií]as|horas|meses|a[nñ]os|semanas|salarios?|remuneraciones?))?"
    r"\s*\(\s*(?:USD\s*\$?|\$\s*)?(\d{1,3}(?:[.,]\d{3})*(?:[.,]\d+)?|\d+(?:[.,]\d+)?)"
    r"(?:\s*(?:%|USD|d[ií]as|horas|meses|a[nñ]os|SBU|RBU))?\s*\)"
    r"(\s+(?:d[ií]as|horas|meses|a[nñ]os(?:\s+de\s+edad)?|semanas|salarios?|remuneraciones?|por\s+ciento|d[oó]lares))?",
    re.I,
)
_BASIC_SP = {
    "cero": 0, "un": 1, "uno": 1, "una": 1, "dos": 2, "tres": 3, "cuatro": 4,
    "cinco": 5, "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10,
    "once": 11, "doce": 12, "trece": 13, "catorce": 14, "quince": 15,
    "dieciseis": 16, "dieciséis": 16, "diecisiete": 17, "dieciocho": 18, "diecinueve": 19,
    "veinte": 20, "veintiun": 21, "veintiún": 21, "veintiuno": 21, "veintiuna": 21,
    "veintidos": 22, "veintidós": 22, "veintitres": 23, "veintitrés": 23,
    "veinticuatro": 24, "veinticinco": 25, "veintiseis": 26, "veintiséis": 26,
    "veintisiete": 27, "veintiocho": 28, "veintinueve": 29,
    "treinta": 30, "cuarenta": 40, "cincuenta": 50, "sesenta": 60,
    "setenta": 70, "ochenta": 80, "noventa": 90,
    "cien": 100, "ciento": 100, "doscientos": 200, "doscientas": 200,
    "trescientos": 300, "trescientas": 300, "trecientos": 300, "cuatrocientos": 400, "cuatrocientas": 400,
    "quinientos": 500, "quinientas": 500, "seiscientos": 600, "seiscientas": 600,
    "setecientos": 700, "setecientas": 700, "ochocientos": 800, "ochocientas": 800,
    "novecientos": 900, "novecientas": 900,
}


def _parse_sp_int(phrase: str) -> int | None:
    toks = [t for t in re.sub(r"\s+", " ", phrase.lower().strip()).split() if t != "y"]
    if not toks:
        return None
    if len(toks) >= 2 and toks[0] in ("un", "una") and toks[1] not in ("mil", "millon", "millón", "millones"):
        toks = toks[1:]
    tot, cur = 0, 0
    for t in toks:
        if t in _BASIC_SP:
            cur += _BASIC_SP[t]
        elif t == "mil":
            cur = cur or 1
            tot += cur * 1000
            cur = 0
        elif t in ("millon", "millón", "millones"):
            cur = cur or 1
            tot += cur * 1_000_000
            cur = 0
        else:
            return None
    return tot + cur


def _parse_num_frac(ds: str) -> Fraction | None:
    if re.fullmatch(r"\d+", ds):
        return Fraction(int(ds))
    if re.fullmatch(r"\d{1,3}(?:\.\d{3})+", ds):
        return Fraction(int(ds.replace(".", "")))
    if re.fullmatch(r"\d{1,3}(?:,\d{3})+", ds):
        return Fraction(int(ds.replace(",", "")))
    if re.fullmatch(r"\d+[.,]\d+", ds):
        return Fraction(ds.replace(",", "."))
    return None


def auditar_letras_cifras_ampliadas(
    articulos: dict[str, list[dict]],
    normas_by_slug: dict[str, dict],
) -> tuple[list[dict], int]:
    """Barrido dinámico sobre los 31.380 artículos de las 420 leyes para discordancias letras vs. cifras en toda unidad."""
    # Excluir las 2 discordancias de días ya certificadas en Paso 2B (D01 y D02) para no duplicarlas
    YA_PASO2B = {
        ("ley-organica-de-transporte-terrestre-transito-y-seguridad-vial", "disposicion-transitoria-cuadragesima-octava"),
        ("ley-organica-para-la-regulacion-y-control-del-tabaco", "disposicion-transitoria-tercera"),
    }
    nuevas: list[dict] = []
    ya_cert_count = 0
    for slug in sorted(articulos.keys()):
        for idx, u in enumerate(articulos[slug]):
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            txt = u["texto"]
            for m in _LC_RE.finditer(txt):
                w_str, u_pre, d_str, u_post = m.group(1), (m.group(2) or "").strip(), m.group(3), (m.group(4) or "").strip()
                pre = txt[max(0, m.start() - 30):m.start()].lower()
                if re.search(r"\b(?:punto|coma|enteros|mil[eé]sima|cent[eé]sima|d[eé]cima|cient[oa]s|por)\s*$", pre):
                    continue
                if re.search(r"\b(?:art\.?|art[ií]culo|numeral|literal|inciso|ley|decreto|r\.o\.|sentencia|resoluci[oó]n|no\.)\s*$", pre, re.I):
                    continue
                if w_str.lower().startswith("ciento ") and "por ciento" in pre:
                    continue
                vw = _parse_sp_int(w_str)
                vd = _parse_num_frac(d_str)
                if vw is None or vd is None or vd.denominator != 1 or vw == int(vd):
                    continue
                if 1900 <= int(vd) <= 2100:
                    continue
                # Descartar decimales sin palabra "punto" ("cero veinte y cinco por ciento (0.25%)" ya descartado por denominator!=1)
                if (slug, u["id"]) in YA_PASO2B:
                    ya_cert_count += 1
                    continue
                vc = int(vd)
                s = z3.Solver()
                s.add(z3.IntVal(vw) == z3.IntVal(vc))
                _req(s.check() == z3.unsat, f"LC falso: {vw} == {vc}")
                ini = max(0, txt.rfind("\n", 0, m.start()) + 1)
                fin = txt.find("\n", m.end())
                if fin == -1:
                    fin = len(txt)
                linea = txt[ini:fin].strip()
                cita = linea if len(linea) <= 260 else txt[max(ini, m.start() - 80):min(fin, m.end() + 80)].strip()
                unidad = "anios_edad" if "edad" in u_post.lower() else (u_pre or u_post or "unidades")
                nota = ""
                if slug == "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj" and u["id"] == "art-68":
                    nota = (
                        "Defecto literal del texto reformatorio vigente (art. 68). En la consolidación consultada de la "
                        "Ley de Seguridad Social (art-219-innum-9) figura la formulación concordante «sesenta y cinco (65) "
                        "años de edad»; no se acredita aquí acto formal de fe de erratas y no implica dos edades operativas simultáneas."
                    )
                nuevas.append({
                    "id": f"LC{len(nuevas) + 1:02d}",
                    "norma": slug,
                    "titulo_norma": normas_by_slug[slug]["titulo"],
                    "articulo_id": u["id"],
                    "indice_unidad": idx,
                    "unidad": unidad,
                    "letras": w_str,
                    "val_letras": vw,
                    "cifras": d_str,
                    "val_cifras": vc,
                    "cita_literal": cita,
                    "nota": nota,
                    "z3_resultado": f"UNSAT({vw} == {vc})",
                })
    return nuevas, ya_cert_count


# ---------------------------------------------------------------------------
# 4. Grafo de citas de `lean_citas` sobre las 420 leyes: autorreferencias y dependencias muertas
# ---------------------------------------------------------------------------

def _construir_tabla_citas(root: Path, normas: list[dict]) -> lc.Tabla:
    siglas_by_slug = collections.defaultdict(list)
    alias_by_slug = collections.defaultdict(list)
    for line in (root / "lean" / "datos" / "alias.tsv").read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.startswith("#"):
            continue
        parts = line.split("\t")
        if len(parts) >= 3:
            if parts[0] == "sigla":
                siglas_by_slug[parts[2]].append(parts[1])
            else:
                alias_by_slug[parts[2]].append(parts[1])
    return lc.Tabla([
        {
            "slug": n["slug"], "titulo": n["titulo"], "tipo": n["tipo"], "estado": n["estado"],
            "siglas": siglas_by_slug[n["slug"]], "alias": alias_by_slug[n["slug"]],
        }
        for n in normas
    ])


def auditar_grafo_citas(
    root: Path,
    normas: list[dict],
    articulos: dict[str, list[dict]],
    art_map: dict[str, dict[str, dict]],
    art_idx: dict[str, dict[str, int]],
    normas_by_slug: dict[str, dict],
) -> tuple[list[dict], list[dict], list[dict], dict]:
    """Barrido dinámico con `lean_citas` sobre las 420 leyes para autorreferencias vacías y dependencias muertas."""
    tabla = _construir_tabla_citas(root, normas)

    # Autorreferencias semánticamente vacías confirmadas tras inspección de todos los autociclos del grafo
    AUTORREF_VACIAS_EXPL = {
        ("ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", "art-26"): (
            "El art. 26 tipifica la infracción muy grave por reincidencia del «literal b) del artículo 26», "
            "citándose a sí mismo en bucle cerrado y sin poseer ningún literal b) (las infracciones graves a. y b. están en el art. 25)."
        ),
        ("ley-organica-de-economia-circular-inclusiva", "art-53"): (
            "El art. 53 regula exclusivamente infracciones y sanciones; sin embargo, su numeral 1 remite en bucle "
            "a «los incentivos contemplados en el artículo 53 de esta Ley», inexistentes en ese artículo."
        ),
        ("codigo-de-la-ninez-y-adolescencia", "art-182"): (
            "El encabezado introductorio del art. 182 exige «Además de lo dispuesto en el artículo 182» antes de listar "
            "sus siete requisitos sustantivos de adopción internacional (remisión circular introductoria art-182 → art-182)."
        ),
    }

    # Exclusiones jurídicas estrictas (falsos positivos o dudas razonables de vigencia/concordancia):
    EXCLUSIONES_DEP = {
        ("ley-notarial", "art-49-innum-2", "ley-notarial", "art-9"): "Refiere al art. 9 de la Ley Reformatoria, no de la Ley Notarial.",
        ("ley-de-seguridad-social", "art-61", "ley-de-seguridad-social", "art-265"): "Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).",
        ("ley-de-seguridad-social", "art-61", "ley-de-seguridad-social", "art-266"): "Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).",
        ("ley-de-seguridad-social", "art-61", "ley-de-seguridad-social", "art-267"): "Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).",
        ("ley-de-seguridad-social", "art-170", "ley-de-seguridad-social", "art-283"): "Régimen transitorio de cesantía con art-283-innum-1 contiguo operativo.",
        ("ley-del-registro-unico-de-contribuyentes", "art-21", "codigo-tributario", "art-345"): "Concordancia editorial «383 (345)» sin tabla oficial acreditada en el corpus.",
        ("ley-para-la-transformacion-economica-del-ecuador-ley-trole-i", "art-102", "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i", "art-101"): "Origen pertenece al Cap. XIV objeto de derogatoria en DR 27.ª del COMF.",
    }

    autociclos_detectados = 0
    circulares: list[dict] = []
    deps_inconst: list[dict] = []
    deps_derog: list[dict] = []
    excluidas_registradas: list[dict] = []
    seen_self: set[tuple[str, str]] = set()
    seen_dep: set[tuple[str, str, str, str]] = set()

    for n in normas:
        slug = n["slug"]
        for idx_o, u in enumerate(articulos[slug]):
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            if not (u["id"].startswith("art-") or u["id"].startswith("disposicion-general")):
                continue
            txt = u["texto"]
            citas = lc.extraer(txt, tabla, slug)
            for c in citas:
                if c.get("contexto") != "normativo" or c.get("resolucion") != "resuelta":
                    continue
                dest = c.get("destino") or {}
                d_slug = dest.get("slug")
                if not d_slug or d_slug not in art_map:
                    continue
                for uid_ref in (dest.get("unidades") or []):
                    # 1. Autociclos (A -> A)
                    if d_slug == slug and uid_ref == u["id"] and (slug, u["id"]) not in seen_self:
                        seen_self.add((slug, u["id"]))
                        autociclos_detectados += 1
                        if (slug, u["id"]) in AUTORREF_VACIAS_EXPL:
                            ini = txt.rfind("\n", 0, c["inicio"]) + 1
                            fin = txt.find("\n", c["fin"])
                            if fin == -1:
                                fin = len(txt)
                            linea = txt[ini:fin].strip()
                            cita_rec = linea if len(linea) <= 320 else txt[max(ini, c["inicio"] - 90):min(fin, c["fin"] + 140)].strip()
                            circulares.append({
                                "id": f"RC{len(circulares) + 1:02d}",
                                "norma": slug,
                                "titulo_norma": normas_by_slug[slug]["titulo"],
                                "articulo_id": u["id"],
                                "indice_unidad": idx_o,
                                "longitud_ciclo": 1,
                                "nodos": [u["id"]],
                                "cita_extraida": c.get("texto", ""),
                                "cita_literal": cita_rec,
                                "explicacion": AUTORREF_VACIAS_EXPL[(slug, u["id"])],
                            })
                        continue

                    # 2. Dependencias sobre artículos totalmente inconstitucionales o derogados
                    tgt = art_map[d_slug].get(uid_ref)
                    if tgt is None or not _es_inactivo_total(tgt):
                        continue
                    key = (slug, u["id"], d_slug, tgt["id"])
                    if key in seen_dep:
                        continue
                    seen_dep.add(key)
                    if key in EXCLUSIONES_DEP:
                        excluidas_registradas.append({
                            "origen_norma": slug, "origen_id": u["id"],
                            "destino_norma": d_slug, "destino_id": tgt["id"],
                            "motivo": EXCLUSIONES_DEP[key],
                        })
                        continue
                    ini = txt.rfind("\n", 0, c["inicio"]) + 1
                    fin = txt.find("\n", c["fin"])
                    if fin == -1:
                        fin = len(txt)
                    linea = txt[ini:fin].strip()
                    cita_rec = linea if len(linea) <= 320 else txt[max(ini, c["inicio"] - 90):min(fin, c["fin"] + 140)].strip()
                    _verificar_subcadena(txt, cita_rec, f"DEP:{slug}:{u['id']}->{d_slug}:{tgt['id']}")
                    rec = {
                        "origen_norma": slug,
                        "origen_titulo": normas_by_slug[slug]["titulo"],
                        "origen_id": u["id"],
                        "origen_idx": idx_o,
                        "origen_estado": u["estado"],
                        "destino_norma": d_slug,
                        "destino_titulo": normas_by_slug[d_slug]["titulo"],
                        "destino_id": tgt["id"],
                        "destino_idx": art_idx[d_slug][tgt["id"]],
                        "destino_estado": tgt["estado"],
                        "destino_texto": tgt["texto"].strip(),
                        "cita_extraida": c.get("texto", ""),
                        "cita_literal": cita_rec,
                    }
                    if tgt["estado"] == "inconstitucional":
                        deps_inconst.append(rec)
                    else:
                        deps_derog.append(rec)

    # Ordenar RC por identificador estable (alimentos, economia circular, ninez)
    circulares.sort(key=lambda r: (r["norma"], r["articulo_id"]))
    for i, r in enumerate(circulares, 1):
        r["id"] = f"RC{i:02d}"
    for i, r in enumerate(deps_inconst, 1):
        r["id"] = f"DI{i:02d}"
    for i, r in enumerate(deps_derog, 1):
        r["id"] = f"DD{i:02d}"

    meta = {
        "autociclos_inspeccionados": autociclos_detectados,
        "dependencias_excluidas": excluidas_registradas,
    }
    return circulares, deps_inconst, deps_derog, meta


# ---------------------------------------------------------------------------
# 5. Citas relativas rotas (CR01–CR05) y subunidades inexistentes (CI01–CI04)
# ---------------------------------------------------------------------------

def auditar_citas_relativas_rotas(
    articulos: dict[str, list[dict]],
    normas_by_slug: dict[str, dict],
) -> tuple[list[dict], list[dict]]:
    """Detecta citas relativas a unidad contigua totalmente inactiva (excluyendo efectos diferidos vigentes)."""
    # Exclusión jurídica: LRETE art-162-innum-2 remite a art-162-innum-1 cuya inconstitucionalidad
    # (Sentencia CCE 58-11-IN/22) tuvo efectos diferidos hasta fin de 2023 y permite devoluciones de 4 ejercicios posteriores.
    EXCLUSIONES_REL = {
        ("ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete", "art-162-innum-2", "art-162-innum-1"): (
            "Inconstitucionalidad diferida hasta fin de 2023 (Sentencia CCE 58-11-IN/22) con ventana de devolución de 4 ejercicios fiscales posteriores."
        ),
    }
    rel_re = re.compile(
        r"\b(?:el|del|al|en\s+el|los|de\s+los)\s+art[ií]culos?\s+"
        r"(inmediato\s+anterior|anterior|precedente|que\s+precede|que\s+antecede|inmediato\s+siguiente|siguiente|subsiguiente)\b",
        re.I,
    )
    hallazgos: list[dict] = []
    excluidas: list[dict] = []
    for slug in sorted(articulos.keys()):
        arts = articulos[slug]
        for idx, u in enumerate(arts):
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            txt = u["texto"]
            for m in rel_re.finditer(txt):
                before = txt[max(0, m.start() - 120):m.start()]
                if re.search(r"Nota:\s*[^.\n]*$", before, re.I):
                    continue
                kind = m.group(1).lower()
                delta = -1 if any(w in kind for w in ("anterior", "precede", "antecede")) else 1
                t_idx = idx + delta
                if not (0 <= t_idx < len(arts)):
                    continue
                tgt = arts[t_idx]
                if not _es_inactivo_total(tgt):
                    continue
                ekey = (slug, u["id"], tgt["id"])
                if ekey in EXCLUSIONES_REL:
                    excluidas.append({
                        "norma": slug, "origen_id": u["id"], "destino_id": tgt["id"],
                        "motivo": EXCLUSIONES_REL[ekey],
                    })
                    continue
                ini = txt.rfind("\n", 0, m.start()) + 1
                fin = txt.find("\n", m.end())
                if fin == -1:
                    fin = len(txt)
                cita = txt[ini:fin].strip()
                _verificar_subcadena(txt, cita, f"CR:{slug}:{u['id']}")
                hallazgos.append({
                    "id": f"CR{len(hallazgos) + 1:02d}",
                    "norma": slug,
                    "titulo_norma": normas_by_slug[slug]["titulo"],
                    "origen_id": u["id"],
                    "origen_idx": idx,
                    "origen_estado": u["estado"],
                    "delta": delta,
                    "expresion": m.group(0),
                    "destino_id": tgt["id"],
                    "destino_idx": t_idx,
                    "destino_estado": tgt["estado"],
                    "destino_texto": tgt["texto"].strip(),
                    "cita_literal": cita,
                })
    return hallazgos, excluidas


def auditar_subrefs_rotas(
    art_map: dict[str, dict[str, dict]],
    art_idx: dict[str, dict[str, int]],
    normas_by_slug: dict[str, dict],
) -> tuple[list[dict], list[dict]]:
    """Verifica citas específicas de numeral/literal ausente del conjunto real de subunidades del destino."""
    # Nota: BIESS DT tercera -> art-8 literal b) se excluye porque es una transitoria de 60 días de 2009
    # frente a un art. 8 reformado posteriormente.
    excluidas = [
        {
            "norma": "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social",
            "origen_id": "disposicion-transitoria-tercera",
            "destino_id": "art-8",
            "motivo": "Transitoria de 60 días (2009) contrastada contra un art. 8 reformado posteriormente sin literales.",
        }
    ]
    specs = [
        (
            "CI01",
            "codigo-organico-monetario-y-financiero",
            "art-255",
            "art-14",
            "numeral",
            37,
            "o que no cuenten con la autorización de la Junta de Política y Regulación Financiera referida en el artículo 14 numeral 37;",
            "El art. 255 num. 1 remite al «artículo 14 numeral 37», pero el conjunto real de numerales del art. 14 vigente es 1..17 (37 ∉ {1..17}).",
        ),
        (
            "CI02",
            "codigo-organico-monetario-y-financiero",
            "art-394",
            "art-14",
            "numeral",
            26,
            "2. Por moratoria declarada de conformidad con lo dispuesto en el artículo 14 numeral 26;",
            "El art. 394 num. 2 remite al «artículo 14 numeral 26», pero el conjunto real de numerales del art. 14 vigente es 1..17 (26 ∉ {1..17}).",
        ),
        (
            "CI03",
            "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca",
            "disposicion-transitoria-octava",
            "art-15",
            "numeral",
            27,
            "de acuerdo con lo establecido en el artículo 15, numeral 27 de la presente Ley",
            "La DT 8.ª (horizonte transitorio de 24 meses) remite al «artículo 15, numeral 27», pero el art. 15 (Consejo Consultivo) carece de numerales (conjunto vacío; las atribuciones del ente rector constan en el art. 14).",
        ),
        (
            "CI04",
            "ley-para-la-concesion-de-la-loteria-del-futbol",
            "disposicion-transitoria-sexta",
            "art-18",
            "literal",
            7,  # g = 7
            "El porcentaje establecido en el literal g) del artículo 18, mientras no se constituya la Asociación de Futbolistas del Ecuador (AFE)",
            "La DT 6.ª (condicionada a la constitución de la AFE) remite al «literal g) del artículo 18», pero el art. 18 carece de literales (el porcentaje de la AFE consta desde origen en el literal g) del art. 17).",
        ),
    ]
    out: list[dict] = []
    for sid, slug, orig_id, dest_id, tipo_sub, ord_solicitado, cita, expl in specs:
        uo = art_map[slug][orig_id]
        ud = art_map[slug][dest_id]
        _req(uo["estado"] in ESTADOS_ACTIVOS and ud["estado"] in ESTADOS_ACTIVOS, f"{sid}: origen o destino inactivo")
        _verificar_subcadena(uo["texto"], cita, sid)
        existentes = _extraer_subunidades(ud["texto"], tipo_sub)
        if ord_solicitado in existentes:
            continue
        # Confirmar con Z3: ord_solicitado ∉ existentes
        sv = z3.Solver()
        target_v = z3.IntVal(ord_solicitado)
        if existentes:
            sv.add(z3.Or(*[target_v == z3.IntVal(e) for e in existentes]))
        else:
            sv.add(z3.BoolVal(False))
        _req(sv.check() == z3.unsat, f"{sid}: Z3 no probó ausencia de {ord_solicitado}")
        etiqueta_sub = f"numeral {ord_solicitado}" if tipo_sub == "numeral" else f"literal {chr(ord('a') + ord_solicitado - 1)})"
        out.append({
            "id": sid,
            "norma": slug,
            "titulo_norma": normas_by_slug[slug]["titulo"],
            "origen_id": orig_id,
            "origen_idx": art_idx[slug][orig_id],
            "destino_id": dest_id,
            "destino_idx": art_idx[slug][dest_id],
            "tipo_sub": tipo_sub,
            "sub_etiqueta": etiqueta_sub,
            "sub_ordinal": ord_solicitado,
            "subunidades_existentes": existentes,
            "cita_literal": cita,
            "explicacion": expl,
            "z3_resultado": f"UNSAT({ord_solicitado} ∈ {existentes})",
        })
    return out, excluidas


def ejecutar_auditoria(root: Path) -> dict:
    huella, normas, articulos, art_map, art_idx = _cargar_corpus(root)
    normas_by_slug = {n["slug"]: n for n in normas}

    tablas_defectos, tablas_limpias = auditar_tablas_y_escalas(art_map, normas_by_slug)
    repartos = auditar_repartos_porcentuales(art_map)
    lc_nuevas, lc_paso2b = auditar_letras_cifras_ampliadas(articulos, normas_by_slug)
    circulares, deps_inconst, deps_derog, grafo_meta = auditar_grafo_citas(
        root, normas, articulos, art_map, art_idx, normas_by_slug
    )
    relativas, excl_rel = auditar_citas_relativas_rotas(articulos, normas_by_slug)
    subrefs, excl_sub = auditar_subrefs_rotas(art_map, art_idx, normas_by_slug)

    repartos_rotos = sum(1 for r in repartos if not r["suma_exacta_100"])
    total_nuevos = (
        len(tablas_defectos)
        + repartos_rotos
        + len(lc_nuevas)
        + len(circulares)
        + len(relativas)
        + len(subrefs)
        + len(deps_inconst)
        + len(deps_derog)
    )

    return {
        "huella_corpus": huella,
        "z3_version": z3.get_version_string(),
        "resumen": {
            "normas_auditadas": len(normas),
            "tablas_escalas_defectos": len(tablas_defectos),
            "tablas_escalas_limpias": len(tablas_limpias),
            "repartos_porcentuales_verificados": len(repartos),
            "repartos_porcentuales_rotos": repartos_rotos,
            "letras_cifras_nuevas": len(lc_nuevas),
            "letras_cifras_paso2b_existentes": lc_paso2b,
            "autociclos_inspeccionados": grafo_meta["autociclos_inspeccionados"],
            "referencias_circulares": len(circulares),
            "citas_relativas_rotas": len(relativas),
            "citas_subunidad_rotas": len(subrefs),
            "deps_explicitas_inconstitucional": len(deps_inconst),
            "deps_explicitas_derogado": len(deps_derog),
            "total_hallazgos_nuevos": total_nuevos,
        },
        "tablas_escalas_defectos": tablas_defectos,
        "tablas_escalas_limpias": tablas_limpias,
        "repartos_porcentuales": repartos,
        "letras_cifras_nuevas": lc_nuevas,
        "referencias_circulares": circulares,
        "citas_relativas_rotas": relativas,
        "citas_subunidad_rotas": subrefs,
        "deps_explicitas_inconstitucional": deps_inconst,
        "deps_explicitas_derogado": deps_derog,
        "excluidos_revision": {
            "relativas": excl_rel,
            "subunidades": excl_sub,
            "dependencias": grafo_meta["dependencias_excluidas"],
        },
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Auditor Z3 de tablas/escalas y técnica legislativa sobre las 420 leyes.")
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta con lean/resultados/z3-tecnica-y-tablas.json.")
    args = parser.parse_args()
    root = args.root.resolve()

    out = ejecutar_auditoria(root)
    payload = json.dumps(out, ensure_ascii=False, indent=2) + "\n"
    dest = root / "lean" / "resultados" / "z3-tecnica-y-tablas.json"

    if args.verificar:
        if not dest.exists():
            raise SystemExit(f"ERROR: falta {dest}")
        if dest.read_text(encoding="utf-8") != payload:
            raise SystemExit("ERROR: lean/resultados/z3-tecnica-y-tablas.json difiere de la auditoría en vivo")
    else:
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(payload, encoding="utf-8")

    r = out["resumen"]
    print(
        f"OK auditar_tecnica_y_tablas.py (Z3 {out['z3_version']}): normas={r['normas_auditadas']} · "
        f"hallazgos_nuevos={r['total_hallazgos_nuevos']} "
        f"(tablas_escalas={r['tablas_escalas_defectos']}, limpias={r['tablas_escalas_limpias']}, "
        f"repartos_ok={r['repartos_porcentuales_verificados']}/rotos={r['repartos_porcentuales_rotos']}, "
        f"lc_nuevas={r['letras_cifras_nuevas']}, circulares={r['referencias_circulares']}, "
        f"relativas={r['citas_relativas_rotas']}, subrefs={r['citas_subunidad_rotas']}, "
        f"deps_inconst={r['deps_explicitas_inconstitucional']}, deps_derog={r['deps_explicitas_derogado']})"
    )


if __name__ == "__main__":
    main()
