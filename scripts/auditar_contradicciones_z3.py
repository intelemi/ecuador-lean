#!/usr/bin/env python3
"""Auditor determinista Z3 de contradicciones cruzadas sobre las 420 leyes vigentes (Bloque 2).

Corrige todos los hallazgos P0/P1 de la auditoría independiente GPT-6.3-Astra:
  - Retira los 12 casos con duda jurídica razonable, derogatoria tácita COIP (art. 17 / DD 26.ª),
    sucesión institucional o divergencia puramente terminológica sin efecto normativo incompatible.
  - Conserva y modela con precisión los 7 hallazgos reales nuevos depurados (sin repetir R01–R16,
    A01, D01–D02 ni T06):
      * Familia A (4): CQ01 (ISSFA 31 vs 41), CQ02 (Seguros C.Com 726 vs COMF L.III 42),
        CQ03 (Ley de Compañías 457 vs 460), CQ04 (COESCOP 44 vs 45).
      * Familia B (2): CD01 (CRE 230.1 vs LOSEP 12 inc. 4 — vocales de Juntas Parroquiales),
        CD02 (CRE 66.13 / 326.7 vs Ley de Choferes Profesionales arts. 2 y 4).
      * Familia C (0): 0 definiciones incompatibles certificadas (3 divergencias terminológicas
        documentadas como excluidas por alcance sectorial o falta de efecto normativo incompatible).
      * Familia D (1): CC01 (Ley de Lavado de Activos art. 65.1.c vs 65.2.f — duplicación textual
        de supervisión sobre empresas de cambio de divisas de los 3 sectores financieros, sin
        asumir exclusividad institucional absoluta y registrando la coordinación general del art. 71).
  - Calcula huella determinista de `corpus/normas.jsonl` Y de los 420 archivos de
    `corpus/articulos/*.jsonl` (`huella_articulos_420`).
  - Verifica cláusulas de coordinación/deslinde sobre el texto COMPLETO de cada artículo (no solo
    sobre el fragmento capturado por una expresión regular).

Salida determinista: `lean/resultados/z3-contradicciones.json` (sin timestamps ni rutas absolutas).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con python3 o instale z3-solver."
    ) from exc

ROOT = Path(__file__).resolve().parent.parent
ESTADOS_ACTIVOS = {"vigente", "modulado"}

PALABRAS_NUM = {
    "un": 1, "uno": 1, "una": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5,
    "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10, "once": 11,
    "doce": 12, "trece": 13, "catorce": 14, "quince": 15, "dieciseis": 16,
    "dieciséis": 16, "diecisiete": 17, "dieciocho": 18, "veinte": 20,
    "treinta": 30, "cuarenta": 40, "cincuenta": 50, "sesenta": 60,
    "setenta": 70, "setenta y cinco": 75, "ochenta": 80, "noventa": 90,
    "cien": 100, "ciento": 100,
}


def _parse_num(tok: str) -> int:
    t = re.sub(r"\s+", " ", tok.strip().lower())
    if re.fullmatch(r"\d+", t):
        return int(t)
    if t in PALABRAS_NUM:
        return PALABRAS_NUM[t]
    raise ValueError(f"Número no reconocido en extracción dinámica: {tok!r}")


def _sha12(texto: str) -> str:
    return hashlib.sha256(texto.encode("utf-8")).hexdigest()[:12]


def _cargar_corpus(root: Path):
    normas_raw = (root / "corpus" / "normas.jsonl").read_bytes()
    huella_normas = hashlib.sha256(normas_raw).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_raw.decode("utf-8").splitlines() if l.strip()]
    normas_by_slug = {n["slug"]: n for n in normas}

    h_arts = hashlib.sha256()
    art_map: dict[str, dict[str, dict]] = {}
    art_idx: dict[str, dict[str, int]] = {}
    for slug in sorted(normas_by_slug.keys()):
        raw = (root / "corpus" / "articulos" / f"{slug}.jsonl").read_bytes()
        h_arts.update(slug.encode("utf-8"))
        h_arts.update(b"\n")
        h_arts.update(raw)
        rows = [json.loads(l) for l in raw.decode("utf-8").splitlines() if l.strip()]
        art_map[slug] = {u["id"]: u for u in rows}
        art_idx[slug] = {u["id"]: idx for idx, u in enumerate(rows)}

    huella_articulos = h_arts.hexdigest()[:12]
    return huella_normas, huella_articulos, normas_by_slug, art_map, art_idx


def _unidad_activa(art_map: dict, art_idx: dict, normas_by_slug: dict, slug: str, uid: str) -> dict:
    u = art_map[slug][uid]
    if u["estado"] not in ESTADOS_ACTIVOS:
        raise ValueError(f"Unidad no activa: {slug}:{uid} ({u['estado']})")
    return {
        "norma": slug,
        "titulo_norma": normas_by_slug[slug]["titulo"],
        "jerarquia_art425": normas_by_slug[slug]["jerarquia_art425"],
        "articulo_id": uid,
        "indice_corpus": art_idx[slug][uid],
        "estado": u["estado"],
        "estado_fundamento": u.get("estado_fundamento") or "",
        "sha256_texto": _sha12(u["texto"]),
        "texto": u["texto"],
    }


def _meta_norma(u: dict, cita: str) -> dict:
    if cita not in u["texto"]:
        raise RuntimeError(f"cita_literal ausente del texto en {u['norma']}:{u['articulo_id']}")
    return {
        "norma": u["norma"],
        "titulo_norma": u["titulo_norma"],
        "jerarquia_art425": u["jerarquia_art425"],
        "articulo_id": u["articulo_id"],
        "indice_corpus": u["indice_corpus"],
        "estado": u["estado"],
        "sha256_texto": u["sha256_texto"],
        "cita_literal": cita,
    }


# ============================================================================
# FAMILIA A: CONTRADICCIONES Y DISCORDANCIAS CUANTITATIVAS NUEVAS (CQ01–CQ04)
# ============================================================================

def auditar_familia_a(art_map: dict, art_idx: dict, normas_by_slug: dict) -> list[dict]:
    hallazgos: list[dict] = []

    # CQ01: ISSFA art-31 (60%) vs art-41 (75%) — discordancia cuantitativa interna condicionada a igualdad de base
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-31")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-seguridad-social-de-las-fuerzas-armadas", "art-41")
    ma = re.search(
        r"El viudo o la viuda o el o la sobreviviente de la unión de hecho, reconocida legalmente, cuando sea único o única beneficiaria de la pensión de viudedad, percibirá el (\d+)% de la renta que le corresponde al causante\.",
        u_a["texto"],
    )
    mb = re.search(
        r"Cuando al fallecimiento del causante, el grupo familiar esté constituido por un derechohabiente, su pensión será igual al [a-záéíóúñ ]+\((\d+)%\) de la pensión nominal de retiro o invalidez que habría originado el causante\.",
        u_b["texto"],
    )
    if ma and mb:
        va, vb = int(ma.group(1)), int(mb.group(1))
        s = z3.Solver()
        pct = z3.Int("pct")
        base_igual = z3.Bool("base_economica_equivalente")
        s.add(base_igual, pct == va, pct == vb)
        if s.check() == z3.unsat:
            hallazgos.append({
                "id": "CQ01",
                "familia": "A_cuantitativa",
                "alcance": "misma_norma",
                "ambito": "seguridad_social",
                "tipo_prueba": "insatisfacible",
                "calificacion": "discordancia_cuantitativa_condicionada",
                "titulo": "Discordancia de porcentaje de montepío/viudedad para único derechohabiente (Ley de Seguridad Social de las FFAA arts. 31 y 41)",
                "supuestos_juridicos": [
                    "Mismo supuesto fáctico: fallecimiento del causante dejando al cónyuge o conviviente sobreviviente como único derechohabiente (excluyendo el acrecimiento posterior del inc. 1 del art. 41).",
                    "Hipótesis de coincidencia de base de cálculo (renta del causante en art. 31 equiparada a la pensión nominal de retiro o invalidez en art. 41; arts. 38–40 regulan reglas adicionales de cálculo).",
                    "Art. 31 figura como `modulado` en el corpus (literal c sin texto vigente) y art. 41 como `vigente`; su aplicación práctica queda sujeta al alcance concreto de la Sentencia 83-16-IN/21.",
                ],
                "resumen": (
                    f"Bajo el supuesto de único derechohabiente al fallecimiento del causante y equivalencia de base de cálculo, "
                    f"el art. 31 fija el montepío de viudedad en {va} % de la renta del causante, mientras el inciso segundo del "
                    f"art. 41 fija el montepío del único derechohabiente en {vb} % de la pensión nominal de retiro o invalidez; "
                    f"ambos porcentajes ({va} % y {vb} %) son aritméticamente incompatibles."
                ),
                "unidad": "pct",
                "z3_formula": f"UNSAT(base_igual ∧ pct == {va} ∧ pct == {vb})",
                "z3_resultado": "unsat",
                "cota_a": {"lo": va, "hi": va, "lo_est": False, "hi_est": False, "excluye": False},
                "cota_b": {"lo": vb, "hi": vb, "lo_est": False, "hi_est": False, "excluye": False},
                "testigo": None,
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
            })

    # CQ02: Código de Comercio art-726 (t_acept <= 30 y t_pago <= t_acept + 10) vs COMF Libro III art-42 (t_pago <= 30)
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "codigo-de-comercio", "art-726")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "codigo-organico-monetario-y-financiero", "libro-iii-ley-general-de-seguros-codific--art-42")
    ma = re.search(
        r"Una vez concluido el análisis, el asegurador aceptará o negará, motivando su decisión, de conformidad con la ley, en el plazo de [a-záéíóúñ]+ \((\d+)\) días, contados a partir de la presentación de la formalización de la solicitud de pago del siniestro\. A falta de respuesta en este lapso, se entenderá aceptada\.\s+El asegurador deberá proceder al pago dentro del plazo de los [a-záéíóúñ]+ \((\d+)\) días posteriores a la aceptación\.",
        u_a["texto"],
    )
    mb = re.search(
        r"Las compañías de seguros y reaseguros tienen la obligación de pagar el seguro contratado o la parte correspondiente a la pérdida debidamente comprobada, según sea el caso, dentro del plazo de [a-záéíóúñ]+ \((\d+)\) días siguientes de presentada la reclamación por parte del asegurado o beneficiario, acompañando los documentos determinados en la póliza\.",
        u_b["texto"],
    )
    if ma and mb:
        p_acept = int(ma.group(1))
        p_post = int(ma.group(2))
        p_comf = int(mb.group(1))
        # Modelo temporal con 3 variables: t_formalizacion = 0, t_aceptacion, t_pago
        s = z3.Solver()
        t_acept, t_pago = z3.Ints("t_acept t_pago")
        s.add(
            t_acept >= 0,
            t_acept <= p_acept,
            t_pago >= t_acept,
            t_pago <= t_acept + p_post,
            z3.Not(t_pago <= p_comf),
        )
        if s.check() == z3.sat:
            # Testigo limpio: aceptación el día límite p_acept y pago intermedio
            w_acept = p_acept
            w_pago = p_comf + max(1, (p_acept + p_post - p_comf) // 2)
            if not (0 <= w_acept <= p_acept and w_acept <= w_pago <= w_acept + p_post and not (w_pago <= p_comf)):
                raise RuntimeError("CQ02 testigo limpio inválido")
            hallazgos.append({
                "id": "CQ02",
                "familia": "A_cuantitativa",
                "alcance": "entre_normas",
                "ambito": "financiero_mercantil",
                "tipo_prueba": "asimetria_temporal_seguros",
                "calificacion": "asimetria_temporal_delimitada",
                "titulo": "Asimetría de plazos para pagar el siniestro de seguro ordinario (Código de Comercio art. 726 vs. COMF Libro III Ley General de Seguros art. 42)",
                "supuestos_juridicos": [
                    "Reclamación ordinaria completa acompañada de los documentos previstos en la póliza (t_formalizacion = 0).",
                    "Sin objeción motivada ni allanamiento, y fuera de seguros paramétricos (sujetos al contrato) o pólizas de contratación pública (plazo especial de 10 días).",
                    "La remisión expresa del inciso cuarto del art. 726 al art. 42 del Libro III del COMF opera únicamente ante negativa u objeción, no armoniza el plazo de pago tras aceptación.",
                ],
                "resumen": (
                    f"En una reclamación ordinaria completa sin objeción, el art. 42 del Libro III del COMF (rango 3) exige pagar "
                    f"dentro de {p_comf} días desde la presentación con documentos (t_pago <= {p_comf}), mientras el art. 726 del "
                    f"Código de Comercio (rango 4) otorga {p_acept} días para aceptar o negar (0 <= t_acept <= {p_acept}) más "
                    f"{p_post} días posteriores a la aceptación para pagar (t_pago <= t_acept + {p_post}). Aceptando en el día "
                    f"{w_acept} y pagando en el día {w_pago}, se cumple el Código de Comercio pero se excede el plazo del COMF."
                ),
                "unidad": "dias",
                "z3_formula": f"SAT(0 <= t_acept <= {p_acept} ∧ t_acept <= t_pago <= t_acept + {p_post} ∧ ¬(t_pago <= {p_comf}))",
                "z3_resultado": "sat",
                "plazo_aceptacion_a": p_acept,
                "plazo_post_aceptacion_a": p_post,
                "plazo_pago_b": p_comf,
                "testigo_aceptacion": w_acept,
                "testigo_pago": w_pago,
                "cota_a": {"lo": 0, "hi": p_acept + p_post, "lo_est": False, "hi_est": False, "excluye": False},
                "cota_b": {"lo": 0, "hi": p_comf, "lo_est": False, "hi_est": False, "excluye": False},
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
            })

    # CQ03: Ley de Compañías art-457 (techo general 12 SMV sin salvedad) vs art-460 (sanción especial Registro crediticio 50 SBU)
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-companias", "art-457")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-companias", "art-460")
    ma = re.search(
        r"Las multas previstas en esta Ley podrán imponerse hasta por un monto de ([a-záéíóúñ\d]+) salarios mínimos vitales generales, de acuerdo con la gravedad de la infracción, a criterio del Superintendente o del funcionario delegado para el efecto\.",
        u_a["texto"],
    )
    mb = re.search(
        r"La compañía que proporcione deliberada y dolosamente información falsa, maliciosa o contraria a la presente ley, será sancionada por el Superintendente de Compañías con una multa de (\d+) salarios básicos unificados para los trabajadores del sector privado, cada vez",
        u_b["texto"],
    )
    tiene_salvedad_a = bool(re.search(r"salvo\s+(?:sanci[oó]n|disposici[oó]n|multa)\s+especial|sin\s+perjuicio\s+de\s+las\s+multas\s+especiales", u_a["texto"], re.I))
    if ma and mb and not tiene_salvedad_a:
        coef_a = _parse_num(ma.group(1))
        coef_b = int(mb.group(1))
        s = z3.Solver()
        smv, sbu = z3.Ints("smv sbu")
        s.add(smv > 0, smv <= sbu, z3.Not(coef_a * smv < coef_b * sbu))
        if s.check() == z3.unsat:
            hallazgos.append({
                "id": "CQ03",
                "familia": "A_cuantitativa",
                "alcance": "misma_norma",
                "ambito": "societario",
                "tipo_prueba": "inversion_unidades",
                "calificacion": "discordancia_techo_general_vs_especial",
                "titulo": "Discordancia entre techo general de multas en SMV y sanción especial en SBU (Ley de Compañías arts. 457 y 460)",
                "supuestos_juridicos": [
                    "Art. 457 formula un techo general para «las multas previstas en esta Ley» sin cláusula de salvedad expresa (a diferencia del art. 445, que sí excepciona cuando exista sanción especial).",
                    "Art. 460 pertenece a la sección «Registro crediticio» (contemplando además multas de hasta 20 y de 100 RBU según conducta), por lo que en vía hermenéutica prima como disposición especial conforme al art. 12 del Código Civil; la discordancia es literal/técnica, no una imposibilidad jurídica irresoluble.",
                    "Condición aritmética explícita: 0 < SMV <= SBU (en Ecuador 1 SMV = 4 USD frente al SBU vigente).",
                ],
                "resumen": (
                    f"El art. 457 enuncia un tope general de {coef_a} SMV para «las multas previstas en esta Ley» sin salvedad expresa, "
                    f"mientras el art. 460 (sección Registro crediticio) fija una multa especial de {coef_b} SBU por información dolosamente "
                    f"falsa. Para todo 0 < SMV <= SBU se cumple {coef_a} * SMV < {coef_b} * SBU, evidenciando una discordancia literal "
                    f"entre la regla general desactualizada en SMV y el régimen sancionador especial en SBU (resuelta en aplicación por especialidad, art. 12 CC)."
                ),
                "unidad": "SMV_vs_SBU",
                "z3_formula": f"UNSAT(smv > 0 ∧ smv <= sbu ∧ ¬({coef_a} * smv < {coef_b} * sbu))",
                "z3_resultado": "unsat",
                "coef_a": coef_a,
                "coef_b": coef_b,
                "cota_a": {"lo": None, "hi": coef_a, "lo_est": False, "hi_est": False, "excluye": False},
                "cota_b": {"lo": coef_b, "hi": coef_b, "lo_est": False, "hi_est": False, "excluye": False},
                "testigo": None,
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
            })

    # CQ04: COESCOP art-44 (tercera falta leve -> 4%) vs art-45 (reincidencia de tres o más faltas leves -> 8%) en 365 días
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-44")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-45")
    ma = re.search(
        r"La sanción pecuniaria menor es la imposición económica equivalente al [a-záéíóúñ ]+\((\d+)%\) de la remuneración mensual del servidor público por el cometimiento de una (segunda|tercera|cuarta) falta leve en un periodo no superior a los trescientos sesenta y cinco días, contados a partir del cometimiento de la primera falta\.",
        u_a["texto"],
    )
    mb = re.search(
        r"La sanción pecuniaria mayor es la imposición económica del [a-záéíóúñ ]+\((\d+)%\) de la remuneración mensual, por el cometimiento de una falta grave; o por la reincidencia de ([a-záéíóúñ\d]+) o más faltas leves en un periodo no superior a trescientos sesenta y cinco días, contados desde el cometimiento de la primera falta\.",
        u_b["texto"],
    )
    if ma and mb:
        pct_a = int(ma.group(1))
        ord_map = {"segunda": 2, "tercera": 3, "cuarta": 4}
        k_a = ord_map[ma.group(2).lower()]
        pct_b = int(mb.group(1))
        k_b_min = _parse_num(mb.group(2))
        s = z3.Solver()
        k, pct = z3.Ints("k pct")
        s.add(k == k_a, k >= k_b_min)
        sat_solape = s.check() == z3.sat
        s2 = z3.Solver()
        s2.add(pct == pct_a, pct == pct_b)
        unsat_pct = s2.check() == z3.unsat
        if sat_solape and unsat_pct:
            hallazgos.append({
                "id": "CQ04",
                "familia": "A_cuantitativa",
                "alcance": "misma_norma",
                "ambito": "militar_policial",
                "tipo_prueba": "solape_mutuo",
                "calificacion": "solapamiento_condicionado_a_reincidencia",
                "titulo": "Solapamiento sancionatorio en la tercera falta leve dentro de 365 días (COESCOP arts. 44 y 45)",
                "supuestos_juridicos": [
                    "Hipótesis explícita de cómputo: la expresión «reincidencia de tres o más faltas leves en un periodo no superior a 365 días, contados desde el cometimiento de la primera falta» (art. 45) se computa sobre el total acumulado k >= 3 (incluyendo la primera falta), igual que el art. 44 («tercera falta leve», k = 3).",
                    "Si en vía interpretativa se exige una reincidencia diferenciada (p. ej. 3 reincidencias posteriores a la primera falta, k = 4, o resoluciones sancionadoras previas firmes conforme al contexto de arts. 42, 43, 172 y 299), el solapamiento desaparece; la ambigüedad textual reside precisamente en la redacción de ambos artículos consecutivos.",
                ],
                "resumen": (
                    f"En dos artículos consecutivos de la Sección II del COESCOP con la misma ventana de 365 días desde la primera falta, "
                    f"bajo la lectura literal del cómputo acumulado (k = {k_a}), el art. 44 asigna la sanción pecuniaria menor ({pct_a} %) "
                    f"a la tercera falta leve mientras el art. 45 asigna la sanción pecuniaria mayor ({pct_b} %) a la reincidencia de {k_b_min} "
                    f"o más faltas leves, produciendo concurrencia en k = {k_a} con tarifas excluyentes ({pct_a} % != {pct_b} %)."
                ),
                "unidad": "faltas_y_pct",
                "z3_formula": f"SAT(k == {k_a} ∧ k >= {k_b_min}) ∧ UNSAT(pct == {pct_a} ∧ pct == {pct_b})",
                "z3_resultado": "sat_solape_y_unsat_tarifa",
                "cota_a": {"lo": k_a, "hi": k_a, "lo_est": False, "hi_est": False, "excluye": False},
                "cota_b": {"lo": k_b_min, "hi": None, "lo_est": False, "hi_est": False, "excluye": False},
                "tarifa_a": pct_a,
                "tarifa_b": pct_b,
                "testigo": k_a,
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
            })

    return hallazgos


# ============================================================================
# FAMILIA B: CONTRADICCIONES DEÓNTICAS NUEVAS (CD01–CD02)
# ============================================================================

def _resolver_z3_deontico(mod_a: str, mod_b: str) -> bool:
    s = z3.Solver()
    permitido = z3.Bool("permitido")
    obligatorio = z3.Bool("obligatorio")
    s.add(z3.Implies(obligatorio, permitido))
    for m in (mod_a, mod_b):
        if m == "prohibido":
            s.add(z3.Not(permitido))
        elif m == "permitido":
            s.add(permitido)
        elif m == "obligatorio":
            s.add(obligatorio)
    return s.check() == z3.unsat


def auditar_familia_b(art_map: dict, art_idx: dict, normas_by_slug: dict) -> list[dict]:
    hallazgos: list[dict] = []

    # CD01: CRE art-230.1 vs LOSEP art-12 inc. 4 (solo el supuesto indiscutible: vocal de Junta Parroquial + servidor público simultáneo)
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "constitucion-de-la-republica-del-ecuador", "art-230")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-organica-del-servicio-publico", "art-12")
    ma = re.search(
        r"En el ejercicio del servicio público se prohíbe, además de lo que determine la ley:\s+1\. Desempeñar más de un cargo público simultáneamente a excepción de la docencia universitaria siempre que su horario lo permita\.",
        u_a["texto"],
    )
    mb = re.search(
        r"El ejercicio del cargo de quienes sean elegidos para integrar, en calidad de vocales, las Juntas Parroquiales, (no será incompatible|será incompatible) con el desempeño de sus funciones como servidoras o servidores públicos, o docentes, siempre y cuando su horario de trabajo lo permita\.",
        u_b["texto"],
    )
    if ma and mb:
        # Verificar sobre el texto completo que CRE solo exceptúa docencia universitaria y LOSEP declara compatible vocal+servidor
        mod_a = "prohibido" if "se prohíbe" in ma.group(0).lower() else "permitido"
        mod_b = "permitido" if mb.group(1).lower() == "no será incompatible" else "prohibido"
        if _resolver_z3_deontico(mod_a, mod_b):
            hallazgos.append({
                "id": "CD01",
                "familia": "B_deontica",
                "alcance": "entre_normas",
                "ambito": "constitucional_laboral",
                "tipo_prueba": "prohibicion_vs_permiso",
                "calificacion": "tension_constitucional_deontica",
                "titulo": "Desempeño simultáneo de vocal de Junta Parroquial y servidor público (Constitución art. 230.1 vs. LOSEP art. 12 inc. 4)",
                "supuestos_juridicos": [
                    "Supuesto individualizado: persona que ejerce simultáneamente dos cargos públicos remunerados (vocal de Junta Parroquial rural y servidor público no docente universitario), con compatibilidad horaria.",
                    "Se excluye del modelado el supuesto de músicos de orquestas sinfónicas en conservatorios (donde el conservatorio podría no ser público) y el inc. 3 sobre delegaciones no remuneradas a directorios; el inc. 5 prevé licencia sin remuneración para servidores de carrera electos, pero el inc. 4 autoriza expresamente el desempeño simultáneo para vocales parroquiales.",
                ],
                "resumen": (
                    "El art. 230 numeral 1 de la Constitución (rango 1) prohíbe desempeñar más de un cargo público simultáneamente "
                    "con la única excepción de la docencia universitaria. En contraste, el inciso cuarto del art. 12 de la LOSEP "
                    "(rango 3, vigente sin modulación) declara expresamente compatible el ejercicio del cargo de vocal de Junta Parroquial "
                    "con el desempeño simultáneo como servidora o servidor público cuando el horario lo permita."
                ),
                "conducta": "vocal_junta_parroquial_y_servidor_publico_simultaneo",
                "modalidad_a": mod_a,
                "modalidad_b": mod_b,
                "z3_formula": "UNSAT((obligatorio -> permitido) ∧ ¬permitido ∧ permitido)",
                "z3_resultado": "unsat",
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
            })

    # CD02: CRE art-66.13 + art-326.7 (libertad de asociación y desafiliación) vs Ley de Choferes Profesionales art-2 y art-4 (afiliación obligatoria + prohibición de contratar)
    u_a = _unidad_activa(art_map, art_idx, normas_by_slug, "constitucion-de-la-republica-del-ecuador", "art-66")
    u_a2 = _unidad_activa(art_map, art_idx, normas_by_slug, "constitucion-de-la-republica-del-ecuador", "art-326")
    u_b = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-ejercicio-profesional-de-los-choferes-profesionales", "art-2")
    u_b2 = _unidad_activa(art_map, art_idx, normas_by_slug, "ley-de-ejercicio-profesional-de-los-choferes-profesionales", "art-4")
    ma = re.search(r"13\. El derecho a asociarse, reunirse y manifestarse en forma (libre y voluntaria|obligatoria)\.", u_a["texto"])
    ma2 = re.search(r"7\. Se garantizará el derecho y la libertad de organización de las personas trabajadoras, sin autorización previa\. Este derecho comprende el de formar sindicatos, gremios, asociaciones y otras formas de organización, afiliarse a las de su elección y desafiliarse libremente\.", u_a2["texto"])
    mb = re.search(
        r"Para desempeñarse en la calidad de chofer profesional se requiere haber obtenido el título profesional en una de las escuelas de Capacitación de Choferes del país legalmente autorizadas; (encontrarse afiliado|no se requiere encontrarse afiliado) a la Federación de Choferes Profesionales del Ecuador; y poseer licencia de chofer en una de las categorías técnicas reconocidas\.",
        u_b["texto"],
    )
    mb2 = re.search(
        r"Toda entidad o empresa del sector público o privado (está prohibida|está facultada) de emplear en calidad de chofer profesional a quienes no cumplan los requisitos establecidos en el artículo 2 de la presente Ley\.",
        u_b2["texto"],
    )
    if ma and ma2 and mb and mb2:
        mod_a = "permitido" if ma.group(1).lower() == "libre y voluntaria" else "prohibido"
        exige_af = mb.group(1).lower() == "encontrarse afiliado"
        prohibe_emp = mb2.group(1).lower() == "está prohibida"
        mod_b = "prohibido" if (exige_af and prohibe_emp) else "permitido"
        if _resolver_z3_deontico(mod_a, mod_b):
            hallazgos.append({
                "id": "CD02",
                "familia": "B_deontica",
                "alcance": "entre_normas",
                "ambito": "constitucional_laboral",
                "tipo_prueba": "permiso_vs_prohibicion",
                "calificacion": "incompatibilidad_preconstitucional_en_corpus",
                "titulo": "Afiliación gremial obligatoria y prohibición de contratación de choferes no afiliados (Constitución arts. 66.13 y 326.7 vs. Ley de Choferes Profesionales arts. 2 y 4)",
                "supuestos_juridicos": [
                    "Distinción de sujetos: (i) el chofer profesional con título y licencia que ejerce su libertad constitucional de no afiliarse o desafiliarse (CRE arts. 66.13 y 326.7), frente a (ii) la exigencia legal de afiliación a la Federación (art. 2) y la prohibición dirigida a todo empleador público o privado de contratarlo (art. 4).",
                    "Norma preconstitucional conservada como `vigente` en el corpus sin derogatoria expresa posterior; su eficacia material actual queda condicionada a la Disposición Derogatoria Única de la Constitución de 2008 y la jurisprudencia constitucional sobre afiliación gremial compulsiva.",
                ],
                "resumen": (
                    "Los arts. 66.13 y 326.7 de la Constitución (rango 1) garantizan la libertad de asociarse voluntariamente y "
                    "desafiliarse libremente, permitiendo trabajar sin afiliación gremial compulsiva. En oposición textual directa, "
                    "la Ley de Ejercicio Profesional de los Choferes Profesionales (rango 4, vigente en el corpus) exige al chofer "
                    "estar afiliado a la Federación (art. 2) y prohíbe a todo empleador contratar a quien no cumpla ese requisito (art. 4)."
                ),
                "conducta": "trabajar_y_ser_contratado_como_chofer_sin_afiliacion_gremial",
                "modalidad_a": mod_a,
                "modalidad_b": mod_b,
                "z3_formula": "UNSAT((obligatorio -> permitido) ∧ permitido ∧ ¬permitido)",
                "z3_resultado": "unsat",
                "norma_a": _meta_norma(u_a, ma.group(0)),
                "norma_a2": _meta_norma(u_a2, ma2.group(0)),
                "norma_b": _meta_norma(u_b, mb.group(0)),
                "norma_b2": _meta_norma(u_b2, mb2.group(0)),
            })

    return hallazgos


# ============================================================================
# FAMILIA C: DEFINICIONES LEGALES INCOMPATIBLES (0 certificadas tras depuración)
# ============================================================================

def auditar_familia_c(art_map: dict, art_idx: dict, normas_by_slug: dict) -> list[dict]:
    # Tras la auditoría estricta, las 3 divergencias detectadas (Receptor, frontera 12 años y
    # Otros cuidadores) se documentan como excluidas por circunscribirse a leyes/programas propios
    # o carecer de efecto normativo incompatible demostrado.
    return []


# ============================================================================
# FAMILIA D: DUPLICACIONES DE COMPETENCIA INSTITUCIONAL (CC01)
# ============================================================================

def _extraer_sectores(frase: str) -> list[str]:
    low = frase.lower()
    sectores = []
    if re.search(r"p[uú]blico", low):
        sectores.append("publico")
    if re.search(r"privado", low):
        sectores.append("privado")
    if re.search(r"popular\s+y\s+solidario", low):
        sectores.append("popular_solidario")
    return sectores


def auditar_familia_d(art_map: dict, art_idx: dict, normas_by_slug: dict) -> list[dict]:
    hallazgos: list[dict] = []

    # CC01: Ley de Prevención del Lavado de Activos art-65 (num. 1 lit. c vs num. 2 lit. f)
    # Modela exactamente la duplicación de cobertura de supervisión sobre los mismos sectores
    # (SIN asumir exclusividad institucional absoluta y verificando coordinación en todo el artículo + art-71).
    slug = "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos"
    u_65 = _unidad_activa(art_map, art_idx, normas_by_slug, slug, "art-65")
    u_71 = _unidad_activa(art_map, art_idx, normas_by_slug, slug, "art-71")
    ma = re.search(
        r"1\. (Superintendencia de Bancos):.*?(c\. Las empresas dedicadas al cambio de divisas del sector financiero [^\n;]+;)",
        u_65["texto"],
        re.S,
    )
    mb = re.search(
        r"2\. (Superintendencia de Economía Popular y Solidaria):.*?(f\. Las empresas dedicadas al cambio de divisas del sector financiero [^\n;]+;)",
        u_65["texto"],
        re.S,
    )
    if ma and mb:
        ent_a = ma.group(1)
        ent_b = mb.group(1)
        cita_a = ma.group(2)
        cita_b = mb.group(2)
        sec_a = _extraer_sectores(cita_a)
        sec_b = _extraer_sectores(cita_b)

        # Escaneo sobre el ARTÍCULO COMPLETO art-65 buscando cláusula de deslinde/coordinación interna
        coord_en_art65 = bool(
            re.search(
                r"en\s+coordinaci[oó]n\s+con|conjuntamente\s+con|seg[uú]n\s+el\s+sector\s+que\s+corresponda|deslinde\s+de\s+competencias",
                u_65["texto"],
                re.I,
            )
        )
        coord_en_art71 = bool(re.search(r"coordinar\s+y\s+disponer", u_71["texto"], re.I))

        # Z3 verifica: ent_a != ent_b AND existe al menos un sector en la intersección de ambos supervisores
        # AND no existe deslinde/coordinación interna dentro del propio art. 65
        s = z3.Solver()
        sec_sym = z3.String("sector")
        in_a = z3.Or(*[sec_sym == z3.StringVal(x) for x in sec_a]) if sec_a else z3.BoolVal(False)
        in_b = z3.Or(*[sec_sym == z3.StringVal(x) for x in sec_b]) if sec_b else z3.BoolVal(False)
        s.add(
            z3.StringVal(ent_a) != z3.StringVal(ent_b),
            in_a,
            in_b,
            z3.Not(z3.BoolVal(coord_en_art65)),
        )
        if s.check() == z3.sat:
            comunes = [x for x in sec_a if x in sec_b]
            hallazgos.append({
                "id": "CC01",
                "familia": "D_competencia",
                "alcance": "misma_norma",
                "ambito": "financiero_bancario",
                "tipo_prueba": "duplicacion_cobertura_supervision",
                "calificacion": "duplicacion_atribuciones_sin_deslinde_interno",
                "objeto": "supervision_antilavado_empresas_cambio_divisas",
                "entidad_a": ent_a,
                "entidad_b": ent_b,
                "sectores_a": sec_a,
                "sectores_b": sec_b,
                "sectores_comunes": comunes,
                "coordinada_en_articulo": coord_en_art65,
                "coordinacion_general_uafe_art71": coord_en_art71,
                "titulo": "Duplicación textual de supervisión antilavado sobre empresas de cambio de divisas (Ley de Lavado de Activos art. 65.1.c vs. art. 65.2.f)",
                "supuestos_juridicos": [
                    "No se presupone exclusividad institucional absoluta (el art. 65 enumera organismos de supervisión antilavado y su numeral 7 admite otras entidades facultadas; además, la supervisión antilavado es distinta de la prudencial del COMF).",
                    "El art. 71 atribuye a la UAFE la coordinación general y disposición de supervisiones focalizadas, de seguimiento o especiales; sin embargo, dentro del propio art. 65 ambos numerales atribuyen literalmente los tres sectores completos sin deslinde sectorial entre Superintendencia de Bancos y SEPS (a diferencia de la partición de los arts. 62 y 74 del COMF).",
                ],
                "resumen": (
                    f"Dentro del art. 65 de la Ley Orgánica de Prevención del Lavado de Activos, el numeral 1 literal c) asigna el control "
                    f"y supervisión de «las empresas dedicadas al cambio de divisas del sector financiero público, privado y del popular y solidario» "
                    f"a la {ent_a}, mientras el numeral 2 literal f) asigna textualmente los mismos tres sectores ({', '.join(comunes)}) "
                    f"a la {ent_b} sin deslinde interno en el artículo (con coordinación general posterior de la UAFE en el art. 71)."
                ),
                "z3_formula": f"SAT('{ent_a}' != '{ent_b}' ∧ sector ∈ A ∧ sector ∈ B ∧ ¬coord_en_art65) -> comunes={comunes}",
                "z3_resultado": "sat",
                "norma_a": _meta_norma(u_65, cita_a),
                "norma_b": _meta_norma(u_65, cita_b),
                "cita_literal_a_extra": "1. Superintendencia de Bancos:",
                "cita_literal_b_extra": "2. Superintendencia de Economía Popular y Solidaria:",
                "contexto_coordinacion_art71": _meta_norma(
                    u_71,
                    "De acuerdo al enfoque basado en riesgos, la Unidad de Análisis Financiero y Económico debe coordinar y disponer a las entidades supervisoras, realizar supervisiones focalizadas, de seguimiento o especiales a sujetos obligados con la finalidad de realizar o hacer inspecciones eficaces.",
                ),
            })

    return hallazgos


# ============================================================================
# REGISTRO TRANSPARENTE DE CANDIDATOS DESCARTADOS EN AUDITORÍA ESTRICTA (12)
# ============================================================================

EXCLUIDOS_REVISION_ESTRICTA = [
    {"id_previo": "CQ02 (retirado)", "familia": "A", "par": "ley-de-derechos-y-amparo-al-paciente:art-13 vs codigo-organico-integral-penal:art-218", "motivo": "Exclusividad penal del art. 17 COIP y Disposición Derogatoria Vigésimo Sexta del COIP; residuo legislativo no certificable como vigencia penal concurrente."},
    {"id_previo": "CQ03 (retirado)", "familia": "A", "par": "ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-20 vs codigo-organico-integral-penal:art-217-1", "motivo": "Mismo defecto de exclusividad y derogatoria general del COIP (art. 17 y DD 26.ª), más diferencias de sujeto activo y elementos típicos."},
    {"id_previo": "CQ05 (retirado)", "familia": "A", "par": "ley-organica-que-regula-el-apoyo-complementario...:art-9 vs art-16", "motivo": "El art. 16 no fija una duración autónoma de 180 días calendario; se trata de imprecisión terminológica y no de dos vencimientos incompatibles."},
    {"id_previo": "CQ07 (retirado)", "familia": "A", "par": "ley-de-defensa-contra-incendios:art-26.5 vs codigo-organico-integral-penal:art-391.4", "motivo": "Exclusividad penal del art. 17 y DD 26.ª del COIP y ámbito diferenciado entre vehículos de servicio público y automotores en general."},
    {"id_previo": "CD02 (retirado)", "familia": "B", "par": "constitucion:art-66.29.c vs ley-organica-de-la-contraloria-general-del-estado:art-88", "motivo": "Equiparación no demostrada entre coerción administrativa/testifical y privación de libertad por deudas del art. 66.29.c."},
    {"id_previo": "CD03 (retirado)", "familia": "B", "par": "constitucion:art-66.29.c vs codigo-organico-general-de-procesos:art-140", "motivo": "El apremio procesal civil requiere orden judicial previa bajo el régimen de idoneidad/proporcionalidad de los arts. 134–136 COGEP; no equivale automáticamente a prisión por deudas."},
    {"id_previo": "CD05 (retirado)", "familia": "B", "par": "constitucion:art-66.13 vs ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-6", "motivo": "Remite al derogado Código de la Salud y requiere verificación de eficacia material separada; art. 194 LOS no declara exclusividad de requisitos."},
    {"id_previo": "DF01 (retirado)", "familia": "C", "par": "ley-organica-de-salud:art-259 vs ley-organica-de-donacion-y-trasplante:definiciones", "motivo": "Definiciones circunscritas a cada ley y la ley especial reconoce expresamente el autoinjerto, banco autólogo y trasplante del mismo receptor."},
    {"id_previo": "DF02 (retirado)", "familia": "C", "par": "codigo-civil:art-21 vs codigo-de-la-ninez-y-adolescencia:art-4", "motivo": "La inclusividad de «hasta los doce años» es una hipótesis interpretativa discutible (con art. 33 CC) y el CNA es ley especial en su ámbito."},
    {"id_previo": "DF03 (retirado)", "familia": "C", "par": "ley-organica-de-la-primera-infancia:art-6.f vs ley-organica-para-prevenir-y-erradicar-la-malnutricion:art-5", "motivo": "Definiciones circunscritas a sus respectivas leyes y programas distintos (Paquete Integral vs. Paquete Priorizado) sin incompatibilidad normativa demostrada."},
    {"id_previo": "CC01 (retirado)", "familia": "D", "par": "ley-de-hidrocarburos:art-11 vs art-78-innum-3", "motivo": "Sucesión institucional DNH → ARCH en la Disposición Transitoria Tercera de la reforma hidrocarburífera de 2010; referencia orgánica residual."},
    {"id_previo": "CC02 (retirado)", "familia": "D", "par": "ley-de-regimen-tributario-interno:art-107-c vs ley-de-pasantias-en-el-sector-empresarial:art-9", "motivo": "Falta identidad de objeto jurídico: cobro de diferencia tributaria (SRI) frente a multa sancionatoria del triple de la deducción."},
]


def ejecutar_auditoria(root: Path) -> dict:
    huella_normas, huella_articulos, normas_by_slug, art_map, art_idx = _cargar_corpus(root)
    fam_a = auditar_familia_a(art_map, art_idx, normas_by_slug)
    fam_b = auditar_familia_b(art_map, art_idx, normas_by_slug)
    fam_c = auditar_familia_c(art_map, art_idx, normas_by_slug)
    fam_d = auditar_familia_d(art_map, art_idx, normas_by_slug)

    return {
        "huella_corpus": huella_normas,
        "huella_articulos_420": huella_articulos,
        "z3_version": z3.get_version_string(),
        "resumen": {
            "normas_cargadas": len(normas_by_slug),
            "candidatos_evaluados_manual": len(fam_a) + len(fam_b) + len(fam_c) + len(fam_d) + len(EXCLUIDOS_REVISION_ESTRICTA),
            "candidatos_descartados_revision": len(EXCLUIDOS_REVISION_ESTRICTA),
            "familia_a_cuantitativas": len(fam_a),
            "familia_b_deonticas": len(fam_b),
            "familia_c_definiciones": len(fam_c),
            "familia_d_competencia": len(fam_d),
            "total_hallazgos_nuevos": len(fam_a) + len(fam_b) + len(fam_c) + len(fam_d),
        },
        "familia_a_cuantitativas": fam_a,
        "familia_b_deonticas": fam_b,
        "familia_c_definiciones": fam_c,
        "familia_d_competencia": fam_d,
        "excluidos_revision_estricta": EXCLUIDOS_REVISION_ESTRICTA,
    }


def main():
    ap = argparse.ArgumentParser(description="Auditor Z3 de contradicciones cruzadas (Bloque 2 depurado).")
    ap.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta con lean/resultados/z3-contradicciones.json.")
    args = ap.parse_args()

    out_path = ROOT / "lean" / "resultados" / "z3-contradicciones.json"
    data = ejecutar_auditoria(ROOT)
    rendered = json.dumps(data, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        if not out_path.exists():
            sys.exit(f"ERROR: falta {out_path.relative_to(ROOT)}")
        actual = out_path.read_text(encoding="utf-8")
        if actual != rendered:
            sys.exit("ERROR: lean/resultados/z3-contradicciones.json desactualizado respecto a corpus/")
        r = data["resumen"]
        print(
            f"  OK Z3 Contradicciones verificado ({r['normas_cargadas']} normas, huella_arts={data['huella_articulos_420']}): "
            f"A={r['familia_a_cuantitativas']} B={r['familia_b_deonticas']} "
            f"C={r['familia_c_definiciones']} D={r['familia_d_competencia']} "
            f"(total={r['total_hallazgos_nuevos']}, descartados={r['candidatos_descartados_revision']})"
        )
        return

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(rendered, encoding="utf-8")
    r = data["resumen"]
    print(
        f"Z3 Contradicciones generado ({r['normas_cargadas']} normas, huella_arts={data['huella_articulos_420']}, Z3 {data['z3_version']}): "
        f"A={r['familia_a_cuantitativas']} B={r['familia_b_deonticas']} "
        f"C={r['familia_c_definiciones']} D={r['familia_d_competencia']} "
        f"(total={r['total_hallazgos_nuevos']}, descartados={r['candidatos_descartados_revision']}) -> {out_path.relative_to(ROOT)}"
    )


if __name__ == "__main__":
    main()
