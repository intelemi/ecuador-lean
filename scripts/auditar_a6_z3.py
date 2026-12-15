#!/usr/bin/env python3
"""Cacería y verificación formal con Z3 5.5.0 de anomalías lógicas en el Área 6
(A6_sectorial_economico_social, 95 normas vigentes, 6.004 unidades) — Bloque 3F.

Resultados tras auditoría independiente (cero falsos positivos, no duplicación certificada
sobre los 94/94 IDs históricos previos):
  - 3 hallazgos reales confirmados con parseo literal desde corpus/articulos/, modelos Z3
    paramétricos no tautológicos, mutación independiente y contramutación de restauración
    (EA15–EA17):
      * EA15: Hueco de correspondencia directa para el literal d) en el catálogo de sanciones
              del art. 212 LOEI respecto de art. 211: art. 211 enumera 7 faltas estudiantiles
              {a,b,c,d,e,f,g} (bajo competencia de la Junta Distrital en conflictos no resueltos
              por MASC o vinculados con violencia/acoso escolar), pero el catálogo directo del
              art. 212 asigna sanción únicamente a {b} (amonestación escrita), {e,f} (suspensión
              temporal + reincidencia de amonestación) y {a,c,g} (separación definitiva +
              reincidencia de suspensión), omitiendo el literal d) («Deteriorar o destruir en
              forma voluntaria las instalaciones institucionales y los bienes públicos y privados»).
      * EA16: Remisión relativa desfasada en LOEI art. 210 lit. a + solapamiento tipificador
              textual en retención deliberada de documentos académicos (arts. 207.c, 209.b,
              210.a/c y 213):
              (i) Anomalía textual indiscutible: art. 210 lit. a remite literalmente para faltas
                  «catalogadas como leves» a «las infracciones contempladas en el artículo
                  precedente» (= art. 209, muy graves, confirmado por art. 210.c), dejando vacía
                  la intersección literal para las faltas estrictamente leves del art. 207
                  (previo sumario administrativo, con reincidencia de 30 días de suspensión sin
                  sueldo en instituciones públicas/municipales/fiscomisionales de promotor público).
              (ii) Solapamiento tipificador textual: retener deliberadamente documentos académicos
                   de estudiantes satisface literalmente art. 207.c («Retener bajo cualquier
                   consideración los documentos académicos de los estudiantes», leve) y art. 209.b
                   («Retener, destruir o desaparecer deliberadamente... documentos académicos de
                   los estudiantes», muy grave), generando tensión entre lex specialis y
                   favorabilidad (Const. art. 76.5) y consecuencias divergentes en art. 210 (multa
                   10 % / reincidencia 30 días vs. destitución) y art. 213 (no listada entre
                   solidarias vs. 21–50 RBU solidaria en establecimientos particulares).
      * EA17: Contradicción normativa interna de clasificación en Ley Orgánica para Fomentar la
              Producción, Comercialización, Industrialización, Consumo y Fijación del Precio de la
              Leche y sus Derivados (art. 46 encabezado «faltas graves» vs. art. 46 num. 3
              «infracción leve»): el art. 46 encabeza «Serán consideradas faltas graves las
              siguientes:», pero su propio numeral 3 tipifica expresamente «Incurrirán en infracción
              leve...» con multa de 3 SBU, asignando dos clases excluyentes (grave ∧ leve -> UNSAT).
              Como observación cuantitativa derivada (sin afirmar que el art. 43 exija monotonía
              monetaria estricta por clase), si concurre art. 46.1 (grave, 2 SBU) con art. 46.3
              leído literalmente como leve (3 SBU), la absorción por la falta más grave del art. 43
              elige la de menor sanción pecuniaria (2 SBU < 3 SBU).
  - Nota metodológica: el candidato preliminar de Ley Orgánica del Sistema Nacional de
    Infraestructura Vial (arts. 51.f vs. 52.f) fue retirado de anomalías certificadas y trasladado
    a `candidatos_descartados` (`DESCARTE_A6_20`) por exigir perjuicio/daño (art. 49), remitir
    expresamente al Reglamento General (fuera del corpus) y fijar techo «hasta 1 SBU».
  - 6 escalas/repartos limpios parseados del corpus y verificados con Z3 + mutación y restauración
    explícita de cada componente.
  - 20 candidatos descartados documentados y clasificados por método exacto (0 falsos positivos).
  - Extractor histórico completo: 94/94 IDs históricos con pares (norma, articulo_id) no vacíos.
  - Control estricto de `z3.unknown`, 0 `assert` en AST (inmune a `python3 -O`).

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_a6_z3.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_a6_z3.py --verificar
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
OUT_JSON = ROOT / "lean" / "resultados" / "z3-a6-anomalias.json"

EXPECTED_94_HISTORICAL_IDS: frozenset[str] = frozenset({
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
    *(f"EA{i:02d}" for i in range(1, 15)),
})

LETRA_A_IDX = {ch: idx for idx, ch in enumerate("abcdefg")}
IDX_A_LETRA = "abcdefg"


def check_req(cond: bool, msg: str) -> None:
    """Guarda verificable inmune a `python3 -O` (cero `assert`)."""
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


def leer_unidad(slug: str, aid: str, estado_esperado: str | None = "vigente") -> dict:
    p = CORPUS_ART_DIR / f"{slug}.jsonl"
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        u = json.loads(line)
        if u["id"] == aid:
            if estado_esperado is not None and u["estado"] != estado_esperado:
                raise ValueError(
                    f"Estado inesperado en {slug}:{aid}: {u['estado']} != {estado_esperado}"
                )
            return u
    raise ValueError(f"Unidad ausente en corpus: {slug}:{aid}")


def verificar_cita(slug: str, aid: str, estado_esp: str, cita: str) -> dict:
    u = leer_unidad(slug, aid, estado_esperado=estado_esp)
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
    """Extrae todos los pares (norma, articulo_id) de cualquier esquema histórico (94/94)."""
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


def cargar_pares_94_historicos() -> dict[str, set[tuple[str, str]]]:
    """Reconstruye los 94 identificadores históricos exactos (19 base + 54 B1 + 7 B2 + 14 EA01-EA14)
    y exige >= 1 par (norma, articulo_id) comparable por CADA UNO."""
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

    for fn in ("z3-a2-anomalias.json", "z3-a3-anomalias.json", "z3-a4-anomalias.json", "z3-a5-anomalias.json"):
        dj = json.loads((res_dir / fn).read_text(encoding="utf-8"))
        for item in dj["anomalias"]:
            _registrar(item["id"], item)

    check_req(
        len(ids_historicos) == 94 and set(ids_historicos) == EXPECTED_94_HISTORICAL_IDS,
        f"Conjunto de IDs históricos no coincide con los 94 esperados: "
        f"sobran={sorted(set(ids_historicos) - EXPECTED_94_HISTORICAL_IDS)} "
        f"faltan={sorted(EXPECTED_94_HISTORICAL_IDS - set(ids_historicos))}",
    )
    return pares_historicos


def verificar_no_duplicacion_94_previos(
    pares_a6_nucleo: dict[str, set[tuple[str, str]]] | None = None,
    pares_historicos_override: dict[str, set[tuple[str, str]]] | None = None,
) -> dict:
    """Comprueba no duplicación contra los 94/94 IDs históricos con pares no vacíos."""
    pares_historicos = (
        pares_historicos_override
        if pares_historicos_override is not None
        else cargar_pares_94_historicos()
    )
    check_req(
        set(pares_historicos.keys()) == EXPECTED_94_HISTORICAL_IDS,
        "El mapa histórico no coincide con el conjunto exacto de 94 IDs certificados",
    )
    for hid, hp in pares_historicos.items():
        check_req(len(hp) >= 1, f"Hallazgo histórico {hid} sin pares comparables")

    if pares_a6_nucleo is None:
        pares_a6_nucleo = {
            "EA15": {
                ("ley-organica-de-educacion-intercultural", "art-211"),
                ("ley-organica-de-educacion-intercultural", "art-212"),
            },
            "EA16": {
                ("ley-organica-de-educacion-intercultural", "art-207"),
                ("ley-organica-de-educacion-intercultural", "art-209"),
                ("ley-organica-de-educacion-intercultural", "art-210"),
                ("ley-organica-de-educacion-intercultural", "art-213"),
            },
            "EA17": {
                ("ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-43"),
                ("ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-45"),
                ("ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-46"),
                ("ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-47"),
            },
        }

    colisiones = []
    for ea_id, ea_pares in sorted(pares_a6_nucleo.items()):
        check_req(len(ea_pares) >= 1, f"{ea_id} sin pares núcleo")
        for hid, hp in sorted(pares_historicos.items()):
            inter = sorted(ea_pares & hp)
            if inter:
                colisiones.append({"nuevo": ea_id, "historico": hid, "pares": inter})

    check_req(not colisiones, f"Colisión con hallazgos previos: {colisiones}")
    return {
        "ids_historicos_verificados": len(pares_historicos),
        "ids_con_pares_no_vacios": sum(1 for v in pares_historicos.values() if len(v) > 0),
        "colisiones_detectadas": 0,
        "no_duplicacion_previa_verificada": True,
    }


# ==============================================================================
# PARSEADORES LITERALES DESDE TEXTO DEL CORPUS (SENSIBLES A MUTACIÓN SEMÁNTICA)
# ==============================================================================

def parsear_faltas_y_sanciones_loei_211_212(texto_211: str, texto_212: str) -> dict:
    """Extrae dinámicamente las letras de faltas tipificadas en art. 211 y las letras
    sancionadas en cada inciso (a, b, c) de art. 212 directamente desde los textos."""
    faltas_211 = sorted(set(re.findall(r"(?m)^([a-z])\.\s+", texto_211)))
    check_req(len(faltas_211) >= 1, f"No se pudieron parsear faltas de LOEI art. 211: {faltas_211}")

    def _extraer_letras_inciso(patron_inciso: str) -> list[str]:
        m = re.search(patron_inciso, texto_212, re.S)
        check_req(m is not None, f"No se encontró inciso en LOEI art. 212: {patron_inciso}")
        frag = m.group(1)
        return sorted(set(re.findall(r"\b([a-z])\)", frag)))

    amon = _extraer_letras_inciso(r"(?m)^a\.\s+([^\n]+?del\s+Art\.\s*211)")
    susp = _extraer_letras_inciso(r"(?m)^b\.\s+([^\n]+?del\s+Art\.\s*211)")
    sep = _extraer_letras_inciso(r"(?m)^c\.\s+([^\n]+?del\s+Art\.\s*211)")
    return {
        "faltas_211": faltas_211,
        "amonestacion": amon,
        "suspension": susp,
        "separacion": sep,
    }


def parsear_clasificacion_leche_art46(texto_46: str) -> dict:
    """Extrae dinámicamente la clase del encabezado de art. 46 y la clase literal del numeral 3."""
    clases = {"leve": 1, "leves": 1, "grave": 2, "graves": 2, "muy grave": 3, "muy graves": 3}
    m_head = re.search(r"Ser[aá]n\s+consideradas\s+faltas\s+(muy\s+graves|graves|leves)", texto_46, re.I)
    check_req(m_head is not None, "No se pudo parsear encabezado de Ley de la Leche art. 46")
    m_num3 = re.search(r"(?m)^3\.\s+Incurrir[aá]n\s+en\s+infracci[oó]n\s+(muy\s+grave|grave|leve)\b", texto_46, re.I)
    check_req(m_num3 is not None, "No se pudo parsear numeral 3 de Ley de la Leche art. 46")
    m_m1 = re.search(r"(?m)^1\..*?multa\s+de\s+(un|dos|tres|cuatro|cinco|diez)\s+salarios", texto_46, re.I)
    m_m3 = re.search(r"(?m)^3\..*?multa\s+de\s+(un|dos|tres|cuatro|cinco|diez)\s+salarios", texto_46, re.I)
    palabras = {"un": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5, "diez": 10}
    check_req(m_m1 is not None and m_m3 is not None, "No se pudieron parsear multas de art. 46.1/46.3")
    head_lbl = m_head.group(1).lower()
    num3_lbl = m_num3.group(1).lower()
    return {
        "clase_header_lbl": head_lbl,
        "clase_header_ord": clases[head_lbl],
        "clase_num3_lbl": num3_lbl,
        "clase_num3_ord": clases[num3_lbl],
        "multa_46_1_sbu": palabras[m_m1.group(1).lower()],
        "multa_46_3_sbu": palabras[m_m3.group(1).lower()],
    }


# ==============================================================================
# MODELOS Z3 PARAMÉTRICOS NO TAUTOLÓGICOS (EA15–EA17)
# ==============================================================================

def modelo_z3_ea15_loei_faltas_estudiantes(
    faltas_art211: tuple[str, ...] = ("a", "b", "c", "d", "e", "f", "g"),
    letras_sancionadas_amonestacion: tuple[str, ...] = ("b",),
    letras_sancionadas_suspension: tuple[str, ...] = ("e", "f"),
    letras_sancionadas_separacion: tuple[str, ...] = ("a", "c", "g"),
) -> tuple[str, dict | None]:
    """Busca si existe una falta estudiantil tipificada en LOEI art. 211 que carezca de
    correspondencia directa en el catálogo sancionatorio del art. 212 (lit. a, b, c)."""
    s = z3.Solver()
    dom_indices = [LETRA_A_IDX[ch] for ch in faltas_art211]
    falta = z3.Int("falta_art211")
    s.add(z3.Or([falta == idx for idx in dom_indices]))

    cubiertas = (
        {LETRA_A_IDX[ch] for ch in letras_sancionadas_amonestacion}
        | {LETRA_A_IDX[ch] for ch in letras_sancionadas_suspension}
        | {LETRA_A_IDX[ch] for ch in letras_sancionadas_separacion}
    )
    for c in sorted(cubiertas):
        s.add(falta != c)

    res = check_z3(s, "EA15_loei_art211_art212")
    if res == "SAT":
        m = s.model()
        idx = m[falta].as_long()
        return res, {"falta_indice": idx, "falta_literal": IDX_A_LETRA[idx]}
    return res, None


def modelo_z3_ea15_desde_textos(texto_211: str, texto_212: str) -> tuple[str, dict | None, dict]:
    """Parsea los textos de art. 211 y art. 212 y ejecuta el modelo Z3 de EA15."""
    parsed = parsear_faltas_y_sanciones_loei_211_212(texto_211, texto_212)
    res, testigo = modelo_z3_ea15_loei_faltas_estudiantes(
        parsed["faltas_211"],
        parsed["amonestacion"],
        parsed["suspension"],
        parsed["separacion"],
    )
    return res, testigo, parsed


def modelo_z3_ea16_loei_solapamiento_y_remision(
    art207c_incluye_deliberada: bool = True,
    art210a_destino_articulo: int = 209,
) -> tuple[str, str, dict | None]:
    """Evalúa separadamente y sin tautologías los dos componentes de EA16 en LOEI:
      (1) Remisión relativa literal en art. 210 lit. a («artículo precedente» = art. 209 muy
          graves en lugar de art. 207 leves): busca en Z3 si alguna falta estrictamente leve
          de art. 207 pertenece al artículo remitido literalmente (`art210a_destino_articulo`).
          Resultado: UNSAT con destino=209; mutar destino a 207 voltea a SAT.
      (2) Solapamiento tipificador textual entre art. 207.c («bajo cualquier consideración»,
          leve) y art. 209.b («deliberadamente», muy grave): busca si existe una conducta que
          active ambos tipos simultáneamente y dispare regímenes sancionatorios distintos
          (en sector público: multa 10 % / reincidencia 30d suspensión vs. destitución; en
          particular: art. 213 no contempla leves vs. 21–50 RBU solidaria). Se documenta
          expresamente que bajo lectura armónica de *lex specialis* (art207c_incluye_deliberada=False)
          el solapamiento desaparece (UNSAT), mientras bajo lectura literal persiste tensión con
          Const. art. 76.5."""
    # Parte 1 (indiscutible): Alcanzabilidad literal de art. 210.a para faltas estrictamente leves (art. 207)
    s_rem = z3.Solver()
    falta_id = z3.Int("falta_id")
    # Art. 207 = {1..5}, Art. 208 = {11..19}, Art. 209 = {21..30}
    en_art_207 = z3.And(falta_id >= 1, falta_id <= 5)
    if art210a_destino_articulo == 209:
        en_destino = z3.And(falta_id >= 21, falta_id <= 30)
    elif art210a_destino_articulo == 207:
        en_destino = z3.And(falta_id >= 1, falta_id <= 5)
    else:
        en_destino = z3.BoolVal(False)
    s_rem.add(en_art_207, en_destino)
    res_rem = check_z3(s_rem, "EA16_remision_art210a")

    # Parte 2 (recalificada como solapamiento textual literal vs. lex specialis):
    s_sol = z3.Solver()
    retiene_doc_acad = z3.Bool("retiene_doc_academicos_estudiante")
    deliberada = z3.Bool("conducta_deliberada")
    previo_sumario = z3.Bool("previo_sumario_administrativo")
    reincidente = z3.Bool("reincidente")
    incluida_art213 = z3.Bool("incluida_en_art213_solidaria")

    en_207c = z3.And(retiene_doc_acad, z3.BoolVal(True) if art207c_incluye_deliberada else z3.Not(deliberada))
    en_209b = z3.And(retiene_doc_acad, deliberada)

    # En sector público/municipal/fiscomisional público (art. 210, previo sumario):
    #   leve (207.c): primera vez -> código 1 (multa 10%), reincidente -> código 2 (suspensión 30d)
    #   muy grave (209.b): destitución -> código 3
    sanc_pub_por_207 = z3.If(reincidente, z3.IntVal(2), z3.IntVal(1))
    sanc_pub_por_209 = z3.IntVal(3)
    # En particular (art. 213): solo grava art. 208 (graves) y art. 209 (muy graves), no art. 207 (leves)
    s_sol.add(previo_sumario)
    s_sol.add(en_207c, en_209b)
    s_sol.add(incluida_art213 == en_209b)
    # Exigir divergencia real entre la calificación leve y la muy grave (sin tautología constante)
    s_sol.add(sanc_pub_por_207 != sanc_pub_por_209)

    res_sol = check_z3(s_sol, "EA16_solapamiento_textual_207c_209b")
    modelo = None
    if res_sol == "SAT":
        m = s_sol.model()
        modelo = {
            "retiene_doc_academicos": bool(m[retiene_doc_acad]),
            "deliberada": bool(m[deliberada]),
            "previo_sumario_administrativo": bool(m[previo_sumario]),
            "reincidente": bool(m[reincidente]),
            "en_art207c_leve": True,
            "en_art209b_muy_grave": True,
            "incluida_en_art213_solidaria_por_209b": bool(m[incluida_art213]),
            "articulo_destino_literal_art210a": art210a_destino_articulo,
        }
    return res_sol, res_rem, modelo


def modelo_z3_ea17_ley_leche_clasificacion(
    clase_header_art46: int = 2,   # 1=leve, 2=grave, 3=muy_grave
    clase_texto_art46_3: int = 1,  # literal: "Incurrirán en infracción leve"
    multa_46_1_sbu: int = 2,
    multa_46_3_sbu: int = 3,
) -> tuple[str, str, dict | None]:
    """Evalúa separadamente en Ley de la Leche arts. 43 y 46:
      (1) Anomalía textual indiscutible: consistencia de clasificación de art. 46 num. 3
          entre el encabezado del art. 46 («faltas graves» = 2) y el texto expreso del
          numeral 3 («infracción leve» = 1). Con (2, 1) -> UNSAT; al alinear (2, 2) -> SAT.
      (2) Observación cuantitativa derivada bajo art. 43: si se toma la calificación literal
          «leve» de art. 46.3 (3 SBU) frente a art. 46.1 (grave, 2 SBU), la falta de mayor
          clase legal tiene multa menor (2 < 3 SBU). Se documenta expresamente como efecto
          cuantitativo derivado, no como contradicción lógica autónoma del art. 43."""
    s_cls = z3.Solver()
    c = z3.Int("clase_art46_num3")
    s_cls.add(c >= 1, c <= 3)
    s_cls.add(c == clase_header_art46)
    s_cls.add(c == clase_texto_art46_3)
    res_cls = check_z3(s_cls, "EA17_consistencia_clase_art46_num3")

    s_obs = z3.Solver()
    sbu = z3.Int("sbu_centavos")
    s_obs.add(sbu > 0)
    c1 = z3.IntVal(2)
    c3 = z3.IntVal(clase_texto_art46_3)
    m1 = multa_46_1_sbu * sbu
    m3 = multa_46_3_sbu * sbu
    s_obs.add(c1 > c3, m1 < m3)
    res_obs = check_z3(s_obs, "EA17_observacion_cuantitativa_art43")
    modelo = None
    if res_obs == "SAT":
        s_obs.add(sbu == 46000)
        check_req(check_z3(s_obs, "EA17_testigo_460") == "SAT", "EA17 testigo SBU=460 falló")
        m = s_obs.model()
        modelo = {
            "sbu_centavos": m[sbu].as_long(),
            "multa_art46_1_centavos": multa_46_1_sbu * m[sbu].as_long(),
            "multa_art46_3_centavos": multa_46_3_sbu * m[sbu].as_long(),
            "clase_art46_1": "grave",
            "clase_literal_art46_3": "leve",
            "clase_encabezado_art46": "grave",
        }
    return res_cls, res_obs, modelo


def modelo_z3_ea17_desde_texto(texto_46: str) -> tuple[str, str, dict | None, dict]:
    parsed = parsear_clasificacion_leche_art46(texto_46)
    res_cls, res_obs, modelo = modelo_z3_ea17_ley_leche_clasificacion(
        parsed["clase_header_ord"],
        parsed["clase_num3_ord"],
        parsed["multa_46_1_sbu"],
        parsed["multa_46_3_sbu"],
    )
    return res_cls, res_obs, modelo, parsed


# ==============================================================================
# ESCALAS Y REPARTOS LIMPIOS PARSEADOS DEL CORPUS + VERIFICADOS CON Z3,
# MUTACIÓN Y RESTAURACIÓN EXPLÍCITA POR COMPONENTE (P1-07)
# ==============================================================================

def verificar_particion_entera_z3(
    tramos: tuple[tuple[int, int], ...],
    dom_min: int,
    dom_max: int,
    nombre: str,
) -> tuple[str, str]:
    """Verifica en Z3 que `tramos` forma una partición entera exacta y disjunta de [dom_min, dom_max]."""
    s_hueco = z3.Solver()
    x = z3.Int("x")
    s_hueco.add(x >= dom_min, x <= dom_max)
    s_hueco.add(z3.Not(z3.Or([z3.And(x >= lo, x <= hi) for lo, hi in tramos])))
    res_hueco = check_z3(s_hueco, f"{nombre}_hueco")

    s_sol = z3.Solver()
    y = z3.Int("y")
    pares = []
    for i in range(len(tramos)):
        for j in range(i + 1, len(tramos)):
            lo1, hi1 = tramos[i]
            lo2, hi2 = tramos[j]
            pares.append(z3.And(y >= lo1, y <= hi1, y >= lo2, y <= hi2))
    s_sol.add(z3.Or(pares) if pares else z3.BoolVal(False))
    res_sol = check_z3(s_sol, f"{nombre}_solape")
    return res_hueco, res_sol


def verificar_cobertura_monotona_debil_z3(
    tramos: tuple[tuple[int, int], ...],
    dom_min: int,
    dom_max: int,
    nombre: str,
) -> tuple[str, str]:
    """Verifica en Z3 que `tramos` cubre [dom_min, dom_max] sin huecos y que pisos/techos
    son no decrecientes (`lo[i] <= hi[i]`, `lo[i] <= lo[i+1]`, `hi[i] <= hi[i+1]`)."""
    s_hueco = z3.Solver()
    x = z3.Int("x")
    s_hueco.add(x >= dom_min, x <= dom_max)
    s_hueco.add(z3.Not(z3.Or([z3.And(x >= lo, x <= hi) for lo, hi in tramos])))
    res_hueco = check_z3(s_hueco, f"{nombre}_hueco")

    s_mon = z3.Solver()
    viol = []
    for lo, hi in tramos:
        viol.append(z3.IntVal(lo) > z3.IntVal(hi))
    for i in range(len(tramos) - 1):
        viol.append(z3.IntVal(tramos[i][0]) > z3.IntVal(tramos[i + 1][0]))
        viol.append(z3.IntVal(tramos[i][1]) > z3.IntVal(tramos[i + 1][1]))
    s_mon.add(z3.Or(viol))
    res_mon = check_z3(s_mon, f"{nombre}_monotonia_violacion")
    return res_hueco, res_mon


def verificar_reparto_100_z3(pesos: tuple[int, ...], nombre: str) -> str:
    """Verifica en Z3 que la suma exacta de `pesos` equivale a 100 (UNSAT en `sum != 100`)."""
    s = z3.Solver()
    total = z3.Int("total")
    s.add(total == sum(pesos))
    s.add(total != 100)
    return check_z3(s, f"{nombre}_suma_100")


def verificar_sistema_loc_106_z3(
    max_com: int = 34,
    max_pub: int = 10,
    min_pub_priv: int = 66,
    total_obj: int = 100,
    com_fijo: int | None = None,
    pub_fijo: int | None = None,
) -> str:
    """Modela el sistema proporcional progresivo de LOC art. 106 en Z3:
    `0 <= com <= max_com`, `0 <= pub <= max_pub`, `priv >= 0`,
    `pub + priv >= min_pub_priv`, `com + pub + priv == total_obj`."""
    s = z3.Solver()
    com, pub, priv = z3.Ints("comunitario publico privado")
    s.add(com >= 0, com <= max_com, pub >= 0, pub <= max_pub, priv >= 0)
    s.add(pub + priv >= min_pub_priv, com + pub + priv == total_obj)
    if com_fijo is not None:
        s.add(com == com_fijo)
    if pub_fijo is not None:
        s.add(pub == pub_fijo)
    return check_z3(s, f"loc106_{max_com}_{max_pub}_{min_pub_priv}_{total_obj}")


def verificar_escalas_limpias_a6() -> list[dict]:
    """Parsea directamente del corpus y verifica con Z3 (+ mutación y restauración completa
    de cada componente) 6 escalas/repartos limpios de A6."""
    escalas: list[dict] = []

    # 1. LORHUAA art-162: [1,10], [11,50], [51,150] SBU
    u_agua = leer_unidad("ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua", "art-162")
    check_req("uno a diez salarios básicos" in u_agua["texto"], "LORHUAA art-162 leve ausente")
    check_req("once a cincuenta salarios básicos" in u_agua["texto"], "LORHUAA art-162 grave ausente")
    check_req("cincuenta y uno a ciento cincuenta salarios básicos" in u_agua["texto"], "LORHUAA art-162 muy grave ausente")
    tr_agua = ((1, 10), (11, 50), (51, 150))
    rh, rs = verificar_particion_entera_z3(tr_agua, 1, 150, "lorhuaa_art162")
    rh_mut, _ = verificar_particion_entera_z3(((1, 9), (11, 50), (51, 150)), 1, 150, "lorhuaa_art162_mut")
    rh_rest, rs_rest = verificar_particion_entera_z3(tr_agua, 1, 150, "lorhuaa_art162_rest")
    check_req(rh == "UNSAT" and rs == "UNSAT" and rh_mut == "SAT" and rh_rest == "UNSAT" and rs_rest == "UNSAT",
              "LORHUAA art-162 ciclo mutación/restauración falló")
    escalas.append({
        "id": "ESCALA_A6_01",
        "norma": "ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua",
        "articulo_id": "art-162",
        "descripcion": "Escala pecuniaria LORHUAA [1,10], [11,50], [51,150] SBU: partición entera exacta de [1,150]",
        "z3_hueco": rh,
        "z3_solape": rs,
        "mutacion_hueco": rh_mut,
        "restauracion_hueco": rh_rest,
    })

    # 2. LOTEL art-121 y art-122: porcentajes en cienmilésimas + supletoria SBU (muta y restaura AMBOS)
    u_lotel121 = leer_unidad("ley-organica-de-telecomunicaciones", "art-121")
    u_lotel122 = leer_unidad("ley-organica-de-telecomunicaciones", "art-122")
    m_pct = re.findall(r"(\d+,\d+)\s*%", u_lotel121["texto"])
    check_req(m_pct == ["0,001", "0,03", "0,031", "0,07", "0,071", "0,1"], f"LOTEL 121 inesperado: {m_pct}")
    pct_vals = [int(round(float(x.replace(",", ".")) * 1000)) for x in m_pct]
    tr_lotel_pct = ((pct_vals[0], pct_vals[1]), (pct_vals[2], pct_vals[3]), (pct_vals[4], pct_vals[5]))
    check_req("hasta cien Salarios Básicos" in u_lotel122["texto"], "LOTEL art-122 a ausente")
    check_req("ciento uno hasta trescientos" in u_lotel122["texto"], "LOTEL art-122 b ausente")
    check_req("trescientos uno hasta mil quinientos" in u_lotel122["texto"], "LOTEL art-122 c ausente")
    check_req("mil quinientos uno hasta dos mil" in u_lotel122["texto"], "LOTEL art-122 d ausente")
    tr_lotel_sbu = ((1, 100), (101, 300), (301, 1500), (1501, 2000))
    rh_p, rs_p = verificar_particion_entera_z3(tr_lotel_pct, 1, 100, "lotel_121_pct")
    rh_p_mut, _ = verificar_particion_entera_z3(((1, 29), (31, 70), (71, 100)), 1, 100, "lotel_121_pct_mut")
    rh_p_rest, rs_p_rest = verificar_particion_entera_z3(tr_lotel_pct, 1, 100, "lotel_121_pct_rest")
    rh_s, rs_s = verificar_particion_entera_z3(tr_lotel_sbu, 1, 2000, "lotel_122_sbu")
    _, rs_s_mut = verificar_particion_entera_z3(((1, 100), (100, 300), (301, 1500), (1501, 2000)), 1, 2000, "lotel_122_sbu_mut")
    rh_s_rest, rs_s_rest = verificar_particion_entera_z3(tr_lotel_sbu, 1, 2000, "lotel_122_sbu_rest")
    check_req(
        rh_p == "UNSAT" and rs_p == "UNSAT" and rh_p_mut == "SAT" and rh_p_rest == "UNSAT" and rs_p_rest == "UNSAT"
        and rh_s == "UNSAT" and rs_s == "UNSAT" and rs_s_mut == "SAT" and rh_s_rest == "UNSAT" and rs_s_rest == "UNSAT",
        "LOTEL 121/122 ciclo mutación/restauración falló",
    )
    escalas.append({
        "id": "ESCALA_A6_02",
        "norma": "ley-organica-de-telecomunicaciones",
        "articulo_id": "art-121 / art-122",
        "descripcion": "Escalas LOTEL: 3 clases porcentuales (0,001%-0,1% en cienmilésimas) y 4 clases supletorias SBU [1,2000]",
        "z3_pct_particion": f"hueco={rh_p}, solape={rs_p}, mut_hueco={rh_p_mut}, rest={rh_p_rest}",
        "z3_sbu_particion": f"hueco={rh_s}, solape={rs_s}, mut_solape={rs_s_mut}, rest={rs_s_rest}",
    })

    # 3. LOC art-106: reserva progresiva comunitario <= 34 %, público <= 10 %, pub+priv >= 66 %, suma == 100 %
    u_loc106 = leer_unidad("ley-organica-de-comunicacion", "art-106")
    pcts_loc = [int(x) for x in re.findall(r"(\d+)\s*%", u_loc106["texto"])]
    check_req(pcts_loc == [34, 66, 10], f"LOC art-106 porcentajes inesperados: {pcts_loc}")
    r_loc_prog = verificar_sistema_loc_106_z3(34, 10, 66, 100, com_fijo=20)
    r_loc_techo = verificar_sistema_loc_106_z3(34, 10, 66, 100, com_fijo=34)
    r_loc_mut_com = verificar_sistema_loc_106_z3(34, 10, 66, 100, com_fijo=35)
    r_loc_mut_pub = verificar_sistema_loc_106_z3(34, 10, 66, 100, pub_fijo=11)
    r_loc_mut_incons = verificar_sistema_loc_106_z3(33, 10, 68, 100)  # com<=33 y pub+priv>=68 -> SAT; 30+71? mutamos suma imposible:
    r_loc_mut_impos = verificar_sistema_loc_106_z3(34, 10, 101, 100)
    r_loc_rest = verificar_sistema_loc_106_z3(34, 10, 66, 100, com_fijo=20)
    check_req(
        r_loc_prog == "SAT" and r_loc_techo == "SAT"
        and r_loc_mut_com == "UNSAT" and r_loc_mut_pub == "UNSAT"
        and r_loc_mut_incons == "SAT" and r_loc_mut_impos == "UNSAT" and r_loc_rest == "SAT",
        "LOC art-106 ciclo mutación/restauración falló",
    )
    escalas.append({
        "id": "ESCALA_A6_03",
        "norma": "ley-organica-de-comunicacion",
        "articulo_id": "art-106",
        "descripcion": "Reparto progresivo del espectro: comunitario <= 34 %, público <= 10 %, pub+priv >= 66 %, cierre 100 %",
        "z3_factible_progresivo_com20": r_loc_prog,
        "z3_factible_techo_com34": r_loc_techo,
        "mutacion_com35_rechazada": r_loc_mut_com,
        "mutacion_pub11_rechazada": r_loc_mut_pub,
        "mutacion_sistema_inconsistente": r_loc_mut_impos,
        "restauracion_factible": r_loc_rest,
    })

    # 4. Ley de Desarrollo de Puerto Bolívar art-1 y art-2: muta y restaura los 3 repartos
    u_pb1 = leer_unidad("ley-de-desarrollo-de-puerto-bolivar", "art-1")
    u_pb2 = leer_unidad("ley-de-desarrollo-de-puerto-bolivar", "art-2")
    pct_pb1 = [int(x) for x in re.findall(r"(\d+)\s*%", u_pb1["texto"])]
    pct_pb2 = [int(x) for x in re.findall(r"(\d+)\s*%", u_pb2["texto"])]
    check_req(pct_pb1 == [70, 50, 50], f"Puerto Bolívar art-1 inesperado: {pct_pb1}")
    check_req(pct_pb2 == [70, 10, 10, 10, 90, 10, 10], f"Puerto Bolívar art-2 inesperado: {pct_pb2}")
    r_pb1 = verificar_reparto_100_z3((pct_pb1[1], pct_pb1[2]), "pb_art1")
    r_pb1_mut = verificar_reparto_100_z3((55, 50), "pb_art1_mut")
    r_pb1_rest = verificar_reparto_100_z3((pct_pb1[1], pct_pb1[2]), "pb_art1_rest")
    r_pb2a = verificar_reparto_100_z3(tuple(pct_pb2[0:4]), "pb_art2a")
    r_pb2a_mut = verificar_reparto_100_z3((70, 10, 10, 15), "pb_art2a_mut")
    r_pb2a_rest = verificar_reparto_100_z3(tuple(pct_pb2[0:4]), "pb_art2a_rest")
    r_pb2b = verificar_reparto_100_z3((pct_pb2[4], pct_pb2[6]), "pb_art2b")
    r_pb2b_mut = verificar_reparto_100_z3((90, 5), "pb_art2b_mut")
    r_pb2b_rest = verificar_reparto_100_z3((pct_pb2[4], pct_pb2[6]), "pb_art2b_rest")
    check_req(
        r_pb1 == "UNSAT" and r_pb1_mut == "SAT" and r_pb1_rest == "UNSAT"
        and r_pb2a == "UNSAT" and r_pb2a_mut == "SAT" and r_pb2a_rest == "UNSAT"
        and r_pb2b == "UNSAT" and r_pb2b_mut == "SAT" and r_pb2b_rest == "UNSAT",
        "Puerto Bolívar ciclo mutación/restauración falló",
    )
    escalas.append({
        "id": "ESCALA_A6_04",
        "norma": "ley-de-desarrollo-de-puerto-bolivar",
        "articulo_id": "art-1 / art-2",
        "descripcion": "Repartos Puerto Bolívar: 50/50 (art. 1), GAD El Oro 70+10+10+10=100 % y GAD Machala 90+10=100 % (art. 2)",
        "z3_art1": f"orig={r_pb1}, mut={r_pb1_mut}, rest={r_pb1_rest}",
        "z3_art2_el_oro": f"orig={r_pb2a}, mut={r_pb2a_mut}, rest={r_pb2a_rest}",
        "z3_art2_machala": f"orig={r_pb2b}, mut={r_pb2b_mut}, rest={r_pb2b_rest}",
    })

    # 5. Ley Orgánica de Salud Mental arts. 70, 72, 74: verifica, muta y restaura MULTAS y SUSPENSIONES
    u_sm70 = leer_unidad("ley-organica-de-salud-mental", "art-70")
    u_sm72 = leer_unidad("ley-organica-de-salud-mental", "art-72")
    u_sm74 = leer_unidad("ley-organica-de-salud-mental", "art-74")
    check_req("cinco a diez" in u_sm70["texto"] and "hasta treinta días" in u_sm70["texto"], "SM art-70 ausente")
    check_req("diez a veinte" in u_sm72["texto"] and "treinta y uno hasta noventa días" in u_sm72["texto"], "SM art-72 ausente")
    check_req("veinte a cuarenta" in u_sm74["texto"] and "noventa y uno hasta ciento ochenta días" in u_sm74["texto"], "SM art-74 ausente")
    tr_sm_multas = ((5, 10), (10, 20), (20, 40))
    tr_sm_susp = ((1, 30), (31, 90), (91, 180))
    mh_sm, mm_sm = verificar_cobertura_monotona_debil_z3(tr_sm_multas, 5, 40, "salud_mental_multas")
    mh_sm_mut, _ = verificar_cobertura_monotona_debil_z3(((5, 9), (11, 20), (20, 40)), 5, 40, "salud_mental_multas_mut")
    mh_sm_rest, mm_sm_rest = verificar_cobertura_monotona_debil_z3(tr_sm_multas, 5, 40, "salud_mental_multas_rest")
    sh_sm, ss_sm = verificar_particion_entera_z3(tr_sm_susp, 1, 180, "salud_mental_susp")
    sh_sm_mut, _ = verificar_particion_entera_z3(((1, 30), (32, 90), (91, 180)), 1, 180, "salud_mental_susp_mut")
    sh_sm_rest, ss_sm_rest = verificar_particion_entera_z3(tr_sm_susp, 1, 180, "salud_mental_susp_rest")
    check_req(
        mh_sm == "UNSAT" and mm_sm == "UNSAT" and mh_sm_mut == "SAT" and mh_sm_rest == "UNSAT" and mm_sm_rest == "UNSAT"
        and sh_sm == "UNSAT" and ss_sm == "UNSAT" and sh_sm_mut == "SAT" and sh_sm_rest == "UNSAT" and ss_sm_rest == "UNSAT",
        "Salud Mental ciclo mutación/restauración falló",
    )
    escalas.append({
        "id": "ESCALA_A6_05",
        "norma": "ley-organica-de-salud-mental",
        "articulo_id": "art-70 / art-72 / art-74",
        "descripcion": "Salud Mental: multas no decrecientes [5,10],[10,20],[20,40] SBU y suspensiones partición exacta [1,30],[31,90],[91,180] d",
        "z3_multas": f"hueco={mh_sm}, viol_mon={mm_sm}, mut_hueco={mh_sm_mut}, rest={mh_sm_rest}",
        "z3_suspensiones": f"hueco={sh_sm}, solape={ss_sm}, mut_hueco={sh_sm_mut}, rest={sh_sm_rest}",
    })

    # 6. Sanidad Agropecuaria arts. 76–78 + Servicios Postales arts. 45–47: muta y restaura AMBAS
    u_sa76 = leer_unidad("ley-organica-de-sanidad-agropecuaria", "art-76")
    u_sa77 = leer_unidad("ley-organica-de-sanidad-agropecuaria", "art-77")
    u_sa78 = leer_unidad("ley-organica-de-sanidad-agropecuaria", "art-78")
    u_sp45 = leer_unidad("ley-general-de-los-servicios-postales", "art-45")
    u_sp46 = leer_unidad("ley-general-de-los-servicios-postales", "art-46")
    u_sp47 = leer_unidad("ley-general-de-los-servicios-postales", "art-47")
    check_req("uno a dos salarios básicos" in u_sa76["texto"], "SA art-76 ausente")
    check_req("tres a cuatro salarios básicos" in u_sa77["texto"], "SA art-77 ausente")
    check_req("cinco a seis salarios básicos" in u_sa78["texto"], "SA art-78 ausente")
    check_req("uno a tres salarios básicos" in u_sp45["texto"], "SP art-45 ausente")
    check_req("cuatro a seis salarios básicos" in u_sp46["texto"], "SP art-46 ausente")
    check_req("siete a nueve salarios básicos" in u_sp47["texto"], "SP art-47 ausente")
    tr_sa = ((1, 2), (3, 4), (5, 6))
    tr_sp = ((1, 3), (4, 6), (7, 9))
    rh_sa, rs_sa = verificar_particion_entera_z3(tr_sa, 1, 6, "sanidad_agro")
    rh_sa_mut, _ = verificar_particion_entera_z3(((1, 2), (4, 4), (5, 6)), 1, 6, "sanidad_agro_mut")
    rh_sa_rest, rs_sa_rest = verificar_particion_entera_z3(tr_sa, 1, 6, "sanidad_agro_rest")
    rh_sp, rs_sp = verificar_particion_entera_z3(tr_sp, 1, 9, "servicios_postales")
    _, rs_sp_mut = verificar_particion_entera_z3(((1, 4), (4, 6), (7, 9)), 1, 9, "sp_mut")
    rh_sp_rest, rs_sp_rest = verificar_particion_entera_z3(tr_sp, 1, 9, "servicios_postales_rest")
    check_req(
        rh_sa == "UNSAT" and rs_sa == "UNSAT" and rh_sa_mut == "SAT" and rh_sa_rest == "UNSAT" and rs_sa_rest == "UNSAT"
        and rh_sp == "UNSAT" and rs_sp == "UNSAT" and rs_sp_mut == "SAT" and rh_sp_rest == "UNSAT" and rs_sp_rest == "UNSAT",
        "Sanidad/Postales ciclo mutación/restauración falló",
    )
    escalas.append({
        "id": "ESCALA_A6_06",
        "norma": "ley-organica-de-sanidad-agropecuaria / ley-general-de-los-servicios-postales",
        "articulo_id": "arts. 76–78 / arts. 45–47",
        "descripcion": "Particiones pecuniarias limpias: Sanidad Agropecuaria [1,2]∪[3,4]∪[5,6] y Servicios Postales [1,3]∪[4,6]∪[7,9] SBU",
        "z3_sanidad": f"hueco={rh_sa}, solape={rs_sa}, mut_hueco={rh_sa_mut}, rest={rh_sa_rest}",
        "z3_postales": f"hueco={rh_sp}, solape={rs_sp}, mut_solape={rs_sp_mut}, rest={rs_sp_rest}",
    })

    return escalas


def verificar_descartes_z3() -> dict[str, dict]:
    """Ejecuta comprobaciones Z3 simbólicas y rigurosas para todos los descartes Z3 (P1-09)."""
    out: dict[str, dict] = {}

    # D-01: LOSPEE art. 66 (2..40 SBU) vs art. 68 (consumidor hasta 2 SBU / reincidencia hasta 4 SBU)
    s1 = z3.Solver()
    m = z3.Int("multa_sbu")
    s1.add(m >= 2, m <= 40, m > 0, m <= 2)
    r1 = check_z3(s1, "descarte_lospee_66_68")
    check_req(r1 == "SAT" and s1.model()[m].as_long() == 2, "LOSPEE 66 vs 68 debe ser SAT en m=2")
    s1_uniq = z3.Solver()
    m2 = z3.Int("multa_sbu_2")
    s1_uniq.add(m2 >= 2, m2 <= 40, m2 > 0, m2 <= 2, m2 != 2)
    check_req(check_z3(s1_uniq, "descarte_lospee_unico_2") == "UNSAT", "Intersección LOSPEE debe ser exactamente {2}")
    out["DESCARTE_A6_01"] = {
        "veredicto": r1,
        "interseccion_conjuntiva_sbu": [2],
        "nota_especialidad": "Bajo lectura conjuntiva art. 66∧68 el rango colapsa a {2 SBU} (reincidencia [2,4] SBU); bajo especialidad de art. 68 el techo es <= 2 SBU sin piso de 1 SBU inventado.",
    }

    # D-02: LOES arts. 60 (modulado, excluye rector/vicerrectores) y 62 (total personal académico)
    s2 = z3.Solver()
    doc, aut_excl, est, serv = z3.Ints("docentes autoridades_excluidas estudiantes servidores")
    s2.add(doc > aut_excl, aut_excl > 0)
    base_est = doc - aut_excl
    s2.add(100 * est >= 25 * base_est, 100 * est <= 50 * base_est)
    s2.add(100 * serv >= 1 * doc, 100 * serv <= 5 * doc)
    # Verificar expresamente el caso testigo (doc=100, aut_excl=4, est=24, serv=3)
    s2.add(doc == 100, aut_excl == 4, est == 24, serv == 3)
    r2 = check_z3(s2, "descarte_loes_cogobierno")
    check_req(r2 == "SAT", "LOES cogobierno con dos denominadores debe ser SAT")
    out["DESCARTE_A6_02"] = {
        "veredicto": r2,
        "testigo": {"docentes_art62": 100, "autoridades_excluidas_art60": 4, "denominador_est_art60": 96, "estudiantes": 24, "servidores": 3},
    }

    # D-03: Ley de Minería arts. 138-innum-1 y 133-innum-3 — TODAS las 6 fronteras de producción
    fronteras_mineria = [
        ("metalicos_subterranea", ((1, 300), (301, 1000)), 1, 1000),
        ("metalicos_cielo_abierto", ((1, 1000), (1001, 2000)), 1, 2000),
        ("metalicos_aluvial", ((1, 1500), (1501, 3000)), 1, 3000),
        ("no_metalicos", ((1, 1000), (1001, 3000)), 1, 3000),
        ("construccion_terrazas_aluviales", ((1, 800), (801, 2000)), 1, 2000),
        ("construccion_roca_dura_cantera", ((1, 500), (501, 1000)), 1, 1000),
    ]
    res_min: dict[str, str] = {}
    for nombre, trs, dmin, dmax in fronteras_mineria:
        rh_m, rs_m = verificar_particion_entera_z3(trs, dmin, dmax, f"descarte_mineria_{nombre}")
        check_req(rh_m == "UNSAT" and rs_m == "UNSAT", f"Minería {nombre} falló")
        res_min[nombre] = f"hueco={rh_m}, solape={rs_m}"
    out["DESCARTE_A6_03"] = {"veredicto": "UNSAT_6_FRONTERAS_LIMPIAS", "fronteras": res_min}

    # D-04: LOC art. 97 — dos bases explícitas (horario apto para todo público y programación total sin publicidad/televenta)
    s4 = z3.Solver()
    m_total, m_apto, m_nac, m_indep = z3.Ints("min_total_sin_publi min_apto_todo_publico min_nacional min_independiente")
    s4.add(m_total >= m_apto, m_apto > 0, m_nac >= 0, m_indep >= 0)
    s4.add(100 * m_nac >= 60 * m_apto)
    s4.add(100 * m_indep >= 10 * m_total)
    s4.add(m_indep <= m_nac, m_nac <= m_total)
    s4.add(m_total == 1200, m_apto == 900)
    r4 = check_z3(s4, "descarte_loc_art97")
    check_req(r4 == "SAT", "LOC art. 97 con bases separadas debe ser SAT")
    m4 = s4.model()
    out["DESCARTE_A6_04"] = {
        "veredicto": r4,
        "testigo": {
            "min_total_sin_publi": m4[m_total].as_long(),
            "min_apto_todo_publico": m4[m_apto].as_long(),
            "min_nacional": m4[m_nac].as_long(),
            "min_independiente": m4[m_indep].as_long(),
        },
    }

    # D-05: Ley Transformación Digital arts. 20-S, 20-T, 20-U — monotonía débil (extremos compartidos) en AMBAS escalas (SBU y %)
    tr_td_sbu = ((1, 10), (10, 20), (20, 40))
    tr_td_pct = ((1, 7), (7, 10), (10, 15))  # décimas de % (0,1–0,7 %, 0,7–1,0 %, 1,0–1,5 %)
    h_sbu, mon_sbu = verificar_cobertura_monotona_debil_z3(tr_td_sbu, 1, 40, "descarte_td_sbu")
    h_pct, mon_pct = verificar_cobertura_monotona_debil_z3(tr_td_pct, 1, 15, "descarte_td_pct")
    check_req(h_sbu == "UNSAT" and mon_sbu == "UNSAT" and h_pct == "UNSAT" and mon_pct == "UNSAT",
              "Transformación Digital monotonía débil falló")
    out["DESCARTE_A6_05"] = {
        "veredicto": "UNSAT_SIN_INVERSION_NI_HUECO",
        "publico_sbu": f"hueco={h_sbu}, viol_mon={mon_sbu}",
        "privado_decimas_pct": f"hueco={h_pct}, viol_mon={mon_pct}",
    }

    # D-06: Navegación art. 129 — variable simbólica `m` en Z3 probando UNSAT fuera de [10, 100] SBU
    u_nav129 = leer_unidad(
        "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos",
        "art-129",
    )
    nav_multas = [int(x) for x in re.findall(r"sanci[oó]n\s+de\s+(\d+)\s+SBU", u_nav129["texto"])]
    check_req(nav_multas == [10, 15, 20, 25, 100], f"Navegación art-129 inesperado: {nav_multas}")
    s6 = z3.Solver()
    mv = z3.Int("multa_tasada_sbu")
    s6.add(z3.Or([mv == v for v in nav_multas]))
    s6.add(z3.Or(mv < 10, mv > 100))
    r6 = check_z3(s6, "descarte_navegacion_art129")
    check_req(r6 == "UNSAT", "Navegación art. 129 debe ser UNSAT fuera de [10, 100]")
    out["DESCARTE_A6_06"] = {"veredicto": r6, "multas_sbu": nav_multas}

    return out


def construir_resultado() -> dict:
    normas_bytes = CORPUS_NORMAS.read_bytes()
    huella_corpus = hashlib.sha256(normas_bytes).hexdigest()[:12]
    areas_data = json.loads(AREAS_JSON.read_text(encoding="utf-8"))
    a6 = next(a for a in areas_data["areas"] if a["id"] == "A6_sectorial_economico_social")
    check_req(a6["total_normas"] == 95 and a6["total_unidades"] == 6004, "Metadatos A6 inesperados")

    h_arts = hashlib.sha256()
    normas_all = [json.loads(l)["slug"] for l in normas_bytes.decode("utf-8").splitlines() if l.strip()]
    for s in normas_all:
        h_arts.update(s.encode("utf-8"))
        h_arts.update(b"\n")
        h_arts.update((CORPUS_ART_DIR / f"{s}.jsonl").read_bytes())
    huella_arts = h_arts.hexdigest()[:12]

    no_dup = verificar_no_duplicacion_94_previos()

    # --- EA15: LOEI art-211 lit. d vs catálogo directo art-212 (parseo literal dinámico) ---
    u_loei211 = leer_unidad("ley-organica-de-educacion-intercultural", "art-211")
    u_loei212 = leer_unidad("ley-organica-de-educacion-intercultural", "art-212")
    citas_ea15 = [
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-211", "vigente",
            "d. Deteriorar o destruir en forma voluntaria las instalaciones institucionales y los bienes públicos y privados;",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-212", "vigente",
            "a. Serán sancionados con amonestación escrita de la autoridad competente, la falta contenida en la letra b) del Art. 211 de esta Ley;",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-212", "vigente",
            "b. Serán sancionados con la suspensión temporal de asistencia a 1 institución educativa, las faltas contenidas en las letras e) y f) del Art. 211 de esta Ley",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-212", "vigente",
            "c. Serán sancionados con la separación definitiva de la institución educativa, las faltas contenidas en las letras a), c) y g) del Art. 211 de esta Ley",
        ),
    ]
    r15_orig, m15, p15 = modelo_z3_ea15_desde_textos(u_loei211["texto"], u_loei212["texto"])
    texto_212_mut = u_loei212["texto"].replace("letras e) y f)", "letras d), e) y f)")
    r15_mut, _, _ = modelo_z3_ea15_desde_textos(u_loei211["texto"], texto_212_mut)
    r15_contra, m15_c, _ = modelo_z3_ea15_desde_textos(u_loei211["texto"], u_loei212["texto"])
    check_req(r15_orig == "SAT" and m15 is not None and m15["falta_literal"] == "d", "EA15 modelo original falló")
    check_req(r15_mut == "UNSAT", "EA15 mutación semántica de texto art-212 falló")
    check_req(r15_contra == "SAT" and m15_c == m15, "EA15 contramutación falló")

    # --- EA16: LOEI art-210.a remisión desfasada a art. 209 + solapamiento textual art-207.c vs art-209.b ---
    citas_ea16 = [
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-207", "vigente",
            "c. Retener bajo cualquier consideración los documentos académicos de los estudiantes;",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-209", "vigente",
            "b. Retener, destruir o desaparecer deliberadamente documentos oficiales de la institución educativa o documentos académicos de los estudiantes;",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-210", "vigente",
            "a. Multa equivalente al diez por ciento de su remuneración, para las catalogadas como leves, cuya imposición estará a cargo del Rector o Director de la institución educativa, a quienes incurran en las infracciones contempladas en el artículo precedente, no especificadas en los incisos siguientes.",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-210", "vigente",
            "En caso de reincidencia, el infractor será sancionado con suspensión sin sueldo por treinta días.",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-210", "vigente",
            "c. Destitución a quienes incurran en las infracciones catalogadas como muy graves, así como a las relacionadas con actos o delitos de violencia sexual previstos en el artículo precedente",
        ),
        verificar_cita(
            "ley-organica-de-educacion-intercultural", "art-213", "vigente",
            "En caso de infracciones muy graves de acuerdo al artículo 209 de esta Ley, con una multa entre veintiuno a cincuenta remuneraciones básicas unificadas",
        ),
    ]
    r16_sol, r16_rem, m16 = modelo_z3_ea16_loei_solapamiento_y_remision(True, 209)
    r16_sol_mut, r16_rem_mut, _ = modelo_z3_ea16_loei_solapamiento_y_remision(False, 207)
    r16_sol_c, r16_rem_c, _ = modelo_z3_ea16_loei_solapamiento_y_remision(True, 209)
    check_req(r16_sol == "SAT" and r16_rem == "UNSAT", "EA16 modelo original falló")
    check_req(r16_sol_mut == "UNSAT" and r16_rem_mut == "SAT", "EA16 mutación falló")
    check_req(r16_sol_c == "SAT" and r16_rem_c == "UNSAT", "EA16 contramutación falló")

    # --- EA17 (renumerado tras retiro de Infraestructura Vial a DESCARTE_A6_20): Ley de la Leche art. 46 ---
    u_leche46 = leer_unidad("ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-46")
    citas_ea17 = [
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-43", "vigente",
            "En caso de concurrencia de faltas se sancionará con la falta mas grave.",
        ),
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-45", "vigente",
            "Será sancionado con multa del 20% de un salario básico del trabajador en general",
        ),
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-46", "vigente",
            "Serán consideradas faltas graves las siguientes:",
        ),
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-46", "vigente",
            "3. Incurrirán en infracción leve las personas naturales que no verifiquen el registro del hato ganadero productor de leche",
        ),
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-46", "vigente",
            "Será sancionado con multa de tres salarios básicos del trabajador en general.",
        ),
        verificar_cita(
            "ley-organica-para-fomentar-la-produccion-comercializacion-indust", "art-47", "vigente",
            "Será sancionado con multa de cinco salarios básicos del trabajador en general, decomiso o destrucción de dichos alimentos",
        ),
    ]
    r17_cls, r17_obs, m17, p17 = modelo_z3_ea17_desde_texto(u_leche46["texto"])
    texto_46_mut = u_leche46["texto"].replace("3. Incurrirán en infracción leve", "3. Incurrirán en infracción grave")
    r17_cls_mut, r17_obs_mut, _, _ = modelo_z3_ea17_desde_texto(texto_46_mut)
    r17_cls_c, r17_obs_c, _, _ = modelo_z3_ea17_desde_texto(u_leche46["texto"])
    check_req(r17_cls == "UNSAT" and r17_obs == "SAT", "EA17 modelo original falló")
    check_req(r17_cls_mut == "SAT" and r17_obs_mut == "UNSAT", "EA17 mutación semántica de texto art-46 falló")
    check_req(r17_cls_c == "UNSAT" and r17_obs_c == "SAT", "EA17 contramutación falló")

    anomalias = [
        {
            "id": "EA15",
            "categoria": "hueco_correspondencia_sancionatoria",
            "severidad": "alta",
            "normas": ["ley-organica-de-educacion-intercultural"],
            "articulos": [
                "ley-organica-de-educacion-intercultural:art-211",
                "ley-organica-de-educacion-intercultural:art-212",
            ],
            "titulo": "Hueco de correspondencia directa en LOEI art. 212: la falta estudiantil art. 211 lit. d no recibe sanción en el catálogo sancionatorio del art. 212",
            "resumen": (
                "El art. 211 LOEI enumera 7 faltas estudiantiles (literales a–g) cognoscibles por la Junta "
                "Distrital en conflictos no resueltos por MASC o vinculados con violencia/acoso escolar, "
                "incluyendo lit. d) «Deteriorar o destruir en forma voluntaria las instalaciones institucionales "
                "y los bienes públicos y privados». El catálogo directo del art. 212 asigna sanción únicamente "
                "a {b} (amonestación escrita), {e, f} (suspensión temporal + reincidencia de amonestación) y "
                "{a, c, g} (separación definitiva + reincidencia de suspensión), omitiendo por completo el "
                "literal d) ({a,b,c,d,e,f,g} \\ {a,b,c,e,f,g} = {d}) en la correspondencia directa del art. 212."
            ),
            "parseo_literal": p15,
            "veredicto_z3": r15_orig,
            "testigo_z3": m15,
            "citas": citas_ea15,
        },
        {
            "id": "EA16",
            "categoria": "remision_relativa_rota_y_solapamiento_tipificador",
            "severidad": "alta",
            "normas": ["ley-organica-de-educacion-intercultural"],
            "articulos": [
                "ley-organica-de-educacion-intercultural:art-207",
                "ley-organica-de-educacion-intercultural:art-209",
                "ley-organica-de-educacion-intercultural:art-210",
                "ley-organica-de-educacion-intercultural:art-213",
            ],
            "titulo": "Remisión relativa desfasada en LOEI art. 210.a hacia art. 209 (muy graves) y solapamiento textual en retención deliberada de documentos académicos (art. 207.c vs. art. 209.b)",
            "resumen": (
                "Componente indiscutible: art. 210 lit. a (previo sumario administrativo en establecimientos "
                "públicos, municipales y fiscomisionales de promotor público) remite literalmente para faltas "
                "«catalogadas como leves» a «las infracciones contempladas en el artículo precedente» (= art. 209, "
                "muy graves, confirmado por art. 210.c), dejando vacía (UNSAT) la intersección literal para las "
                "faltas estrictamente leves del art. 207. Componente de solapamiento textual (recalificado "
                "reconociendo que *lex specialis* permite armonización interpretativa frente a Const. art. 76.5): "
                "retener deliberadamente documentos académicos de estudiantes satisface literalmente art. 207.c "
                "(«bajo cualquier consideración», leve: multa 10 % o reincidencia 30 días de suspensión sin sueldo; "
                "no listada en art. 213) y art. 209.b («deliberadamente», muy grave: destitución; 21–50 RBU "
                "solidaria en art. 213)."
            ),
            "veredicto_z3": {
                "alcanzabilidad_literal_210a_en_207": r16_rem,
                "solapamiento_textual_literal_207c_209b": r16_sol,
            },
            "testigo_z3": m16,
            "citas": citas_ea16,
        },
        {
            "id": "EA17",
            "categoria": "contradiccion_clasificacion_interna",
            "severidad": "alta",
            "normas": ["ley-organica-para-fomentar-la-produccion-comercializacion-indust"],
            "articulos": [
                "ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-43",
                "ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-45",
                "ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46",
                "ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47",
            ],
            "titulo": "Contradicción normativa interna de clasificación en Ley de la Leche: art. 46 encabeza 'faltas graves' pero su numeral 3 tipifica expresamente 'infracción leve' (3 SBU)",
            "resumen": (
                "Anomalía textual indiscutible: el art. 46 encabeza «Serán consideradas faltas graves las "
                "siguientes:», pero su propio numeral 3 dispone literalmente «Incurrirán en infracción leve...» "
                "con multa de 3 SBU, asignando a la misma conducta dos categorías excluyentes (grave ∧ leve -> UNSAT). "
                "Observación cuantitativa derivada (sin afirmar que el art. 43 exija monotonía monetaria estricta "
                "por clase): bajo lectura literal de num. 3 como leve, su multa (3 SBU) excede 15x el techo leve del "
                "art. 45 (0,20 SBU) y supera la falta grave art. 46.1 (2 SBU), produciendo que en concurrencia "
                "(art. 43) la falta grave (2 SBU) sea menos gravosa económicamente que la calificada como leve (3 SBU)."
            ),
            "parseo_literal": p17,
            "veredicto_z3": {
                "consistencia_clasificacion_46_3": r17_cls,
                "observacion_cuantitativa_art43_46_1_vs_46_3": r17_obs,
            },
            "testigo_z3": m17,
            "citas": citas_ea17,
        },
    ]

    mutaciones_z3 = [
        {
            "id": "EA15",
            "original": r15_orig,
            "mutacion_correctiva": r15_mut,
            "contramutacion_restaurada": r15_contra,
            "descripcion": "Mutar el texto fuente de LOEI art. 212 añadiendo literal d) en inciso b) voltea el parser + Z3 de SAT a UNSAT; restaurar el texto oficial devuelve SAT (testigo único d).",
        },
        {
            "id": "EA16",
            "original": {"remision_210a": r16_rem, "solapamiento_textual": r16_sol},
            "mutacion_correctiva": {"remision_210a": r16_rem_mut, "solapamiento_textual": r16_sol_mut},
            "contramutacion_restaurada": {"remision_210a": r16_rem_c, "solapamiento_textual": r16_sol_c},
            "descripcion": "Corregir destino de art. 210.a a art. 207 y aplicar lectura lex specialis en art. 207.c voltea ambos veredictos (UNSAT/SAT -> SAT/UNSAT); revertir restaura UNSAT/SAT.",
        },
        {
            "id": "EA17",
            "original": {"clasificacion": r17_cls, "observacion_cuantitativa": r17_obs},
            "mutacion_correctiva": {"clasificacion": r17_cls_mut, "observacion_cuantitativa": r17_obs_mut},
            "contramutacion_restaurada": {"clasificacion": r17_cls_c, "observacion_cuantitativa": r17_obs_c},
            "descripcion": "Mutar el texto fuente de art. 46 num. 3 de «infracción leve» a «infracción grave» voltea el parser + Z3 de UNSAT/SAT a SAT/UNSAT; restaurar el texto oficial devuelve UNSAT/SAT.",
        },
    ]

    escalas_limpias = verificar_escalas_limpias_a6()
    descartes_z3 = verificar_descartes_z3()

    candidatos_descartados = [
        {
            "id": "DESCARTE_A6_01",
            "norma": "ley-organica-del-servicio-publico-de-energia-electrica",
            "articulos": ["art-66", "art-68"],
            "metodo": "z3_sat",
            "motivo": "Art. 66 fija rango general [2, 40] SBU y art. 68 fija «hasta 2 SBU» para consumidor final no reincidente (hasta 4 SBU en reincidencia): bajo lectura conjuntiva art. 66∧68 la intersección es {2 SBU} (SAT en Z3); bajo especialidad de art. 68 rige el techo <= 2 SBU sin piso inventado.",
            "evidencia_z3": descartes_z3["DESCARTE_A6_01"],
        },
        {
            "id": "DESCARTE_A6_02",
            "norma": "ley-organica-de-educacion-superior",
            "articulos": ["art-60", "art-62"],
            "metodo": "z3_sat",
            "motivo": "Los porcentajes de cogobierno se calculan sobre denominadores diferenciados y no como partición de 100 %: art. 60 (modulado) fija 25–50 % excluyendo rector y vicerrectores del padrón académico; art. 62 fija 1–5 % sobre el total del personal académico con voto (SAT en Z3, ej. 100 académicos, 4 autoridades excluidas, 24 estudiantes = 25 % de 96, 3 servidores = 3 % de 100).",
            "evidencia_z3": descartes_z3["DESCARTE_A6_02"],
        },
        {
            "id": "DESCARTE_A6_03",
            "norma": "ley-de-mineria",
            "articulos": ["art-133-innum-3", "art-134-innum-1", "art-138-innum-1"],
            "metodo": "z3_particion_entera_unsat",
            "motivo": "Las 6 subcategorías de producción entre pequeña y mediana minería (300/301, 1000/1001 cielo abierto, 1500/1501 aluvial, 1000/1001 no metálicos, 800/801 terrazas, 500/501 cantera) son particiones enteras contiguas sin huecos ni solapes (UNSAT en Z3); minería artesanal es régimen habilitante diferenciado.",
            "evidencia_z3": descartes_z3["DESCARTE_A6_03"],
        },
        {
            "id": "DESCARTE_A6_04",
            "norma": "ley-organica-de-comunicacion",
            "articulos": ["art-97"],
            "metodo": "z3_sat",
            "motivo": "El 60 % de producción nacional se mide sobre el horario apto para todo público y el 10 % independiente (incluido dentro de la producción nacional) sobre la programación total diaria excluyendo publicidad/televenta: sistema de bases diferenciadas factible (SAT en Z3).",
            "evidencia_z3": descartes_z3["DESCARTE_A6_04"],
        },
        {
            "id": "DESCARTE_A6_05",
            "norma": "ley-organica-para-la-transformacion-digital-y-audiovisual",
            "articulos": ["art-20-s", "art-20-t", "art-20-u"],
            "metodo": "z3_monotonia_debil_unsat",
            "motivo": "Ambas escalas (1–10, 10–20, 20–40 SBU en sector público; 0,1–0,7 %, 0,7–1,0 %, 1,0–1,5 % volumen de negocio en privado/EP) son no decrecientes (monotonía débil con extremos compartidos 10/20 SBU y 0,7 %/1,0 %), sin huecos ni inversiones (UNSAT en Z3).",
            "evidencia_z3": descartes_z3["DESCARTE_A6_05"],
        },
        {
            "id": "DESCARTE_A6_06",
            "norma": "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos",
            "articulos": ["art-129", "art-131"],
            "metodo": "z3_inclusion_rango_unsat",
            "motivo": "Las 5 multas tasadas de tercera clase (10, 15, 20, 25, 100 SBU) caen todas dentro del rango [10, 100] SBU (UNSAT en Z3 para existencia fuera de rango) y art. 131 consagra absorción expresa por la más grave.",
            "evidencia_z3": descartes_z3["DESCARTE_A6_06"],
        },
        {
            "id": "DESCARTE_A6_07",
            "norma": "ley-organica-de-telecomunicaciones",
            "articulos": ["art-118", "art-119"],
            "metodo": "sujetos_disjuntos",
            "motivo": "Incumplir disposiciones de compartición de infraestructura en art. 118 lit. b num. 27 (2.ª clase) aplica a poseedores de títulos habilitantes, mientras art. 119 lit. a num. 2 (3.ª clase) aplica a no poseedores.",
        },
        {
            "id": "DESCARTE_A6_08",
            "norma": "ley-organica-de-aviacion-civil",
            "articulos": ["art-161", "art-162", "art-164", "art-165", "art-167", "art-170"],
            "metodo": "sujetos_disjuntos",
            "motivo": "Conductas análogas (búsqueda y salvamento, registros, inspección) tipifican sujetos distintos: explotadores (arts. 161–163), comandante (164–166), tripulación (167–169) y personal técnico de tierra (170–172).",
        },
        {
            "id": "DESCARTE_A6_09",
            "norma": "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca",
            "articulos": ["art-207", "art-215"],
            "metodo": "ambitos_distintos",
            "motivo": "Art. 207 (1–100 RBU) rige sanciones acuícolas y art. 215 (1–1500 SBU) rige sanciones pesqueras; ámbitos sectoriales separados.",
        },
        {
            "id": "DESCARTE_A6_10",
            "norma": "ley-organica-de-salud",
            "articulos": ["art-241", "art-243", "art-246", "art-249"],
            "metodo": "subunidades_disjuntas",
            "motivo": "Las citas repetidas a art. 74 (inc. 1 vs. inc. 2) y art. 202 (literales a, b, c, d) recaen sobre subunidades distintas; las remisiones a derogados ya están certificadas en DD24–DD30.",
        },
        {
            "id": "DESCARTE_A6_11",
            "norma": "ley-general-de-los-servicios-postales",
            "articulos": ["art-42", "art-43", "art-47", "art-48"],
            "metodo": "consecuencias_distintas",
            "motivo": "Art. 43 (1 año desde cometimiento) agrava la multa pecuniaria al máximo de la clase, mientras art. 47 (mismo año calendario) cancela el título habilitante por reincidencia muy grave: consecuencias jurídicas distintas.",
        },
        {
            "id": "DESCARTE_A6_12",
            "norma": "codigo-organico-del-ambiente",
            "articulos": ["art-323", "art-324", "art-325", "art-326", "art-327", "art-328"],
            "metodo": "ya_certificado_historico",
            "motivo": "La ambigüedad de fronteras 1, 5 y 10 FB del art. 323 ya fue certificada en Bloque 1 como ET06 (se integra en motor A6 con abstención, sin duplicar hallazgo); atenuantes/agravantes ±50 % y pronto pago -10 % son consistentes.",
        },
        {
            "id": "DESCARTE_A6_13",
            "norma": "ley-organica-para-la-regulacion-y-control-del-tabaco",
            "articulos": ["art-32", "art-33", "art-34", "art-35", "art-36", "disposicion-transitoria-tercera"],
            "metodo": "ya_certificado_historico",
            "motivo": "Arts. 32–36 diferencian regímenes por sujeto/conducta con escalamiento de multa a clausura temporal (1–8 d / 15 d) y exención expresa de clausura para instituciones de salud, educativas y sector público (sin contradicción lógica); la discrepancia letras/cifras de DT Tercera ya está certificada como D02.",
        },
        {
            "id": "DESCARTE_A6_14",
            "norma": "ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen",
            "articulos": ["art-26"],
            "metodo": "ya_certificado_historico",
            "motivo": "La autorreferencia circular en art. 26 («literal b) del artículo 26») ya fue certificada en Bloque 1 como RC03.",
        },
        {
            "id": "DESCARTE_A6_15",
            "norma": "ley-organica-de-comunicacion",
            "articulos": ["art-106"],
            "metodo": "escala_limpia_verificada",
            "motivo": "Reparto progresivo del espectro radioeléctrico verificado limpio en Z3 (ESCALA_A6_03: comunitario <= 34 %, público <= 10 %, público+privado >= 66 %, cierre 100 %).",
        },
        {
            "id": "DESCARTE_A6_16",
            "norma": "ley-de-desarrollo-de-puerto-bolivar",
            "articulos": ["art-1", "art-2"],
            "metodo": "escala_limpia_verificada",
            "motivo": "Repartos de ingresos portuarios verificados exactos al 100 % en Z3 con mutación y restauración de los 3 repartos (ESCALA_A6_04).",
        },
        {
            "id": "DESCARTE_A6_17",
            "norma": "ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua",
            "articulos": ["art-160", "art-162"],
            "metodo": "escala_limpia_verificada",
            "motivo": "Escala [1,10], [11,50], [51,150] SBU verificada limpia en Z3 (ESCALA_A6_01) con regla de absorción expresa en art. 160.",
        },
        {
            "id": "DESCARTE_A6_18",
            "norma": "ley-organica-de-salud-mental",
            "articulos": ["art-70", "art-72", "art-74"],
            "metodo": "escala_limpia_verificada",
            "motivo": "Tanto las multas no decrecientes [5,10], [10,20], [20,40] SBU como las suspensiones [1,30], [31,90], [91,180] días están verificadas limpias en Z3 con mutación y restauración (ESCALA_A6_05).",
        },
        {
            "id": "DESCARTE_A6_19",
            "norma": "ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra",
            "articulos": ["art-52", "art-53"],
            "metodo": "lex_specialis",
            "motivo": "Art. 53 lit. a (destruir elementos de orientación y seguridad de la circulación, 5–10 SBU) especializa expresamente a art. 52 lit. b (destruir obra o instalación general, 2–4 SBU).",
        },
        {
            "id": "DESCARTE_A6_20",
            "norma": "ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra",
            "articulos": ["art-49", "art-51", "art-52"],
            "metodo": "remision_reglamentaria_y_condicion_art49",
            "motivo": "Retirado de anomalías certificadas tras revisión independiente: art. 49 condiciona las infracciones a acciones u omisiones que causen perjuicio o daño a la infraestructura vial, ambos literales 51.f y 52.f remiten expresamente al Reglamento General (fuera del corpus) y art. 51 fija techo «hasta un SBU» (cota superior, no multa fija de 1 SBU).",
        },
    ]

    return {
        "bloque": "3F",
        "area": "A6_sectorial_economico_social",
        "huella_corpus": huella_corpus,
        "huella_articulos_420": huella_arts,
        "z3_version": z3.get_version_string(),
        "total_normas_area": 95,
        "total_unidades_area": 6004,
        "hallazgos_confirmados": len(anomalias),
        "mutaciones_z3_verificadas": len(mutaciones_z3),
        "escalas_limpias_verificadas": len(escalas_limpias),
        "candidatos_descartados_total": len(candidatos_descartados),
        "no_duplicacion_previa": no_dup,
        "anomalias": anomalias,
        "mutaciones_z3": mutaciones_z3,
        "escalas_limpias": escalas_limpias,
        "candidatos_descartados": candidatos_descartados,
    }


def main() -> int:
    solo_verificar = "--verificar" in sys.argv[1:]
    res = construir_resultado()
    serialized = json.dumps(res, ensure_ascii=False, indent=2) + "\n"
    if solo_verificar:
        if not OUT_JSON.exists():
            raise SystemExit(f"ERROR: falta {OUT_JSON.relative_to(ROOT)}")
        actual = OUT_JSON.read_text(encoding="utf-8")
        if actual != serialized:
            raise SystemExit(f"ERROR: {OUT_JSON.relative_to(ROOT)} difiere del cálculo reproducible Z3")
        print(
            f"VERIFICACIÓN Z3 A6 OK: {res['hallazgos_confirmados']} hallazgos confirmados "
            f"({', '.join(a['id'] for a in res['anomalias'])}), "
            f"{res['mutaciones_z3_verificadas']} mutaciones Z3, "
            f"{res['escalas_limpias_verificadas']} escalas limpias, "
            f"{res['candidatos_descartados_total']} descartados, "
            f"no duplicación {res['no_duplicacion_previa']['ids_historicos_verificados']}/94"
        )
        return 0

    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(serialized, encoding="utf-8")
    print(
        f"Generado {OUT_JSON.relative_to(ROOT)} OK: "
        f"{res['hallazgos_confirmados']} hallazgos ({', '.join(a['id'] for a in res['anomalias'])}), "
        f"{res['mutaciones_z3_verificadas']} mutaciones Z3, "
        f"{res['escalas_limpias_verificadas']} escalas limpias, "
        f"{res['candidatos_descartados_total']} descartados"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
