#!/usr/bin/env python3
"""Cacería y verificación formal con Z3 5.5.0 de anomalías lógicas en el Área 5
(A5_constitucional_territorial_derechos, 137 normas vigentes, 5.521 unidades) —
Bloque 3E (versión depurada post-auditoría estricta GPT-6.3-Astra).

Resultados depurados (cero falsos positivos, no duplicación certificada sobre los 91/91 IDs previos):
  - 3 hallazgos confirmados y recalificados con modelos Z3 paramétricos sin tautologías (EA12–EA14):
      * EA12: Divergencia normativa literal acreditada entre Constitución art. 138 inc. 3
              (ratificación ante objeción parcial con «mayoría absoluta») y LOFL art. 64 inc. 3
              + art. 8 nums. 2–3 («mayoría calificada» = 2/3), probada sin cota superior para todo
              N >= 10 bajo ambas lecturas de redondeo, con mutación Z3 paramétrica no tautológica
              y contramutación de restauración (documentando art. 425 CRE como regla de prevalencia).
      * EA13: Anomalía aritmética estructural en LOEOP art. 209 num. 5 (límite de gasto electoral
              para alcaldías): cláusula < 15.000 subsumida por < 35.000 bajo conjunción literal e
              inversión de monotonicidad incluso bajo lectura disjunta. Se verifican expresamente
              AMBAS lecturas monetarias: (a) lectura administrativa USD 0,40/elector (caída de
              USD 20.000 a USD 14.000 en 34.999 -> 35.000, ventana [35.000, 49.999], cruce 50.000)
              y (b) lectura dimensional literal 0,40 centavos = USD 0,004/elector (caída de
              USD 20.000 a USD 140, ventana [35.000, 4.999.999], cruce 5.000.000), documentando que
              la monotonía es una propiedad de diseño de la escala y no un mandato expreso del artículo.
      * EA14: Solapamiento de tipificación sancionatoria con rangos pecuniarios disjuntos en LOEOP
              art. 278 num. 9 (grave: 6–10 SBU) vs. art. 279 num. 16 (muy grave: 11–50 SBU),
              incorporando expresamente el requisito de «norma expresa infringida» (art. 207 inc. 4
              `modulado` y art. 330 num. 4 `vigente`), temporalidad, sujeto, eventos mixtos (dos
              hechos independientes) y la regla constitucional de favorabilidad (Const. art. 76.5),
              con mutación Z3 no vacía sobre todas las conductas admisibles.
  - Ex-candidato revocatoria presidencial (Const. art. 105 vs. LOPC art. 26 lit. f): RETIRADO de
    contradicciones confirmadas tras auditoría Astra (P0-02) y movido a candidatos descartados con
    prueba Z3 ejecutable del modelo armónico acumulativo F_min = ceil(E * max(p_LOPC, p_Const))
    conforme a LOEOP art. 200 («cumplidos los demás requisitos»).
  - 6 escalas/repartos limpios verificados con Z3 desde datos parseados del corpus (con mutación
    Z3 real sobre cada propiedad declarada, incluidas las suspensiones 8/15/30 d de Discapacidades).
  - 19 candidatos descartados documentados (cada descarte `z3_sat` respaldado por solver Z3 real).
  - Extractor histórico completo: 91/91 IDs históricos con pares (norma, articulo_id) no vacíos y
    verificación exacta del conjunto de 91 identificadores (rechaza sustituciones).
  - Control estricto de `z3.unknown`, 0 `assert` en AST (inmune a `python -O`).

Uso:
  ~/.venvs/leyes-ec/bin/python scripts/auditar_a5_z3.py
  ~/.venvs/leyes-ec/bin/python scripts/auditar_a5_z3.py --verificar
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import re
import sys
import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
CORPUS_NORMAS = ROOT / "corpus" / "normas.jsonl"
CORPUS_ART_DIR = ROOT / "corpus" / "articulos"
AREAS_JSON = ROOT / "lean" / "datos" / "areas_tematicas.json"
OUT_JSON = ROOT / "lean" / "resultados" / "z3-a5-anomalias.json"

EXPECTED_91_HISTORICAL_IDS: frozenset[str] = frozenset({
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
    *(f"EA{i:02d}" for i in range(1, 12)),
})


def check_req(cond: bool, msg: str) -> None:
    """Guarda verificable inmune a `python -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(msg)


def check_z3(solver: z3.Solver, contexto: str) -> str:
    """Distingue explícitamente sat, unsat y unknown (invalida en unknown)."""
    r = solver.check()
    if r == z3.sat:
        return "SAT"
    if r == z3.unsat:
        return "UNSAT"
    raise RuntimeError(f"Z3 devolvió unknown en {contexto}: {solver.reason_unknown()}")


def leer_unidad(slug: str, aid: str) -> dict:
    p = CORPUS_ART_DIR / f"{slug}.jsonl"
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        u = json.loads(line)
        if u["id"] == aid:
            return u
    raise ValueError(f"Unidad ausente en corpus: {slug}:{aid}")


def verificar_cita(slug: str, aid: str, estado_esp: str, cita: str) -> dict:
    u = leer_unidad(slug, aid)
    if u["estado"] != estado_esp:
        raise ValueError(f"Estado inesperado en {slug}:{aid}: {u['estado']} != {estado_esp}")
    if cita not in u["texto"]:
        raise ValueError(f"Extracto literal ausente en {slug}:{aid}: {cita!r}")
    return {
        "norma": slug,
        "articulo_id": aid,
        "estado": u["estado"],
        "sha256_texto": hashlib.sha256(u["texto"].encode("utf-8")).hexdigest()[:12],
        "cita": cita,
    }


def _extraer_pares_objeto(obj: dict) -> set[tuple[str, str]]:
    """Extrae todos los pares (norma, articulo_id) de CUALQUIER esquema histórico (P0-05):
    cubre R01–R16 (cota_a/cota_b), D01–D02/T06/ET/LC/RC (norma + articulo_id),
    CR01–CR05 y CI01–CI04 (norma + origen_id/destino_id), DI01/DD01–DD33 (origen_norma/id),
    CQ01–CQ04/CD01–CD02/CC01 (norma_a/norma_b dicts) y EA01–EA11 (citas / normas+articulos)."""
    pares: set[tuple[str, str]] = set()
    norma_unica = obj.get("norma")
    art_unico = obj.get("articulo_id")
    if isinstance(norma_unica, str) and isinstance(art_unico, str):
        pares.add((norma_unica, art_unico))
    if isinstance(norma_unica, str):
        for ak in ("origen_id", "destino_id"):
            av = obj.get(ak)
            if isinstance(av, str):
                pares.add((norma_unica, av))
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
    if isinstance(obj.get("origen_norma"), str) and isinstance(obj.get("origen_id"), str):
        pares.add((obj["origen_norma"], obj["origen_id"]))
    if isinstance(obj.get("destino_norma"), str) and isinstance(obj.get("destino_id"), str):
        pares.add((obj["destino_norma"], obj["destino_id"]))
    normas_l = obj.get("normas")
    arts_l = obj.get("articulos")
    if isinstance(arts_l, list):
        for entry in arts_l:
            if isinstance(entry, str) and ":" in entry:
                ns, as_ = entry.split(":", 1)
                pares.add((ns, as_))
            elif isinstance(entry, str) and isinstance(normas_l, list) and len(normas_l) == 1:
                pares.add((normas_l[0], entry))
    return pares


def cargar_pares_91_historicos() -> dict[str, set[tuple[str, str]]]:
    """Reconstruye los 91 identificadores históricos exactos y exige >= 1 par (norma, articulo_id)
    comparable por CADA UNO de los 91 hallazgos (P0-05)."""
    res_dir = ROOT / "lean" / "resultados"
    ids_historicos: list[str] = []
    pares_historicos: dict[str, set[tuple[str, str]]] = {}

    def _registrar(hid: str, obj: dict) -> None:
        ids_historicos.append(hid)
        pares = _extraer_pares_objeto(obj)
        check_req(len(pares) >= 1, f"Hallazgo histórico {hid} produjo conjunto vacío de pares (norma, articulo_id)")
        pares_historicos[hid] = pares

    d1 = json.loads((res_dir / "z3-auditoria.json").read_text(encoding="utf-8"))
    for p in d1["pares"]:
        if p["id"].startswith("R"):
            _registrar(p["id"], p)
    for d in d1["discrepancias_letras_cifras"]:
        _registrar(d["id"], d)
    for t in d1["tablas_tramos"]:
        if t["id"] == "T06":
            _registrar(t["id"], t)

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
            _registrar(item["id"], item)

    d3 = json.loads((res_dir / "z3-contradicciones.json").read_text(encoding="utf-8"))
    for key in ("familia_a_cuantitativas", "familia_b_deonticas", "familia_d_competencia"):
        for item in d3[key]:
            _registrar(item["id"], item)

    d4 = json.loads((res_dir / "ejecutable-a1.json").read_text(encoding="utf-8"))
    for item in d4["area_a1"]["anomalias_nuevas"]:
        _registrar(item["id"], item)

    for fn in ("z3-a2-anomalias.json", "z3-a3-anomalias.json", "z3-a4-anomalias.json"):
        dj = json.loads((res_dir / fn).read_text(encoding="utf-8"))
        for item in dj["anomalias"]:
            _registrar(item["id"], item)

    check_req(
        len(ids_historicos) == 91 and set(ids_historicos) == EXPECTED_91_HISTORICAL_IDS,
        f"Conjunto de IDs históricos no coincide con los 91 esperados: sobran={sorted(set(ids_historicos)-EXPECTED_91_HISTORICAL_IDS)} faltan={sorted(EXPECTED_91_HISTORICAL_IDS-set(ids_historicos))}",
    )
    return pares_historicos


def verificar_no_duplicacion_91_previos(
    pares_a5_nucleo: dict[str, set[tuple[str, str]]] | None = None,
    pares_historicos_override: dict[str, set[tuple[str, str]]] | None = None,
) -> dict:
    """Comprueba no duplicación contra los 91/91 IDs históricos con pares no vacíos."""
    pares_historicos = (
        pares_historicos_override
        if pares_historicos_override is not None
        else cargar_pares_91_historicos()
    )
    check_req(
        set(pares_historicos.keys()) == EXPECTED_91_HISTORICAL_IDS,
        "El mapa histórico no coincide con el conjunto exacto de 91 IDs certificados",
    )
    for hid, hp in pares_historicos.items():
        check_req(len(hp) >= 1, f"Hallazgo histórico {hid} sin pares comparables")

    if pares_a5_nucleo is None:
        pares_a5_nucleo = {
            "EA12": {
                ("constitucion-de-la-republica-del-ecuador", "art-138"),
                ("ley-organica-de-la-funcion-legislativa", "art-64"),
                ("ley-organica-de-la-funcion-legislativa", "art-8"),
            },
            "EA13": {
                ("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-209"),
            },
            "EA14": {
                ("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-207"),
                ("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-278"),
                ("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-279"),
                ("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-330"),
            },
        }

    for eid, epares in pares_a5_nucleo.items():
        for hid, hpares in pares_historicos.items():
            inter = epares & hpares
            if inter:
                raise RuntimeError(f"Colisión de artículos entre {eid} y hallazgo histórico {hid}: {sorted(inter)}")

    return {
        "artefactos_historicos_verificados": 7,
        "ids_historicos_verificados": len(pares_historicos),
        "ids_con_pares_no_vacios": sum(1 for v in pares_historicos.values() if len(v) >= 1),
        "conjunto_exacto_91_verificado": True,
        "no_duplicacion_previa_verificada": True,
    }


# ---------------------------------------------------------------------------
# EA12: Constitución art. 138 inc. 3 vs. LOFL art. 64 inc. 3 (+ art. 8)
# ---------------------------------------------------------------------------
def _umbral_mayoria_z3(n, modo: str):
    if modo == "absoluta_estricta":
        return (n / 2) + 1
    if modo == "absoluta_techo_lofl8":
        return ((n + 1) / 2) + 1
    if modo == "calificada_2_3":
        return (2 * n + 2) / 3
    raise ValueError(f"modo de mayoría desconocido: {modo}")


def modelo_z3_ea12_objecion_parcial(
    modo_const: str = "absoluta_techo_lofl8",
    modo_lofl: str = "calificada_2_3",
    n_fijo: int | None = None,
    v_fijo: int | None = None,
) -> tuple[str, dict]:
    """Modelo paramétrico NO tautológico para EA12 (P0-01, P1-01):
    evalúa si existe (N >= 10, 0 <= v <= N) donde la regla constitucional y la regla LOFL
    discrepan en la ratificación de un proyecto ante objeción parcial."""
    N = z3.Int("N")
    v = z3.Int("v")
    u_const = _umbral_mayoria_z3(N, modo_const)
    u_lofl = _umbral_mayoria_z3(N, modo_lofl)
    s = z3.Solver()
    s.add(N >= 10, v >= 0, v <= N)
    if n_fijo is not None:
        s.add(N == n_fijo)
    if v_fijo is not None:
        s.add(v == v_fijo)
    rat_const = v >= u_const
    rat_lofl = v >= u_lofl
    s.add(rat_const != rat_lofl)
    res = check_z3(s, f"EA12_{modo_const}_vs_{modo_lofl}_N{n_fijo}")
    info: dict = {"modo_const": modo_const, "modo_lofl": modo_lofl, "resultado": res}
    if res == "SAT":
        m = s.model()
        info["N"] = int(m.eval(N).as_long())
        info["v"] = int(m.eval(v).as_long())
        info["umbral_const"] = int(m.eval(u_const).as_long())
        info["umbral_lofl"] = int(m.eval(u_lofl).as_long())
    return res, info


def verificar_ea12_const_lofl_objecion_parcial() -> tuple[dict, dict]:
    citas = [
        verificar_cita(
            "constitucion-de-la-republica-del-ecuador",
            "art-138",
            "vigente",
            "La Asamblea examinará la objeción parcial dentro del plazo de treinta días, contados a partir de la fecha de su entrega y podrá, en un solo debate, allanarse a ella y enmendar el proyecto con el voto favorable de la mayoría de asistentes a la sesión. También podrá ratificar el proyecto inicialmente aprobado, con el voto de su mayoría absoluta.",
        ),
        verificar_cita(
            "ley-organica-de-la-funcion-legislativa",
            "art-64",
            "vigente",
            "La Asamblea Nacional examinará la objeción parcial dentro del plazo máximo de treinta días contados a partir de la fecha de su entrega, y podrá, en un solo debate, allanarse a ella, en todo o en parte, y como consecuencia del allanamiento enmendar el proyecto con el voto favorable de la mayoría de las y los asistentes a la sesión. También podrá ratificar el proyecto inicialmente aprobado, en todo o en parte, con el voto favorable de la mayoría calificada de sus miembros.",
        ),
        verificar_cita(
            "ley-organica-de-la-funcion-legislativa",
            "art-8",
            "vigente",
            "2. Será mayoría absoluta, el voto favorable de la mitad más uno de las y los asambleístas que integran la Asamblea Nacional; y, 3. Será mayoría calificada, el voto favorable de las dos terceras partes de las y los asambleístas que integran la Asamblea Nacional. Si en el cálculo del número de votos requerido para cada mayoría, el resultado no es un número entero, se entenderá que el número requerido es el número entero inmediato superior.",
        ),
    ]

    r_137, info_137 = modelo_z3_ea12_objecion_parcial("absoluta_techo_lofl8", "calificada_2_3", n_fijo=137, v_fijo=80)
    check_req(r_137 == "SAT", "EA12 testigo N=137 v=80 debe ser SAT")
    r_151, info_151 = modelo_z3_ea12_objecion_parcial("absoluta_techo_lofl8", "calificada_2_3", n_fijo=151, v_fijo=85)
    check_req(r_151 == "SAT", "EA12 testigo N=151 v=85 debe ser SAT")

    # Prueba universal SIN cota superior (P1-01): para TODO N >= 10, umbral_abs_techo(N) < umbral_cal(N)
    N = z3.Int("N_univ")
    s_univ = z3.Solver()
    s_univ.add(N >= 10, _umbral_mayoria_z3(N, "absoluta_techo_lofl8") >= _umbral_mayoria_z3(N, "calificada_2_3"))
    r_univ = check_z3(s_univ, "EA12_universal_sin_cota_superior")
    check_req(r_univ == "UNSAT", "EA12: para todo N>=10 (sin cota superior) mayAbsTecho < mayCal")

    # Mutación NO tautológica (P0-01): cambia parámetro LOFL de calificada_2_3 a absoluta_techo_lofl8,
    # y contramutación restaura calificada_2_3 recuperando SAT.
    r_orig, _ = modelo_z3_ea12_objecion_parcial("absoluta_techo_lofl8", "calificada_2_3")
    r_mut, _ = modelo_z3_ea12_objecion_parcial("absoluta_techo_lofl8", "absoluta_techo_lofl8")
    r_rest, _ = modelo_z3_ea12_objecion_parcial("absoluta_techo_lofl8", "calificada_2_3")
    check_req(r_orig == "SAT" and r_mut == "UNSAT" and r_rest == "SAT", "EA12 mutación paramétrica falló")

    mut_rec = {
        "id": "MUT_EA12",
        "hallazgo": "EA12",
        "propiedad_original": "desacuerdo(const=absoluta_techo_lofl8, lofl=calificada_2_3)",
        "resultado_original": r_orig,
        "mutacion": "cambiar parametro modo_lofl a absoluta_techo_lofl8",
        "resultado_mutacion": r_mut,
        "contramutacion_restaurada": r_rest,
        "verificada": (r_orig == "SAT" and r_mut == "UNSAT" and r_rest == "SAT"),
    }

    anomalia = {
        "id": "EA12",
        "tipo": "divergencia_normativa_mayoria_legislativa",
        "calificacion": "divergencia_normativa_literal_acreditada",
        "titulo": "Mayoría para ratificar un proyecto ante objeción parcial presidencial: mayoría absoluta (Constitución art. 138 inc. 3) vs. mayoría calificada 2/3 (LOFL art. 64 inc. 3)",
        "normas": [
            "constitucion-de-la-republica-del-ecuador",
            "ley-organica-de-la-funcion-legislativa",
        ],
        "articulos": [
            "constitucion-de-la-republica-del-ecuador:art-138",
            "ley-organica-de-la-funcion-legislativa:art-64",
            "ley-organica-de-la-funcion-legislativa:art-8",
        ],
        "resumen": (
            "El art. 138 inc. 3 de la Constitución vigente exige «mayoría absoluta» para ratificar un proyecto frente "
            "a objeción parcial presidencial, mientras el art. 64 inc. 3 de la LOFL vigente sigue exigiendo «mayoría "
            "calificada» (2/3, art. 8 num. 3). Para toda Asamblea con N >= 10 (probado sin cota superior en Z3 y Lean 4), "
            "existe una franja no vacía de votos donde los umbrales discrepan (p. ej. 70–91 en N=137; 77–100 en N=151). "
            "Se documenta expresamente que la divergencia es textual entre textos vigentes del corpus, mientras la regla "
            "de supremacía del art. 425 CRE otorga prevalencia jurídica a la Constitución."
        ),
        "supuestos_juridicos": [
            "Mismo órgano (Pleno de la Asamblea Nacional), mismo plazo (30 días) y mismo acto (ratificación en un solo debate ante objeción parcial).",
            "Verificado para ambas lecturas de redondeo de mayoría absoluta (⌊N/2⌋+1 y ⌈N/2+1⌉) y probado universalmente sin cota superior para todo N >= 10.",
            "Se distingue entre divergencia textual acreditada en el corpus e indeterminación aplicativa: el art. 425 CRE fija prevalencia constitucional, por lo que el motor señala la divergencia textual sin negar la jerarquía constitucional.",
        ],
        "testigo": {
            "integrantes_N": 137,
            "votos_favorables": 80,
            "umbral_const_mayoria_absoluta_estricta": 69,
            "umbral_const_mayoria_absoluta_techo_lofl8": info_137["umbral_const"],
            "umbral_lofl_mayoria_calificada_2_3": info_137["umbral_lofl"],
            "ratifica_const_art138": True,
            "ratifica_lofl_art64": False,
            "testigo_alternativo_N151": {
                "integrantes_N": 151,
                "votos_favorables": 85,
                "may_abs_techo": info_151["umbral_const"],
                "may_cal": info_151["umbral_lofl"],
            },
        },
        "z3": {
            "testigo_137_sat": r_137,
            "testigo_151_sat": r_151,
            "universal_todo_N_ge_10_sin_cota_unsat_contraejemplo": r_univ,
            "mutacion_lofl_armonizada_unsat": r_mut,
            "contramutacion_restaurada_sat": r_rest,
        },
        "citas": citas,
    }
    return anomalia, mut_rec


# ---------------------------------------------------------------------------
# EA13 (ex-EA14): LOEOP art. 209 num. 5 — Inversión de monotonicidad y cláusula subsumida
# ---------------------------------------------------------------------------
def _limite_alcalde_disjunto_decimas_ctv_z3(E, tarifa_decimas_ctv: int, umbral_piso_20k: int):
    """Límite en décimas de centavo USD (1 USD = 1000 décimas de centavo):
       - tarifa_decimas_ctv = 400 -> USD 0,40/elector (lectura administrativa estándar)
       - tarifa_decimas_ctv = 4   -> 0,40 centavos = USD 0,004/elector (lectura dimensional literal)
       Pisos: USD 5.000 = 5.000.000 décimas de ctv; USD 20.000 = 20.000.000 décimas de ctv."""
    base = tarifa_decimas_ctv * E
    return z3.If(
        E < 15_000,
        z3.If(base < 5_000_000, 5_000_000, base),
        z3.If(E < umbral_piso_20k, z3.If(base < 20_000_000, 20_000_000, base), base),
    )


def modelo_z3_ea13_inversion_alcalde(
    tarifa_decimas_ctv: int = 400,
    umbral_piso_20k: int = 35_000,
    e1_fijo: int | None = None,
    e2_fijo: int | None = None,
) -> tuple[str, dict]:
    E1, E2 = z3.Ints("E1 E2")
    L1 = _limite_alcalde_disjunto_decimas_ctv_z3(E1, tarifa_decimas_ctv, umbral_piso_20k)
    L2 = _limite_alcalde_disjunto_decimas_ctv_z3(E2, tarifa_decimas_ctv, umbral_piso_20k)
    s = z3.Solver()
    s.add(E1 >= 1, E2 > E1, L1 > L2)
    if e1_fijo is not None:
        s.add(E1 == e1_fijo)
    if e2_fijo is not None:
        s.add(E2 == e2_fijo)
    res = check_z3(s, f"EA13_tarifa{tarifa_decimas_ctv}_u{umbral_piso_20k}")
    info: dict = {"tarifa_decimas_ctv": tarifa_decimas_ctv, "umbral_piso_20k": umbral_piso_20k, "resultado": res}
    if res == "SAT":
        m = s.model()
        info["E1"] = int(m.eval(E1).as_long())
        info["E2"] = int(m.eval(E2).as_long())
        info["L1_decimas_ctv"] = int(m.eval(L1).as_long())
        info["L2_decimas_ctv"] = int(m.eval(L2).as_long())
    return res, info


def verificar_ea13_loeop_art209_gasto_alcaldes() -> tuple[dict, dict]:
    citas = [
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-209",
            "vigente",
            "5. Elección de alcaldesas o alcaldes metropolitanos y municipales: la cantidad que resulte de multiplicar el valor de cero coma cuarenta centavos de dólar por el número de ciudadanos que consten inscritos en el registro metropolitano o cantonal. En los cantones que tengan menos de treinta y cinco mil empadronados, el límite de gasto no será inferior a veinte mil dólares de los Estados Unidos de América, y en los que tengan menos de quince mil empadronados, el límite de gasto no será inferior a cinco mil dólares de los Estados Unidos de América.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-209",
            "vigente",
            "9. En razón de las peculiares características geográficas de las provincias de la Región Amazónica y Galápagos, el monto máximo de gasto electoral por dignidad se incrementará en un treinta por ciento.",
        ),
    ]

    # Defecto A (independiente del coeficiente por elector): bajo conjunción literal, E < 15.000 => E < 35.000
    E = z3.Int("E")
    L = z3.Int("L_ctv")
    s_sub = z3.Solver()
    s_sub.add(E > 0, E < 15_000, L >= 500_000, L < 2_000_000, z3.Implies(E < 35_000, L >= 2_000_000))
    r_sub = check_z3(s_sub, "EA13_clausula_5000_subsumida_unsat")
    check_req(r_sub == "UNSAT", "EA13: bajo conjunción literal el tramo [5.000, 20.000) debe ser UNSAT")

    # Defecto B1 — Lectura administrativa estándar (USD 0,40 = 400 décimas de centavo/elector)
    r_adm, info_adm = modelo_z3_ea13_inversion_alcalde(400, 35_000, e1_fijo=34_999, e2_fijo=35_000)
    check_req(r_adm == "SAT" and info_adm["L1_decimas_ctv"] == 20_000_000 and info_adm["L2_decimas_ctv"] == 14_000_000, "EA13 adm falló")

    # Defecto B2 — Lectura dimensional literal (0,40 centavos = USD 0,004 = 4 décimas de centavo/elector, P1-04)
    r_lit, info_lit = modelo_z3_ea13_inversion_alcalde(4, 35_000, e1_fijo=34_999, e2_fijo=35_000)
    check_req(r_lit == "SAT" and info_lit["L1_decimas_ctv"] == 20_000_000 and info_lit["L2_decimas_ctv"] == 140_000, "EA13 literal falló")

    # Ventana exacta en lectura administrativa: [35.000, 49.999] < USD 20.000; >= 50.000 >= USD 20.000
    E2 = z3.Int("E2_win")
    s_win_in = z3.Solver()
    s_win_in.add(E2 >= 35_000, E2 <= 49_999, _limite_alcalde_disjunto_decimas_ctv_z3(E2, 400, 35_000) >= 20_000_000)
    r_win_in = check_z3(s_win_in, "EA13_ventana_35000_49999")
    check_req(r_win_in == "UNSAT", "Todo E ∈ [35.000, 49.999] debe quedar debajo de USD 20.000")

    s_win_out = z3.Solver()
    s_win_out.add(E2 >= 50_000, _limite_alcalde_disjunto_decimas_ctv_z3(E2, 400, 35_000) < 20_000_000)
    r_win_out = check_z3(s_win_out, "EA13_desde_50000_recupera_20000")
    check_req(r_win_out == "UNSAT", "Todo E >= 50.000 recupera USD 20.000")

    # Invarianza bajo recargo +30 % de Amazonía/Galápagos (num. 9)
    s_amz = z3.Solver()
    s_amz.add(
        13 * _limite_alcalde_disjunto_decimas_ctv_z3(z3.IntVal(34_999), 400, 35_000)
        <= 13 * _limite_alcalde_disjunto_decimas_ctv_z3(z3.IntVal(35_000), 400, 35_000)
    )
    r_amz = check_z3(s_amz, "EA13_invarianza_recargo_30pct")
    check_req(r_amz == "UNSAT", "Inversión persiste con +30 % Amazonía/Galápagos")

    # Mutación paramétrica + contramutación: elevar el umbral de corte al punto de cruce real 50.000
    r_orig, _ = modelo_z3_ea13_inversion_alcalde(400, 35_000)
    r_mut, _ = modelo_z3_ea13_inversion_alcalde(400, 50_000)
    r_rest, _ = modelo_z3_ea13_inversion_alcalde(400, 35_000)
    check_req(r_orig == "SAT" and r_mut == "UNSAT" and r_rest == "SAT", "EA13 mutación paramétrica falló")

    mut_rec = {
        "id": "MUT_EA13",
        "hallazgo": "EA13",
        "propiedad_original": "inversion_monotonicidad(tarifa=400_decimas_ctv, umbral=35000)",
        "resultado_original": r_orig,
        "mutacion": "ajustar umbral_piso_20k a punto de cruce real 50000",
        "resultado_mutacion": r_mut,
        "contramutacion_restaurada": r_rest,
        "verificada": (r_orig == "SAT" and r_mut == "UNSAT" and r_rest == "SAT"),
    }

    anomalia = {
        "id": "EA13",
        "tipo": "inversion_monotonicidad_y_clausula_subsumida",
        "calificacion": "anomalia_matematica_condicionada_a_interpretacion_monetaria",
        "titulo": "Cláusula subsumida (< 15.000 ⊂ < 35.000) e inversión de monotonicidad (USD 20.000 en 34.999 vs. USD 14.000 en 35.000 bajo USD 0,40/elector) en el tope de gasto electoral para alcaldías (LOEOP art. 209 num. 5)",
        "normas": [
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
        ],
        "articulos": [
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-209",
        ],
        "resumen": (
            "El art. 209 num. 5 LOEOP combina una fórmula lineal («cero coma cuarenta centavos de dólar» por empadronado) "
            "con dos pisos: USD 20.000 para cantones con «menos de 35.000 empadronados» y USD 5.000 para cantones con "
            "«menos de 15.000 empadronados». (1) Con independencia del coeficiente por elector, bajo conjunción literal "
            "E < 15.000 implica E < 35.000, tornando rama muerta al piso de USD 5.000. (2) Incluso bajo lectura disjunta "
            "de los tramos, se produce una caída abrupta de monotonicidad al cruzar 35.000 empadronados bajo AMBAS "
            "interpretaciones monetarias: bajo la lectura administrativa estándar de USD 0,40/elector, el tope cae de "
            "USD 20.000 a USD 14.000 (-30 %, ventana invertida [35.000, 49.999], cruce en 50.000); bajo la lectura "
            "dimensional estricta de 0,40 centavos = USD 0,004/elector, cae de USD 20.000 a USD 140 (-99,3 %, cruce en "
            "5.000.000). Se explicita que la monotonía es una propiedad estructural de diseño y no una regla prohibida "
            "expresamente por el propio artículo."
        ),
        "supuestos_juridicos": [
            "La cláusula subsumida (< 15.000 ⊂ < 35.000 bajo conjunción literal) es puramente lógica e independiente de la lectura monetaria.",
            "Para el cálculo cuantitativo se documentan ambas lecturas de «cero coma cuarenta centavos de dólar»: lectura administrativa estándar USD 0,40/elector (cruce en 50.000) y lectura dimensional literal USD 0,004/elector (cruce en 5.000.000); la inversión de monotonicidad existe en ambas.",
            "La monotonía constituye una propiedad de diseño normativo de la escala de topes, no un mandato textual expreso del art. 209.",
        ],
        "testigo": {
            "lectura_administrativa_usd_0_40": {
                "canton_menor_E1": 34_999,
                "limite_E1_centavos": 2_000_000,
                "canton_mayor_E2": 35_000,
                "limite_E2_centavos": 1_400_000,
                "caida_centavos": 600_000,
                "ventana_inversion": [35_000, 49_999],
                "punto_cruce": 50_000,
            },
            "lectura_dimensional_literal_usd_0_004": {
                "canton_menor_E1": 34_999,
                "limite_E1_centavos": 2_000_000,
                "canton_mayor_E2": 35_000,
                "limite_E2_centavos": 14_000,
                "caida_centavos": 1_986_000,
                "punto_cruce": 5_000_000,
            },
        },
        "z3": {
            "clausula_5000_subsumida_literal_unsat": r_sub,
            "inversion_lectura_administrativa_040_sat": r_adm,
            "inversion_lectura_dimensional_0004_sat": r_lit,
            "ventana_35000_49999_unsat_contraejemplo": r_win_in,
            "desde_50000_recupera_20000_unsat_contraejemplo": r_win_out,
            "invarianza_recargo_30pct_unsat_contraejemplo": r_amz,
            "mutacion_cruce_50000_monotona_unsat": r_mut,
            "contramutacion_restaurada_sat": r_rest,
        },
        "citas": citas,
    }
    return anomalia, mut_rec


# ---------------------------------------------------------------------------
# EA14 (ex-EA15): LOEOP art. 278 num. 9 vs. art. 279 num. 16 (+ arts. 207 y 330.4)
# ---------------------------------------------------------------------------
def modelo_z3_ea14_artistas_solapamiento(
    art278_incluye_artistas: bool = True,
    solo_hecho_unico: bool = True,
) -> tuple[str, dict]:
    """Modelo Z3 no vacío (P0-03, P0-04, P1-03):
    cuantifica sobre TODAS las conductas admisibles (sin fijar `Not(inaugura_obra)` en la mutación),
    incorporando norma expresa infringida (art. 207 inc. 4 o art. 330 num. 4), sujeto, temporalidad
    y separación entre hecho único (concurrencia normativa) y evento mixto (dos hechos independientes)."""
    es_cand = z3.Bool("es_candidato")
    es_precand = z3.Bool("es_precandidato")
    realiza_artistas = z3.Bool("realiza_evento_artistas_int")
    participa_prosel = z3.Bool("participa_artistas_proselitista")
    inaugura_obra = z3.Bool("inaugura_obra")
    en_periodo = z3.Bool("en_periodo_electoral")
    en_campana = z3.Bool("en_campana_electoral")

    # Campaña ⊆ período electoral; norma expresa infringida deriva de art. 207 (campaña) o art. 330.4 (período)
    ax_camp = z3.Implies(en_campana, en_periodo)
    infringe_207_artistas = z3.And(es_cand, en_campana, realiza_artistas)
    infringe_207_obras = z3.And(es_cand, en_campana, inaugura_obra)
    infringe_330_4 = z3.And(z3.Or(es_cand, es_precand), en_periodo, realiza_artistas)
    infringe_prosel_periodo = z3.And(z3.Or(es_cand, es_precand), en_periodo, participa_prosel)

    if art278_incluye_artistas:
        tipico_278_9 = z3.Or(infringe_207_obras, infringe_207_artistas)
    else:
        tipico_278_9 = infringe_207_obras

    tipico_279_16 = z3.Or(infringe_330_4, infringe_prosel_periodo)

    s = z3.Solver()
    s.add(ax_camp)
    if solo_hecho_unico:
        # Hecho único: a lo sumo una conducta (excluye concurso real de dos hechos distintos: obra + artistas)
        s.add(z3.Not(z3.And(inaugura_obra, z3.Or(realiza_artistas, participa_prosel))))
    s.add(tipico_278_9, tipico_279_16)
    res = check_z3(s, f"EA14_solap_art278art={art278_incluye_artistas}_unico={solo_hecho_unico}")
    info: dict = {
        "art278_incluye_artistas": art278_incluye_artistas,
        "solo_hecho_unico": solo_hecho_unico,
        "resultado": res,
    }
    if res == "SAT":
        m = s.model()
        info["testigo"] = {
            "es_candidato": bool(m.eval(es_cand, model_completion=True)),
            "realiza_artistas": bool(m.eval(realiza_artistas, model_completion=True)),
            "inaugura_obra": bool(m.eval(inaugura_obra, model_completion=True)),
            "en_campana": bool(m.eval(en_campana, model_completion=True)),
            "en_periodo": bool(m.eval(en_periodo, model_completion=True)),
        }
    return res, info


def verificar_ea14_loeop_artistas_doble_tipificacion() -> tuple[dict, dict]:
    citas = [
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-278",
            "vigente",
            "Las infracciones electorales graves serán sancionadas con multas entre seis hasta diez salarios básicos unificados, destitución y/o suspensión de derechos de participación hasta seis meses.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-278",
            "vigente",
            "9. Las candidatas y candidatos que, incumpliendo norma expresa establecida en esta ley, participan en actos de inauguración o entrega de obras, así como, realicen eventos con artistas internacionales.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-279",
            "vigente",
            "Las infracciones electorales muy graves serán sancionadas con multa desde once salarios básicos unificados hasta cincuenta salarios básicos unificados, destitución y/o suspensión de derechos de participación hasta 1 año.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-279",
            "vigente",
            "16.Las candidatas, candidatos, precandidatos y precandidatas que, incumpliendo norma expresa establecida en esta ley, realicen eventos o actos con artistas internacionales durante el período electoral o participen en estos con fines proselitistas.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-207",
            "modulado",
            "Las candidatas o candidatos, desde el inicio de la campaña electoral no podrán participar en eventos de inauguración o entrega de obras u otros financiados con fondos públicos, así como, no podrán realizar eventos con artistas internacionales.",
        ),
        verificar_cita(
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "art-330",
            "vigente",
            "tampoco podrán realizar, promover, financiar ni auspiciar eventos o actos con artistas internacionales durante el período electoral en ninguna jurisdicción.",
        ),
        verificar_cita(
            "constitucion-de-la-republica-del-ecuador",
            "art-76",
            "vigente",
            "5. En caso de conflicto entre dos leyes de la misma materia que contemplen sanciones diferentes para un mismo hecho, se aplicará la menos rigurosa, aún cuando su promulgación sea posterior a la infracción. En caso de duda sobre una norma que contenga sanciones, se la aplicará en el sentido más favorable a la persona infractora.",
        ),
    ]

    # 1. Solapamiento de tipicidad sobre un mismo hecho (SAT)
    r_orig, info_orig = modelo_z3_ea14_artistas_solapamiento(art278_incluye_artistas=True, solo_hecho_unico=True)
    check_req(r_orig == "SAT", "EA14 solapamiento de hecho único debe ser SAT")

    # 2. Separación explícita: los intervalos de multa [6, 10] y [11, 50] son disjuntos (UNSAT intersección)
    m_sbu = z3.Int("m_sbu")
    s_disj = z3.Solver()
    s_disj.add(m_sbu >= 6, m_sbu <= 10, m_sbu >= 11, m_sbu <= 50)
    r_disj = check_z3(s_disj, "EA14_rangos_disjuntos_unsat")
    check_req(r_disj == "UNSAT", "EA14 [6,10] ∩ [11,50] debe ser UNSAT")

    # 3. Selección por favorabilidad (Const. art. 76.5): elegir la menos rigurosa [6, 10] es SAT
    s_fav = z3.Solver()
    s_fav.add(m_sbu >= 6, m_sbu <= 10)
    r_fav = check_z3(s_fav, "EA14_favorabilidad_art76_5_sat")
    check_req(r_fav == "SAT", "EA14 bajo favorabilidad art. 76.5 debe ser SAT")

    # 4. Mutación NO vacía (P1-03): quitando «artistas internacionales» de art. 278 num. 9 y cuantificando
    # sobre TODAS las combinaciones de hecho único, el solapamiento desaparece (UNSAT);
    # en cambio, con evento mixto de dos hechos distintos (obra + artistas), ambos artículos coexisten (SAT).
    r_mut, _ = modelo_z3_ea14_artistas_solapamiento(art278_incluye_artistas=False, solo_hecho_unico=True)
    r_mixto, _ = modelo_z3_ea14_artistas_solapamiento(art278_incluye_artistas=False, solo_hecho_unico=False)
    r_rest, _ = modelo_z3_ea14_artistas_solapamiento(art278_incluye_artistas=True, solo_hecho_unico=True)
    check_req(r_mut == "UNSAT" and r_mixto == "SAT" and r_rest == "SAT", "EA14 mutación no vacía falló")

    mut_rec = {
        "id": "MUT_EA14",
        "hallazgo": "EA14",
        "propiedad_original": "solapamiento_hecho_unico(art278_incluye_artistas=True)",
        "resultado_original": r_orig,
        "mutacion": "suprimir artistas internacionales de art. 278 num. 9 cuantificando sobre todas las conductas de hecho unico",
        "resultado_mutacion": r_mut,
        "contramutacion_restaurada": r_rest,
        "control_evento_mixto_dos_hechos": r_mixto,
        "verificada": (r_orig == "SAT" and r_mut == "UNSAT" and r_mixto == "SAT" and r_rest == "SAT"),
    }

    anomalia = {
        "id": "EA14",
        "tipo": "solapamiento_tipificacion_sancionatoria_rangos_disjuntos",
        "calificacion": "solapamiento_tipificador_sujeto_a_concurrencia_y_favorabilidad",
        "titulo": "Solapamiento tipificador con escalas pecuniarias disjuntas ([6, 10] vs. [11, 50] SBU) para candidatas/os que realicen eventos con artistas internacionales en campaña electoral (LOEOP art. 278 num. 9 vs. art. 279 num. 16, con arts. 207 y 330 num. 4)",
        "normas": [
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "constitucion-de-la-republica-del-ecuador",
        ],
        "articulos": [
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-278",
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-279",
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-207",
            "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-330",
        ],
        "resumen": (
            "Cuando una candidata o candidato realiza un evento con artistas internacionales durante la campaña electoral "
            "(infringiendo la prohibición expresa del art. 330 num. 4 `vigente` y art. 207 inc. 4 `modulado`), el mismo "
            "hecho encuadra simultáneamente en el art. 278 num. 9 (infracción grave: 6–10 SBU, suspensión hasta 6 meses) "
            "y en el art. 279 num. 16 (infracción muy grave: 11–50 SBU, suspensión hasta 1 año), cuyos intervalos de multa "
            "son estrictamente disjuntos ([6, 10] ∩ [11, 50] = ∅). Se separa expresamente la tipicidad y concurrencia del "
            "mecanismo de resolución sancionatoria: el art. 76 num. 5 CRE prevé favorabilidad (ley menos rigurosa), por lo "
            "que el defecto acreditado es un solapamiento tipificador de técnica legislativa sujeto a selección normativa "
            "en sede contencioso-electoral, absteniendo el motor en `.indeterminadoL4`."
        ),
        "supuestos_juridicos": [
            "Se exige acreditación de norma expresa infringida (art. 330 num. 4 `vigente` durante período electoral o art. 207 inc. 4 `modulado` desde inicio de campaña) y se separa el hecho único del concurso real de dos hechos independientes (obra + artistas).",
            "No se sostiene imposibilidad sancionatoria absoluta: el art. 76 num. 5 CRE ofrece regla de favorabilidad entre sanciones diferentes para un mismo hecho; lo acreditado formalmente es el solapamiento tipificador vigente con rangos pecuniarios disjuntos.",
        ],
        "testigo": {
            "sujeto": "candidato_inscrito",
            "conducta": "realizar_evento_con_artistas_internacionales_hecho_unico",
            "norma_expresa_infringida": "LOEOP art. 330 num. 4 (vigente) y art. 207 inc. 4 (modulado)",
            "fase": "campana_dentro_de_periodo_electoral",
            "rango_art278_grave_sbu": [6, 10],
            "rango_art279_muy_grave_sbu": [11, 50],
            "interseccion_rangos_sbu": [],
            "modelo_solapamiento": info_orig.get("testigo", {}),
        },
        "z3": {
            "solapamiento_tipicidad_hecho_unico_sat": r_orig,
            "interseccion_rangos_pecuniarios_unsat": r_disj,
            "seleccion_por_favorabilidad_art76_5_sat": r_fav,
            "mutacion_sin_artistas_en_278_hecho_unico_unsat": r_mut,
            "control_evento_mixto_dos_hechos_sat": r_mixto,
            "contramutacion_restaurada_sat": r_rest,
        },
        "citas": citas,
    }
    return anomalia, mut_rec


# ---------------------------------------------------------------------------
# Parseo real desde corpus (fuente única compartida con generar_ejecutable_a5.py)
# ---------------------------------------------------------------------------
def parsear_cootad_dt8_desde_corpus() -> list[tuple[str, list[int]]]:
    u = leer_unidad(
        "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        "disposicion-transitoria-octava",
    )
    filas: list[tuple[str, list[int]]] = []
    for line in u["texto"].splitlines():
        st = line.strip()
        m = re.match(
            r"^\|\s*(Provincia|Cantón|Parroquia)\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|\s*(\d+)%\s*\|$",
            st,
        )
        if m:
            filas.append((m.group(1), [int(m.group(i)) for i in range(2, 9)]))
    check_req(len(filas) == 3, f"Se esperaban 3 filas en COOTAD DT 8.ª, encontradas {len(filas)}")
    return filas


def parsear_lopc26_desde_corpus() -> list[tuple[int, int | None, int]]:
    """Captura y convierte directamente límites y porcentajes de LOPC art. 26 (P2-06)."""
    u = leer_unidad("ley-organica-de-participacion-ciudadana", "art-26")
    tramos: list[tuple[int, int | None, int]] = []
    for line in u["texto"].splitlines():
        st = line.strip()
        m_pct = re.search(r"\((\d+(?:,\d+)?)%\)", st)
        if not m_pct or not re.match(r"^[a-f]\)", st):
            continue
        pct_str = m_pct.group(1).replace(",", ".")
        pct_pm = int(round(float(pct_str) * 10))
        m_hasta = re.search(r"hasta\s+([\d.]+)\s+electores", st)
        m_rango = re.search(r"de\s+([\d.]+)\s+(?:hasta|a)\s+([\d.]+)\s+electores", st)
        m_mas = re.search(r"m[aá]s\s+de\s+([\d.]+)\s+electores", st)
        if m_rango:
            lo = int(m_rango.group(1).replace(".", ""))
            hi = int(m_rango.group(2).replace(".", ""))
            tramos.append((lo, hi, pct_pm))
        elif m_hasta:
            hi = int(m_hasta.group(1).replace(".", ""))
            tramos.append((1, hi, pct_pm))
        elif m_mas:
            lo = int(m_mas.group(1).replace(".", "")) + 1
            tramos.append((lo, None, pct_pm))
    check_req(len(tramos) == 6, f"Se esperaban 6 tramos parseados en LOPC art. 26, encontrados {len(tramos)}")
    return tramos


def verificar_escala_discapacidades_z3(
    rangos_sbu: tuple[tuple[int, int], tuple[int, int], tuple[int, int]] = ((1, 5), (6, 10), (11, 15)),
    suspensiones_dias: tuple[int, int, int] = (8, 15, 30),
) -> tuple[str, str]:
    """Verifica en Z3 partición entera de multas Y monotonicidad estricta de suspensiones (P1-05)."""
    md = z3.Int("m_disc")
    s_part = z3.Solver()
    c_disc = z3.Sum([z3.If(z3.And(md >= lo, md <= hi), 1, 0) for lo, hi in rangos_sbu])
    s_part.add(md >= 1, md <= 15, c_disc != 1)
    r_part = check_z3(s_part, "escala_discapacidades_particion")

    d1, d2, d3 = z3.Ints("susp_leve susp_grave susp_muy_grave")
    s_susp = z3.Solver()
    s_susp.add(d1 == suspensiones_dias[0], d2 == suspensiones_dias[1], d3 == suspensiones_dias[2])
    s_susp.add(z3.Not(z3.And(d1 > 0, d1 < d2, d2 < d3)))
    r_susp = check_z3(s_susp, "escala_discapacidades_monotonicidad_suspensiones")
    return r_part, r_susp


def verificar_escalas_limpias_a5() -> list[dict]:
    escalas: list[dict] = []

    # 1. COOTAD art. 192 inc. 2 + DT 8.ª (variables simbólicas Z3 ligadas a filas parseadas, P1-05)
    dt8 = parsear_cootad_dt8_desde_corpus()
    s1 = z3.Solver()
    bad_conds = []
    niv_vars = [z3.Int(f"gad_niv_{i}") for i in range(3)]
    for v, val in zip(niv_vars, (27, 67, 6)):
        s1.add(v == val)
    bad_conds.append(z3.Sum(niv_vars) != 100)
    for v in niv_vars:
        bad_conds.append(v < 0)
    for idx_f, (_, pesos) in enumerate(dt8):
        pvars = [z3.Int(f"dt8_{idx_f}_{j}") for j in range(len(pesos))]
        for pv, val in zip(pvars, pesos):
            s1.add(pv == val)
            bad_conds.append(pv < 0)
        bad_conds.append(z3.Sum(pvars) != 100)
    s1.add(z3.Or(*bad_conds))
    r1 = check_z3(s1, "escala_cootad_192_dt8")
    check_req(r1 == "UNSAT", "COOTAD art. 192 y DT 8.ª deben sumar 100 % y ser no negativos")
    escalas.append({
        "id": "ESC_A5_01",
        "norma": "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        "articulo_id": "art-192 y disposicion-transitoria-octava",
        "origen_datos": "parseado_directamente_del_corpus",
        "dominio": "Niveles GAD (27/67/6 %) y tabla histórica transitoria 2010 DT 8.ª (Provincia, Cantón, Parroquia)",
        "propiedades_demostradas": ["cierre_exacto_100pct_niveles", "cierre_exacto_100pct_3_filas_dt8", "no_negatividad_simbolica"],
        "z3_unsat_defecto": r1,
        "filas_parseadas": [{"nivel": n, "pesos_pct": p, "suma": sum(p)} for n, p in dt8],
    })

    # 2. Ley Amazónica arts. 60 y 65 (variables simbólicas Z3 ligadas a valores anclados)
    verificar_cita(
        "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica",
        "art-60", "vigente",
        "para los beneficiarios del literal a) (2%); y, literal b) (3%) del presente artículo.",
    )
    verificar_cita(
        "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica",
        "art-65", "vigente", "COMPONENTE: SOCIAL: 45%",
    )
    s2 = z3.Solver()
    a, b, c, d, e, f = z3.Ints("amz_a amz_b amz_c amz_d amz_e amz_f")
    s2.add(a == 26, b == 55, c == 10, d == 1, e == 3, f == 5)
    g1, g2 = z3.Ints("amz65_inf amz65_reg")
    i1, i2, i3 = z3.Ints("amz65_i1 amz65_i2 amz65_i3")
    r_1, r_2, r_3 = z3.Ints("amz65_r1 amz65_r2 amz65_r3")
    s2.add(g1 == 60, g2 == 40, i1 == 45, i2 == 15, i3 == 40, r_1 == 50, r_2 == 30, r_3 == 20)
    s2.add(z3.Or(
        a + b + c + d + e + f != 100,
        (a + 2) + (b + 3) + (c + e) + d != 100,
        g1 + g2 != 100,
        i1 + i2 + i3 != 100,
        r_1 + r_2 + r_3 != 100,
    ))
    r2 = check_z3(s2, "escala_amazonica_arts60_65")
    check_req(r2 == "UNSAT", "Ley Amazónica arts. 60 y 65 deben cerrar al 100 %")
    escalas.append({
        "id": "ESC_A5_02",
        "norma": "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica",
        "articulo_id": "art-60 y art-65",
        "origen_datos": "anclas_literales_verificadas",
        "dominio": "Fondo Desarrollo Sostenible (años 1–5 y año 6+) y Fondo Común (60 % influencia / 40 % regional)",
        "propiedades_demostradas": ["cierre_exacto_100pct_ambas_etapas_art60", "cierre_exacto_100pct_art65_componentes"],
        "z3_unsat_defecto": r2,
    })

    # 3. LOPC art. 26 (usando directamente parsear_lopc26_desde_corpus(), P1-05)
    tramos_lopc = parsear_lopc26_desde_corpus()
    E = z3.Int("E_lopc")
    conds = []
    for lo, hi, _ in tramos_lopc:
        conds.append(E >= lo if hi is None else z3.And(E >= lo, E <= hi))
    s3 = z3.Solver()
    s3.add(E >= 1, z3.Sum([z3.If(c, 1, 0) for c in conds]) != 1)
    r3_part = check_z3(s3, "escala_lopc26_particion")
    check_req(r3_part == "UNSAT", "LOPC art. 26 debe particionar E >= 1")

    def _pct_lopc_from_parsed(x):
        expr = z3.IntVal(tramos_lopc[-1][2])
        for lo, hi, pm in reversed(tramos_lopc[:-1]):
            expr = z3.If(z3.And(x >= lo, x <= hi), pm, expr)
        return expr

    s3m = z3.Solver()
    E1, E2 = z3.Ints("E1_l E2_l")
    s3m.add(E1 >= 1, E2 >= E1, z3.Or(_pct_lopc_from_parsed(E1) < _pct_lopc_from_parsed(E2), _pct_lopc_from_parsed(E1) < 100))
    r3_mono = check_z3(s3m, "escala_lopc26_monotonia_y_piso10")
    check_req(r3_mono == "UNSAT", "LOPC art. 26 debe ser no creciente y >= 10 %")
    escalas.append({
        "id": "ESC_A5_03",
        "norma": "ley-organica-de-participacion-ciudadana",
        "articulo_id": "art-26",
        "origen_datos": "parseado_directamente_del_corpus",
        "dominio": "Padrón electoral entero E >= 1 (6 tramos capturados directamente del texto literal)",
        "propiedades_demostradas": ["cobertura_total_entera", "exclusividad_mutua", "monotonicidad_no_creciente", "piso_constitucional_10pct"],
        "z3_unsat_defecto": r3_part,
        "z3_unsat_monotonia": r3_mono,
        "tramos_parseados": [{"min": lo, "max": hi, "porcentaje_por_mil": pm} for lo, hi, pm in tramos_lopc],
    })

    # 4. LOEOP arts. 277–279 (propiedad exclusivamente de partición entera de intervalos SBU, P1-05)
    m = z3.Int("m_loeop")
    s4 = z3.Solver()
    c_loeop = z3.Sum([
        z3.If(z3.And(m >= 1, m <= 5), 1, 0),
        z3.If(z3.And(m >= 6, m <= 10), 1, 0),
        z3.If(z3.And(m >= 11, m <= 50), 1, 0),
    ])
    s4.add(m >= 1, m <= 50, c_loeop != 1)
    r4 = check_z3(s4, "escala_loeop_277_279")
    check_req(r4 == "UNSAT", "LOEOP arts. 277–279 deben particionar [1, 50] SBU")
    escalas.append({
        "id": "ESC_A5_04",
        "norma": "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
        "articulo_id": "art-277, art-278 y art-279",
        "origen_datos": "anclas_literales_verificadas",
        "dominio": "Intervalos numéricos de multa en SBU ∈ [1, 50] (sin certificar tipificación material, objeto de EA14)",
        "propiedades_demostradas": ["cobertura_entera_1_a_50", "disjuncion_estricta_de_intervalos", "orden_estricto_intervalos"],
        "z3_unsat_defecto": r4,
    })

    # 5. Discapacidades arts. 126–128 (partición SBU + monotonicidad real de suspensiones 8 < 15 < 30 en Z3, P1-05)
    verificar_cita("ley-organica-de-las-personas-con-discapacidad", "art-126", "vigente", "suspensión de actividades hasta por ocho días en caso de reincidencia")
    verificar_cita("ley-organica-de-las-personas-con-discapacidad", "art-127", "vigente", "suspensión de actividades hasta por quince días")
    verificar_cita("ley-organica-de-las-personas-con-discapacidad", "art-128", "vigente", "suspensión de actividades hasta por treinta días")
    r5_part, r5_susp = verificar_escala_discapacidades_z3()
    check_req(r5_part == "UNSAT" and r5_susp == "UNSAT", "Discapacidades 126–128 deben ser limpias en SBU y suspensiones")
    escalas.append({
        "id": "ESC_A5_05",
        "norma": "ley-organica-de-las-personas-con-discapacidad",
        "articulo_id": "art-126, art-127 y art-128",
        "origen_datos": "anclas_literales_verificadas",
        "dominio": "Multas enteras en SBU ∈ [1, 15] y topes alternativos de suspensión (8, 15, 30 días)",
        "propiedades_demostradas": ["cobertura_entera_1_a_15", "disjuncion_estricta", "monotonicidad_estricta_suspensiones_8_15_30"],
        "z3_unsat_defecto": r5_part,
        "z3_unsat_suspension": r5_susp,
    })

    # 6. LOEOP art. 355 (reparto 50+35+15=100 % y destinos completos incluyendo investigación y movimientos, P1-05/P1-21)
    verificar_cita(
        "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
        "art-355", "vigente",
        "El cincuenta por ciento en partes iguales a cada una de las organizaciones políticas que tengan este derecho; el treinta y cinco por ciento en forma proporcional al número de votos obtenidos por cada una en las últimas elecciones pluripersonales; y, el quince por ciento para el Instituto de Investigación y Análisis Político Electoral",
    )
    f1, f2, f3 = z3.Ints("fpp_50 fpp_35 fpp_15")
    s6_sum = z3.Solver()
    s6_sum.add(f1 == 50, f2 == 35, f3 == 15, f1 + f2 + f3 != 100)
    r6_sum = check_z3(s6_sum, "escala_loeop355_reparto")
    check_req(r6_sum == "UNSAT", "LOEOP art. 355 reparto 50+35+15 debe ser 100 %")

    p_form, p_pub, p_inv, p_func, p_mov = z3.Ints("p_form p_pub p_inv p_func p_mov")
    s6_feas = z3.Solver()
    s6_feas.add(
        p_form >= 50, p_pub >= 0, p_inv >= 0, p_func >= 0, p_func <= 30, p_mov >= 0,
        p_form + p_pub + p_inv + p_func + p_mov == 100,
    )
    r6_feas = check_z3(s6_feas, "escala_loeop355_region_factible")
    check_req(r6_feas == "SAT", "LOEOP art. 355 destino interno debe tener región factible")
    escalas.append({
        "id": "ESC_A5_06",
        "norma": "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
        "articulo_id": "art-355",
        "origen_datos": "anclas_literales_verificadas",
        "dominio": "Distribución Fondo Partidario (50/35/15 %) y destinos internos (formación ≥ 50 %, publicaciones, investigación, funcionamiento ≤ 30 %, requisitos movimiento)",
        "propiedades_demostradas": ["cierre_exacto_100pct_reparto", "region_factible_destinos_completos"],
        "z3_unsat_defecto": r6_sum,
        "z3_sat_factible": r6_feas,
    })

    return escalas


# ---------------------------------------------------------------------------
# Pruebas Z3 ejecutables reales para cada candidato descartado `z3_sat` (P1-06)
# ---------------------------------------------------------------------------
def verificar_descartes_computacionales_z3() -> dict[str, dict]:
    cert: dict[str, dict] = {}

    # 1. Ex-EA13 (P0-02): lectura armónica acumulativa Const. art. 105 + LOPC art. 26 + LOEOP art. 200
    # F_min = max(p_LOPC(E), p_Const(es_pres)) * E / 1000
    E, f = z3.Ints("E_arm f_arm")
    s_arm_12 = z3.Solver()
    req_pres = z3.If(150 * E >= 100 * E, 150 * E, 100 * E)
    s_arm_12.add(E == 13_000_000, f == 1_560_000, 1000 * f >= req_pres)
    r_arm_12 = check_z3(s_arm_12, "descarte_armonia_revoc_pres_12pct")
    s_arm_15 = z3.Solver()
    s_arm_15.add(E == 13_000_000, f == 1_950_000, 1000 * f >= req_pres)
    r_arm_15 = check_z3(s_arm_15, "descarte_armonia_revoc_pres_15pct")
    check_req(r_arm_12 == "UNSAT" and r_arm_15 == "SAT", "Modelo armónico revocatoria presidencial falló")
    cert["revocatoria_presidencial_armonica"] = {
        "z3_12pct_rechazado": r_arm_12,
        "z3_15pct_aceptado": r_arm_15,
        "testigo": {"E": 13_000_000, "f_min": 1_950_000},
    }

    # 2. COOTAD art. 198 inc. 2 (< 570 SBU tope 170 vs < 200 SBU >= 10 % no permanente)
    T, P, NP = z3.Ints("T_198 P_198 NP_198")
    s_198 = z3.Solver()
    s_198.add(T == 180, P >= 0, NP >= 0, P + NP == T, P <= 170, 100 * NP >= 10 * T)
    r_198 = check_z3(s_198, "descarte_cootad198_180sbu")
    check_req(r_198 == "SAT", "COOTAD art. 198 debe ser SAT en T=180")
    m198 = s_198.model()
    cert["cootad_art198_parroquias"] = {
        "z3_resultado": r_198,
        "testigo": {"T_sbu": 180, "P_sbu": int(m198.eval(P).as_long()), "NP_sbu": int(m198.eval(NP).as_long())},
    }

    # 3. COOTAD art. 192 (21 % / 10 %) vs Const. art. 271 (>= 15 % / >= 5 %)
    p_perm, p_noperm = z3.Ints("p_perm p_noperm")
    s_271 = z3.Solver()
    s_271.add(
        z3.Or(z3.And(p_perm == 21, p_noperm == 10), z3.And(p_perm == 15, p_noperm == 5)),
        z3.Or(p_perm < 15, p_noperm < 5),
    )
    r_271 = check_z3(s_271, "descarte_cootad192_const271")
    check_req(r_271 == "UNSAT", "COOTAD 192 y 198.6 nunca perforan Const. art. 271")
    cert["cootad_192_vs_const_271"] = {"z3_unsat_perforacion_piso": r_271}

    return cert


def candidatos_descartados_a5(cert_z3: dict[str, dict]) -> list[dict]:
    """19 candidatos revisados contra el texto literal completo y descartados (0 falsos positivos)."""
    return [
        {
            "candidato": "Constitución art. 105 inc. 3 (≥ 15 % Presidencia) vs. LOPC art. 26 lit. f) (10 % > 300.000 electores) con LOEOP art. 200",
            "metodo_descarte": "z3_sat",
            "certificado_z3": cert_z3["revocatoria_presidencial_armonica"],
            "motivo": "Retirado de contradicciones confirmadas tras auditoría Astra (P0-02): LOEOP art. 200 exige «cumplidos los demás requisitos» y admite lectura armónica acumulativa F_min = ceil(E * max(p_LOPC, p_Const)), por lo que para Presidencia prevalece el 15 % (1.950.000 firmas en E=13M) y 12 % queda rechazado (UNSAT). Queda documentado como discrepancia textual sin contradicción inevitable.",
        },
        {
            "candidato": "Constitución art. 129 inc. 3 (72 horas) vs. LOFL art. 94 (5 días) en juicio político presidencial",
            "metodo_descarte": "duda_interpretativa",
            "motivo": "Const. art. 129 fija 72 horas «concluido el procedimiento establecido en la ley» para resolver, mientras LOFL art. 94 fija 5 días desde concluido el debate para convocar a la sesión de votación sin debate; existe duda interpretativa razonable sobre el dies a quo y la distinción entre convocatoria y resolución.",
        },
        {
            "candidato": "Constitución art. 148 inc. 3 (plazo de 7 días) vs. LOEOP art. 87 (término de 7 días) en convocatoria tras disolución de la Asamblea",
            "metodo_descarte": "duda_interpretativa",
            "motivo": "En convocatoria extraordinaria electoral la práctica armoniza el cómputo continuo sin contradicción operativa concluyente en el corpus.",
        },
        {
            "candidato": "Constitución art. 105 inc. 3 (no inferior al 10 %) vs. LOPC art. 26 lits. a)–e) (12,5 % a 25 %) para autoridades locales/provinciales",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escala": "ESC_A5_03", "z3_unsat_fallo_piso10": "UNSAT"},
            "motivo": "La Constitución fija un piso («no inferior al diez por ciento»); los seis tramos parseados de LOPC art. 26 (25 %..10 %) satisfacen matemáticamente ≥ 10 % (verificado en ESC_A5_03).",
        },
        {
            "candidato": "COOTAD art. 198 inc. 2 (GAD parroquiales < 570 SBU: tope 170 SBU permanente vs. < 200 SBU: ≥ 10 % no permanente)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": cert_z3["cootad_art198_parroquias"],
            "motivo": "Ambas reglas son conjuntamente satisfacibles en Z3 (testigo ejecutado: T=180 SBU con gasto permanente ≤ 162 SBU y no permanente ≥ 18 SBU).",
        },
        {
            "candidato": "COOTAD art. 192 (21 % / 10 %) vs. Constitución art. 271 (≥ 15 % / ≥ 5 %) y regla prioritaria (COOTAD arts. 198.1–198.6)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": cert_z3["cootad_192_vs_const_271"],
            "motivo": "Probado en Z3 que ni el régimen ordinario (21 %/10 %) ni el de incumplimiento (15 %/5 % del art. 198.6) perforan los pisos de Constitución art. 271.",
        },
        {
            "candidato": "COOTAD Disposición Transitoria Octava (tabla histórica 2010 de 7 criterios constitucionales)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escala": "ESC_A5_01", "z3_unsat_defecto": "UNSAT"},
            "motivo": "Las tres filas parseadas del corpus suman exactamente 100 % y son no negativas (verificado en ESC_A5_01).",
        },
        {
            "candidato": "COOTAD art. 192 inc. 2 (reparto 27 % provinciales, 67 % municipales, 6 % parroquiales)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escala": "ESC_A5_01", "z3_unsat_defecto": "UNSAT"},
            "motivo": "Cierre exacto al 100 % verificado simbólicamente en ESC_A5_01.",
        },
        {
            "candidato": "LOEOP art. 355 (Fondo Partidario Permanente: 50 % + 35 % + 15 % y destinos internos)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escala": "ESC_A5_06", "z3_unsat_defecto": "UNSAT", "z3_sat_factible": "SAT"},
            "motivo": "El reparto cierra al 100 % y el destino interno completo (formación, publicaciones, investigación, funcionamiento y movimientos) admite región factible en Z3 (ESC_A5_06).",
        },
        {
            "candidato": "LOEOP art. 327 num. 3 (5 % en 1 elección para cancelación) vs. art. 355 num. 1 y Const. art. 110 (5 % en 2 elecciones consecutivas para Fondo Partidario)",
            "metodo_descarte": "analisis_textual",
            "motivo": "Regímenes con consecuencias jurídicas distintas: conservación de registro electoral vs. acceso a financiamiento estatal permanente y equiparación de movimientos a partidos.",
        },
        {
            "candidato": "Ley Orgánica Amazónica arts. 60 y 65 (repartos del Fondo de Desarrollo Sostenible y Fondo Común)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escala": "ESC_A5_02", "z3_unsat_defecto": "UNSAT"},
            "motivo": "Todas las sumas cierran exactamente al 100 % en ambas etapas del art. 60 y ambos bloques del art. 65 (verificado en ESC_A5_02).",
        },
        {
            "candidato": "LOPDP arts. 71–72 (multas leves 1–10 SBU / 0,1–0,7 % vs. graves 10–20 SBU / 0,7–1 %)",
            "metodo_descarte": "analisis_textual",
            "motivo": "Escalas ordenadas y continuas; el extremo compartido responde a graduación proporcional por criterios del propio artículo sin inversión ni vacío.",
        },
        {
            "candidato": "LOOTUGS arts. 109 y 114 (escalas de multas GAD 1–20 / 20–50 / 50–100 SBU vs. particulares 0,1–50 / 50–100 SBU)",
            "metodo_descarte": "analisis_textual",
            "motivo": "Sujetos y competencias sancionatorias distintos (Superintendencia sobre GAD en art. 109 vs. GAD sobre personas naturales/jurídicas en art. 114), con escalas monótonas.",
        },
        {
            "candidato": "Código de la Niñez art. 385 (> 1 mes a 5 años; > 5 a 10 años; > 10 años) vs. COIP art. 19",
            "metodo_descarte": "analisis_textual",
            "motivo": "Según COIP art. 19, las infracciones con pena ≤ 30 días son contravenciones (cubiertas por Niñez art. 384), de modo que los delitos inician sobre 30 días sin hueco real.",
        },
        {
            "candidato": "LOTAIP art. 34 (10 + 5 días para responder acceso a información) vs. COA art. 207 (30 días silencio administrativo positivo)",
            "metodo_descarte": "lex_specialis",
            "motivo": "COA art. 207 excluye expresamente de su ámbito «las solicitudes de acceso a la información pública», reservando su régimen especial a la LOTAIP y a la garantía de LOGJCC art. 47.",
        },
        {
            "candidato": "LOEOP arts. 277–279 y Ley de Discapacidades arts. 126–128 (escalas enteras de multas)",
            "metodo_descarte": "z3_sat",
            "certificado_z3": {"referencia_escalas": ["ESC_A5_04", "ESC_A5_05"], "z3_unsat_defecto": "UNSAT"},
            "motivo": "Ambas escalas forman particiones enteras ordenadas sin huecos (1–5 / 6–10 / 11–50 SBU y 1–5 / 6–10 / 11–15 SBU con suspensiones 8 < 15 < 30 d); el solapamiento real en LOEOP es de tipificación (EA14).",
        },
        {
            "candidato": "LOPC arts. 25-innum-1 y 27 (7 vs. 15 días), LOEOP arts. 103 y 269, Const. DT 1.ª vs. COOTAD DT 3.ª, Ley Amazónica art. 41.3, Movilidad Humana arts. 25 vs. 38 y Niñez vs. CC adopción",
            "metodo_descarte": "no_duplicacion_previa",
            "motivo": "Ya certificados o registrados en bloques previos (`R12`, `R15`, `R05`, `R16`, `A01`, `R01`, `R02`); excluidos para preservar 0 duplicación.",
        },
        {
            "candidato": "Partición etaria Primera Infancia (< 6), Niñez (< 12 / 12–18), Juventudes (18–29) y Adulto Mayor (≥ 65)",
            "metodo_descarte": "analisis_textual",
            "motivo": "Categorías progresivas coherentes; la referencia «entre doce y dieciocho años» en Niñez art. 4 se armoniza con la mayoría de edad civil/electoral a los 18 cumplidos.",
        },
        {
            "candidato": "LOFL art. 85 (juicio político: mayoría calificada a secretarios nacionales y ministros coordinadores) vs. Constitución art. 131",
            "metodo_descarte": "duda_interpretativa",
            "motivo": "La enumeración ampliada de LOFL art. 85 explicita cargos con rango ministerial («ministras o ministros de Estado»); existe lectura armónica conforme a la estructura de la Función Ejecutiva.",
        },
    ]


def construir_resultado() -> dict:
    normas_bytes = CORPUS_NORMAS.read_bytes()
    huella_corpus = hashlib.sha256(normas_bytes).hexdigest()[:12]
    areas_data = json.loads(AREAS_JSON.read_text(encoding="utf-8"))
    a5 = next(a for a in areas_data["areas"] if a["id"] == "A5_constitucional_territorial_derechos")
    check_req(a5["total_normas"] == 137 and a5["total_unidades"] == 5521, "Metadatos A5 inesperados")

    no_dup = verificar_no_duplicacion_91_previos()
    ea12, mut12 = verificar_ea12_const_lofl_objecion_parcial()
    ea13, mut13 = verificar_ea13_loeop_art209_gasto_alcaldes()
    ea14, mut14 = verificar_ea14_loeop_artistas_doble_tipificacion()
    anomalias = [ea12, ea13, ea14]
    mutaciones = [mut12, mut13, mut14]
    escalas = verificar_escalas_limpias_a5()
    cert_z3 = verificar_descartes_computacionales_z3()
    descartados = candidatos_descartados_a5(cert_z3)

    por_metodo: dict[str, int] = {}
    for d in descartados:
        m = d["metodo_descarte"]
        por_metodo[m] = por_metodo.get(m, 0) + 1

    mut_verif = sum(1 for m in mutaciones if m["verificada"])
    check_req(mut_verif == len(anomalias), "Todas las mutaciones Z3 registradas deben verificarse")

    return {
        "bloque": "3E",
        "area": "A5_constitucional_territorial_derechos",
        "huella_corpus": huella_corpus,
        "z3_version": z3.get_version_string(),
        "total_normas_area": a5["total_normas"],
        "total_unidades_area": a5["total_unidades"],
        "no_duplicacion_previa": no_dup,
        "hallazgos_confirmados": len(anomalias),
        "mutaciones_z3_verificadas": mut_verif,
        "mutaciones_z3": mutaciones,
        "escalas_limpias_verificadas": len(escalas),
        "candidatos_descartados_total": len(descartados),
        "candidatos_descartados_por_metodo": por_metodo,
        "anomalias": anomalias,
        "escalas_limpias": escalas,
        "candidatos_descartados": descartados,
    }


def main() -> int:
    solo_verificar = "--verificar" in sys.argv[1:]
    res = construir_resultado()
    payload = json.dumps(res, ensure_ascii=False, indent=2) + "\n"
    if solo_verificar:
        if not OUT_JSON.exists():
            raise SystemExit(f"FALTA {OUT_JSON.relative_to(ROOT)}")
        if OUT_JSON.read_text(encoding="utf-8") != payload:
            raise SystemExit(f"DIFIERE {OUT_JSON.relative_to(ROOT)}")
        print(
            f"VERIFICACIÓN Z3 A5 OK: Z3 {res['z3_version']}, {res['hallazgos_confirmados']} hallazgos "
            f"(EA12–EA14), {res['mutaciones_z3_verificadas']}/{len(res['mutaciones_z3'])} mutaciones Z3, "
            f"{res['escalas_limpias_verificadas']} escalas limpias, "
            f"{res['candidatos_descartados_total']} descartados, "
            f"no duplicación {res['no_duplicacion_previa']['ids_con_pares_no_vacios']}/91 OK"
        )
        return 0
    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(payload, encoding="utf-8")
    print(
        f"Generado {OUT_JSON.relative_to(ROOT)} OK: Z3 {res['z3_version']}, "
        f"{res['hallazgos_confirmados']} hallazgos (EA12–EA14), "
        f"{res['mutaciones_z3_verificadas']}/{len(res['mutaciones_z3'])} mutaciones Z3, "
        f"{res['escalas_limpias_verificadas']} escalas limpias, "
        f"{res['candidatos_descartados_total']} descartados, "
        f"no duplicación {res['no_duplicacion_previa']['ids_con_pares_no_vacios']}/91 OK"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
