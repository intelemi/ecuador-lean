#!/usr/bin/env python3
"""Auditor determinista 420/420 de cruces inter-área, definiciones y solapamientos sancionatorios (Fase 4B).

Lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl` y los JSON certificados
previos en `lean/resultados/` (para asignación de áreas A1–A6 y deduplicación obligatoria contra
los 120/120 hallazgos previos: 97 de Bloques 1–3 + 23 RM01–RM23 de Bloque 4A).

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - Control estricto de `z3.unknown` (falla explícitamente si el solver devuelve unknown).
  - Separación explícita entre: (1) barrido de señales sobre 420 leyes / 31.380 unidades en 4 frentes
    (trazabilidad bilateral exigida para ambos lados de cada hallazgo), (2) catálogo curado de 39
    candidatos evaluados (2 certificados + 37 descartados con motivo exacto) y (3) certificación
    dirigida con Z3 5.5.0 y Lean 4.
  - Huella determinista tanto de `corpus/normas.jsonl` como del contenido completo de los 420 archivos
    `corpus/articulos/*.jsonl` y de los archivos implicados.
  - Parseo en vivo y exhaustivo de parámetros, exclusividad y catálogos directamente desde el texto
    literal JSONL (incluyendo escaneo completo de `COA art. 219` y `art. 42` para detectar cualquier
    habilitación o excepción adicional).
  - Mutaciones y contramutaciones independientes en Z3 5.5.0 con fórmulas distintas de la base (0
    tautologías) y reporte fiel de veredictos (`SAT` de testigo contradictorio vs. `UNSAT` de
    exclusión de catálogo cerrado).
  - Extractor único compartido de los 120 IDs históricos y sus 67 pares inter-ley (incluyendo
    `z3-tecnica-y-tablas.json`), consumido directamente por el generador Lean 4.
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML:
    `lean/resultados/z3-f4-cruces-interarea.json`.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_cruces_interarea.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_cruces_interarea.py --verificar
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
RES_DIR = ROOT / "lean" / "resultados"
OUT_JSON = RES_DIR / "z3-f4-cruces-interarea.json"

ESTADOS_ACTIVOS = frozenset({"vigente", "modulado"})

EXPECTED_120_HISTORICAL_IDS: frozenset[str] = frozenset({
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
})

PALABRAS_NUM: dict[str, int] = {
    "cero": 0, "un": 1, "uno": 1, "una": 1,
    "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5,
    "seis": 6, "siete": 7, "ocho": 8, "nueve": 9,
    "diez": 10, "once": 11, "doce": 12, "trece": 13,
    "catorce": 14, "quince": 15, "dieciseis": 16, "dieciséis": 16,
    "dieciocho": 18, "veinte": 20, "veinticuatro": 24,
    "treinta": 30, "cuarenta": 40, "cuarenta y ocho": 48,
    "cincuenta": 50, "sesenta": 60,
}

# Catálogo canónico de recursos administrativos reconocibles al parsear COA art. 219 / LOPD art. 138
PATRONES_RECURSOS_ADMIN: tuple[tuple[str, re.Pattern[str]], ...] = (
    ("apelacion", re.compile(r"\bapelaci[oó]n\b", re.I)),
    ("extraordinario_revision", re.compile(r"\bextraordinario\s+de\s+revisi[oó]n\b", re.I)),
    ("reposicion", re.compile(r"\breposici[oó]n\b", re.I)),
    ("reconsideracion", re.compile(r"\breconsideraci[oó]n\b", re.I)),
    ("queja", re.compile(r"\brecurso\s+de\s+queja\b", re.I)),
)


def check_req(cond: bool, msg: str) -> None:
    """Guarda determinista inmune a `python3 -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(f"ERROR Fase 4B cruces inter-área: {msg}")


def check_z3(solver: z3.Solver, contexto: str) -> str:
    """Distingue sat, unsat y unknown; falla explícitamente ante unknown."""
    r = solver.check()
    if r == z3.sat:
        return "SAT"
    if r == z3.unsat:
        return "UNSAT"
    raise RuntimeError(f"Z3 devolvió unknown en {contexto}: {solver.reason_unknown()}")


def parse_num_token(tok: str) -> int:
    s = re.sub(r"\s+", " ", tok.strip().lower())
    if s.isdigit():
        return int(s)
    check_req(s in PALABRAS_NUM, f"Token numérico no reconocido: {tok!r}")
    return PALABRAS_NUM[s]


def cargar_corpus(root: pathlib.Path):
    normas_p = root / "corpus" / "normas.jsonl"
    huella_normas = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    normas = [
        json.loads(line)
        for line in normas_p.read_text(encoding="utf-8").splitlines()
        if line.strip()
    ]
    check_req(len(normas) == 420, f"Se esperaban 420 normas, encontradas {len(normas)}")
    normas_by_slug = {n["slug"]: n for n in normas}
    articulos: dict[str, list[dict]] = {}
    art_map: dict[str, dict[str, dict]] = {}
    art_idx: dict[str, dict[str, int]] = {}
    total_unidades = 0
    h_arts_all = hashlib.sha256()
    for n in normas:
        slug = n["slug"]
        raw_bytes = (root / "corpus" / "articulos" / f"{slug}.jsonl").read_bytes()
        h_arts_all.update(slug.encode("utf-8"))
        h_arts_all.update(b"\0")
        h_arts_all.update(raw_bytes)
        h_arts_all.update(b"\0")
        arts = [
            json.loads(line)
            for line in raw_bytes.decode("utf-8").splitlines()
            if line.strip()
        ]
        total_unidades += len(arts)
        articulos[slug] = arts
        art_map[slug] = {u["id"]: u for u in arts}
        art_idx[slug] = {u["id"]: i for i, u in enumerate(arts)}
    check_req(total_unidades == 31380, f"Se esperaban 31380 unidades, encontradas {total_unidades}")
    huella_articulos_420 = h_arts_all.hexdigest()[:12]

    slug_to_area: dict[str, str] = {}
    for i in range(1, 7):
        d = json.loads((root / "lean" / "resultados" / f"ejecutable-a{i}.json").read_text(encoding="utf-8"))
        sec = d[f"area_a{i}"]
        entries = sec.get("normas") or sec.get("normas_area") or []
        for rec in entries:
            s = rec["slug"] if isinstance(rec, dict) else rec
            slug_to_area[s] = f"A{i}"
    check_req(len(slug_to_area) == 420, f"Mapeo de áreas incompleto: {len(slug_to_area)} != 420")
    return (
        huella_normas,
        huella_articulos_420,
        normas,
        normas_by_slug,
        articulos,
        art_map,
        art_idx,
        slug_to_area,
    )


# ---------------------------------------------------------------------------
# Extractor único compartido de los 120/120 históricos y sus 67 pares inter-ley
# ---------------------------------------------------------------------------

def _extraer_pares_objeto(obj: dict) -> set[tuple[str, str]]:
    pares: set[tuple[str, str]] = set()
    norma_u = obj.get("norma")
    art_u = obj.get("articulo_id")
    if isinstance(norma_u, str) and isinstance(art_u, str):
        pares.add((norma_u, art_u))
    if isinstance(norma_u, str):
        for k in ("origen_id", "destino_id"):
            v = obj.get(k)
            if isinstance(v, str):
                pares.add((norma_u, v))
        nodos = obj.get("nodos")
        if isinstance(nodos, list):
            for n in nodos:
                if isinstance(n, str):
                    pares.add((norma_u, n))
    for nk, ak in (("origen_norma", "origen_id"), ("destino_norma", "destino_id")):
        nv = obj.get(nk)
        av = obj.get(ak)
        if isinstance(nv, str) and isinstance(av, str):
            pares.add((nv, av))
    for k in (
        "norma_a", "norma_b", "cota_a", "cota_b", "rango_a", "rango_b",
        "regla_a", "regla_b", "origen", "destino", "lado_a", "lado_b",
    ):
        sub = obj.get(k)
        if isinstance(sub, dict) and isinstance(sub.get("norma"), str):
            sa = sub.get("articulo_id") or sub.get("id")
            if isinstance(sa, str):
                pares.add((sub["norma"], sa))
        elif isinstance(sub, str) and k in ("norma_a", "norma_b"):
            aa = obj.get("articulo_a" if k == "norma_a" else "articulo_b")
            if isinstance(aa, str):
                pares.add((sub, aa))
    for cita in obj.get("citas", []) or []:
        if isinstance(cita, dict) and isinstance(cita.get("norma"), str) and isinstance(cita.get("articulo_id"), str):
            pares.add((cita["norma"], cita["articulo_id"]))
    normas_l = obj.get("normas")
    for entry in obj.get("articulos", []) or []:
        if isinstance(entry, str) and ":" in entry:
            ns, as_ = entry.split(":", 1)
            pares.add((ns, as_))
        elif isinstance(entry, str) and isinstance(normas_l, list) and len(normas_l) == 1:
            pares.add((normas_l[0], entry))
    return pares


def cargar_120_historicos_y_pares_interley(
    root: pathlib.Path,
) -> tuple[dict[str, set[tuple[str, str]]], list[tuple[str, str, str, str]]]:
    """Carga los 120/120 hallazgos previos (incluyendo `z3-tecnica-y-tablas.json`) y deriva
    el conjunto completo y determinista de pares inter-ley (`norma_1 != norma_2`) presentes."""
    res_dir = root / "lean" / "resultados"
    pares_hist: dict[str, set[tuple[str, str]]] = {}

    def _reg(hid: str, obj: dict) -> None:
        check_req(hid not in pares_hist, f"ID histórico duplicado al cargar: {hid}")
        ps = _extraer_pares_objeto(obj)
        check_req(len(ps) >= 1, f"Hallazgo histórico {hid} sin pares (norma, articulo_id)")
        pares_hist[hid] = ps

    d1 = json.loads((res_dir / "z3-auditoria.json").read_text(encoding="utf-8"))
    for p in d1["pares"]:
        if p["id"].startswith("R"):
            _reg(p["id"], p)
    for d in d1["discrepancias_letras_cifras"]:
        _reg(d["id"], d)
    for t in d1["tablas_tramos"]:
        if t["id"] == "T06":
            _reg(t["id"], t)

    d2 = json.loads((res_dir / "z3-tecnica-y-tablas.json").read_text(encoding="utf-8"))
    for key in (
        "tablas_escalas_defectos",
        "letras_cifras_nuevas",
        "referencias_circulares",
        "citas_relativas_rotas",
        "citas_subunidad_rotas",
        "deps_explicitas_inconstitucional",
        "deps_explicitas_derogado",
    ):
        for item in d2[key]:
            _reg(item["id"], item)

    d3 = json.loads((res_dir / "z3-contradicciones.json").read_text(encoding="utf-8"))
    for key in ("familia_a_cuantitativas", "familia_b_deonticas", "familia_d_competencia"):
        for item in d3[key]:
            _reg(item["id"], item)

    d4 = json.loads((res_dir / "ejecutable-a1.json").read_text(encoding="utf-8"))
    for item in d4["area_a1"]["anomalias_nuevas"]:
        _reg(item["id"], item)

    for fn in (
        "z3-a2-anomalias.json",
        "z3-a3-anomalias.json",
        "z3-a4-anomalias.json",
        "z3-a5-anomalias.json",
        "z3-a6-anomalias.json",
    ):
        dj = json.loads((res_dir / fn).read_text(encoding="utf-8"))
        for item in dj["anomalias"]:
            _reg(item["id"], item)

    d5 = json.loads((res_dir / "z3-f4-remisiones.json").read_text(encoding="utf-8"))
    for item in d5["hallazgos"]:
        _reg(item["id"], item)

    check_req(
        len(pares_hist) == 120 and set(pares_hist.keys()) == EXPECTED_120_HISTORICAL_IDS,
        f"IDs históricos != 120: sobran={sorted(set(pares_hist) - EXPECTED_120_HISTORICAL_IDS)} "
        f"faltan={sorted(EXPECTED_120_HISTORICAL_IDS - set(pares_hist))}",
    )

    pares_interley: set[tuple[str, str, str, str]] = set()
    for pts in pares_hist.values():
        pts_sorted = sorted(pts)
        for i in range(len(pts_sorted)):
            for j in range(i + 1, len(pts_sorted)):
                n1, a1 = pts_sorted[i]
                n2, a2 = pts_sorted[j]
                if n1 != n2:
                    pares_interley.add((n1, a1, n2, a2))

    return pares_hist, sorted(pares_interley)


# ---------------------------------------------------------------------------
# Barrido de señales 420/420 en los 4 frentes inter-ley
# ---------------------------------------------------------------------------

def ejecutar_barrido_420_interarea(
    normas: list[dict], articulos: dict[str, list[dict]]
) -> tuple[dict, dict[str, set[tuple[str, str]]]]:
    rx_f1_penal = re.compile(
        r"\b(prisi[oó]n de|reclusi[oó]n|pena privativa de (?:la )?libertad|pena de prisi[oó]n|"
        r"expulsi[oó]n.{0,120}(?:diez|10|matrimonio|uni[oó]n de hecho)|deportad[oa].{0,40}cuarenta años)\b",
        re.I | re.S,
    )
    rx_f2_proc = re.compile(
        r"(recurso\s+de\s+(?:reposici[oó]n|apelaci[oó]n|revisi[oó]n)|clases\s+de\s+recursos|"
        r"impugnaci[oó]n\s+de\s+actos\s+administrativos|silencio\s+administrativo|"
        r"potestad\s+sancionadora.{0,80}prescri|tercer[ií]a\s+excluyente|t[eé]rminos\s+solo\s+pueden\s+fijarse)",
        re.I | re.S,
    )
    rx_f3_lab = re.compile(
        r"(licencia\s+(?:por\s+|de\s+)?(?:paternidad|maternidad|lactancia|adopci[oó]n)|"
        r"permiso\s+(?:por\s+|de\s+)?(?:paternidad|maternidad|lactancia|adopci[oó]n)|"
        r"cuatro\s+por\s+ciento|4\s*%.*discapacidad|discapacidad.*4\s*%|prescrip[a-z]+.*disciplin)",
        re.I | re.S,
    )
    rx_f4_def_sanc = re.compile(
        r"(se\s+(?:considera|entiende|entender[aá])\s+(?:como\s+|por\s+)?(?:persona\s+)?(?:niñ|adolescente|joven|adult|reincidencia|artesano|micro)|"
        r"porcentaje\s+de\s+inclusi[oó]n\s+laboral|tarifas?\s+(?:no\s+)?preferenciales|descuento\s+del\s+50\s*%|"
        r"salarios?\s+b[aá]sicos?\s+unificados?)",
        re.I | re.S,
    )

    inv: dict[str, set[tuple[str, str]]] = {
        "F1_coip_sectoriales": set(),
        "F2_cogep_coa_especiales": set(),
        "F3_losep_ct_regimenes": set(),
        "F4_definiciones_sanciones": set(),
    }
    unidades_vigentes = 0
    for n in normas:
        slug = n["slug"]
        for u in articulos[slug]:
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            unidades_vigentes += 1
            txt = u["texto"]
            uid = u["id"]
            if rx_f1_penal.search(txt):
                inv["F1_coip_sectoriales"].add((slug, uid))
            if rx_f2_proc.search(txt):
                inv["F2_cogep_coa_especiales"].add((slug, uid))
            if rx_f3_lab.search(txt):
                inv["F3_losep_ct_regimenes"].add((slug, uid))
            if rx_f4_def_sanc.search(txt):
                inv["F4_definiciones_sanciones"].add((slug, uid))

    metricas = {
        "normas_escaneadas": len(normas),
        "unidades_totales": sum(len(v) for v in articulos.values()),
        "unidades_activas_escaneadas": unidades_vigentes,
        "unidades_senales_por_frente": {k: len(v) for k, v in inv.items()},
        "normas_unicas_con_senales_por_frente": {
            k: len({s for s, _ in v}) for k, v in inv.items()
        },
        "total_unidades_senales_unicas": len(set().union(*inv.values())),
    }
    return metricas, inv


# ---------------------------------------------------------------------------
# Extractores exhaustivos en vivo desde texto literal del corpus
# ---------------------------------------------------------------------------

def _exigir_unidad(art_map, art_idx, slug: str, aid: str, ancla: str, ctx: str) -> tuple[dict, int]:
    check_req(slug in art_map and aid in art_map[slug], f"{ctx}: falta {slug}:{aid}")
    u = art_map[slug][aid]
    check_req(u["estado"] == "vigente", f"{ctx}: {slug}:{aid} no está vigente ({u['estado']})")
    check_req(ancla in u["texto"], f"{ctx}: ancla literal ausente en {slug}:{aid}: {ancla!r}")
    return u, art_idx[slug][aid]


def parsear_excepcion_familiar_coip61(texto: str) -> int:
    """Extrae en meses la antigüedad mínima de matrimonio/unión de hecho exigida en COIP art. 61 num. 2."""
    m = re.search(
        r"contraído matrimonio o registrada unión de hecho con una persona ecuatoriana.*?con al menos (\w+) \((\d+)\) años de anterioridad al cometimiento del delito",
        texto,
        re.I | re.S,
    )
    check_req(m is not None, "IX01_coip61: no se encontró el requisito de antigüedad mínima en COIP art. 61 num. 2")
    n_pal = parse_num_token(m.group(1))
    n_dig = int(m.group(2))
    check_req(n_pal == n_dig, f"IX01_coip61: discrepancia letras/cifras ({n_pal} != {n_dig})")
    return n_dig * 12


def parsear_excepcion_familiar_lomh147(texto: str) -> int:
    """Verifica que LOMH art. 147 inc. 2 exige únicamente anterioridad (> 0) sin umbral mínimo de años."""
    m_inc = re.search(
        r"No se dispondrá la expulsión en los casos en que la persona extranjera,\s*([^.\n]+haya contraído matrimonio[^.\n]*)\.",
        texto,
        re.I,
    )
    check_req(m_inc is not None, "IX01_lomh147: no se encontró el inciso segundo de excepción familiar en LOMH art. 147")
    clausula = m_inc.group(1)
    check_req("con anterioridad a la fecha del cometimiento de la infracción" in clausula.lower(),
              "IX01_lomh147: falta cláusula de simple anterioridad")
    # Si se inyectara un mínimo numérico de años/meses en el texto, debe extraerse dinámicamente
    m_min = re.search(r"con al menos (\w+)(?:\s*\((\d+)\))?\s*(años?|meses?)", clausula, re.I)
    if m_min is not None:
        val = int(m_min.group(2)) if m_min.group(2) else parse_num_token(m_min.group(1))
        return val * 12 if m_min.group(3).lower().startswith("año") else val
    return 0


def parsear_catalogo_recursos_coa(texto_219: str, texto_42: str) -> tuple[list[str], bool]:
    """Extrae exhaustivamente TODOS los recursos administrativos admitidos en COA art. 219 y
    verifica la cláusula de exclusividad absoluta en COA art. 42 (sensible a adiciones o excepciones)."""
    check_req("Se prevén los siguientes recursos:" in texto_219, "IX02_coa219: falta encabezado de clases de recursos")
    # Escaneo exhaustivo de TODO el artículo 219 para detectar cualquier recurso admitido/añadido
    recursos: list[str] = []
    for nombre, rx in PATRONES_RECURSOS_ADMIN:
        if rx.search(texto_219):
            recursos.append(nombre)
    check_req(len(recursos) >= 1, "IX02_coa219: no se reconoció ningún recurso administrativo")

    # Cláusula de exclusividad absoluta en COA art. 42 inc. final (sensible a eliminación o excepción expresa)
    tiene_exclusividad = bool(
        re.search(
            r"Para la impugnación de actos administrativos,\s*en vía administrativa.*?se aplicarán únicamente las normas previstas en este Código",
            texto_42,
            re.I | re.S,
        )
    )
    tiene_excepcion_discapacidad = bool(re.search(r"salvo.*discapacidad|excepto.*discapacidad", texto_42, re.I))
    exclusiva = tiene_exclusividad and not tiene_excepcion_discapacidad
    return sorted(recursos), exclusiva


def parsear_regla_unidades_termino_coa158(texto_158: str) -> list[str]:
    """Extrae dinámicamente las unidades válidas para términos en COA art. 158."""
    m = re.search(r"Los términos solo pueden fijarse en (\w+) y los plazos en meses o en años", texto_158, re.I)
    if m is not None:
        u = m.group(1).strip().lower()
        return ["dias"] if u in ("días", "dias") else [u]
    # Si se reformara para permitir horas y días
    unidades: list[str] = []
    if re.search(r"términos.*?\bd[ií]as\b", texto_158, re.I):
        unidades.append("dias")
    if re.search(r"términos.*?\bhoras\b", texto_158, re.I):
        unidades.append("horas")
    check_req(len(unidades) >= 1, "IX02_coa158: no se pudo determinar la unidad permitida para términos")
    return sorted(unidades)


def parsear_recurso_lopd138(texto_138: str) -> tuple[str, int, int, str]:
    """Extrae el tipo de recurso, el término de interposición (días) y el término de resolución (unidad y valor)."""
    m_rec = re.search(r"El recurso de (\w+)\s+debe proponerse en el término de (\w+) días", texto_138, re.I)
    check_req(m_rec is not None, "IX02_lopd138: no se encontró el recurso y término de interposición en LOPD art. 138")
    raw_rec = m_rec.group(1).strip().lower()
    norm_rec = (
        "reposicion" if raw_rec in ("reposición", "reposicion")
        else "apelacion" if raw_rec in ("apelación", "apelacion")
        else "reconsideracion" if raw_rec in ("reconsideración", "reconsideracion")
        else raw_rec
    )
    dias_interp = parse_num_token(m_rec.group(2))

    m_res = re.search(r"resolverá en el término de ([\w\s]+?)\s+(horas|días|dias)\b", texto_138, re.I)
    check_req(m_res is not None, "IX02_lopd138: no se encontró el término de resolución en LOPD art. 138")
    val_res = parse_num_token(m_res.group(1))
    unit_res = "horas" if m_res.group(2).lower().startswith("hora") else "dias"
    return norm_rec, dias_interp, val_res, unit_res


# ---------------------------------------------------------------------------
# Modelos Z3 5.5.0 sin tautologías (mutaciones y contramutaciones reales)
# ---------------------------------------------------------------------------

def _z3_ix01_excepcion_familiar(min_meses_coip: int, min_meses_lomh: int) -> dict:
    """Modela la incompatibilidad deóntica entre COIP art. 61 num. 2 (ordena expulsión si
    `meses_previos < min_meses_coip`) y LOMH art. 147 inc. 2 (prohíbe expulsión si
    `meses_previos > min_meses_lomh`) bajo el supuesto común estrictamente delimitado."""

    def _construir_consulta(
        m_coip: int,
        m_lomh: int,
        forzar_hijos_ec: bool | None,
        tag: str,
    ) -> tuple[str, dict | None]:
        s = z3.Solver()
        extr_cond = z3.Bool("es_extranjero_condenado")
        casado_ec = z3.Bool("casado_con_ecuatoriano")
        hijos_ec = z3.Bool("tiene_hijos_ecuatorianos")
        prot_int = z3.Bool("proteccion_internacional")
        delito_excl = z3.Bool("delito_excluido_art61")
        conmocion = z3.Bool("grave_conmocion_interna")
        meses = z3.Int("meses_previos_matrimonio")

        # Supuesto común estrictamente delimitado (P1-01)
        s.add(extr_cond == True)  # noqa: E712
        s.add(casado_ec == True)  # noqa: E712
        s.add(prot_int == False)  # noqa: E712
        s.add(delito_excl == False)  # noqa: E712
        s.add(conmocion == False)  # noqa: E712
        if forzar_hijos_ec is not None:
            s.add(hijos_ec == forzar_hijos_ec)
        s.add(meses >= 1, meses <= 60)

        # Excepción familiar en COIP art. 61 num. 2: hijos ecuatorianos OR (casado ∧ meses >= m_coip)
        excep_coip = z3.Or(hijos_ec, z3.And(casado_ec, meses >= m_coip))
        coip_ordena_expulsion = z3.And(extr_cond, z3.Not(prot_int), z3.Not(excep_coip))

        # Excepción familiar en LOMH art. 147 inc. 2: hijos ecuatorianos OR (casado ∧ meses > m_lomh)
        # (Si m_lomh > 0 por reforma/mutación, exige meses >= m_lomh; si m_lomh == 0, basta anterioridad meses > 0)
        cond_matr_lomh = (meses > 0) if m_lomh == 0 else (meses >= m_lomh)
        lomh_prohibe_expulsion = z3.And(extr_cond, z3.Not(conmocion), z3.Or(hijos_ec, z3.And(casado_ec, cond_matr_lomh)))

        # Contradicción deóntica: COIP ordena expulsión AND LOMH prohíbe expulsión
        s.add(coip_ordena_expulsion, lomh_prohibe_expulsion)
        res = check_z3(s, f"IX01:{tag}")
        if res == "SAT":
            mod = s.model()
            return res, {
                "meses_previos_matrimonio": mod.eval(meses).as_long(),
                "coip_ordena_expulsion": bool(mod.eval(coip_ordena_expulsion)),
                "lomh_prohibe_expulsion": bool(mod.eval(lomh_prohibe_expulsion)),
                "tiene_hijos_ecuatorianos": bool(mod.eval(hijos_ec)),
            }
        return res, None

    # 1. Base: existencia de testigo con mandato contradictorio (SAT)
    base_res, base_mod = _construir_consulta(min_meses_coip, min_meses_lomh, False, "base_contradiccion_deontica")
    check_req(base_res == "SAT" and base_mod is not None, "IX01: no existe testigo de contradicción deóntica")
    testigo_m = base_mod["meses_previos_matrimonio"]

    # 2. Mutación independiente A (condición fáctica legal): si el extranjero tiene hijos ecuatorianos,
    #    ambas normas prohíben la expulsión -> contradicción desaparece (UNSAT) con fórmulas distintas
    mut_hijos_res, _ = _construir_consulta(min_meses_coip, min_meses_lomh, True, "mutacion_con_hijos_ecuatorianos")
    check_req(mut_hijos_res == "UNSAT", "IX01: con hijos ecuatorianos no debería haber contradicción")

    # 3. Mutación independiente B (parámetro COIP relajado a 0 meses mientras LOMH mantiene > 0):
    #    sobre meses >= 1, (meses >= 0) y (meses > 0) son predicados distintos pero equivalentes -> UNSAT
    mut_param_res, _ = _construir_consulta(0, min_meses_lomh, False, "mutacion_coip_sin_minimo")
    check_req(mut_param_res == "UNSAT", "IX01: al eliminar mínimo de COIP la contradicción debe desaparecer")

    # 4. Contramutación independiente (distinta de la base 24 meses): fijar mínimo COIP en 12 meses (1 año)
    #    restaura contradicción deóntica (SAT) con un testigo propio en [1, 11]
    cm_meses = 12
    check_req(cm_meses != min_meses_coip, "IX01: contramutación debe diferir del parámetro base")
    cm_res, cm_mod = _construir_consulta(cm_meses, min_meses_lomh, False, "contramutacion_coip_12_meses")
    check_req(cm_res == "SAT" and cm_mod is not None, "IX01: contramutación de 12 meses no produjo testigo contradictorio")

    return {
        "tipo_modelo": "incompatibilidad_deontica_con_testigo_sat",
        "unidad": "meses_previos_matrimonio",
        "regla_coip": f"excepcion_matrimonio <=> meses >= {min_meses_coip}",
        "regla_lomh": "excepcion_matrimonio <=> meses > 0" if min_meses_lomh == 0 else f"excepcion_matrimonio <=> meses >= {min_meses_lomh}",
        "resultado_base": base_res,
        "testigo_contradictorio": base_mod,
        "testigo_meses": testigo_m,
        "mutacion_hijos_ecuatorianos": mut_hijos_res,
        "mutacion_coip_minimo_0": mut_param_res,
        "contramutacion_coip_12_meses": cm_res,
        "testigo_contramutacion_meses": cm_mod["meses_previos_matrimonio"],
    }


def _z3_ix02_exclusividad_y_unidades_coa(
    recursos_coa: list[str],
    exclusiva_coa: bool,
    recurso_lopd: str,
    unidades_coa: list[str],
    unidad_lopd: str,
) -> dict:
    """Modela (1) la exclusión del recurso creado en LOPD art. 138 frente al catálogo cerrado y
    exclusivo de COA arts. 42/219, y (2) el choque de unidad temporal (`horas` vs. `solo días`)
    entre LOPD art. 138 y COA art. 158, con mutaciones y contramutaciones distintas de la base."""
    check_req(exclusiva_coa, "IX02: COA art. 42 no establece cláusula de exclusividad absoluta")

    def _check_catalogo(permitidos: list[str], rec: str, excl: bool, tag: str) -> str:
        universo = sorted(set(permitidos) | {rec, "reconsideracion"})
        cod = {k: i for i, k in enumerate(universo)}
        s = z3.Solver()
        r = z3.Int("recurso")
        ex = z3.Bool("exclusiva")
        s.add(ex == excl)
        s.add(r == cod[rec])
        # Si es exclusiva, el recurso debe pertenecer al catálogo permitido; si no es exclusiva, se admite recurso externo
        s.add(z3.Implies(ex, z3.Or([r == cod[p] for p in permitidos])))
        return check_z3(s, f"IX02_cat:{tag}")

    def _check_unidad(unids_permitidas: list[str], unid_b: str, tag: str) -> str:
        universo = sorted(set(unids_permitidas) | {unid_b, "minutos"})
        cod = {k: i for i, k in enumerate(universo)}
        s = z3.Solver()
        u = z3.Int("unidad_termino")
        s.add(u == cod[unid_b])
        s.add(z3.Or([u == cod[p] for p in unids_permitidas]))
        return check_z3(s, f"IX02_unid:{tag}")

    # 1. Base: recurso de reposición excluido (UNSAT) + unidad 'horas' excluida (UNSAT)
    base_cat = _check_catalogo(recursos_coa, recurso_lopd, exclusiva_coa, "base_recurso_excluido")
    check_req(base_cat == "UNSAT", f"IX02: el recurso {recurso_lopd!r} está admitido en COA {recursos_coa}")
    base_unid = _check_unidad(unidades_coa, unidad_lopd, "base_unidad_horas_excluida")
    check_req(base_unid == "UNSAT", f"IX02: la unidad {unidad_lopd!r} está admitida en COA {unidades_coa}")

    # 2. Mutación independiente A: eliminar la cláusula de exclusividad de COA art. 42 -> SAT
    mut_no_excl = _check_catalogo(recursos_coa, recurso_lopd, False, "mutacion_sin_exclusividad")
    check_req(mut_no_excl == "SAT", "IX02: sin exclusividad el recurso debe ser compatible (SAT)")

    # 3. Mutación independiente B: incluir el recurso en COA art. 219 -> SAT
    mut_incluir = _check_catalogo(sorted(set(recursos_coa) | {recurso_lopd}), recurso_lopd, True, "mutacion_incluir_reposicion")
    check_req(mut_incluir == "SAT", "IX02: al incluir reposición en COA 219 debe volverse SAT")

    # 4. Mutación independiente C (unidades): permitir 'horas' en COA art. 158 -> SAT
    mut_unid = _check_unidad(sorted(set(unidades_coa) | {unidad_lopd}), unidad_lopd, "mutacion_permitir_horas")
    check_req(mut_unid == "SAT", "IX02: al permitir horas en COA 158 debe volverse SAT")

    # 5. Contramutación independiente (distinta de la base!): consultar un recurso externo diferente
    #    ('reconsideracion' != 'reposicion') sobre el catálogo COA -> UNSAT, y unidad 'minutos' != 'horas' -> UNSAT
    cm_cat = _check_catalogo(recursos_coa, "reconsideracion", True, "contramutacion_recurso_reconsideracion")
    check_req(cm_cat == "UNSAT", "IX02: contramutación con reconsideración no devolvió UNSAT")
    cm_unid = _check_unidad(unidades_coa, "minutos", "contramutacion_unidad_minutos")
    check_req(cm_unid == "UNSAT", "IX02: contramutación con minutos no devolvió UNSAT")

    return {
        "tipo_modelo": "exclusion_catalogo_cerrado_y_unidad_termino_unsat",
        "recursos_coa_parseados": recursos_coa,
        "exclusividad_coa_parseada": exclusiva_coa,
        "recurso_lopd_parseado": recurso_lopd,
        "unidades_termino_coa_parseadas": unidades_coa,
        "unidad_resolucion_lopd_parseada": unidad_lopd,
        "resultado_base": base_cat,
        "resultado_base_unidad_termino": base_unid,
        "mutacion_sin_exclusividad": mut_no_excl,
        "mutacion_incluir_reposicion": mut_incluir,
        "mutacion_permitir_horas": mut_unid,
        "contramutacion_recurso_reconsideracion": cm_cat,
        "contramutacion_unidad_minutos": cm_unid,
    }


# ---------------------------------------------------------------------------
# Certificación dirigida (`IX01`–`IX02`) con deduplicación total sobre N normas
# ---------------------------------------------------------------------------

def certificar_hallazgos_ix(
    normas_by_slug: dict[str, dict],
    art_map: dict[str, dict[str, dict]],
    art_idx: dict[str, dict[str, int]],
    slug_to_area: dict[str, str],
    pares_120: dict[str, set[tuple[str, str]]],
    inv_barrido: dict[str, set[tuple[str, str]]],
) -> tuple[list[dict], dict]:
    hallazgos: list[dict] = []
    coexistencias: list[dict] = []

    def _check_trazabilidad_bilateral_y_dedup(
        hid: str,
        frente_key: str,
        normas_arts: list[tuple[str, list[str]]],
        just_coex: str | None = None,
    ) -> None:
        # Trazabilidad BILATERAL estricta (ambas normas deben aparecer en el barrido de señales)
        for n_slug, a_list in normas_arts:
            encontrado = any((n_slug, a) in inv_barrido[frente_key] for a in a_list)
            check_req(
                encontrado,
                f"{hid}: norma {n_slug}:{a_list} no fue detectada en el barrido de señales {frente_key}",
            )

        # Deduplicación total contra los 120 previos sobre TODOS los pares inter-ley posibles
        grupos = [{(n_slug, a) for a in a_list} for n_slug, a_list in normas_arts]
        prev_both: set[str] = set()
        prev_one: set[str] = set()
        for pid, hps in sorted(pares_120.items()):
            hits_per_group = [bool(g & hps) for g in grupos]
            if sum(hits_per_group) >= 2:
                prev_both.add(pid)
            elif sum(hits_per_group) == 1:
                prev_one.add(pid)
        check_req(
            not prev_both,
            f"{hid}: colisión de par inter-ley con hallazgo previo {sorted(prev_both)}",
        )
        if prev_one:
            check_req(bool(just_coex), f"{hid}: comparte artículo unilateral con {sorted(prev_one)} sin justificación")
            coexistencias.append({
                "ix_id": hid,
                "par_interley": " x ".join(f"{n}:{a[0]}" for n, a in normas_arts),
                "previos_unilaterales": sorted(prev_one),
                "justificacion_no_duplicado": just_coex,
            })

    def _add(
        hid: str,
        frente: str,
        frente_key: str,
        tipo_choque: str,
        titulo: str,
        norma_a: str,
        art_a: str,
        ancla_a: str,
        arts_a_extra: list[tuple[str, str]],
        norma_b: str,
        art_b: str,
        ancla_b: str,
        arts_b_extra: list[tuple[str, str]],
        z3_res: dict,
        parametros_parseados: dict,
        supuesto_comun: str,
        resumen_choque: str,
        via_interpretativa: str,
        just_coex: str | None = None,
    ) -> None:
        # Verificar que las citas principales no contengan saltos de línea aplanados (fidelidad byte a byte)
        check_req("\n" not in ancla_a and "\n" not in ancla_b, f"{hid}: usar ancla de párrafo único sin saltos")
        ua, idxa = _exigir_unidad(art_map, art_idx, norma_a, art_a, ancla_a, f"{hid}_A")
        ub, idxb = _exigir_unidad(art_map, art_idx, norma_b, art_b, ancla_b, f"{hid}_B")
        extra_a_meta = []
        for ea, eanc in arts_a_extra:
            check_req("\n" not in eanc, f"{hid}_A_{ea}: ancla auxiliar debe ser de párrafo único")
            _, eidx = _exigir_unidad(art_map, art_idx, norma_a, ea, eanc, f"{hid}_A_{ea}")
            extra_a_meta.append({"articulo_id": ea, "idx": eidx, "ancla": eanc})
        extra_b_meta = []
        for eb, ebnc in arts_b_extra:
            check_req("\n" not in ebnc, f"{hid}_B_{eb}: ancla auxiliar debe ser de párrafo único")
            _, ebidx = _exigir_unidad(art_map, art_idx, norma_b, eb, ebnc, f"{hid}_B_{eb}")
            extra_b_meta.append({"articulo_id": eb, "idx": ebidx, "ancla": ebnc})

        _check_trazabilidad_bilateral_y_dedup(
            hid,
            frente_key,
            [
                (norma_a, [art_a] + [ea for ea, _ in arts_a_extra]),
                (norma_b, [art_b] + [eb for eb, _ in arts_b_extra]),
            ],
            just_coex=just_coex,
        )
        na_m = normas_by_slug[norma_a]
        nb_m = normas_by_slug[norma_b]
        area_a = slug_to_area[norma_a]
        area_b = slug_to_area[norma_b]
        hallazgos.append({
            "id": hid,
            "frente": frente,
            "frente_key": frente_key,
            "tipo_choque": tipo_choque,
            "titulo": titulo,
            "inter_area": area_a != area_b,
            "areas": f"{area_a} x {area_b}",
            "norma_a": norma_a,
            "titulo_a": na_m["titulo"],
            "area_a": area_a,
            "jerarquia_a": na_m["jerarquia_art425"],
            "articulo_a": art_a,
            "idx_a": idxa,
            "estado_a": ua["estado"],
            "cita_literal_a": ancla_a,
            "articulos_a_aux": extra_a_meta,
            "norma_b": norma_b,
            "titulo_b": nb_m["titulo"],
            "area_b": area_b,
            "jerarquia_b": nb_m["jerarquia_art425"],
            "articulo_b": art_b,
            "idx_b": idxb,
            "estado_b": ub["estado"],
            "cita_literal_b": ancla_b,
            "articulos_b_aux": extra_b_meta,
            "supuesto_comun": supuesto_comun,
            "resumen_choque": resumen_choque,
            "via_interpretativa": via_interpretativa,
            "parametros_parseados": parametros_parseados,
            "z3": z3_res,
        })

    # =========================================================================
    # IX01 (Frente 1 — COIP A4 vs. LOMH A5, ambas orgánicas jer=3)
    # =========================================================================
    coip61 = art_map["codigo-organico-integral-penal"]["art-61"]["texto"]
    lomh147 = art_map["ley-organica-de-movilidad-humana"]["art-147"]["texto"]
    min_meses_coip = parsear_excepcion_familiar_coip61(coip61)
    min_meses_lomh = parsear_excepcion_familiar_lomh147(lomh147)
    z1 = _z3_ix01_excepcion_familiar(min_meses_coip, min_meses_lomh)
    _add(
        "IX01",
        "Frente 1 — COIP vs. Sectoriales",
        "F1_coip_sectoriales",
        "INCOMPATIBILIDAD_DEONTICA_EXCEPCION_FAMILIAR",
        "Excepción familiar contra la expulsión penal de extranjeros: antigüedad mínima de 2 años (COIP art. 61 num. 2) vs. simple anterioridad al delito (LOMH art. 147 inc. 2)",
        "codigo-organico-integral-penal",
        "art-61",
        "Acredite vínculos familiares con personas ecuatorianas o extranjeras residentes en el país dentro del primer grado de consanguinidad, o haya contraído matrimonio o registrada unión de hecho con una persona ecuatoriana o extranjera residente en Ecuador con al menos dos (2) años de anterioridad al cometimiento del delito.",
        [],
        "ley-organica-de-movilidad-humana",
        "art-147",
        "No se dispondrá la expulsión en los casos en que la persona extranjera, con anterioridad a la fecha del cometimiento de la infracción, haya contraído matrimonio, se le haya reconocido una unión de hecho con una persona ecuatoriana o tenga hijas o hijos ecuatorianos.",
        [],
        z1,
        {
            "coip_min_meses_matrimonio": min_meses_coip,
            "lomh_min_meses_matrimonio": min_meses_lomh,
            "testigo_meses_previos": z1["testigo_meses"],
        },
        (
            "Persona extranjera condenada en sentencia penal por un delito sancionado con pena privativa de libertad "
            "no comprendido en el catálogo de delitos excluidos del inciso final de COIP art. 61, fuera de grave "
            "conmoción interna, sin necesidades de protección internacional ni hijos ecuatorianos, que contrajo "
            "matrimonio o unión de hecho reconocida con una persona ecuatoriana con anterioridad al delito pero "
            "con menos de 2 años (24 meses) de antigüedad."
        ),
        (
            f"Ambas disposiciones son leyes orgánicas vigentes (jerarquía art. 425 = 3) que regulan la misma "
            f"institución jurídica (expulsión judicial penal, LOMH art. 147 inc. 1 remite expresamente a la ley penal). "
            f"Para un matrimonio celebrado {z1['testigo_meses']} meses antes del delito (0 < m < {min_meses_coip}), "
            f"LOMH art. 147 inc. 2 prohíbe disponer la expulsión («No se dispondrá la expulsión») por bastar la simple "
            f"anterioridad, mientras COIP art. 61 num. 2 excluye la excepción y manda ordenar obligatoriamente la "
            f"expulsión («corresponderá al juez competente ordenar la expulsión»)."
        ),
        (
            "En sede judicial puede conciliarse invocando el principio de favorabilidad penal (Const. art. 76 num. 5) "
            "a favor de la excepción más amplia de la LOMH, o la especialidad/reforma penal posterior del COIP; "
            "ninguna derogatoria expresa elimina la regla contrapuesta y la antinomia textual entre dos leyes orgánicas "
            "vigentes sobre la misma expulsión judicial subsiste."
        ),
    )

    # =========================================================================
    # IX02 (Frente 2 — COA A4 vs. LOPD 2025 A5, ambas orgánicas jer=3)
    # =========================================================================
    coa219 = art_map["codigo-organico-administrativo"]["art-219"]["texto"]
    coa42 = art_map["codigo-organico-administrativo"]["art-42"]["texto"]
    coa158 = art_map["codigo-organico-administrativo"]["art-158"]["texto"]
    lopd138 = art_map["ley-organica-de-las-personas-con-discapacidad"]["art-138"]["texto"]
    recursos_coa, exclusiva_coa = parsear_catalogo_recursos_coa(coa219, coa42)
    unidades_coa = parsear_regla_unidades_termino_coa158(coa158)
    recurso_lopd, dias_interp_lopd, val_res_lopd, unit_res_lopd = parsear_recurso_lopd138(lopd138)
    z2 = _z3_ix02_exclusividad_y_unidades_coa(
        recursos_coa, exclusiva_coa, recurso_lopd, unidades_coa, unit_res_lopd
    )
    _add(
        "IX02",
        "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "F2_cogep_coa_especiales",
        "CONFLICTO_TEXTUAL_EXCLUSIVIDAD_Y_UNIDADES_COA",
        "Tensión textual de exclusividad impugnatoria y tipado de términos: COA arts. 42, 158 y 219 (2017) vs. recurso de reposición y término en horas de LOPD art. 138 (2025)",
        "codigo-organico-administrativo",
        "art-219",
        "Clases de recursos. Se prevén los siguientes recursos: apelación y extraordinario de revisión.",
        [
            ("art-42", "Para la impugnación de actos administrativos, en vía administrativa y, para el procedimiento coactivo, se aplicarán únicamente las normas previstas en este Código."),
            ("art-158", "Los términos solo pueden fijarse en días y los plazos en meses o en años."),
        ],
        "ley-organica-de-las-personas-con-discapacidad",
        "art-138",
        "El recurso de reposición debe proponerse en el término de tres días, ante el mismo organismo que la pronunció, quien la resolverá en el término de cuarenta y ocho horas.",
        [
            ("art-131", "Las instituciones rectoras de la Función Ejecutiva, en el marco de sus competencias y atribuciones, conocerán, tramitarán y resolverán, según corresponda, los reclamos administrativos con respecto a la existencia o amenaza de vulneración de derechos de las personas con discapacidad."),
            ("art-137", "La autoridad administrativa pronunciará su resolución definitiva en la misma audiencia o dentro de los dos días hábiles siguientes y en este caso se notificará a los intervinientes en las veinticuatro horas siguientes."),
            ("disposicion-derogatoria-segunda", "Deróguense otras disposiciones generales y especiales que se opongan a esta Ley Orgánica de las Personas con Discapacidad."),
        ],
        z2,
        {
            "coa_recursos_parseados": recursos_coa,
            "coa_exclusividad_parseada": exclusiva_coa,
            "coa_unidades_termino_parseadas": unidades_coa,
            "lopd_recurso_parseado": recurso_lopd,
            "lopd_interposicion_dias": dias_interp_lopd,
            "lopd_resolucion_valor": val_res_lopd,
            "lopd_resolucion_unidad": unit_res_lopd,
        },
        (
            "Impugnación en vía administrativa de la resolución definitiva dictada por la autoridad administrativa "
            "dentro del procedimiento de acción administrativa de protección de derechos de personas con discapacidad "
            "(LOPD arts. 131, 137 y 138, distinto del procedimiento sancionador general)."
        ),
        (
            f"Pese a que COA art. 42 inc. final (2017, jer=3) ordena aplicar «únicamente las normas previstas en este "
            f"Código» para la impugnación de actos administrativos en vía administrativa, COA art. 219 restringe los "
            f"recursos al catálogo cerrado {recursos_coa} y COA art. 158 limita los términos únicamente a {unidades_coa}, "
            f"la LOPD promulgada en julio de 2025 (jer=3) habilita expresamente el recurso administrativo de "
            f"«{recurso_lopd}» ante el mismo órgano ({dias_interp_lopd} días) y fija su resolución en un «término» de "
            f"{val_res_lopd} {unit_res_lopd}, sin reformar COA arts. 42, 158 ni 219."
        ),
        (
            "Por ser ley orgánica posterior (2025 vs. 2017) y especial para la protección administrativa de derechos "
            "de personas con discapacidad —respaldada además por su Disposición Derogatoria Segunda—, la vía "
            "interpretativa más sólida admite la eficacia sectorial de la reposición en ese procedimiento especial; "
            "sin embargo, la cláusula absoluta de exclusividad («únicamente») de COA art. 42 inc. final y la prohibición "
            "de términos en horas de COA art. 158 permanecen literalmente intactas, configurando un conflicto textual "
            "directo entre dos leyes orgánicas vigentes."
        ),
        just_coex=(
            "EA09 certificó una inconsistencia terminológica interna dentro del COA (art. 158 inc. 2 frente a "
            "arts. 133, 141, 297 y DT 11.ª del propio COA); IX02 certifica el conflicto inter-área entre COA "
            "arts. 42, 158 y 219 (A4) y LOPD 2025 arts. 131, 137 y 138 (A5) por la habilitación posterior del "
            "recurso administrativo de reposición y su término resolutivo en horas."
        ),
    )

    verif_dedup = {
        "ids_previos_cargados": len(pares_120),
        "colisiones_par_interley": 0,
        "coexistencias_unilaterales_justificadas": coexistencias,
    }
    return hallazgos, verif_dedup


# ---------------------------------------------------------------------------
# Catálogo completo de 37 candidatos descartados clasificados por motivo
# (23 descartes iniciales + 14 retiradas conservadoras post-revisión independiente)
# ---------------------------------------------------------------------------

CANDIDATOS_DESCARTADOS: list[dict[str, str]] = [
    # --- Retiradas conservadoras por rigor jurídico estricto (14 casos) ---
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "inaplicabilidad_penal_por_art17_y_presupuestos_no_identicos",
        "normas": "COIP arts. 17 y 218 vs. Ley de Derechos y Amparo al Paciente art. 13",
        "supuesto": "Desatención de emergencia médica con fallecimiento (13–16 años vs. 4–6 años)",
        "motivo_detalle": "COIP art. 17 y DD 26.ª privan de validez jurídica a penas externas (salvo excepciones); además COIP 218 exige capacidad efectiva de atender y causalidad directa no acreditadas como idénticas en LDAP art. 13. Residuo de depuración legislativa, no contradicción penal operativa.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "inaplicabilidad_penal_por_art17_y_presupuestos_no_identicos",
        "normas": "COIP arts. 17 y 217-1 vs. Ley de Medicamentos Genéricos art. 20",
        "supuesto": "Importación de medicamentos que incumplen normas de calidad/eficacia (5–7 años vs. 6 meses–1 año)",
        "motivo_detalle": "COIP art. 17 y DD 26.ª privan de validez a la pena externa; además el incumplimiento genérico de normas de calidad/eficacia de art. 20 no equivale biunívocamente a cada modalidad típica de COIP art. 217-1.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "inaplicabilidad_penal_por_art17_y_presupuestos_no_identicos",
        "normas": "COIP arts. 17 y 298 num. 15 vs. Ley de Pasantías en el Sector Empresarial art. 9",
        "supuesto": "Deducciones ficticias por pasantías (5–7 años vs. 6 meses–2 años en reincidencia)",
        "motivo_detalle": "COIP art. 17 y DD 26.ª desplazan la pena externa; además Ley de Pasantías art. 9 exige reincidencia previa y COIP art. 298.15 exige finalidad tributaria y autoría individual.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "instituciones_juridicas_distintas",
        "normas": "COIP art. 61 vs. Ley Orgánica de Movilidad Humana art. 141-b",
        "supuesto": "Expulsión judicial penal (10 años) vs. deportación administrativa migratoria en conmoción interna (40 años)",
        "motivo_detalle": "Regulan instituciones jurídicas diferenciadas con autoridades y presupuestos distintos (expulsión judicial post-condena por juez de garantías penitenciarias vs. deportación migratoria administrativa desde prisión preventiva); LOMH art. 147 separa expresamente la expulsión penal.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "remision_expresa_y_residuo_derogatorio",
        "normas": "COGEP arts. 322 num. 3 y 333 num. 3 vs. Código Tributario arts. 287–288",
        "supuesto": "Contestación de tercería excluyente en coactiva tributaria (15 vs. 10 días y fase probatoria)",
        "motivo_detalle": "El propio Código Tributario art. 222-a remite expresamente al COGEP y COGEP DD 14.ª deroga disposiciones incompatibles; CT arts. 287–288 constituyen residuos procesales ligados a las remisiones rotas DD11–DD14.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "derogatoria_expresa_coa_y_supuestos_no_equiparables",
        "normas": "COA arts. 42, 219, 224, 230, 232 y DD 1.ª vs. LORCPM arts. 67–68",
        "supuesto": "Plazos de apelación (10 vs. 20 días), resolución (1 mes vs. 60 días) y revisión (1 vs. 3 años)",
        "motivo_detalle": "COA DD 1.ª y DD 9.ª derogaron recursos administrativos preexistentes; además LORCPM art. 64-1 remite al COA, DG 1.ª fija supletoriedad y la revisión del COA computa desde notificación (solo causal 1) mientras LORCPM computa desde firmeza.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "relojes_de_computo_e_interrupcion_distintos",
        "normas": "COA arts. 245–247 y DD 1.ª vs. LORCPM art. 70",
        "supuesto": "Prescripción sancionadora (1/3/5 años vs. 4 años potestad y 8 años sanciones)",
        "motivo_detalle": "Los inicios de cómputo difieren (comisión en COA art. 245 vs. conocimiento en LORCPM art. 70; estado firme en COA art. 247) y LORCPM contempla interrupciones propias; una sola variable temporal no demuestra contradicción operativa.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "derogatoria_expresa_coa_y_supuestos_no_equiparables",
        "normas": "COA arts. 42, 224, 230 y DD 1.ª vs. LOREG Galápagos art. 110",
        "supuesto": "Término de apelación administrativa sancionadora en Galápagos (10 vs. 15 días)",
        "motivo_detalle": "Precepto anterior al COA afectado por COA DD 1.ª y art. 42 inc. final; conservación editorial en texto consolidado no acredita vigencia operativa concurrente.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "derogatoria_expresa_coa_y_supuestos_no_equiparables",
        "normas": "COA arts. 42, 224 y DD 1.ª vs. Ley Orgánica de Prevención Integral de Drogas art. 42",
        "supuesto": "Término de apelación administrativa sancionadora (10 vs. 3 días término)",
        "motivo_detalle": "Precepto de 2015 anterior al COA (2017) alcanzado por COA DD 1.ª y art. 42 inc. final sin acreditación de restablecimiento legislativo específico posterior.",
    },
    {
        "frente": "Frente 3 — LOSEP / CT / IESS vs. Regímenes Especiales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "LOCH (2023) arts. 22–24 vs. COFJ art. 97 nums. 4, 7 y 9",
        "supuesto": "Licencias remuneradas de paternidad (15 vs. 10 días), adopción (30 vs. 15 días) y lactancia (15 vs. 12 meses)",
        "motivo_detalle": "Las Disposiciones Generales 1.ª, 9.ª y 10.ª y la DD Única de la propia LOCH resuelven expresamente la concurrencia: aplican a todas las funciones del Estado y desplazan todo régimen especial menos favorable (además adopción difiere en fecha de inicio: egresamiento vs. entrega legal).",
    },
    {
        "frente": "Frente 3 — LOSEP / CT / IESS vs. Regímenes Especiales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "LOCH (2023) arts. 22 y 24 vs. Ley Orgánica de Personal y Disciplina FF.AA. art. 164 nums. 3 y 6",
        "supuesto": "Permisos remunerados militares de paternidad (15 vs. 10 días) y adopción (30 vs. 15 días)",
        "motivo_detalle": "Misma cláusula legal expresa de conciliación en LOCH DG 1.ª, 9.ª, 10.ª y DD Única que prevalece sobre regímenes especiales menos favorables.",
    },
    {
        "frente": "Frente 3 — LOSEP / CT / IESS vs. Regímenes Especiales",
        "motivo_clase": "ausencia_de_mandato_no_es_exoneracion",
        "normas": "LOSEP art. 64 (> 25 servidores) vs. LOPD 2025 arts. 52–53 (>= 25 trabajadores y tope 25 % sustitutos)",
        "supuesto": "Entidad pública con exactamente 25 servidores permanentes",
        "motivo_detalle": "Que LOSEP art. 64 obligue desde N > 25 no implica una exoneración ni prohibición en N = 25; LOPD 2025 amplía válidamente el piso protector a N >= 25 (y añade tope de sustitutos sin contradecir mandato previo).",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "identidad_de_infractor_y_consecuencia_no_acreditada",
        "normas": "Código del Trabajo art. 42 num. 33 y LOSEP art. 64 vs. LOPD 2025 art. 128 num. 3",
        "supuesto": "Sanciones por incumplimiento de la cuota del 4 % de inclusión laboral (10 / 1 / 5 vs. 11–15 SBU)",
        "motivo_detalle": "Difieren periodicidad (multa mensual CT vs. sanción individual LOPD), sujeto sancionado (empleador vs. autoridad nominadora con imputabilidad personal), bases de cálculo y alternativa de suspensión de 30 días, además de concurrir COA art. 259 y LOPD art. 129.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "regimenes_sancionatorios_y_concurrencia_incompletos",
        "normas": "LOPD 2025 art. 127 num. 1 vs. Ley Orgánica de Aviación Civil 2026 art. 162 num. 24",
        "supuesto": "Incumplimiento de tarifa aérea preferencial del 50 % (6–10 SBU / 15 días vs. 11–20 SBU / 3 meses)",
        "motivo_detalle": "Difieren las sanciones alternativas (suspensión de actividades vs. suspensión de título habilitante aeronáutico), los artículos sustantivos (LOPD 87 vs. LOAC 127), la especialidad sectorial aeronáutica y operan las reglas de concurrencia de COA art. 259 y LOPD art. 129.",
    },
    # --- Descartes iniciales del barrido 420/420 (23 casos) ---
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "particion_exacta_sin_solapamiento",
        "normas": "COIP arts. 299–302 vs. COPCI art. 190 lits. n–o",
        "supuesto": "Umbrales cuantitativos en SBU de contrabando (10 SBU) y defraudación/receptación aduanera (150 SBU)",
        "motivo_detalle": "Partición matemática exacta sin brecha ni traslape: COPCI 190.n cubre <= 150 SBU y COIP 299/300/302 cubren > 150 SBU; COPCI 190.o cubre < 10 SBU y COIP 301 cubre >= 10 SBU.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "Constitución art. 396 inc. 4 y COA Ambiental art. 305 vs. COIP art. 16 num. 4",
        "supuesto": "Imprescriptibilidad de acciones y penas por daños ambientales",
        "motivo_detalle": "COIP art. 16 num. 4 incorpora expresamente «las acciones legales por daños ambientales» como imprescriptibles tanto en la acción como en la pena.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "Constitución art. 77 num. 9 y LOGJCC art. 43 num. 8 vs. COIP art. 541",
        "supuesto": "Caducidad de prisión preventiva (prisión 6 meses / reclusión 1 año vs. <= 5 años / > 5 años)",
        "motivo_detalle": "COIP art. 541 num. 4 establece la regla de equivalencia expresa: delitos con pena > 5 años equivalen a reclusión y los restantes a prisión.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "acumulacion_expresa_admin_penal",
        "normas": "COIP art. 260 vs. Ley de Minería art. 57",
        "supuesto": "Actividad minera ilegal (pena privativa COIP vs. multa administrativa 200–500 RBU y decomiso ARCOM)",
        "motivo_detalle": "Ley de Minería art. 57 dispone expresamente que la sanción administrativa opera «sin perjuicio de las aplicables en los ámbitos ambiental, tributario o penal».",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "acumulacion_expresa_admin_penal",
        "normas": "COIP art. 218 vs. Ley Orgánica de Salud arts. 186 y 247",
        "supuesto": "Desatención de emergencia médica (delito penal COIP vs. multa administrativa 10 SBU + clausura LOS)",
        "motivo_detalle": "Sanciones de distinta naturaleza jurídica (penal personal vs. administrativa sanitaria sobre el establecimiento), acumulables sin incompatibilidad lógica.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "acumulacion_expresa_admin_penal",
        "normas": "COIP art. 317 vs. Ley de Lavado de Activos (2024) arts. 84 y 87",
        "supuesto": "Ingreso/egreso no declarado de divisas >= USD 10.000 (multa aduanera 30 % / 50 % vs. delito de lavado)",
        "motivo_detalle": "Ley de Lavado art. 87 prevé expresamente la multa administrativa aduanera «sin perjuicio de que se continúe con las acciones penales en caso de existir delito».",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "reforma_historica_a_codigo_derogado",
        "normas": "Ley de Control Tributario y Financiero art. 82 y Ley de Donación y Trasplante DR 2.ª–3.ª vs. COIP",
        "supuesto": "Cláusulas reformatorias que insertaban tipos penales en el Código Penal de 1971",
        "motivo_detalle": "No constituyen tipos penales autónomos vigentes, sino disposiciones reformatorias históricas incorporadas al Código Penal de 1971 derogado íntegramente por COIP DD 1.ª.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "LOTTTSV DT 81.ª y DT 3.ª-2 vs. COIP arts. 388–392",
        "supuesto": "Eliminación de reducción de puntos en contravenciones de tránsito de tercera a séptima clase",
        "motivo_detalle": "El texto vigente de COIP arts. 388–392 ya suprimió la reducción de puntos y conserva únicamente la multa pecuniaria, en concordancia con LOTTTSV.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "ambito_subjetivo_o_material_disjunto",
        "normas": "COIP art. 391 num. 13 vs. LOPD (2025) art. 127 num. 1",
        "supuesto": "Incumplimiento de tarifa preferencial en transporte terrestre (0,10 SBU al conductor vs. 6–10 SBU administrativo)",
        "motivo_detalle": "COIP art. 391.13 tipifica contravención penal personal del conductor de transporte masivo; LOPD art. 127.1 sanciona administrativamente al prestador/operador.",
    },
    {
        "frente": "Frente 1 — COIP vs. Sectoriales",
        "motivo_clase": "rangos_traslapados_o_residual_pre_coip",
        "normas": "COIP art. 330 vs. Ley de Ejercicio Profesional de la Ingeniería Civil art. 4",
        "supuesto": "Ejercicio sin título de ingeniería civil (6–24 meses COIP vs. 6–12 meses + 1 SMV LEPIC)",
        "motivo_detalle": "Los intervalos [6, 12] y [6, 24] meses se traslapan en todo [6, 12] y LEPIC remite al Código Penal/CPP derogados; además opera COIP art. 17.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "LODC art. 86 vs. COFJ arts. 208 y 225",
        "supuesto": "Apelación de sentencias de jueces de contravenciones en materia de consumidor ante jueces de garantías penales",
        "motivo_detalle": "COFJ art. 225 num. 7 asigna expresamente a los jueces de garantías penales la competencia para conocer las apelaciones de contravenciones de la LODC.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "lex_specialis_o_exclusion_expresa",
        "normas": "COA art. 134 vs. Ley Orgánica de la Contraloría General del Estado arts. 56–72 y 85",
        "supuesto": "Caducidad (7 años), recurso de revisión (60 días) y denegación tácita en control de recursos públicos",
        "motivo_detalle": "COA art. 134 excluye expresamente de su ámbito «los procedimientos derivados del control de recursos públicos».",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "lex_specialis_o_exclusion_expresa",
        "normas": "COA arts. 158, 207 vs. Código Tributario arts. 12, 132 y 134",
        "supuesto": "Cómputo de plazos en días hábiles, plazo de resolución de reclamos (120 días) y silencio tributario",
        "motivo_detalle": "Régimen especial tributario expresamente preservado para reclamos tributarios (CT art. 12 y COA art. 134); sin choque operativo con la regla administrativa general.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "ya_modulado_constitucionalmente",
        "normas": "Ley de Inquilinato art. 42 inc. 2 vs. COGEP arts. 256 y 333 num. 6",
        "supuesto": "Consignación previa de pensiones adeudadas como condición para apelar sentencia de inquilinato",
        "motivo_detalle": "Unidad ya registrada como estado `modulado` en el corpus consolidado; se descarta para evitar falsos positivos sobre normas ya moduladas.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "Ley de Propiedad Horizontal art. 13 vs. COGEP art. 347",
        "supuesto": "Carácter de título ejecutivo de la liquidación de expensas aprobada en asamblea",
        "motivo_detalle": "COGEP art. 347 num. 8 habilita expresamente como títulos ejecutivos los demás a los que otras leyes otorguen tal carácter.",
    },
    {
        "frente": "Frente 2 — COGEP y COA vs. Procedimientos Especiales",
        "motivo_clase": "oximoron_terminologico_sin_ambiguedad_operativa",
        "normas": "COA arts. 158–159 vs. LORCPM art. 21",
        "supuesto": "Expresión «término de sesenta (60) días calendario» para autorizar concentraciones económicas",
        "motivo_detalle": "Aunque COA art. 159 define término en días hábiles, la calificación expresa «días calendario» en LORCPM art. 21 desambigua el cómputo en el caso concreto.",
    },
    {
        "frente": "Frente 3 — LOSEP / CT / IESS vs. Regímenes Especiales",
        "motivo_clase": "lex_specialis_o_exclusion_expresa",
        "normas": "LOSEP art. 92 (90 días término) vs. COFJ art. 106, COESCOP art. 56 y Ley FF.AA. art. 262",
        "supuesto": "Plazos distintos de prescripción disciplinaria entre régimen general LOSEP y carreras especiales",
        "motivo_detalle": "LOSEP art. 3 y Const. arts. 160 y 181 remiten las carreras judicial, policial y militar a sus propias leyes orgánicas en materia disciplinaria.",
    },
    {
        "frente": "Frente 3 — LOSEP / CT / IESS vs. Regímenes Especiales",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "LOSEP art. 81 (jubilación obligatoria 70 años) vs. LOES art. 150-1",
        "supuesto": "Permanencia de docentes universitarios adultos mayores tras cumplir 70 años",
        "motivo_detalle": "El propio inciso final de LOSEP art. 81 exceptúa expresamente a las Instituciones del Sistema de Educación Superior de la jubilación obligatoria por edad.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "definicion_delimitada_sin_choque_operativo",
        "normas": "Ley Orgánica de las Juventudes arts. 1 y 4 (18–29 años) vs. Ley de Emprendimiento art. 9 lit. b (18–35 años)",
        "supuesto": "Rango etario de personas jóvenes (18–29 vs. 18–35 años)",
        "motivo_detalle": "LOJ delimita expresamente «Para efectos de la presente Ley» (18–29) y Emprendimiento art. 9.b fija un segmento ampliado de beneficiarios de líneas de crédito (18–35) sin consecuencias incompatibles sobre un mismo acto.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "ambiguedad_linguistica_sin_unsat",
        "normas": "Código Civil art. 21 vs. Código de la Niñez y Adolescencia art. 4",
        "supuesto": "Clasificación de niño/niña, impúber y adolescente (7/12/18 años)",
        "motivo_detalle": "CC art. 21 denomina igualmente «niña o niño» al impúber hasta los 12 años y la preposición «hasta» admite lectura armónica con CNA art. 4.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "Código del Trabajo art. 285 vs. Ley de Defensa del Artesano art. 2",
        "supuesto": "Definición operativa de artesano y límites de taller artesanal (15 operarios y 5 aprendices)",
        "motivo_detalle": "Ambas normas coinciden exactamente en el máximo de 15 operarios y 5 aprendices, y CT art. 285 remite el tope de capital a la ley.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "ambiguedad_linguistica_sin_unsat",
        "normas": "Constitución art. 36 y LOPAM art. 5 (>= 65 años) vs. LOTTTSV arts. 48, 94, 201 y COIP art. 391.13",
        "supuesto": "Fraseo «personas adultas mayores de 65 años de edad»",
        "motivo_detalle": "Construcción sintáctica idiomática española («adultas mayores» + aposición explicativa «de 65 años»); no prueba exclusión de los 65 años exactos.",
    },
    {
        "frente": "Frente 4 — Definiciones y Solapamientos Sancionatorios Inter-Ley",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "normas": "Código del Trabajo arts. 134 y 156 vs. Código de la Niñez y Adolescencia art. 95",
        "supuesto": "Sanciones pecuniarias por violación de prohibiciones de trabajo infantil y adolescente",
        "motivo_detalle": "CT arts. 134 y 156 remiten expresamente a la multa prevista en CNA art. 95 (USD 200–1.000), manteniendo coherencia inter-ley.",
    },
]


def construir_salida(root: pathlib.Path) -> dict:
    (
        huella_normas,
        huella_articulos_420,
        normas,
        normas_by_slug,
        articulos,
        art_map,
        art_idx,
        slug_to_area,
    ) = cargar_corpus(root)
    pares_120, pares_interley_previos_120 = cargar_120_historicos_y_pares_interley(root)
    metricas_barrido, inv_barrido = ejecutar_barrido_420_interarea(normas, articulos)
    hallazgos, verif_dedup = certificar_hallazgos_ix(
        normas_by_slug, art_map, art_idx, slug_to_area, pares_120, inv_barrido
    )

    por_frente: dict[str, int] = {
        "F1_coip_sectoriales": 0,
        "F2_cogep_coa_especiales": 0,
        "F3_losep_ct_regimenes": 0,
        "F4_definiciones_sanciones": 0,
    }
    for h in hallazgos:
        por_frente[h["frente_key"]] = por_frente.get(h["frente_key"], 0) + 1

    descartados_por_motivo: dict[str, int] = {}
    for d in CANDIDATOS_DESCARTADOS:
        k = d["motivo_clase"]
        descartados_por_motivo[k] = descartados_por_motivo.get(k, 0) + 1

    # Huella SHA-256 de los archivos de artículos implicados directamente en IX01–IX02
    slugs_impl = sorted({h["norma_a"] for h in hallazgos} | {h["norma_b"] for h in hallazgos})
    h_impl = hashlib.sha256()
    for s in slugs_impl:
        h_impl.update(s.encode("utf-8"))
        h_impl.update(b"\0")
        h_impl.update((root / "corpus" / "articulos" / f"{s}.jsonl").read_bytes())
        h_impl.update(b"\0")
    huella_implicados = h_impl.hexdigest()[:12]

    total_ix = len(hallazgos)
    total_acum = 120 + total_ix

    return {
        "fase": "Fase 4B — Cruces inter-área masivos Z3 + definiciones y solapamientos sancionatorios (420/420)",
        "huella_corpus": huella_normas,
        "huella_articulos_420": huella_articulos_420,
        "huella_articulos_implicados": huella_implicados,
        "z3_version": z3.get_version_string(),
        "resumen": {
            "normas_escaneadas": metricas_barrido["normas_escaneadas"],
            "unidades_totales": metricas_barrido["unidades_totales"],
            "unidades_activas_escaneadas": metricas_barrido["unidades_activas_escaneadas"],
            "candidatos_evaluados_total": total_ix + len(CANDIDATOS_DESCARTADOS),
            "hallazgos_previos_verificados": 120,
            "pares_interley_previos_verificados": len(pares_interley_previos_120),
            "duplicados_contra_120_previos": verif_dedup["colisiones_par_interley"],
            "total_nuevos_ix": total_ix,
            "total_inter_area_estricto": sum(1 for h in hallazgos if h["inter_area"]),
            "total_acumulado_proyecto": total_acum,
            "por_frente": por_frente,
            "candidatos_descartados_documentados": len(CANDIDATOS_DESCARTADOS),
            "descartados_por_motivo": dict(sorted(descartados_por_motivo.items())),
        },
        "barrido_420": metricas_barrido,
        "verificacion_no_duplicacion": {
            **verif_dedup,
            "ids_previos_120": sorted(pares_120.keys()),
            "pares_interley_previos_120": [list(p) for p in pares_interley_previos_120],
        },
        "hallazgos": hallazgos,
        "descartados": CANDIDATOS_DESCARTADOS,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Auditor Z3 5.5.0 de cruces inter-área (Fase 4B).")
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta del JSON sin reescribirlo.")
    args = parser.parse_args()
    root = args.root.resolve()
    out_p = root / "lean" / "resultados" / "z3-f4-cruces-interarea.json"

    data = construir_salida(root)
    serialized = json.dumps(data, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(out_p.exists(), f"Falta {out_p}")
        actual = out_p.read_text(encoding="utf-8")
        check_req(actual == serialized, f"Desincronización en {out_p}")
    else:
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(serialized, encoding="utf-8")

    r = data["resumen"]
    print(
        f"OK auditar_cruces_interarea.py (Z3 {data['z3_version']}): huella={data['huella_corpus']} "
        f"(arts420={data['huella_articulos_420']}) · hallazgos_ix={r['total_nuevos_ix']} · "
        f"previos=120 ({r['pares_interley_previos_verificados']} pares inter-ley) · "
        f"acumulado={r['total_acumulado_proyecto']} · descartados={r['candidatos_descartados_documentados']} · duplicados=0"
    )


if __name__ == "__main__":
    main()
