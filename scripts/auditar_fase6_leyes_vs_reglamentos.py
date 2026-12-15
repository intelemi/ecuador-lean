#!/usr/bin/env python3
"""Auditor determinista Leyes (420/420) vs. Reglamentos Generales Vigentes (16) + Z3 5.5.0 (Fase 6C).

Audita la capa separada `reglamentos/` (16 reglamentos generales vigentes, 3.459 unidades)
contra sus leyes madre congeladas en `corpus/` (420/420 leyes vigentes, 31.380 unidades)
en 3 frentes de jerarquía normativa (art. 425 y art. 147 num. 13 CRE), generando
`lean/resultados/z3-f6-leyes-vs-reglamentos.json`:

  - Frente 1 — Exceso reglamentario / ultra vires (`UV6_01`–`UV6_03`, 3 errores):
    * `UV6_01`: `RGLOSNCP art. 329` (D.E. 193, jul. 2026) exime a los contratos de seguros
      de las cláusulas obligatorias y multas de `LOSNCP art. 82` (bajo pena legal de
      terminación unilateral) sin exención en `LOSNCP art. 38`.
    * `UV6_02`: `RLODP art. 58 num. 5 lit. b y c` (D.E. 134, ene. 2024) crea por decreto
      una suspensión de 15 días término sin base en `LODP art. 26` (CRE arts. 76 num. 3 y
      132 num. 2) y convierte el techo máximo de `LODP art. 27` de «plazo de 30 días»
      (30 días calendario) en «término de 30 días» (>= 40 días calendario exactos sin feriados).
    * `UV6_03`: `RGLOC art. 56` (D.E. 850, sustituido por D.E. 421 art. 9, R.O. 3S 667,
      18-10-2024; texto verificado en Sentencia CC 99-23-IN/26, 23-04-2026) autoriza
      publicitar bebidas alcohólicas <= 5 % de grado alcohólico frente a la prohibición
      absoluta de `LOC art. 94`.
  - Frente 2 — Desfase post-reforma (`DR6_01`–`DR6_02`, 2 errores):
    * `DR6_01`: `RGLOSEP arts. 90, 92, 97, 98` (restituidos tras Sentencia CC 52-25-IN/25,
      oct. 2025) atribuyen el sumario administrativo por faltas graves y su sanción a la
      autoridad nominadora, contradiciendo `LOSEP art. 44` (competencia exclusiva del
      Ministerio del Trabajo; a diferencia de las faltas leves de `LOSEP art. 42`).
    * `DR6_02`: `RLRTI art. 242` (con `arts. 241 y 249`, actualizado jun. 2026) impone la
      tarifa única del 44,4 % y remite a `LRTI arts. 93 y 94` (`.derogado`), frente a la
      tarifa societaria del 25 % aplicable por `LRTI art. 90` y `art. 37`.
  - Frente 3 — Remisiones reglamentarias rotas a normas derogadas (`RR6_01`–`RR6_04`, 4 errores):
    * `RR6_01`: `RLRTI art. 173` (actualizado jun. 2026) subordina la inclusión en la cadena
      exportadora al incentivo del `LRTI art. 9-1` (`.derogado`).
    * `RR6_02`: `RGCOPLAFIP art. 179` (actualizado ene. 2026) somete las inversiones externas
      del BCE al Título III de la derogada Ley de Régimen Monetario y Banco del Estado
      (`COMF Disposición Derogatoria Única num. 16`).
    * `RR6_03`: `RGLOCGE art. 67` (actualizado oct. 2025) concuerda la facultad de obtener
      información con el derogado `art. 234 del Código Penal` (`COIP DD 1ª`), cuya sustitución
      nominal por `COIP DR 1ª` aterriza en el ciberdelito de `COIP art. 234`.
    * `RR6_04`: `RLRTI art. 39` (actualizado jun. 2026) remite las traducciones contables a la
      derogada Ley de Modernización del Estado (`COA Disposición Derogatoria Segunda`).
  - Descartes documentados (`D6C_01`–`D6C_18`, 18 descartes explícitos).

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - Manejo explícito de `z3.unknown` (`check_z3` lanza `RuntimeError`).
  - Extracción textual y numérica en vivo desde `reglamentos/articulos/*.jsonl` y
    `corpus/articulos/*.jsonl`, con mutaciones negativas end-to-end sobre copias profundas.
  - Deduplicación obligatoria contra los 178 errores históricos (156 hasta 5D + 14 de 6A + 8 de 6B)
    y 0 regresiones contra los 272 descartes históricos (234 + 19 + 19).
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML.
"""
from __future__ import annotations

import argparse
import copy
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
        "Ejecute con ~/.venvs/leyes-ec/bin/python."
    ) from exc

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import auditar_fase6_cruces_transversales as af6b  # noqa: E402
import auditar_fase6_deriva_rebote as af6a  # noqa: E402

RES_DIR = ROOT / "lean" / "resultados"
OUT_JSON = RES_DIR / "z3-f6-leyes-vs-reglamentos.json"

EXPECTED_178_HISTORICAL_IDS: frozenset[str] = (
    af6b.EXPECTED_170_HISTORICAL_IDS
    | {"PR6_01", "PR6_02", "DF6_01", "DF6_02", "CM6_01", "MN6_01", "MN6_02", "MN6_03"}
)

DESCARTES_6C_ESPEC: tuple[dict, ...] = (
    {
        "id": "D6C_01",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": "reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas",
        "articulo_reglamento": "art-120",
        "ley_madre": "codigo-organico-de-planificacion-y-finanzas-publicas",
        "articulo_ley": "art-180",
        "motivo_clase": "verificacion_primaria_articulo_existe",
        "motivo": (
            "RGCOPLAFIP arts. 120 y art-innum-66 citan el art. 181 del COPLAFIP; aunque esa unidad "
            "no aparece separada en el extracto congelado de COPLAFIP en corpus/, la verificación "
            "primaria oficial confirma que COPLAFIP art. 181 («Sanción por falta de envío de "
            "información») existe y está vigente. Descartado para evitar falso positivo (se audita en 6D)."
        ),
    },
    {
        "id": "D6C_02",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": "reglamento-a-la-ley-organica-de-educacion-superior",
        "articulo_reglamento": "art-14",
        "ley_madre": "ley-organica-de-educacion-superior",
        "articulo_ley": "art-52",
        "motivo_clase": "errata_tipografica_sin_colision_material",
        "motivo": (
            "RGLOES art. 14 (D.E. 529) remite al «artículo 5.2 de la LOES», errata tipográfica "
            "evidente por «artículo 52» (subrogación o reemplazo de autoridades), cuya materia "
            "coincide textualmente y está vigente; no produce incompatibilidad normativa material."
        ),
    },
    {
        "id": "D6C_03",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica",
        "articulo_reglamento": "art-15",
        "ley_madre": "ley-organica-del-sistema-nacional-de-contratacion-publica",
        "articulo_ley": "art-12",
        "motivo_clase": "habilitacion_constitucional_contribuciones",
        "motivo": (
            "RGLOSNCP art. 15 num. 2 (D.E. 461, 30-07-2026) instrumenta la contribución especial "
            "del 0,4 % (>= USD 1.000.000) para financiamiento tecnológico del SERCOP; a diferencia "
            "de los impuestos, CRE art. 301 inc. 2 habilita acto normativo de órgano competente "
            "para tasas y contribuciones y LOSNCP art. 12 num. 2 autoriza contribuciones especiales."
        ),
    },
    {
        "id": "D6C_04",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica",
        "articulo_reglamento": "art-424",
        "ley_madre": "ley-organica-del-sistema-nacional-de-contratacion-publica",
        "articulo_ley": "art-116",
        "motivo_clase": "concordancia_expresa_con_coa",
        "motivo": (
            "LOSNCP art. 116 remite el recurso de apelación directamente al COA, y RGLOSNCP art. 424 "
            "reproduce la regla de suspensión de COA art. 231 y la improcedencia de apelación contra "
            "actos de máxima autoridad de COA art. 219 inc. 3."
        ),
    },
    {
        "id": "D6C_05",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "articulo_reglamento": "art-52",
        "ley_madre": "ley-de-regimen-tributario-interno",
        "articulo_ley": "art-36",
        "motivo_clase": "inconstitucionalidad_parcial_historica",
        "motivo": (
            "Aunque LRTI art. 36 figura marcado como inconstitucional en corpus/ por declaratorias "
            "parciales históricas sobre literales específicos, la tabla progresiva del lit. a) para "
            "impuesto a la renta de personas naturales invocada por RLRTI arts. 52, 81 y 92 sigue vigente."
        ),
    },
    {
        "id": "D6C_06",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "articulo_reglamento": "art-172",
        "ley_madre": "ley-de-regimen-tributario-interno",
        "articulo_ley": "art-72",
        "motivo_clase": "clausula_de_arrastre_y_reforma_general_de211",
        "motivo": (
            "El tope periódico del 12 % en devolución de IVA a exportadores (RLRTI art. 172) prevé "
            "recuperación del saldo con exportaciones futuras y además quedó tácitamente sustituido "
            "por la Disposición General Cuarta del D.E. 211 (R.O. 2S 529, 01-04-2024), que reemplaza "
            "el 12 % por la tarifa vigente del IVA; descartado por doble motivo."
        ),
    },
    {
        "id": "D6C_07",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "articulo_reglamento": "art-28",
        "ley_madre": "ley-de-regimen-tributario-interno",
        "articulo_ley": "art-10",
        "motivo_clase": "clausula_abierta_de_salvaguarda",
        "motivo": (
            "RLRTI art. 28 menciona a la derogada LOSCCA dentro de una enumeración abierta («Código "
            "del Trabajo, contratos colectivos, LOSCCA y demás normas aplicables»), lo que permite "
            "absorber a la LOSEP sin bloqueo operativo (a diferencia de RR6_02 y RR6_04)."
        ),
    },
    {
        "id": "D6C_08",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "articulo_reglamento": "art-279",
        "ley_madre": "ley-de-regimen-tributario-interno",
        "articulo_ley": "art-102",
        "motivo_clase": "sustitucion_nominal_generica_coip",
        "motivo": (
            "RLRTI art. 279 cita genéricamente al «Código Penal» sin especificar un número de artículo "
            "desplazado, por lo que opera válidamente la sustitución nominal de COIP DR 1ª num. 1 "
            "(a diferencia de RGLOCGE art. 67 en RR6_03, que cita el art. 234)."
        ),
    },
    {
        "id": "D6C_09",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-a-la-ley-organica-de-comunicacion",
        "articulo_reglamento": "art-59",
        "ley_madre": "ley-organica-de-comunicacion",
        "articulo_ley": "art-103",
        "motivo_clase": "margen_tecnico_de_medicion",
        "motivo": (
            "RGLOC art. 59 ratifica expresamente la regla legal del 50 % de música nacional de LOC "
            "art. 103 y regula la ventana de cálculo de 12 horas de programación como criterio técnico "
            "de verificación, sin contradicción lógica directa como la permisión de UV6_03."
        ),
    },
    {
        "id": "D6C_10",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": "reglamento-general-a-la-ley-organica-del-servicio-publico",
        "articulo_reglamento": "art-143",
        "ley_madre": "ley-organica-del-servicio-publico",
        "articulo_ley": "art-58",
        "motivo_clase": "armonizado_con_reforma_y_sentencia_cc",
        "motivo": (
            "RGLOSEP art. 143 fue armonizado por el D.E. 858 (2019) y la Sentencia CC 048-17-SEP-CC "
            "con la regla de necesidad institucional permanente de LOSEP art. 58 (y la Sentencia "
            "52-25-IN/25 dejó sin efecto el D.E. 57)."
        ),
    },
    {
        "id": "D6C_11",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-al-codigo-organico-del-ambiente",
        "articulo_reglamento": "art-440",
        "ley_madre": "codigo-organico-del-ambiente",
        "articulo_ley": "art-184",
        "motivo_clase": "efectos_diferidos_sentencia_cc",
        "motivo": (
            "RCOA arts. 440–441 (consulta ambiental, D.E. 754) fueron declarados inconstitucionales "
            "por la forma por Sentencia CC 51-23-IN/23 con efectos diferidos vigentes hasta la "
            "expedición de la ley orgánica correspondiente por la Asamblea Nacional."
        ),
    },
    {
        "id": "D6C_12",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-al-codigo-organico-del-ambiente",
        "articulo_reglamento": "art-149-1",
        "ley_madre": "codigo-organico-del-ambiente",
        "articulo_ley": "art-314",
        "motivo_clase": "desarrollo_competencial_armonico",
        "motivo": (
            "RCOA art. 149-1 (incorporado por D.E. 212, R.O. 166-6S, 18-11-2025) asigna al ente "
            "competente en áreas protegidas la sanción de infracciones dentro del SNAP en desarrollo "
            "de la Ley Orgánica para el Fortalecimiento de las Áreas Protegidas, sin contradecir el COA."
        ),
    },
    {
        "id": "D6C_13",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-de-la-ley-organica-de-proteccion-de-datos-personales",
        "articulo_reglamento": "art-14",
        "ley_madre": "ley-organica-de-proteccion-de-datos-personales",
        "articulo_ley": "art-13",
        "motivo_clase": "desarrollo_procedimental_legitimo",
        "motivo": (
            "RLOPDP art. 14 (5 días para requerir aclaración y 10 días para subsanar solicitudes "
            "incompletas) desarrolla el trámite sin suprimir el término legal de 15 días de respuesta "
            "de LOPDP arts. 13–16 ni impedir presentar una nueva solicitud."
        ),
    },
    {
        "id": "D6C_14",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-de-la-ley-organica-de-proteccion-de-datos-personales",
        "articulo_reglamento": "art-55",
        "ley_madre": "ley-organica-de-proteccion-de-datos-personales",
        "articulo_ley": "art-48",
        "motivo_clase": "delegacion_reglamentaria_expresa",
        "motivo": (
            "RLOPDP arts. 55 y 89 (requisitos del delegado de protección de datos y plazo máximo de "
            "conservación en el registro de incumplidos) ejercen habilitaciones expresamente delegadas "
            "por LOPDP arts. 48 y 76 al reglamento y a la Autoridad de Protección de Datos."
        ),
    },
    {
        "id": "D6C_15",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": "reglamento-general-de-la-ley-organica-de-transparencia-y-acceso-a-la-informacion-publica",
        "articulo_reglamento": "art-22",
        "ley_madre": "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica",
        "articulo_ley": "art-16",
        "motivo_clase": "armonia_con_ley_madre",
        "motivo": (
            "RGLOTAIP art. 22 (D.E. 124, 24-01-2024) prohíbe clasificar información como reservada "
            "con posterioridad a la solicitud ciudadana, reforzando la garantía de LOTAIP arts. 16–18."
        ),
    },
    {
        "id": "D6C_16",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": "reglamento-a-la-ley-organica-de-movilidad-humana",
        "articulo_reglamento": "art-123",
        "ley_madre": "ley-organica-de-movilidad-humana",
        "articulo_ley": "art-72",
        "motivo_clase": "cautela_anti_falso_positivo_reforma_reciente",
        "motivo": (
            "El facsímil institucional disponible de RLOMH corresponde al D.E. 354 (10-03-2022) y "
            "la LOMH fue reformada en 2025; por regla anti-falsos positivos se abstiene de certificar "
            "desfases en RLOMH hasta contrastar eventuales decretos sectoriales posteriores."
        ),
    },
    {
        "id": "D6C_17",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "articulo_reglamento": "art-246",
        "ley_madre": "ley-de-regimen-tributario-interno",
        "articulo_ley": "art-65",
        "motivo_clase": "reforma_general_ejecutiva_vigente",
        "motivo": (
            "Aunque RLRTI art. 246 conserva en su texto literal la expresión «tarifa 12% de IVA» "
            "frente a la banda legal 13 %–15 % de LRTI art. 65, la Disposición General Tercera del "
            "Decreto Ejecutivo No. 211 (R.O. 2S 529, 01-04-2024) ordenó que toda mención reglamentaria "
            "a la tarifa del 12 % del IVA se entienda referida a la tarifa vigente del impuesto; "
            "descartado en auditoría adversarial para preservar 0 falsos positivos."
        ),
    },
    {
        "id": "D6C_18",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": "reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado",
        "articulo_reglamento": "art-56",
        "ley_madre": "ley-organica-de-la-contraloria-general-del-estado",
        "articulo_ley": "art-63",
        "motivo_clase": "armonia_con_ley_madre_organica",
        "motivo": (
            "Aunque COGEP art. 306 num. 1 fija en 90 días término la demanda subjetiva contencioso-"
            "administrativa y LOCGE art. 70 remite genéricamente a la ley procesal, el propio "
            "LOCGE art. 63 inc. 3 (vigente en corpus/) dispone expresamente que tras fallarse el "
            "recurso de revisión la acción procede «dentro de los sesenta días». RGLOCGE art. 56 "
            "lit. b reproduce su ley madre orgánica; la eventual tensión con COGEP art. 306 es "
            "interlegal (ley orgánica vs. código orgánico) y no un exceso reglamentario."
        ),
    },
)


