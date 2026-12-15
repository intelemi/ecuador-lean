#!/usr/bin/env python3
"""Auditor determinista 420/420 de remisiones rotas, desfasadas y a derogados (Fase 4A).

Lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl`, `lean/datos/alias.tsv`
y los JSON históricos en `lean/resultados/` para deduplicación certificada contra los 97/97
hallazgos previos.

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - Control estricto de `z3.unknown` (falla explícitamente si el solver devuelve unknown).
  - Barrido determinista en vivo de las 420 leyes vigentes (31.380 unidades) que produce un
    inventario individualizado de aristas candidatas consumido directamente por la fase de
    certificación (`RM01`–`RM23`, 100 % trazables al barrido).
  - Verificación simbólica Z3 5.5.0 con inventarios diferenciados (existencia + vigencia) y
    mutaciones/contramutaciones aisladas por propiedad para el 100 % de los hallazgos.
  - Deduplicación automática obligatoria contra los 97/97 errores certificados previos.
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML:
    `lean/resultados/z3-f4-remisiones.json`.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_remisiones_420.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_remisiones_420.py --verificar
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import pathlib
import re
import sys

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con ~/.venvs/leyes-ec/bin/python o instale z3-solver."
    ) from exc

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import lean_citas as lc  # noqa: E402

CORPUS_NORMAS = ROOT / "corpus" / "normas.jsonl"
CORPUS_ART_DIR = ROOT / "corpus" / "articulos"
RES_DIR = ROOT / "lean" / "resultados"
OUT_JSON = RES_DIR / "z3-f4-remisiones.json"

ESTADOS_ACTIVOS = frozenset({"vigente", "modulado"})
ESTADO_CODE = {"inexistente": -1, "vigente": 0, "modulado": 1, "derogado": 2, "inconstitucional": 3}

EXPECTED_97_HISTORICAL_IDS: frozenset[str] = frozenset({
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
})


def check_req(cond: bool, msg: str) -> None:
    """Guarda determinista inmune a `python3 -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(f"ERROR Fase 4A remisiones: {msg}")


def check_z3(solver: z3.Solver, contexto: str) -> str:
    """Distingue sat, unsat y unknown; falla explícitamente ante unknown."""
    r = solver.check()
    if r == z3.sat:
        return "SAT"
    if r == z3.unsat:
        return "UNSAT"
    raise RuntimeError(f"Z3 devolvió unknown en {contexto}: {solver.reason_unknown()}")


def cargar_corpus(root: pathlib.Path):
    normas_p = root / "corpus" / "normas.jsonl"
    huella = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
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
    for n in normas:
        slug = n["slug"]
        arts = [
            json.loads(line)
            for line in (root / "corpus" / "articulos" / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines()
            if line.strip()
        ]
        total_unidades += len(arts)
        articulos[slug] = arts
        art_map[slug] = {u["id"]: u for u in arts}
        art_idx[slug] = {u["id"]: i for i, u in enumerate(arts)}
    check_req(total_unidades == 31380, f"Se esperaban 31380 unidades, encontradas {total_unidades}")
    return huella, normas, normas_by_slug, articulos, art_map, art_idx


def construir_tabla_citas(root: pathlib.Path, normas: list[dict]) -> lc.Tabla:
    siglas_by_slug: dict[str, list[str]] = collections.defaultdict(list)
    alias_by_slug: dict[str, list[str]] = collections.defaultdict(list)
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
            "slug": n["slug"],
            "titulo": n["titulo"],
            "tipo": n["tipo"],
            "estado": n["estado"],
            "siglas": siglas_by_slug[n["slug"]],
            "alias": alias_by_slug[n["slug"]],
        }
        for n in normas
    ])


# ---------------------------------------------------------------------------
# Deduplicación obligatoria contra los 97/97 errores previos
# ---------------------------------------------------------------------------

def _extraer_claves_objeto(hid: str, obj: dict) -> tuple[set[tuple[str, str]], set[tuple[str, str, str, str]]]:
    pares: set[tuple[str, str]] = set()
    aristas: set[tuple[str, str, str, str]] = set()
    norma_u = obj.get("norma")
    art_u = obj.get("articulo_id")
    if isinstance(norma_u, str) and isinstance(art_u, str):
        pares.add((norma_u, art_u))
    if isinstance(norma_u, str):
        oid = obj.get("origen_id")
        did = obj.get("destino_id")
        if isinstance(oid, str):
            pares.add((norma_u, oid))
        if isinstance(did, str):
            pares.add((norma_u, did))
        if isinstance(oid, str) and isinstance(did, str):
            aristas.add((norma_u, oid, norma_u, did))
        # Referencias circulares (RC01–RC03): ciclo sobre `nodos`
        nodos = obj.get("nodos")
        if isinstance(nodos, list) and len(nodos) >= 1 and all(isinstance(x, str) for x in nodos):
            for i_n, src_n in enumerate(nodos):
                dst_n = nodos[(i_n + 1) % len(nodos)]
                pares.add((norma_u, src_n))
                aristas.add((norma_u, src_n, norma_u, dst_n))

    on = obj.get("origen_norma")
    oi = obj.get("origen_id")
    dn = obj.get("destino_norma")
    di = obj.get("destino_id")
    if isinstance(on, str) and isinstance(oi, str):
        pares.add((on, oi))
    if isinstance(dn, str) and isinstance(di, str):
        pares.add((dn, di))
    if isinstance(on, str) and isinstance(oi, str) and isinstance(dn, str) and isinstance(di, str):
        aristas.add((on, oi, dn, di))

    for k in ("norma_a", "norma_b"):
        na = obj.get(k)
        if isinstance(na, dict):
            sn = na.get("norma")
            sa = na.get("articulo_id") or na.get("id")
            if isinstance(sn, str) and isinstance(sa, str):
                pares.add((sn, sa))
        elif isinstance(na, str):
            aa = obj.get("articulo_a" if k == "norma_a" else "articulo_b")
            if isinstance(aa, str):
                pares.add((na, aa))

    for cita in obj.get("citas", []):
        if isinstance(cita, dict) and isinstance(cita.get("norma"), str) and isinstance(cita.get("articulo_id"), str):
            pares.add((cita["norma"], cita["articulo_id"]))

    for k in ("cota_a", "cota_b", "rango_a", "rango_b", "regla_a", "regla_b", "origen", "destino", "lado_a", "lado_b"):
        sub = obj.get(k)
        if isinstance(sub, dict):
            sn = sub.get("norma")
            sa = sub.get("articulo_id") or sub.get("id")
            if isinstance(sn, str) and isinstance(sa, str):
                pares.add((sn, sa))

    normas_l = obj.get("normas")
    arts_l = obj.get("articulos")
    if isinstance(arts_l, list):
        for entry in arts_l:
            if isinstance(entry, str) and ":" in entry:
                ns, as_ = entry.split(":", 1)
                pares.add((ns, as_))
            elif isinstance(entry, str) and isinstance(normas_l, list) and len(normas_l) == 1:
                pares.add((normas_l[0], entry))

    # Antecedentes de remisión/correspondencia estructurados de A6 (EA15, EA16)
    cat = obj.get("categoria")
    if hid == "EA15" and cat == "hueco_correspondencia_sancionatoria":
        slug_loei = "ley-organica-de-educacion-intercultural"
        check_req((slug_loei, "art-212") in pares and (slug_loei, "art-211") in pares, "EA15 sin pares esperados")
        aristas.add((slug_loei, "art-212", slug_loei, "art-211"))
    elif hid == "EA16" and cat == "remision_relativa_rota_y_solapamiento_tipificador":
        slug_loei = "ley-organica-de-educacion-intercultural"
        check_req((slug_loei, "art-210") in pares and (slug_loei, "art-209") in pares, "EA16 sin pares esperados")
        aristas.add((slug_loei, "art-210", slug_loei, "art-209"))

    return pares, aristas


def cargar_97_historicos(
    root: pathlib.Path,
) -> tuple[dict[str, set[tuple[str, str]]], dict[tuple[str, str, str, str], str], set[str]]:
    res_dir = root / "lean" / "resultados"
    ids_hist: list[str] = []
    pares_hist: dict[str, set[tuple[str, str]]] = {}
    aristas_hist: dict[tuple[str, str, str, str], str] = {}
    ids_con_arista: set[str] = set()

    def _reg(hid: str, obj: dict) -> None:
        ids_hist.append(hid)
        pares, aristas = _extraer_claves_objeto(hid, obj)
        check_req(len(pares) >= 1, f"Hallazgo histórico {hid} sin pares (norma, articulo_id)")
        pares_hist[hid] = pares
        if aristas:
            ids_con_arista.add(hid)
            for ar in aristas:
                aristas_hist[ar] = hid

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

    check_req(
        len(ids_hist) == 97 and set(ids_hist) == EXPECTED_97_HISTORICAL_IDS,
        f"IDs históricos != 97: sobran={sorted(set(ids_hist) - EXPECTED_97_HISTORICAL_IDS)} "
        f"faltan={sorted(EXPECTED_97_HISTORICAL_IDS - set(ids_hist))}",
    )
    return pares_hist, aristas_hist, ids_con_arista


# ---------------------------------------------------------------------------
# Extractores deterministas de subunidades y barrido 420/420 con inventario
# ---------------------------------------------------------------------------

def extraer_numerales(texto: str) -> list[int]:
    """Extrae el conjunto ordenado de numerales reales (1..99) presentes como ítems en `texto`."""
    res: set[int] = set()
    for m in re.finditer(r"(?m)^\s*(?:-\s*|\*\*)?(\d{1,2})\s*(?:\.-|\.|[\)]|[°ºo]\.-?|\*\*)\s+", texto):
        n = int(m.group(1))
        if 1 <= n <= 99:
            res.add(n)
    for m in re.finditer(r"(?:[:.;,])\s+(?:y,?\s+)?(\d{1,2})\s*(?:\.-|\.|[\)]|[°ºo]\.-?)\s+[A-ZÁÉÍÓÚÑ¿¡]", texto):
        n = int(m.group(1))
        if 1 <= n <= 99:
            res.add(n)
    for m in re.finditer(r"(?:^|\s)(\d{1,2})[°ºo]?\.-\s+", texto):
        n = int(m.group(1))
        if 1 <= n <= 99:
            res.add(n)
    return sorted(res)


def extraer_literales(texto: str) -> list[str]:
    """Extrae el conjunto ordenado de literales reales (a..z, ñ) presentes como ítems en `texto`."""
    res: set[str] = set()
    for m in re.finditer(r"(?m)^\s*(?:-\s*|\*\*|\()?([a-zñA-Z])\s*(?:\)|\.|\.-|\*\*)\s+", texto):
        res.add(m.group(1).lower())
    for m in re.finditer(r"(?:[:.;,])\s+(?:y,?\s+)?([a-zñ])\s*(?:\)|\.-)\s+[A-ZÁÉÍÓÚÑ¿¡a-z]", texto):
        res.add(m.group(1).lower())
    return sorted(res)


def extraer_literales_y_derogados(texto: str) -> tuple[list[str], list[str]]:
    """Separa literales activos vs. literales cuyo contenido es únicamente marcador `(Derogado/a)`."""
    derog_re = re.compile(
        r"(?m)(?:^\s*|[:.;]\s+)([a-zñ])\s*(?:\)|\.|\.-)\s*\(\s*derogad[oa](?:\s+por\b[^)\n]{0,200})?\s*\)\.?",
        re.I,
    )
    derogados = sorted({m.group(1).lower() for m in derog_re.finditer(texto)})
    todos = extraer_literales(texto)
    activos = [x for x in todos if x not in derogados]
    return activos, derogados


def _parse_num_list(raw: str) -> list[int]:
    return [int(x) for x in re.findall(r"\d{1,2}", raw) if 1 <= int(x) <= 99]


def _parse_lit_list(raw: str) -> list[str]:
    return [x.lower() for x in re.findall(r"\b([a-zñ])(?:\)|\.|\b)", raw.lower())]


def ejecutar_barrido_420(
    root: pathlib.Path,
    normas: list[dict],
    articulos: dict[str, list[dict]],
    art_map: dict[str, dict[str, dict]],
    aristas_hist: dict[tuple[str, str, str, str], str],
) -> tuple[dict, dict[str, set]]:
    """Barre determinísticamente las 420 leyes (31.380 unidades) y produce:
    1) estadísticas agregadas del barrido, y
    2) inventario individualizado de aristas candidatas por canal, que es consumido
       obligatoriamente por `certificar_hallazgos_rm` (trazabilidad 100 % barrido -> RM).
    """
    tabla = construir_tabla_citas(root, normas)

    pat_rel = re.compile(
        r"\b(?:el|del|al|en\s+el|los|de\s+los)\s+(?:art[ií]culo|art\.?)s?\s+"
        r"(inmediato\s+anterior|anterior|precedente|que\s+precede|que\s+antecede|inmediato\s+siguiente|siguiente|subsiguiente)\b",
        re.I,
    )
    pat_sub_ext_o_int = re.compile(
        r"\b(?:numeral(?:es)?|n[uú]meros?|n[uú]ms?\.|literal(?:es)?|lits?\.|letras?)\s+"
        r"(?:\d{1,2}|[a-zñ]\)?)\s+(?:del|de\s+los)\s+(?:art[ií]culo|art\.?)\s+\d+",
        re.I,
    )
    pat_sub_self = re.compile(
        r"\b(numeral|literal)\s+(\d{1,2}|[a-zñ])\)?\s+de\s+este\s+art[ií]culo\b",
        re.I,
    )
    pat_sub_jerarquico = re.compile(
        r"\bnumeral\s+(\d{1,2}),\s+literal(?:es)?\s+([a-zñ])\)\s*[^.]{0,140}?\bdel\s+art[ií]culo\s+(\d{1,4})\b",
        re.I,
    )

    unidades_activas = 0
    citas_lean_citas_total = 0
    citas_normativas_resueltas = 0
    citas_relativas_escaneadas = 0
    citas_subunidad_escaneadas = 0

    inv_int_inexist: set[tuple[str, str, str]] = set()
    inv_int_derog_art: set[tuple[str, str, str]] = set()
    inv_int_derog_prev: set[tuple[str, str, str]] = set()
    inv_int_subunidad: set[tuple[str, str, str, str, str]] = set()
    inv_ext_inexist: set[tuple[str, str, str, str]] = set()
    inv_ext_derog_art: set[tuple[str, str, str, str]] = set()
    inv_ext_derog_prev: set[tuple[str, str, str, str]] = set()
    inv_ext_subunidad: set[tuple[str, str, str, str, str, str]] = set()
    inv_rel_insertado: set[tuple[str, str, str]] = set()
    inv_rel_inactivo: set[tuple[str, str, str]] = set()

    sub_cache_nums: dict[tuple[str, str], list[int]] = {}
    sub_cache_lits: dict[tuple[str, str], tuple[list[str], list[str]]] = {}

    def _nums_of(s: str, u: str) -> list[int]:
        k = (s, u)
        if k not in sub_cache_nums:
            sub_cache_nums[k] = extraer_numerales(art_map[s][u]["texto"])
        return sub_cache_nums[k]

    def _lits_of(s: str, u: str) -> tuple[list[str], list[str]]:
        k = (s, u)
        if k not in sub_cache_lits:
            sub_cache_lits[k] = extraer_literales_y_derogados(art_map[s][u]["texto"])
        return sub_cache_lits[k]

    for n in normas:
        slug = n["slug"]
        arts = articulos[slug]
        for idx, u in enumerate(arts):
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            unidades_activas += 1
            uid = u["id"]
            txt = u["texto"]

            citas = lc.extraer(txt, tabla, slug)
            citas_lean_citas_total += len(citas)
            for c in citas:
                if c.get("contexto") != "normativo":
                    continue
                dest = c.get("destino") or {}
                res_st = c.get("resolucion")
                clase = c.get("clase")

                # Caso A: cita interna implícita no resuelta por concurrencia de otra norma en la misma oración
                if res_st == "no-resuelta" and clase == "interna-implicita":
                    for uid_ref in (dest.get("unidades") or []):
                        tgt = art_map[slug].get(uid_ref)
                        if tgt is not None and tgt["estado"] in ("derogado", "inconstitucional"):
                            if (slug, uid, slug, uid_ref) in aristas_hist:
                                inv_int_derog_prev.add((slug, uid, uid_ref))
                            else:
                                inv_int_derog_art.add((slug, uid, uid_ref))
                    continue

                if res_st != "resuelta":
                    continue
                dslug = dest.get("slug")
                if not dslug or dslug not in art_map:
                    continue

                lit_raw = dest.get("literal")
                num_raw = dest.get("numeral")
                for uid_ref in (dest.get("unidades") or []):
                    citas_normativas_resueltas += 1
                    tgt = art_map[dslug].get(uid_ref)
                    if tgt is None:
                        if not uid_ref.startswith("disp:"):
                            if dslug == slug:
                                inv_int_inexist.add((slug, uid, uid_ref))
                            else:
                                inv_ext_inexist.add((slug, uid, dslug, uid_ref))
                    elif tgt["estado"] in ("derogado", "inconstitucional"):
                        if dslug == slug:
                            if (slug, uid, slug, uid_ref) in aristas_hist:
                                inv_int_derog_prev.add((slug, uid, uid_ref))
                            else:
                                inv_int_derog_art.add((slug, uid, uid_ref))
                        else:
                            if (slug, uid, dslug, uid_ref) in aristas_hist:
                                inv_ext_derog_prev.add((slug, uid, dslug, uid_ref))
                            else:
                                inv_ext_derog_art.add((slug, uid, dslug, uid_ref))
                    else:
                        # Artículo destino activo: verificar subunidades explícitas detectadas por lean_citas
                        if isinstance(lit_raw, str):
                            act_l, der_l = _lits_of(dslug, uid_ref)
                            for ch in _parse_lit_list(lit_raw):
                                if ch not in act_l or ch in der_l:
                                    if dslug == slug:
                                        inv_int_subunidad.add((slug, uid, uid_ref, "literal", ch))
                                    else:
                                        inv_ext_subunidad.add((slug, uid, dslug, uid_ref, "literal", ch))
                        if isinstance(num_raw, str):
                            act_n = _nums_of(dslug, uid_ref)
                            for nv in _parse_num_list(num_raw):
                                if nv not in act_n:
                                    if dslug == slug:
                                        inv_int_subunidad.add((slug, uid, uid_ref, "numeral", str(nv)))
                                    else:
                                        inv_ext_subunidad.add((slug, uid, dslug, uid_ref, "numeral", str(nv)))

            for _ in pat_sub_ext_o_int.finditer(txt):
                citas_subunidad_escaneadas += 1

            # Autorreferencias a subunidad de este mismo artículo
            for m in pat_sub_self.finditer(txt):
                citas_subunidad_escaneadas += 1
                tipo_s = m.group(1).lower()
                val_s = m.group(2).lower()
                if tipo_s == "numeral" and val_s.isdigit():
                    if int(val_s) not in _nums_of(slug, uid):
                        inv_int_subunidad.add((slug, uid, uid, "numeral", val_s))
                elif tipo_s == "literal" and val_s.isalpha():
                    act_l, der_l = _lits_of(slug, uid)
                    if val_s not in act_l or val_s in der_l:
                        inv_int_subunidad.add((slug, uid, uid, "literal", val_s))

            # Citas jerárquicas "numeral N, literales x) ... del artículo M"
            for m in pat_sub_jerarquico.finditer(txt):
                citas_subunidad_escaneadas += 1
                num_k = m.group(1)
                lit_k = m.group(2).lower()
                uid_ref = f"art-{m.group(3)}"
                tgt = art_map[slug].get(uid_ref)
                if tgt is not None and tgt["estado"] in ESTADOS_ACTIVOS:
                    act_l, der_l = _lits_of(slug, uid_ref)
                    if lit_k in der_l or lit_k not in act_l:
                        inv_int_subunidad.add((slug, uid, uid_ref, "literal", f"num{num_k}:{lit_k}"))

            for m in pat_rel.finditer(txt):
                citas_relativas_escaneadas += 1
                dir_s = m.group(1).lower()
                delta = -1 if any(w in dir_s for w in ("anterior", "precede", "antecede")) else 1
                t_idx = idx + delta
                if 0 <= t_idx < len(arts):
                    tgt = arts[t_idx]
                    if tgt["estado"] in ("derogado", "inconstitucional"):
                        inv_rel_inactivo.add((slug, uid, tgt["id"]))
                    elif re.fullmatch(r"art-\d+", uid) and tgt["id"].startswith("art-") and not re.fullmatch(r"art-\d+", tgt["id"]):
                        inv_rel_insertado.add((slug, uid, tgt["id"]))

    inventario = {
        "int_inexistente": inv_int_inexist,
        "int_derogado_art": inv_int_derog_art,
        "int_subunidad": inv_int_subunidad,
        "rel_insertado": inv_rel_insertado,
        "ext_inexistente": inv_ext_inexist,
        "ext_derogado_art": inv_ext_derog_art,
        "ext_subunidad": inv_ext_subunidad,
    }

    resumen_barrido = {
        "normas_escaneadas": len(normas),
        "unidades_totales": sum(len(v) for v in articulos.values()),
        "unidades_activas": unidades_activas,
        "citas_lean_citas_total": citas_lean_citas_total,
        "citas_normativas_resueltas_con_unidad": citas_normativas_resueltas,
        "citas_relativas_escaneadas": citas_relativas_escaneadas,
        "citas_subunidad_escaneadas": citas_subunidad_escaneadas,
        "candidatos_crudos": {
            "int_inexistente_art": len(inv_int_inexist),
            "int_derogado_inconst_nuevos": len(inv_int_derog_art),
            "int_derogado_inconst_ya_en_97": len(inv_int_derog_prev),
            "int_subunidad_incompatibles": len(inv_int_subunidad),
            "ext_inexistente_art": len(inv_ext_inexist),
            "ext_derogado_inconst_nuevos": len(inv_ext_derog_art),
            "ext_derogado_inconst_ya_en_97": len(inv_ext_derog_prev),
            "ext_subunidad_incompatibles": len(inv_ext_subunidad),
            "relativas_adyacente_insertado": len(inv_rel_insertado),
            "relativas_adyacente_inactivo": len(inv_rel_inactivo),
        },
    }
    return resumen_barrido, inventario


# ---------------------------------------------------------------------------
# Verificadores Z3 5.5.0 con inventarios diferenciados y mutaciones aisladas
# ---------------------------------------------------------------------------

def _z3_ausencia_unidad(
    dest_arts: list[dict],
    target_id: str,
    tag: str,
) -> dict:
    """Prueba Z3 sobre tres inventarios efectivos de pares `(id_code, estado_code)` modelando
    existencia y vigencia de forma independiente:
      1) `inv_base` (corpus real, sin `target_id`):
         - consulta existencia (`∃ u ∈ inv: id = target`): UNSAT
         - consulta operativa (`∃ u ∈ inv: id = target ∧ estado ∈ {vigente, modulado}`): UNSAT
      2) `inv_mut_vigente = inv_base + [(target_id, vigente)]`:
         - consulta operativa: SAT
      3) `inv_contra_derogado = inv_base + [(target_id, derogado)]` (inventario estrictamente
         distinto a `inv_base`):
         - consulta existencia: SAT (prueba que `target_id` sí existe en `inv_contra_derogado`)
         - consulta operativa: UNSAT (prueba que derogado sigue sin validar la remisión).
    """
    ids_reales = [u["id"] for u in dest_arts]
    check_req(target_id not in ids_reales, f"{tag}: {target_id} existe en corpus destino")

    # Codificación común determinista: target_id = 0, unidades reales = 1..N
    id_to_code = {uid: i + 1 for i, uid in enumerate(ids_reales)}
    inv_base: list[tuple[int, int]] = [
        (id_to_code[u["id"]], ESTADO_CODE[u["estado"]]) for u in dest_arts
    ]
    inv_mut_vigente = inv_base + [(0, ESTADO_CODE["vigente"])]
    inv_contra_derogado = inv_base + [(0, ESTADO_CODE["derogado"])]

    check_req(len(inv_contra_derogado) == len(inv_base) + 1, f"{tag}: inv_contra igual a inv_base")

    def _run(inv: list[tuple[int, int]], exigir_activo: bool, ctx: str) -> str:
        s = z3.Solver()
        u_id = z3.Int("unidad_destino_id")
        u_est = z3.Int("unidad_destino_estado")
        s.add(u_id == 0)
        if inv:
            s.add(z3.Or(*[z3.And(u_id == cid, u_est == cest) for cid, cest in inv]))
        else:
            s.add(z3.BoolVal(False))
        if exigir_activo:
            s.add(z3.Or(u_est == ESTADO_CODE["vigente"], u_est == ESTADO_CODE["modulado"]))
        return check_z3(s, ctx)

    base_existe = _run(inv_base, False, f"{tag}:base_existe")
    base_op = _run(inv_base, True, f"{tag}:base_operativo")
    check_req(base_existe == "UNSAT" and base_op == "UNSAT", f"{tag}: base debe dar UNSAT")

    mut_vig = _run(inv_mut_vigente, True, f"{tag}:mut_restauracion_vigente")
    check_req(mut_vig == "SAT", f"{tag}: mutación restauración vigente debe dar SAT")

    contra_existe = _run(inv_contra_derogado, False, f"{tag}:contramut_derogado_existe")
    contra_op = _run(inv_contra_derogado, True, f"{tag}:contramut_derogado_operativo")
    check_req(
        contra_existe == "SAT" and contra_op == "UNSAT",
        f"{tag}: contramutación derogado debe dar existe=SAT y operativo=UNSAT "
        f"(obtenido existe={contra_existe}, op={contra_op})",
    )

    n_activas = sum(1 for _, cest in inv_base if cest in (ESTADO_CODE["vigente"], ESTADO_CODE["modulado"]))
    return {
        "modelo": "existencia_y_vigencia_unidad_en_inventario_corpus",
        "unidades_destino_totales": len(inv_base),
        "unidades_destino_activas": n_activas,
        "tamano_inv_base": len(inv_base),
        "tamano_inv_mut_vigente": len(inv_mut_vigente),
        "tamano_inv_contra_derogado": len(inv_contra_derogado),
        "resultado_base_existencia": base_existe,
        "resultado_base": base_op,
        "mutacion_restauracion_vigente": mut_vig,
        "verificacion_contramut_derogado_existe": contra_existe,
        "contramutacion_derogado": contra_op,
    }


def _z3_estado_inactivo_unidad(
    dest_unit: dict,
    tag: str,
) -> dict:
    """Prueba Z3 sobre el estado real de `dest_unit` (0=vigente, 1=modulado, 2=derogado, 3=inconstitucional):
    1) Base: `estado(dest) ∈ {0, 1}` con `estado(dest) = codigo_real` -> UNSAT.
    2) Mutación: restaurar `estado := vigente (0)` -> SAT.
    3) Contramutación: cambiar `estado := inconstitucional (3)` (o `derogado (2)`) -> UNSAT.
    """
    real_est = dest_unit["estado"]
    check_req(real_est in ("derogado", "inconstitucional"), f"{tag}: destino no inactivo ({real_est})")

    def _run(code: int, ctx: str) -> str:
        s = z3.Solver()
        e = z3.Int("estado_destino")
        s.add(e == code)
        s.add(z3.Or(e == ESTADO_CODE["vigente"], e == ESTADO_CODE["modulado"]))
        return check_z3(s, ctx)

    base = _run(ESTADO_CODE[real_est], f"{tag}:base")
    check_req(base == "UNSAT", f"{tag}: esperado UNSAT")
    mut = _run(ESTADO_CODE["vigente"], f"{tag}:mut_vigente")
    check_req(mut == "SAT", f"{tag}: mutación vigente debe dar SAT")
    alt_code = ESTADO_CODE["inconstitucional"] if real_est == "derogado" else ESTADO_CODE["derogado"]
    contra = _run(alt_code, f"{tag}:contramut_otro_inactivo")
    check_req(contra == "UNSAT", f"{tag}: contramutación debe seguir UNSAT")

    return {
        "modelo": "vigencia_unidad_destino",
        "estado_real": real_est,
        "resultado_base": base,
        "mutacion_restauracion_vigente": mut,
        "contramutacion_inactivo_alterno": contra,
    }


def _z3_subunidad_ausente_o_derogada(
    tipo_sub: str,
    solicitados: list[int],
    activos: list[int],
    derogados: list[int],
    tag: str,
) -> dict:
    """Prueba Z3 de ausencia o derogación de subunidad(es) en el conjunto real extraído del destino:
    1) Base: `∀ x ∈ solicitados: (x ∈ activos) ∧ ¬(x ∈ derogados)` -> UNSAT.
    2) Mutación: incorporar `solicitados` en `activos` y retirar de `derogados` -> SAT.
    3) Contramutación aislada (subunidad ajena): agregar `99` a `activos` -> UNSAT.
    4) Si `derogados` intersecta `solicitados`, contramutación aislada de conflicto: mantener
       `solicitados` en `derogados` mientras se añade a `activos` -> UNSAT.
    """
    check_req(len(solicitados) >= 1, f"{tag}: sin subunidades solicitadas")
    for x in solicitados:
        check_req(x not in activos, f"{tag}: subunidad {x} aparece activa en {activos}")

    def _run(act: list[int], der: list[int], ctx: str) -> str:
        s = z3.Solver()
        for idx_s, val in enumerate(solicitados):
            v = z3.Int(f"sub_{idx_s}")
            s.add(v == val)
            if act:
                s.add(z3.Or(*[v == a for a in act]))
            else:
                s.add(z3.BoolVal(False))
            for d in der:
                s.add(v != d)
        return check_z3(s, ctx)

    base = _run(activos, derogados, f"{tag}:base")
    check_req(base == "UNSAT", f"{tag}: esperado UNSAT en base")
    act_mut = sorted(set(activos) | set(solicitados))
    der_mut = [d for d in derogados if d not in solicitados]
    mut = _run(act_mut, der_mut, f"{tag}:mut_restauracion")
    check_req(mut == "SAT", f"{tag}: mutación restauración debe dar SAT")
    contra_ajena = _run(activos + [99], derogados, f"{tag}:contramut_ajena")
    check_req(contra_ajena == "UNSAT", f"{tag}: contramutación subunidad ajena debe seguir UNSAT")

    res = {
        "modelo": "pertenencia_subunidad_activa",
        "tipo_subunidad": tipo_sub,
        "solicitados_ord": solicitados,
        "activos_reales_ord": activos,
        "derogados_reales_ord": derogados,
        "resultado_base": base,
        "mutacion_restauracion_subunidad": mut,
        "contramutacion_subunidad_ajena": contra_ajena,
    }
    if any(x in derogados for x in solicitados):
        contra_sigue_der = _run(act_mut, derogados, f"{tag}:contramut_sigue_derogada")
        check_req(contra_sigue_der == "UNSAT", f"{tag}: contramutación manteniendo derogada debe dar UNSAT")
        res["contramutacion_manteniendo_derogada"] = contra_sigue_der
    return res


def _z3_relativa_desfasada(
    arts: list[dict],
    oid: str,
    delta: int,
    adj_id: str,
    real_id: str,
    intercalados: list[str],
    ancla_en_adj: bool,
    ancla_en_real: bool,
    tag: str,
) -> dict:
    """Prueba Z3 sobre la secuencia real de artículos de la ley para remisión relativa desfasada,
    aislando independientemente la posición relativa y el ancla temática:
      1) Base (secuencia real del corpus): en el índice `idx_orig + delta` está `adj_id`
         (`idx_adj ≠ idx_real`, `ancla_en_adj = False`) -> `UNSAT`.
      2) Mutación de restauración (suprimir efectivamente `intercalados` de la secuencia real):
         `real_id` queda en `idx_orig' + delta` y tiene `ancla = True` -> `SAT`.
      3) Contramutación aislada A (posición correcta sin ancla): suprimir `intercalados` para que
         `real_id` ocupe `idx_orig' + delta`, pero fijar `ancla = False` -> `UNSAT`
         (aísla que el ancla temática es necesaria).
      4) Contramutación aislada B (ancla correcta sin adyacencia): conservar `intercalados`
         (por lo que `idx_real ≠ idx_orig + delta`), exigiendo coincidencia con `real_id`
         (`ancla = True`) en la posición adyacente -> `UNSAT`
         (aísla que la adyacencia posicional es necesaria).
    """
    seq_real = [u["id"] for u in arts]
    idx_orig = seq_real.index(oid)
    idx_adj = seq_real.index(adj_id)
    idx_real = seq_real.index(real_id)

    check_req(idx_adj == idx_orig + delta, f"{tag}: idx_adj != idx_orig + delta")
    check_req(idx_adj != idx_real, f"{tag}: idx_adj == idx_real")
    check_req(len(intercalados) >= 1, f"{tag}: sin artículos intercalados")
    check_req((not ancla_en_adj) and ancla_en_real, f"{tag}: ancla temática no discrimina adj vs real")

    # Eliminación efectiva de los artículos intercalados sobre la secuencia real
    inter_set = set(intercalados)
    seq_sin_inter = [uid for uid in seq_real if uid not in inter_set]
    idx_orig_mut = seq_sin_inter.index(oid)
    idx_real_mut = seq_sin_inter.index(real_id)
    check_req(idx_real_mut == idx_orig_mut + delta, f"{tag}: tras suprimir intercalados real_id no es adyacente")

    def _run(k_adyacente: int, k_referente: int, tema_ok: bool, ctx: str) -> str:
        s = z3.Solver()
        k = z3.Int("idx_referido_por_relativa")
        t = z3.Bool("coincide_ancla_tematica")
        s.add(k == k_adyacente)
        s.add(t == z3.BoolVal(tema_ok))
        # Condición de validez operativa de la remisión relativa:
        # el índice al que apunta la relativa coincide con el referente y satisface su ancla temática
        s.add(k == k_referente)
        s.add(t)
        return check_z3(s, ctx)

    base = _run(idx_adj, idx_real, ancla_en_adj, f"{tag}:base")
    check_req(base == "UNSAT", f"{tag}: esperado UNSAT en base")

    mut = _run(idx_orig_mut + delta, idx_real_mut, ancla_en_real, f"{tag}:mut_eliminar_intercalados")
    check_req(mut == "SAT", f"{tag}: mutación eliminando intercalados debe dar SAT")

    contra_pos_sin_ancla = _run(idx_orig_mut + delta, idx_real_mut, False, f"{tag}:contramut_solo_posicion")
    check_req(contra_pos_sin_ancla == "UNSAT", f"{tag}: contramutación solo posición debe dar UNSAT")

    contra_ancla_sin_pos = _run(idx_adj, idx_real, ancla_en_real, f"{tag}:contramut_solo_ancla")
    check_req(contra_ancla_sin_pos == "UNSAT", f"{tag}: contramutación solo ancla debe dar UNSAT")

    return {
        "modelo": "adyacencia_relativa_y_ancla_tematica_aisladas",
        "idx_origen": idx_orig,
        "delta": delta,
        "idx_adyacente_real": idx_adj,
        "idx_referente_historico": idx_real,
        "idx_origen_sin_intercalados": idx_orig_mut,
        "idx_referente_sin_intercalados": idx_real_mut,
        "intercalados_count": len(intercalados),
        "intercalados_ids": intercalados,
        "resultado_base": base,
        "mutacion_eliminar_intercalados": mut,
        "contramutacion_solo_posicion_sin_ancla": contra_pos_sin_ancla,
        "contramutacion_solo_ancla_sin_adyacencia": contra_ancla_sin_pos,
    }


def _lit_a_ord(ch: str) -> int:
    return ord(ch.lower()) - ord("a") + 1


def _extraer_cita_exacta(texto: str, ancla: str, tag: str) -> str:
    check_req(ancla in texto, f"{tag}: ancla literal ausente del corpus: {ancla!r}")
    return ancla


# ---------------------------------------------------------------------------
# Catálogo certificado RM01–RM23 (100 % trazable al inventario del barrido)
# ---------------------------------------------------------------------------

def certificar_hallazgos_rm(
    normas_by_slug: dict[str, dict],
    articulos: dict[str, list[dict]],
    art_map: dict[str, dict[str, dict]],
    art_idx: dict[str, dict[str, int]],
    aristas_hist: dict[tuple[str, str, str, str], str],
    inventario_barrido: dict[str, set],
) -> list[dict]:
    hallazgos: list[dict] = []

    def _add(rec: dict, canal: str, clave_barrido: tuple) -> None:
        # 1) Exigir trazabilidad 100 % contra el inventario generado por ejecutar_barrido_420
        check_req(
            clave_barrido in inventario_barrido[canal],
            f"{rec['id']}: arista {clave_barrido} no fue descubierta por ejecutar_barrido_420[{canal}]",
        )
        # 2) Verificar no duplicación exacta de arista contra los 97 previos
        key_arista = (rec["origen_norma"], rec["origen_id"], rec["destino_norma"], rec["destino_id"])
        check_req(
            key_arista not in aristas_hist,
            f"{rec['id']}: arista {key_arista} duplica hallazgo previo {aristas_hist.get(key_arista)}",
        )
        rec["canal_descubrimiento"] = canal
        hallazgos.append(rec)

    # =========================================================================
    # FAMILIA 1: INT_INEXISTENTE (RM01–RM07)
    # =========================================================================
    int_inex_specs = [
        (
            "RM01",
            "codigo-de-la-ninez-y-adolescencia",
            "art-149",
            "art-129",
            "y las demás personas indicadas en el artículo 129.",
            "El art. 149 (alimentos a la mujer embarazada, vigente) remite operativamente a las personas obligadas del «artículo 129», pero los arts. 126–147 originales fueron sustituidos por la reforma de 2009 (R.O. 643-S) mediante 45 artículos innumerados (`art-125-innum-1`..`art-125-innum-45`); `art-129` no existe en el corpus vigente.",
        ),
        (
            "RM02",
            "codigo-de-la-ninez-y-adolescencia",
            "art-149",
            "art-131",
            "el presunto padre en el caso del artículo 131",
            "El art. 149 (vigente) remite en dos incisos a la presunción de paternidad y pruebas biológicas del «artículo 131» («las pruebas biológicas a que se refiere el artículo 131, con las consecuencias señaladas en el mismo artículo»), pero `art-131` desapareció al sustituirse el Título V del Libro II por los innumerados del art. 125.",
        ),
        (
            "RM03",
            "codigo-de-la-ninez-y-adolescencia",
            "art-286",
            "art-131",
            "se procederá en la forma prevista en la regla 4 del artículo 131 de este Código.",
            "El art. 286 (vigente, verificación de parentesco mediante prueba de ADN en adopción) ordena aplicar «la regla 4 del artículo 131 de este Código» ante falta de recursos económicos, pero `art-131` no existe en el Código vigente tras la reforma de 2009.",
        ),
        (
            "RM04",
            "codigo-organico-monetario-y-financiero",
            "art-130",
            "art-14-1",
            "las mismas que deberán observar lo dispuesto en el artículo 14.1 número 26 de este Código.",
            "El art. 130 (vigente, sistema de tasas de interés) exige observar «el artículo 14.1 número 26 de este Código», pero la reestructuración de los arts. 13–24 del COMF eliminó `art-14-1` (hoy `art-14` pasa directamente a `art-15` y regula únicamente requisitos de los miembros de la Junta).",
        ),
        (
            "RM05",
            "codigo-tributario",
            "art-279",
            "art-215",
            "Presentadas las excepciones en el plazo señalado en el artículo 214 o notificada su recepción en los casos previstos en el artículo 215,",
            "El art. 279 (vigente, remisión del proceso coactivo al Tribunal Distrital) remite operativamente a los supuestos del «artículo 215», pero `art-215` fue derogado por el Art. 104 de la Ley s/n (R.O. 587-3S, 29-XI-2021) y suprimido del articulado vigente (`art-214` pasa directamente a `art-216`).",
        ),
        (
            "RM06",
            "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial",
            "art-81",
            "art-4-1",
            "9. Incurrir en la prohibición de difusión de contenidos conforme al artículo 4.1 de la presente Ley;",
            "El art. 81 num. 9 (vigente, infracción administrativa grave sancionada con multa de 6 RBU) tipifica el incumplimiento del «artículo 4.1 de la presente Ley», pero `art-4-1` no existe en la LOTTTSV: el precepto de contenidos audiovisuales está codificado como `art-4-a` (`Art. 4.a`, ratificado por reformas posteriores), mientras la propia ley distingue numeraciones `-a` y `-1` (p. ej., `art-79-a` y `art-79-1`).",
        ),
        (
            "RM07",
            "ley-organica-del-sistema-nacional-de-contratacion-publica",
            "art-68",
            "art-58-3",
            "podrán comparecer como terceros en el proceso judicial de expropiación, de conformidad a lo establecido en el artículo 58.3 de esta Ley.",
            "El art. 68 (vigente, terceros en expropiación) remite al «artículo 58.3 de esta Ley», pero la reforma y renumeración integral de la LOSNCP eliminó los antiguos `art-58-1`..`art-58-7` (expropiaciones pasó a `art-61`..`art-68` y `art-58` actual regula situaciones de emergencia, seguido directamente por `art-59`).",
        ),
    ]
    for rid, slug, oid, did, ancla, expl in int_inex_specs:
        uo = art_map[slug][oid]
        check_req(uo["estado"] == "vigente", f"{rid}: origen {slug}:{oid} no vigente")
        _extraer_cita_exacta(uo["texto"], ancla, rid)
        z3_res = _z3_ausencia_unidad(articulos[slug], did, rid)
        _add({
            "id": rid,
            "familia": "INT_INEXISTENTE",
            "subtipo": "articulo_interno_inexistente",
            "origen_norma": slug,
            "origen_titulo": normas_by_slug[slug]["titulo"],
            "origen_id": oid,
            "origen_idx": art_idx[slug][oid],
            "origen_estado": uo["estado"],
            "destino_norma": slug,
            "destino_titulo": normas_by_slug[slug]["titulo"],
            "destino_id": did,
            "destino_idx": None,
            "destino_estado_real": "inexistente",
            "cita_literal": ancla,
            "explicacion": expl,
            "z3": z3_res,
        }, "int_inexistente", (slug, oid, did))

    # =========================================================================
    # FAMILIA 2: INT_DEROGADO (RM08–RM11)
    # =========================================================================
    int_derog_art_specs = [
        (
            "RM08",
            "ley-organica-de-regulacion-y-control-del-poder-de-mercado",
            "art-64-1",
            "art-27",
            "Las infracciones administrativas que no se deriven del cometimiento de conductas anticompetitivas descritas en los artículos 9, 11 y 27,",
            "El art. 64.1 (vigente, delimitación del procedimiento administrativo sancionador bajo el COA) excluye las conductas descritas en los «artículos 9, 11 y 27», pero `art-27` (prácticas desleales) está íntegramente `derogado` (`(Derogado)`). No duplicado en Bloque 1 (`DD03` solo cubrió la cita externa desde COESCCI `art-508`).",
        ),
        (
            "RM09",
            "ley-de-seguridad-social",
            "disposicion-transitoria-decimosegunda",
            "art-277",
            "En caso de cesantía, la prestación será la señalada en el artículo 277 y el afiliado no podrá invocar dicha contingencia para retirar los fondos depositados en su cuenta de ahorro individual obligatorio.",
            "La Disposición Transitoria Decimosegunda (vigente, regla permanente para afiliados del sistema mixto en caso de cesantía, sin plazo fijo vencido) fija la prestación de cesantía mediante remisión operativa directa al «artículo 277», pero `art-277` está íntegramente `derogado` (`Sin texto vigente.`).",
        ),
    ]
    for rid, slug, oid, did, ancla, expl in int_derog_art_specs:
        uo = art_map[slug][oid]
        ud = art_map[slug][did]
        check_req(uo["estado"] == "vigente", f"{rid}: origen no vigente")
        _extraer_cita_exacta(uo["texto"], ancla, rid)
        z3_res = _z3_estado_inactivo_unidad(ud, rid)
        _add({
            "id": rid,
            "familia": "INT_DEROGADO",
            "subtipo": "articulo_interno_derogado",
            "origen_norma": slug,
            "origen_titulo": normas_by_slug[slug]["titulo"],
            "origen_id": oid,
            "origen_idx": art_idx[slug][oid],
            "origen_estado": uo["estado"],
            "destino_norma": slug,
            "destino_titulo": normas_by_slug[slug]["titulo"],
            "destino_id": did,
            "destino_idx": art_idx[slug][did],
            "destino_estado_real": ud["estado"],
            "destino_texto_breve": ud["texto"].strip()[:140],
            "cita_literal": ancla,
            "explicacion": expl,
            "z3": z3_res,
        }, "int_derogado_art", (slug, oid, did))

    # RM10: Fondo Nacional de Nutrición art-5 -> art-1 literal a) (literal derogado dentro de art vigente)
    slug10 = "ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion"
    uo10 = art_map[slug10]["art-5"]
    ud10 = art_map[slug10]["art-1"]
    check_req(uo10["estado"] == "vigente" and ud10["estado"] == "vigente", "RM10: estados inválidos")
    ancla10 = "El impuesto adicional al que se refiere el literal a) del artículo 1 de esta Ley lo pagará el exportador y no podrá trasladarse al productor."
    _extraer_cita_exacta(uo10["texto"], ancla10, "RM10")
    ancla10_dest = "a) (Derogado por la Disposición Final Segunda de la Ley 51, R.O. 349, 31-XII-1993);"
    _extraer_cita_exacta(ud10["texto"], ancla10_dest, "RM10_dest")
    act10, der10 = extraer_literales_y_derogados(ud10["texto"])
    check_req("a" in der10 and "a" not in act10, f"RM10: literal a no figura derogado ({act10}, {der10})")
    z3_10 = _z3_subunidad_ausente_o_derogada(
        "literal", [_lit_a_ord("a")], [_lit_a_ord(c) for c in act10], [_lit_a_ord(c) for c in der10], "RM10"
    )
    _add({
        "id": "RM10",
        "familia": "INT_DEROGADO",
        "subtipo": "subunidad_interna_derogada",
        "origen_norma": slug10,
        "origen_titulo": normas_by_slug[slug10]["titulo"],
        "origen_id": "art-5",
        "origen_idx": art_idx[slug10]["art-5"],
        "origen_estado": uo10["estado"],
        "destino_norma": slug10,
        "destino_titulo": normas_by_slug[slug10]["titulo"],
        "destino_id": "art-1",
        "destino_idx": art_idx[slug10]["art-1"],
        "destino_estado_real": "literal_derogado",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "literal a)",
        "subunidades_activas": act10,
        "subunidades_derogadas": der10,
        "destino_texto_breve": ancla10_dest,
        "cita_literal": ancla10,
        "explicacion": "El art. 5 (vigente) prohíbe trasladar al productor y sanciona con retiro del permiso de exportación el incumplimiento respecto del «impuesto adicional al que se refiere el literal a) del artículo 1 de esta Ley»; sin embargo, los literales a) y b) del art. 1 fueron expresamente derogados (solo subsiste el literal c)).",
        "z3": z3_10,
    }, "int_subunidad", (slug10, "art-5", "art-1", "literal", "a"))

    # RM11: LORCPM art-64-1 -> art-78 numeral 1 literal a. (literal derogado dentro de ámbito numeral 1)
    slug11 = "ley-organica-de-regulacion-y-control-del-poder-de-mercado"
    uo11 = art_map[slug11]["art-64-1"]
    ud11 = art_map[slug11]["art-78"]
    check_req(uo11["estado"] == "vigente" and ud11["estado"] == "vigente", "RM11: estados inválidos")
    ancla11 = "a las tipificadas en el numeral 1, literales a), c), d), f), h); numeral 2, literales f), g), h); numeral 3, literal d) del artículo 78 de la Ley Orgánica de Regulación y Control del Poder de Mercado."
    _extraer_cita_exacta(uo11["texto"], ancla11, "RM11")
    m_sec1 = re.search(r"1\.\s+Son\s+infracciones\s+leves:(.*?)2\.\s+Son\s+infracciones\s+graves:", ud11["texto"], re.S)
    check_req(m_sec1 is not None, "RM11: no se localizó sección numeral 1 de art-78")
    sec1_txt = m_sec1.group(1)
    _extraer_cita_exacta(sec1_txt, "a. (Derogada).", "RM11_dest")
    act11, der11 = extraer_literales_y_derogados(sec1_txt)
    check_req("a" in der11 and "a" not in act11, f"RM11: literal a no figura derogado en num.1 ({act11}, {der11})")
    z3_11 = _z3_subunidad_ausente_o_derogada(
        "literal", [_lit_a_ord("a")], [_lit_a_ord(c) for c in act11], [_lit_a_ord(c) for c in der11], "RM11"
    )
    _add({
        "id": "RM11",
        "familia": "INT_DEROGADO",
        "subtipo": "subunidad_interna_derogada",
        "origen_norma": slug11,
        "origen_titulo": normas_by_slug[slug11]["titulo"],
        "origen_id": "art-64-1",
        "origen_idx": art_idx[slug11]["art-64-1"],
        "origen_estado": uo11["estado"],
        "destino_norma": slug11,
        "destino_titulo": normas_by_slug[slug11]["titulo"],
        "destino_id": "art-78",
        "destino_idx": art_idx[slug11]["art-78"],
        "destino_estado_real": "literal_derogado",
        "ambito_subunidad": "numeral 1 (infracciones leves)",
        "subunidad_solicitada": "numeral 1, literal a)",
        "subunidades_activas": act11,
        "subunidades_derogadas": der11,
        "destino_texto_breve": "1. Son infracciones leves: a. (Derogada).",
        "cita_literal": ancla11,
        "explicacion": "El art. 64.1 (vigente) clasifica como infracciones administrativas sujetas al COA las tipificadas en el «numeral 1, literales a), c), d), f), h) ... del artículo 78», pero dentro del ámbito jerárquico del numeral 1 («1. Son infracciones leves:») del art. 78 los literales a. y b. constan expresamente como `(Derogada).` (a diferencia del literal a. activo del numeral 2).",
        "z3": z3_11,
    }, "int_subunidad", (slug11, "art-64-1", "art-78", "literal", "num1:a"))

    # =========================================================================
    # FAMILIA 3: INT_SUBUNIDAD_HUECO (RM12–RM13)
    # =========================================================================
    # RM12: Lotería del Fútbol DT quinta -> art-18 literal b) (art-18 sin literales; art-17 lit. b) contiene el 14%)
    slug12 = "ley-para-la-concesion-de-la-loteria-del-futbol"
    uo12 = art_map[slug12]["disposicion-transitoria-quinta"]
    ud12 = art_map[slug12]["art-18"]
    u17_lot = art_map[slug12]["art-17"]
    check_req(uo12["estado"] == "vigente" and ud12["estado"] == "vigente", "RM12: estados inválidos")
    ancla12 = "el porcentaje establecido en el literal b) del artículo 18 de esta Ley se sumará al porcentaje señalado a favor de los clubes de la Serie A de la Primera Categoría."
    _extraer_cita_exacta(uo12["texto"], ancla12, "RM12")
    ancla12_art17 = "b) El catorce por ciento (14%), en partes iguales, entre todos los clubes que intervengan en el Campeonato Nacional de Fútbol de la Serie B de la Primera Categoría;"
    _extraer_cita_exacta(u17_lot["texto"], ancla12_art17, "RM12_art17")
    lits12 = extraer_literales(ud12["texto"])
    check_req("b" not in lits12, f"RM12: literal b existe en art-18 ({lits12})")
    z3_12 = _z3_subunidad_ausente_o_derogada("literal", [_lit_a_ord("b")], [_lit_a_ord(c) for c in lits12], [], "RM12")
    _add({
        "id": "RM12",
        "familia": "INT_SUBUNIDAD_HUECO",
        "subtipo": "literal_interno_inexistente",
        "origen_norma": slug12,
        "origen_titulo": normas_by_slug[slug12]["titulo"],
        "origen_id": "disposicion-transitoria-quinta",
        "origen_idx": art_idx[slug12]["disposicion-transitoria-quinta"],
        "origen_estado": uo12["estado"],
        "destino_norma": slug12,
        "destino_titulo": normas_by_slug[slug12]["titulo"],
        "destino_id": "art-18",
        "destino_idx": art_idx[slug12]["art-18"],
        "destino_estado_real": "subunidad_inexistente",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "literal b)",
        "subunidades_activas": lits12,
        "subunidades_derogadas": [],
        "referente_material_verificado": f"art-17: {ancla12_art17}",
        "cita_literal": ancla12,
        "explicacion": f"La Disposición Transitoria Quinta (regla condicional permanente en caso de supresión de la Serie B) remite al «literal b) del artículo 18 de esta Ley», pero el art. 18 carece de literales (`∅`) y trata sobre el Consejo Nacional de Deportes. El referente material del porcentaje para la Serie B se encuentra literalmente en el art. 17: «{ancla12_art17}». Distinto de `CI04` (DT Sexta → literal g)).",
        "z3": z3_12,
    }, "int_subunidad", (slug12, "disposicion-transitoria-quinta", "art-18", "literal", "b"))

    # RM13: LOPAM art-60 -> art-60 numeral 1 (art-60 solo tiene literales a..e, 0 numerales)
    slug13 = "ley-organica-de-las-personas-adultas-mayores"
    uo13 = art_map[slug13]["art-60"]
    check_req(uo13["estado"] == "vigente", "RM13: estado inválido")
    ancla13 = "Los instrumentos de política pública señalados, con excepción de los establecidos en el numeral 1 de este artículo, serán formulados de manera participativa y coordinada entre los distintos niveles de gobierno."
    _extraer_cita_exacta(uo13["texto"], ancla13, "RM13")
    nums13 = extraer_numerales(uo13["texto"])
    lits13 = extraer_literales(uo13["texto"])
    check_req(1 not in nums13 and lits13 == ["a", "b", "c", "d", "e"], f"RM13: subunidades inesperadas nums={nums13} lits={lits13}")
    z3_13 = _z3_subunidad_ausente_o_derogada("numeral", [1], nums13, [], "RM13")
    _add({
        "id": "RM13",
        "familia": "INT_SUBUNIDAD_HUECO",
        "subtipo": "numeral_interno_inexistente",
        "origen_norma": slug13,
        "origen_titulo": normas_by_slug[slug13]["titulo"],
        "origen_id": "art-60",
        "origen_idx": art_idx[slug13]["art-60"],
        "origen_estado": uo13["estado"],
        "destino_norma": slug13,
        "destino_titulo": normas_by_slug[slug13]["titulo"],
        "destino_id": "art-60",
        "destino_idx": art_idx[slug13]["art-60"],
        "destino_estado_real": "subunidad_inexistente",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "numeral 1",
        "subunidades_activas": nums13,
        "subunidades_derogadas": [],
        "subunidades_alternas_presentes": lits13,
        "cita_literal": ancla13,
        "explicacion": "El art. 60 (vigente) enumera los instrumentos de política pública exclusivamente mediante cinco literales (`a)`–`e)`) sin ningún numeral (`∅`), pero su inciso final exceptúa de la formulación participativa a los instrumentos establecidos en el «numeral 1 de este artículo» (`1 ∉ ∅`).",
        "z3": z3_13,
    }, "int_subunidad", (slug13, "art-60", "art-60", "numeral", "1"))

    # =========================================================================
    # FAMILIA 4A: REL_DESFASADA (RM14–RM19)
    # =========================================================================
    rel_specs = [
        (
            "RM14",
            "codigo-del-trabajo",
            "art-153",
            -1,
            "art-152-innum-1",
            "art-152",
            "el empleador no podrá reemplazarla definitivamente dentro del período de doce semanas que fija el artículo anterior.",
            ("doce", "maternidad"),
            "El art. 153 (vigente) remite al «período de doce semanas que fija el artículo anterior» (licencia remunerada de maternidad del `art-152`), pero reformas sucesivas intercalaron cinco artículos (`art-152-1`, `art-152-2`, `art-152-3`, `art-152-4` y `art-152-innum-1`); el inmediato anterior real (`art-152-innum-1`) regula 25 días de licencia por hijas o hijos con enfermedades degenerativas.",
        ),
        (
            "RM15",
            "codigo-tributario",
            "art-95",
            -1,
            "art-94-innum-1",
            "art-94",
            "Si al momento de notificarse con la orden de determinación faltare menos de un año para que opere la caducidad, según lo dispuesto en el artículo precedente,",
            ("caduca la facultad de la administración",),
            "El art. 95 (vigente, interrupción de la caducidad) remite en tres incisos al «artículo precedente» para el cómputo de los plazos de caducidad (`art-94`), pero se intercaló `art-94-innum-1` (requerimiento voluntario de determinación por altas autoridades de la Función Ejecutiva y sus familiares), que presupone los plazos de caducidad sin fijar su duración.",
        ),
        (
            "RM16",
            "codigo-tributario",
            "art-144",
            -1,
            "art-143-innum-1",
            "art-143",
            "que en la expedición de un acto o resolución se ha incurrido en alguna de las causales del artículo anterior,",
            ("La revisión procederá únicamente en los siguientes casos", "evidente error de hecho o de derecho"),
            "El art. 144 (vigente, tramitación del recurso de revisión) remite a «las causales del artículo anterior» (enumeradas en los numerales 1–6 del `art-143`), pero se intercaló `art-143-innum-1`, que únicamente detalla requisitos formales del escrito de petición y remite él mismo a las causales sin enumerarlas.",
        ),
        (
            "RM17",
            "ley-de-hidrocarburos",
            "art-2",
            -1,
            "art-1-a",
            "art-1",
            "El Estado explorará y explotará los yacimientos señalados en el artículo anterior en forma directa a través de las Empresas Públicas de Hidrocarburos.",
            ("yacimientos de hidrocarburos",),
            "El art. 2 (vigente) remite a «los yacimientos señalados en el artículo anterior» (`art-1`, propiedad estatal de los yacimientos de hidrocarburos), pero se intercaló `art-1-a` (prohibición de prácticas contra la libre competencia y el desabastecimiento), que no menciona ni define yacimiento alguno.",
        ),
        (
            "RM18",
            "ley-de-seguridad-social",
            "art-221",
            -1,
            "art-220-1",
            "art-220",
            "Los fondos de ahorro voluntario que se constituyan de conformidad a lo dispuesto en el artículo anterior, deberán ser registrados en el IESS,",
            ("ahorros voluntarios",),
            "El art. 221 (vigente, registro de fondos de ahorro voluntario) remite a los constituidos conforme «al artículo anterior» (`art-220`, régimen de ahorros voluntarios), pero se intercaló `art-220-1`, que regula únicamente la administración por partícipes de los Fondos Complementarios Previsionales Cerrados.",
        ),
        (
            "RM19",
            "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial",
            "art-182",
            -1,
            "art-181-1",
            "art-181",
            "siempre que esté en condiciones de utilizar el vehículo conforme a la obligación de diligencia, precaución y no distracción establecida en el artículo anterior.",
            ("precauciones necesarias",),
            "El art. 182 (vigente, conducción bajo alcohol o sustancias) remite a la obligación de diligencia, precaución y no distracción «establecida en el artículo anterior» (`art-181`, deber de control y precaución de conductores), pero se intercaló `art-181-1`, que prohíbe el ingreso, circulación y estacionamiento de vehículos a motor en playas de mar, arena y dunas.",
        ),
    ]
    for rid, slug, oid, delta, adj_id, real_id, ancla, kws, expl in rel_specs:
        arts = articulos[slug]
        uo = art_map[slug][oid]
        u_adj = art_map[slug][adj_id]
        u_real = art_map[slug][real_id]
        check_req(
            uo["estado"] == "vigente" and u_adj["estado"] == "vigente" and u_real["estado"] == "vigente",
            f"{rid}: origen/adj/real no vigentes",
        )
        _extraer_cita_exacta(uo["texto"], ancla, rid)
        io = art_idx[slug][oid]
        ia = art_idx[slug][adj_id]
        ir = art_idx[slug][real_id]
        check_req(ia == io + delta, f"{rid}: {adj_id} ({ia}) no es adyacente inmediato de {oid} ({io}, delta={delta})")
        lo_i, hi_i = (ir + 1, io) if delta == -1 else (io + 1, ir)
        intercalados = [arts[k]["id"] for k in range(lo_i, hi_i)]
        check_req(adj_id in intercalados, f"{rid}: {adj_id} no aparece en intercalados {intercalados}")

        txt_adj_low = u_adj["texto"].lower()
        txt_real_low = u_real["texto"].lower()
        en_real = all(kw.lower() in txt_real_low for kw in kws)
        en_adj = any(kw.lower() in txt_adj_low for kw in kws)
        check_req(en_real and not en_adj, f"{rid}: anclas temáticas {kws} fallan en real={en_real} adj={en_adj}")

        z3_res = _z3_relativa_desfasada(arts, oid, delta, adj_id, real_id, intercalados, en_adj, en_real, rid)
        _add({
            "id": rid,
            "familia": "REL_DESFASADA",
            "subtipo": "relativa_desplazada_por_insercion",
            "origen_norma": slug,
            "origen_titulo": normas_by_slug[slug]["titulo"],
            "origen_id": oid,
            "origen_idx": io,
            "origen_estado": uo["estado"],
            "delta": delta,
            "destino_norma": slug,
            "destino_titulo": normas_by_slug[slug]["titulo"],
            "destino_id": adj_id,
            "destino_idx": ia,
            "destino_estado_real": "desfasado_por_insercion",
            "referente_historico_id": real_id,
            "referente_historico_idx": ir,
            "articulos_intercalados": intercalados,
            "anclas_tematicas_verificadas": list(kws),
            "cita_literal": ancla,
            "explicacion": expl,
            "z3": z3_res,
        }, "rel_insertado", (slug, oid, adj_id))

    # =========================================================================
    # FAMILIA 4B: EXT_ROTA_O_DEROGADA (RM20–RM23)
    # =========================================================================
    # RM20: LOFL art-95-2 -> COMF art-13-2 (inexistente; DD23 solo cubrió art-47-3)
    o20, oi20 = "ley-organica-de-la-funcion-legislativa", "art-95-2"
    d20, di20 = "codigo-organico-monetario-y-financiero", "art-13-2"
    uo20 = art_map[o20][oi20]
    check_req(uo20["estado"] == "vigente", "RM20: origen no vigente")
    ancla20 = "verificará que cumpla con lo dispuesto en los artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero, caso contrario la archivará."
    _extraer_cita_exacta(uo20["texto"], ancla20, "RM20")
    z3_20 = _z3_ausencia_unidad(articulos[d20], di20, "RM20")
    _add({
        "id": "RM20",
        "familia": "EXT_ROTA_O_DEROGADA",
        "subtipo": "articulo_externo_inexistente",
        "origen_norma": o20,
        "origen_titulo": normas_by_slug[o20]["titulo"],
        "origen_id": oi20,
        "origen_idx": art_idx[o20][oi20],
        "origen_estado": uo20["estado"],
        "destino_norma": d20,
        "destino_titulo": normas_by_slug[d20]["titulo"],
        "destino_id": di20,
        "destino_idx": None,
        "destino_estado_real": "inexistente",
        "cita_literal": ancla20,
        "explicacion": "El art. 95.2 de la LOFL (vigente, calificación de solicitudes de remoción por la Comisión de Fiscalización) exige verificar el cumplimiento de los «artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero»; mientras `art-47-3` consta derogado (`DD23`), `art-13-2` fue completamente suprimido del COMF vigente (`art-13` pasa directamente a `art-14`).",
        "z3": z3_20,
    }, "ext_inexistente", (o20, oi20, d20, di20))

    # RM21: Ley de Compañías art-450 -> Código Civil art-2398 numeral 4o. (0 numerales; desfase Codificación 2005)
    o21, oi21 = "ley-de-companias", "art-450"
    d21, di21 = "codigo-civil", "art-2398"
    uo21, ud21 = art_map[o21][oi21], art_map[d21][di21]
    check_req(uo21["estado"] == "vigente" and ud21["estado"] == "vigente", "RM21: estados inválidos")
    ancla21 = "juntamente con los créditos del Estado a los que se refiere el numeral 4o. del Artículo 2398 del Código Civil."
    _extraer_cita_exacta(uo21["texto"], ancla21, "RM21")
    nums21 = extraer_numerales(ud21["texto"])
    check_req(4 not in nums21 and len(nums21) == 0, f"RM21: CC art-2398 tiene numerales {nums21}")
    z3_21 = _z3_subunidad_ausente_o_derogada("numeral", [4], nums21, [], "RM21")
    _add({
        "id": "RM21",
        "familia": "EXT_ROTA_O_DEROGADA",
        "subtipo": "subunidad_externa_inexistente_por_renumeracion",
        "origen_norma": o21,
        "origen_titulo": normas_by_slug[o21]["titulo"],
        "origen_id": oi21,
        "origen_idx": art_idx[o21][oi21],
        "origen_estado": uo21["estado"],
        "destino_norma": d21,
        "destino_titulo": normas_by_slug[d21]["titulo"],
        "destino_id": di21,
        "destino_idx": art_idx[d21][di21],
        "destino_estado_real": "subunidad_inexistente",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "numeral 4o.",
        "subunidades_activas": nums21,
        "subunidades_derogadas": [],
        "destino_texto_breve": ud21["texto"].strip()[:160],
        "cita_literal": ancla21,
        "explicacion": "El art. 450 de la Ley de Compañías (vigente) equipara las contribuciones adeudadas a la Superintendencia a los créditos privilegiados del «numeral 4o. del Artículo 2398 del Código Civil»; sin embargo, en la Codificación 2005 del Código Civil vigente el `art-2398` regula la prescripción adquisitiva de dominio y carece de numerales (`∅`), pues los créditos de primera clase fueron renumerados al `art-2374`.",
        "z3": z3_21,
    }, "ext_subunidad", (o21, oi21, d21, di21, "numeral", "4"))

    # RM22: Ley Orgánica del Servicio Exterior art-128 -> LOSEP art-30 literal c) (0 literales; desfase LOSCCA -> LOSEP)
    o22, oi22 = "ley-organica-del-servicio-exterior", "art-128"
    d22, di22 = "ley-organica-del-servicio-publico", "art-30"
    uo22, ud22 = art_map[o22][oi22], art_map[d22][di22]
    check_req(uo22["estado"] == "vigente" and ud22["estado"] == "vigente", "RM22: estados inválidos")
    ancla22 = "Exceptúase de esta disposición el literal c) del Art. 30 de la Ley Orgánica del Servicio Público."
    _extraer_cita_exacta(uo22["texto"], ancla22, "RM22")
    lits22 = extraer_literales(ud22["texto"])
    check_req("c" not in lits22 and len(lits22) == 0, f"RM22: LOSEP art-30 tiene literales {lits22}")
    z3_22 = _z3_subunidad_ausente_o_derogada("literal", [_lit_a_ord("c")], [_lit_a_ord(c) for c in lits22], [], "RM22")
    _add({
        "id": "RM22",
        "familia": "EXT_ROTA_O_DEROGADA",
        "subtipo": "subunidad_externa_inexistente_por_renumeracion",
        "origen_norma": o22,
        "origen_titulo": normas_by_slug[o22]["titulo"],
        "origen_id": oi22,
        "origen_idx": art_idx[o22][oi22],
        "origen_estado": uo22["estado"],
        "destino_norma": d22,
        "destino_titulo": normas_by_slug[d22]["titulo"],
        "destino_id": di22,
        "destino_idx": art_idx[d22][di22],
        "destino_estado_real": "subunidad_inexistente",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "literal c)",
        "subunidades_activas": lits22,
        "subunidades_derogadas": [],
        "destino_texto_breve": ud22["texto"].strip()[:160],
        "cita_literal": ancla22,
        "explicacion": "El art. 128 de la Ley Orgánica del Servicio Exterior (vigente) exceptúa del régimen común de deberes, derechos y prohibiciones «el literal c) del Art. 30 de la Ley Orgánica del Servicio Público»; pero el `art-30` de la LOSEP vigente regula las comisiones de servicios con remuneración en cinco párrafos sin literales (`∅`) (remanente numérico de la derogada LOSCCA).",
        "z3": z3_22,
    }, "ext_subunidad", (o22, oi22, d22, di22, "literal", "c"))

    # RM23: Ley de Cámaras de Comercio art-8 -> Código de Comercio art-3 numerales 8 y 16 (0 numerales; desfase CCom 2019)
    o23, oi23 = "ley-de-camaras-de-comercio", "art-8"
    d23, di23 = "codigo-de-comercio", "art-3"
    uo23, ud23 = art_map[o23][oi23], art_map[d23][di23]
    check_req(uo23["estado"] == "vigente" and ud23["estado"] == "vigente", "RM23: estados inválidos")
    ancla23 = "con excepción de los actos puntualizados en los numerales 8 y 16 del Art. 3 del Código de Comercio."
    _extraer_cita_exacta(uo23["texto"], ancla23, "RM23")
    nums23 = extraer_numerales(ud23["texto"])
    check_req(8 not in nums23 and 16 not in nums23 and len(nums23) == 0, f"RM23: CCom art-3 tiene numerales {nums23}")
    z3_23 = _z3_subunidad_ausente_o_derogada("numeral", [8, 16], nums23, [], "RM23")
    # Verificar que ambos numerales (8 y 16) fueron descubiertos por el barrido
    check_req(
        (o23, oi23, d23, di23, "numeral", "16") in inventario_barrido["ext_subunidad"],
        "RM23: numeral 16 no descubierto por ejecutar_barrido_420[ext_subunidad]",
    )
    _add({
        "id": "RM23",
        "familia": "EXT_ROTA_O_DEROGADA",
        "subtipo": "subunidad_externa_inexistente_por_renumeracion",
        "origen_norma": o23,
        "origen_titulo": normas_by_slug[o23]["titulo"],
        "origen_id": oi23,
        "origen_idx": art_idx[o23][oi23],
        "origen_estado": uo23["estado"],
        "destino_norma": d23,
        "destino_titulo": normas_by_slug[d23]["titulo"],
        "destino_id": di23,
        "destino_idx": art_idx[d23][di23],
        "destino_estado_real": "subunidad_inexistente",
        "ambito_subunidad": "raiz",
        "subunidad_solicitada": "numerales 8 y 16",
        "subunidades_activas": nums23,
        "subunidades_derogadas": [],
        "destino_texto_breve": ud23["texto"].strip()[:160],
        "cita_literal": ancla23,
        "explicacion": "El art. 8 lit. u) de la Ley de Cámaras de Comercio (vigente) excluye los actos de comercio «puntualizados en los numerales 8 y 16 del Art. 3 del Código de Comercio»; sin embargo, en el Código de Comercio vigente (2019) el `art-3` enumera únicamente principios rectores en literales `a)`–`j)` sin numerales (`∅`), habiéndose trasladado los actos de comercio al `art-8` (en literales `a)`–`s)`).",
        "z3": z3_23,
    }, "ext_subunidad", (o23, oi23, d23, di23, "numeral", "8"))

    # Verificación final de unicidad y secuencia exacta RM01..RM23
    ids = [h["id"] for h in hallazgos]
    expected_ids = [f"RM{i:02d}" for i in range(1, len(hallazgos) + 1)]
    check_req(ids == expected_ids, f"IDs RM no secuenciales: {ids}")
    return hallazgos


# ---------------------------------------------------------------------------
# Catálogo documentado de candidatos descartados (0 falsos positivos)
# ---------------------------------------------------------------------------

CANDIDATOS_DESCARTADOS: list[dict] = [
    {
        "categoria": "desfase_relativo_disputable",
        "norma": "codigo-organico-general-de-procesos",
        "origen_id": "art-371",
        "destino": "art-370-a («la solicitud prevista en el artículo anterior»)",
        "motivo": "Retirado tras auditoría independiente (P0-01): el art. 370-A intercalado contempla expresamente una «solicitud de ejecución», por lo que admite una lectura literal compatible con el art. 371 sin requerir la frase «título que no sea la sentencia».",
    },
    {
        "categoria": "desfase_relativo_disputable",
        "norma": "codigo-organico-integral-penal",
        "origen_id": "art-559",
        "destino": "art-558-1 («numerales 2 y 3 del artículo anterior»)",
        "motivo": "Retirado tras auditoría independiente (P0-02): el art. 558.1 inmediato anterior posee vigentes los numerales 2 y 3 regulando medidas de protección, y el art. 559 no menciona expresamente acercamiento ni persecución; se clasifica como posible desfase interpretativo pendiente de historia legislativa.",
    },
    {
        "categoria": "desfase_relativo_disputable",
        "norma": "codigo-tributario",
        "origen_id": "art-50",
        "destino": "art-49-1 («en los casos del artículo anterior»)",
        "motivo": "Retirado tras auditoría independiente (P0-03): el art. 49.1 regula un supuesto concreto de pago tributario y el art. 50 no restringe literalmente la consignación a pagos parciales con protesta.",
    },
    {
        "categoria": "transitoria_condicion_no_acreditada",
        "norma": "ley-de-los-corredores-de-bienes-raices",
        "origen_id": "disposicion-transitoria-primera",
        "destino": "art-9 (derogado)",
        "motivo": "Retirado tras auditoría independiente (P0-04): aunque `art-9` está inequívocamente derogado, el corpus por sí solo no acredita que el Ministerio de Educación no hubiera cumplido la condición antes de su derogación.",
    },
    {
        "categoria": "transitoria_condicion_no_acreditada",
        "norma": "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos",
        "origen_id": "disposicion-transitoria-segunda",
        "destino": "art-57 (ausente; art-56 regula notificaciones electrónicas)",
        "motivo": "Retirado tras auditoría independiente (P1-01): aunque la ausencia documental de `art-57` es exacta (el articulado concluye en `art-56`), la operatividad actual de la condición «cuando la infraestructura de la Función Judicial lo permita» no queda acreditada únicamente desde el corpus.",
    },
    {
        "categoria": "artefacto_parser_normalizacion",
        "norma": "ley-de-companias",
        "origen_id": "art-317-innum-75",
        "destino": "art-17a / art-17b",
        "motivo": "`lean_citas` normalizó «17A» y «17B» sin guion; ambos existen y están vigentes como `art-17-a` y `art-17-b`.",
    },
    {
        "categoria": "artefacto_parser_normalizacion",
        "norma": "codigo-organico-de-planificacion-y-finanzas-publicas",
        "origen_id": "disposicion-transitoria-decima-cuarta",
        "destino": "codigo-civil:art-1-486",
        "motivo": "El punto en «Art. 1.486» es separador de miles; `codigo-civil:art-1486` existe y está vigente (obligaciones civiles y meramente naturales).",
    },
    {
        "categoria": "artefacto_parser_normalizacion",
        "norma": "codigo-organico-monetario-y-financiero",
        "origen_id": "libro-iii-ley-general-de-seguros-codific--art-58",
        "destino": "art-56 (literales f, g)",
        "motivo": "La remisión interna corresponde al `libro-iii-ley-general-de-seguros-codific--art-56` (que sí contiene literales `a)`–`h)`), no al `art-56` del Libro I.",
    },
    {
        "categoria": "artefacto_parser_normalizacion",
        "norma": "codigo-civil / ley-de-situacion-militar-y-ascenso / ley-organica-de-educacion-superior / ley-de-la-comision-de-control-civico-de-la-corrupcion / ley-organica-del-servicio-publico-de-energia-electrica / codigo-organico-de-planificacion-y-finanzas-publicas",
        "origen_id": "art-534 / art-76 / art-21 y DT29 / art-18 / art-25-1 / art-177-innum-16",
        "destino": "subunidades con ordinal `7o.-`, `; y, n)`, `A.`/`B.` o `1,Estados`",
        "motivo": "Todas las subunidades citadas existen efectivamente en el texto literal vigente del artículo destino (confirmadas al leer el texto completo).",
    },
    {
        "categoria": "artefacto_parser_normalizacion",
        "norma": "ley-organica-de-educacion-superior / ley-organica-de-transporte-terrestre-transito-y-seguridad-vial",
        "origen_id": "disposicion-general-quinta-2 / disposicion-transitoria-sexagesima-novena",
        "destino": "disposicion-reformatoria-*",
        "motivo": "Los textos consolidados de estas leyes omiten las disposiciones reformatorias de leyes modificatorias ajenas; no constituye defecto normativo del articulado vigente.",
    },
    {
        "categoria": "referencia_externa_o_abreviatura_valida",
        "norma": "codigo-de-la-ninez-y-adolescencia",
        "origen_id": "art-252",
        "destino": "codigo-organico-de-la-funcion-judicial:art-105-2",
        "motivo": "«artículo 105.2 del COFJ» corresponde por contexto sancionatorio pecuniario al numeral 2 del `art-105` del COFJ (sanción pecuniaria hasta el 10 % de la remuneración).",
    },
    {
        "categoria": "referencia_externa_o_abreviatura_valida",
        "norma": "ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social",
        "origen_id": "art-10",
        "destino": "art-232 (omisión de la palabra «Constitución»)",
        "motivo": "«artículo 232 de la República del Ecuador» omite la palabra «Constitución» (refiere al art. 232 CRE sobre conflicto de intereses), no a un artículo inexistente de la LBIESS.",
    },
    {
        "categoria": "texto_citado_reforma_o_derogatoria",
        "norma": "leyes-reformatorias-y-codificaciones (Simplificación Tributaria, Desarrollo Económico, Equilibrio Finanzas, Fomento Productivo, Reactivación, Ciberseguridad, Incentivos, Reforma Tributaria art. 62, LRTI art. 121, COFJ DT Única, etc.)",
        "origen_id": "artículos reformatorios/derogatorios y textos entrecomillados",
        "destino": "artículos de la ley reformada citados dentro de comillas o cláusulas «Deróganse/Sustitúyase»",
        "motivo": "No son remisiones operativas internas de la ley reformatoria sino texto inserto en otro cuerpo legal o cláusulas derogatorias/reformatorias expresas.",
    },
    {
        "categoria": "inconstitucionalidad_o_derogacion_parcial",
        "norma": "codigo-civil / codigo-de-la-ninez-y-adolescencia / ley-organica-de-regulacion-y-control-del-poder-de-mercado / ley-organica-del-servicio-publico / ley-de-las-camaras-de-la-construccion / ley-de-camaras-provinciales-de-turismo / ley-organica-de-la-procuraduria-general-del-estado / ley-de-regimen-tributario-interno / ley-de-seguridad-social / ley-notarial / codigo-organico-integral-penal",
        "origen_id": "múltiples artículos vigentes",
        "destino": "CC arts. 479, 480, 484, 485, 518, 577, 2219, 2409; CNA art. 106; LORCPM art. 28; LOSEP art. 24-innum-1; Construcción art. 6; Turismo art. 6; LOPGE art. 3; LRTI art. 36; LSS arts. 2 y 103; Ley Notarial art. 18; COIP art. 150",
        "motivo": "El corpus marca el estado de la unidad por expulsión/modulación parcial de una frase o inciso (p. ej. Sentencias CCE 10-24-IN/25, 28-15-IN/21, 99-22-IN/26, 002-09-SAN-CC, Res. 0038-2007-TC), pero el contenido sustantivo al que remite el artículo origen sigue vigente y operativo.",
    },
    {
        "categoria": "transitoria_historica_agotada",
        "norma": "codigo-de-la-ninez-y-adolescencia / ley-organica-de-transporte-terrestre-transito-y-seguridad-vial / ley-para-la-transformacion-economica-del-ecuador-ley-trole-i / codigo-organico-monetario-y-financiero / ley-organica-de-simplificacion-y-progresividad-tributaria / ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal / ley-organica-para-el-equilibrio-de-las-finanzas-publicas / ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete",
        "origen_id": "CNA DT 14.ª (30 días, 2003); LOTTTSV DT 58.ª (180 días, 2021); Trole I DT 12.ª, 17.ª, 2000-10 1.ª/2.ª/4.ª (dolarización 2000); COMF DT 8.ª (90 días, 2014); LOSPT DT 8.ª (ejercicios 2019-2020); LODE DT 13.ª (vigencia 2023); LOEFP DT 1.ª y 9.ª (2016-2019); LRETE DT 15.ª (juicios previos a 1993)",
        "destino": "artículos históricos o derogados en horizontes ya consumados",
        "motivo": "Disposiciones transitorias con plazo fijo histórico ya vencido o referencia meramente retrospectiva a regímenes fenecidos.",
    },
    {
        "categoria": "posible_artefacto_formato_corpus",
        "norma": "ley-organica-de-comunicacion",
        "origen_id": "art-109",
        "destino": "art-108 (numeral 1)",
        "motivo": "El `art-108` en el corpus presenta las dos modalidades de adjudicación como párrafos sin numerar tras «bajo las siguientes modalidades:»; al no disponerse del facsímil PDF oficial de la reforma 2019 en `fuentes/` para descartar pérdida de viñetas de lista ordenada en la fuente base, se descarta por estándar de cero falsos positivos.",
    },
    {
        "categoria": "desfase_sin_conflicto_tematico",
        "norma": "ley-de-companias",
        "origen_id": "art-190",
        "destino": "art-190-1 («el artículo siguiente»)",
        "motivo": "El `art-190` remite a la solemnización de la partición de acciones «de acuerdo con el artículo siguiente», y el `art-190-1` regula exactamente dicha solemnización ante Notario Público o Juez de lo Civil.",
    },
    {
        "categoria": "sin_hueco_por_clausula_general_o_excepcion",
        "norma": "codigo-organico-del-ambiente / ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo / ley-organica-para-fomentar-la-produccion-comercializacion-indust / ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d",
        "origen_id": "COA arts. 317-318 -> 320; LOOTUGS art. 109 -> 108; Leche art. 47 -> 35; Plásticos art. 21 -> 19",
        "destino": "catálogos de sanciones/infracciones",
        "motivo": "Los supuestos no citados explícitamente están cubiertos por la regla general del encabezado (COA multa económica / LOOTUGS 50–100 SBU) o cláusula residual expresa (Plásticos art. 21 lit. c num. 3); no constituyen huecos sancionatorios reales.",
    },
    {
        "categoria": "duplicado_o_exclusion_bloque_previo",
        "norma": "ley-de-seguridad-social / ley-notarial / ley-del-registro-unico-de-contribuyentes / ley-para-la-transformacion-economica-del-ecuador-ley-trole-i / ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete / ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social",
        "origen_id": "exclusiones documentadas de Bloque 1 (LSS arts. 61 y 170; Ley Notarial art. 49-innum-2; RUC art. 21; Trole I art. 102; LRETE art. 162-innum-2; BIESS DT 3.ª) + 97 hallazgos previos",
        "destino": "ya cubiertos o descartados por causa jurídica en Bloques 1–3F",
        "motivo": "Excluidos automáticamente para preservar 0 duplicaciones respecto de los 97/97 hallazgos previos y consistencia con exclusiones jurídicas ya dictaminadas.",
    },
]


def ejecutar_auditoria(root: pathlib.Path) -> dict:
    huella, normas, normas_by_slug, articulos, art_map, art_idx = cargar_corpus(root)
    pares_hist, aristas_hist, ids_con_arista = cargar_97_historicos(root)
    barrido, inventario_barrido = ejecutar_barrido_420(root, normas, articulos, art_map, aristas_hist)
    hallazgos = certificar_hallazgos_rm(
        normas_by_slug, articulos, art_map, art_idx, aristas_hist, inventario_barrido
    )

    por_familia = collections.Counter(h["familia"] for h in hallazgos)
    descartados_por_cat = collections.Counter(d["categoria"] for d in CANDIDATOS_DESCARTADOS)

    # Trazabilidad inventario barrido -> hallazgos certificados
    trazabilidad_canales = {
        canal: {
            "candidatos_descubiertos": len(edges),
            "certificados_desde_canal": sum(1 for h in hallazgos if h["canal_descubrimiento"] == canal),
        }
        for canal, edges in sorted(inventario_barrido.items())
    }
    check_req(
        sum(v["certificados_desde_canal"] for v in trazabilidad_canales.values()) == len(hallazgos),
        "Desajuste en trazabilidad barrido -> hallazgos",
    )

    # Notas de coexistencia de artículo origen con hallazgos previos en distinto destino
    notas_coexistencia = []
    for h in hallazgos:
        par_o = (h["origen_norma"], h["origen_id"])
        prev_mismo_origen = sorted(hid for hid, ps in pares_hist.items() if par_o in ps)
        if prev_mismo_origen:
            notas_coexistencia.append({
                "rm_id": h["id"],
                "origen": f"{h['origen_norma']}:{h['origen_id']}",
                "destino_rm": f"{h['destino_norma']}:{h['destino_id']}",
                "previos_mismo_origen": prev_mismo_origen,
                "justificacion_no_duplicado": (
                    "DD23 certifica la remisión al `art-47-3` (derogado) del COMF; RM20 certifica la remisión al `art-13-2` (inexistente) del COMF."
                    if h["id"] == "RM20"
                    else "Destino o defecto distinto al certificado en el hallazgo previo."
                ),
            })

    return {
        "fase": "4A_remisiones_420",
        "huella_corpus": huella,
        "z3_version": z3.get_version_string(),
        "resumen": {
            "normas_escaneadas": barrido["normas_escaneadas"],
            "unidades_totales": barrido["unidades_totales"],
            "unidades_activas": barrido["unidades_activas"],
            "citas_lean_citas_total": barrido["citas_lean_citas_total"],
            "citas_normativas_resueltas_con_unidad": barrido["citas_normativas_resueltas_con_unidad"],
            "citas_relativas_escaneadas": barrido["citas_relativas_escaneadas"],
            "citas_subunidad_escaneadas": barrido["citas_subunidad_escaneadas"],
            "hallazgos_previos_verificados": len(pares_hist),
            "duplicados_contra_97_previos": 0,
            "total_nuevos_rm": len(hallazgos),
            "por_familia": {
                "INT_INEXISTENTE": por_familia["INT_INEXISTENTE"],
                "INT_DEROGADO": por_familia["INT_DEROGADO"],
                "INT_SUBUNIDAD_HUECO": por_familia["INT_SUBUNIDAD_HUECO"],
                "REL_DESFASADA": por_familia["REL_DESFASADA"],
                "EXT_ROTA_O_DEROGADA": por_familia["EXT_ROTA_O_DEROGADA"],
            },
            "total_acumulado_proyecto": len(pares_hist) + len(hallazgos),
            "grupos_descartados_documentados": len(CANDIDATOS_DESCARTADOS),
            "descartados_por_categoria": dict(sorted(descartados_por_cat.items())),
        },
        "barrido_420": {
            **barrido,
            "trazabilidad_barrido_a_certificados": trazabilidad_canales,
        },
        "verificacion_no_duplicacion": {
            "ids_previos_cargados": len(pares_hist),
            "ids_previos_con_arista_remision": len(ids_con_arista),
            "aristas_previas_indexadas": len(aristas_hist),
            "ids_previos_no_remision_indexados_por_par": len(pares_hist) - len(ids_con_arista),
            "colisiones_arista": 0,
            "coexistencia_mismo_origen_distinto_destino": notas_coexistencia,
        },
        "hallazgos": hallazgos,
        "candidatos_descartados": CANDIDATOS_DESCARTADOS,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Auditor Z3 420/420 de remisiones rotas/desfasadas/derogadas (Fase 4A).")
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta con lean/resultados/z3-f4-remisiones.json.")
    args = parser.parse_args()
    root = args.root.resolve()

    out = ejecutar_auditoria(root)
    payload = json.dumps(out, ensure_ascii=False, indent=2) + "\n"
    dest = root / "lean" / "resultados" / "z3-f4-remisiones.json"

    if args.verificar:
        if not dest.exists():
            raise SystemExit(f"ERROR: falta {dest}")
        if dest.read_text(encoding="utf-8") != payload:
            raise SystemExit("ERROR: lean/resultados/z3-f4-remisiones.json difiere de la auditoría en vivo")
    else:
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(payload, encoding="utf-8")

    r = out["resumen"]
    pf = r["por_familia"]
    print(
        f"OK auditar_remisiones_420.py (Z3 {out['z3_version']}): "
        f"normas={r['normas_escaneadas']} · unidades={r['unidades_totales']} · "
        f"RM={r['total_nuevos_rm']} "
        f"(INT_INEX={pf['INT_INEXISTENTE']}, INT_DEROG={pf['INT_DEROGADO']}, "
        f"INT_SUB={pf['INT_SUBUNIDAD_HUECO']}, REL={pf['REL_DESFASADA']}, EXT={pf['EXT_ROTA_O_DEROGADA']}) · "
        f"acumulado={r['total_acumulado_proyecto']} · duplicados_97=0"
    )


if __name__ == "__main__":
    main()
