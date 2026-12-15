#!/usr/bin/env python3
"""Auditoría Z3 5.5.0 del Bloque 5B (Motor Híbrido Tipado — Reglas Contextuales).

Lee `lean/resultados/fase5b-motor-hibrido.json`, `corpus/normas.jsonl`,
`corpus/articulos/<slug>.jsonl` y los registros históricos cerrados (151 errores previos +
202 descartes históricos: 177 pre-5A + 25 de 5A), ejecuta:
  1. Verificación simbólica Z3 de satisfacibilidad (`SAT`) sobre el 100 % de las bandas
     desbloqueadas en `fase5b-motor-hibrido.json` (garantizando 0 intervalos vacíos/invertidos).
  2. Cacería Z3 de brechas de frontera y contradicciones sobre reglas recién desbloqueadas,
     certificando `HB01` (`codigo-organico-integral-penal:art-279`, discontinuidad aritmética
     literal exacta en `x = 400 SBU` bajo legalidad estricta del art. 13 COIP) con extracción
     100 % en vivo desde texto verbatim (sin literales por defecto), modelo parametrizado no
     tautológico, unicidad y mutaciones ejecutadas directamente sobre el texto.
  3. Verificación simbólica `UNSAT` (extracción en vivo desde texto + mutación adversarial
     directa sobre el texto -> `SAT`) de 10 propiedades limpias sobre escalas y bandas recién
     desbloqueadas en `A1`–`A6`, con clase de garantía, dominio y alcance/exclusiones explícitos.
  4. Documentación conservadora de 10 candidatos descartados (`D5B_01`–`D5B_10`) clasificados
     por `refutacion_estructural`, `deduplicacion_clave_existente` o
     `descarte_prudencial_por_incertidumbre_interpretativa`, con doble modelo Z3 explícito para
     los descartes etarios (`D5B_04`, `D5B_05`, `D5B_08`, `D5B_09`).
  5. Deduplicación certificada contra los 151 errores previos usando las claves reales
     `(norma, articulo_id)` de `clave_a_ids_126` (P0-02) y no-regresión contra los 202
     descartes históricos (`177 + 25`).

Garantías técnicas:
  - 0 `ast.Assert` (inmune a `python3 -O`).
  - Manejo explícito de `z3.unknown` en `check_z3`.
  - Soporte completo de `--verificar` (comparación byte a byte).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re
import sys
import unicodedata

import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
if str(ROOT / "scripts") not in sys.path:
    sys.path.insert(0, str(ROOT / "scripts"))

import auditar_fase5_caceria as af5  # noqa: E402


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR auditoria Z3 Fase 5B: {msg}")


def check_z3(solver, etiqueta: str) -> z3.CheckSatResult:
    """Ejecuta `solver.check()` y falla explícitamente si Z3 retorna `z3.unknown`."""
    res = solver.check()
    if res == z3.unknown:
        reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "desconocida"
        raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")
    return res


def norm_es(s: str) -> str:
    nfd = unicodedata.normalize("NFD", s.lower())
    return "".join(c for c in nfd if unicodedata.category(c) != "Mn")


PALABRAS_NUM_Z3: dict[str, int] = {
    "cero": 0,
    "un": 1,
    "uno": 1,
    "una": 1,
    "dos": 2,
    "tres": 3,
    "cuatro": 4,
    "cinco": 5,
    "seis": 6,
    "siete": 7,
    "ocho": 8,
    "nueve": 9,
    "diez": 10,
    "once": 11,
    "doce": 12,
    "trece": 13,
    "catorce": 14,
    "quince": 15,
    "dieciseis": 16,
    "diecisiete": 17,
    "dieciocho": 18,
    "diecinueve": 19,
    "veinte": 20,
    "veinticuatro": 24,
    "treinta": 30,
    "treinta y seis": 36,
    "cuarenta": 40,
    "cincuenta": 50,
    "sesenta": 60,
    "setenta": 70,
    "ochenta": 80,
    "noventa": 90,
    "cien": 100,
    "ciento": 100,
    "doscientos": 200,
    "doscientas": 200,
    "doscientos ocho": 208,
    "doscientos nueve": 209,
    "trescientos": 300,
    "cuatrocientos": 400,
    "cuatrocientos dieciocho": 418,
    "quinientos": 500,
    "mil": 1000,
    "dos millones": 2000000,
}


def parsear_entero_es(tok: str) -> int:
    t = re.sub(r"\s+", " ", norm_es(tok).strip())
    t = re.sub(r"\(\s*\d[\d.,]*\s*\)$", "", t).strip()
    m_num = re.fullmatch(r"(\d[\d.]*)", t)
    if m_num:
        return int(m_num.group(1).replace(".", ""))
    if t in PALABRAS_NUM_Z3:
        return PALABRAS_NUM_Z3[t]
    raise RuntimeError(f"No se pudo parsear entero en español desde token: {tok!r}")


def parsear_decimal_centavos(tok: str) -> int:
    t = tok.strip().replace(".", "").replace(",", ".")
    parts = t.split(".")
    if len(parts) == 1:
        return int(parts[0]) * 100
    check_req(len(parts) == 2 and len(parts[1]) <= 2, f"Decimal invalido para centavos: {tok!r}")
    return int(parts[0]) * 100 + int(parts[1].ljust(2, "0"))


def calcular_huella_articulos_420(root: pathlib.Path, slugs: list[str]) -> str:
    h = hashlib.sha256()
    for slug in slugs:
        p = root / "corpus" / "articulos" / f"{slug}.jsonl"
        check_req(p.exists(), f"Falta archivo de articulos {p}")
        h.update(slug.encode("utf-8"))
        h.update(b"\0")
        h.update(p.read_bytes())
        h.update(b"\0")
    return h.hexdigest()[:12]


def cargar_unidad_corpus(root: pathlib.Path, slug: str, art_id: str) -> dict:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"No existe {p}")
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        u = json.loads(line)
        if u["id"] == art_id:
            return u
    raise RuntimeError(f"Unidad no encontrada en corpus: {slug}:{art_id}")


def verificar_satisfacibilidad_bandas_desbloqueadas(mh_data: dict) -> dict:
    """Verifica en Z3 5.5.0 que el 100 % de las reglas desbloqueadas tengan dominio
    satisfacible (`SAT` sobre `z3.Real`) y 0 intervalos vacíos o invertidos."""
    total_desb = 0
    verificadas_sat = 0
    vacias = []

    x = z3.Real("x_banda")
    for aid, rs in mh_data["reglas_contextuales_por_area"].items():
        for r in rs:
            if r["estado"] != "desbloqueada":
                continue
            total_desb += 1
            s = z3.Solver()
            s.add(x >= 0)
            for cota in (r["cota_min"], r["cota_max"]):
                if cota is None:
                    continue
                check_req(cota["den"] > 0, f"Denominador <= 0 en {r['id']}")
                q = z3.Q(cota["num"], cota["den"])
                op = cota["op"]
                if op == "lt":
                    s.add(x < q)
                elif op == "le":
                    s.add(x <= q)
                elif op == "eq":
                    s.add(x == q)
                elif op == "ge":
                    s.add(x >= q)
                elif op == "gt":
                    s.add(x > q)
                else:
                    raise RuntimeError(f"Operador desconocido {op} en {r['id']}")
            res = check_z3(s, f"banda:{r['id']}")
            if res == z3.sat:
                verificadas_sat += 1
            else:
                vacias.append(r["id"])

    check_req(
        verificadas_sat == total_desb and len(vacias) == 0,
        f"Bandas vacias detectadas en reglas desbloqueadas: {vacias[:10]}",
    )
    return {
        "total_desbloqueadas_verificadas_z3": total_desb,
        "bandas_satisfacibles_sat": verificadas_sat,
        "bandas_vacias_o_invertidas": 0,
    }


def _op_z3_sbu(x_var, sbu_var, op: str, val_sbu: int):
    lim = val_sbu * sbu_var
    if op == "gt":
        return x_var > lim
    if op == "ge":
        return x_var >= lim
    if op == "lt":
        return x_var < lim
    if op == "le":
        return x_var <= lim
    if op == "eq":
        return x_var == lim
    raise RuntimeError(f"Operador Z3 no soportado: {op}")


def parsear_clausulas_sbu_coip279_desde_texto(txt: str) -> list[dict]:
    """Extrae TODAS las cláusulas de tramos SBU presentes en un texto de `COIP art. 279`
    sin valores numéricos por defecto ni suposiciones fijas de cardinalidad (P1-01).

    Reconoce por oración que mencione `salarios básicos unificados`:
      - Intervalo compuesto: `(igual o )?(superior|mayor) a A y (igual o )?(menor|inferior) a B`
      - Igualdad exacta: `(igual a|equivalente a) A`
      - Techo único: `(hasta|igual o menor a|igual o inferior a|menor a|inferior a) B`
      - Piso único: `(igual o superior a|igual o mayor a|superior a|mayor a) A`
    """
    oraciones = [o.strip() for o in re.split(r"(?<=[.;])\s+", txt.strip()) if o.strip()]
    clausulas: list[dict] = []
    num_pat = r"(?:\d[\d.]*|[a-záéíóúñ]+(?:\s+y\s+[a-záéíóúñ]+)?)"
    re_comp = re.compile(
        rf"\b(igual\s+o\s+superior|igual\s+o\s+mayor|superior|mayor)\s+a\s+({num_pat})\s+y\s+"
        rf"(igual\s+o\s+menor|igual\s+o\s+inferior|menor|inferior)\s+a\s+({num_pat})\s+"
        r"salarios\s+basicos\s+unificados",
    )
    re_eq = re.compile(
        rf"\b(?:igual\s+a|equivalente\s+a|de\s+exactamente)\s+({num_pat})\s+salarios\s+basicos\s+unificados",
    )
    re_techo = re.compile(
        rf"\b(hasta|igual\s+o\s+menor\s+a|igual\s+o\s+inferior\s+a|menor\s+a|inferior\s+a)\s+({num_pat})\s+"
        r"salarios\s+basicos\s+unificados",
    )
    re_piso = re.compile(
        rf"\b(igual\s+o\s+superior\s+a|igual\s+o\s+mayor\s+a|superior\s+a|mayor\s+a)\s+({num_pat})\s+"
        r"salarios\s+basicos\s+unificados",
    )

    for orac in oraciones:
        on = norm_es(orac)
        if "salarios basicos unificados" not in on:
            continue
        mc = re_comp.search(on)
        if mc:
            op_lo = "ge" if "igual" in mc.group(1) else "gt"
            lo = parsear_entero_es(mc.group(2))
            op_hi = "le" if "igual" in mc.group(3) else "lt"
            hi = parsear_entero_es(mc.group(4))
            clausulas.append({"tipo": "banda", "op_lo": op_lo, "lo": lo, "op_hi": op_hi, "hi": hi, "oracion": orac})
            continue
        meq = re_eq.search(on)
        if meq:
            v = parsear_entero_es(meq.group(1))
            clausulas.append({"tipo": "igualdad", "op_lo": "eq", "lo": v, "op_hi": "eq", "hi": v, "oracion": orac})
            continue
        mt = re_techo.search(on)
        if mt:
            kw = mt.group(1)
            op_hi = "le" if ("hasta" in kw or "igual" in kw) else "lt"
            hi = parsear_entero_es(mt.group(2))
            clausulas.append({"tipo": "techo", "op_lo": "gt", "lo": 0, "op_hi": op_hi, "hi": hi, "oracion": orac})
            continue
        mp = re_piso.search(on)
        if mp:
            op_lo = "ge" if "igual" in mp.group(1) else "gt"
            lo = parsear_entero_es(mp.group(2))
            clausulas.append({"tipo": "piso", "op_lo": op_lo, "lo": lo, "op_hi": None, "hi": None, "oracion": orac})
            continue
        raise RuntimeError(f"Cláusula SBU no reconocida en COIP art. 279: {orac!r}")

    check_req(len(clausulas) >= 3, f"Se esperaban >= 3 cláusulas SBU en COIP art-279, encontradas {len(clausulas)}")
    return clausulas


def _formula_cobertura_clausulas_sbu(x_var, sbu_var, clausulas: list[dict]):
    disy = []
    for c in clausulas:
        conds = []
        if c["op_lo"] is not None:
            conds.append(_op_z3_sbu(x_var, sbu_var, c["op_lo"], c["lo"]))
        if c["op_hi"] is not None:
            conds.append(_op_z3_sbu(x_var, sbu_var, c["op_hi"], c["hi"]))
        disy.append(z3.And(*conds) if len(conds) > 1 else conds[0])
    return z3.Or(*disy)


def evaluar_hb01_coip279_en_vivo(u279: dict, u13: dict) -> dict:
    """Evalúa 100 % en vivo en Z3 5.5.0 la discontinuidad aritmética literal de `COIP art. 279`
    sin parámetros numéricos por defecto (P1-01).

    Extrae TODAS las cláusulas SBU directamente desde `u279["texto"]` (de modo que agregar una
    4.ª cláusula o modificar cualquier operador en el texto cambia inmediatamente el modelo Z3),
    y ejecuta las mutaciones saneada y contramutación editando directamente el texto fuente y
    re-parseándolo por el mismo analizador en vivo.
    """
    check_req(u279["estado"] == "vigente", f"COIP art-279 no vigente: {u279['estado']}")
    check_req(u13["estado"] == "vigente", f"COIP art-13 no vigente: {u13['estado']}")
    txt279 = u279["texto"]
    txt13 = u13["texto"]

    cita_art13 = (
        "Queda prohibida la utilización de la analogía para crear infracciones penales, "
        "ampliar los límites de los presupuestos legales que permiten la aplicación de una "
        "sanción o medida cautelar o para establecer excepciones o restricciones de derechos."
    )
    check_req(cita_art13 in txt13, "Cita prohibicion de analogia ausente verbatim en COIP art-13")

    clausulas = parsear_clausulas_sbu_coip279_desde_texto(txt279)
    pisos = [c for c in clausulas if c["tipo"] == "piso"]
    bandas = [c for c in clausulas if c["tipo"] == "banda"]
    techos = [c for c in clausulas if c["tipo"] == "techo"]
    check_req(len(pisos) >= 1 and len(bandas) >= 1 and len(techos) >= 1, "Faltan tramos base en COIP art-279")

    x = z3.Real("incremento_usd")
    sbu = z3.Real("sbu_usd")
    cubierto_base = _formula_cobertura_clausulas_sbu(x, sbu, clausulas)

    # 1. Base: existencia de hueco aritmético literal en (0, +∞)
    s_base = z3.Solver()
    s_base.add(sbu > 0, x > 0, z3.Not(cubierto_base))
    res_base = check_z3(s_base, "HB01:base_hueco")
    check_req(res_base == z3.sat, "HB01 base debia ser SAT (discontinuidad en frontera SBU)")

    # Testigo concreto con SBU = 460 USD derivado del modelo Z3 en vivo
    s_wit = z3.Solver()
    s_wit.add(sbu == 460, x > 0, z3.Not(cubierto_base))
    res_wit = check_z3(s_wit, "HB01:testigo_sbu460")
    check_req(res_wit == z3.sat, "HB01 testigo SBU=460 debia ser SAT")
    m_wit = s_wit.model()
    x_val = int(m_wit[x].as_long())
    check_req(x_val % 460 == 0, f"Testigo USD no es múltiplo exacto de 460: {x_val}")
    testigo_sbu = x_val // 460

    # 2. Unicidad simbólica del punto hueco descubierto (x == testigo_sbu * sbu)
    s_uniq = z3.Solver()
    s_uniq.add(sbu > 0, x > 0, z3.Not(cubierto_base), x != testigo_sbu * sbu)
    res_uniq = check_z3(s_uniq, "HB01:unicidad_hueco")
    check_req(res_uniq == z3.unsat, "HB01 unicidad del punto hueco debia ser UNSAT")

    # 3. Mutación saneada REAL sobre el texto (reemplaza "menor a cuatrocientos" -> "igual o menor a cuatrocientos")
    check_req("menor a cuatrocientos" in txt279, "No se encontró 'menor a cuatrocientos' para mutación saneada")
    txt_saneado = txt279.replace("menor a cuatrocientos", "igual o menor a cuatrocientos", 1)
    clausulas_san = parsear_clausulas_sbu_coip279_desde_texto(txt_saneado)
    s_san = z3.Solver()
    s_san.add(sbu > 0, x > 0, z3.Not(_formula_cobertura_clausulas_sbu(x, sbu, clausulas_san)))
    res_san = check_z3(s_san, "HB01:mutacion_saneada_texto")
    check_req(res_san == z3.unsat, "HB01 mutación saneada sobre texto debia ser UNSAT")

    # 4. Contramutación REAL sobre el texto ("hasta doscientos" -> "menor a doscientos" abre segundo hueco en 200 SBU)
    check_req("hasta doscientos" in txt279, "No se encontró 'hasta doscientos' para contramutación")
    txt_contra = txt279.replace("hasta doscientos", "menor a doscientos", 1)
    clausulas_con = parsear_clausulas_sbu_coip279_desde_texto(txt_contra)
    s_con = z3.Solver()
    s_con.add(sbu > 0, x == techos[0]["hi"] * sbu, z3.Not(_formula_cobertura_clausulas_sbu(x, sbu, clausulas_con)))
    res_con = check_z3(s_con, "HB01:contramutacion_texto_200")
    check_req(res_con == z3.sat, "HB01 contramutación sobre texto debia ser SAT")

    c_t3 = pisos[0]
    c_t2 = bandas[0]
    c_t1 = techos[0]

    return {
        "id": "HB01",
        "frente": "F5B_MOTOR_HIBRIDO_Z3",
        "norma": "codigo-organico-integral-penal",
        "articulo_id": "art-279",
        "estado_articulo": u279["estado"],
        "tipo_defecto": "discontinuidad_aritmetica_penal_en_frontera_estricta",
        "severidad": "ALTA",
        "resumen": (
            "En el delito de enriquecimiento ilícito (COIP art. 279), los tres tramos cuantitativos "
            f"literales cubren respectivamente incremento 0 < x ≤ {c_t1['hi']} SBU (3–5 años), "
            f"{c_t2['lo']} < x < {c_t2['hi']} SBU (5–7 años) y x > {c_t3['lo']} SBU (7–10 años), "
            f"dejando una discontinuidad aritmética literal exacta en x = {testigo_sbu} SBU "
            f"(p. ej. USD {x_val:,} con SBU = USD 460) que entra en tensión directa con la "
            "prohibición de analogía del art. 13 COIP."
        ).replace(",", "."),
        "alcance_juridico": (
            "Lean 4 y Z3 demuestran de manera irrefutable la discontinuidad aritmética literal en el "
            "punto exacto x = 400 SBU y constatan verbatim la vigencia de la prohibición de analogía "
            "del art. 13 COIP. Esto acredita un defecto real de técnica legislativa penal en el tipo "
            "graduado; el modelo formal no excluye que en sede judicial un tribunal invoque una "
            "interpretación sistemática o in dubio pro reo (p. ej. subsunción en el tramo menos gravoso)."
        ),
        "reglas_hibridas_desbloqueadas": [
            "codigo-organico-integral-penal:art-279:001",
            "codigo-organico-integral-penal:art-279:002",
            "codigo-organico-integral-penal:art-279:003",
            "codigo-organico-integral-penal:art-279:004",
            "codigo-organico-integral-penal:art-279:005",
            "codigo-organico-integral-penal:art-279:006",
        ],
        "citas_literales": {
            "tramo_3": c_t3["oracion"],
            "tramo_2": c_t2["oracion"],
            "tramo_1": c_t1["oracion"],
            "legalidad_art13": cita_art13,
        },
        "z3": {
            "clausulas_sbu_detectadas": len(clausulas),
            "parametros_extraidos_en_vivo": {
                "techo_t1_sbu": c_t1["hi"],
                "op_techo_t1": c_t1["op_hi"],
                "piso_t2_sbu": c_t2["lo"],
                "op_piso_t2": c_t2["op_lo"],
                "techo_t2_sbu": c_t2["hi"],
                "op_techo_t2": c_t2["op_hi"],
                "piso_t3_sbu": c_t3["lo"],
                "op_piso_t3": c_t3["op_lo"],
            },
            "base_hueco": "SAT",
            "testigo_sbu": testigo_sbu,
            "testigo_usd_sbu460": x_val,
            "unicidad_hueco_400_sbu": "UNSAT",
            "mutacion_saneada": "UNSAT",
            "contramutacion_segundo_hueco_200": "SAT",
        },
    }


def _eval_op_z3_real(v, op: str, lim):
    if op == "lt":
        return v < lim
    if op == "le":
        return v <= lim
    if op == "gt":
        return v > lim
    if op == "ge":
        return v >= lim
    raise RuntimeError(f"Operador desconocido: {op}")


def verificar_lp5b_02_coip317_en_vivo(u317: dict) -> dict:
    """Extrae en vivo los umbrales SBU de `COIP art. 317` (lavado de activos) directamente desde
    el texto verbatim, verifica la partición exhaustiva en 100 SBU (`UNSAT`) y valida la mutación
    adversarial directa sobre el texto (`igual o superior a cien` -> `superior a cien` => `SAT`)."""
    check_req(u317["estado"] == "vigente", f"LP5B_02: COIP art-317 no vigente: {u317['estado']}")
    txt = u317["texto"]

    def parsear_y_resolver(t: str, etiqueta: str) -> tuple[z3.CheckSatResult, list[str], dict]:
        tn = norm_es(t)
        m1 = re.search(r"\b(igual\s+o\s+inferior|inferior)\s+a\s+([a-z0-9]+)\s+salarios\s+basicos\s+unificados", tn)
        m2 = re.search(r"\b(igual\s+o\s+superior|superior)\s+a\s+([a-z0-9]+)\s+salarios\s+basicos\s+unificados", tn)
        m3 = re.search(r"\bsupere\s+los\s+([a-z0-9]+)\s+salarios\s+basicos\s+unificados", tn)
        check_req(m1 is not None and m2 is not None, f"LP5B_02 ({etiqueta}): faltan cláusulas SBU en texto")
        op1 = "le" if "igual" in m1.group(1) else "lt"
        v1 = parsear_entero_es(m1.group(2))
        op2 = "ge" if "igual" in m2.group(1) else "gt"
        v2 = parsear_entero_es(m2.group(2))
        v3 = parsear_entero_es(m3.group(1)) if m3 else None

        x = z3.Real("x_317")
        sbu = z3.Real("sbu_317")
        c1 = _eval_op_z3_real(x, op1, v1 * sbu)
        c2 = _eval_op_z3_real(x, op2, v2 * sbu)
        s = z3.Solver()
        s.add(sbu > 0, x > 0, z3.Or(z3.Not(z3.Or(c1, c2)), z3.And(c1, c2)))
        res = check_z3(s, f"LP5B_02:{etiqueta}")
        anclas = [
            "inferior a cien salarios básicos unificados del trabajador en general.",
            "igual o superior a cien salarios básicos unificados del trabajador en general.",
        ]
        return res, anclas, {"op1": op1, "v1": v1, "op2": op2, "v2": v2, "v3_agravado": v3}

    rb, anclas, params = parsear_y_resolver(txt, "base")
    check_req(rb == z3.unsat, f"LP5B_02 base debia ser UNSAT, dio {rb}")
    for a in anclas:
        check_req(a in txt, f"LP5B_02 ancla ausente: {a}")

    check_req("igual o superior a cien" in txt, "LP5B_02: falta frase para mutación adversarial")
    txt_adv = txt.replace("igual o superior a cien", "superior a cien", 1)
    ra, _, _ = parsear_y_resolver(txt_adv, "adv_texto")
    check_req(ra == z3.sat, f"LP5B_02 mutación adversarial en texto debia ser SAT, dio {ra}")

    return {
        "id": "LP5B_02",
        "norma": "codigo-organico-integral-penal",
        "articulo_id": "art-317",
        "clase_garantia": "particion_exhaustiva_disjunta",
        "dominio": "Real (monto > 0, SBU > 0)",
        "ancla_literal": anclas[0],
        "anclas_completas": anclas,
        "parametros_extraidos_en_vivo": params,
        "propiedad": (
            f"Partición exhaustiva y disjunta en {params['v1']} SBU ({params['op1']} {params['v1']} vs "
            f"{params['op2']} {params['v2']} SBU) en lavado de activos sin hueco ni solape en la frontera base."
        ),
        "alcance_y_exclusiones": (
            f"Verifica cobertura y disjunción en la frontera base de {params['v1']} SBU; el tercer nivel "
            f"agravado (> {params['v3_agravado']} SBU) se superpone por especialidad sobre el segundo tramo."
        ),
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    }


def verificar_propiedades_limpias_z3(root: pathlib.Path) -> list[dict]:
    """Verifica 10 propiedades limpias simbólicas (`UNSAT` en base, `SAT` bajo mutación adversarial
    directa sobre el texto fuente re-parseado en vivo) sobre escalas y bandas recién desbloqueadas
    en las 6 áreas A1–A6 (P1-02 y P2-04)."""
    limpias: list[dict] = []

    # LP5B_01: COMF Libro II art. 208 — escala entera 3 tramos SBU [6,12], [13,208], [209,418]
    u208 = cargar_unidad_corpus(root, "codigo-organico-monetario-y-financiero", "libro-ii-ley-de-mercado-de-valores-codif--art-208")
    check_req(u208["estado"] == "vigente", "LP5B_01 no vigente")

    def eval_lp01(t: str, tag: str) -> tuple[z3.CheckSatResult, list[tuple[int, int]], list[str]]:
        pats = re.findall(
            r"Multa\s+de\s+([a-z0-9áéíóúñ ]+?)\s+(?:a|hasta)\s+([a-z0-9áéíóúñ ]+?)\s+salarios\s+b[aá]sicos\s+unificados\.",
            t,
            flags=re.IGNORECASE,
        )
        check_req(len(pats) == 3, f"LP5B_01 ({tag}): se esperaban 3 tramos de multa SBU, encontrados {len(pats)}")
        bandas = [(parsear_entero_es(a), parsear_entero_es(b)) for a, b in pats]
        n = z3.Int("sbu_208")
        ts = [z3.And(n >= lo, n <= hi) for lo, hi in bandas]
        lo_min = min(lo for lo, _ in bandas)
        hi_max = max(hi for _, hi in bandas)
        s = z3.Solver()
        s.add(
            n >= lo_min,
            n <= hi_max,
            z3.Or(
                z3.Not(z3.Or(*ts)),
                z3.And(ts[0], ts[1]),
                z3.And(ts[1], ts[2]),
                z3.And(ts[0], ts[2]),
            ),
        )
        anclas = [m.group(0) for m in re.finditer(r"Multa\s+de\s+[^.]+\s+salarios\s+b[aá]sicos\s+unificados\.", t)]
        return check_z3(s, f"LP5B_01:{tag}"), bandas, anclas

    r1_b, b1, a1 = eval_lp01(u208["texto"], "base")
    check_req(r1_b == z3.unsat, f"LP5B_01 base debia ser UNSAT, dio {r1_b}")
    check_req("Multa de trece a doscientos ocho" in u208["texto"], "LP5B_01 texto mutacion ausente")
    r1_a, _, _ = eval_lp01(u208["texto"].replace("Multa de trece", "Multa de catorce", 1), "adv")
    check_req(r1_a == z3.sat, f"LP5B_01 adv debia ser SAT, dio {r1_a}")
    limpias.append({
        "id": "LP5B_01",
        "norma": "codigo-organico-monetario-y-financiero",
        "articulo_id": "libro-ii-ley-de-mercado-de-valores-codif--art-208",
        "clase_garantia": "particion_entera_tramos",
        "dominio": "Int (SBU enteros en [6, 418])",
        "ancla_literal": a1[0],
        "anclas_completas": a1,
        "parametros_extraidos_en_vivo": {"tramos": b1},
        "propiedad": f"Escala entera de multas SBU {b1}: cobertura exacta sobre enteros sin huecos ni solapes.",
        "alcance_y_exclusiones": "Dominio entero discreto de SBU (`z3.Int`); montos fraccionarios entre 12 y 13 o entre 208 y 209 SBU quedan fuera del dominio entero discreto.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_02: COIP art. 317 (función exportada para test unitario P1-02)
    u317 = cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-317")
    limpias.append(verificar_lp5b_02_coip317_en_vivo(u317))

    # LP5B_03: COA art. 276 — capital <= 100 SBU vs > 100 SBU
    u276 = cargar_unidad_corpus(root, "codigo-organico-administrativo", "art-276")
    check_req(u276["estado"] == "vigente", "LP5B_03 no vigente")

    def eval_lp03(t: str, tag: str) -> tuple[z3.CheckSatResult, dict, list[str]]:
        tn = norm_es(t)
        m_hi = re.search(r"capital\s+(igual\s+o\s+superior|superior)\s+a\s+([a-z0-9]+)\s+salarios\s+basicos\s+unificados", tn)
        m_lo = re.search(r"capital\s+(igual\s+o\s+menor|menor)\s+a\s+([a-z0-9]+)\s+salarios\s+basicos\s+unificados", tn)
        check_req(m_hi is not None and m_lo is not None, f"LP5B_03 ({tag}): faltan cláusulas de capital SBU")
        op_hi = "ge" if "igual" in m_hi.group(1) else "gt"
        v_hi = parsear_entero_es(m_hi.group(2))
        op_lo = "le" if "igual" in m_lo.group(1) else "lt"
        v_lo = parsear_entero_es(m_lo.group(2))
        x = z3.Real("x_276")
        sbu = z3.Real("sbu_276")
        c_lo = _eval_op_z3_real(x, op_lo, v_lo * sbu)
        c_hi = _eval_op_z3_real(x, op_hi, v_hi * sbu)
        s = z3.Solver()
        s.add(sbu > 0, x > 0, z3.Or(z3.Not(z3.Or(c_lo, c_hi)), z3.And(c_lo, c_hi)))
        anclas = [
            "capital superior a cien salarios básicos unificados del trabajador en general",
            "capital igual o menor a cien salarios básicos unificados del trabajador en general",
        ]
        return check_z3(s, f"LP5B_03:{tag}"), {"op_lo": op_lo, "v_lo": v_lo, "op_hi": op_hi, "v_hi": v_hi}, anclas

    r3_b, p3, a3 = eval_lp03(u276["texto"], "base")
    check_req(r3_b == z3.unsat, f"LP5B_03 base debia ser UNSAT, dio {r3_b}")
    for a in a3:
        check_req(a in u276["texto"], f"LP5B_03 ancla ausente: {a}")
    r3_a, _, _ = eval_lp03(u276["texto"].replace("capital igual o menor a cien", "capital menor a cien"), "adv")
    check_req(r3_a == z3.sat, f"LP5B_03 adv debia ser SAT, dio {r3_a}")
    limpias.append({
        "id": "LP5B_03",
        "norma": "codigo-organico-administrativo",
        "articulo_id": "art-276",
        "clase_garantia": "particion_exhaustiva_disjunta",
        "dominio": "Real (capital > 0, SBU > 0)",
        "ancla_literal": a3[1],
        "anclas_completas": a3,
        "parametros_extraidos_en_vivo": p3,
        "propiedad": f"Partición exhaustiva y disjunta de capital en {p3['v_lo']} SBU ({p3['op_lo']} vs {p3['op_hi']}) en restricciones de facilidades de pago.",
        "alcance_y_exclusiones": "Cubre únicamente la partición cuantitativa del capital en numerales 1 y 2; la idoneidad de garantía/garante es cualitativa.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_04: Áreas Protegidas DT Primera — deuda CFN < 2M USD vs >= 2M USD
    uap = cargar_unidad_corpus(root, "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas", "disposicion-transitoria-primera")
    check_req(uap["estado"] == "vigente", "LP5B_04 no vigente")

    def eval_lp04(t: str, tag: str) -> tuple[z3.CheckSatResult, dict, list[str]]:
        tn = norm_es(t)
        m_lo = re.search(r"plazo\s+no\s+mayor\s+a\s+(\d+)\s+meses\s+para\s+deudas\s+(iguales\s+o\s+inferiores|inferiores)\s+a\s+(dos\s+millones)\s+de\s+dolares", tn)
        m_hi = re.search(r"no\s+mayor\s+a\s+(\d+)\s+meses\s+para\s+deudas\s+(iguales\s+o\s+superiores|superiores)\s+a\s+(dos\s+millones)\s+de\s+dolares", tn)
        check_req(m_lo is not None and m_hi is not None, f"LP5B_04 ({tag}): faltan cláusulas CFN")
        op_lo = "le" if "iguales" in m_lo.group(2) else "lt"
        v_lo = parsear_entero_es(m_lo.group(3))
        op_hi = "ge" if "iguales" in m_hi.group(2) else "gt"
        v_hi = parsear_entero_es(m_hi.group(3))
        d = z3.Real("deuda_cfn")
        c_lo = _eval_op_z3_real(d, op_lo, v_lo)
        c_hi = _eval_op_z3_real(d, op_hi, v_hi)
        s = z3.Solver()
        s.add(d > 0, z3.Or(z3.Not(z3.Or(c_lo, c_hi)), z3.And(c_lo, c_hi)))
        anclas = [
            "plazo no mayor a 24 meses para deudas inferiores a dos millones de dólares de los Estados Unidos de América",
            "no mayor a 36 meses para deudas iguales o superiores a dos millones de dólares de los Estados Unidos de América",
        ]
        return check_z3(s, f"LP5B_04:{tag}"), {"plazo_lo": int(m_lo.group(1)), "op_lo": op_lo, "v_lo": v_lo, "plazo_hi": int(m_hi.group(1)), "op_hi": op_hi, "v_hi": v_hi}, anclas

    r4_b, p4, a4 = eval_lp04(uap["texto"], "base")
    check_req(r4_b == z3.unsat, f"LP5B_04 base debia ser UNSAT, dio {r4_b}")
    for a in a4:
        check_req(a in uap["texto"], f"LP5B_04 ancla ausente: {a}")
    r4_a, _, _ = eval_lp04(uap["texto"].replace("iguales o superiores a dos millones", "superiores a dos millones", 1), "adv")
    check_req(r4_a == z3.sat, f"LP5B_04 adv debia ser SAT, dio {r4_a}")
    limpias.append({
        "id": "LP5B_04",
        "norma": "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas",
        "articulo_id": "disposicion-transitoria-primera",
        "clase_garantia": "particion_exhaustiva_disjunta",
        "dominio": "Real (deuda > 0 USD)",
        "ancla_literal": a4[1],
        "anclas_completas": a4,
        "parametros_extraidos_en_vivo": p4,
        "propiedad": f"Partición exacta en USD {p4['v_lo']:,} (< 2M plazo {p4['plazo_lo']}m vs ≥ 2M plazo {p4['plazo_hi']}m) sin hueco ni solape.".replace(",", "."),
        "alcance_y_exclusiones": "Verifica la partición del saldo de capital pendiente; las condiciones financieras operativas del convenio dependen de CFN B.P.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_05: COPCI DT Décima Novena — distribución porcentual 10 % + 90 % = 100 %
    ud19 = cargar_unidad_corpus(root, "codigo-organico-de-la-produccion-comercio-e-inversiones", "disposicion-transitoria-decima-novena")
    check_req(ud19["estado"] == "vigente", "LP5B_05 no vigente")

    def eval_lp05(t: str, tag: str) -> tuple[z3.CheckSatResult, tuple[int, int], list[str]]:
        m1 = re.search(r"El\s+(\d+)%\s+de\s+dichos\s+recursos", t)
        m2 = re.search(r"El\s+otro\s+(\d+)%\s+de\s+aquellos\s+recursos", t)
        check_req(m1 is not None and m2 is not None, f"LP5B_05 ({tag}): faltan porcentajes 10%/90%")
        v1, v2 = int(m1.group(1)), int(m2.group(1))
        p1, p2 = z3.Ints("p_comision p_autoridad")
        s = z3.Solver()
        s.add(p1 == v1, p2 == v2, p1 + p2 != 100)
        anclas = [
            "El 10% de dichos recursos serán entregados a la Comisión Especial Interinstitucional del Puerto de Manta",
            "El otro 90% de aquellos recursos serán entregados a la Autoridad Portuaria de Manta",
        ]
        return check_z3(s, f"LP5B_05:{tag}"), (v1, v2), anclas

    r5_b, p5, a5 = eval_lp05(ud19["texto"], "base")
    check_req(r5_b == z3.unsat, f"LP5B_05 base debia ser UNSAT, dio {r5_b}")
    for a in a5:
        check_req(a in ud19["texto"], f"LP5B_05 ancla ausente: {a}")
    r5_a, _, _ = eval_lp05(ud19["texto"].replace("El otro 90%", "El otro 85%", 1), "adv")
    check_req(r5_a == z3.sat, f"LP5B_05 adv debia ser SAT, dio {r5_a}")
    limpias.append({
        "id": "LP5B_05",
        "norma": "codigo-organico-de-la-produccion-comercio-e-inversiones",
        "articulo_id": "disposicion-transitoria-decima-novena",
        "clase_garantia": "suma_porcentual_exacta",
        "dominio": "Int (porcentajes enteros)",
        "ancla_literal": a5[0],
        "anclas_completas": a5,
        "parametros_extraidos_en_vivo": {"tramo_1_pct": p5[0], "tramo_2_pct": p5[1]},
        "propiedad": f"Distribución porcentual exacta {p5[0]} % + {p5[1]} % = 100 % sin déficit ni excedente.",
        "alcance_y_exclusiones": "Verifica únicamente conservación aritmética de la asignación porcentual de recursos generados hasta la entrada en vigencia del COPCI.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_06: LRTI art. 111 — banda sancionatoria [23,68; 473,68] USD
    u111 = cargar_unidad_corpus(root, "ley-de-regimen-tributario-interno", "art-111")
    check_req(u111["estado"] == "vigente", "LP5B_06 no vigente")

    def eval_lp06(t: str, tag: str) -> tuple[z3.CheckSatResult, tuple[int, int], list[str]]:
        m = re.search(r"sancionada\s+con\s+multa\s+de\s+(\d+,\d+)\s+USD\s+a\s+(\d+,\d+)\s+USD", t)
        check_req(m is not None, f"LP5B_06 ({tag}): falta banda USD")
        lo, hi = parsear_decimal_centavos(m.group(1)), parsear_decimal_centavos(m.group(2))
        a, b = z3.Ints("lo6 hi6")
        s = z3.Solver()
        s.add(a == lo, b == hi, a > b)
        return check_z3(s, f"LP5B_06:{tag}"), (lo, hi), [m.group(0)]

    r6_b, p6, a6 = eval_lp06(u111["texto"], "base")
    check_req(r6_b == z3.unsat, f"LP5B_06 base debia ser UNSAT, dio {r6_b}")
    r6_a, _, _ = eval_lp06(u111["texto"].replace("sancionada con multa de 23,68 USD", "sancionada con multa de 500,00 USD", 1), "adv")
    check_req(r6_a == z3.sat, f"LP5B_06 adv debia ser SAT, dio {r6_a}")
    limpias.append({
        "id": "LP5B_06",
        "norma": "ley-de-regimen-tributario-interno",
        "articulo_id": "art-111",
        "clase_garantia": "no_vaciedad_banda_unica",
        "dominio": "Int (centavos USD)",
        "ancla_literal": a6[0],
        "anclas_completas": a6,
        "parametros_extraidos_en_vivo": {"min_centavos_usd": p6[0], "max_centavos_usd": p6[1]},
        "propiedad": f"Banda de multa en dólares exactos [USD {p6[0]/100:.2f}; USD {p6[1]/100:.2f}] no vacía (min ≤ max).",
        "alcance_y_exclusiones": "Garantiza solo orden no invertido de la banda sancionatoria base; la duplicación por reincidencia se aplica multiplicativamente sobre el rango.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_07: Código del Trabajo art. 42 — multa diaria [4; 20] USD
    uct42 = cargar_unidad_corpus(root, "codigo-del-trabajo", "art-42")
    check_req(uct42["estado"] == "vigente", "LP5B_07 no vigente")

    def eval_lp07(t: str, tag: str) -> tuple[z3.CheckSatResult, tuple[int, int], list[str]]:
        m = re.search(r"sancionados\s+con\s+multa\s+de\s+(\d+)\s+a\s+(\d+)\s+d[oó]lares\s+de\s+los\s+Estados\s+Unidos\s+de\s+Am[eé]rica\s+diarios", t)
        check_req(m is not None, f"LP5B_07 ({tag}): falta banda multa diaria")
        lo, hi = int(m.group(1)) * 100, int(m.group(2)) * 100
        a, b = z3.Ints("lo7 hi7")
        s = z3.Solver()
        s.add(a == lo, b == hi, a > b)
        return check_z3(s, f"LP5B_07:{tag}"), (lo, hi), [m.group(0)]

    r7_b, p7, a7 = eval_lp07(uct42["texto"], "base")
    check_req(r7_b == z3.unsat, f"LP5B_07 base debia ser UNSAT, dio {r7_b}")
    r7_a, _, _ = eval_lp07(uct42["texto"].replace("multa de 4 a 20", "multa de 25 a 20", 1), "adv")
    check_req(r7_a == z3.sat, f"LP5B_07 adv debia ser SAT, dio {r7_a}")
    limpias.append({
        "id": "LP5B_07",
        "norma": "codigo-del-trabajo",
        "articulo_id": "art-42",
        "clase_garantia": "no_vaciedad_banda_unica",
        "dominio": "Int (centavos USD diarios)",
        "ancla_literal": a7[0],
        "anclas_completas": a7,
        "parametros_extraidos_en_vivo": {"min_centavos_usd": p7[0], "max_centavos_usd": p7[1]},
        "propiedad": f"Banda sancionatoria diaria [USD {p7[0]//100}; USD {p7[1]//100}] consistente y no vacía.",
        "alcance_y_exclusiones": "Garantiza únicamente no-vaciedad del intervalo diario [4, 20] USD; la graduación interna atiende a capacidad económica y número de trabajadores.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_08: Código del Trabajo art. 43 — prisión [30; 90] días
    uct43 = cargar_unidad_corpus(root, "codigo-del-trabajo", "art-43")
    check_req(uct43["estado"] == "vigente", "LP5B_08 no vigente")

    def eval_lp08(t: str, tag: str) -> tuple[z3.CheckSatResult, tuple[int, int], list[str]]:
        m = re.search(r"sancionados\s+con\s+prisi[oó]n\s+de\s+([a-z0-9]+)\s+a\s+([a-z0-9]+)\s+d[ií]as", t, flags=re.IGNORECASE)
        check_req(m is not None, f"LP5B_08 ({tag}): falta banda días prisión")
        lo, hi = parsear_entero_es(m.group(1)), parsear_entero_es(m.group(2))
        a, b = z3.Ints("lo8 hi8")
        s = z3.Solver()
        s.add(a == lo, b == hi, a > b)
        return check_z3(s, f"LP5B_08:{tag}"), (lo, hi), [m.group(0)]

    r8_b, p8, a8 = eval_lp08(uct43["texto"], "base")
    check_req(r8_b == z3.unsat, f"LP5B_08 base debia ser UNSAT, dio {r8_b}")
    r8_a, _, _ = eval_lp08(uct43["texto"].replace("prisión de treinta a noventa días", "prisión de cien a noventa días", 1), "adv")
    check_req(r8_a == z3.sat, f"LP5B_08 adv debia ser SAT, dio {r8_a}")
    limpias.append({
        "id": "LP5B_08",
        "norma": "codigo-del-trabajo",
        "articulo_id": "art-43",
        "clase_garantia": "no_vaciedad_banda_unica",
        "dominio": "Int (días)",
        "ancla_literal": a8[0],
        "anclas_completas": a8,
        "parametros_extraidos_en_vivo": {"min_dias": p8[0], "max_dias": p8[1]},
        "propiedad": f"Banda temporal [{p8[0]}; {p8[1]}] días consistente y no vacía.",
        "alcance_y_exclusiones": "Garantiza únicamente no-vaciedad de la banda de días; no prejuzga la pena alternativa de multa remitida a la Ley de Servicio Militar.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_09: Ley de Derechos y Amparo al Paciente art. 13 — prisión [12; 18] meses
    upac = cargar_unidad_corpus(root, "ley-de-derechos-y-amparo-al-paciente", "art-13")
    check_req(upac["estado"] == "vigente", "LP5B_09 no vigente")

    def eval_lp09(t: str, tag: str) -> tuple[z3.CheckSatResult, tuple[int, int], list[str]]:
        m = re.search(r"sancionados\s+con\s+prisi[oó]n\s+de\s+(\d+)\s+a\s+(\d+)\s+meses", t, flags=re.IGNORECASE)
        check_req(m is not None, f"LP5B_09 ({tag}): falta banda meses prisión")
        lo, hi = int(m.group(1)), int(m.group(2))
        a, b = z3.Ints("lo9 hi9")
        s = z3.Solver()
        s.add(a == lo, b == hi, a > b)
        return check_z3(s, f"LP5B_09:{tag}"), (lo, hi), [m.group(0)]

    r9_b, p9, a9 = eval_lp09(upac["texto"], "base")
    check_req(r9_b == z3.unsat, f"LP5B_09 base debia ser UNSAT, dio {r9_b}")
    r9_a, _, _ = eval_lp09(upac["texto"].replace("prisión de 12 a 18 meses", "prisión de 24 a 18 meses", 1), "adv")
    check_req(r9_a == z3.sat, f"LP5B_09 adv debia ser SAT, dio {r9_a}")
    limpias.append({
        "id": "LP5B_09",
        "norma": "ley-de-derechos-y-amparo-al-paciente",
        "articulo_id": "art-13",
        "clase_garantia": "no_vaciedad_banda_unica",
        "dominio": "Int (meses)",
        "ancla_literal": a9[0],
        "anclas_completas": a9,
        "parametros_extraidos_en_vivo": {"min_meses": p9[0], "max_meses": p9[1]},
        "propiedad": f"Banda de prisión [{p9[0]}; {p9[1]}] meses consistente y no vacía.",
        "alcance_y_exclusiones": "Verifica únicamente la banda base por negativa en emergencia; la agravante por fallecimiento (4 a 6 años) es un supuesto separado.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    # LP5B_10: COPCI arts. 50-26 y 50-27 — continuidad de bandas [10, 50] y [50, 200] SBU (AMBOS artículos cargados y parseados)
    u5026 = cargar_unidad_corpus(root, "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-50-26")
    u5027 = cargar_unidad_corpus(root, "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-50-27")
    check_req(u5026["estado"] == "vigente" and u5027["estado"] == "vigente", "LP5B_10 no vigente")

    def eval_lp10(t26: str, t27: str, tag: str) -> tuple[z3.CheckSatResult, dict, list[str]]:
        m26 = re.search(
            r"m[ií]nimo\s+de\s+[a-z]+\s*\((\d+)\)\s+y\s+un\s+m[aá]ximo\s+de\s+[a-z]+\s*\((\d+)\)\s+Salarios\s+B[aá]sicos\s+Unificados",
            t26,
            flags=re.IGNORECASE,
        )
        m27 = re.search(
            r"m[ií]nimo\s+equivalente\s+a\s+[a-z]+\s*\((\d+)\)\s+salarios\s+b[aá]sicos\s+unificados\s+y\s+un\s+m[aá]ximo\s+equivalente\s+a\s+[a-z]+\s*\((\d+)\)\s+salarios\s+b[aá]sicos\s+unificados",
            t27,
            flags=re.IGNORECASE,
        )
        check_req(m26 is not None and m27 is not None, f"LP5B_10 ({tag}): faltan bandas en arts. 50-26 / 50-27")
        lo1, hi1 = int(m26.group(1)), int(m26.group(2))
        lo2, hi2 = int(m27.group(1)), int(m27.group(2))
        m = z3.Real("multa_zf_sbu")
        s = z3.Solver()
        s.add(m >= lo1, m <= hi2, z3.Not(z3.Or(z3.And(m >= lo1, m <= hi1), z3.And(m >= lo2, m <= hi2))))
        return check_z3(s, f"LP5B_10:{tag}"), {"leve": [lo1, hi1], "grave": [lo2, hi2]}, [m26.group(0), m27.group(0)]

    r10_b, p10, a10 = eval_lp10(u5026["texto"], u5027["texto"], "base")
    check_req(r10_b == z3.unsat, f"LP5B_10 base debia ser UNSAT, dio {r10_b}")
    r10_a, _, _ = eval_lp10(u5026["texto"].replace("cincuenta (50)", "cuarenta (40)", 1), u5027["texto"], "adv")
    check_req(r10_a == z3.sat, f"LP5B_10 adv debia ser SAT, dio {r10_a}")
    limpias.append({
        "id": "LP5B_10",
        "norma": "codigo-organico-de-la-produccion-comercio-e-inversiones",
        "articulo_id": "art-50-26+art-50-27",
        "clase_garantia": "continuidad_inter_articulo",
        "dominio": "Real (multa SBU en [10, 200])",
        "ancla_literal": a10[1],
        "anclas_completas": a10,
        "parametros_extraidos_en_vivo": p10,
        "propiedad": f"Continuidad de bandas sancionatorias Zonas Francas {p10['leve']} SBU (art. 50-26) y {p10['grave']} SBU (art. 50-27) sin hueco en 50 SBU.",
        "alcance_y_exclusiones": "Verifica continuidad cerrada entre el techo de infracciones leves y el piso de infracciones graves (ambos textos parseados en vivo); el punto 50 SBU pertenece a ambas bandas por diseño gradual.",
        "z3_base": "UNSAT",
        "z3_mutacion_adversarial": "SAT",
    })

    return limpias


def _verificar_modelo_dual_etario_z3(etiqueta: str, umbral_edad: int) -> dict:
    """Construye y verifica en Z3 el doble modelo para fronteras etarias (P1-09):
      - `modelo_punto_estricto`: bajo `< N` vs `> N`, existe hueco puntual `edad == N` (`SAT`).
      - `modelo_anios_cumplidos`: bajo lectura continua/años cumplidos `< N` vs `≥ N`, no existe hueco (`UNSAT`).
    """
    e = z3.Real(f"edad_{etiqueta}")
    s_estricto = z3.Solver()
    s_estricto.add(e > 0, z3.Not(z3.Or(e < umbral_edad, e > umbral_edad)))
    r_est = check_z3(s_estricto, f"dual_etario:{etiqueta}:estricto")
    check_req(r_est == z3.sat, f"Modelo estricto etario {etiqueta} debia ser SAT")
    m_est = s_estricto.model()
    check_req(int(m_est[e].as_long()) == umbral_edad, f"Testigo etario inesperado en {etiqueta}")

    s_cont = z3.Solver()
    s_cont.add(e > 0, z3.Not(z3.Or(e < umbral_edad, e >= umbral_edad)))
    r_cont = check_z3(s_cont, f"dual_etario:{etiqueta}:continuo")
    check_req(r_cont == z3.unsat, f"Modelo continuo etario {etiqueta} debia ser UNSAT")

    return {
        "umbral_edad_anios": umbral_edad,
        "modelo_punto_estricto": "SAT",
        "testigo_punto_estricto": umbral_edad,
        "modelo_anios_cumplidos": "UNSAT",
    }


DESCARTES_FASE5B: list[dict] = [
    {
        "id": "D5B_01",
        "norma": "codigo-organico-monetario-y-financiero",
        "articulo_id": "art-164",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "conciliable_clausula_alternativa",
        "ancla_literal": "participación accionaria, directa o indirecta, inferior al 50% y no menor al 20%",
        "motivo": "Aunque Subsidiaria exige > 50 % y Afiliada < 50 % y ≥ 20 %, la definición de Afiliada contiene disyunción cualitativa expresa («o en la que ejerce una influencia en su gestión por la presencia de accionistas, directores, administradores o empleados comunes»), por lo que un 50 % exacto puede resultar jurídicamente conciliable.",
    },
    {
        "id": "D5B_02",
        "norma": "codigo-tributario",
        "articulo_id": "art-95",
        "clase_descarte": "deduplicacion_clave_existente",
        "categoria": "clave_ya_certificada_y_continuidad_temporal",
        "ancla_literal": "Si al momento de notificarse con la orden de determinación faltare menos de un año para que opere la caducidad",
        "motivo": "La clave `(codigo-tributario, art-95)` ya está certificada en `RM15` (0 solape de clave) y además el cómputo del remanente de caducidad en días/meses exactos admite integración doctrinaria.",
    },
    {
        "id": "D5B_03",
        "norma": "ley-de-regimen-tributario-interno",
        "articulo_id": "art-9",
        "clase_descarte": "refutacion_estructural",
        "categoria": "supuestos_normativos_distintos",
        "ancla_literal": "En caso de que la o las enajenaciones superen el 25% del capital suscrito y pagado",
        "motivo": "Las menciones al 25 % en distintos numerales del art. 9 LRTI regulan supuestos de exoneración independientes y no forman una partición excluyente única.",
    },
    {
        "id": "D5B_04",
        "norma": "ley-de-seguridad-social",
        "articulo_id": "art-170",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "umbral_etario_y_opcion_regimen",
        "ancla_literal": "A los actuales trabajadores afiliados menores de cuarenta (40) años, los comprendidos entre cuarenta (40) y cuarenta y nueve (49) años",
        "motivo": "El literal a) incluye a los comprendidos entre 40 y 49 años que ejerciten la opción, mientras que para quienes tienen exactamente 40 años y no ejercitan la opción existe ambigüedad literal frente a la cláusula «mayores de cuarenta (40)»; se descarta prudencialmente por régimen transitorio de opción e interpretación etaria continua (edad 40 cumplida).",
        "umbral_dual_etario": 40,
    },
    {
        "id": "D5B_05",
        "norma": "codigo-organico-integral-penal",
        "articulo_id": "art-105",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "umbral_etario_continuo",
        "ancla_literal": "Cuando en estos se utilice a niñas, niños o adolescentes menores a quince años de edad.",
        "motivo": "Los numerales 2 y 3 distinguen «menores a quince años» frente a «mayores de quince años» en trabajos peligrosos; bajo lectura estricta hay punto exacto en 15, pero bajo lectura etaria continua de años cumplidos no existe laguna indiscutible, por lo que se descarta prudencialmente.",
        "umbral_dual_etario": 15,
    },
    {
        "id": "D5B_06",
        "norma": "codigo-organico-integral-penal",
        "articulo_id": "art-167",
        "clase_descarte": "refutacion_estructural",
        "categoria": "sujetos_distintos",
        "ancla_literal": "La persona mayor de dieciocho años que recurriendo al engaño tenga relaciones sexuales",
        "motivo": "La cota > 18 años aplica al sujeto activo del delito de estupro y la cota < 18 años a la víctima (sujetos distintos, no existe hueco sobre la misma variable).",
    },
    {
        "id": "D5B_07",
        "norma": "ley-organica-de-movilidad-humana",
        "articulo_id": "art-72",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "umbral_etario_continuo",
        "ancla_literal": "Tener más de 18 años de edad cumplidos a la fecha de la solicitud;",
        "motivo": "La frase «18 años de edad cumplidos» frente a «menores de 18 años» corresponde a la mayoría de edad civil estándar (art. 21 Código Civil), jurídicamente conciliable.",
    },
    {
        "id": "D5B_08",
        "norma": "ley-organica-de-proteccion-de-datos-personales",
        "articulo_id": "art-24",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "umbral_etario_continuo",
        "ancla_literal": "Los adolescentes mayores de doce (12) años y menores de quince (15) años",
        "motivo": "Aunque usa «menores de quince (15)» y «mayores de quince (15)», la edad se interpreta de forma continua conforme al Código de la Niñez y Adolescencia (15 años cumplidos habilita ejercicio directo); se documenta doble modelo Z3 y se descarta prudencialmente.",
        "umbral_dual_etario": 15,
    },
    {
        "id": "D5B_09",
        "norma": "ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion",
        "articulo_id": "art-170",
        "clase_descarte": "descarte_prudencial_por_incertidumbre_interpretativa",
        "categoria": "umbral_etario_continuo",
        "ancla_literal": "Se prohíbe la participación en competencias o torneos de deportes electrónicos de niñas, niños y adolescentes menores de doce años de edad.",
        "motivo": "Misma clasificación prudencial con doble modelo Z3: bajo punto estricto existe frontera en 12 años exactos, conciliable mediante lectura de 12 años cumplidos bajo CNA.",
        "umbral_dual_etario": 12,
    },
    {
        "id": "D5B_10",
        "norma": "ley-organica-de-simplificacion-y-progresividad-tributaria",
        "articulo_id": "art-13",
        "clase_descarte": "refutacion_estructural",
        "categoria": "norma_reformatoria_historica_superada",
        "ancla_literal": "ingresos netos inferiores a cien mil dólares de los Estados Unidos de América (USD$100.000,00)",
        "motivo": "Disposición reformatoria de 2019 sobre el art. 10 num. 16 de la LRTI, cuyo régimen de gastos personales fue posteriormente sustituido por las reformas tributarias de 2021–2023.",
    },
]


def verificar_dedup_151_y_202(
    hallazgos: list[dict],
    ids_126: list[str],
    clave_a_ids_126: dict[tuple[str, str], list[str]],
    claves_desc_177: set[tuple[str, str]],
    reg_desc_177: list[dict],
    z5a: dict,
) -> dict:
    """Valida deduplicación estricta contra los 151 errores previos (usando las claves reales
    `(norma, articulo_id)` de `clave_a_ids_126`, P0-02) y no-regresión contra los 202 descartes
    históricos (`177 + 25`)."""
    check_req(
        isinstance(clave_a_ids_126, dict) and len(clave_a_ids_126) >= 250,
        f"Mapa clave_a_ids_126 inválido o truncado: {len(clave_a_ids_126) if isinstance(clave_a_ids_126, dict) else type(clave_a_ids_126)}",
    )
    for k in clave_a_ids_126:
        check_req(
            isinstance(k, tuple) and len(k) == 2 and isinstance(k[0], str) and isinstance(k[1], str),
            f"Clave mal formada en clave_a_ids_126: {k!r}",
        )

    ids_5a = [h["id"] for h in z5a["hallazgos"]]
    claves_5a = {(h["norma"], h["articulo_id"]) for h in z5a["hallazgos"]}
    claves_desc_5a = {(d["norma"], d["articulo_id"]) for d in z5a["candidatos_descartados"]}

    ids_prev_151 = list(ids_126) + ids_5a
    check_req(len(ids_prev_151) == 151 and len(set(ids_prev_151)) == 151, "Inventario 151 previos inconsistente")
    claves_prev_151 = set(clave_a_ids_126.keys()) | claves_5a

    dups_id = [h["id"] for h in hallazgos if h["id"] in set(ids_prev_151)]
    solapes_clave = [
        (h["norma"], h["articulo_id"]) for h in hallazgos if (h["norma"], h["articulo_id"]) in claves_prev_151
    ]
    check_req(len(dups_id) == 0, f"IDs duplicados contra 151 previos: {dups_id}")
    check_req(len(solapes_clave) == 0, f"Solape de clave contra 151 previos: {solapes_clave}")

    regs_177 = af5.verificar_regresion_descartes_177(hallazgos, claves_desc_177, reg_desc_177)
    regs_5a = [
        (h["norma"], h["articulo_id"]) for h in hallazgos if (h["norma"], h["articulo_id"]) in claves_desc_5a
    ]
    check_req(len(regs_177) == 0 and len(regs_5a) == 0, f"Regresion contra descartes historicos: {regs_177} {regs_5a}")

    return {
        "ids_previos_151_verificados": len(ids_prev_151),
        "claves_previas_126_verificadas": len(clave_a_ids_126),
        "claves_previas_5a_verificadas": len(claves_5a),
        "claves_historicas_previas_verificadas": len(claves_prev_151),
    }


def construir_auditoria_z3(root: pathlib.Path) -> dict:
    normas_p = root / "corpus" / "normas.jsonl"
    huella = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs_420 = [n["slug"] for n in normas]
    check_req(len(slugs_420) == 420, f"Se esperaban 420 normas, encontradas {len(slugs_420)}")
    huella_art420 = calcular_huella_articulos_420(root, slugs_420)

    mh_p = root / "lean" / "resultados" / "fase5b-motor-hibrido.json"
    check_req(mh_p.exists(), f"Falta {mh_p.relative_to(root)}")
    mh_data = json.loads(mh_p.read_text(encoding="utf-8"))
    check_req(mh_data["huella_corpus"] == huella, "Huella corpus desactualizada en fase5b-motor-hibrido.json")
    check_req(mh_data["huella_articulos_420"] == huella_art420, "Huella 420 desactualizada en fase5b-motor-hibrido.json")

    # 1. Verificación Z3 del 100 % de bandas desbloqueadas
    bandas_res = verificar_satisfacibilidad_bandas_desbloqueadas(mh_data)

    # 2. Evaluación 100 % en vivo de HB01 (COIP art. 279) + comprobación de sus 6 reglas en A4
    u279 = cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-279")
    u13 = cargar_unidad_corpus(root, "codigo-organico-integral-penal", "art-13")
    hb01 = evaluar_hb01_coip279_en_vivo(u279, u13)

    desb_a4_ids = {
        r["id"] for r in mh_data["reglas_contextuales_por_area"]["A4"] if r["estado"] == "desbloqueada"
    }
    for rid in hb01["reglas_hibridas_desbloqueadas"]:
        check_req(rid in desb_a4_ids, f"Regla {rid} de HB01 no figura desbloqueada en A4")

    hallazgos = [hb01]

    # 3. Propiedades limpias simbólicas (extracción en vivo + mutación sobre texto)
    limpias = verificar_propiedades_limpias_z3(root)

    # 4. Verificación verbatim de los 10 descartes documentados + doble modelo Z3 etario (P1-09)
    descartes_verificados = []
    for d in DESCARTES_FASE5B:
        u = cargar_unidad_corpus(root, d["norma"], d["articulo_id"])
        check_req(u["estado"] in ("vigente", "modulado"), f"Descarte {d['id']} no vigente: {u['estado']}")
        check_req(d["ancla_literal"] in u["texto"], f"Ancla ausente verbatim en descarte {d['id']}")
        entry = {k: v for k, v in d.items() if k != "umbral_dual_etario"}
        if "umbral_dual_etario" in d:
            entry["modelo_dual_z3"] = _verificar_modelo_dual_etario_z3(d["id"], d["umbral_dual_etario"])
        descartes_verificados.append(entry)

    # 5. Deduplicación estricta contra 151 errores previos (clave_a_ids_126 real, P0-02) y 202 descartes
    ids_126, _claves_por_id, clave_a_ids_126, claves_desc_177, reg_desc_177, fuentes_desc_177 = (
        af5.cargar_126_historicos_y_177_descartes(root, normas)
    )
    z5a = json.loads((root / "lean" / "resultados" / "z3-f5-caceria.json").read_text(encoding="utf-8"))
    dedup_info = verificar_dedup_151_y_202(hallazgos, ids_126, clave_a_ids_126, claves_desc_177, reg_desc_177, z5a)

    total_desc_202 = sum(fuentes_desc_177.values()) + len(z5a["candidatos_descartados"])
    check_req(total_desc_202 == 202, f"Se esperaban 202 descartes historicos (177+25), encontrados {total_desc_202}")

    return {
        "bloque": "5B",
        "huella_corpus": huella,
        "huella_articulos_420": huella_art420,
        "z3_version": z3.get_version_string(),
        "resumen": {
            "total_desbloqueadas_auditadas_z3": bandas_res["total_desbloqueadas_verificadas_z3"],
            "bandas_satisfacibles_sat": bandas_res["bandas_satisfacibles_sat"],
            "bandas_vacias_o_invertidas": bandas_res["bandas_vacias_o_invertidas"],
            "total_nuevos_5b": len(hallazgos),
            "propiedades_limpias_verificadas": len(limpias),
            "descartados_documentados_5b": len(descartes_verificados),
            "hallazgos_previos_verificados": 151,
            "claves_historicas_previas_verificadas": dedup_info["claves_historicas_previas_verificadas"],
            "duplicados_contra_151_previos": 0,
            "solapes_clave_contra_151_previos": 0,
            "descartados_historicos_verificados": total_desc_202,
            "regresiones_contra_202_descartes": 0,
            "total_acumulado_proyecto": 151 + len(hallazgos),
        },
        "verificacion_bandas": bandas_res,
        "hallazgos": hallazgos,
        "propiedades_limpias": limpias,
        "candidatos_descartados": descartes_verificados,
        "deduplicacion": {
            **dedup_info,
            "descartados_historicos_pre5a": sum(fuentes_desc_177.values()),
            "descartados_historicos_5a": len(z5a["candidatos_descartados"]),
            "total_descartados_historicos": total_desc_202,
        },
    }


def main() -> None:
    ap = argparse.ArgumentParser(description="Auditoría Z3 5.5.0 del Motor Híbrido Fase 5B")
    ap.add_argument("--verificar", action="store_true", help="Verifica byte a byte lean/resultados/z3-f5-hibrido.json")
    args = ap.parse_args()

    out = construir_auditoria_z3(ROOT)
    json_str = json.dumps(out, ensure_ascii=False, indent=2) + "\n"
    out_p = ROOT / "lean" / "resultados" / "z3-f5-hibrido.json"
    if args.verificar:
        check_req(out_p.exists(), f"Falta {out_p.relative_to(ROOT)}")
        check_req(out_p.read_text(encoding="utf-8") == json_str, "Desfase determinista en z3-f5-hibrido.json")
        print(
            f"OK verificación Z3 Fase 5B: {out['resumen']['bandas_satisfacibles_sat']} bandas SAT, "
            f"{out['resumen']['total_nuevos_5b']} nuevo (HB01), "
            f"{out['resumen']['propiedades_limpias_verificadas']} limpias UNSAT, "
            f"{out['resumen']['claves_historicas_previas_verificadas']} claves previas verificadas, "
            f"acumulado {out['resumen']['total_acumulado_proyecto']}."
        )
    else:
        out_p.parent.mkdir(parents=True, exist_ok=True)
        if not out_p.exists() or out_p.read_text(encoding="utf-8") != json_str:
            out_p.write_text(json_str, encoding="utf-8")
        print(
            f"Generado Z3 Fase 5B: {out['resumen']['bandas_satisfacibles_sat']} bandas SAT, "
            f"{out['resumen']['total_nuevos_5b']} nuevo (HB01), "
            f"{out['resumen']['propiedades_limpias_verificadas']} limpias UNSAT, "
            f"{out['resumen']['descartados_documentados_5b']} descartes, "
            f"{out['resumen']['claves_historicas_previas_verificadas']} claves previas verificadas, "
            f"acumulado {out['resumen']['total_acumulado_proyecto']}."
        )


if __name__ == "__main__":
    main()