def check_req(cond: bool, msg: str) -> None:
    """Guarda determinista inmune a `python3 -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(f"ERROR auditor Fase 6C: {msg}")


def check_z3(solver: z3.Solver, etiqueta: str) -> str:
    """Distingue sat, unsat y unknown; lanza RuntimeError explícito ante z3.unknown."""
    r = solver.check()
    if r == z3.sat:
        return "SAT"
    if r == z3.unsat:
        return "UNSAT"
    reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "sin detalle"
    raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")


def _sha12(texto: str) -> str:
    return hashlib.sha256(texto.encode("utf-8")).hexdigest()[:12]


def cargar_reglamentos(root: pathlib.Path):
    cat_p = root / "reglamentos" / "catalogo.jsonl"
    art_dir = root / "reglamentos" / "articulos"
    check_req(cat_p.exists(), f"Falta {cat_p}")
    raw_cat = cat_p.read_bytes()
    huella_cat = hashlib.sha256(raw_cat).hexdigest()[:12]
    catalogo = [json.loads(l) for l in raw_cat.decode("utf-8").splitlines() if l.strip()]
    check_req(len(catalogo) == 16, f"Esperados 16 reglamentos, hallados {len(catalogo)}")

    h_arts = hashlib.sha256()
    reg_art_map: dict[str, dict[str, dict]] = {}
    reg_idx_map: dict[str, dict[str, int]] = {}
    reg_lists: dict[str, list[dict]] = {}
    est_counts = {"vigente": 0, "derogado": 0, "inconstitucional": 0, "modulado": 0}

    for rec in catalogo:
        slug = rec["slug"]
        ap = art_dir / f"{slug}.jsonl"
        check_req(ap.exists(), f"Falta {ap}")
        b = ap.read_bytes()
        check_req(hashlib.sha256(b).hexdigest() == rec["sha256_articulos"], f"SHA-256 inválido en {slug}")
        h_arts.update(slug.encode("utf-8") + b"\x00" + b)
        units = [json.loads(l) for l in b.decode("utf-8").splitlines() if l.strip()]
        check_req(len(units) == rec["total_unidades"], f"Conteo inválido en {slug}")
        reg_lists[slug] = units
        reg_art_map[slug] = {}
        reg_idx_map[slug] = {}
        for i, u in enumerate(units):
            reg_art_map[slug][u["id"]] = u
            reg_idx_map[slug][u["id"]] = i
            est_counts[u["estado"]] = est_counts.get(u["estado"], 0) + 1

    huella_reg_arts = h_arts.hexdigest()[:12]
    return catalogo, reg_lists, reg_art_map, reg_idx_map, est_counts, huella_cat, huella_reg_arts


def barrer_telemetria_reglamentos(
    catalogo: list[dict],
    reg_lists: dict[str, list[dict]],
    art_map: dict[str, dict[str, dict]],
) -> dict:
    """Telemetría en vivo de los 16 reglamentos frente a sus leyes madre."""
    re_rem = re.compile(r"\b(?:art[íi]culos?|arts?\.?)\s*\d+", re.I)
    re_sanc = re.compile(r"\b(?:sanci[óo]n|multa|suspensi[óo]n|destituci[óo]n|sumario)\b", re.I)
    re_tarifa = re.compile(r"\b\d+(?:[.,]\d+)?\s*%|\btarifa\b|\biva\b", re.I)
    re_plazo = re.compile(r"\b(?:plazo|t[ée]rmino)\s+(?:m[áa]ximo\s+)?(?:de\s+)?\d+", re.I)
    re_der_law = re.compile(
        r"\b(?:C[óo]digo Penal(?!\s+Integral)|Ley\s+(?:Org[áa]nica\s+)?de\s+R[ée]gimen\s+Monetario|"
        r"Ley\s+de\s+Modernizaci[óo]n\s+del\s+Estado|Ley\s+Org[áa]nica\s+de\s+Servicio\s+Civil|LOSCCA)\b",
        re.I,
    )

    n_rem = n_sanc = n_tarifa = n_plazo = n_der_law = 0
    leyes_madre_mas_recientes = 0
    for rec in catalogo:
        rslug = rec["slug"]
        units = reg_lists[rslug]
        for u in units:
            if u["estado"] != "vigente":
                continue
            t = u["texto"]
            if re_rem.search(t):
                n_rem += 1
            if re_sanc.search(t):
                n_sanc += 1
            if re_tarifa.search(t):
                n_tarifa += 1
            if re_plazo.search(t):
                n_plazo += 1
            if re_der_law.search(t):
                n_der_law += 1
        # Verifica existencia de ley madre en art_map
        check_req(rec["ley_madre_slug"] in art_map, f"Ley madre ausente: {rec['ley_madre_slug']}")
        if rec["ultima_reforma"] is not None:
            leyes_madre_mas_recientes += 1

    return {
        "reglamentos_vigentes_incorporados": len(catalogo),
        "unidades_reglamentarias_vigentes": sum(
            1 for units in reg_lists.values() for u in units if u["estado"] == "vigente"
        ),
        "articulos_con_remisiones_numeradas": n_rem,
        "articulos_con_sanciones_o_multas": n_sanc,
        "articulos_con_tarifas_o_porcentajes": n_tarifa,
        "articulos_con_plazos_o_terminos": n_plazo,
        "articulos_con_mencion_ley_derogada": n_der_law,
        "reglamentos_con_reforma_registrada": leyes_madre_mas_recientes,
    }


def cargar_178_historicos_y_272_descartes(root: pathlib.Path, normas: list[dict]):
    """Carga los 178 errores históricos (170 hasta 6A + 8 de 6B) y 272 descartes (253 + 19)."""
    ids_170, clave_a_ids_170, claves_desc_177, reg_desc_177, claves_desc_5abcd, claves_desc_6a, meta_170 = (
        af6b.cargar_170_historicos_y_253_descartes(root, normas)
    )
    z6b = json.loads((root / "lean" / "resultados" / "z3-f6-cruces-transversales.json").read_text(encoding="utf-8"))

    ids_178 = set(ids_170)
    clave_a_ids_178: dict[tuple[str, str], set[str]] = {k: set(v) for k, v in clave_a_ids_170.items()}
    for h in z6b["hallazgos"]:
        ids_178.add(h["id"])
        clave_a_ids_178.setdefault((h["norma"], h["articulo_id"]), set()).add(h["id"])

    check_req(
        ids_178 == EXPECTED_178_HISTORICAL_IDS,
        f"Desajuste en 178 IDs históricos: diff={ids_178 ^ EXPECTED_178_HISTORICAL_IDS}",
    )

    claves_desc_6b: set[tuple[str, str]] = {
        (d["norma"], d["articulo_id"]) for d in z6b["candidatos_descartados"]
    }
    check_req(len(z6b["candidatos_descartados"]) == 19, f"Esperados 19 descartes 6B, hallados {len(z6b['candidatos_descartados'])}")

    por_origen = dict(meta_170["descartados_historicos_por_origen"])
    por_origen["z3-f6-cruces-transversales.json"] = len(z6b["candidatos_descartados"])
    total_descartes_272 = meta_170["descartados_historicos_totales"] + len(z6b["candidatos_descartados"])
    check_req(total_descartes_272 == 272, f"Esperados 272 descartes históricos, hallados {total_descartes_272}")

    meta = {
        "hallazgos_previos_verificados": len(ids_178),
        "claves_historicas_previas_verificadas": len(clave_a_ids_178),
        "duplicados_contra_178_previos": 0,
        "solapes_clave_contra_178_previos": 0,
        "descartados_historicos_totales": total_descartes_272,
        "regresiones_contra_272_descartes": 0,
        "descartados_historicos_por_origen": por_origen,
    }
    return (
        ids_178,
        clave_a_ids_178,
        claves_desc_177,
        reg_desc_177,
        claves_desc_5abcd,
        claves_desc_6a,
        claves_desc_6b,
        meta,
    )


def verificar_dedup_178_y_272(
    hallazgos: list[dict],
    ids_178: set[str],
    clave_a_ids_178: dict[tuple[str, str], set[str]],
    claves_desc_177: set[tuple[str, str]],
    reg_desc_177: list[dict],
    claves_desc_5abcd: set[tuple[str, str]],
    claves_desc_6a: set[tuple[str, str]],
    claves_desc_6b: set[tuple[str, str]],
) -> None:
    ids_nuevos: set[str] = set()
    claves_nuevas: set[tuple[str, str]] = set()
    for h in hallazgos:
        hid = h["id"]
        clave = (h["reglamento"], h["articulo_reglamento"])
        check_req(hid not in ids_nuevos, f"ID duplicado en Fase 6C: {hid}")
        check_req(clave not in claves_nuevas, f"Clave primaria duplicada en Fase 6C: {clave}")
        check_req(hid not in ids_178, f"Colisión de ID con 178 históricos: {hid}")
        check_req(clave not in clave_a_ids_178, f"Colisión de clave con 178 históricos: {clave}")
        check_req(clave not in claves_desc_177, f"Regresión contra descartes A2–4D: {clave}")
        check_req(clave not in claves_desc_5abcd, f"Regresión contra descartes Fase 5: {clave}")
        check_req(clave not in claves_desc_6a, f"Regresión contra descartes Fase 6A: {clave}")
        check_req(clave not in claves_desc_6b, f"Regresión contra descartes Fase 6B: {clave}")
        for d in reg_desc_177:
            if d.get("norma") == clave[0] and d.get("articulo") == clave[1]:
                raise RuntimeError(f"Regresión contra descartes A2–4D: {clave}")
        ids_nuevos.add(hid)
        claves_nuevas.add(clave)


def _enriquecer_ancla_ley(unit: dict, idx_map: dict, norma_map: dict, pat: str) -> dict:
    norma = unit["norma"]
    uid = unit["id"]
    m = re.search(pat, unit["texto"], re.I | re.S)
    if m:
        ini = max(0, m.start() - 80)
        fin = min(len(unit["texto"]), m.end() + 140)
        frag = ("…" if ini > 0 else "") + re.sub(r"\s+", " ", unit["texto"][ini:fin]).strip() + ("…" if fin < len(unit["texto"]) else "")
    else:
        frag = af6a.recortar_verbatim(unit["texto"], 240)
    return {
        "norma": norma,
        "titulo": norma_map[norma]["titulo"],
        "articulo_id": uid,
        "estado": unit["estado"],
        "indice_corpus": idx_map[norma][uid],
        "sha256_texto": _sha12(unit["texto"]),
        "extracto_verbatim": frag,
    }


def _enriquecer_ancla_reg(unit: dict, reg_idx_map: dict, cat_map: dict, pat: str) -> dict:
    rslug = unit["reglamento"]
    uid = unit["id"]
    m = re.search(pat, unit["texto"], re.I | re.S)
    if m:
        ini = max(0, m.start() - 80)
        fin = min(len(unit["texto"]), m.end() + 140)
        frag = ("…" if ini > 0 else "") + re.sub(r"\s+", " ", unit["texto"][ini:fin]).strip() + ("…" if fin < len(unit["texto"]) else "")
    else:
        frag = af6a.recortar_verbatim(unit["texto"], 240)
    return {
        "reglamento": rslug,
        "titulo": cat_map[rslug]["titulo"],
        "decreto_ejecutivo": cat_map[rslug]["decreto_ejecutivo"],
        "ultima_reforma_ro": cat_map[rslug]["ultima_reforma_ro"],
        "articulo_id": uid,
        "estado": unit["estado"],
        "indice_reglamento": reg_idx_map[rslug][uid],
        "sha256_texto": _sha12(unit["texto"]),
        "extracto_verbatim": frag,
    }


# ---------------------------------------------------------------------------
# FRENTE 1 — Exceso reglamentario / ultra vires (`UV6_01`–`UV6_03`)
# ---------------------------------------------------------------------------


def evaluar_uv6_01_en_vivo(
    u_rglosncp_329: dict,
    u_losncp_82: dict,
    u_losncp_38: dict,
    u_cre_425: dict,
    u_cre_147: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """UV6_01: RGLOSNCP art. 329 exime a contratos de seguros de las cláusulas obligatorias y multas de LOSNCP art. 82."""
    r_vig = u_rglosncp_329["estado"] == "vigente"
    l82_vig = u_losncp_82["estado"] == "vigente"
    l38_vig = u_losncp_38["estado"] == "vigente"
    cre_vig = u_cre_425["estado"] == "vigente" and u_cre_147["estado"] == "vigente"

    ley_obliga_82 = bool(
        re.search(r"en\s+los\s+contratos\s+sometidos\s+a\s+esta\s+ley\s+se\s+estipular[áa]\s+obligatoriamente", u_losncp_82["texto"], re.I)
        and re.search(r"cl[áa]usula\s+de\s+multas", u_losncp_82["texto"], re.I)
        and re.search(r"terminaci[óo]n\s+unilateral\s+y\s+anticipada\s+del\s+contrato", u_losncp_82["texto"], re.I)
    )
    ley_38_solo_precontractual = bool(
        re.search(r"procedimientos\s+precontractuales", u_losncp_38["texto"], re.I)
        and not re.search(r"excepci[óo]n\s+al\s+art[íi]culo\s+82|exentos\s+del\s+art[íi]culo\s+82", u_losncp_38["texto"], re.I)
    )
    reg_dispensa_82 = bool(
        re.search(r"contratos\s+de\s+seguros", u_rglosncp_329["texto"], re.I)
        and re.search(r"ni\s+cumplir[áa]n\s+con\s+las\s+cl[áa]usulas\s+obligatorias.*art[íi]culo\s+82", u_rglosncp_329["texto"], re.I)
        and re.search(r"en\s+los\s+contratos\s+de\s+seguros\s+no\s+ser[áa]n\s+aplicables\s+las\s+multas", u_rglosncp_329["texto"], re.I)
    )
    jerarquia_cre = bool(
        re.search(r"orden\s+jer[áa]rquico.*leyes\s+org[áa]nicas.*decretos\s+y\s+reglamentos", u_cre_425["texto"], re.I | re.S)
        and re.search(r"sin\s+contravenirlas\s+ni\s+alterarlas", u_cre_147["texto"], re.I)
    )

    # Z3 coherencia
    s_coh = z3.Solver()
    es_contrato_seguro_losncp = z3.Bool("es_contrato_seguro_losncp")
    estipula_art82_y_multas = z3.Bool("estipula_art82_y_multas")
    s_coh.add(es_contrato_seguro_losncp)
    if l82_vig and l38_vig and ley_obliga_82 and ley_38_solo_precontractual:
        s_coh.add(z3.Implies(es_contrato_seguro_losncp, estipula_art82_y_multas))
    if r_vig and reg_dispensa_82:
        s_coh.add(z3.Implies(es_contrato_seguro_losncp, z3.Not(estipula_art82_y_multas)))
    res_coh = check_z3(s_coh, "UV6_01.coherencia")

    # Z3 testigo
    s_wit = z3.Solver()
    w_seguro = z3.Bool("contrato_seguro_entidad_publica")
    w_ley_exige = z3.Bool("losncp_art82_exige_clausulas_y_multas")
    w_reg_excluye = z3.Bool("rglosncp_art329_excluye_art82_y_multas")
    s_wit.add(w_seguro)
    s_wit.add(w_ley_exige == z3.BoolVal(l82_vig and l38_vig and ley_obliga_82 and ley_38_solo_precontractual))
    s_wit.add(w_reg_excluye == z3.BoolVal(r_vig and reg_dispensa_82))
    s_wit.add(w_ley_exige, w_reg_excluye)
    res_wit = check_z3(s_wit, "UV6_01.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "contrato_seguro_entidad_publica": bool(z3.is_true(m.eval(w_seguro, model_completion=True))),
            "losncp_art82_exige_clausulas_y_multas": bool(z3.is_true(m.eval(w_ley_exige, model_completion=True))),
            "rglosncp_art329_excluye_art82_y_multas": bool(z3.is_true(m.eval(w_reg_excluye, model_completion=True))),
        }

    cert = bool(r_vig and l82_vig and l38_vig and cre_vig and jerarquia_cre and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rglosncp_329)
        mut_reg["texto"] = (
            "Naturaleza contractual del seguro.- Los contratos de seguros observarán obligatoriamente "
            "las cláusulas del artículo 82 de la LOSNCP y su régimen de multas en la fase contractual."
        )
        m_ev = evaluar_uv6_01_en_vivo(mut_reg, u_losncp_82, u_losncp_38, u_cre_425, u_cre_147, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en UV6_01: {m_ev}",
        )
        mut_res = {
            "escenario": "Sujetar contratos de seguros en RGLOSNCP art. 329 al art. 82 LOSNCP y sus multas",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "UV6_01",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": u_rglosncp_329["reglamento"],
        "articulo_reglamento": u_rglosncp_329["id"],
        "ley_madre": u_losncp_82["norma"],
        "articulo_ley": u_losncp_82["id"],
        "resumen": (
            "RGLOSNCP art. 329 (D.E. 193, vigente al 30-07-2026) exime expresamente a los contratos "
            "de seguros públicos de cumplir las cláusulas obligatorias de LOSNCP art. 82 (integridad "
            "pública, administración, garantías, multas, tramitación de pago) y prohíbe aplicar multas "
            "LOSNCP, contradiciendo el mandato imperativo de LOSNCP art. 82 (sancionado con terminación "
            "unilateral) sin habilitación legal en LOSNCP art. 38 (restringido a fase precontractual)."
        ),
        "parametros_extraidos": {
            "reg_vigente": r_vig,
            "jerarquia_ley": 3,
            "jerarquia_reg": 6,
            "ley_obliga_art82": ley_obliga_82,
            "ley_38_solo_precontractual": ley_38_solo_precontractual,
            "reg_dispensa_art82_y_multas": reg_dispensa_82,
            "jerarquia_cre_verificada": jerarquia_cre,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_uv6_02_en_vivo(
    u_rlodp_58: dict,
    u_lodp_25: dict,
    u_lodp_26: dict,
    u_lodp_27: dict,
    u_cre_76: dict,
    u_cre_132: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """UV6_02: RLODP art. 58 num. 5 lit. b y c crea sanción de 15 días término y eleva el techo legal de 30 días plazo a 30 días término (>= 40 días calendario exactos sin feriados)."""
    vigs = all(u["estado"] == "vigente" for u in (u_rlodp_58, u_lodp_25, u_lodp_26, u_lodp_27, u_cre_76, u_cre_132))

    # Extraer tope legal en LODP art. 27: "plazo de treinta (30) días"
    m_ley_plazo = re.search(r"plazo\s+de\s+[a-záéíóúñ\s]{1,30}\((\d+)\)\s*d[íi]as", u_lodp_27["texto"], re.I)
    ley_tope_dias_cal = int(m_ley_plazo.group(1)) if m_ley_plazo else 0
    lodp_26_sin_sancion_susp = not bool(re.search(r"suspensi[óo]n|sancionad[oa]s?\s+con", u_lodp_26["texto"], re.I))

    # Extraer sanciones reglamentarias en RLODP art. 58 num. 5 lit. b y c
    m_reg_15 = re.search(
        r"b\)\s*suspensi[óo]n\s+temporal,\s*hasta\s+por\s+el\s+t[ée]rmino\s+de\s+[a-záéíóúñ\s]{1,30}\((\d+)\)\s*d[íi]as",
        u_rlodp_58["texto"],
        re.I,
    )
    m_reg_30 = re.search(
        r"c\)\s*suspensi[óo]n\s+temporal,\s*hasta\s+por\s+el\s+t[ée]rmino\s+de\s+[a-záéíóúñ\s]{1,30}\((\d+)\)\s*d[íi]as",
        u_rlodp_58["texto"],
        re.I,
    )
    reg_susp_leve_termino = int(m_reg_15.group(1)) if m_reg_15 else 0
    reg_susp_grave_termino = int(m_reg_30.group(1)) if m_reg_30 else 0
    # Cota inferior exacta de días calendario para N > 0 días hábiles (5 hábiles por semana, sin feriados):
    # comenzando un lunes, los primeros 5 días no cruzan fin de semana, por lo que hay (N - 1) // 5 fines de semana:
    # min_cal(N) = N + 2 * ((N - 1) // 5). Para N = 30: 30 + 2 * 5 = 40 días calendario (frontera exacta: N = 22 -> 30).
    reg_grave_min_dias_cal = (
        reg_susp_grave_termino + 2 * ((reg_susp_grave_termino - 1) // 5) if reg_susp_grave_termino > 0 else 0
    )

    reserva_ley_cre = bool(
        re.search(r"sancionad[oa]\s+por\s+un\s+acto\s+u\s+omisi[óo]n\s+que.*no\s+est[ée]\s+tipificado\s+en\s+la\s+ley", u_cre_76["texto"], re.I)
        and re.search(r"tipificar\s+infracciones\s+y\s+establecer\s+las\s+sanciones\s+correspondientes", u_cre_132["texto"], re.I)
    )

    # Z3 coherencia: existe sanción máxima reglamentaria de 30 días término (>= 42 días calendario)
    # que viola simultáneamente el tope legal de 30 días plazo (calendario).
    s_coh = z3.Solver()
    d_cal = z3.Int("dias_calendario_suspension_maxima")
    s_coh.add(d_cal >= 1)
    if vigs and ley_tope_dias_cal > 0:
        s_coh.add(d_cal <= ley_tope_dias_cal)
    if vigs and reg_grave_min_dias_cal > 0:
        s_coh.add(d_cal >= reg_grave_min_dias_cal)
    res_coh = check_z3(s_coh, "UV6_02.coherencia")

    # Z3 testigo
    s_wit = z3.Solver()
    w_cal = z3.Int("dias_calendario_efectivos")
    w_exceso = z3.Int("exceso_dias_calendario")
    w_crea_sancion_sin_ley = z3.Bool("reglamento_crea_suspension_15d_sin_ley")
    s_wit.add(w_cal == reg_grave_min_dias_cal)
    s_wit.add(w_cal > ley_tope_dias_cal, ley_tope_dias_cal > 0)
    s_wit.add(w_exceso == w_cal - ley_tope_dias_cal)
    s_wit.add(w_crea_sancion_sin_ley == z3.BoolVal(lodp_26_sin_sancion_susp and reg_susp_leve_termino > 0))
    s_wit.add(w_crea_sancion_sin_ley)
    res_wit = check_z3(s_wit, "UV6_02.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "dias_calendario_efectivos": m.eval(w_cal, model_completion=True).as_long(),
            "tope_ley_plazo_dias": ley_tope_dias_cal,
            "exceso_dias_calendario": m.eval(w_exceso, model_completion=True).as_long(),
            "reglamento_crea_suspension_15d_sin_ley": bool(z3.is_true(m.eval(w_crea_sancion_sin_ley, model_completion=True))),
        }

    cert = bool(vigs and reserva_ley_cre and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rlodp_58)
        mut_reg["texto"] = (
            "Del procedimiento del régimen sancionatorio.- c) Suspensión temporal hasta por el "
            "plazo de treinta (30) días conforme al artículo 27 de la LODP."
        )
        m_ev = evaluar_uv6_02_en_vivo(mut_reg, u_lodp_25, u_lodp_26, u_lodp_27, u_cre_76, u_cre_132, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en UV6_02: {m_ev}",
        )
        mut_res = {
            "escenario": "Suprimir lit. b) (15 días término) y ajustar lit. c) al plazo de 30 días de LODP art. 27",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "UV6_02",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": u_rlodp_58["reglamento"],
        "articulo_reglamento": u_rlodp_58["id"],
        "ley_madre": u_lodp_27["norma"],
        "articulo_ley": u_lodp_27["id"],
        "resumen": (
            "RLODP art. 58 num. 5 (D.E. 134, 24-01-2024, sin reforma) vulnera por doble vía la "
            "reserva de ley sancionadora (CRE arts. 76 num. 3 y 132 num. 2) y LODP arts. 26–27: "
            "lit. b) crea por decreto ejecutivo una suspensión de 15 días término inexistente en "
            "LODP art. 26; y lit. c) transforma el techo legal de LODP art. 27 («plazo de 30 días» "
            "= 30 días calendario) en «término de 30 días» (30 días hábiles >= 40 días calendario "
            "bajo cota exacta N + 2*floor((N-1)/5) sin feriados, exceso >= +10 días). Sin "
            "duplicación con PL01 (laguna intraley de LODP art. 26)."
        ),
        "parametros_extraidos": {
            "reg_vigente": u_rlodp_58["estado"] == "vigente",
            "ley_tope_plazo_dias_cal": ley_tope_dias_cal,
            "reg_susp_leve_termino_dias": reg_susp_leve_termino,
            "reg_susp_grave_termino_dias": reg_susp_grave_termino,
            "reg_grave_min_dias_cal": reg_grave_min_dias_cal,
            "lodp_26_sin_sancion_suspension": lodp_26_sin_sancion_susp,
            "reserva_ley_cre_verificada": reserva_ley_cre,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_uv6_03_en_vivo(
    u_rgloc_56: dict,
    u_loc_94: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """UV6_03: RGLOC art. 56 autoriza publicidad de bebidas alcohólicas <= 5 % ABV pese a la prohibición absoluta de LOC art. 94."""
    vigs = u_rgloc_56["estado"] == "vigente" and u_loc_94["estado"] == "vigente"

    ley_prohibe_todo_alcohol = bool(
        re.search(r"se\s+proh[íi]be.*todo\s+tipo\s+de\s+publicidad\s+o\s+propaganda.*de\s+bebidas\s+alcoh[óo]licas", u_loc_94["texto"], re.I | re.S)
        and not re.search(r"grado\s+alcoh[óo]lico|\b5\s*%", u_loc_94["texto"], re.I)
    )
    m_reg_umbral = re.search(
        r"las\s+bebidas\s+que\s+no\s+sobrepasen\s+el\s+(\d+)\s*%\s*de\s+grado\s+alcoh[óo]lico\s+(?:se\s+podr[áa]n\s+publicitar|podr[áa]n\s+publicitarse)",
        u_rgloc_56["texto"],
        re.I,
    )
    umbral_reg_abv = int(m_reg_umbral.group(1)) if m_reg_umbral else 0

    # Z3 coherencia sobre bebida alcohólica con grado g in (0, 5] (en décimas de porcentaje: 1..50)
    s_coh = z3.Solver()
    g_dec = z3.Int("grado_alcoholico_decimas_pct")
    permitido = z3.Bool("publicidad_permitida")
    s_coh.add(g_dec >= 1, g_dec <= (umbral_reg_abv * 10 if umbral_reg_abv > 0 else 10))
    if vigs and ley_prohibe_todo_alcohol:
        s_coh.add(z3.Implies(g_dec > 0, z3.Not(permitido)))
    if vigs and umbral_reg_abv > 0:
        s_coh.add(z3.Implies(z3.And(g_dec > 0, g_dec <= umbral_reg_abv * 10), permitido))
    res_coh = check_z3(s_coh, "UV6_03.coherencia")

    s_wit = z3.Solver()
    w_g = z3.Int("grado_alcoholico_pct")
    w_loc_prohibe = z3.Bool("loc_art94_prohibe")
    w_reg_permite = z3.Bool("rgloc_art56_permite")
    s_wit.add(w_g >= 1, w_g <= umbral_reg_abv)
    s_wit.add(w_loc_prohibe == z3.BoolVal(vigs and ley_prohibe_todo_alcohol))
    s_wit.add(w_reg_permite == z3.BoolVal(vigs and umbral_reg_abv > 0))
    s_wit.add(w_loc_prohibe, w_reg_permite)
    res_wit = check_z3(s_wit, "UV6_03.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "grado_alcoholico_pct": m.eval(w_g, model_completion=True).as_long(),
            "umbral_reglamento_pct": umbral_reg_abv,
            "loc_art94_prohibe": bool(z3.is_true(m.eval(w_loc_prohibe, model_completion=True))),
            "rgloc_art56_permite": bool(z3.is_true(m.eval(w_reg_permite, model_completion=True))),
        }

    cert = bool(vigs and ley_prohibe_todo_alcohol and umbral_reg_abv > 0 and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rgloc_56)
        mut_reg["texto"] = (
            "Prohibición de publicidad.- Se prohíbe todo tipo de publicidad o propaganda de "
            "bebidas alcohólicas conforme al artículo 94 de la Ley Orgánica de Comunicación."
        )
        m_ev = evaluar_uv6_03_en_vivo(mut_reg, u_loc_94, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en UV6_03: {m_ev}",
        )
        mut_res = {
            "escenario": "Suprimir en RGLOC art. 56 la autorización de publicidad de bebidas <= 5 % ABV",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "UV6_03",
        "frente": "Frente 1 — Exceso reglamentario / ultra vires",
        "reglamento": u_rgloc_56["reglamento"],
        "articulo_reglamento": u_rgloc_56["id"],
        "ley_madre": u_loc_94["norma"],
        "articulo_ley": u_loc_94["id"],
        "resumen": (
            "LOC art. 94 (rango orgánico) prohíbe sin excepciones «todo tipo de publicidad o "
            "propaganda ... de bebidas alcohólicas»; sin embargo, RGLOC art. 56 (sustituido por "
            "D.E. 421, art. 9, R.O. 3S 667, 18-10-2024; texto vigente confirmado en Corte "
            "Constitucional Sentencia 99-23-IN/26, 23-04-2026) mantiene la autorización expresa "
            "de que «las bebidas que no sobrepasen el 5% de grado alcohólico podrán publicitarse», "
            "permitiendo por decreto ejecutivo lo prohibido por ley orgánica."
        ),
        "parametros_extraidos": {
            "reg_vigente": u_rgloc_56["estado"] == "vigente",
            "ley_prohibe_todo_alcohol": ley_prohibe_todo_alcohol,
            "umbral_reglamento_abv_pct": umbral_reg_abv,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


# ---------------------------------------------------------------------------
# FRENTE 2 — Desfase post-reforma (`DR6_01`–`DR6_02`)
# ---------------------------------------------------------------------------


def evaluar_dr6_01_en_vivo(
    u_rglosep_90: dict,
    u_rglosep_92: dict,
    u_rglosep_97: dict,
    u_rglosep_98: dict,
    u_losep_44: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """DR6_01: RGLOSEP arts. 90, 92, 97, 98 asignan sumario administrativo por faltas graves y sanción a la autoridad nominadora vs. Ministerio del Trabajo en LOSEP art. 44."""
    reg_vigs = all(u["estado"] == "vigente" for u in (u_rglosep_90, u_rglosep_92, u_rglosep_97, u_rglosep_98))
    vigs = reg_vigs and u_losep_44["estado"] == "vigente"

    ley_asigna_mdt = bool(
        re.search(r"por\s+el\s+cual\s+el\s+ministerio\s+del\s+trabajo\s+determinar[áa]\s+el\s+cometimiento", u_losep_44["texto"], re.I)
        and re.search(r"si\s+el\s+ministerio\s+del\s+trabajo\s+establece\s+responsabilidades\s+administrativas\s+impondr[áa]", u_losep_44["texto"], re.I)
    )
    reg_asigna_nominadora = bool(
        re.search(r"la\s+autoridad\s+nominadora\s+o\s+su\s+delegado\s+podr[áa]\s+disponer\s+el\s+inicio\s+y\s+sustanciaci[óo]n.*imponer\s+la\s+sanci[óo]n", u_rglosep_90["texto"], re.I)
        and re.search(r"la\s+autoridad\s+nominadora\s+expedir[áa]\s+la\s+respectiva\s+providencia\s+de\s+inicio", u_rglosep_92["texto"], re.I)
        and re.search(r"remitir[áa]\s+a\s+la\s+autoridad\s+nominadora\s+el\s+expediente", u_rglosep_97["texto"], re.I)
        and re.search(r"la\s+autoridad\s+nominadora,\s*mediante\s+providencia,\s*dispondr[áa].*la\s+aplicaci[óo]n\s+de\s+la\s+sanci[óo]n", u_rglosep_98["texto"], re.I)
    )

    organo_ley = 1 if (vigs and ley_asigna_mdt) else 0
    organo_reg = 2 if (vigs and reg_asigna_nominadora) else (1 if vigs else 0)

    # Órgano competente: 1 = Ministerio del Trabajo (externo), 2 = Autoridad nominadora (entidad empleadora)
    s_coh = z3.Solver()
    org = z3.Int("organo_sancionador_sumario")
    s_coh.add(z3.Or(org == 1, org == 2))
    if vigs and ley_asigna_mdt:
        s_coh.add(org == 1)
    if vigs and reg_asigna_nominadora:
        s_coh.add(org == 2)
    res_coh = check_z3(s_coh, "DR6_01.coherencia")

    s_wit = z3.Solver()
    w_ley = z3.Int("organo_losep_art44")
    w_reg = z3.Int("organo_rglosep_90_98")
    s_wit.add(w_ley == organo_ley)
    s_wit.add(w_reg == organo_reg)
    s_wit.add(w_ley != 0, w_reg != 0, w_ley != w_reg)
    res_wit = check_z3(s_wit, "DR6_01.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "organo_losep_art44": m.eval(w_ley, model_completion=True).as_long(),
            "organo_rglosep_90_98": m.eval(w_reg, model_completion=True).as_long(),
            "etiqueta_1": "Ministerio del Trabajo",
            "etiqueta_2": "Autoridad nominadora de la entidad empleadora",
        }

    cert = bool(vigs and ley_asigna_mdt and reg_asigna_nominadora and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_90 = copy.deepcopy(u_rglosep_90)
        mut_98 = copy.deepcopy(u_rglosep_98)
        mut_90["texto"] = "Periodo.- El Ministerio del Trabajo sustanciará el sumario administrativo conforme al artículo 44 de la LOSEP."
        mut_98["texto"] = "De la sanción.- El Ministerio del Trabajo resolverá e impondrá la sanción correspondiente."
        m_ev = evaluar_dr6_01_en_vivo(mut_90, u_rglosep_92, u_rglosep_97, mut_98, u_losep_44, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en DR6_01: {m_ev}",
        )
        mut_res = {
            "escenario": "Alinear RGLOSEP arts. 90 y 98 a la competencia exclusiva del Ministerio del Trabajo (LOSEP art. 44)",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "DR6_01",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": u_rglosep_90["reglamento"],
        "articulo_reglamento": u_rglosep_90["id"],
        "ley_madre": u_losep_44["norma"],
        "articulo_ley": u_losep_44["id"],
        "resumen": (
            "LOSEP art. 44 (reformado en 2017 y vigente tras Sentencia CC 52-25-IN/25) asigna en "
            "exclusiva al Ministerio del Trabajo la sustanciación del sumario administrativo por "
            "faltas graves y la imposición de la sanción disciplinaria (sin perjuicio de la potestad "
            "de la autoridad nominadora para faltas leves bajo LOSEP art. 42); pero RGLOSEP arts. 90, "
            "92, 97 y 98 (restituidos en su texto pre-2017 por Sentencia CC 52-25-IN/25, R.O. E.C. 96, "
            "03-10-2025) mantienen la potestad de sustanciar y sancionar el sumario en la autoridad nominadora."
        ),
        "parametros_extraidos": {
            "reg_vigente": reg_vigs,
            "organo_ley": organo_ley,
            "organo_reg": organo_reg,
            "ley_asigna_ministerio_trabajo": ley_asigna_mdt,
            "reg_asigna_autoridad_nominadora": reg_asigna_nominadora,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_dr6_02_en_vivo(
    u_rlrti_242: dict,
    u_rlrti_241: dict,
    u_rlrti_249: dict,
    u_lrti_90: dict,
    u_lrti_37: dict,
    u_lrti_93: dict,
    u_lrti_94: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """DR6_02: RLRTI art. 242 impone tarifa única 44,4 % y arts. 241/249 remiten a LRTI arts. 93/94 derogados, frente a LRTI arts. 90 y 37 (25 %)."""
    reg_vigs = all(u["estado"] == "vigente" for u in (u_rlrti_242, u_rlrti_241, u_rlrti_249))
    vigs_act = reg_vigs and u_lrti_90["estado"] == "vigente" and u_lrti_37["estado"] == "vigente"
    derogados_93_94 = u_lrti_93["estado"] == "derogado" and u_lrti_94["estado"] == "derogado"

    m_ley_37 = re.search(r"aplicar[áa]n\s+la\s+tarifa\s+del\s+(\d+)\s*%\s+sobre\s+su\s+base\s+imponible", u_lrti_37["texto"], re.I)
    ley_ir_dec = int(m_ley_37.group(1)) * 10 if m_ley_37 else 0  # 250 (= 25.0 %)
    ley_90_remite_general = bool(
        re.search(r"pagar[áa]n\s+el\s+impuesto\s+a\s+la\s+renta\s+de\s+conformidad\s+con\s+esta\s+ley", u_lrti_90["texto"], re.I)
    )

    m_reg_242 = re.search(r"tarifa\s+(?:[úu]nica|general)\s+del\s+(\d+)[.,](\d+)\s*%", u_rlrti_242["texto"], re.I)
    reg_ir_dec = int(m_reg_242.group(1)) * 10 + int(m_reg_242.group(2)) if m_reg_242 else 0  # 444 (= 44.4 %)
    reg_cita_93 = bool(re.search(r"art\.?\s*93\s+de\s+la\s+ley\s+de\s+r[ée]gimen\s+tributario\s+interno", u_rlrti_241["texto"], re.I))
    reg_cita_94 = bool(re.search(r"art\.?\s*94\s+de\s+la\s+ley\s+de\s+r[ée]gimen\s+tributario\s+interno", u_rlrti_249["texto"], re.I))

    s_coh = z3.Solver()
    tarifa_dec = z3.Int("tarifa_ir_contratista_decimas_pct")
    if vigs_act and ley_90_remite_general and ley_ir_dec > 0:
        s_coh.add(tarifa_dec == ley_ir_dec)
    if vigs_act and reg_ir_dec > 0:
        s_coh.add(tarifa_dec == reg_ir_dec)
    res_coh = check_z3(s_coh, "DR6_02.coherencia")

    s_wit = z3.Solver()
    w_ley = z3.Int("tarifa_lrti_art37_decimas")
    w_reg = z3.Int("tarifa_rlrti_art242_decimas")
    w_exceso = z3.Int("sobretasa_decimas_pct")
    w_rem_der = z3.Bool("remisiones_vigentes_a_arts_93_94_derogados")
    s_wit.add(w_ley == ley_ir_dec, w_reg == reg_ir_dec)
    s_wit.add(w_ley > 0, w_reg > w_ley)
    s_wit.add(w_exceso == w_reg - w_ley)
    s_wit.add(w_rem_der == z3.BoolVal(derogados_93_94 and reg_cita_93 and reg_cita_94))
    s_wit.add(w_rem_der)
    res_wit = check_z3(s_wit, "DR6_02.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        ex_dec = m.eval(w_exceso, model_completion=True).as_long()
        testigo = {
            "tarifa_lrti_art37_pct": f"{ley_ir_dec / 10:.1f}",
            "tarifa_rlrti_art242_pct": f"{reg_ir_dec / 10:.1f}",
            "sobretasa_puntos_porcentuales": f"{ex_dec / 10:.1f}",
            "remisiones_vigentes_a_arts_93_94_derogados": bool(z3.is_true(m.eval(w_rem_der, model_completion=True))),
        }

    cert = bool(
        vigs_act and derogados_93_94 and ley_90_remite_general and reg_cita_93 and reg_cita_94
        and res_coh == "UNSAT" and res_wit == "SAT"
    )
    mut_res = None
    if ejecutar_mutacion:
        mut_242 = copy.deepcopy(u_rlrti_242)
        mut_242["texto"] = "Tarifas aplicables.- A la base imponible se aplicará la tarifa general del 25.0% del artículo 37 de la LRTI."
        m_ev = evaluar_dr6_02_en_vivo(
            mut_242, u_rlrti_241, u_rlrti_249, u_lrti_90, u_lrti_37, u_lrti_93, u_lrti_94, ejecutar_mutacion=False
        )
        check_req(
            m_ev["parametros_extraidos"]["reg_ir_decimas"] == 250
            and m_ev["z3"]["coherencia"] == "SAT"
            and m_ev["z3"]["testigo"] == "UNSAT"
            and not m_ev["certificado"],
            f"Mutación negativa falló en DR6_02: {m_ev}",
        )
        mut_res = {
            "escenario": "Alinear tarifa de RLRTI art. 242 de 44,4 % a la tarifa general de 25,0 % (LRTI arts. 90 y 37)",
            "reg_ir_decimas_mutado": m_ev["parametros_extraidos"]["reg_ir_decimas"],
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "DR6_02",
        "frente": "Frente 2 — Desfase post-reforma",
        "reglamento": u_rlrti_242["reglamento"],
        "articulo_reglamento": u_rlrti_242["id"],
        "ley_madre": u_lrti_90["norma"],
        "articulo_ley": u_lrti_90["id"],
        "resumen": (
            "LRTI art. 90 somete a las contratistas de prestación de servicios hidrocarburíferos a la "
            "tarifa general societaria de LRTI art. 37 (25 %, o 28 % con recargo de +3 pp por paraísos "
            "fiscales), estando expresamente derogados los antiguos arts. 93 y 94 (la DT 5ª-2 de LRTI "
            "es estrictamente residual para contratos previos como Bloque 10); sin embargo, RLRTI art. 242 "
            "(vigente al 15-06-2026 con alcance general y permanente) mantiene la «tarifa única del 44.4%» "
            "(+19,4 pp sobre 25 %), mientras RLRTI arts. 241 y 249 remiten a los derogados LRTI arts. 93 y 94."
        ),
        "parametros_extraidos": {
            "reg_vigente": reg_vigs,
            "ley_ir_decimas": ley_ir_dec,
            "reg_ir_decimas": reg_ir_dec,
            "ley_90_remite_general": ley_90_remite_general,
            "reg_cita_art93_derogado": reg_cita_93,
            "reg_cita_art94_derogado": reg_cita_94,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


# ---------------------------------------------------------------------------
# FRENTE 3 — Remisiones reglamentarias rotas (`RR6_01`–`RR6_04`)
# ---------------------------------------------------------------------------


def evaluar_rr6_01_en_vivo(
    u_rlrti_173: dict,
    u_lrti_9_1: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """RR6_01: RLRTI art. 173 remite operativamente al incentivo del LRTI art. 9-1 (derogado)."""
    reg_vig = u_rlrti_173["estado"] == "vigente"
    ley_der = u_lrti_9_1["estado"] == "derogado"
    cita_9_1 = bool(re.search(r"incentivo\s+previsto\s+en\s+el\s+art[íi]culo\s+9\.1\s+de\s+la\s+ley\s+de\s+r[ée]gimen\s+tributario\s+interno", u_rlrti_173["texto"], re.I))

    s_coh = z3.Solver()
    art_9_1_vigente = z3.Bool("lrti_art9_1_vigente")
    if reg_vig and cita_9_1:
        s_coh.add(art_9_1_vigente)
    if ley_der:
        s_coh.add(z3.Not(art_9_1_vigente))
    res_coh = check_z3(s_coh, "RR6_01.coherencia")

    s_wit = z3.Solver()
    w_reg_exige = z3.Bool("rlrti_art173_exige_art9_1")
    w_dest_der = z3.Bool("lrti_art9_1_derogado")
    s_wit.add(w_reg_exige == z3.BoolVal(reg_vig and cita_9_1))
    s_wit.add(w_dest_der == z3.BoolVal(ley_der))
    s_wit.add(w_reg_exige, w_dest_der)
    res_wit = check_z3(s_wit, "RR6_01.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "rlrti_art173_exige_art9_1": bool(z3.is_true(m.eval(w_reg_exige, model_completion=True))),
            "lrti_art9_1_derogado": bool(z3.is_true(m.eval(w_dest_der, model_completion=True))),
        }

    cert = bool(reg_vig and ley_der and cita_9_1 and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_ley = copy.deepcopy(u_lrti_9_1)
        mut_ley["estado"] = "vigente"
        m_ev = evaluar_rr6_01_en_vivo(u_rlrti_173, mut_ley, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en RR6_01: {m_ev}",
        )
        mut_res = {
            "escenario": "Mutar estado de LRTI art. 9-1 a vigente en copia profunda",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "RR6_01",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": u_rlrti_173["reglamento"],
        "articulo_reglamento": u_rlrti_173["id"],
        "ley_madre": u_lrti_9_1["norma"],
        "articulo_ley": u_lrti_9_1["id"],
        "resumen": (
            "RLRTI art. 173 (actualizado al 15-06-2026) condiciona la habilitación de sociedades "
            "nuevas en la cadena exportadora para devolución de IVA a que realicen inversiones "
            "«para acceder al incentivo previsto en el artículo 9.1 de la Ley de Régimen Tributario "
            "Interno», norma expresamente derogada por el art. 32 de la Ley Orgánica para el "
            "Desarrollo Económico y Sostenibilidad Fiscal (2021, cuya DT 12ª solo preservó "
            "inversiones previas con contratos o cronogramas ya cerrados)."
        ),
        "parametros_extraidos": {
            "reg_vigente": reg_vig,
            "ley_art9_1_derogado": ley_der,
            "cita_art9_1_presente": cita_9_1,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_rr6_02_en_vivo(
    u_rgcop_179: dict,
    u_comf_dd: dict,
    slugs_420: set[str],
    ejecutar_mutacion: bool = True,
) -> dict:
    """RR6_02: RGCOPLAFIP art. 179 somete las inversiones externas del BCE al Título III de la derogada Ley de Régimen Monetario y Banco del Estado."""
    reg_vig = u_rgcop_179["estado"] == "vigente"
    comf_vig = u_comf_dd["estado"] == "vigente"
    cita_lrmbe = bool(re.search(r"t[íi]tulo\s+iii\s+de\s+la\s+ley\s+de\s+r[ée]gimen\s+monetario\s+y\s+banco\s+del\s+estado", u_rgcop_179["texto"], re.I))
    comf_deroga_lrmbe = bool(re.search(r"ley\s+org[áa]nica\s+de\s+r[ée]gimen\s+monetario\s+y\s+banco\s+del\s+estado", u_comf_dd["texto"], re.I))
    ausente_en_420 = not any("regimen-monetario" in s for s in slugs_420)

    s_coh = z3.Solver()
    lrmbe_vigente = z3.Bool("ley_regimen_monetario_vigente")
    if reg_vig and cita_lrmbe:
        s_coh.add(lrmbe_vigente)
    if comf_vig and comf_deroga_lrmbe and ausente_en_420:
        s_coh.add(z3.Not(lrmbe_vigente))
    res_coh = check_z3(s_coh, "RR6_02.coherencia")

    s_wit = z3.Solver()
    w_cita = z3.Bool("rgcoplafip_art179_remite_titulo3_lrmbe")
    w_der = z3.Bool("comf_dd_unica_deroga_lrmbe")
    w_aus = z3.Bool("ausente_del_catalogo_420")
    s_wit.add(w_cita == z3.BoolVal(reg_vig and cita_lrmbe))
    s_wit.add(w_der == z3.BoolVal(comf_vig and comf_deroga_lrmbe))
    s_wit.add(w_aus == z3.BoolVal(ausente_en_420))
    s_wit.add(w_cita, w_der, w_aus)
    res_wit = check_z3(s_wit, "RR6_02.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "rgcoplafip_art179_remite_titulo3_lrmbe": bool(z3.is_true(m.eval(w_cita, model_completion=True))),
            "comf_dd_unica_deroga_lrmbe": bool(z3.is_true(m.eval(w_der, model_completion=True))),
            "ausente_del_catalogo_420": bool(z3.is_true(m.eval(w_aus, model_completion=True))),
        }

    cert = bool(reg_vig and comf_vig and cita_lrmbe and comf_deroga_lrmbe and ausente_en_420 and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rgcop_179)
        mut_reg["texto"] = "Inversión de recursos públicos en el extranjero.- Se sujetará al Código Orgánico Monetario y Financiero."
        m_ev = evaluar_rr6_02_en_vivo(mut_reg, u_comf_dd, slugs_420, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en RR6_02: {m_ev}",
        )
        mut_res = {
            "escenario": "Actualizar RGCOPLAFIP art. 179 para remitir al COMF vigente en lugar de la derogada LRMBE",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "RR6_02",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": u_rgcop_179["reglamento"],
        "articulo_reglamento": u_rgcop_179["id"],
        "ley_madre": u_comf_dd["norma"],
        "articulo_ley": u_comf_dd["id"],
        "resumen": (
            "RGCOPLAFIP art. 179 (actualizado al 19-01-2026) ordena realizar la inversión de activos "
            "internacionales del BCE en el extranjero «de acuerdo con lo previsto en el Título III de "
            "la Ley de Régimen Monetario y Banco del Estado», ley expresamente derogada en su totalidad "
            "por el num. 16 de la Disposición Derogatoria Única del COMF (2014) y ausente del corpus 420."
        ),
        "parametros_extraidos": {
            "reg_vigente": reg_vig,
            "cita_titulo3_lrmbe": cita_lrmbe,
            "comf_deroga_lrmbe": comf_deroga_lrmbe,
            "ausente_en_420": ausente_en_420,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_rr6_03_en_vivo(
    u_rglocge_67: dict,
    u_coip_dd1: dict,
    u_coip_dr1: dict,
    u_coip_234: dict,
    ejecutar_mutacion: bool = True,
) -> dict:
    """RR6_03: RGLOCGE art. 67 concuerda su facultad de control con el derogado art. 234 del Código Penal, desplazado en COIP art. 234 a acceso ilícito a sistemas informáticos."""
    vigs = all(u["estado"] == "vigente" for u in (u_rglocge_67, u_coip_dd1, u_coip_dr1, u_coip_234))

    cita_cp_234 = bool(re.search(r"concuerdan\s+con\s+el\s+art[íi]culo\s+234\s+del\s+c[óo]digo\s+penal", u_rglocge_67["texto"], re.I))
    coip_deroga_cp = bool(re.search(r"der[óo]guese\s+el\s+c[óo]digo\s+penal", u_coip_dd1["texto"], re.I))
    coip_dr1_sustituye = bool(re.search(r"c[óo]digo\s+penal.*c[óo]digo\s+org[áa]nico\s+integral\s+penal", u_coip_dr1["texto"], re.I))
    coip_234_es_ciberdelito = bool(
        re.search(r"sistema\s+inform[áa]tico\s+o\s+sistema\s+telem[áa]tico", u_coip_234["texto"], re.I)
        and not re.search(r"contralor[íi]a|auditor[íi]a|impedimento\s+al\s+control|desacato", u_coip_234["texto"], re.I)
    )

    # Z3 coherencia: dominio exigido (1 = control gubernamental / negativa de información) vs. destino COIP art. 234 (2 = ciberdelito)
    s_coh = z3.Solver()
    cp_vigente = z3.Bool("codigo_penal_1971_vigente")
    dom = z3.Int("dominio_art234")
    if vigs and cita_cp_234:
        s_coh.add(z3.Or(cp_vigente, dom == 1))
    if vigs and coip_deroga_cp:
        s_coh.add(z3.Not(cp_vigente))
    if vigs and coip_dr1_sustituye and coip_234_es_ciberdelito:
        s_coh.add(dom == 2)
    res_coh = check_z3(s_coh, "RR6_03.coherencia")

    s_wit = z3.Solver()
    w_der = z3.Bool("codigo_penal_derogado_coip_dd1")
    w_desplazado = z3.Bool("coip_art234_desplazado_a_ciberdelito")
    s_wit.add(w_der == z3.BoolVal(vigs and cita_cp_234 and coip_deroga_cp))
    s_wit.add(w_desplazado == z3.BoolVal(vigs and coip_dr1_sustituye and coip_234_es_ciberdelito))
    s_wit.add(w_der, w_desplazado)
    res_wit = check_z3(s_wit, "RR6_03.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "codigo_penal_derogado_coip_dd1": bool(z3.is_true(m.eval(w_der, model_completion=True))),
            "coip_art234_desplazado_a_ciberdelito": bool(z3.is_true(m.eval(w_desplazado, model_completion=True))),
        }

    cert = bool(vigs and cita_cp_234 and coip_deroga_cp and coip_dr1_sustituye and coip_234_es_ciberdelito and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rglocge_67)
        mut_reg["texto"] = re.sub(
            r",\s*que\s+concuerdan\s+con\s+el\s+art[íi]culo\s+234\s+del\s+C[óo]digo\s+Penal",
            "",
            mut_reg["texto"],
            flags=re.I,
        )
        m_ev = evaluar_rr6_03_en_vivo(mut_reg, u_coip_dd1, u_coip_dr1, u_coip_234, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en RR6_03: {m_ev}",
        )
        mut_res = {
            "escenario": "Suprimir en RGLOCGE art. 67 la concordancia rota con el art. 234 del derogado Código Penal",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "RR6_03",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": u_rglocge_67["reglamento"],
        "articulo_reglamento": u_rglocge_67["id"],
        "ley_madre": u_coip_234["norma"],
        "articulo_ley": u_coip_234["id"],
        "resumen": (
            "RGLOCGE art. 67 (actualizado al 03-10-2025) funda la concordancia coercitiva de obtención "
            "de información de la Contraloría en el «artículo 234 del Código Penal» (cuerpo derogado "
            "por COIP DD 1ª); y aun aplicando la sustitución nominal genérica de COIP DR 1ª, la cita "
            "aterriza en el vigente COIP art. 234 («acceso no consentido a un sistema informático»), "
            "tipo penal de ciberdelito ajeno al control gubernamental."
        ),
        "parametros_extraidos": {
            "reg_vigente": u_rglocge_67["estado"] == "vigente",
            "cita_cp_234": cita_cp_234,
            "coip_deroga_cp": coip_deroga_cp,
            "coip_dr1_sustituye": coip_dr1_sustituye,
            "coip_234_es_ciberdelito": coip_234_es_ciberdelito,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def evaluar_rr6_04_en_vivo(
    u_rlrti_39: dict,
    u_coa_dd2: dict,
    slugs_420: set[str],
    ejecutar_mutacion: bool = True,
) -> dict:
    """RR6_04: RLRTI art. 39 remite las traducciones de soportes contables a la derogada Ley de Modernización del Estado (COA DD 2ª)."""
    reg_vig = u_rlrti_39["estado"] == "vigente"
    coa_vig = u_coa_dd2["estado"] == "vigente"
    cita_lme = bool(re.search(r"de\s+conformidad\s+con\s+la\s+ley\s+de\s+modernizaci[óo]n\s+del\s+estado", u_rlrti_39["texto"], re.I))
    coa_deroga_lme = bool(re.search(r"der[óo]gase\s+la\s+ley\s+de\s+modernizaci[óo]n\s+del\s+estado", u_coa_dd2["texto"], re.I))
    ausente_en_420 = not any("modernizacion-del-estado" in s for s in slugs_420)

    s_coh = z3.Solver()
    lme_vigente = z3.Bool("ley_modernizacion_estado_vigente")
    if reg_vig and cita_lme:
        s_coh.add(lme_vigente)
    if coa_vig and coa_deroga_lme and ausente_en_420:
        s_coh.add(z3.Not(lme_vigente))
    res_coh = check_z3(s_coh, "RR6_04.coherencia")

    s_wit = z3.Solver()
    w_cita = z3.Bool("rlrti_art39_remite_ley_modernizacion")
    w_der = z3.Bool("coa_dd2_deroga_ley_modernizacion")
    w_aus = z3.Bool("ausente_del_catalogo_420")
    s_wit.add(w_cita == z3.BoolVal(reg_vig and cita_lme))
    s_wit.add(w_der == z3.BoolVal(coa_vig and coa_deroga_lme))
    s_wit.add(w_aus == z3.BoolVal(ausente_en_420))
    s_wit.add(w_cita, w_der, w_aus)
    res_wit = check_z3(s_wit, "RR6_04.testigo")
    testigo = None
    if res_wit == "SAT":
        m = s_wit.model()
        testigo = {
            "rlrti_art39_remite_ley_modernizacion": bool(z3.is_true(m.eval(w_cita, model_completion=True))),
            "coa_dd2_deroga_ley_modernizacion": bool(z3.is_true(m.eval(w_der, model_completion=True))),
            "ausente_del_catalogo_420": bool(z3.is_true(m.eval(w_aus, model_completion=True))),
        }

    cert = bool(reg_vig and coa_vig and cita_lme and coa_deroga_lme and ausente_en_420 and res_coh == "UNSAT" and res_wit == "SAT")
    mut_res = None
    if ejecutar_mutacion:
        mut_reg = copy.deepcopy(u_rlrti_39)
        mut_reg["texto"] = re.sub(
            r"de\s+conformidad\s+con\s+la\s+Ley\s+de\s+Modernizaci[óo]n\s+del\s+Estado",
            "de conformidad con el Código Orgánico Administrativo",
            mut_reg["texto"],
            flags=re.I,
        )
        m_ev = evaluar_rr6_04_en_vivo(mut_reg, u_coa_dd2, slugs_420, ejecutar_mutacion=False)
        check_req(
            m_ev["z3"]["coherencia"] == "SAT" and m_ev["z3"]["testigo"] == "UNSAT" and not m_ev["certificado"],
            f"Mutación negativa falló en RR6_04: {m_ev}",
        )
        mut_res = {
            "escenario": "Actualizar RLRTI art. 39 para remitir al COA vigente en lugar de la derogada Ley de Modernización",
            "coherencia_mutada": m_ev["z3"]["coherencia"],
            "testigo_mutado": m_ev["z3"]["testigo"],
            "certificado_mutado": m_ev["certificado"],
        }

    return {
        "id": "RR6_04",
        "frente": "Frente 3 — Remisiones reglamentarias rotas",
        "reglamento": u_rlrti_39["reglamento"],
        "articulo_reglamento": u_rlrti_39["id"],
        "ley_madre": u_coa_dd2["norma"],
        "articulo_ley": u_coa_dd2["id"],
        "resumen": (
            "RLRTI art. 39 (actualizado al 15-06-2026) faculta al SRI a exigir traducciones de "
            "documentos soporte contables «de conformidad con la Ley de Modernización del Estado, "
            "sin perjuicio de las sanciones pertinentes», ley expresamente derogada por la "
            "Disposición Derogatoria Segunda del COA (2017) y ausente del catálogo 420/420."
        ),
        "parametros_extraidos": {
            "reg_vigente": reg_vig,
            "cita_ley_modernizacion": cita_lme,
            "coa_deroga_ley_modernizacion": coa_deroga_lme,
            "ausente_en_420": ausente_en_420,
        },
        "z3": {"coherencia": res_coh, "testigo": res_wit, "modelo_testigo": testigo},
        "mutacion_negativa": mut_res,
        "certificado": cert,
    }


def construir_auditoria_z3(root: pathlib.Path) -> dict:
    huella_normas, huella_420, normas, norma_map, articulos, art_map, idx_map, est_counts = (
        af6a.cargar_corpus_y_indices(root)
    )
    slugs_420 = set(norma_map.keys())

    catalogo, reg_lists, reg_art_map, reg_idx_map, reg_est_counts, huella_cat, huella_reg_arts = cargar_reglamentos(root)
    cat_map = {r["slug"]: r for r in catalogo}

    (
        ids_178,
        clave_a_ids_178,
        claves_desc_177,
        reg_desc_177,
        claves_desc_5abcd,
        claves_desc_6a,
        claves_desc_6b,
        meta_dedup,
    ) = cargar_178_historicos_y_272_descartes(root, normas)

    telemetria = barrer_telemetria_reglamentos(catalogo, reg_lists, art_map)

    # Evaluación en vivo de los 9 hallazgos certificados
    r_uv1 = evaluar_uv6_01_en_vivo(
        reg_art_map["reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-329"],
        art_map["ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-82"],
        art_map["ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-38"],
        art_map["constitucion-de-la-republica-del-ecuador"]["art-425"],
        art_map["constitucion-de-la-republica-del-ecuador"]["art-147"],
    )
    r_uv1["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-329"],
        reg_idx_map, cat_map, r"ni\s+cumplir[áa]n\s+con\s+las\s+cl[áa]usulas\s+obligatorias",
    )
    r_uv1["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-82"], idx_map, norma_map, r"se\s+estipular[áa]\s+obligatoriamente"),
        _enriquecer_ancla_ley(art_map["ley-organica-del-sistema-nacional-de-contratacion-publica"]["art-38"], idx_map, norma_map, r"procedimientos\s+precontractuales"),
        _enriquecer_ancla_ley(art_map["constitucion-de-la-republica-del-ecuador"]["art-425"], idx_map, norma_map, r"orden\s+jer[áa]rquico"),
        _enriquecer_ancla_ley(art_map["constitucion-de-la-republica-del-ecuador"]["art-147"], idx_map, norma_map, r"sin\s+contravenirlas\s+ni\s+alterarlas"),
    ]

    r_uv2 = evaluar_uv6_02_en_vivo(
        reg_art_map["reglamento-a-la-ley-organica-de-la-defensoria-publica"]["art-58"],
        art_map["ley-organica-de-la-defensoria-publica"]["art-25"],
        art_map["ley-organica-de-la-defensoria-publica"]["art-26"],
        art_map["ley-organica-de-la-defensoria-publica"]["art-27"],
        art_map["constitucion-de-la-republica-del-ecuador"]["art-76"],
        art_map["constitucion-de-la-republica-del-ecuador"]["art-132"],
    )
    r_uv2["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-a-la-ley-organica-de-la-defensoria-publica"]["art-58"],
        reg_idx_map, cat_map, r"b\)\s*Suspensi[óo]n\s+temporal",
    )
    r_uv2["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-organica-de-la-defensoria-publica"]["art-25"], idx_map, norma_map, r"faltas\s+leves\s+y\s+graves"),
        _enriquecer_ancla_ley(art_map["ley-organica-de-la-defensoria-publica"]["art-26"], idx_map, norma_map, r"infracciones\s+leves"),
        _enriquecer_ancla_ley(art_map["ley-organica-de-la-defensoria-publica"]["art-27"], idx_map, norma_map, r"plazo\s+de\s+treinta"),
        _enriquecer_ancla_ley(art_map["constitucion-de-la-republica-del-ecuador"]["art-76"], idx_map, norma_map, r"tipificado\s+en\s+la\s+ley"),
        _enriquecer_ancla_ley(art_map["constitucion-de-la-republica-del-ecuador"]["art-132"], idx_map, norma_map, r"tipificar\s+infracciones"),
    ]

    r_uv3 = evaluar_uv6_03_en_vivo(
        reg_art_map["reglamento-general-a-la-ley-organica-de-comunicacion"]["art-56"],
        art_map["ley-organica-de-comunicacion"]["art-94"],
    )
    r_uv3["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-general-a-la-ley-organica-de-comunicacion"]["art-56"],
        reg_idx_map, cat_map, r"no\s+sobrepasen\s+el\s+5%",
    )
    r_uv3["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-organica-de-comunicacion"]["art-94"], idx_map, norma_map, r"de\s+bebidas\s+alcoh[óo]licas"),
    ]

    r_dr1 = evaluar_dr6_01_en_vivo(
        reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-90"],
        reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-92"],
        reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-97"],
        reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-98"],
        art_map["ley-organica-del-servicio-publico"]["art-44"],
    )
    r_dr1["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-90"],
        reg_idx_map, cat_map, r"autoridad\s+nominadora",
    )
    r_dr1["anclas_reglamento_adicionales"] = [
        _enriquecer_ancla_reg(reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-92"], reg_idx_map, cat_map, r"autoridad\s+nominadora"),
        _enriquecer_ancla_reg(reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-97"], reg_idx_map, cat_map, r"autoridad\s+nominadora"),
        _enriquecer_ancla_reg(reg_art_map["reglamento-general-a-la-ley-organica-del-servicio-publico"]["art-98"], reg_idx_map, cat_map, r"autoridad\s+nominadora"),
    ]
    r_dr1["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-organica-del-servicio-publico"]["art-44"], idx_map, norma_map, r"Ministerio\s+del\s+Trabajo"),
    ]

    r_dr2 = evaluar_dr6_02_en_vivo(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-242"],
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-241"],
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-249"],
        art_map["ley-de-regimen-tributario-interno"]["art-90"],
        art_map["ley-de-regimen-tributario-interno"]["art-37"],
        art_map["ley-de-regimen-tributario-interno"]["art-93"],
        art_map["ley-de-regimen-tributario-interno"]["art-94"],
    )
    r_dr2["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-242"],
        reg_idx_map, cat_map, r"44\.4%",
    )
    r_dr2["anclas_reglamento_adicionales"] = [
        _enriquecer_ancla_reg(reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-241"], reg_idx_map, cat_map, r"Art\.\s*93"),
        _enriquecer_ancla_reg(reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-249"], reg_idx_map, cat_map, r"Art\.\s*94"),
    ]
    r_dr2["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-de-regimen-tributario-interno"]["art-90"], idx_map, norma_map, r"conformidad\s+con\s+esta\s+Ley"),
        _enriquecer_ancla_ley(art_map["ley-de-regimen-tributario-interno"]["art-37"], idx_map, norma_map, r"tarifa\s+del\s+25%"),
        _enriquecer_ancla_ley(art_map["ley-de-regimen-tributario-interno"]["art-93"], idx_map, norma_map, r"Derogado"),
        _enriquecer_ancla_ley(art_map["ley-de-regimen-tributario-interno"]["art-94"], idx_map, norma_map, r"Derogado"),
    ]

    r_rr1 = evaluar_rr6_01_en_vivo(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-173"],
        art_map["ley-de-regimen-tributario-interno"]["art-9-1"],
    )
    r_rr1["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-173"],
        reg_idx_map, cat_map, r"art[íi]culo\s+9\.1",
    )
    r_rr1["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["ley-de-regimen-tributario-interno"]["art-9-1"], idx_map, norma_map, r"Derogado"),
    ]

    r_rr2 = evaluar_rr6_02_en_vivo(
        reg_art_map["reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas"]["art-179"],
        art_map["codigo-organico-monetario-y-financiero"]["disposicion-derogatoria-unica"],
        slugs_420,
    )
    r_rr2["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas"]["art-179"],
        reg_idx_map, cat_map, r"R[ée]gimen\s+Monetario",
    )
    r_rr2["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["codigo-organico-monetario-y-financiero"]["disposicion-derogatoria-unica"], idx_map, norma_map, r"R[ée]gimen\s+Monetario"),
    ]

    r_rr3 = evaluar_rr6_03_en_vivo(
        reg_art_map["reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado"]["art-67"],
        art_map["codigo-organico-integral-penal"]["disposicion-derogatoria-primera"],
        art_map["codigo-organico-integral-penal"]["disposicion-reformatoria-primera"],
        art_map["codigo-organico-integral-penal"]["art-234"],
    )
    r_rr3["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado"]["art-67"],
        reg_idx_map, cat_map, r"art[íi]culo\s+234\s+del\s+C[óo]digo\s+Penal",
    )
    r_rr3["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["codigo-organico-integral-penal"]["disposicion-derogatoria-primera"], idx_map, norma_map, r"C[óo]digo\s+Penal"),
        _enriquecer_ancla_ley(art_map["codigo-organico-integral-penal"]["disposicion-reformatoria-primera"], idx_map, norma_map, r"C[óo]digo\s+Penal"),
        _enriquecer_ancla_ley(art_map["codigo-organico-integral-penal"]["art-234"], idx_map, norma_map, r"sistema\s+inform[áa]tico"),
    ]

    r_rr4 = evaluar_rr6_04_en_vivo(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-39"],
        art_map["codigo-organico-administrativo"]["disposicion-derogatoria-segunda"],
        slugs_420,
    )
    r_rr4["ancla_reglamento"] = _enriquecer_ancla_reg(
        reg_art_map["reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno"]["art-39"],
        reg_idx_map, cat_map, r"Modernizaci[óo]n\s+del\s+Estado",
    )
    r_rr4["anclas_ley"] = [
        _enriquecer_ancla_ley(art_map["codigo-organico-administrativo"]["disposicion-derogatoria-segunda"], idx_map, norma_map, r"Modernizaci[óo]n\s+del\s+Estado"),
    ]

    hallazgos = [r_uv1, r_uv2, r_uv3, r_dr1, r_dr2, r_rr1, r_rr2, r_rr3, r_rr4]
    for h in hallazgos:
        check_req(h["certificado"], f"Hallazgo {h['id']} no certificó en vivo: {h}")

    verificar_dedup_178_y_272(
        hallazgos,
        ids_178,
        clave_a_ids_178,
        claves_desc_177,
        reg_desc_177,
        claves_desc_5abcd,
        claves_desc_6a,
        claves_desc_6b,
    )

    descartes_out = []
    for d in DESCARTES_6C_ESPEC:
        u_reg = reg_art_map[d["reglamento"]][d["articulo_reglamento"]]
        u_ley = art_map[d["ley_madre"]][d["articulo_ley"]]
        descartes_out.append(
            {
                **d,
                "estado_reglamento": u_reg["estado"],
                "indice_reglamento": reg_idx_map[d["reglamento"]][d["articulo_reglamento"]],
                "estado_ley": u_ley["estado"],
                "indice_corpus": idx_map[d["ley_madre"]][d["articulo_ley"]],
                "extracto_verbatim": af6a.recortar_verbatim(u_reg["texto"], 240),
            }
        )

    n_f1 = sum(1 for h in hallazgos if h["id"].startswith("UV6_"))
    n_f2 = sum(1 for h in hallazgos if h["id"].startswith("DR6_"))
    n_f3 = sum(1 for h in hallazgos if h["id"].startswith("RR6_"))
    check_req((n_f1, n_f2, n_f3) == (3, 2, 4), f"Desglose inesperado de frentes 6C: {(n_f1, n_f2, n_f3)}")

    return {
        "bloque": "Fase 6C — Leyes (420) vs. Reglamentos Generales Vigentes (16)",
        "z3_version": z3.get_version_string(),
        "corpus": {
            "total_normas": len(normas),
            "total_unidades": sum(est_counts.values()),
            "estados_unidades": est_counts,
            "huella_normas_jsonl": huella_normas,
            "huella_articulos_420": huella_420,
        },
        "reglamentos": {
            "total_reglamentos": len(catalogo),
            "total_unidades": sum(reg_est_counts.values()),
            "estados_unidades": reg_est_counts,
            "huella_catalogo_jsonl": huella_cat,
            "huella_articulos_reglamentos": huella_reg_arts,
            "inventario": [
                {
                    "slug": r["slug"],
                    "titulo": r["titulo"],
                    "ley_madre_slug": r["ley_madre_slug"],
                    "decreto_ejecutivo": r["decreto_ejecutivo"],
                    "ro_origen": r["ro_origen"],
                    "ultima_reforma": r["ultima_reforma"],
                    "ultima_reforma_ro": r["ultima_reforma_ro"],
                    "total_unidades": r["total_unidades"],
                    "sha256_articulos": r["sha256_articulos"][:12],
                }
                for r in catalogo
            ],
        },
        "telemetria_barrido_reglamentos": telemetria,
        "resumen": {
            "errores_previos_acumulados": 178,
            "nuevos_frente1_ultra_vires": n_f1,
            "nuevos_frente2_desfase_post_reforma": n_f2,
            "nuevos_frente3_remisiones_rotas": n_f3,
            "total_nuevos_fase6c": len(hallazgos),
            "total_acumulado_certificado": 178 + len(hallazgos),
            "descartes_documentados_fase6c": len(descartes_out),
            "descartes_historicos_previos": 272,
            "total_descartes_acumulados": 272 + len(descartes_out),
        },
        "deduplicacion": meta_dedup,
        "hallazgos": hallazgos,
        "candidatos_descartados": descartes_out,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Auditor Z3 Fase 6C — Leyes vs. Reglamentos Generales Vigentes.")
    parser.add_argument("--verificar", action="store_true", help="Verifica determinismo byte a byte del JSON.")
    args = parser.parse_args(argv)

    resultado = construir_auditoria_z3(ROOT)
    serializado = json.dumps(resultado, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(OUT_JSON.exists(), f"Falta {OUT_JSON}; ejecute sin --verificar.")
        actual = OUT_JSON.read_text(encoding="utf-8")
        check_req(actual == serializado, f"{OUT_JSON} difiere de la regeneración determinista.")
        print(
            f"OK verificación determinista Fase 6C: {resultado['resumen']['total_nuevos_fase6c']} hallazgos "
            f"(acumulado {resultado['resumen']['total_acumulado_certificado']}), "
            f"{resultado['resumen']['descartes_documentados_fase6c']} descartes."
        )
        return 0

    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(serializado, encoding="utf-8")
    print(
        f"Generado {OUT_JSON.relative_to(ROOT)}: {resultado['resumen']['total_nuevos_fase6c']} nuevos errores "
        f"(F1={resultado['resumen']['nuevos_frente1_ultra_vires']}, "
        f"F2={resultado['resumen']['nuevos_frente2_desfase_post_reforma']}, "
        f"F3={resultado['resumen']['nuevos_frente3_remisiones_rotas']}; "
        f"acumulado={resultado['resumen']['total_acumulado_certificado']}), "
        f"{resultado['resumen']['descartes_documentados_fase6c']} descartes."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
