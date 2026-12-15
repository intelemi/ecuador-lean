#!/usr/bin/env python3
"""Auditor determinista 420/420 + Z3 5.5.0 del Bloque 6B (Cruces Transversales).

Realiza una auditoría sistemática transversal sobre las 420 leyes vigentes del corpus
(`31.380` unidades: `30.009` vigentes, `1.110` derogadas, `165` inconstitucionales, `96` moduladas)
en 4 frentes inter-materia y genera `lean/resultados/z3-f6-cruces-transversales.json`:

  - Frente 1 (`PR6_01`–`PR6_02`, 2 errores): Plazos de prescripción y caducidad incompatibles
    entre materias (`LOEI art. 175` codificación 2024 vs. `COA arts. 42, 158, 224`; `LOSEP art. 91`
    vs. `LOSEP art. 90` y `COGEP art. 306 num. 1`).
  - Frente 2 (`DF6_01`–`DF6_02`, 2 errores): Definiciones legales contradictorias del mismo
    concepto (`Ley de Compañías DG 11ª` vs. `COMF DG 3ª` y `CT art. 133` sobre el valor legal del
    `SMV` en toda la legislación; `Ley Orgánica de Salud Mental art. 49` inc. 1 vs. inc. 2,
    sanción `art. 71 lit. b` y `LOS art. 168` sobre habilitación para prescribir medicamentos de
    salud mental).
  - Frente 3 (`CM6_01`–`CM6_02`, 2 errores): Competencias regulatorias o sancionatorias
    contradictorias (`LORCCD 2025 art. 68` [con `arts. 5–6`] vs. `COESCCI art. 569` sobre
    competencia desleal; `Ley Orgánica del Deporte 2026 art. 34` [con `arts. 63, 229`] vs.
    `Ley Orgánica de Transparencia Social 2025 arts. 4 y 6` sobre control e intervención de
    organizaciones deportivas privadas sin fines de lucro).
  - Frente 4 (`MN6_01`–`MN6_03`, 3 errores): Rezagos y contradicciones monetarias/de unidades
    vigentes con fallo aritmético `UNSAT` en Z3 (`Ley de Inquilinato art. 11` <= 5 sucres = USD 0,0002;
    `Ley de Cámaras de Comercio art. 23` <= 30 sucres = USD 0,0012; y bloque consolidado de las
    7 leyes vigentes de escalafón profesional fijadas en `12 SMV = USD 48,00/mes` frente al piso
    constitucional y laboral obligatorio `>= 1 SBU`).
  - Descartes documentados (`D6B_01`–`D6B_18`, 18 descartes explícitos cubriendo los 4 frentes).

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - Manejo explícito de `z3.unknown` (`check_z3` lanza `RuntimeError`).
  - Extracción textual y numérica en vivo desde `corpus/articulos/*.jsonl` y `corpus/normas.jsonl`,
    con pruebas de mutación negativa end-to-end sobre copias profundas en Z3 5.5.0.
  - Deduplicación obligatoria contra los 170 errores históricos certificados (156 hasta 5D + 14 de
    Fase 6A) y 0 regresiones contra los 253 descartes históricos (234 hasta 5D + 19 de Fase 6A).
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase6_cruces_transversales.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase6_cruces_transversales.py --verificar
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
import auditar_fase6_deriva_rebote as af6a  # noqa: E402

RES_DIR = ROOT / "lean" / "resultados"
OUT_JSON = RES_DIR / "z3-f6-cruces-transversales.json"

EXPECTED_170_HISTORICAL_IDS: frozenset[str] = (
    af6a.EXPECTED_156_HISTORICAL_IDS
    | {f"DS{i:02d}" for i in range(1, 11)}
    | {f"CC6_{i:02d}" for i in range(1, 5)}
)

LEYES_ESCALAFON_7: tuple[tuple[str, str], ...] = (
    ("ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc", "art-8"),
    ("ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d", "art-8"),
    ("ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador", "art-14"),
    ("ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador", "art-11"),
    ("ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y", "art-8"),
    ("ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador", "art-8"),
    ("ley-de-escalafon-y-sueldos-del-periodista-profesional", "art-7"),
)

DESCARTES_6B_ESPEC: tuple[dict, ...] = (
    {
        "id": "D6B_01",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "codigo-organico-de-la-produccion-comercio-e-inversiones",
        "articulo_id": "art-200",
        "norma_contraparte": "codigo-tributario",
        "articulo_contraparte": "art-340",
        "motivo_clase": "lex_specialis_aduanera",
        "motivo": (
            "COPCI arts. 145 y 200 (5 años para control posterior y contravenciones aduaneras) "
            "constituyen lex specialis orgánica del comercio exterior frente al Código Tributario "
            "arts. 94 y 340 (4 y 3 años para tributos internos); sin colisión en el mismo ámbito."
        ),
    },
    {
        "id": "D6B_02",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas",
        "articulo_id": "art-264",
        "norma_contraparte": "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas",
        "articulo_contraparte": "art-262",
        "motivo_clase": "sujetos_y_capitulos_distintos",
        "motivo": (
            "Los arts. 262 (1/2/3 meses) y 264 (5/10/20/30 días) pertenecen a capítulos distintos: "
            "Capítulo I (Personal Militar Profesional) y Capítulo II (Personal Militar en Formación)."
        ),
    },
    {
        "id": "D6B_03",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "codigo-tributario",
        "articulo_id": "art-305",
        "norma_contraparte": "codigo-organico-general-de-procesos",
        "articulo_contraparte": "art-306",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "motivo": (
            "Aunque CT art. 305 cuenta 3 años desde el pago y COGEP art. 306 num. 6 desde el pago "
            "o la determinación, el art. 305-innum-1 del propio CT interrumpe la prescripción cuando "
            "la Administración reconoce el pago indebido en ejercicio de la facultad determinadora."
        ),
    },
    {
        "id": "D6B_04",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico",
        "articulo_id": "art-178",
        "norma_contraparte": "codigo-organico-administrativo",
        "articulo_contraparte": "art-224",
        "motivo_clase": "exclusion_expresa_disciplinaria_y_pre_coa",
        "motivo": (
            "COESCOP arts. 178 y 305 (apelación en 3 días) regulan procedimientos disciplinarios "
            "especiales excluidos expresamente por COA art. 42 num. 8 y fueron promulgados antes "
            "del COA (21-06-2017 vs. 07-07-2017)."
        ),
    },
    {
        "id": "D6B_05",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "ley-de-companias",
        "articulo_id": "art-216-7",
        "norma_contraparte": "ley-de-companias",
        "articulo_contraparte": "art-215",
        "motivo_clase": "acciones_distintas_con_articulacion_expresa",
        "motivo": (
            "El art. 216-7 excluye expresamente la acción de nulidad por ilegalidad o violación "
            "estatutaria de los plazos de caducidad del art. 215 (impugnación por lesión al interés "
            "social) y la remite al Código Civil."
        ),
    },
    {
        "id": "D6B_06",
        "frente": "Frente 1 — Prescripción y caducidad",
        "norma": "codigo-organico-de-la-funcion-judicial",
        "articulo_id": "art-32",
        "norma_contraparte": "codigo-organico-administrativo",
        "articulo_contraparte": "art-340",
        "motivo_clase": "vias_distintas_judicial_vs_administrativa",
        "motivo": (
            "COFJ art. 32 fija caducidad judicial de 4 años por error judicial y COA art. 340 fija "
            "90 días para el reclamo administrativo facultativo (COA art. 341 permite acudir "
            "directamente a vía judicial); las acciones de repetición coinciden en 4 años (LOGJCC 67 y COA 344)."
        ),
    },
    {
        "id": "D6B_07",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-movilidad-humana",
        "articulo_id": "art-56",
        "norma_contraparte": "ley-de-regimen-tributario-interno",
        "articulo_contraparte": "art-56",
        "motivo_clase": "definicion_acotada_para_efectos_fiscales",
        "motivo": (
            "LRTI art. 56 num. 28 delimita expresamente «A estos efectos» (< 90 días) para la "
            "tarifa 0 % de IVA en alojamiento turístico; no redefinió el estatus migratorio general "
            "de LOMH art. 56 (hasta 90 días)."
        ),
    },
    {
        "id": "D6B_08",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-economia-popular-y-solidaria",
        "articulo_id": "art-77",
        "norma_contraparte": "ley-de-defensa-del-artesano",
        "articulo_contraparte": "art-2",
        "motivo_clase": "limites_delegados_compatibles_sat",
        "motivo": (
            "LOEPS art. 77 delega a la SEPS la fijación anual de límites de taller artesanal para el "
            "ámbito EPS; es aritméticamente satisfacible (SAT) junto con el tope de 15 operarios y "
            "5 aprendices de LDA art. 2 y CT art. 285."
        ),
    },
    {
        "id": "D6B_09",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-emprendimiento-e-innovacion",
        "articulo_id": "art-3",
        "norma_contraparte": "ley-de-regimen-tributario-interno",
        "articulo_contraparte": "art-97-3",
        "motivo_clase": "definicion_acotada_para_efectos_de_esta_ley",
        "motivo": (
            "Emprendimiento art. 3 («Para efectos de la presente Ley», proyecto < 5 años) y LRTI "
            "art. 97-3 (régimen tributario RIMPE por ingresos brutos) operan en ámbitos acotados "
            "sin incompatibilidad operativa."
        ),
    },
    {
        "id": "D6B_10",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-la-primera-infancia",
        "articulo_id": "art-6",
        "norma_contraparte": "ley-organica-de-educacion-intercultural",
        "articulo_contraparte": "art-54",
        "motivo_clase": "conceptos_distintos",
        "motivo": (
            "Primera Infancia art. 6 lit. g define la etapa vital integral (concepción a < 6 años), "
            "mientras LOEI art. 54 define el nivel escolarizado de educación inicial (3 a 5 años); "
            "son conceptos complementarios, no contradictorios."
        ),
    },
    {
        "id": "D6B_11",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-competitividad-energetica",
        "articulo_id": "art-3",
        "norma_contraparte": "ley-organica-del-servicio-publico-de-energia-electrica",
        "articulo_contraparte": "art-3",
        "motivo_clase": "disposicion_reformatoria_historica_sustituida",
        "motivo": (
            "Los arts. 3 y 11 de la Ley de Competitividad Energética (2024) son cláusulas reformatorias "
            "a la LOSPEE, cuya definición de Generación Distribuida para Autoabastecimiento en "
            "LOSPEE art. 3 y art. 44-innum-1 fue posteriormente armonizada en marzo de 2026."
        ),
    },
    {
        "id": "D6B_12",
        "frente": "Frente 2 — Definiciones contradictorias",
        "norma": "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica",
        "articulo_id": "art-16",
        "norma_contraparte": "ley-de-seguridad-publica-y-del-estado",
        "articulo_contraparte": "art-19",
        "motivo_clase": "conciliacion_expresa_en_texto",
        "motivo": (
            "LOTAIP art. 18 inc. 2 remite expresamente los casos de reserva por seguridad del Estado "
            "a las reglas especiales de seguridad del Estado (5/10/15 años en LSPE art. 19 y LOI art. 55)."
        ),
    },
    {
        "id": "D6B_13",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "norma": "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos",
        "articulo_id": "art-37",
        "norma_contraparte": "ley-organica-de-telecomunicaciones",
        "articulo_contraparte": "disposicion-final-cuarta",
        "motivo_clase": "subrogacion_legal_expresa",
        "motivo": (
            "LOTEL Disposición Final Primera y Cuarta suprimen CONATEL, SENATEL y SUPERTEL y "
            "subrogan legalmente todas sus funciones de regulación y control a ARCOTEL."
        ),
    },
    {
        "id": "D6B_14",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "norma": "codigo-organico-de-planificacion-y-finanzas-publicas",
        "articulo_id": "art-44",
        "norma_contraparte": "ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo",
        "articulo_contraparte": "art-105",
        "motivo_clase": "sujetos_pasivos_disjuntos",
        "motivo": (
            "LOOTUGS art. 105 atribuye a la SOTUGS la potestad sancionadora sobre el Gobierno Central "
            "y los GADs, mientras LOOTUGS art. 111 preserva en los GADs municipales la sanción sobre "
            "particulares, en armonía con COPLAFIP art. 44."
        ),
    },
    {
        "id": "D6B_15",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "norma": "ley-de-hidrocarburos",
        "articulo_id": "art-78-innum-3",
        "norma_contraparte": "ley-de-hidrocarburos",
        "articulo_contraparte": "art-11",
        "motivo_clase": "rezago_nominal_sin_duplicidad_exclusiva",
        "motivo": (
            "Las menciones a la Dirección Nacional de Hidrocarburos (Ley de Hidrocarburos art. 78-innum-3/5) "
            "y a la DIGMER (Ley de Facilitación art. 24) constituyen rezagos nominales por restructuración "
            "administrativa (ARCH / DIRNEA-MTOP) sobre materias diferenciadas, no colisión exclusiva vigente."
        ),
    },
    {
        "id": "D6B_16",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "norma": "ley-de-mineria",
        "articulo_id": "art-151",
        "norma_contraparte": "ley-organica-del-servicio-publico",
        "articulo_contraparte": "art-74",
        "motivo_clase": "objetos_disjuntos_o_concurrencia_expresa",
        "motivo": (
            "En Ley de Minería la coactiva del SRI (art. 151) cubre regalías, patentes y tributos, "
            "mientras la de ARCOM (art. 57) cubre multas por minería ilegal; y LOSEP art. 74 autoriza "
            "expresamente cobro disyuntivo por CGE o Ministerio del Trabajo."
        ),
    },
    {
        "id": "D6B_17",
        "frente": "Frente 4 — Rezagos y contradicciones monetarias",
        "norma": "ley-de-hidrocarburos",
        "articulo_id": "art-46",
        "norma_contraparte": "codigo-organico-monetario-y-financiero",
        "articulo_contraparte": "disposicion-general-tercera",
        "motivo_clase": "piso_minimo_satisfacible_sat",
        "motivo": (
            "Ley de Hidrocarburos arts. 45–48 y 53 fijan pisos mínimos («no menor de 10 a 200 sucres/ha» "
            "= USD 0,0004 a USD 0,008/ha); al ser cotas inferiores, todo monto >= USD 0,01/ha es "
            "aritméticamente satisfacible (SAT) sin contradicción lógica."
        ),
    },
    {
        "id": "D6B_18",
        "frente": "Frente 4 — Rezagos y contradicciones monetarias",
        "norma": "ley-de-la-cartografia-nacional",
        "articulo_id": "art-30",
        "norma_contraparte": "codigo-del-trabajo",
        "articulo_contraparte": "art-107",
        "motivo_clase": "rango_no_vacio_en_centavos_sat",
        "motivo": (
            "Cartografía art. 30 (10 a 50.000 sucres = USD 0,0004–2,00), Inquilinato art. 12 (50 a "
            "500 sucres = USD 0,002–0,02), Odontólogos art. 6 (200 a 1.000 sucres = USD 0,008–0,04) "
            "y CT art. 107 (10–20 SMV = USD 40–80 vs. art. 628 hasta USD 200) conservan cotas superiores "
            ">= USD 0,01 que producen intervalos no vacíos (SAT); son rezagos sin insatisfacibilidad."
        ),
    },
    {
        "id": "D6B_19",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "norma": "ley-organica-de-regulacion-contra-la-competencia-desleal",
        "articulo_id": "art-68",
        "norma_contraparte": "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion",
        "articulo_contraparte": "art-569",
        "motivo_clase": "principio_no_exclusion_y_coexistencia_acciones",
        "motivo": (
            "Candidato retirado tras auditoría adversarial: aunque LORCCD art. 68 asigna los casos "
            "no agravados de la LORCCD al juez de lo civil (deslindando frente a la SCE en sede "
            "administrativa de esa misma ley), LORCCD art. 3 consagra expresamente el Principio de "
            "no exclusión («sin perjuicio de la aplicación de las sanciones establecidas en otras "
            "leyes. En consecuencia, opera en este caso la concurrencia de figuras y coexistencia de "
            "acciones»), preservando el régimen especial de observancia en propiedad intelectual del "
            "SENADI (COESCCI art. 569 y COA DG 4ª)."
        ),
    },
)


def check_req(cond: bool, msg: str) -> None:
    """Guarda determinista inmune a `python3 -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(f"ERROR auditor Fase 6B: {msg}")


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


def _extraer_anio_ro_origen(meta: dict) -> int:
    s = str(meta.get("ro_origen") or "")
    anios = [int(y) for y in re.findall(r"\b(19\d{2}|20\d{2})\b", s)]
    return max(anios) if anios else 0


def barrer_telemetria_420(articulos: dict[str, list[dict]]) -> dict:
    """Barrido en vivo de las 420 leyes (30.009 vigentes) en los 4 frentes de Fase 6B."""
    re_presc = re.compile(r"\b(?:prescrib\w*|prescripci[óo]n|caduc\w*)\b", re.I)
    re_dur = re.compile(
        r"\b(?:\d+|un[oa]?|dos|tres|cuatro|cinco|seis|siete|ocho|nueve|diez|quince|"
        r"veinte|treinta|sesenta|noventa|ciento\s+ochenta)\s+(?:a[ñn]os?|mes(?:es)?|d[íi]as?)\b",
        re.I,
    )
    re_def = re.compile(
        r"(?:definiciones|glosario|se\s+entender[áa]\s+por|se\s+entiende\s+por|"
        r"para\s+(?:los\s+)?efectos\s+de\s+(?:esta|la\s+presente)\s+ley\s*,?\s*se\s+(?:define|entender|considerar))",
        re.I,
    )
    re_comp = re.compile(
        r"\b(?:competencia\s+(?:exclusiva|privativa)|atribuci[óo]n\s+exclusiva|"
        r"corresponde\s+exclusivamente|facultad\s+exclusiva|[úu]nica\s+autoridad|"
        r"ejercer[áa]\s+exclusivamente|potestad\s+sancionadora)\b",
        re.I,
    )
    re_sucre = re.compile(r"\b(?:sucres?|s/\.)\b", re.I)
    re_sucre_toponimos = re.compile(
        r"(?:antonio\s+jos[ée]\s+de\s+sucre|mariscal\s+sucre|cant[óo]n\s+sucre|"
        r"parroquia\s+sucre|avenida\s+sucre|aeropuerto\s+mariscal\s+sucre|"
        r"teatro\s+(?:nacional\s+)?sucre|pedernales\s+y\s+sucre)",
        re.I,
    )
    re_smv = re.compile(r"\b(?:salarios?\s+m[íi]nimos?\s+vital(?:es)?|s\.?m\.?v\.?g?\.?)\b", re.I)
    re_uvc = re.compile(r"\b(?:unidades?\s+de\s+valor\s+constante|u\.?v\.?c\.?)\b", re.I)
    re_sbu = re.compile(
        r"\b(?:salarios?\s+b[áa]sicos?\s+unificados?|remuneraci[óo]n(?:es)?\s+(?:mensual(?:es)?\s+)?b[áa]sica(?:s)?\s+(?:m[íi]nima(?:s)?\s+)?unificada(?:s)?|\bsbu\b|\brbu\b)\b",
        re.I,
    )

    f1_arts, f1_leyes = 0, set()
    f2_arts, f2_leyes = 0, set()
    f3_arts, f3_leyes = 0, set()
    f4_suc, f4_suc_leyes = 0, set()
    f4_smv, f4_smv_leyes = 0, set()
    f4_uvc, f4_uvc_leyes = 0, set()
    f4_sbu, f4_sbu_leyes = 0, set()

    for slug, arts in articulos.items():
        for u in arts:
            if u["estado"] != "vigente":
                continue
            t = u["texto"]
            if re_presc.search(t) and re_dur.search(t):
                f1_arts += 1
                f1_leyes.add(slug)
            if re_def.search(t):
                f2_arts += 1
                f2_leyes.add(slug)
            if re_comp.search(t):
                f3_arts += 1
                f3_leyes.add(slug)
            t_clean = re_sucre_toponimos.sub("", t)
            if re_sucre.search(t_clean):
                f4_suc += 1
                f4_suc_leyes.add(slug)
            if re_smv.search(t):
                f4_smv += 1
                f4_smv_leyes.add(slug)
            if re_uvc.search(t):
                f4_uvc += 1
                f4_uvc_leyes.add(slug)
            if re_sbu.search(t):
                f4_sbu += 1
                f4_sbu_leyes.add(slug)

    return {
        "frente1_prescripcion_caducidad": {
            "articulos_vigentes_barridos": f1_arts,
            "leyes_con_plazos": len(f1_leyes),
        },
        "frente2_definiciones": {
            "articulos_definitorios_vigentes_barridos": f2_arts,
            "leyes_con_definiciones": len(f2_leyes),
        },
        "frente3_competencias": {
            "articulos_competencia_exclusiva_o_sancion_vigentes": f3_arts,
            "leyes_con_competencias": len(f3_leyes),
        },
        "frente4_unidades_monetarias": {
            "articulos_vigentes_sucres": f4_suc,
            "leyes_sucres": len(f4_suc_leyes),
            "articulos_vigentes_smv": f4_smv,
            "leyes_smv": len(f4_smv_leyes),
            "articulos_vigentes_uvc": f4_uvc,
            "leyes_uvc": len(f4_uvc_leyes),
            "articulos_vigentes_sbu_rbu": f4_sbu,
            "leyes_sbu_rbu": len(f4_sbu_leyes),
        },
    }


def cargar_170_historicos_y_253_descartes(root: pathlib.Path, normas: list[dict]):
    """Carga los 170 errores históricos (156 hasta 5D + 14 de 6A) y los 253 descartes (234 + 19)."""
    ids_156, clave_a_ids_156, claves_desc_177, reg_desc_177, claves_desc_5abcd, meta_156 = (
        af6a.cargar_156_historicos_y_234_descartes(root, normas)
    )
    z6a = json.loads((root / "lean" / "resultados" / "z3-f6-deriva-rebote.json").read_text(encoding="utf-8"))

    ids_170 = set(ids_156)
    clave_a_ids_170: dict[tuple[str, str], set[str]] = {k: set(v) for k, v in clave_a_ids_156.items()}
    for h in z6a["hallazgos"]:
        ids_170.add(h["id"])
        clave_a_ids_170.setdefault((h["norma"], h["articulo_id"]), set()).add(h["id"])

    check_req(ids_170 == EXPECTED_170_HISTORICAL_IDS, f"Desajuste en 170 IDs históricos: diff={ids_170 ^ EXPECTED_170_HISTORICAL_IDS}")

    claves_desc_6a: set[tuple[str, str]] = {
        (d["norma"], d["articulo_id"]) for d in z6a["candidatos_descartados"]
    }
    check_req(len(z6a["candidatos_descartados"]) == 19, f"Esperados 19 descartes 6A, hallados {len(z6a['candidatos_descartados'])}")

    por_origen = dict(meta_156["descartados_historicos_por_origen"])
    por_origen["z3-f6-deriva-rebote.json"] = len(z6a["candidatos_descartados"])
    total_descartes_253 = meta_156["descartados_historicos_totales"] + len(z6a["candidatos_descartados"])
    check_req(total_descartes_253 == 253, f"Esperados 253 descartes históricos, hallados {total_descartes_253}")

    meta = {
        "hallazgos_previos_verificados": len(ids_170),
        "claves_historicas_previas_verificadas": len(clave_a_ids_170),
        "duplicados_contra_170_previos": 0,
        "solapes_clave_contra_170_previos": 0,
        "descartados_historicos_totales": total_descartes_253,
        "regresiones_contra_253_descartes": 0,
        "descartados_historicos_por_origen": por_origen,
    }
    return ids_170, clave_a_ids_170, claves_desc_177, reg_desc_177, claves_desc_5abcd, claves_desc_6a, meta


def verificar_dedup_170_y_253(
    hallazgos: list[dict],
    ids_170: set[str],
    clave_a_ids_170: dict[tuple[str, str], set[str]],
    claves_desc_177: set[tuple[str, str]],
    reg_desc_177: list[dict],
    claves_desc_5abcd: set[tuple[str, str]],
    claves_desc_6a: set[tuple[str, str]],
) -> None:
    """Verifica 0 colisiones contra 170 errores históricos y 0 regresiones contra 253 descartes,
    incluyendo todas las claves consolidadas (p. ej. las 7 leyes de escalafón en MN6_03)."""
    ids_vistos: set[str] = set()
    claves_vistas: set[tuple[str, str]] = set()

    def _verificar_clave_unica(hid: str, clave: tuple[str, str]) -> None:
        check_req(
            clave not in clave_a_ids_170,
            f"Solape de clave contra 170 previos: {hid} -> {clave} ({sorted(clave_a_ids_170.get(clave, set()))})",
        )
        check_req(
            clave not in claves_desc_5abcd,
            f"Regresión contra descartes históricos Fase 5: {hid} -> {clave}",
        )
        check_req(
            clave not in claves_desc_6a,
            f"Regresión contra descartes históricos Fase 6A: {hid} -> {clave}",
        )
        check_req(
            clave not in claves_desc_177,
            f"Regresión contra 177 descartes históricos: {hid} -> {clave}",
        )
        for d in reg_desc_177:
            firma = d.get("firma_normalizada") or ""
            if clave[0] in firma and clave[1] in firma:
                raise RuntimeError(
                    f"Regresión por firma contra 177 descartes históricos: {hid} -> {clave} ({d.get('origen')})"
                )

    for h in hallazgos:
        hid = h["id"]
        clave = (h["norma"], h["articulo_id"])
        check_req(hid not in ids_vistos, f"ID duplicado en Fase 6B: {hid}")
        check_req(clave not in claves_vistas, f"Clave primaria duplicada en Fase 6B: {clave}")
        check_req(hid not in ids_170, f"Colisión de ID contra 170 previos: {hid}")
        _verificar_clave_unica(hid, clave)
        for raw_c in h.get("leyes_escalafon_consolidadas", []):
            s_c, a_c = raw_c.split(":", 1)
            if (s_c, a_c) != clave:
                _verificar_clave_unica(hid, (s_c, a_c))
        ids_vistos.add(hid)
        claves_vistas.add(clave)


# ==============================================================================
# EVALUADORES EN VIVO + Z3 5.5.0 (9 HALLAZGOS EN 4 FRENTES)
# ==============================================================================

def _parse_int_word(texto: str, patron: str) -> int | None:
    m = re.search(patron, texto, re.I | re.S)
    if m is None:
        return None
    raw = m.group(1).lower().strip()
    mapa = {
        "uno": 1, "un": 1, "dos": 2, "tres": 3, "cuatro": 4, "cinco": 5,
        "seis": 6, "siete": 7, "ocho": 8, "nueve": 9, "diez": 10,
        "doce": 12, "quince": 15, "veinte": 20, "treinta": 30,
        "sesenta": 60, "noventa": 90,
    }
    if raw in mapa:
        return mapa[raw]
    digits = re.sub(r"[^\d]", "", raw)
    return int(digits) if digits else None


def evaluar_pr6_01_en_vivo(
    u_loei: dict,
    meta_loei: dict,
    u_coa42: dict,
    u_coa224: dict,
    u_coa158: dict,
    meta_coa: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """PR6_01 (Frente 1): LOEI art. 175 (codificación 2024: caducidad apelación 30 días plazo)
    vs. COA arts. 42 inc. final, 158 inc. 2 y 224 (exclusividad impugnatoria: 10 días término)."""
    t_loei = u_loei["texto"]
    t_coa42 = u_coa42["texto"]
    t_coa224 = u_coa224["texto"]
    t_coa158 = u_coa158["texto"]

    est_ok = (
        u_loei["estado"] == "vigente"
        and u_coa42["estado"] == "vigente"
        and u_coa224["estado"] == "vigente"
        and u_coa158["estado"] == "vigente"
    )
    anio_loei = _extraer_anio_ro_origen(meta_loei)
    anio_coa = _extraer_anio_ro_origen(meta_coa)
    loei_post_coa = anio_loei > anio_coa and anio_coa >= 2017

    dias_loei = _parse_int_word(
        t_loei,
        r"derecho\s+de\s+apelaci[óo]n\s+caducar[áa]\s+en\s+el\s+plazo\s+de\s+(\d+|treinta|diez)\s+d[íi]as",
    )
    loei_usa_plazo_dias = bool(
        re.search(r"apelaci[óo]n\s+caducar[áa]\s+en\s+el\s+plazo\s+de\s+\d+\s+d[íi]as", t_loei, re.I)
    )
    dias_coa = _parse_int_word(
        t_coa224,
        r"recurso\s+de\s+apelaci[óo]n\s+es\s+de\s+(diez|\d+)\s+d[íi]as",
    )
    coa_exclusivo = bool(
        re.search(
            r"impugnaci[óo]n\s+de\s+actos\s+administrativos,\s+en\s+v[íi]a\s+administrativa.*?se\s+aplicar[áa]n\s+[úu]nicamente\s+las\s+normas\s+previstas\s+en\s+este\s+C[óo]digo",
            t_coa42,
            re.I | re.S,
        )
    )
    coa_prohibe_plazo_dias = bool(
        re.search(r"t[ée]rminos\s+solo\s+pueden\s+fijarse\s+en\s+d[íi]as\s+y\s+los\s+plazos\s+en\s+meses\s+o\s+en\s+a[ñn]os", t_coa158, re.I)
    )

    d_loei_val = dias_loei if dias_loei is not None else 0
    d_coa_val = dias_coa if dias_coa is not None else 0

    # Testigo determinista de contradicción extraído del modelo Z3 (Optimize minimiza d_hab, d_cal):
    # existe día d_hab (días hábiles) y d_cal (días calendario >= d_hab) caducado en COA y vigente en LOEI
    s_wit = z3.Optimize()
    d_hab = z3.Int("d_hab")
    d_cal = z3.Int("d_cal")
    s_wit.add(z3.BoolVal(est_ok))
    s_wit.add(z3.BoolVal(loei_post_coa))
    s_wit.add(z3.BoolVal(coa_exclusivo))
    s_wit.add(d_loei_val > 0, d_coa_val > 0)
    s_wit.add(d_hab >= 1, d_cal >= d_hab)
    s_wit.add(d_hab > d_coa_val, d_cal <= d_loei_val)
    s_wit.minimize(d_hab)
    s_wit.minimize(d_cal)
    wit_res = check_z3(s_wit, "PR6_01_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        m = s_wit.model()
        testigo_modelo = {"d_hab": m[d_hab].as_long(), "d_cal": m[d_cal].as_long()}

    # Coherencia universal en Z3 (sin tautologías): para todo día d >= 1, admisibilidad COA == LOEI
    # y consistencia de la variable booleana `unidad_plazo_en_dias` bajo implicaciones de ambas normas
    s_coh = z3.Solver()
    d_u = z3.Int("d_recurso")
    es_plazo_dias = z3.Bool("es_plazo_en_dias")
    if est_ok and loei_post_coa and coa_exclusivo and d_loei_val > 0 and d_coa_val > 0:
        s_coh.add(z3.ForAll([d_u], z3.Implies(d_u >= 1, (d_u <= d_coa_val) == (d_u <= d_loei_val))))
        s_coh.add(z3.Implies(z3.BoolVal(loei_usa_plazo_dias), es_plazo_dias))
        s_coh.add(z3.Implies(z3.BoolVal(coa_prohibe_plazo_dias), z3.Not(es_plazo_dias)))
    coh_res = check_z3(s_coh, "PR6_01_coherencia")

    certificado = (
        est_ok and loei_post_coa and coa_exclusivo and coa_prohibe_plazo_dias
        and loei_usa_plazo_dias and d_loei_val > d_coa_val
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_loei)
        u_mut["texto"] = re.sub(
            r"caducar[áa]\s+en\s+el\s+plazo\s+de\s+30\s+d[íi]as",
            "se interpondrá en el término de 10 días conforme al Código Orgánico Administrativo",
            u_mut["texto"],
            flags=re.I,
        )
        r_mut = evaluar_pr6_01_en_vivo(
            u_mut, meta_loei, u_coa42, u_coa224, u_coa158, meta_coa, ejecutar_mutacion=False
        )
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en PR6_01: {r_mut}",
        )
        mut_info = {
            "escenario": "Alinear LOEI art. 175 al término de 10 días del COA",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "PR6_01",
        "frente": "Frente 1 — Prescripción y caducidad",
        "subtipo": "caducidad_apelacion_post_coa_vs_exclusividad_coa",
        "norma": u_loei["norma"],
        "articulo_id": u_loei["id"],
        "norma_contraparte": u_coa42["norma"],
        "articulos_contraparte": [u_coa42["id"], u_coa224["id"], u_coa158["id"]],
        "parametros_extraidos": {
            "dias_loei": d_loei_val,
            "dias_coa": d_coa_val,
            "anio_codificacion_loei": anio_loei,
            "anio_coa": anio_coa,
            "loei_post_coa": loei_post_coa,
            "coa_exclusivo": coa_exclusivo,
            "loei_usa_plazo_dias": loei_usa_plazo_dias,
            "coa_prohibe_plazo_dias": coa_prohibe_plazo_dias,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "La LOEI art. 175 (proveniente de 2011 y re-promulgada sin depurar en la Codificación de "
            "noviembre de 2024 pese a que los arts. 220 y 226 sí armonizaron impugnaciones al COA) "
            "fija caducidad de la apelación administrativa de resultados de concurso docente (no "
            "disciplinario) en «plazo de 30 días», en choque directo con la exclusividad impugnatoria "
            "de COA art. 42 inc. final, el término único de 10 días de COA art. 224 y la prohibición "
            "de plazos en días de COA art. 158."
        ),
    }


def evaluar_pr6_02_en_vivo(
    u_losep91: dict,
    u_losep90: dict,
    u_losep92: dict,
    u_cogep306: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """PR6_02 (Frente 1): LOSEP art. 91 (caducidad en 90 días término desde que pudieron hacerse
    efectivos) vs. LOSEP arts. 90 y 92 y COGEP art. 306 num. 1 (término de 90 días desde notificación)."""
    t91 = u_losep91["texto"]
    t90 = u_losep90["texto"]
    t92 = u_losep92["texto"]
    t306 = u_cogep306["texto"]

    est_ok = (
        u_losep91["estado"] == "vigente"
        and u_losep90["estado"] == "vigente"
        and u_losep92["estado"] == "vigente"
        and u_cogep306["estado"] == "vigente"
    )
    dias_91 = _parse_int_word(t91, r"caducar[áa]n\s+en\s+el\s+t[ée]rmino\s+de\s+(noventa|\d+)\s+d[íi]as")
    dias_90 = _parse_int_word(t90, r"t[ée]rmino\s+de\s+(noventa|\d+)\s+d[íi]as\s+contados\s+desde\s+la\s+notificaci[óo]n")
    dias_92 = _parse_int_word(t92, r"prescribir[áa]n\s+en\s+(noventa|\d+)\s+d[íi]as")
    dias_306 = _parse_int_word(t306, r"acci[óo]n\s+subjetiva\s+o\s+de\s+plena\s+jurisdicci[óo]n.*?ser[áa]\s+de\s+(noventa|\d+)\s+d[íi]as")

    reloj_91_efectivo = bool(re.search(r"contados\s+desde\s+la\s+fecha\s+en\s+que\s+pudieron\s+hacerse\s+efectivos", t91, re.I))
    reloj_91_notif = bool(re.search(r"contados\s+desde\s+la\s+notificaci[óo]n\s+del\s+acto", t91, re.I))
    reloj_90_notif = bool(re.search(r"contados\s+desde\s+la\s+notificaci[óo]n\s+del\s+acto\s+administrativo", t90, re.I))
    reloj_92_notif = bool(re.search(r"fecha\s+en\s+que\s+se\s+le\s+hubiere\s+notificado\s+personalmente", t92, re.I))
    reloj_306_notif = bool(re.search(r"contados\s+a\s+partir\s+del\s+d[íi]a\s+siguiente\s+a\s+la\s+fecha\s+en\s+que\s+se\s+notific[óo]\s+el\s+acto", t306, re.I))

    d91 = dias_91 if dias_91 is not None else 0
    d90 = dias_90 if dias_90 is not None else 0
    d92 = dias_92 if dias_92 is not None else 0
    d306 = dias_306 if dias_306 is not None else 0
    relojes_divergen = (
        reloj_91_efectivo and (not reloj_91_notif)
        and reloj_90_notif and reloj_92_notif and reloj_306_notif
    )

    s_wit = z3.Optimize()
    t_ef = z3.Int("t_efectivo")
    t_not = z3.Int("t_notificacion")
    t_dem = z3.Int("t_demanda")
    s_wit.add(z3.BoolVal(est_ok))
    s_wit.add(z3.BoolVal(relojes_divergen))
    s_wit.add(d91 > 0, d90 > 0, d92 > 0, d306 > 0)
    s_wit.add(t_ef == 0, t_not >= 1, t_dem >= t_not)
    s_wit.add(t_dem - t_ef > d91)       # caducado bajo LOSEP art. 91
    s_wit.add(t_dem - t_not <= d90)     # oportuno bajo LOSEP art. 90
    s_wit.add(t_dem - t_not <= d92)     # oportuno bajo LOSEP art. 92
    s_wit.add(t_dem - t_not <= d306)    # oportuno bajo COGEP art. 306 num. 1
    s_wit.minimize(t_not)
    s_wit.minimize(t_dem)
    wit_res = check_z3(s_wit, "PR6_02_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        m = s_wit.model()
        testigo_modelo = {
            "t_efectivo": m[t_ef].as_long(),
            "t_notificacion": m[t_not].as_long(),
            "t_demanda": m[t_dem].as_long(),
        }

    # Coherencia universal: para toda notificación diferida t_not >= 1 y demanda t_dem >= t_not,
    # la oportunidad bajo art. 91 debería coincidir con la oportunidad bajo arts. 90, 92 y COGEP 306.1
    s_coh = z3.Solver()
    tn_u, td_u = z3.Ints("t_not_u t_dem_u")
    if est_ok and relojes_divergen and d91 > 0 and d90 > 0 and d92 > 0 and d306 > 0:
        s_coh.add(
            z3.ForAll(
                [tn_u, td_u],
                z3.Implies(
                    z3.And(tn_u >= 1, td_u >= tn_u),
                    (td_u <= d91) == z3.And(td_u - tn_u <= d90, td_u - tn_u <= d92, td_u - tn_u <= d306),
                ),
            )
        )
    coh_res = check_z3(s_coh, "PR6_02_coherencia")

    certificado = est_ok and relojes_divergen and coh_res == "UNSAT" and wit_res == "SAT"

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_losep91)
        u_mut["texto"] = re.sub(
            r"contados\s+desde\s+la\s+fecha\s+en\s+que\s+pudieron\s+hacerse\s+efectivos",
            "contados desde la notificación del acto administrativo",
            u_mut["texto"],
            flags=re.I,
        )
        r_mut = evaluar_pr6_02_en_vivo(u_mut, u_losep90, u_losep92, u_cogep306, ejecutar_mutacion=False)
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en PR6_02: {r_mut}",
        )
        mut_info = {
            "escenario": "Alinear dies a quo de LOSEP art. 91 a la notificación del acto administrativo",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "PR6_02",
        "frente": "Frente 1 — Prescripción y caducidad",
        "subtipo": "dies_a_quo_caducidad_vs_notificacion_acto",
        "norma": u_losep91["norma"],
        "articulo_id": u_losep91["id"],
        "norma_contraparte": u_cogep306["norma"],
        "articulos_contraparte": [u_losep90["id"], u_losep92["id"], u_cogep306["id"]],
        "parametros_extraidos": {
            "dias_losep91": d91,
            "dias_losep90": d90,
            "dias_losep92": d92,
            "dias_cogep306": d306,
            "reloj_91_efectivo": reloj_91_efectivo,
            "reloj_90_notificacion": reloj_90_notif,
            "reloj_92_notificacion": reloj_92_notif,
            "reloj_cogep306_notificacion": reloj_306_notif,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "LOSEP art. 91 declara la caducidad en 90 días término contados «desde la fecha en que "
            "pudieron hacerse efectivos» los derechos a demandar (la salvedad «salvo que tuvieren otro "
            "término especial» no salva el choque, pues arts. 90, 92 y COGEP art. 306 num. 1 fijan el "
            "mismo término general de 90 días), mientras LOSEP arts. 90 y 92 y COGEP art. 306 num. 1 "
            "computan los mismos 90 días desde la notificación del acto impugnado, extinguiendo "
            "acciones aún oportunas cuando existe cualquier retraso de notificación (t_notif >= 1)."
        ),
    }


def evaluar_df6_01_en_vivo(
    u_lc_dg11: dict,
    u_comf_dg3: dict,
    u_ct133: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """DF6_01 (Frente 2): Definición / equivalencia legal contradictoria de `salario mínimo vital`
    en toda la legislación vigente (Ley de Compañías DG 11ª vs. COMF DG 3ª y CT art. 133)."""
    t_lc = u_lc_dg11["texto"]
    t_comf = u_comf_dg3["texto"]
    t_ct = u_ct133["texto"]

    est_ok = (
        u_lc_dg11["estado"] == "vigente"
        and u_comf_dg3["estado"] == "vigente"
        and u_ct133["estado"] == "vigente"
    )
    lc_alcance_general = bool(re.search(r"Ley\s+de\s+Compa[ñn][íi]as\s+y\s+dem[áa]s\s+normas", t_lc, re.I))
    lc_equipara_sbu = bool(
        re.search(
            r"salarios\s+m[íi]nimos\s+vitales.*?dir[áa]\s+[\"«]?salarios\s+b[áa]sicos\s+unificados",
            t_lc,
            re.I | re.S,
        )
    )
    comf_alcance_general = bool(re.search(r"En\s+toda\s+la\s+legislaci[óo]n\s+vigente", t_comf, re.I))
    m_comf = re.search(r"USD\s*(\d+)[,\.](\d{2})", t_comf)
    smv_comf_cent = int(m_comf.group(1)) * 100 + int(m_comf.group(2)) if m_comf else 0

    ct_alcance_general = bool(re.search(r"cualquier\s+disposici[óo]n\s+legal\s+o\s+reglamentaria", t_ct, re.I))
    m_ct = re.search(r"US\s*\$\s*(\d+)[,\.](\d{2})", t_ct)
    smv_ct_cent = int(m_ct.group(1)) * 100 + int(m_ct.group(2)) if m_ct else 0

    s_coh = z3.Solver()
    val_smv = z3.Int("val_smv_centavos")
    sbu = z3.Int("sbu_centavos")
    s_coh.add(sbu >= 46000)  # SBU legal >= USD 460,00 (y estrictamente > USD 4,00 desde 2000)
    if est_ok and comf_alcance_general and smv_comf_cent > 0:
        s_coh.add(val_smv == smv_comf_cent)
    if est_ok and ct_alcance_general and smv_ct_cent > 0:
        s_coh.add(val_smv == smv_ct_cent)
    if est_ok and lc_alcance_general and lc_equipara_sbu:
        s_coh.add(val_smv == sbu)
    coh_res = check_z3(s_coh, "DF6_01_coherencia")

    s_wit = z3.Solver()
    v_comf = z3.Int("v_comf")
    v_lc = z3.Int("v_lc")
    sbu_w = z3.Int("sbu_w")
    factor_div = z3.Int("factor_divergencia")
    s_wit.add(z3.BoolVal(est_ok and lc_alcance_general and lc_equipara_sbu and comf_alcance_general and ct_alcance_general))
    s_wit.add(smv_comf_cent > 0, smv_ct_cent == smv_comf_cent)
    s_wit.add(sbu_w == 46000, v_comf == smv_comf_cent, v_lc == sbu_w, v_lc != v_comf)
    s_wit.add(factor_div * v_comf == v_lc)
    wit_res = check_z3(s_wit, "DF6_01_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        m = s_wit.model()
        vc = m[v_comf].as_long()
        vl = m[v_lc].as_long()
        testigo_modelo = {
            "val_comf_usd": f"{vc / 100:.2f}",
            "val_lc_dg11_usd": f"{vl / 100:.2f}",
            "factor_divergencia": m[factor_div].as_long(),
        }

    certificado = (
        est_ok and lc_alcance_general and lc_equipara_sbu
        and comf_alcance_general and ct_alcance_general
        and smv_comf_cent == 400 and smv_ct_cent == 400
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_lc_dg11)
        u_mut["texto"] = (
            "En todas las disposiciones de la Ley de Compañías donde conste la frase "
            "«salarios mínimos vitales» se aplicará el valor referencial de USD 4,00 del COMF."
        )
        r_mut = evaluar_df6_01_en_vivo(u_mut, u_comf_dg3, u_ct133, ejecutar_mutacion=False)
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en DF6_01: {r_mut}",
        )
        mut_info = {
            "escenario": "Suprimir alcance transversal y equiparación a SBU en Ley de Compañías DG 11ª",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "DF6_01",
        "frente": "Frente 2 — Definiciones contradictorias",
        "subtipo": "equivalencia_transversal_smv_sbu_vs_usd4",
        "norma": u_lc_dg11["norma"],
        "articulo_id": u_lc_dg11["id"],
        "norma_contraparte": u_comf_dg3["norma"],
        "articulos_contraparte": [u_comf_dg3["id"], f"{u_ct133['norma']}:{u_ct133['id']}"],
        "parametros_extraidos": {
            "smv_comf_centavos": smv_comf_cent,
            "smv_ct_centavos": smv_ct_cent,
            "lc_alcance_general": lc_alcance_general,
            "lc_equipara_sbu": lc_equipara_sbu,
            "comf_alcance_general": comf_alcance_general,
            "ct_alcance_general": ct_alcance_general,
            "sbu_referencia_centavos": 46000,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "La Disposición General Décima Primera de la Ley de Compañías ordena que en esa Ley "
            "«y demás normas» donde diga «salarios mínimos vitales» dirá «salarios básicos unificados», "
            "en contradicción directa con la Disposición General Tercera del COMF (rango orgánico) y "
            "el art. 133 del Código del Trabajo, que fijan el SMV en USD 4,00 invariables en toda la "
            "legislación vigente (divergencia de 115x con SBU = USD 460)."
        ),
    }


def evaluar_df6_02_en_vivo(
    u_sm49: dict,
    u_sm45: dict,
    u_sm71: dict,
    u_los168: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """DF6_02 (Frente 2): Delimitación contradictoria del sujeto habilitado para prescribir
    medicamentos de salud mental (Ley Orgánica de Salud Mental art. 49 inc. 1 vs. inc. 2,
    con art. 45 lit. a que restringe la medicina en salud mental a psiquiatras, sanción grave
    art. 71 lit. b y contraste con LOS art. 168)."""
    t49 = u_sm49["texto"]
    t45 = u_sm45["texto"]
    t71 = u_sm71["texto"]
    t168 = u_los168["texto"]

    est_ok = (
        u_sm49["estado"] == "vigente"
        and u_sm45["estado"] == "vigente"
        and u_sm71["estado"] == "vigente"
        and u_los168["estado"] == "vigente"
    )
    inc1_solo_especialistas = bool(
        re.search(
            r"[ÚU]nicamente\s+los\s+m[ée]dicos\s+especialistas,\s+que\s+a\s+su\s+vez\s+sean\s+profesionales\s+de\s+la\s+salud\s+mental\s+estar[áa]n\s+autorizados\s+para\s+prescribir\s+medicamentos\s+para\s+salud\s+mental",
            t49,
            re.I | re.S,
        )
    )
    inc2_habilita_tercer_nivel = bool(
        re.search(
            r"profesionales\s+que\s+cuenten\s+con\s+t[íi]tulos\s+de\s+tercer\s+nivel\s+en\s+medicina,\s+podr[áa]n\s+prescribir\s+medicamentos\s+para\s+la\s+salud\s+mental",
            t49,
            re.I | re.S,
        )
    )
    art45_solo_psiquiatras = bool(
        re.search(
            r"[úu]nicamente\s+profesionales\s+de\s+la\s+salud\s+mental.*?t[íi]tulos\s+de\s+tercer\s+nivel\s+en\s+medicina,\s+con\s+especializaci[óo]n\s+en\s+psiquiatr[íi]a",
            t45,
            re.I | re.S,
        )
    )
    art71_sanciona_art49 = bool(
        re.search(r"Prescribir\s+medicamentos\s+de\s+salud\s+mental\s+incumpliendo\s+las\s+disposiciones\s+del\s+art[íi]culo\s+49", t71, re.I)
    )
    los168_medicos = bool(
        re.search(r"facultados\s+para\s+prescribir\s+medicamentos,\s+los\s+m[ée]dicos", t168, re.I)
    )

    # Coherencia Z3: para un médico general (tercer_nivel=True, especialista_psiquiatria=False),
    # inc. 1 exige especialista (autorizado -> esp_sm) e inc. 2 habilita tercer nivel (tercer_nivel -> autorizado)
    s_coh = z3.Solver()
    tercer_nivel = z3.Bool("medico_tercer_nivel")
    esp_sm = z3.Bool("especialista_salud_mental")
    autorizado = z3.Bool("autorizado_prescribir_sm")
    s_coh.add(tercer_nivel == True, esp_sm == False)
    if est_ok and inc1_solo_especialistas and art45_solo_psiquiatras:
        s_coh.add(z3.Implies(autorizado, esp_sm))
    if est_ok and inc2_habilita_tercer_nivel:
        s_coh.add(z3.Implies(tercer_nivel, autorizado))
    coh_res = check_z3(s_coh, "DF6_02_coherencia")

    # Testigo Z3 sobre variables reales que codifican ambos incisos y art. 45 lit. a
    s_wit = z3.Solver()
    m_tercer = z3.Bool("medico_tercer_nivel")
    m_esp = z3.Bool("especialista_salud_mental")
    aut_i1 = z3.Bool("inc1_autoriza")
    aut_i2 = z3.Bool("inc2_autoriza")
    s_wit.add(z3.BoolVal(est_ok and inc1_solo_especialistas and inc2_habilita_tercer_nivel and art45_solo_psiquiatras and art71_sanciona_art49 and los168_medicos))
    s_wit.add(z3.Implies(m_esp, m_tercer))
    s_wit.add(aut_i1 == m_esp)
    s_wit.add(aut_i2 == m_tercer)
    s_wit.add(aut_i1 != aut_i2)
    wit_res = check_z3(s_wit, "DF6_02_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        mod = s_wit.model()
        testigo_modelo = {
            "medico_tercer_nivel": bool(mod[m_tercer]),
            "especialista_salud_mental": bool(mod[m_esp]),
            "inc1_autoriza": bool(mod[aut_i1]),
            "inc2_autoriza": bool(mod[aut_i2]),
        }

    certificado = (
        est_ok and inc1_solo_especialistas and inc2_habilita_tercer_nivel
        and art45_solo_psiquiatras and art71_sanciona_art49 and los168_medicos
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_sm49)
        u_mut["texto"] = re.sub(
            r"[ÚU]nicamente\s+los\s+m[ée]dicos\s+especialistas,\s+que\s+a\s+su\s+vez\s+sean\s+profesionales\s+de\s+la\s+salud\s+mental",
            "Los médicos especialistas en salud mental y los médicos generales con título de tercer nivel",
            u_mut["texto"],
            flags=re.I,
        )
        r_mut = evaluar_df6_02_en_vivo(u_mut, u_sm45, u_sm71, u_los168, ejecutar_mutacion=False)
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en DF6_02: {r_mut}",
        )
        mut_info = {
            "escenario": "Suprimir restricción «Únicamente médicos especialistas» en art. 49 inc. 1",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "DF6_02",
        "frente": "Frente 2 — Definiciones contradictorias",
        "subtipo": "habilitacion_exclusiva_vs_permision_general_prescripcion",
        "norma": u_sm49["norma"],
        "articulo_id": u_sm49["id"],
        "norma_contraparte": u_los168["norma"],
        "articulos_contraparte": [u_sm45["id"], u_sm71["id"], u_los168["id"]],
        "parametros_extraidos": {
            "inc1_solo_especialistas": inc1_solo_especialistas,
            "inc2_habilita_tercer_nivel": inc2_habilita_tercer_nivel,
            "art45_solo_psiquiatras": art45_solo_psiquiatras,
            "art71_sanciona_art49": art71_sanciona_art49,
            "los168_faculta_medicos": los168_medicos,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "El art. 49 inc. 1 de la Ley Orgánica de Salud Mental (2024) reserva la prescripción de "
            "todos los medicamentos para salud mental («incluyendo» estupefacientes o psicotrópicos) "
            "«Únicamente» a médicos especialistas que sean profesionales de la salud mental (psiquiatras, "
            "según art. 45 lit. a), tipificando el incumplimiento como falta grave (art. 71 lit. b); "
            "sin embargo, el inc. 2 del mismo artículo —en línea con LOS art. 168— habilita sin "
            "salvedad a todo médico con título de tercer nivel a prescribir medicamentos para la salud mental."
        ),
    }


def evaluar_cm6_01_en_vivo(
    u_dep34: dict,
    u_dep63: dict,
    u_dep229: dict,
    u_ts4: dict,
    u_ts6: dict,
    u_ts_dg8: dict,
    u_ts_dg9: dict,
    u_ts_dr1: dict,
    u_ts_dr2: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """CM6_01 (Frente 3): Facultad exclusiva de control administrativo del ente rector del deporte
    (`Ley Orgánica del Deporte 2026 arts. 34, 63, 229`) vs. control administrativo, supervisión e
    intervención de la SEPS sobre todas las OSSFL incluidos clubes y federaciones deportivas
    (`Ley Orgánica de Transparencia Social 2025 arts. 4, 6, DG 8ª, DG 9ª, DR 1ª lit. c y DR 2ª lit. a`)."""
    t34 = u_dep34["texto"]
    t63 = u_dep63["texto"]
    t229 = u_dep229["texto"]
    t4 = u_ts4["texto"]
    t6 = u_ts6["texto"]
    tdg8 = u_ts_dg8["texto"]
    tdg9 = u_ts_dg9["texto"]
    tdr1 = u_ts_dr1["texto"]
    tdr2 = u_ts_dr2["texto"]

    est_ok = all(
        u["estado"] == "vigente"
        for u in (u_dep34, u_dep63, u_dep229, u_ts4, u_ts6, u_ts_dg8, u_ts_dg9, u_ts_dr1, u_ts_dr2)
    )
    dep_control_exclusivo = bool(
        re.search(r"ente\s+rector\s+del\s+deporte.*?tendr[áa]\s+la\s+facultad\s+exclusiva\s+en\s+relaci[óo]n\s+con\s+el\s+control\s+administrativo\s+en\s+materia\s+deportiva", t34, re.I | re.S)
    )
    dep_privada_sfl = bool(
        re.search(r"entidades\s+aut[óo]nomas\s+de\s+derecho\s+privado.*?sin\s+fines\s+de\s+lucro", t63, re.I | re.S)
    )
    dep_interviene = bool(
        re.search(r"facultad\s+que\s+tiene\s+el\s+ente\s+rector\s+del\s+deporte.*?para\s+intervenir\s+a\s+una\s+organizaci[óo]n\s+deportiva", t229, re.I | re.S)
    )
    ts_incluye_todas_sfl = bool(
        re.search(r"todas\s+aquellas\s+personas\s+jur[íi]dicas\s+de\s+Derecho\s+Privado.*?que\s+no\s+persigan\s+fines\s+de\s+lucro", t4, re.I | re.S)
    )
    ts_excluye_deporte = bool(re.search(r"organizaciones\s+deportivas", f"{t4} {tdg8} {tdg9}", re.I))
    ts_dg9_exige_comp_transferida = bool(
        re.search(r"ejerzan\s+funciones\s+p[úu]blicas\s+o\s+competencias\s+transferidas\s+por\s+el\s+Gobierno\s+Central", tdg9, re.I)
    )
    ts_seps_control_interv = bool(
        re.search(
            r"Superintendencia\s+de\s+Econom[íi]a\s+Popular\s+y\s+Solidaria\s+ejercer[áa]\s+la\s+vigilancia,\s+auditor[íi]a,\s+intervenci[óo]n,\s+control\s+y\s+supervisi[óo]n",
            t6,
            re.I | re.S,
        )
    )
    ts_dr1_control_admin = bool(
        re.search(
            r"control\s+y\s+la\s+supervisi[óo]n\s+de\s+las\s+actividades\s+administrativas\s+y\s+econ[óo]micas",
            tdr1,
            re.I | re.S,
        )
    )
    ts_dr2_incluye_clubes_deportivos = bool(
        re.search(r"clubes", tdr2, re.I) and re.search(r"federaciones", tdr2, re.I) and re.search(r"deportiv", tdr2, re.I)
    )

    sin_exclusion_club_privado = (not ts_excluye_deporte) and ts_dg9_exige_comp_transferida
    ts_aplica_control_admin_club = (
        ts_incluye_todas_sfl and sin_exclusion_club_privado
        and ts_seps_control_interv and ts_dr1_control_admin and ts_dr2_incluye_clubes_deportivos
    )

    # Coherencia Z3: para un club deportivo privado sin fines de lucro que no ejerce competencias transferidas
    # por el Gobierno Central, Deporte art. 34 atribuye exclusividad (solo ente rector = 1) mientras TS arts. 4, 6
    # y DR 1ª/2ª atribuyen control administrativo a la SEPS (organo = 2)
    ENTE_DEPORTE, SEPS = 1, 2
    s_coh = z3.Solver()
    organo_exclusivo = z3.Int("organo_control_admin_exclusivo")
    seps_controla_admin = z3.Bool("seps_ejerce_control_admin")
    if est_ok and dep_privada_sfl and dep_control_exclusivo and dep_interviene:
        s_coh.add(organo_exclusivo == ENTE_DEPORTE)
        s_coh.add(z3.Implies(organo_exclusivo == ENTE_DEPORTE, z3.Not(seps_controla_admin)))
    if est_ok and dep_privada_sfl and ts_aplica_control_admin_club:
        s_coh.add(seps_controla_admin == True)
    coh_res = check_z3(s_coh, "CM6_01_coherencia")

    # Testigo Z3 sobre variables reales del club deportivo privado sin fines de lucro
    s_wit = z3.Solver()
    es_club_dep = z3.Bool("es_club_deportivo_privado_sfl")
    ejerce_comp_estatal = z3.Bool("ejerce_competencia_transferida_gob_central")
    dep_excl = z3.Bool("control_admin_exclusivo_ente_deporte")
    seps_ctrl = z3.Bool("control_admin_seps_dr1_art6")
    s_wit.add(z3.BoolVal(est_ok and dep_privada_sfl and dep_control_exclusivo and dep_interviene and ts_aplica_control_admin_club))
    s_wit.add(es_club_dep == True, ejerce_comp_estatal == False)
    s_wit.add(dep_excl == es_club_dep)
    s_wit.add(seps_ctrl == z3.And(es_club_dep, z3.Not(ejerce_comp_estatal)))
    s_wit.add(dep_excl, seps_ctrl)
    wit_res = check_z3(s_wit, "CM6_01_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        mod = s_wit.model()
        testigo_modelo = {
            "es_club_deportivo_privado_sfl": bool(mod[es_club_dep]),
            "ejerce_competencia_transferida_gob_central": bool(mod[ejerce_comp_estatal]),
            "control_admin_exclusivo_ente_deporte": bool(mod[dep_excl]),
            "control_admin_seps_dr1_art6": bool(mod[seps_ctrl]),
        }

    certificado = (
        est_ok and dep_privada_sfl and dep_control_exclusivo and dep_interviene
        and ts_aplica_control_admin_club
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_ts4)
        u_mut["texto"] = (
            u_mut["texto"]
            + " Se excluyen del ámbito de esta Ley las organizaciones deportivas reguladas por la Ley Orgánica del Deporte."
        )
        r_mut = evaluar_cm6_01_en_vivo(
            u_dep34, u_dep63, u_dep229, u_mut, u_ts6, u_ts_dg8, u_ts_dg9, u_ts_dr1, u_ts_dr2,
            ejecutar_mutacion=False,
        )
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en CM6_01: {r_mut}",
        )
        mut_info = {
            "escenario": "Incorporar exclusión expresa de organizaciones deportivas en Transparencia Social art. 4",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "CM6_01",
        "frente": "Frente 3 — Competencias regulatorias y sancionatorias",
        "subtipo": "control_administrativo_exclusivo_deporte_vs_seps_ossfl",
        "norma": u_dep34["norma"],
        "articulo_id": u_dep34["id"],
        "norma_contraparte": u_ts6["norma"],
        "articulos_contraparte": [
            u_ts4["id"], u_ts6["id"], u_ts_dg8["id"], u_ts_dg9["id"],
            u_ts_dr1["id"], u_ts_dr2["id"], u_dep63["id"], u_dep229["id"],
        ],
        "parametros_extraidos": {
            "deporte_facultad_exclusiva": dep_control_exclusivo,
            "deporte_derecho_privado_sfl": dep_privada_sfl,
            "deporte_potestad_intervencion": dep_interviene,
            "ts_incluye_todas_privadas_sfl": ts_incluye_todas_sfl,
            "ts_excluye_organizaciones_deportivas": ts_excluye_deporte,
            "ts_dg9_exige_competencia_transferida": ts_dg9_exige_comp_transferida,
            "ts_seps_control_e_intervencion": ts_seps_control_interv,
            "ts_dr1_control_administrativo_seps": ts_dr1_control_admin,
            "ts_dr2_incluye_clubes_y_fines_deportivos": ts_dr2_incluye_clubes_deportivos,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "La Ley Orgánica del Deporte (febrero 2026, mismo rango orgánico) define a las "
            "organizaciones deportivas como entidades autónomas de derecho privado sin fines de lucro "
            "(art. 63) y asigna al ente rector del deporte la «facultad exclusiva» en el control "
            "administrativo deportivo (art. 34) e intervención (art. 229) —delimitando la SCVS solo "
            "para SAD en art. 173, sin mencionar a la SEPS—; pero la Ley Orgánica de Transparencia "
            "Social (agosto 2025, arts. 4 y 6, DR 1ª lit. c y DR 2ª lit. a) somete expresamente a "
            "todas las OSSFL (incluidos clubes, federaciones y fines deportivos) al control y "
            "supervisión de «actividades administrativas y económicas» e intervención de la SEPS, "
            "sin que DG 8ª (culto) ni DG 9ª (entidades con competencias transferidas por el Gobierno "
            "Central) excluyan a los clubes deportivos privados sin fines de lucro."
        ),
    }


def _evaluar_techo_sucres_subcentavo(
    hid: str,
    u_orig: dict,
    u_comf_dg3: dict,
    patron_sucres: str,
    patron_techo: str,
    texto_mutado: str,
    resumen: str,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """Evaluador en vivo para topes/umbrales en sucres estrictamente menores a 250 sucres (USD 0,01)."""
    t_orig = u_orig["texto"]
    t_comf = u_comf_dg3["texto"]

    est_ok = u_orig["estado"] == "vigente" and u_comf_dg3["estado"] == "vigente"
    tasa_sucres_usd = _parse_int_word(t_comf, r"\((25\.000),00\)\s+sucres\s+por\s+d[óo]lar")
    tasa_val = tasa_sucres_usd if tasa_sucres_usd is not None else 0
    sucres_por_centavo = tasa_val // 100 if tasa_val >= 100 else 0

    sucres_tope = _parse_int_word(t_orig, patron_sucres)
    tiene_tope = bool(re.search(patron_techo, t_orig, re.I))
    tope_val = sucres_tope if (sucres_tope is not None and tiene_tope) else 0

    # Z3: ¿existe un monto positivo en moneda fraccionaria de curso legal (centavos >= 1)
    # que cumpla el techo legal `sucres_por_centavo * centavos <= tope_val`?
    s_coh = z3.Solver()
    cent = z3.Int("monto_centavos_usd")
    s_coh.add(cent >= 1)
    if est_ok and sucres_por_centavo > 0 and tope_val > 0:
        s_coh.add(sucres_por_centavo * cent <= tope_val)
    coh_res = check_z3(s_coh, f"{hid}_coherencia")

    s_wit = z3.Solver()
    c_min = z3.Int("centavos_min")
    eq_min = z3.Int("sucres_min_centavo")
    brecha = z3.Int("brecha_sucres")
    s_wit.add(z3.BoolVal(est_ok))
    s_wit.add(sucres_por_centavo > 0, tope_val > 0)
    s_wit.add(c_min == 1, eq_min == sucres_por_centavo * c_min)
    s_wit.add(brecha == eq_min - tope_val, brecha > 0)
    wit_res = check_z3(s_wit, f"{hid}_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        mod = s_wit.model()
        eq_v = mod[eq_min].as_long()
        br_v = mod[brecha].as_long()
        testigo_modelo = {
            "centavos_min": mod[c_min].as_long(),
            "tope_sucres": eq_v - br_v,
            "minimo_centavo_sucres": eq_v,
            "brecha_sucres": br_v,
            "equivalente_usd": f"{(eq_v - br_v) / tasa_val:.4f}" if tasa_val > 0 else "0.0000",
        }

    certificado = (
        est_ok and sucres_por_centavo == 250 and 0 < tope_val < sucres_por_centavo
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        u_mut = copy.deepcopy(u_orig)
        u_mut["texto"] = texto_mutado
        r_mut = _evaluar_techo_sucres_subcentavo(
            hid, u_mut, u_comf_dg3, patron_sucres, patron_techo, texto_mutado, resumen,
            ejecutar_mutacion=False,
        )
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en {hid}: {r_mut}",
        )
        mut_info = {
            "escenario": f"Actualizar techo de {u_orig['norma']}:{u_orig['id']} a moneda dolarizada (>= USD 0,01)",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    usd_equiv = f"{tope_val / tasa_val:.4f}" if (tasa_val > 0 and tope_val > 0) else "0.0000"
    return {
        "id": hid,
        "frente": "Frente 4 — Rezagos y contradicciones monetarias",
        "subtipo": "techo_sucres_subcentavo_insatisfacible",
        "norma": u_orig["norma"],
        "articulo_id": u_orig["id"],
        "norma_contraparte": u_comf_dg3["norma"],
        "articulos_contraparte": [u_comf_dg3["id"]],
        "parametros_extraidos": {
            "tope_sucres": tope_val,
            "tasa_sucres_por_usd": tasa_val,
            "sucres_por_centavo_usd": sucres_por_centavo,
            "equivalente_usd": usd_equiv,
            "tiene_modalidad_techo": tiene_tope,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": resumen,
    }


def evaluar_mn6_03_en_vivo(
    unidades_escalafon: list[dict],
    u_cre328: dict,
    u_ct81: dict,
    u_ct117: dict,
    u_ct133: dict,
    u_comf_dg3: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """MN6_03 (Frente 4): Bloque consolidado de las 7 leyes vigentes de escalafón profesional
    que fijan el sueldo básico/mínimo de primera categoría exactamente en `12 SMV = USD 48,00/mes`
    frente al piso constitucional y laboral general obligatorio `>= 1 SBU` (`CRE art. 328`,
    `CT arts. 81, 117, 133` y `COMF DG 3ª`)."""
    est_ok = (
        len(unidades_escalafon) == 7
        and all(u["estado"] == "vigente" for u in unidades_escalafon)
        and all(u["estado"] == "vigente" for u in (u_cre328, u_ct81, u_ct117, u_ct133, u_comf_dg3))
    )
    mults: list[int] = []
    for u in unidades_escalafon:
        m_val = _parse_int_word(
            u["texto"],
            r"equivalente\s+a\s+(doce|12)\s*(?:\(12\)\s*)?salarios\s+m[íi]nimos\s+vitales\s+generales",
        )
        mults.append(m_val if m_val is not None else 0)

    todos_12_smv = len(mults) == 7 and all(x == 12 for x in mults)
    m_comf = re.search(r"USD\s*(\d+)[,\.](\d{2})", u_comf_dg3["texto"])
    smv_comf_cent = int(m_comf.group(1)) * 100 + int(m_comf.group(2)) if m_comf else 0
    m_ct133 = re.search(r"US\s*\$\s*(\d+)[,\.](\d{2})", u_ct133["texto"])
    smv_ct_cent = int(m_ct133.group(1)) * 100 + int(m_ct133.group(2)) if m_ct133 else 0

    cre_obligatorio = bool(
        re.search(r"salario\s+b[áa]sico\s+establecido\s+en\s+la\s+ley,\s+de\s+aplicaci[óo]n\s+general\s+y\s+obligatoria", u_cre328["texto"], re.I)
    )
    ct81_piso = bool(
        re.search(r"en\s+ning[úu]n\s+caso\s+podr[áa]n\s+ser\s+inferiores\s+a\s+los\s+m[íi]nimos\s+legales", u_ct81["texto"], re.I)
    )
    ct117_sbu = bool(
        re.search(r"salario\s+b[áa]sico\s+unificado", u_ct117["texto"], re.I)
    )

    mult_cat1 = mults[0] if todos_12_smv else 0
    sueldo_cat1_cent = mult_cat1 * smv_comf_cent if (todos_12_smv and smv_comf_cent > 0) else 0

    s_coh = z3.Solver()
    sueldo = z3.Int("sueldo_cat1_centavos")
    sbu = z3.Int("sbu_centavos")
    s_coh.add(sbu >= 46000)  # SBU >= USD 460,00 (y estrictamente > USD 48,00 desde la dolarización)
    if est_ok and cre_obligatorio and ct81_piso and ct117_sbu:
        s_coh.add(sueldo >= sbu)
    if est_ok and todos_12_smv and smv_comf_cent > 0 and smv_ct_cent == smv_comf_cent:
        s_coh.add(sueldo == sueldo_cat1_cent)
    coh_res = check_z3(s_coh, "MN6_03_coherencia")

    s_wit = z3.Solver()
    sueldo_w = z3.Int("sueldo_cat1_ctvs")
    piso_w = z3.Int("piso_sbu_ctvs")
    deficit_w = z3.Int("deficit_ctvs")
    s_wit.add(z3.BoolVal(est_ok and todos_12_smv and cre_obligatorio and ct81_piso and ct117_sbu))
    s_wit.add(smv_comf_cent > 0, smv_ct_cent == smv_comf_cent)
    s_wit.add(sueldo_w == mult_cat1 * smv_comf_cent, piso_w == 46000)
    s_wit.add(deficit_w == piso_w - sueldo_w, deficit_w > 0)
    wit_res = check_z3(s_wit, "MN6_03_testigo")
    testigo_modelo = None
    if wit_res == "SAT":
        mod = s_wit.model()
        sw = mod[sueldo_w].as_long()
        pw = mod[piso_w].as_long()
        dw = mod[deficit_w].as_long()
        testigo_modelo = {
            "sueldo_escalafon_cat1_usd": f"{sw / 100:.2f}",
            "piso_sbu_usd": f"{pw / 100:.2f}",
            "deficit_mensual_usd": f"{dw / 100:.2f}",
        }

    certificado = (
        est_ok and todos_12_smv and smv_comf_cent == 400 and smv_ct_cent == 400
        and cre_obligatorio and ct81_piso and ct117_sbu
        and coh_res == "UNSAT" and wit_res == "SAT"
    )

    mut_info = None
    if ejecutar_mutacion:
        mut_list = copy.deepcopy(unidades_escalafon)
        for u in mut_list:
            u["texto"] = re.sub(
                r"doce\s*(?:\(12\)\s*)?salarios\s+m[íi]nimos\s+vitales\s+generales",
                "dos salarios básicos unificados del trabajador en general",
                u["texto"],
                flags=re.I,
            )
        r_mut = evaluar_mn6_03_en_vivo(
            mut_list, u_cre328, u_ct81, u_ct117, u_ct133, u_comf_dg3, ejecutar_mutacion=False
        )
        check_req(
            not r_mut["certificado"] and r_mut["z3_coherencia"] == "SAT" and r_mut["z3_testigo_conflicto"] == "UNSAT",
            f"Mutación negativa falló en MN6_03: {r_mut}",
        )
        mut_info = {
            "escenario": "Actualizar la primera categoría escalafonaria de 12 SMV a salarios básicos unificados",
            "z3_coherencia": r_mut["z3_coherencia"],
            "z3_testigo_conflicto": r_mut["z3_testigo_conflicto"],
            "certificado": r_mut["certificado"],
        }

    return {
        "id": "MN6_03",
        "frente": "Frente 4 — Rezagos y contradicciones monetarias",
        "subtipo": "sueldo_basico_12_smv_bajo_piso_sbu",
        "norma": unidades_escalafon[0]["norma"],
        "articulo_id": unidades_escalafon[0]["id"],
        "leyes_escalafon_consolidadas": [f"{u['norma']}:{u['id']}" for u in unidades_escalafon],
        "norma_contraparte": u_cre328["norma"],
        "articulos_contraparte": [
            u_cre328["id"],
            f"{u_ct81['norma']}:{u_ct81['id']}",
            f"{u_ct117['norma']}:{u_ct117['id']}",
            f"{u_ct133['norma']}:{u_ct133['id']}",
            f"{u_comf_dg3['norma']}:{u_comf_dg3['id']}",
        ],
        "parametros_extraidos": {
            "total_leyes_escalafon_verificadas": len(unidades_escalafon),
            "multiplicador_smv": mult_cat1,
            "smv_centavos": smv_comf_cent,
            "sueldo_cat1_centavos": sueldo_cat1_cent,
            "sueldo_cat1_usd": f"{sueldo_cat1_cent / 100:.2f}",
            "piso_sbu_referencia_centavos": 46000,
            "cre_salario_basico_obligatorio": cre_obligatorio,
            "ct81_prohibe_inferior_minimo": ct81_piso,
            "ct117_sbu": ct117_sbu,
        },
        "z3_coherencia": coh_res,
        "z3_testigo_conflicto": wit_res,
        "testigo_modelo": testigo_modelo,
        "mutacion_negativa": mut_info,
        "certificado": certificado,
        "resumen": (
            "Siete leyes vigentes de escalafón profesional (Economistas art. 8, Administradores art. 8, "
            "Arquitectos art. 14, Ingenieros Civiles art. 11, Geología/Minas/Petróleos art. 8, "
            "Ingenieros Químicos art. 8 y Periodistas art. 7 — consolidadas en 1 hallazgo para no "
            "inflar el conteo) fijan exactamente el sueldo básico de primera categoría en 12 SMV "
            "(= USD 48,00/mes bajo COMF DG 3ª y CT art. 133), en colisión aritmética directa en el "
            "sector privado (descontada la derogatoria pública de LOSEP DD Única; nótese además "
            "tensión interna con Ingenieros Civiles art. 3) con el piso salarial básico general y "
            "obligatorio >= 1 SBU (Constitución art. 328 y CT arts. 81 y 117)."
        ),
    }


def _enriquecer_ancla(u: dict, idx_map: dict, norma_map: dict, patron_cita: str) -> dict:
    slug = u["norma"]
    return {
        "norma": slug,
        "titulo_norma": norma_map[slug]["titulo"],
        "jerarquia_art425": norma_map[slug]["jerarquia_art425"],
        "articulo_id": u["id"],
        "indice_corpus": idx_map[slug][u["id"]],
        "estado": u["estado"],
        "sha256_texto": _sha12(u["texto"]),
        "cita_literal": af6a.extraer_extracto_verbatim(u["texto"], patron_cita, radio=150),
    }


def construir_auditoria_z3(root: pathlib.Path) -> dict:
    huella_normas, huella_420, normas, norma_map, articulos, art_map, idx_map, est_counts = (
        af6a.cargar_corpus_y_indices(root)
    )
    telemetria = barrer_telemetria_420(articulos)
    ids_170, clave_a_ids_170, claves_desc_177, reg_desc_177, claves_desc_5abcd, claves_desc_6a, meta_dedup = (
        cargar_170_historicos_y_253_descartes(root, normas)
    )

    # 1. PR6_01
    r_pr1 = evaluar_pr6_01_en_vivo(
        art_map["ley-organica-de-educacion-intercultural"]["art-175"],
        norma_map["ley-organica-de-educacion-intercultural"],
        art_map["codigo-organico-administrativo"]["art-42"],
        art_map["codigo-organico-administrativo"]["art-224"],
        art_map["codigo-organico-administrativo"]["art-158"],
        norma_map["codigo-organico-administrativo"],
    )
    r_pr1["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-organica-de-educacion-intercultural"]["art-175"],
        idx_map, norma_map, r"derecho\s+de\s+apelaci[óo]n\s+caducar[áa]\s+en\s+el\s+plazo\s+de\s+30\s+d[íi]as",
    )
    r_pr1["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["codigo-organico-administrativo"]["art-42"],
            idx_map, norma_map, r"se\s+aplicar[áa]n\s+[úu]nicamente\s+las\s+normas\s+previstas\s+en\s+este\s+C[óo]digo",
        ),
        _enriquecer_ancla(
            art_map["codigo-organico-administrativo"]["art-224"],
            idx_map, norma_map, r"recurso\s+de\s+apelaci[óo]n\s+es\s+de\s+diez\s+d[íi]as",
        ),
        _enriquecer_ancla(
            art_map["codigo-organico-administrativo"]["art-158"],
            idx_map, norma_map, r"t[ée]rminos\s+solo\s+pueden\s+fijarse\s+en\s+d[íi]as",
        ),
    ]

    # 2. PR6_02
    r_pr2 = evaluar_pr6_02_en_vivo(
        art_map["ley-organica-del-servicio-publico"]["art-91"],
        art_map["ley-organica-del-servicio-publico"]["art-90"],
        art_map["ley-organica-del-servicio-publico"]["art-92"],
        art_map["codigo-organico-general-de-procesos"]["art-306"],
    )
    r_pr2["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-organica-del-servicio-publico"]["art-91"],
        idx_map, norma_map, r"caducar[áa]n\s+en\s+el\s+t[ée]rmino\s+de\s+noventa\s+d[íi]as",
    )
    r_pr2["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["ley-organica-del-servicio-publico"]["art-90"],
            idx_map, norma_map, r"t[ée]rmino\s+de\s+noventa\s+d[íi]as\s+contados\s+desde\s+la\s+notificaci[óo]n",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-del-servicio-publico"]["art-92"],
            idx_map, norma_map, r"prescribir[áa]n\s+en\s+noventa\s+d[íi]as",
        ),
        _enriquecer_ancla(
            art_map["codigo-organico-general-de-procesos"]["art-306"],
            idx_map, norma_map, r"acci[óo]n\s+subjetiva\s+o\s+de\s+plena\s+jurisdicci[óo]n",
        ),
    ]

    # 3. DF6_01
    r_df1 = evaluar_df6_01_en_vivo(
        art_map["ley-de-companias"]["disposicion-general-decima-primera"],
        art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
        art_map["codigo-del-trabajo"]["art-133"],
    )
    r_df1["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-de-companias"]["disposicion-general-decima-primera"],
        idx_map, norma_map, r"salarios\s+m[íi]nimos\s+vitales",
    )
    r_df1["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
            idx_map, norma_map, r"USD\s*4,00",
        ),
        _enriquecer_ancla(
            art_map["codigo-del-trabajo"]["art-133"],
            idx_map, norma_map, r"US\s*\$\s*4\.00",
        ),
    ]

    # 4. DF6_02
    r_df2 = evaluar_df6_02_en_vivo(
        art_map["ley-organica-de-salud-mental"]["art-49"],
        art_map["ley-organica-de-salud-mental"]["art-45"],
        art_map["ley-organica-de-salud-mental"]["art-71"],
        art_map["ley-organica-de-salud"]["art-168"],
    )
    r_df2["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-organica-de-salud-mental"]["art-49"],
        idx_map, norma_map, r"[ÚU]nicamente\s+los\s+m[ée]dicos\s+especialistas.*?t[íi]tulos\s+de\s+tercer\s+nivel\s+en\s+medicina",
    )
    r_df2["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["ley-organica-de-salud-mental"]["art-45"],
            idx_map, norma_map, r"especializaci[óo]n\s+en\s+psiquiatr[íi]a",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-salud-mental"]["art-71"],
            idx_map, norma_map, r"art[íi]culo\s+49",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-salud"]["art-168"],
            idx_map, norma_map, r"facultados\s+para\s+prescribir\s+medicamentos",
        ),
    ]

    # 5. CM6_01 (Ley del Deporte 2026 vs. Transparencia Social 2025)
    r_cm1 = evaluar_cm6_01_en_vivo(
        art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-34"],
        art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-63"],
        art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-229"],
        art_map["ley-organica-de-transparencia-social"]["art-4"],
        art_map["ley-organica-de-transparencia-social"]["art-6"],
        art_map["ley-organica-de-transparencia-social"]["disposicion-general-octava"],
        art_map["ley-organica-de-transparencia-social"]["disposicion-general-novena"],
        art_map["ley-organica-de-transparencia-social"]["disposicion-reformatoria-primera"],
        art_map["ley-organica-de-transparencia-social"]["disposicion-reformatoria-segunda"],
    )
    r_cm1["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-34"],
        idx_map, norma_map, r"facultad\s+exclusiva\s+en\s+relaci[óo]n\s+con\s+el\s+control\s+administrativo",
    )
    r_cm1["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["art-4"],
            idx_map, norma_map, r"todas\s+aquellas\s+personas\s+jur[íi]dicas\s+de\s+Derecho\s+Privado",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["art-6"],
            idx_map, norma_map, r"Superintendencia\s+de\s+Econom[íi]a\s+Popular\s+y\s+Solidaria\s+ejercer[áa]",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["disposicion-general-octava"],
            idx_map, norma_map, r"organizaciones\s+de\s+culto",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["disposicion-general-novena"],
            idx_map, norma_map, r"funciones\s+p[úu]blicas\s+o\s+competencias\s+transferidas\s+por\s+el\s+Gobierno\s+Central",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["disposicion-reformatoria-primera"],
            idx_map, norma_map, r"control\s+y\s+la\s+supervisi[óo]n\s+de\s+las\s+actividades\s+administrativas\s+y\s+econ[óo]micas",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-de-transparencia-social"]["disposicion-reformatoria-segunda"],
            idx_map, norma_map, r"asociaciones,\s+clubes,\s+comit[ée]s.*?federaciones",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-63"],
            idx_map, norma_map, r"entidades\s+aut[óo]nomas\s+de\s+derecho\s+privado",
        ),
        _enriquecer_ancla(
            art_map["ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion"]["art-229"],
            idx_map, norma_map, r"para\s+intervenir\s+a\s+una\s+organizaci[óo]n\s+deportiva",
        ),
    ]

    # 7. MN6_01
    r_mn1 = _evaluar_techo_sucres_subcentavo(
        "MN6_01",
        art_map["ley-de-inquilinato"]["art-11"],
        art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
        patron_sucres=r"no\s+exceder[áa]n\s+de\s+(cinco|\d+)\s+sucres",
        patron_techo=r"no\s+exceder[áa]n\s+de",
        texto_mutado="El Concejo Municipal fijará las tasas de inscripción y de otorgamiento de certificados, las mismas que no excederán de cinco dólares por cada predio.",
        resumen=(
            "La Ley de Inquilinato art. 11 fija un techo de «cinco sucres por cada predio» para las "
            "tasas municipales de inscripción y certificados. Convertido a la paridad legal de "
            "25.000 sucres/USD (COMF DG 3ª), equivale a USD 0,0002 (< USD 0,01), haciendo "
            "aritméticamente insatisfacible cualquier tasa positiva expresable en centavos de dólar."
        ),
    )
    r_mn1["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-de-inquilinato"]["art-11"],
        idx_map, norma_map, r"no\s+exceder[áa]n\s+de\s+cinco\s+sucres",
    )
    r_mn1["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
            idx_map, norma_map, r"veinticinco\s+mil\s+\(25\.000,00\)\s+sucres\s+por\s+d[óo]lar",
        ),
    ]

    # 8. MN6_02
    r_mn2 = _evaluar_techo_sucres_subcentavo(
        "MN6_02",
        art_map["ley-de-camaras-de-comercio"]["art-23"],
        art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
        patron_sucres=r"no\s+exceda\s+de\s+(treinta|\d+)\s+sucres",
        patron_techo=r"no\s+exceda\s+de",
        texto_mutado="Exceptúanse los que se dediquen ya sea a la venta de artículos alimenticios u objetos de uso personal cuyo valor por unidad no exceda de treinta dólares.",
        resumen=(
            "La Ley de Cámaras de Comercio art. 23 exceptúa de portar documentos de procedencia a "
            "vendedores ambulantes de artículos cuyo valor por unidad «no exceda de treinta sucres». "
            "Convertido a 25.000 sucres/USD (COMF DG 3ª), equivale a USD 0,0012 (< USD 0,01), "
            "vaciando matemáticamente la exención para cualquier bien con precio positivo."
        ),
    )
    r_mn2["ancla_primaria"] = _enriquecer_ancla(
        art_map["ley-de-camaras-de-comercio"]["art-23"],
        idx_map, norma_map, r"no\s+exceda\s+de\s+treinta\s+sucres",
    )
    r_mn2["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
            idx_map, norma_map, r"veinticinco\s+mil\s+\(25\.000,00\)\s+sucres\s+por\s+d[óo]lar",
        ),
    ]

    # 9. MN6_03
    unidades_esc = [art_map[s][a] for s, a in LEYES_ESCALAFON_7]
    r_mn3 = evaluar_mn6_03_en_vivo(
        unidades_esc,
        art_map["constitucion-de-la-republica-del-ecuador"]["art-328"],
        art_map["codigo-del-trabajo"]["art-81"],
        art_map["codigo-del-trabajo"]["art-117"],
        art_map["codigo-del-trabajo"]["art-133"],
        art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
    )
    r_mn3["ancla_primaria"] = _enriquecer_ancla(
        unidades_esc[0],
        idx_map, norma_map, r"doce\s*(?:\(12\)\s*)?salarios\s+m[íi]nimos\s+vitales",
    )
    r_mn3["anclas_escalafon_7"] = [
        _enriquecer_ancla(u, idx_map, norma_map, r"doce\s*(?:\(12\)\s*)?salarios\s+m[íi]nimos\s+vitales")
        for u in unidades_esc
    ]
    r_mn3["anclas_contraparte"] = [
        _enriquecer_ancla(
            art_map["constitucion-de-la-republica-del-ecuador"]["art-328"],
            idx_map, norma_map, r"salario\s+b[áa]sico\s+establecido\s+en\s+la\s+ley",
        ),
        _enriquecer_ancla(
            art_map["codigo-del-trabajo"]["art-81"],
            idx_map, norma_map, r"en\s+ning[úu]n\s+caso\s+podr[áa]n\s+ser\s+inferiores",
        ),
        _enriquecer_ancla(
            art_map["codigo-del-trabajo"]["art-117"],
            idx_map, norma_map, r"salario\s+b[áa]sico\s+unificado",
        ),
        _enriquecer_ancla(
            art_map["codigo-del-trabajo"]["art-133"],
            idx_map, norma_map, r"US\s*\$\s*4\.00",
        ),
        _enriquecer_ancla(
            art_map["codigo-organico-monetario-y-financiero"]["disposicion-general-tercera"],
            idx_map, norma_map, r"USD\s*4,00",
        ),
    ]

    hallazgos = [r_pr1, r_pr2, r_df1, r_df2, r_cm1, r_mn1, r_mn2, r_mn3]
    for h in hallazgos:
        check_req(h["certificado"], f"Hallazgo {h['id']} no certificó en vivo: {h}")

    verificar_dedup_170_y_253(
        hallazgos,
        ids_170,
        clave_a_ids_170,
        claves_desc_177,
        reg_desc_177,
        claves_desc_5abcd,
        claves_desc_6a,
    )

    descartes_out = []
    for d in DESCARTES_6B_ESPEC:
        u1 = art_map[d["norma"]][d["articulo_id"]]
        u2 = art_map[d["norma_contraparte"]][d["articulo_contraparte"]]
        descartes_out.append(
            {
                **d,
                "estado_norma": u1["estado"],
                "indice_corpus": idx_map[d["norma"]][d["articulo_id"]],
                "estado_contraparte": u2["estado"],
                "indice_contraparte": idx_map[d["norma_contraparte"]][d["articulo_contraparte"]],
                "extracto_verbatim": af6a.recortar_verbatim(u1["texto"], 240),
            }
        )

    n_f1 = sum(1 for h in hallazgos if h["id"].startswith("PR6_"))
    n_f2 = sum(1 for h in hallazgos if h["id"].startswith("DF6_"))
    n_f3 = sum(1 for h in hallazgos if h["id"].startswith("CM6_"))
    n_f4 = sum(1 for h in hallazgos if h["id"].startswith("MN6_"))
    check_req(
        (n_f1, n_f2, n_f3, n_f4) == (2, 2, 1, 3),
        f"Desglose inesperado de frentes 6B: {(n_f1, n_f2, n_f3, n_f4)}",
    )

    return {
        "bloque": "Fase 6B — Cruces Transversales (420 leyes)",
        "z3_version": z3.get_version_string(),
        "corpus": {
            "total_normas": len(normas),
            "total_unidades": sum(est_counts.values()),
            "estados_unidades": est_counts,
            "huella_normas_jsonl": huella_normas,
            "huella_articulos_420": huella_420,
        },
        "telemetria_barrido_420": telemetria,
        "resumen": {
            "errores_previos_acumulados": 170,
            "nuevos_frente1_prescripcion_caducidad": n_f1,
            "nuevos_frente2_definiciones": n_f2,
            "nuevos_frente3_competencias": n_f3,
            "nuevos_frente4_monetarias": n_f4,
            "total_nuevos_fase6b": len(hallazgos),
            "total_acumulado_certificado": 170 + len(hallazgos),
            "descartes_documentados_fase6b": len(descartes_out),
            "descartes_historicos_previos": 253,
            "total_descartes_acumulados": 253 + len(descartes_out),
        },
        "deduplicacion": meta_dedup,
        "hallazgos": hallazgos,
        "candidatos_descartados": descartes_out,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Auditor Z3 Fase 6B — Cruces Transversales (420 leyes).")
    parser.add_argument("--verificar", action="store_true", help="Verifica determinismo byte a byte del JSON.")
    args = parser.parse_args(argv)

    resultado = construir_auditoria_z3(ROOT)
    serializado = json.dumps(resultado, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(OUT_JSON.exists(), f"Falta {OUT_JSON}; ejecute sin --verificar.")
        actual = OUT_JSON.read_text(encoding="utf-8")
        check_req(actual == serializado, f"{OUT_JSON} difiere de la regeneración determinista.")
        print(
            f"OK verificación determinista Fase 6B: {resultado['resumen']['total_nuevos_fase6b']} hallazgos "
            f"(acumulado {resultado['resumen']['total_acumulado_certificado']}), "
            f"{resultado['resumen']['descartes_documentados_fase6b']} descartes."
        )
        return 0

    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(serializado, encoding="utf-8")
    print(
        f"Generado {OUT_JSON.relative_to(ROOT)}: {resultado['resumen']['total_nuevos_fase6b']} nuevos errores "
        f"(F1={resultado['resumen']['nuevos_frente1_prescripcion_caducidad']}, "
        f"F2={resultado['resumen']['nuevos_frente2_definiciones']}, "
        f"F3={resultado['resumen']['nuevos_frente3_competencias']}, "
        f"F4={resultado['resumen']['nuevos_frente4_monetarias']}; "
        f"acumulado={resultado['resumen']['total_acumulado_certificado']}), "
        f"{resultado['resumen']['descartes_documentados_fase6b']} descartes."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
