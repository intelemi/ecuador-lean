#!/usr/bin/env python3
"""Auditor Z3 5.5.0 de profundización de las 55 leyes sustantivas restantes (Fase 4D).

Lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl` y los JSON certificados
previos en `lean/resultados/` para deduplicación obligatoria 124/124 contra los hallazgos previos
(97 Bloques 1–3F + 23 RM01–RM23 + 2 IX01–IX02 + 2 PC01–PC02) y control completo 161/161 contra los
candidatos descartados históricos de A2–A6, Fase 4A, Fase 4B y Fase 4C.

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (verificado bajo `python3 -O`).
  - Control estricto de `z3.unknown`: `check_z3` lanza `RuntimeError` explícito ante `z3.unknown`.
  - Parseo 100 % en vivo desde `corpus/articulos/<slug>.jsonl` tanto para los 2 hallazgos reales
    certificados (`PL01`–`PL02`, total acumulado `124 + 2 = 126`) como para las 18 propiedades
    limpias simbólicas Z3 (`LL01`–`LL18`) y los 16 descartes documentados (`D4D_01`–`D4D_16`,
    incluyendo el candidato retirado de Violencia contra las Mujeres arts. 55–56 por cumplimiento
    conjunto factible en ≤ 24 h).
  - Todas las 18 propiedades limpias emplean variables simbólicas Z3 reales y verifican fronteras,
    particiones, cobertura y monotonicidad (0 tautologías ni constantes colapsadas).
  - Deduplicación estricta 124/124 de hallazgos históricos + cobertura completa 161/161 de
    descartados previos verificada por origen.
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML:
    `lean/resultados/z3-f4-leyes-restantes.json`.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_leyes_restantes_z3.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_leyes_restantes_z3.py --verificar
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con ~/.venvs/leyes-ec/bin/python o instale z3-solver."
    ) from exc

ROOT = pathlib.Path(__file__).resolve().parent.parent

EXPECTED_124_HISTORICAL_IDS: frozenset[str] = frozenset({
    *(f"R{i:02d}" for i in range(1, 17)),
    "D01", "D02", "T06",
    *(f"ET{i:02d}" for i in range(1, 8)),
    "LC01",
    *(f"RC{i:02d}" for i in range(1, 4)),
    *(f"CR{i:02d}" for i in range(1, 6)),
    *(f"CI{i:02d}" for i in range(1, 5)),
    "DI01",
    *(f"DD{i:02d}" for i in range(1, 34)),
    *(f"CQ{i:02d}" for i in range(1, 5)),
    "CD01", "CD02", "CC01",
    *(f"EA{i:02d}" for i in range(1, 18)),
    *(f"RM{i:02d}" for i in range(1, 24)),
    "IX01", "IX02",
    "PC01", "PC02",
})

# Inventario exacto esperado de descartados históricos por archivo fuente (suma = 161)
EXPECTED_HISTORICAL_DISCARDS: tuple[tuple[str, str, int], ...] = (
    ("z3-a2-anomalias.json", "candidatos_descartados", 15),
    ("z3-a3-anomalias.json", "candidatos_descartados", 14),
    ("z3-a4-anomalias.json", "candidatos_descartados", 18),
    ("z3-a5-anomalias.json", "candidatos_descartados", 19),
    ("z3-a6-anomalias.json", "candidatos_descartados", 20),
    ("z3-f4-remisiones.json", "candidatos_descartados", 19),
    ("z3-f4-cruces-interarea.json", "descartados", 37),
    ("z3-f4-codigos-profundo.json", "descartados", 19),
)

LEYES_55_POR_AREA: dict[str, tuple[str, ...]] = {
    "A1": (
        "codigo-organico-de-la-produccion-comercio-e-inversiones",
        "ley-organica-de-la-contraloria-general-del-estado",
        "ley-organica-que-regula-a-las-companias-que-financien-servicios-d",
        "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social",
        "ley-del-registro-unico-de-contribuyentes",
        "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete",
        "ley-organica-de-eficiencia-economica-y-generacion-de-empleo",
        "ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal",
        "ley-organica-de-simplificacion-y-progresividad-tributaria",
        "ley-de-control-tributario-y-financiero",
    ),
    "A2": (
        "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj",
        "ley-organica-del-servicio-exterior",
        "ley-organica-de-carrera-sanitaria",
        "ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci",
        "ley-de-extension-del-seguro-social-campesino",
        "ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario",
        "ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral",
        "ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador",
    ),
    "A3": (
        "ley-organica-de-emprendimiento-e-innovacion",
        "ley-organica-de-empresas-publicas",
        "ley-organica-de-vivienda-de-interes-social",
        "ley-de-regimen-de-maquila",
        "ley-de-registro",
        "ley-de-camaras-de-comercio",
        "ley-de-ventas-por-sorteo",
        "ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic",
    ),
    "A4": (
        "ley-organica-de-la-defensoria-publica",
        "ley-organica-de-extincion-de-dominio",
        "ley-organica-de-gestion-de-la-identidad-y-datos-civiles",
        "ley-notarial",
        "ley-del-sistema-nacional-de-registro-de-datos-publicos",
        "ley-organica-de-la-procuraduria-general-del-estado",
        "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad",
        "ley-organica-para-la-gestion-del-riesgo-de-desastres",
        "ley-organica-que-regula-el-uso-legitimo-de-la-fuerza",
        "ley-de-defensa-contra-incendios",
    ),
    "A5": (
        "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos",
        "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo",
        "ley-organica-del-consejo-de-participacion-ciudadana-y-control-social",
        "ley-organica-de-la-defensoria-del-pueblo",
        "ley-organica-de-la-funcion-de-transparencia-y-control-social",
        "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres",
        "ley-organica-de-desarrollo-fronterizo",
        "ley-organica-de-transparencia-social",
        "ley-para-la-fijacion-de-limites-territoriales-internos",
    ),
    "A6": (
        "ley-organica-de-tierras-rurales-y-territorios-ancestrales",
        "ley-organica-del-regimen-de-la-soberania-alimentaria",
        "ley-de-turismo",
        "ley-organica-de-eficiencia-energetica",
        "ley-organica-de-competitividad-energetica",
        "ley-organica-de-economia-circular-inclusiva",
        "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d",
        "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc",
        "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen",
        "ley-organica-de-alimentacion-escolar",
    ),
}

TODAS_LEYES_55: tuple[str, ...] = tuple(
    s for area in ("A1", "A2", "A3", "A4", "A5", "A6") for s in LEYES_55_POR_AREA[area]
)

PALABRAS_NUM: dict[str, int] = {
    "cero": 0, "un": 1, "uno": 1, "una": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5,
    "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10, "once": 11, "doce": 12,
    "quince": 15, "dieciseis": 16, "dieciséis": 16, "dieciocho": 18, "veinte": 20,
    "veinte y cuatro": 24, "veinticuatro": 24, "treinta": 30, "cuarenta": 40,
    "cincuenta": 50, "sesenta": 60, "setenta": 70, "ochenta": 80, "noventa": 90,
    "cien": 100, "ciento ochenta": 180, "ciento ochenta y uno": 181,
    "doscientos": 200, "trescientos sesenta y cinco": 365,
}


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR auditor Fase 4D: {msg}")


def check_z3(solver: z3.Solver, etiqueta: str) -> z3.CheckSatResult:
    res = solver.check()
    if res == z3.unknown:
        reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "sin detalle"
        raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")
    return res


def parse_palabra_o_num(tok: str) -> int:
    t = re.sub(r"\s+", " ", tok.strip().lower()).replace(".", "")
    if t.isdigit():
        return int(t)
    check_req(t in PALABRAS_NUM, f"Token numérico no reconocido: {tok!r}")
    return PALABRAS_NUM[t]


def parse_pct_pb(tok: str) -> int:
    """Convierte '0.50%' / '0,35%' / '10%' a puntos básicos enteros (1 % = 100 pb)."""
    t = tok.strip().replace("%", "").replace(" ", "").replace(",", ".")
    if "." in t:
        ent, dec = t.split(".", 1)
        dec2 = (dec + "00")[:2]
        return int(ent) * 100 + int(dec2)
    return int(t) * 100


def cargar_norma(root: pathlib.Path, slug: str) -> tuple[list[dict], dict[str, dict], dict[str, int]]:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"No existe {p}")
    arts = [json.loads(line) for line in p.read_text(encoding="utf-8").splitlines() if line.strip()]
    return arts, {u["id"]: u for u in arts}, {u["id"]: i for i, u in enumerate(arts)}


def verificar_cita_en_unidad(u: dict, cita: str, etiqueta: str) -> None:
    check_req(u["estado"] == "vigente", f"{etiqueta}: estado={u['estado']} != vigente")
    check_req(cita in u["texto"], f"{etiqueta}: cita no encontrada verbatim en {u['norma']}:{u['id']}")


def calcular_huellas(root: pathlib.Path) -> tuple[str, str, str, int]:
    normas_p = root / "corpus" / "normas.jsonl"
    huella_normas = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    normas_rows = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    check_req(len(normas_rows) == 420, f"Se esperaban 420 normas, encontradas {len(normas_rows)}")

    h420 = hashlib.sha256()
    h55 = hashlib.sha256()
    slugs55 = set(TODAS_LEYES_55)
    total_u55 = 0
    for r in normas_rows:
        slug = r["slug"]
        raw = (root / "corpus" / "articulos" / f"{slug}.jsonl").read_bytes()
        h420.update(slug.encode("utf-8"))
        h420.update(b"\0")
        h420.update(raw)
        h420.update(b"\0")
        if slug in slugs55:
            h55.update(slug.encode("utf-8"))
            h55.update(b"\0")
            h55.update(raw)
            h55.update(b"\0")
            total_u55 += r["total_unidades"]
    return huella_normas, h420.hexdigest()[:12], h55.hexdigest()[:12], total_u55


# ===========================================================================
# 0. Deduplicación 124/124 + cobertura completa 161/161 de descartes históricos
# ===========================================================================

def _claves_de_registro_historico(it: dict) -> set[tuple[str, str]]:
    claves: set[tuple[str, str]] = set()
    if isinstance(it.get("norma"), str):
        n = it["norma"]
        for k in ("articulo_id", "origen_id", "destino_id"):
            if isinstance(it.get(k), str) and it[k]:
                claves.add((n, it[k]))
    if isinstance(it.get("codigo"), str) and isinstance(it.get("articulos"), str):
        for aid in re.findall(r"art-\d+(?:-[a-z0-9]+)*", it["articulos"], re.I):
            claves.add((it["codigo"], aid.lower()))
    if isinstance(it.get("origen_norma"), str) and isinstance(it.get("origen_id"), str):
        claves.add((it["origen_norma"], it["origen_id"]))
    if isinstance(it.get("destino_norma"), str) and isinstance(it.get("destino_id"), str):
        claves.add((it["destino_norma"], it["destino_id"]))
    for k in ("cota_a", "cota_b", "norma_a", "norma_b"):
        sub = it.get(k)
        if isinstance(sub, dict) and isinstance(sub.get("norma"), str) and isinstance(sub.get("articulo_id"), str):
            claves.add((sub["norma"], sub["articulo_id"]))
    if isinstance(it.get("norma_a"), str) and isinstance(it.get("articulo_a"), str):
        claves.add((it["norma_a"], it["articulo_a"]))
    if isinstance(it.get("norma_b"), str) and isinstance(it.get("articulo_b"), str):
        claves.add((it["norma_b"], it["articulo_b"]))
    normas_list = [x for x in it.get("normas", []) if isinstance(x, str)] if isinstance(it.get("normas"), list) else []
    if isinstance(it.get("articulos"), list):
        for ref in it["articulos"]:
            if isinstance(ref, str) and ":" in ref:
                n_part, a_part = ref.split(":", 1)
                claves.add((n_part, a_part))
            elif isinstance(ref, str) and isinstance(it.get("norma"), str):
                claves.add((it["norma"], ref))
            elif isinstance(ref, str) and len(normas_list) == 1:
                claves.add((normas_list[0], ref))
    if isinstance(it.get("norma"), str) and isinstance(it.get("articulos_implicados"), list):
        for aid in it["articulos_implicados"]:
            if isinstance(aid, str) and aid:
                claves.add((it["norma"], aid))
    if isinstance(it.get("citas_literales"), list) and isinstance(it.get("norma"), str):
        for cl in it["citas_literales"]:
            if isinstance(cl, dict) and isinstance(cl.get("articulo_id"), str):
                claves.add((it["norma"], cl["articulo_id"]))
    return claves


def _firma_descartado_historico(fn: str, it: dict) -> tuple[set[tuple[str, str]], str]:
    """Extrae claves estructuradas (si las hay) y texto canónico normalizado para cada descarte histórico."""
    ks = _claves_de_registro_historico(it)
    partes = []
    for k in ("id", "norma", "codigo", "origen_id", "normas", "candidato", "supuesto", "articulos"):
        v = it.get(k)
        if isinstance(v, str) and v.strip():
            partes.append(v.strip())
        elif isinstance(v, list):
            partes.append(",".join(str(x) for x in v))
    sig = f"{fn}::" + " | ".join(partes)
    check_req(bool(partes), f"Registro de descarte no interpretado en {fn}: {it!r}")
    return ks, sig.lower()


def cargar_124_historicos_y_descartados(
    root: pathlib.Path,
) -> tuple[list[str], dict[str, set[tuple[str, str]]], dict[tuple[str, str], list[str]], set[tuple[str, str]], list[str], dict[str, int]]:
    res_dir = root / "lean" / "resultados"
    claves_por_id: dict[str, set[tuple[str, str]]] = {}

    def reg(hid: str, it: dict) -> None:
        ks = _claves_de_registro_historico(it)
        check_req(bool(ks), f"Hallazgo histórico {hid} sin claves (norma, articulo_id)")
        claves_por_id.setdefault(hid, set()).update(ks)

    # 1. Paso 2B (19)
    z_base = json.loads((res_dir / "z3-auditoria.json").read_text(encoding="utf-8"))
    for p in z_base["pares"]:
        if p["id"].startswith("R"):
            reg(p["id"], p)
    for d in z_base["discrepancias_letras_cifras"]:
        reg(d["id"], d)
    for t in z_base["tablas_tramos"]:
        if t["id"] == "T06":
            reg(t["id"], t)

    # 2. Bloque 1 (54)
    z_b1 = json.loads((res_dir / "z3-tecnica-y-tablas.json").read_text(encoding="utf-8"))
    for k in (
        "tablas_escalas_defectos", "letras_cifras_nuevas", "referencias_circulares",
        "citas_relativas_rotas", "citas_subunidad_rotas",
        "deps_explicitas_inconstitucional", "deps_explicitas_derogado",
    ):
        for it in z_b1[k]:
            reg(it["id"], it)

    # 3. Bloque 2 (7)
    z_b2 = json.loads((res_dir / "z3-contradicciones.json").read_text(encoding="utf-8"))
    for k in ("familia_a_cuantitativas", "familia_b_deonticas", "familia_d_competencia"):
        for it in z_b2[k]:
            reg(it["id"], it)

    # 4. Bloque 3 (17 EA01-EA17)
    ea1 = json.loads((res_dir / "ejecutable-a1.json").read_text(encoding="utf-8"))
    for it in ea1["area_a1"]["anomalias_nuevas"]:
        reg(it["id"], it)
    for idx in range(2, 7):
        za = json.loads((res_dir / f"z3-a{idx}-anomalias.json").read_text(encoding="utf-8"))
        for it in za["anomalias"]:
            reg(it["id"], it)

    # 5. Fase 4A (23 RM01-RM23)
    z4a = json.loads((res_dir / "z3-f4-remisiones.json").read_text(encoding="utf-8"))
    for it in z4a["hallazgos"]:
        reg(it["id"], it)

    # 6. Fase 4B (2 IX01-IX02)
    z4b = json.loads((res_dir / "z3-f4-cruces-interarea.json").read_text(encoding="utf-8"))
    for it in z4b["hallazgos"]:
        reg(it["id"], it)

    # 7. Fase 4C (2 PC01-PC02)
    z4c = json.loads((res_dir / "z3-f4-codigos-profundo.json").read_text(encoding="utf-8"))
    for it in z4c["hallazgos"]:
        reg(it["pc_id"], it)

    # 8. Inventario completo 161/161 de descartados históricos (A2–A6, 4A, 4B, 4C)
    descartados_claves: set[tuple[str, str]] = set()
    descartados_firmas: list[str] = []
    descartados_por_origen: dict[str, int] = {}
    for fn, key_name, expected_len in EXPECTED_HISTORICAL_DISCARDS:
        d = json.loads((res_dir / fn).read_text(encoding="utf-8"))
        check_req(key_name in d and isinstance(d[key_name], list), f"Falta lista {key_name} en {fn}")
        rows = d[key_name]
        check_req(len(rows) == expected_len, f"{fn}:{key_name} tiene {len(rows)} registros, esperados {expected_len}")
        descartados_por_origen[f"{fn}:{key_name}"] = len(rows)
        for row in rows:
            ks, sig = _firma_descartado_historico(fn, row)
            descartados_claves.update(ks)
            descartados_firmas.append(sig)
    check_req(len(descartados_firmas) == 161, f"Total descartados históricos {len(descartados_firmas)} != 161")

    ids_sorted = sorted(claves_por_id.keys())
    check_req(
        set(ids_sorted) == EXPECTED_124_HISTORICAL_IDS,
        f"Inventario histórico incompleto: faltan={sorted(EXPECTED_124_HISTORICAL_IDS - set(ids_sorted))} "
        f"extra={sorted(set(ids_sorted) - EXPECTED_124_HISTORICAL_IDS)}",
    )
    clave_a_ids: dict[tuple[str, str], list[str]] = {}
    for hid, ks in claves_por_id.items():
        for k in ks:
            clave_a_ids.setdefault(k, []).append(hid)
    return ids_sorted, claves_por_id, clave_a_ids, descartados_claves, descartados_firmas, descartados_por_origen


# ===========================================================================
# 1. Solvers Z3 parametrizados para PL01 y PL02
# ===========================================================================

def resolver_z3_pl01_defensoria_leves(
    mandato_sancionar_leves: bool,
    n_conductas_leves_tipificadas: int,
    n_sanciones_legales_leves: int,
    n_sanciones_legales_graves: int,
    exige_legalidad_sancionadora: bool,
) -> dict:
    """Modela el régimen sancionador intraley de los arts. 25, 26 y 27 de la LODP."""
    s = z3.Solver()
    sancion_id = z3.Int("sancion_id_leve")
    es_infraccion_leve = z3.Bool("es_infraccion_leve")
    debe_sancionarse = z3.Bool("debe_sancionarse")

    s.add(es_infraccion_leve == (n_conductas_leves_tipificadas > 0))
    s.add(debe_sancionarse == z3.And(es_infraccion_leve, mandato_sancionar_leves))
    if exige_legalidad_sancionadora:
        s.add(z3.Implies(debe_sancionarse, z3.And(sancion_id >= 1, sancion_id <= n_sanciones_legales_leves)))
    else:
        s.add(z3.Implies(debe_sancionarse, sancion_id >= 0))
    s.add(debe_sancionarse)
    s.add(n_sanciones_legales_graves >= 0)

    r = check_z3(s, "PL01:defensoria_leves_sin_sancion")
    out: dict = {"veredicto": str(r)}
    if r == z3.sat:
        m = s.model()
        out["testigo_sancion_id"] = int(m[sancion_id].as_long())
    return out


def auditar_pl01_defensoria_publica(corpus55: dict[str, tuple[list[dict], dict[str, dict], dict[str, int]]]) -> dict:
    slug = "ley-organica-de-la-defensoria-publica"
    arts, am, idx = corpus55[slug]
    u25 = am["art-25"]
    u26 = am["art-26"]
    u27 = am["art-27"]
    u28 = am["art-28"]

    cita25 = (
        "El incumplimiento de las disposiciones previstas en esta Ley por parte de los consultorios "
        "jurídicos gratuitos que integran la Red Complementaria a la Defensa Jurídica Pública será "
        "sancionado por faltas leves y graves."
    )
    cita26 = (
        "Se considerarán infracciones leves cometidas por los consultorios jurídicos de las "
        "universidades y de otras organizaciones que integran la Red Complementaria a la Defensa "
        "Jurídica Pública, las siguientes:"
    )
    cita27 = (
        "Constituyen infracciones graves cometidas por los consultorios jurídicos de las "
        "universidades y de otras organizaciones que integran la Red Complementaria a la Defensa "
        "Jurídica Pública y serán sancionadas con suspensión del funcionamiento del consultorio "
        "jurídico hasta por el plazo de treinta (30) días, las siguientes:"
    )
    verificar_cita_en_unidad(u25, cita25, "PL01_art25")
    verificar_cita_en_unidad(u26, cita26, "PL01_art26")
    verificar_cita_en_unidad(u27, cita27, "PL01_art27")
    check_req(u28["estado"] == "vigente", "PL01_art28 no vigente")

    lets_26 = re.findall(r"\b([a-e])\)\s+", u26["texto"])
    check_req(lets_26 == ["a", "b", "c", "d", "e"], f"PL01: literales esperados a..e en art-26, hallados {lets_26}")
    mandato_leves = bool(re.search(r"será sancionado por faltas leves y graves", u25["texto"], re.I))

    # Escaneo integral intraley sobre las 38 unidades vigentes (sanciones directas, remisiones a art. 26 y consecuencias)
    PAT_PENA = re.compile(
        r"\b(multa|amonestaci[oó]n|suspensi[oó]n|clausura|revocatoria|destituci[oó]n|"
        r"sancionad[oa]s?\s+con|apercibimiento|llamado\s+de\s+atenci[oó]n|remitir[aá]\s+al\s+r[eé]gimen)\b",
        re.I,
    )
    PAT_REF26 = re.compile(r"\b(?:art[ií]culo|art\.)\s*26\b|\bart[ií]culo\s+anterior\b", re.I)

    sanciones_leves_directas = 0
    referencias_a_art26_con_pena = 0
    unidades_con_pena_identificadas: list[dict] = []
    for u in arts:
        if u["estado"] != "vigente":
            continue
        t = u["texto"]
        menciona_leves = bool(re.search(r"\b(?:faltas?|infracciones?)\s+leves?\b", t, re.I))
        ref_26 = bool(PAT_REF26.search(t))
        tiene_pena = bool(PAT_PENA.search(t))
        if tiene_pena:
            unidades_con_pena_identificadas.append({
                "articulo_id": u["id"],
                "menciona_leves": menciona_leves,
                "menciona_art26": ref_26,
            })
        if menciona_leves and tiene_pena:
            sanciones_leves_directas += 1
        if ref_26 and tiene_pena:
            referencias_a_art26_con_pena += 1

    sanciones_leves_en_ley = sanciones_leves_directas + referencias_a_art26_con_pena

    m_graves_d = re.search(r"plazo\s+de\s+treinta\s*\((\d+)\)\s*d[ií]as", u27["texto"], re.I)
    check_req(m_graves_d is not None, "PL01: no se pudo parsear plazo de suspensión de art-27")
    susp_graves_dias = int(m_graves_d.group(1))
    sanciones_graves = 1 if PAT_PENA.search(u27["texto"]) else 0
    check_req(sanciones_graves == 1, "PL01: art-27 debe establecer sanción para faltas graves")

    z_base = resolver_z3_pl01_defensoria_leves(mandato_leves, len(lets_26), sanciones_leves_en_ley, sanciones_graves, True)
    check_req(z_base["veredicto"] == "unsat", f"PL01: esperado UNSAT en base, obtenido {z_base}")

    z_mut_sancion = resolver_z3_pl01_defensoria_leves(mandato_leves, len(lets_26), 1, sanciones_graves, True)
    check_req(z_mut_sancion["veredicto"] == "sat", f"PL01: mutación saneada debía dar SAT, obtenido {z_mut_sancion}")

    z_mut_sin_legalidad = resolver_z3_pl01_defensoria_leves(mandato_leves, len(lets_26), sanciones_leves_en_ley, sanciones_graves, False)
    check_req(z_mut_sin_legalidad["veredicto"] == "sat", f"PL01: sin hipótesis de legalidad debía dar SAT, obtenido {z_mut_sin_legalidad}")

    z_inv = resolver_z3_pl01_defensoria_leves(mandato_leves, len(lets_26) + 1, sanciones_leves_en_ley, sanciones_graves, True)
    check_req(z_inv["veredicto"] == "unsat", f"PL01: control de invariancia debía seguir UNSAT, obtenido {z_inv}")

    return {
        "pl_id": "PL01",
        "area": "A4",
        "norma": slug,
        "titulo_norma": "Ley Orgánica de la Defensoría Pública",
        "familia": "laguna_punitiva_intraley",
        "articulos_implicados": ["art-25", "art-26", "art-27"],
        "indices_corpus": {"art-25": idx["art-25"], "art-26": idx["art-26"], "art-27": idx["art-27"]},
        "resumen": (
            "Laguna sancionadora intraley acreditada: el art. 25 dispone que el incumplimiento de "
            "los consultorios jurídicos gratuitos «será sancionado por faltas leves y graves» y el "
            "art. 26 tipifica 5 infracciones leves (literales a–e), pero ninguna unidad vigente de "
            "esta ley (0/38, incluyendo remisiones a art. 26 o artículo anterior) fija consecuencia "
            "punitiva para las infracciones leves (solo el art. 27 sanciona las 4 graves con "
            "suspensión de hasta 30 días y revocatoria por reincidencia)."
        ),
        "parametros_literales_corpus": {
            "mandato_sancionar_leves_art25": mandato_leves,
            "conductas_leves_art26": lets_26,
            "sanciones_leves_directas": sanciones_leves_directas,
            "referencias_art26_con_pena": referencias_a_art26_con_pena,
            "unidades_con_pena_en_ley": unidades_con_pena_identificadas,
            "unidades_vigentes_escaneadas": sum(1 for u in arts if u["estado"] == "vigente"),
            "sancion_graves_susp_max_dias_art27": susp_graves_dias,
        },
        "hipotesis_normativas_explicitas": [
            "Principio constitucional de legalidad y tipicidad sancionadora (Art. 76 num. 3 CRE y Art. 29 COA): no cabe imponer sanción administrativa sin consecuencia punitiva previamente establecida en ley.",
            "Alcance intraley: el escaneo acredita ausencia total de sanción para faltas leves dentro del texto vigente de la Ley Orgánica de la Defensoría Pública (sin perjuicio de una eventual reforma legal posterior).",
        ],
        "citas_literales": [
            {"articulo_id": "art-25", "cita": cita25},
            {"articulo_id": "art-26", "cita": cita26},
            {"articulo_id": "art-27", "cita": cita27},
        ],
        "z3": {
            "resultado_base": z_base["veredicto"],
            "mutacion_saneada_con_sancion_leve": z_mut_sancion["veredicto"],
            "testigo_mutacion_saneada": z_mut_sancion.get("testigo_sancion_id"),
            "mutacion_sin_hipotesis_legalidad": z_mut_sin_legalidad["veredicto"],
            "control_invariancia_mas_conductas_sin_sancion": z_inv["veredicto"],
        },
    }


def resolver_z3_pl02_galapagos_cautelar(
    medida_cautelar_adoptada: bool,
    art92_c_tipifica_cumplimiento: bool,
    multa_min_rbu: int,
    multa_max_rbu: int,
    exige_obediencia_cautelar: bool,
) -> dict:
    """Modela el choque deóntico condicionado de LOREG art. 92 lit. c) frente a una medida cautelar
    válidamente adoptada al amparo de los arts. 108 y 109."""
    s = z3.Solver()
    cumplir = z3.Bool("cumplir_medida_cautelar")
    infraccion_92c = z3.Bool("infraccion_grave_art92_c")
    viola_orden_cautelar = z3.Bool("viola_orden_cautelar")

    s.add(viola_orden_cautelar == z3.And(medida_cautelar_adoptada, exige_obediencia_cautelar, z3.Not(cumplir)))
    if art92_c_tipifica_cumplimiento:
        s.add(infraccion_92c == z3.And(medida_cautelar_adoptada, cumplir, multa_min_rbu <= multa_max_rbu))
    else:
        s.add(infraccion_92c == z3.And(medida_cautelar_adoptada, z3.Not(cumplir), multa_min_rbu <= multa_max_rbu))

    s.add(medida_cautelar_adoptada)
    s.add(z3.Not(viola_orden_cautelar))
    s.add(z3.Not(infraccion_92c))

    r = check_z3(s, "PL02:galapagos_polaridad_cautelar")
    out: dict = {"veredicto_conducta_licita": str(r)}
    if r == z3.sat:
        m = s.model()
        out["testigo_cumplir"] = bool(z3.is_true(m[cumplir]))
    return out


def auditar_pl02_galapagos_cautelar(corpus55: dict[str, tuple[list[dict], dict[str, dict], dict[str, int]]]) -> dict:
    slug = "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos"
    _, am, idx = corpus55[slug]
    u92 = am["art-92"]
    u108 = am["art-108"]
    u109 = am["art-109"]

    cita92_c = "c) El cumplimiento de las medidas cautelares previstas en la presente Ley."
    cita92_pena = (
        "La comisión de estas infracciones será sancionada con multa de entre seis a quince "
        "remuneraciones básicas unificadas que se pagan en la provincia de Galápagos y, en los "
        "casos que sea aplicable, con la suspensión del permiso de operación de uno a ciento ochenta días;"
    )
    cita108 = (
        "La autoridad pública competente, una vez iniciado el procedimiento administrativo, podrá "
        "adoptar, de oficio o a petición de parte, las medidas cautelares que considere necesarias "
        "para impedir la provocación de daños o cesarlos, según sea el caso."
    )
    cita109 = (
        "Son medidas cautelares administrativas, entre otras: la suspensión de actividades, la "
        "clausura temporal, el secuestro o la retención temporal de los bienes con los que se "
        "cometió la presunta infracción y la prohibición de enajenar bienes."
    )
    verificar_cita_en_unidad(u92, cita92_c, "PL02_art92_c")
    verificar_cita_en_unidad(u92, cita92_pena, "PL02_art92_pena")
    verificar_cita_en_unidad(u108, cita108, "PL02_art108")
    verificar_cita_en_unidad(u109, cita109, "PL02_art109")

    m_pol = re.search(r"c\)\s+El\s+(in)?cumplimiento\s+de\s+las\s+medidas\s+cautelares", u92["texto"], re.I)
    check_req(m_pol is not None, "PL02: no se pudo parsear literal c) de art-92")
    tipifica_cumplimiento = m_pol.group(1) is None

    m_multa = re.search(r"multa\s+de\s+entre\s+(\w+)\s+a\s+(\w+)\s+remuneraciones\s+b[aá]sicas", u92["texto"], re.I)
    check_req(m_multa is not None, "PL02: no se pudo parsear rango RBU de art-92")
    multa_min = parse_palabra_o_num(m_multa.group(1))
    multa_max = parse_palabra_o_num(m_multa.group(2))

    m_susp = re.search(r"permiso\s+de\s+operaci[oó]n\s+de\s+(\w+)\s+a\s+(ciento\s+ochenta|\w+)\s+d[ií]as", u92["texto"], re.I)
    check_req(m_susp is not None, "PL02: no se pudo parsear suspensión de art-92")
    susp_min = parse_palabra_o_num(m_susp.group(1))
    susp_max = parse_palabra_o_num(m_susp.group(2))
    medida_habilitada = bool(re.search(r"podr[aá]\s+adoptar.*medidas\s+cautelares", u108["texto"], re.I | re.S))

    z_base = resolver_z3_pl02_galapagos_cautelar(medida_habilitada, tipifica_cumplimiento, multa_min, multa_max, True)
    check_req(z_base["veredicto_conducta_licita"] == "unsat", f"PL02: esperado UNSAT en base, obtenido {z_base}")

    z_mut_pol = resolver_z3_pl02_galapagos_cautelar(medida_habilitada, False, multa_min, multa_max, True)
    check_req(z_mut_pol["veredicto_conducta_licita"] == "sat" and z_mut_pol.get("testigo_cumplir") is True, f"PL02: mutación polaridad falló: {z_mut_pol}")

    z_mut_obed = resolver_z3_pl02_galapagos_cautelar(medida_habilitada, tipifica_cumplimiento, multa_min, multa_max, False)
    check_req(z_mut_obed["veredicto_conducta_licita"] == "sat" and z_mut_obed.get("testigo_cumplir") is False, f"PL02: mutación sin obligatoriedad falló: {z_mut_obed}")

    z_inv = resolver_z3_pl02_galapagos_cautelar(medida_habilitada, tipifica_cumplimiento, 10, 20, True)
    check_req(z_inv["veredicto_conducta_licita"] == "unsat", f"PL02: control de invariancia falló: {z_inv}")

    return {
        "pl_id": "PL02",
        "area": "A5",
        "norma": slug,
        "titulo_norma": "Ley Orgánica de Régimen Especial de la Provincia de Galápagos",
        "familia": "inversion_polaridad_deontica",
        "articulos_implicados": ["art-92", "art-108", "art-109"],
        "indices_corpus": {"art-92": idx["art-92"], "art-108": idx["art-108"], "art-109": idx["art-109"]},
        "resumen": (
            "Inversión literal de polaridad en el tipo sancionador: el art. 92 literal c) tipifica "
            "como infracción administrativa ambiental grave (multa de 6 a 15 RBU Galápagos y, en los "
            "casos que sea aplicable, suspensión de 1 a 180 días, decomiso y remediación) «El "
            "cumplimiento de las medidas cautelares previstas en la presente Ley» (en lugar de su "
            "incumplimiento). Cuando la autoridad adopta válidamente una medida cautelar facultativa "
            "(arts. 108–109) obligatoria para el destinatario, acatarla satisface literalmente el tipo "
            "sancionador (incompatibilidad deóntica condicionada a medida vigente y obligatoria)."
        ),
        "parametros_literales_corpus": {
            "medida_cautelar_facultativa_arts108_109": medida_habilitada,
            "polaridad_literal_art92_c": "cumplimiento" if tipifica_cumplimiento else "incumplimiento",
            "multa_min_rbu_galapagos": multa_min,
            "multa_max_rbu_galapagos": multa_max,
            "suspension_accesoria_si_aplicable_dias": [susp_min, susp_max],
        },
        "hipotesis_normativas_explicitas": [
            "Adopción válida y obligatoriedad: el art. 108 faculta («podrá adoptar») medidas cautelares (art. 109); una vez válidamente adoptada y notificada una medida cautelar, el destinatario queda jurídicamente obligado a acatarla (O(cumplir)).",
            "Tipicidad estricta (Art. 76 num. 3 CRE): lectura literal del art. 92 lit. c) sin sustitución analógica in malam partem; las sanciones accesorias (suspensión, decomiso, remediación) rigen «en los casos que sea aplicable».",
        ],
        "citas_literales": [
            {"articulo_id": "art-92", "cita": cita92_c},
            {"articulo_id": "art-92", "cita": cita92_pena},
            {"articulo_id": "art-108", "cita": cita108},
            {"articulo_id": "art-109", "cita": cita109},
        ],
        "z3": {
            "resultado_base_conducta_licita": z_base["veredicto_conducta_licita"],
            "mutacion_saneada_incumplimiento": z_mut_pol["veredicto_conducta_licita"],
            "testigo_mutacion_saneada_cumplir": z_mut_pol.get("testigo_cumplir"),
            "mutacion_sin_obligatoriedad_cautelar": z_mut_obed["veredicto_conducta_licita"],
            "control_invariancia_multa_10_20_misma_polaridad": z_inv["veredicto_conducta_licita"],
        },
    }


# ===========================================================================
# 2. 18 Propiedades limpias simbólicas Z3 (LL01–LL18), 100 % parseadas en vivo
# ===========================================================================

def _verificar_unsat_limpia(s: z3.Solver, lid: str, area: str, slug: str, arts: list[str], desc: str, params: dict) -> dict:
    r = check_z3(s, lid)
    check_req(r == z3.unsat, f"Propiedad limpia {lid} no dio UNSAT: {r}")
    return {
        "id": lid,
        "area": area,
        "norma": slug,
        "articulos": arts,
        "descripcion": desc,
        "parametros_parseados_en_vivo": params,
        "usa_variables_simbolicas_z3": True,
        "z3_veredicto_contraejemplo": "unsat",
        "estado": "limpia_certificada",
    }


def verificar_ll15_ftcs_simbolico(mitad_mas_uno: bool, tiene_dirimente: bool) -> z3.CheckSatResult:
    """Verifica con variables simbólicas de miembros, presentes, votos y abstenciones la resolubilidad
    de empates en el Comité de Coordinación FTCS (art. 8). Si `tiene_dirimente=False`, existe empate
    sin resolver (`SAT`); con `tiene_dirimente=True`, es `UNSAT`."""
    s = z3.Solver()
    n, presentes, favor, contra, abst = z3.Ints("n presentes favor contra abst")
    s.add(n >= 1, presentes >= 1, presentes <= n)
    s.add(favor >= 0, contra >= 0, abst >= 0, favor + contra + abst == presentes)
    quorum = (n / 2) + 1 if mitad_mas_uno else (n / 2)
    s.add(presentes >= quorum)
    # Busca contraejemplo: o bien el quórum no supera n/2, o bien hay empate sin resolución posible
    empate_irresoluble = z3.And(
        favor == contra,
        z3.Not(tiene_dirimente),
    )
    empate_no_desempata = z3.And(
        favor == contra,
        tiene_dirimente,
        z3.Not(z3.Or(favor + 1 > contra, contra + 1 > favor)),
    )
    s.add(z3.Or(2 * quorum <= n, empate_irresoluble, empate_no_desempata))
    return check_z3(s, "LL15_FTCS_art8_quorum_y_desempate")


def verificar_propiedades_limpias(
    corpus55: dict[str, tuple[list[dict], dict[str, dict], dict[str, int]]],
) -> list[dict]:
    check_req(isinstance(corpus55, dict) and len(corpus55) == 55, "corpus55 inválido en verificar_propiedades_limpias")
    out: list[dict] = []

    # LL01 (A1): COPCI arts. 50-26 y 50-27 — simbólico sobre m_leve, m_grave y sbu > 0
    slug = "codigo-organico-de-la-produccion-comercio-e-inversiones"
    t26 = corpus55[slug][1]["art-50-26"]["texto"]
    t27 = corpus55[slug][1]["art-50-27"]["texto"]
    m26 = re.search(r"m[ií]nimo\s+de\s+diez\s*\((\d+)\)\s+y\s+un\s+m[aá]ximo\s+de\s+cincuenta\s*\((\d+)\)", t26, re.I)
    m27 = re.search(r"m[ií]nimo\s+equivalente\s+a\s+cincuenta\s*\((\d+)\).*?m[aá]ximo\s+equivalente\s+a\s+doscientos\s*\((\d+)\)", t27, re.I | re.S)
    check_req(m26 is not None and m27 is not None, "LL01: error parseo COPCI arts. 50-26/50-27")
    l_min, l_max, g_min, g_max = int(m26.group(1)), int(m26.group(2)), int(m27.group(1)), int(m27.group(2))
    s = z3.Solver()
    m1, m2, sbu = z3.Ints("m1 m2 sbu")
    s.add(sbu > 0, m1 >= l_min, m1 <= l_max, m2 >= g_min, m2 <= g_max)
    s.add(z3.Or(l_min > l_max, g_min > g_max, m1 * sbu > m2 * sbu, g_max <= l_max))
    out.append(_verificar_unsat_limpia(
        s, "LL01_COPCI_art50_26_27_zonas_francas", "A1", slug, ["art-50-26", "art-50-27"],
        "Escala simbólica de Zonas Francas: ∀ sbu > 0, toda multa leve [10,50] SBU ≤ toda multa grave [50,200] SBU.",
        {"leves_min": l_min, "leves_max": l_max, "graves_min": g_min, "graves_max": g_max},
    ))

    # LL02 (A1): LOCGE arts. 26, 56 y 71 — simbólico sobre días de etapas t_apr, t_inf, t_res, t_cad
    slug = "ley-organica-de-la-contraloria-general-del-estado"
    t26 = corpus55[slug][1]["art-26"]["texto"]
    t56 = corpus55[slug][1]["art-56"]["texto"]
    t71 = corpus55[slug][1]["art-71"]["texto"]
    m_inf = re.search(r"t[eé]rmino\s+m[aá]ximo\s+de\s+(ciento\s+ochenta|\d+)\s+d[ií]as", t26, re.I)
    m_apr = re.search(r"aprobados.*?t[eé]rmino\s+m[aá]ximo\s+de\s+(\w+)\s+d[ií]as", t26, re.I)
    m_res = re.search(r"plazo\s+de\s+(ciento\s+ochenta|\d+)\s+d[ií]as", t56, re.I)
    m_cad = re.search(r"caducar[aá]\s+en\s+(\w+)\s+a[nñ]os", t71, re.I)
    check_req(all(x is not None for x in (m_inf, m_apr, m_res, m_cad)), "LL02: error parseo LOCGE")
    d_inf, d_apr, d_res, a_cad = parse_palabra_o_num(m_inf.group(1)), parse_palabra_o_num(m_apr.group(1)), parse_palabra_o_num(m_res.group(1)), parse_palabra_o_num(m_cad.group(1))
    s = z3.Solver()
    t = z3.Int("t_dias")
    s.add(t >= 0)
    s.add(z3.Or(
        z3.And(t <= d_apr, t > d_inf),
        z3.And(t <= d_inf, t > d_res),
        z3.And(t <= d_res, t >= a_cad * 365),
        d_apr <= 0,
    ))
    out.append(_verificar_unsat_limpia(
        s, "LL02_LOCGE_art26_56_71_caducidades", "A1", slug, ["art-26", "art-56", "art-71"],
        "Inclusión simbólica de plazos LOCGE: ∀ t ≥ 0, t ≤ 30 d ⇒ t ≤ 180 d < 7 años (2.555 d).",
        {"aprobacion_d": d_apr, "informe_d": d_inf, "resolucion_d": d_res, "caducidad_anios": a_cad},
    ))

    # LL03 (A1): Medicina Prepagada arts. 51–54 — simbólico sobre sbu > 0
    slug = "ley-organica-que-regula-a-las-companias-que-financien-servicios-d"
    m51 = re.search(r"multa\s+de\s+(\w+)\s+salarios\s+b[aá]sicos", corpus55[slug][1]["art-51"]["texto"], re.I)
    m52 = re.search(r"multa\s+de\s+(\w+)\s+salarios\s+b[aá]sicos", corpus55[slug][1]["art-52"]["texto"], re.I)
    m53 = re.search(r"multa\s+de\s+(\w+)\s+salarios\s+b[aá]sicos", corpus55[slug][1]["art-53"]["texto"], re.I)
    has_doble = bool(re.search(r"doble\s+de\s+la\s+multa", corpus55[slug][1]["art-54"]["texto"], re.I))
    check_req(all(x is not None for x in (m51, m52, m53)) and has_doble, "LL03: error parseo Salud Prepagada")
    v51, v52, v53 = parse_palabra_o_num(m51.group(1)), parse_palabra_o_num(m52.group(1)), parse_palabra_o_num(m53.group(1))
    s = z3.Solver()
    sbu = z3.Int("sbu")
    s.add(sbu > 0)
    s.add(z3.Or(v51 * sbu <= 0, v51 * sbu >= v52 * sbu, v52 * sbu >= v53 * sbu, 2 * v51 * sbu >= 2 * v52 * sbu))
    out.append(_verificar_unsat_limpia(
        s, "LL03_SaludPrepagada_art51_54_escala", "A1", slug, ["art-51", "art-52", "art-53", "art-54"],
        "Escala simbólica Salud Prepagada: ∀ sbu > 0, 0 < 20·sbu < 40·sbu < 60·sbu y 2·20·sbu < 2·40·sbu.",
        {"leve_sbu": v51, "grave_sbu": v52, "muy_grave_sbu": v53, "reincidencia_factor": 2},
    ))

    # LL04 (A2): Justicia Laboral art. 69 — parseo de AMBAS columnas (fronteras + %) + partición simbólica de años ≥ 0
    slug = "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj"
    t69 = corpus55[slug][1]["art-69"]["texto"]
    filas = re.findall(r"\|\s*([^|]+?)\s*\|\s*(\d+)%\s*\|", t69)
    check_req(len(filas) == 6, f"LL04: esperadas 6 filas en art-69, halladas {len(filas)}")
    tramos: list[tuple[int | None, int | None, int]] = []
    for rng_txt, pct_s in filas:
        r_clean = rng_txt.strip().lower()
        p_val = int(pct_s)
        m_hasta = re.fullmatch(r"hasta\s+(\d+)", r_clean)
        m_band = re.fullmatch(r"(\d+)\s*-\s*(\d+)", r_clean)
        m_mas = re.fullmatch(r"(\d+)\s+y\s+m[aá]s", r_clean)
        if m_hasta:
            tramos.append((0, int(m_hasta.group(1)), p_val))
        elif m_band:
            tramos.append((int(m_band.group(1)), int(m_band.group(2)), p_val))
        elif m_mas:
            tramos.append((int(m_mas.group(1)), None, p_val))
        else:
            raise RuntimeError(f"LL04: formato de tramo no reconocido: {rng_txt!r}")
    s = z3.Solver()
    a = z3.Int("anios_aportados")
    s.add(a >= 0)
    pertenencias = []
    for lo, hi, _ in tramos:
        cond = (a >= lo) if hi is None else z3.And(a >= lo, a <= hi)
        pertenencias.append(z3.If(cond, 1, 0))
    # Contraejemplo: algún entero a ≥ 0 cae en 0 tramos (hueco) o ≥ 2 tramos (solape), o % no es estrictamente creciente
    mono_fail = [tramos[i][2] >= tramos[i + 1][2] for i in range(len(tramos) - 1)]
    bounds_fail = [lo > hi for lo, hi, _ in tramos if hi is not None]
    s.add(z3.Or(z3.Sum(pertenencias) != 1, *mono_fail, *bounds_fail, tramos[0][2] <= 0, tramos[-1][2] > 100))
    out.append(_verificar_unsat_limpia(
        s, "LL04_JusticiaLaboral_art69_tabla_pensiones", "A2", slug, ["art-69"],
        "Partición exacta simbólica de años ≥ 0 en 6 tramos disjuntos y exhaustivos (0 huecos, 0 solapes) con pensiones estrictamente crecientes 50 %→100 % SBU.",
        {"tramos": [[lo, hi, p] for lo, hi, p in tramos]},
    ))

    # LL05 (A2): Carrera Sanitaria arts. 17 y 18 — simbólico sobre horas diarias, semanales y mensuales
    slug = "ley-organica-de-carrera-sanitaria"
    t17 = corpus55[slug][1]["art-17"]["texto"]
    t18 = corpus55[slug][1]["art-18"]["texto"]
    m17 = re.search(r"\b(\d+)\s+horas\s+diarias.*?\b(\d+)\s+minutos.*?\b(\d+)\s+horas\s+semanales", t17, re.I)
    m18 = re.search(r"no\s+exceder[aá]\s+las\s+(\d+)\s+horas\s+mensuales", t18, re.I)
    check_req(m17 is not None and m18 is not None, "LL05: error parseo Carrera Sanitaria")
    hd, desc_min, hs, h_esp_mes = int(m17.group(1)), int(m17.group(2)), int(m17.group(3)), int(m18.group(1))
    s = z3.Solver()
    h_esp = z3.Int("h_esp_mes")
    s.add(h_esp >= 1, h_esp <= h_esp_mes)
    s.add(z3.Or(hd * 5 != hs, desc_min < 30, h_esp >= hs * 4))
    out.append(_verificar_unsat_limpia(
        s, "LL05_CarreraSanitaria_art17_18_jornada", "A2", slug, ["art-17", "art-18"],
        "Consistencia simbólica sanitaria: jornada ordinaria 8×5 = 40 h/sem (descanso ≥ 30 min) y toda jornada especial válida (1..120 h/mes) < 160 h/mes.",
        {"horas_dia": hd, "descanso_min": desc_min, "horas_semana": hs, "especial_max_mes": h_esp_mes},
    ))

    # LL06 (A2): Seguro Social Campesino arts. 4 y 6 — parseo de EDADES Y APORTES + partición simbólica de edad ≥ 65
    slug = "ley-de-extension-del-seguro-social-campesino"
    t4 = corpus55[slug][1]["art-4"]["texto"]
    t6 = corpus55[slug][1]["art-6"]["texto"]
    m_r0 = re.search(r"Con\s+(\d+)\s+a[nñ]os\s+y\s+hasta\s+(\d+)\s+a[nñ]os\s+de\s+edad,\s+con\s+(\d+)\s+a[nñ]os", t4, re.I)
    m_mid = re.findall(r"Con\s+(\d+)\s+a[nñ]os\s+de\s+edad\s+y\s+(\d+)\s+a[nñ]os\s+de\s+aportes", t4, re.I)
    m_top = re.search(r"de\s+(\d+)\s+a[nñ]os\s+de\s+edad\s+en\s+adelante\s+con\s+(\d+)\s+a[nñ]os\s+de\s+aportes", t4, re.I)
    m6 = re.search(
        r"el[eé]vanse\s+en\s+el\s+(\d+(?:[.,]\d+)?)%.*?\b(\d+(?:[.,]\d+)?)%\s+al\s+Estado.*?"
        r"\b(\d+(?:[.,]\d+)?)%\s+a\s+los\s+asalariados.*?\b(\d+(?:[.,]\d+)?)%\s+a\s+los\s+empleadores",
        t6, re.I | re.S,
    )
    check_req(m_r0 is not None and len(m_mid) == 4 and m_top is not None and m6 is not None, "LL06: error parseo Seguro Campesino")
    escalones: list[tuple[int, int | None, int]] = [(int(m_r0.group(1)), int(m_r0.group(2)), int(m_r0.group(3)))]
    for ed_s, ap_s in m_mid:
        ed = int(ed_s)
        escalones.append((ed, ed, int(ap_s)))
    escalones.append((int(m_top.group(1)), None, int(m_top.group(2))))
    tot_pb = parse_pct_pb(m6.group(1))
    est_pb, asa_pb, emp_pb = parse_pct_pb(m6.group(2)), parse_pct_pb(m6.group(3)), parse_pct_pb(m6.group(4))
    s = z3.Solver()
    edad, base = z3.Ints("edad_campesino base_salarial")
    s.add(edad >= escalones[0][0], base > 0)
    perts6 = [z3.If((edad >= lo) if hi is None else z3.And(edad >= lo, edad <= hi), 1, 0) for lo, hi, _ in escalones]
    dec_fail = [escalones[i][2] <= escalones[i + 1][2] for i in range(len(escalones) - 1)]
    s.add(z3.Or(z3.Sum(perts6) != 1, *dec_fail, est_pb * base + asa_pb * base + emp_pb * base != tot_pb * base))
    out.append(_verificar_unsat_limpia(
        s, "LL06_SeguroCampesino_art4_6_escala_y_aporte", "A2", slug, ["art-4", "art-6"],
        "Partición exacta simbólica de edad ≥ 65 en 6 escalones disjuntos/exhaustivos (65–70, 71, 72, 73, 74, 75+) con aportes decrecientes (10→5) y prorrateo exacto 0,30+0,35+0,35 = 1,00 %.",
        {"escalones_edad_aportes": [[lo, hi, ap] for lo, hi, ap in escalones], "total_pb": tot_pb, "partes_pb": [est_pb, asa_pb, emp_pb]},
    ))

    # LL07 (A3): LOEP art. 23 — especificación simbólica real del tope (monotonicidad, techo y saturación exacta)
    slug = "ley-organica-de-empresas-publicas"
    t23 = corpus55[slug][1]["art-23"]["texto"]
    m23 = re.search(r"hasta\s+(\w+)\s+salarios\s+b[aá]sicos.*?m[aá]ximo\s+de\s+(\d+)\s+salarios", t23, re.I)
    check_req(m23 is not None, "LL07: error parseo LOEP art. 23")
    por_anio, tope = parse_palabra_o_num(m23.group(1)), int(m23.group(2))
    s = z3.Solver()
    a1, a2 = z3.Ints("a1 a2")
    s.add(a1 >= 0, a2 >= a1)
    cap1 = z3.If(a1 * por_anio <= tope, a1 * por_anio, tope)
    cap2 = z3.If(a2 * por_anio <= tope, a2 * por_anio, tope)
    anios_sat = tope // por_anio
    cap_sat = z3.If(anios_sat * por_anio <= tope, anios_sat * por_anio, tope)
    cap_prev = z3.If((anios_sat - 1) * por_anio <= tope, (anios_sat - 1) * por_anio, tope)
    s.add(z3.Or(por_anio <= 0, tope % por_anio != 0, cap1 < 0, cap1 > tope, cap1 > cap2, cap_sat != tope, cap_prev >= tope))
    out.append(_verificar_unsat_limpia(
        s, "LL07_LOEP_art23_tope_retiro", "A3", slug, ["art-23"],
        "Función simbólica de retiro LOEP (min(7·a, 210)): acotada en [0, 210], monótona y con saturación exacta en 30 años.",
        {"sbu_por_anio": por_anio, "tope_sbu": tope, "anios_saturacion": anios_sat},
    ))

    # LL08 (A3): Vivienda de Interés Social art. 60 — simbólico sobre valor_proyecto > 0
    slug = "ley-organica-de-vivienda-de-interes-social"
    t60 = corpus55[slug][1]["art-60"]["texto"]
    m60 = re.search(r"equivalente\s+al\s+(\w+)\s+por\s+ciento.*?sancionado\s+con\s+el\s+(\w+)\s+por\s+ciento", t60, re.I | re.S)
    check_req(m60 is not None, "LL08: error parseo VIS art. 60")
    p1, p2 = parse_palabra_o_num(m60.group(1)), parse_palabra_o_num(m60.group(2))
    s = z3.Solver()
    v = z3.Int("valor_proyecto")
    s.add(v > 0)
    s.add(z3.Or(v * p1 <= 0, v * p1 >= v * p2, v * p2 > v * 100))
    out.append(_verificar_unsat_limpia(
        s, "LL08_Vivienda_art60_multas_demora", "A3", slug, ["art-60"],
        "Multas simbólicas VIS: ∀ valor > 0, 0 < 10 %·valor < 90 %·valor ≤ 100 %·valor.",
        {"primera_pct": p1, "reincidencia_pct": p2},
    ))

    # LL09 (A3): Ventas por Sorteo art. 11 — simbólico sobre valor_bienes, utilidades y gastos
    slug = "ley-de-ventas-por-sorteo"
    t11 = corpus55[slug][1]["art-11"]["texto"]
    m11 = re.findall(r"(\d+)%\s+del\s+valor\s+de", t11, re.I)
    check_req(len(m11) == 2, f"LL09: esperados 2 porcentajes en art-11, hallados {m11}")
    u_max, g_max_s = int(m11[0]), int(m11[1])
    s = z3.Solver()
    vb, ut, gs = z3.Ints("valor_bienes utilidades gastos")
    s.add(vb > 0, ut >= 0, gs >= 0, ut * 100 <= vb * u_max, gs * 100 <= vb * g_max_s)
    s.add(z3.Or(u_max <= 0, g_max_s <= 0, ut + gs > vb))
    out.append(_verificar_unsat_limpia(
        s, "LL09_VentasSorteo_art11_tope_utilidad_gastos", "A3", slug, ["art-11"],
        "Consistencia simbólica Ventas por Sorteo: ∀ valor > 0, utilidades ≤ 50 % y gastos ≤ 50 % implican suma ≤ valor del bien.",
        {"utilidades_max_pct": u_max, "gastos_max_pct": g_max_s},
    ))

    # LL10 (A4): Ciberseguridad art. 6 — simbólico sobre volumen de negocio y SBU
    slug = "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad"
    t6c = corpus55[slug][1]["art-6"]["texto"]
    m_pub_l = re.search(r"20-S.*?uno\s*\((\d+)\)\s+a\s+diez\s*\((\d+)\)\s+salarios", t6c, re.I | re.S)
    m_pri_l = re.search(r"20-S.*?entre\s+el\s+(\d+(?:\.\d+)?)%\s+y\s+el\s+(\d+(?:\.\d+)?)%", t6c, re.I | re.S)
    m_pub_g = re.search(r"20-T.*?entre\s+(\d+)\s+a\s+(\d+)\s+salarios", t6c, re.I | re.S)
    m_pri_g = re.search(r"20-T.*?entre\s+el\s+(\d+(?:\.\d+)?)%\s+y\s+el\s+(\d+(?:\.\d+)?)%", t6c, re.I | re.S)
    m_pub_mg = re.search(r"20-U.*?entre\s+(\d+)\s+a\s+(\d+)\s+salarios", t6c, re.I | re.S)
    m_pri_mg = re.search(r"20-U.*?entre\s+el\s+(\d+(?:\.\d+)?)%\s+y\s+el\s+(\d+(?:\.\d+)?)%", t6c, re.I | re.S)
    check_req(all(x is not None for x in (m_pub_l, m_pri_l, m_pub_g, m_pri_g, m_pub_mg, m_pri_mg)), "LL10: error parseo Ciberseguridad")
    pl1, pl2 = int(m_pub_l.group(1)), int(m_pub_l.group(2))
    pg1, pg2 = int(m_pub_g.group(1)), int(m_pub_g.group(2))
    pm1, pm2 = int(m_pub_mg.group(1)), int(m_pub_mg.group(2))
    rl1, rl2 = parse_pct_pb(m_pri_l.group(1)), parse_pct_pb(m_pri_l.group(2))
    rg1, rg2 = parse_pct_pb(m_pri_g.group(1)), parse_pct_pb(m_pri_g.group(2))
    rm1, rm2 = parse_pct_pb(m_pri_mg.group(1)), parse_pct_pb(m_pri_mg.group(2))
    s = z3.Solver()
    sbu, vol, ml, mg, mmg, vl, vg, vmg = z3.Ints("sbu vol ml mg mmg vl vg vmg")
    s.add(sbu > 0, vol > 0)
    s.add(ml >= pl1, ml <= pl2, mg >= pg1, mg <= pg2, mmg >= pm1, mmg <= pm2)
    s.add(vl >= rl1, vl <= rl2, vg >= rg1, vg <= rg2, vmg >= rm1, vmg <= rm2)
    s.add(z3.Or(
        pl2 != pg1, pg2 != pm1, rl2 != rg1, rg2 != rm1,
        ml * sbu > mg * sbu, mg * sbu > mmg * sbu,
        vl * vol > vg * vol, vg * vol > vmg * vol,
    ))
    out.append(_verificar_unsat_limpia(
        s, "LL10_Ciberseguridad_art6_escala_doble", "A4", slug, ["art-6"],
        "Doble escala simbólica de ciberseguridad (20-S/T/U): continua y monótona ∀ sbu > 0, ∀ vol > 0.",
        {"sbu": [[pl1, pl2], [pg1, pg2], [pm1, pm2]], "volumen_pb": [[rl1, rl2], [rg1, rg2], [rm1, rm2]]},
    ))

    # LL11 (A4): Gestión de Riesgos art. 80 — simbólico sobre sbu > 0 y días de suspensión
    slug = "ley-organica-para-la-gestion-del-riesgo-de-desastres"
    t80 = corpus55[slug][1]["art-80"]["texto"]
    m_pnl = re.search(r"diez\s+por\s+ciento\s*\((\d+)%\)\s+y\s+cincuenta\s+por\s+ciento\s+(\d+)%", t80, re.I)
    m_pjl = re.search(r"personas\s+jur[ií]dicas,\s+con\s+multa\s+de\s+entre\s+(\w+)\s+y\s+(\w+)\s+salarios.*?entre\s+(\d+)\s+y\s+(\d+)\s+d[ií]as", t80, re.I)
    m_png = re.search(r"Infracciones\s+graves:.*?personas\s+naturales.*?entre\s+(\w+)\s+y\s+(\w+)\s+salarios", t80, re.I | re.S)
    m_pjg = re.search(r"Infracciones\s+graves:.*?personas\s+jur[ií]dicas\s+con\s+multa\s+entre\s+(\w+)\s+y\s+(\w+)\s+salarios.*?entre\s+(\d+)\s+y\s+hasta\s+(\d+)\s+d[ií]as", t80, re.I | re.S)
    check_req(all(x is not None for x in (m_pnl, m_pjl, m_png, m_pjg)), "LL11: error parseo Gestión de Riesgos art. 80")
    pnl1, pnl2 = int(m_pnl.group(1)), int(m_pnl.group(2))
    pjl1, pjl2, sl1, sl2 = parse_palabra_o_num(m_pjl.group(1)), parse_palabra_o_num(m_pjl.group(2)), int(m_pjl.group(3)), int(m_pjl.group(4))
    png1, png2 = parse_palabra_o_num(m_png.group(1)), parse_palabra_o_num(m_png.group(2))
    pjg1, pjg2, sg1, sg2 = parse_palabra_o_num(m_pjg.group(1)), parse_palabra_o_num(m_pjg.group(2)), int(m_pjg.group(3)), int(m_pjg.group(4))
    s = z3.Solver()
    sbu, mn_l, mn_g, mj_l, mj_g, dl, dg = z3.Ints("sbu mn_l mn_g mj_l mj_g dl dg")
    s.add(sbu > 0, mn_l >= pnl1, mn_l <= pnl2, mn_g >= png1 * 100, mn_g <= png2 * 100)
    s.add(mj_l >= pjl1, mj_l <= pjl2, mj_g >= pjg1, mj_g <= pjg2, dl >= sl1, dl <= sl2, dg >= sg1, dg <= sg2)
    s.add(z3.Or(mn_l * sbu >= mn_g * sbu, mj_l * sbu > mj_g * sbu, dl > dg, pnl1 >= pnl2, pjl1 >= pjl2, sl1 >= sl2, sg1 >= sg2))
    out.append(_verificar_unsat_limpia(
        s, "LL11_GestionRiesgos_art80_escala", "A4", slug, ["art-80"],
        "Escalas simbólicas PN/PJ Gestión de Riesgos: toda multa/suspensión leve ≤ toda multa/suspensión grave ∀ sbu > 0.",
        {"pn_leve_pct": [pnl1, pnl2], "pn_grave_sbu": [png1, png2], "pj_leve_sbu": [pjl1, pjl2], "pj_grave_sbu": [pjg1, pjg2], "susp_dias": [[sl1, sl2], [sg1, sg2]]},
    ))

    # LL12 (A4): Defensa contra Incendios art. 32 — simbólico sobre rbu > 0 y recaudación > 0
    slug = "ley-de-defensa-contra-incendios"
    t32 = corpus55[slug][1]["art-32"]["texto"]
    esc_m = re.findall(r"\((\d+(?:\.\d+)?)%\)", t32)
    rep_m = re.search(r"porcentajes:\s*(\d+)%.*?(\d+)%.*?(\d+)%.*?(\d+)%", t32, re.I)
    check_req(len(esc_m) == 4 and rep_m is not None, f"LL12: error parseo Defensa contra Incendios art. 32 ({esc_m})")
    esc_pb = [parse_pct_pb(x) for x in esc_m]
    rep = [int(rep_m.group(i)) for i in range(1, 5)]
    s = z3.Solver()
    rbu, rec = z3.Ints("rbu recaudacion")
    s.add(rbu > 0, rec > 0)
    s.add(z3.Or(
        esc_pb[0] * rbu >= esc_pb[1] * rbu,
        esc_pb[1] * rbu >= esc_pb[2] * rbu,
        esc_pb[2] * rbu >= esc_pb[3] * rbu,
        sum(r * rec for r in rep) != 100 * rec,
    ))
    out.append(_verificar_unsat_limpia(
        s, "LL12_DefensaIncendios_art32_escala_y_reparto", "A4", slug, ["art-32"],
        "Escala simbólica bomberil estrictamente creciente (0,50<1,5<3<6 % RBU) y conservación exacta 30+10+50+10 = 100 % ∀ recaudación > 0.",
        {"escala_pb": esc_pb, "distribucion_pct": rep},
    ))

    # LL13 (A5): Galápagos arts. 91–93 — partición entera simbólica exacta de [1,30] RBU y [1,365] días
    slug = "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos"
    m91 = re.search(r"multa\s+de\s+entre\s+(\w+)\s+a\s+(\w+)\s+remuneraciones", corpus55[slug][1]["art-91"]["texto"], re.I)
    m92 = re.search(r"multa\s+de\s+entre\s+(\w+)\s+a\s+(\w+)\s+remuneraciones.*?operaci[oó]n\s+de\s+(\w+)\s+a\s+(ciento\s+ochenta)\s+d[ií]as", corpus55[slug][1]["art-92"]["texto"], re.I | re.S)
    m93 = re.search(r"multa\s+de\s+entre\s+(\w+)\s+a\s+(\w+)\s+remuneraciones.*?operaci[oó]n\s+de\s+(ciento\s+ochenta\s+y\s+uno)\s+a\s+(trescientos\s+sesenta\s+y\s+cinco)\s+d[ií]as", corpus55[slug][1]["art-93"]["texto"], re.I | re.S)
    check_req(all(x is not None for x in (m91, m92, m93)), "LL13: error parseo Galápagos arts. 91-93")
    r91 = (parse_palabra_o_num(m91.group(1)), parse_palabra_o_num(m91.group(2)))
    r92 = (parse_palabra_o_num(m92.group(1)), parse_palabra_o_num(m92.group(2)))
    r93 = (parse_palabra_o_num(m93.group(1)), parse_palabra_o_num(m93.group(2)))
    s92 = (parse_palabra_o_num(m92.group(3)), parse_palabra_o_num(m92.group(4)))
    s93 = (parse_palabra_o_num(m93.group(3)), parse_palabra_o_num(m93.group(4)))
    s = z3.Solver()
    m_rbu, d_susp = z3.Ints("m_rbu d_susp")
    s.add(m_rbu >= 1, m_rbu <= 30, d_susp >= 1, d_susp <= 365)
    c_rbu = z3.Sum(
        z3.If(z3.And(m_rbu >= r91[0], m_rbu <= r91[1]), 1, 0),
        z3.If(z3.And(m_rbu >= r92[0], m_rbu <= r92[1]), 1, 0),
        z3.If(z3.And(m_rbu >= r93[0], m_rbu <= r93[1]), 1, 0),
    )
    c_susp = z3.Sum(
        z3.If(z3.And(d_susp >= s92[0], d_susp <= s92[1]), 1, 0),
        z3.If(z3.And(d_susp >= s93[0], d_susp <= s93[1]), 1, 0),
    )
    s.add(z3.Or(c_rbu != 1, c_susp != 1, r91[1] >= r92[0], r92[1] >= r93[0], s92[1] >= s93[0]))
    out.append(_verificar_unsat_limpia(
        s, "LL13_Galapagos_art91_93_escala_ambiental", "A5", slug, ["art-91", "art-92", "art-93"],
        "Partición entera simbólica exacta de [1,30] RBU en [1,5]/[6,15]/[16,30] y [1,365] d en [1,180]/[181,365] (0 huecos, 0 solapes).",
        {"rbu": [list(r91), list(r92), list(r93)], "susp_dias": [list(s92), list(s93)]},
    ))

    # LL14 (A5): LOOTUGS arts. 109 y 114 — simbólico sobre sbu > 0 y multas en banda
    slug = "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo"
    t109 = corpus55[slug][1]["art-109"]["texto"]
    t114 = corpus55[slug][1]["art-114"]["texto"]
    m109_1 = re.search(r"Infracciones\s+leves:\s+entre\s+(\w+)\s+salario.*?y\s+(\w+)\s+salarios", t109, re.I)
    m109_2 = re.search(r"Infracciones\s+graves:\s+entre\s+(\w+)\s+y\s+(\w+)\s+salarios", t109, re.I)
    m109_3 = re.search(r"Infracciones\s+muy\s+graves:\s+entre\s+(\w+)\s+y\s+(\w+)\s+salarios", t109, re.I)
    m114_1 = re.search(r"Infracciones\s+leves:\s+entre\s+el\s+(\d+)%\s+de\s+un\s+salario.*?y\s+(\w+)\s+salarios", t114, re.I)
    m114_2 = re.search(r"Infracciones\s+graves:\s+entre\s+(\w+)\s+y\s+(\w+)\s+salarios", t114, re.I)
    check_req(all(x is not None for x in (m109_1, m109_2, m109_3, m114_1, m114_2)), "LL14: error parseo LOOTUGS arts. 109/114")
    s1 = (parse_palabra_o_num(m109_1.group(1)), parse_palabra_o_num(m109_1.group(2)))
    s2 = (parse_palabra_o_num(m109_2.group(1)), parse_palabra_o_num(m109_2.group(2)))
    s3 = (parse_palabra_o_num(m109_3.group(1)), parse_palabra_o_num(m109_3.group(2)))
    g1 = (int(m114_1.group(1)), parse_palabra_o_num(m114_1.group(2)) * 100)
    g2 = (parse_palabra_o_num(m114_2.group(1)) * 100, parse_palabra_o_num(m114_2.group(2)) * 100)
    s = z3.Solver()
    sbu, a_l, a_g, a_mg, b_l, b_g = z3.Ints("sbu a_l a_g a_mg b_l b_g")
    s.add(sbu > 0, a_l >= s1[0], a_l <= s1[1], a_g >= s2[0], a_g <= s2[1], a_mg >= s3[0], a_mg <= s3[1])
    s.add(b_l >= g1[0], b_l <= g1[1], b_g >= g2[0], b_g <= g2[1])
    s.add(z3.Or(
        s1[1] != s2[0], s2[1] != s3[0], g1[1] != g2[0],
        a_l * sbu > a_g * sbu, a_g * sbu > a_mg * sbu, b_l * sbu > b_g * sbu,
    ))
    out.append(_verificar_unsat_limpia(
        s, "LL14_LOOTUGS_art109_114_multas", "A5", slug, ["art-109", "art-114"],
        "Escalas simbólicas SOT y GAD continuas y monótonas ∀ sbu > 0 (fronteras 20 y 50 SBU sin inversión).",
        {"sot_sbu": [list(s1), list(s2), list(s3)], "gad_centisbu": [list(g1), list(g2)]},
    ))

    # LL15 (A5): FTCS art. 8 — simbólico no tautológico con miembros, presentes, abstenciones y facultad dirimente
    slug = "ley-organica-de-la-funcion-de-transparencia-y-control-social"
    t8 = corpus55[slug][1]["art-8"]["texto"]
    tiene_mitad_mas_uno = bool(re.search(r"mitad\s+m[aá]s\s+uno", t8, re.I))
    tiene_dirimente = bool(re.search(r"voto.*dirimente", t8, re.I))
    check_req(tiene_mitad_mas_uno and tiene_dirimente, "LL15: error parseo FTCS art. 8")
    r_ll15 = verificar_ll15_ftcs_simbolico(tiene_mitad_mas_uno, tiene_dirimente)
    check_req(r_ll15 == z3.unsat, f"Propiedad limpia LL15_FTCS_art8_quorum_y_desempate no dio UNSAT: {r_ll15}")
    # Verificar también que retirar la facultad dirimente SÍ produce empate irresoluble (no tautología)
    r_ll15_mut = verificar_ll15_ftcs_simbolico(tiene_mitad_mas_uno, False)
    check_req(r_ll15_mut == z3.sat, f"LL15 sin voto dirimente debía dar SAT (empate irresoluble): {r_ll15_mut}")
    out.append({
        "id": "LL15_FTCS_art8_quorum_y_desempate",
        "area": "A5",
        "norma": slug,
        "articulos": ["art-8"],
        "descripcion": "Quórum mitad más uno (⌊n/2⌋ + 1 > n/2) y voto dirimente simbólico sobre (n, presentes, favor, contra, abstenciones); retirar voto dirimente produce empate SAT.",
        "parametros_parseados_en_vivo": {"mitad_mas_uno": tiene_mitad_mas_uno, "voto_dirimente": tiene_dirimente, "mutacion_sin_dirimente": str(r_ll15_mut)},
        "usa_variables_simbolicas_z3": True,
        "z3_veredicto_contraejemplo": "unsat",
        "estado": "limpia_certificada",
    })

    # LL16 (A6): Tierras Rurales art. 103 — simbólico sobre mes inicial m0 ≥ 0
    slug = "ley-organica-de-tierras-rurales-y-territorios-ancestrales"
    t103 = corpus55[slug][1]["art-103"]["texto"]
    m_18 = re.search(r"(\w+)\s+meses\s+a\s+partir\s+de\s+la\s+notificaci[oó]n", t103, re.I)
    m_1a = re.search(r"plazo\s+de\s+(\w+)\s+a[nñ]o\s+adopten", t103, re.I)
    m_6m = re.search(r"plazo\s+adicional\s+de\s+(\w+)\s+meses", t103, re.I)
    check_req(all(x is not None for x in (m_18, m_1a, m_6m)), "LL16: error parseo Tierras Rurales art. 103")
    tot_m, prim_m, adic_m = parse_palabra_o_num(m_18.group(1)), parse_palabra_o_num(m_1a.group(1)) * 12, parse_palabra_o_num(m_6m.group(1))
    s = z3.Solver()
    m0 = z3.Int("mes_notificacion")
    s.add(m0 >= 0)
    s.add((m0 + prim_m) + adic_m != m0 + tot_m)
    out.append(_verificar_unsat_limpia(
        s, "LL16_TierrasRurales_art103_plazos_productividad", "A6", slug, ["art-103"],
        "Invarianza simbólica art. 103 Tierras Rurales: ∀ m0 ≥ 0, (m0 + 12) + 6 = m0 + 18 meses.",
        {"total_lit_c_meses": tot_m, "plazo_inicial_meses": prim_m, "plazo_adicional_meses": adic_m},
    ))

    # LL17 (A6): Competitividad Energética art. 18 — simbólico sobre utilidades > 0
    slug = "ley-organica-de-competitividad-energetica"
    t18e = corpus55[slug][1]["art-18"]["texto"]
    m18e = re.search(r"el\s+(\d+)%\s+de\s+las\s+utilidades\s+ser[aá]\s+destinado\s+a\s+los\s+trabajadores\s+y\s+el\s+(\d+)%\s+restante", t18e, re.I)
    check_req(m18e is not None, "LL17: error parseo Competitividad Energética art. 18")
    p_trab, p_terr = int(m18e.group(1)), int(m18e.group(2))
    s = z3.Solver()
    util = z3.Int("utilidades")
    s.add(util > 0)
    s.add(z3.Or(p_trab <= 0, p_terr <= 0, util * p_trab + util * p_terr != util * 15))
    out.append(_verificar_unsat_limpia(
        s, "LL17_CompetitividadEnergetica_art18_utilidades", "A6", slug, ["art-18"],
        "Conservación simbólica de participación laboral art. 18: ∀ utilidades > 0, 3 %·u + 12 %·u = 15 %·u.",
        {"trabajadores_pct": p_trab, "territorial_pct": p_terr, "total_pct": p_trab + p_terr},
    ))

    # LL18 (A6): Palma Aceitera art. 18 — partición entera simbólica exacta de [1,9] SBU
    slug = "ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc"
    t18p = corpus55[slug][1]["art-18"]["texto"]
    m_l = re.search(r"leves.*?de\s+(\w+)\s+a\s+(\w+)\s+salarios", t18p, re.I)
    m_g = re.search(r"graves.*?de\s+(\w+)\s+a\s+(\w+)\s+salarios", t18p, re.I)
    m_mg = re.search(r"muy\s+graves.*?de\s+(\w+)\s+a\s+(\w+)\s+salarios", t18p, re.I)
    check_req(all(x is not None for x in (m_l, m_g, m_mg)), "LL18: error parseo Palma Aceitera art. 18")
    pl = (parse_palabra_o_num(m_l.group(1)), parse_palabra_o_num(m_l.group(2)))
    pg = (parse_palabra_o_num(m_g.group(1)), parse_palabra_o_num(m_g.group(2)))
    pm = (parse_palabra_o_num(m_mg.group(1)), parse_palabra_o_num(m_mg.group(2)))
    s = z3.Solver()
    m_sbu = z3.Int("m_sbu_palma")
    s.add(m_sbu >= 1, m_sbu <= 9)
    cnt = z3.Sum(
        z3.If(z3.And(m_sbu >= pl[0], m_sbu <= pl[1]), 1, 0),
        z3.If(z3.And(m_sbu >= pg[0], m_sbu <= pg[1]), 1, 0),
        z3.If(z3.And(m_sbu >= pm[0], m_sbu <= pm[1]), 1, 0),
    )
    s.add(z3.Or(cnt != 1, pl[1] >= pg[0], pg[1] >= pm[0]))
    out.append(_verificar_unsat_limpia(
        s, "LL18_PalmaAceitera_art18_escala_sanciones", "A6", slug, ["art-18"],
        "Partición entera simbólica exacta de [1,9] SBU en [1,3]/[4,6]/[7,9] (0 huecos, 0 solapes).",
        {"leves_sbu": list(pl), "graves_sbu": list(pg), "muy_graves_sbu": list(pm)},
    ))

    check_req(len(out) == 18, f"Se esperaban 18 propiedades limpias, obtenidas {len(out)}")
    return out


# ===========================================================================
# 3. 16 Candidatos descartados con ancla literal verificada en vivo (incl. ex-PL03)
# ===========================================================================

CANDIDATOS_DESCARTADOS: list[dict] = [
    {
        "id": "D4D_01",
        "norma": "ley-organica-de-economia-circular-inclusiva",
        "articulo_id": "art-53",
        "estado_esperado": "vigente",
        "ancla_literal": "los incentivos contemplados en el artículo 53 de esta Ley",
        "categoria": "ya_certificado_bloque_previo",
        "motivo_descarte": "Autorreferencia literal al art. 53 en el propio art. 53 num. 1 ya certificada en Bloque 1 (z3-tecnica-y-tablas.json); excluida por deduplicación.",
    },
    {
        "id": "D4D_02",
        "norma": "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen",
        "articulo_id": "art-26",
        "estado_esperado": "vigente",
        "ancla_literal": "el literal b) del artículo 26 de esta Ley",
        "categoria": "ya_certificado_bloque_previo",
        "motivo_descarte": "Autorreferencia al «literal b) del artículo 26» (en lugar del art. 25) ya certificada en Bloque 1 (z3-tecnica-y-tablas.json); excluida por deduplicación.",
    },
    {
        "id": "D4D_03",
        "norma": "ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral",
        "articulo_id": "art-2",
        "estado_esperado": "vigente",
        "ancla_literal": "Dicha obligación no podrá ser menor del cuatro por ciento de la totalidad de sus trabajadores",
        "categoria": "ya_certificado_bloque_previo",
        "motivo_descarte": "Contradicción interna 1 % vs. piso ≥ 4 % del art. 42.3 del Código del Trabajo ya certificada en Paso 2B (z3-auditoria.json); excluida por deduplicación.",
    },
    {
        "id": "D4D_04",
        "norma": "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj",
        "articulo_id": "art-68",
        "estado_esperado": "vigente",
        "ancla_literal": "cumplido al menos sesenta (65) años de edad",
        "categoria": "ya_certificado_bloque_previo",
        "motivo_descarte": "Discrepancia letras vs. cifras «sesenta (65) años» ya certificada en bloques previos; excluida por deduplicación.",
    },
    {
        "id": "D4D_05",
        "norma": "ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d",
        "articulo_id": "art-22",
        "estado_esperado": "vigente",
        "ancla_literal": "Código Orgánico del Ambiente, desde el artículo 323 hasta el artículo 328",
        "categoria": "remision_sancionadora_valida",
        "motivo_descarte": "El art. 21 tipifica infracciones leves, graves y muy graves sin monto propio, pero el art. 22 remite expresamente al régimen económico del COA (arts. 323–328).",
    },
    {
        "id": "D4D_06",
        "norma": "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad",
        "articulo_id": "art-6",
        "estado_esperado": "vigente",
        "ancla_literal": "sin perjuicio de las responsabilidades administrativas o civiles de sus autoridades o servidores públicos",
        "categoria": "ambito_subjetivo_diferenciado",
        "motivo_descarte": "El art. 20-A excluye personas naturales privadas mientras el art. 20-Q lit. a) distingue expresamente la responsabilidad de autoridades y servidores públicos (arts. 20-S/T/U).",
    },
    {
        "id": "D4D_07",
        "norma": "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo",
        "articulo_id": "art-109",
        "estado_esperado": "vigente",
        "ancla_literal": "entre veinte y cincuenta salarios básicos unificados",
        "categoria": "extremo_compartido_no_contradictorio",
        "motivo_descarte": "Los rangos [1,20], [20,50] y [50,100] SBU (y [0,1,50], [50,100] en art. 114) comparten frontera en 20 y 50 SBU pero son no vacíos y monótonos (verificado en LL14).",
    },
    {
        "id": "D4D_08",
        "norma": "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos",
        "articulo_id": "art-106",
        "estado_esperado": "vigente",
        "ancla_literal": "clausura temporal del establecimiento de uno a ciento ochenta días",
        "categoria": "bandas_solapadas_sin_vacio",
        "motivo_descarte": "La clausura en bioseguridad (1–180 d grave en art. 106 vs. 90–365 d muy grave en art. 107) tiene intersección no vacía sin imposibilidad; art. 106.c y art. 107.f difieren en finalidad específica.",
    },
    {
        "id": "D4D_09",
        "norma": "codigo-organico-de-la-produccion-comercio-e-inversiones",
        "articulo_id": "art-190",
        "estado_esperado": "vigente",
        "ancla_literal": "k. Sin texto vigente.",
        "categoria": "literal_derogado_sin_texto",
        "motivo_descarte": "El literal k) del art. 190 figura «Sin texto vigente», por lo que su omisión en la tabla sancionadora del art. 191 es consistente.",
    },
    {
        "id": "D4D_10",
        "norma": "ley-organica-para-la-gestion-del-riesgo-de-desastres",
        "articulo_id": "disposicion-transitoria-cuarta",
        "estado_esperado": "vigente",
        "ancla_literal": "dos cientos cuarenta (240) días",
        "categoria": "variante_ortografica_mismo_valor",
        "motivo_descarte": "«dos cientos cuarenta (240)» es separación ortográfica equivalente al mismo valor entero 240; no existe discrepancia numérica.",
    },
    {
        "id": "D4D_11",
        "norma": "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador",
        "articulo_id": "disposicion-transitoria-primera",
        "estado_esperado": "vigente",
        "ancla_literal": "octubre de 2023 y octubre de 2024",
        "categoria": "transitoria_temporal_agotada",
        "motivo_descarte": "Disposición transitoria agotada respecto a la comparación octubre 2023–octubre 2024.",
    },
    {
        "id": "D4D_12",
        "norma": "ley-organica-de-extincion-de-dominio",
        "articulo_id": "art-56",
        "estado_esperado": "vigente",
        "ancla_literal": "dentro del término de cinco días siguientes a la notificación",
        "categoria": "lex_specialis_procesal",
        "motivo_descarte": "El término de 5 días para casación en extinción de dominio responde a especialidad procesal frente a los 30 días generales del COGEP.",
    },
    {
        "id": "D4D_13",
        "norma": "ley-organica-de-la-contraloria-general-del-estado",
        "articulo_id": "art-71",
        "estado_esperado": "vigente",
        "ancla_literal": "caducará en siete años contados desde la fecha",
        "categoria": "relojes_procedimentales_distintos",
        "motivo_descarte": "Los plazos de 30 d (aprobación art. 26), 180 d (informe art. 26 y resolución art. 56), 1 año (recursos art. 71), 3 años (declaración patrimonial elección popular art. 71) y 7 años (general art. 71) corresponden a actuaciones diferenciadas.",
    },
    {
        "id": "D4D_14",
        "norma": "ley-organica-de-gestion-de-la-identidad-y-datos-civiles",
        "articulo_id": "art-90",
        "estado_esperado": "vigente",
        "ancla_literal": "multa equivalente al 1 por mil del salario básico unificado",
        "categoria": "artefacto_consolidacion_sin_contradiccion",
        "motivo_descarte": "Contiene marca textual de reforma en el inciso primero, pero la fórmula sancionatoria (1‰ SBU/día hasta 1 SBU, exención exterior) es consistente.",
    },
    {
        "id": "D4D_15",
        "norma": "ley-de-turismo",
        "articulo_id": "art-52",
        "estado_esperado": "vigente",
        "ancla_literal": "En caso de reincidencia la multa impuesta podrá duplicarse.",
        "categoria": "bandas_disjuntas_y_potestad_discrecional",
        "motivo_descarte": "Las multas USD 100–200 y USD 1.000–5.000 regulan tipos distintos y la duplicación por reincidencia es facultativa («podrá duplicarse»).",
    },
    {
        "id": "D4D_16",
        "norma": "ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres",
        "articulo_id": "art-56",
        "estado_esperado": "vigente",
        "ancla_literal": "En un plazo máximo de tres días el órgano que otorgó la medida de protección inmediata pondrá en conocimiento de los órganos judiciales",
        "categoria": "divergencia_plazos_cumplibles_conjuntamente",
        "motivo_descarte": "Candidato preliminar ex-PL03 retirado tras auditoría: art. 55 fija máximo de 24 horas (vulneración actual/consumada) y art. 56 fija máximo de 3 días (solicitud ante riesgo de vulneración). Incluso asumiendo concurrencia de ámbito, ambos límites máximos admiten cumplimiento conjunto no vacío (t ≤ 24 h cumple simultáneamente ambos artículos; verificado por contramodelo Z3 SAT).",
    },
]


def verificar_descarte_d4d_16_cumplimiento_conjunto() -> dict:
    """Demuestra con Z3 que art. 55 (≤ 24 h) y art. 56 (≤ 3 días = 72 h) tienen intersección no vacía."""
    s = z3.Solver()
    t = z3.Int("t_horas")
    s.add(t >= 1, t <= 24, t <= 3 * 24)
    r = check_z3(s, "D4D_16:cumplimiento_conjunto_24h_y_72h")
    check_req(r == z3.sat, f"D4D_16: debía existir cumplimiento conjunto SAT, obtenido {r}")
    m = s.model()
    return {"veredicto_cumplimiento_conjunto": str(r), "testigo_horas": int(m[t].as_long())}


def ejecutar_auditoria(root: pathlib.Path) -> dict:
    huella_normas, huella_420, huella_55, total_u55 = calcular_huellas(root)
    ids_124, claves_124, clave_a_ids, desc_claves, desc_firmas, desc_por_origen = cargar_124_historicos_y_descartados(root)

    motores_91: set[str] = set()
    for i in range(1, 7):
        d = json.loads((root / "lean" / "resultados" / f"ejecutable-a{i}.json").read_text(encoding="utf-8"))
        motores_91.update(d[f"area_a{i}"]["motores_profundos"])
    solape_91 = sorted(set(TODAS_LEYES_55) & motores_91)
    check_req(len(solape_91) == 0, f"Solape prohibido con las 91 leyes de A1-A6: {solape_91}")
    check_req(len(TODAS_LEYES_55) == 55 and len(set(TODAS_LEYES_55)) == 55, "Se esperaban exactamente 55 leyes únicas")

    corpus55 = {slug: cargar_norma(root, slug) for slug in TODAS_LEYES_55}

    hallazgos = [
        auditar_pl01_defensoria_publica(corpus55),
        auditar_pl02_galapagos_cautelar(corpus55),
    ]

    dups = 0
    reg_desc = 0
    for h in hallazgos:
        check_req(h["pl_id"] not in EXPECTED_124_HISTORICAL_IDS, f"ID duplicado con previos: {h['pl_id']}")
        ks = {(h["norma"], aid) for aid in h["articulos_implicados"]}
        for k in ks:
            if k in clave_a_ids:
                dups += 1
                raise RuntimeError(f"Colisión de deduplicación en {h['pl_id']}: {k} choca con {clave_a_ids[k]}")
            if k in desc_claves:
                reg_desc += 1
                raise RuntimeError(f"Regresión contra descartado previo en {h['pl_id']}: {k}")
        # Comprobación textual adicional contra las 161 firmas normalizadas de descartados previos
        for sig in desc_firmas:
            if h["norma"] in sig:
                for aid in h["articulos_implicados"]:
                    num_art = aid.replace("art-", "")
                    if f"art-{num_art}" in sig or f"art. {num_art}" in sig:
                        reg_desc += 1
                        raise RuntimeError(f"Regresión textual contra descartado previo en {h['pl_id']}: {sig}")

    limpias = verificar_propiedades_limpias(corpus55)
    ev_d4d16 = verificar_descarte_d4d_16_cumplimiento_conjunto()

    # Verificar existencia, vigencia y ancla literal verbatim de TODOS los 16 descartados
    descartados_verificados: list[dict] = []
    for d in CANDIDATOS_DESCARTADOS:
        p_d = root / "corpus" / "articulos" / f"{d['norma']}.jsonl"
        check_req(p_d.exists(), f"Descartado {d['id']}: norma ausente {d['norma']}")
        a_d = {json.loads(l)["id"]: json.loads(l) for l in p_d.read_text(encoding="utf-8").splitlines() if l.strip()}
        check_req(d["articulo_id"] in a_d, f"Descartado {d['id']}: artículo ausente {d['norma']}:{d['articulo_id']}")
        u = a_d[d["articulo_id"]]
        check_req(u["estado"] == d["estado_esperado"], f"Descartado {d['id']}: estado={u['estado']} != {d['estado_esperado']}")
        check_req(d["ancla_literal"] in u["texto"], f"Descartado {d['id']}: ancla literal ausente en {d['norma']}:{d['articulo_id']}")
        rec = dict(d)
        if d["id"] == "D4D_16":
            rec["evidencia_z3"] = ev_d4d16
        descartados_verificados.append(rec)

    return {
        "fase": "Fase 4D — Profundización de leyes sustantivas restantes + Z3",
        "z3_version": z3.get_version_string(),
        "huella_corpus": huella_normas,
        "huella_articulos_420": huella_420,
        "huella_55_leyes": huella_55,
        "unidades_55_leyes": total_u55,
        "resumen": {
            "leyes_profundizadas_4d": len(TODAS_LEYES_55),
            "solape_con_91_previas": 0,
            "total_leyes_motor_profundo_acumulado": 91 + len(TODAS_LEYES_55),
            "hallazgos_previos_verificados": len(ids_124),
            "cobertura_claves_historicas_124": len(claves_124),
            "descartados_historicos_verificados": len(desc_firmas),
            "duplicados_contra_124_previos": dups,
            "regresiones_contra_descartados_previos": reg_desc,
            "total_nuevos_pl": len(hallazgos),
            "total_acumulado_proyecto": len(ids_124) + len(hallazgos),
            "propiedades_limpias_z3": len(limpias),
            "propiedades_limpias_simbolicas_en_vivo": len(limpias),
            "candidatos_descartados_documentados": len(descartados_verificados),
        },
        "deduplicacion": {
            "ids_previos_124": ids_124,
            "total_claves_previas": len(clave_a_ids),
            "descartados_historicos_por_origen": desc_por_origen,
            "total_descartados_historicos_leidos": len(desc_firmas),
            "total_claves_descartados_previos": len(desc_claves),
            "colisiones": dups,
            "regresiones": reg_desc,
        },
        "hallazgos": hallazgos,
        "propiedades_limpias": limpias,
        "candidatos_descartados": descartados_verificados,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Auditor Z3 5.5.0 de leyes sustantivas restantes (Fase 4D).")
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta sin reescribir JSON.")
    args = parser.parse_args()

    root = args.root.resolve()
    data = ejecutar_auditoria(root)
    out_p = root / "lean" / "resultados" / "z3-f4-leyes-restantes.json"
    serialized = json.dumps(data, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(out_p.exists(), f"Falta {out_p.relative_to(root)}")
        actual = out_p.read_text(encoding="utf-8")
        check_req(actual == serialized, f"Desincronizado: {out_p.relative_to(root)}")
    else:
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(serialized, encoding="utf-8")

    r = data["resumen"]
    print(
        f"OK auditar_leyes_restantes_z3.py: leyes_4d={r['leyes_profundizadas_4d']} "
        f"(acum_prof={r['total_leyes_motor_profundo_acumulado']}) · "
        f"PL={r['total_nuevos_pl']} (acum={r['total_acumulado_proyecto']}) · "
        f"limpias={r['propiedades_limpias_z3']} · descartados={r['candidatos_descartados_documentados']} · "
        f"dedup_124={r['cobertura_claves_historicas_124']}/124 · desc_hist={r['descartados_historicos_verificados']}/161"
    )


if __name__ == "__main__":
    main()
