#!/usr/bin/env python3
"""Auditor determinista 420/420 + Z3 5.5.0 del Bloque 6A (Deriva Semántica y Rebotes CC).

Explora y certifica dos vetas de defectos jurídicos objetivos sobre las 420 leyes vigentes del
corpus (`31.380` unidades: `30.009` vigentes, `1.110` derogadas, `165` inconstitucionales, `96`
moduladas) y genera `lean/resultados/z3-f6-deriva-rebote.json`:

  - Frente 1 (`DS01`–`DS10`, 10 errores): Deriva semántica en citas vigentes (`vigente -> vigente`),
    donde la unidad destino existe y sigue vigente, pero tras reformas, codificaciones o
    renumeraciones cambió de materia o subestructura respecto de lo que exige la norma remitente
    (3 internas `DS01`–`DS03`, 6 externas entre leyes `DS04`–`DS09`, y 1 externa sin concordancia
    hacia homónimo vigente de la Constitución de 2008 `DS10`).
  - Frente 2 (`CC6_01`–`CC6_04`, 4 errores): Efectos colaterales / rebote de sentencias de la Corte
    Constitucional (`22-19-IN/25`, `72-24-IN/25` y `Res. 0038-2007-TC`) que dejan normas vigentes
    interpretando derogatorias expulsadas, reformas posteriores sobre incisos de artículos ya
    expulsados íntegramente, o cuerpos operativos subsistentes remitidos a un artículo expulsado
    íntegramente.
  - Descartes documentados (`D6A_01`–`D6A_19`, 19 descartes auditados verbatim: 12 de Frente 1 y
    7 de Frente 2) para trazabilidad y cero falsos positivos.

Garantías técnicas:
  - 0 `ast.Assert` en todo el archivo (inmune a `python3 -O`).
  - Manejo explícito de `z3.unknown` (`check_z3` lanza `RuntimeError`).
  - Extracción en vivo desde `corpus/articulos/*.jsonl`, `corpus/normas.jsonl` y
    `fuentes/sentencias/*.yaml` + pruebas de mutación negativa en Z3 5.5.0.
  - Deduplicación obligatoria contra los 156 errores históricos certificados (0 colisiones de ID y
    0 solapes de clave) y 0 regresiones contra los 234 descartes históricos (177 A2–4D + 57 Fase 5).
  - Salida determinista sin timestamps, sin rutas absolutas y sin HTML.

Uso:
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase6_deriva_rebote.py
  ~/.venvs/leyes-ec/bin/python -O scripts/auditar_fase6_deriva_rebote.py --verificar
"""
from __future__ import annotations

import argparse
import collections
import copy
import hashlib
import json
import pathlib
import re
import sys
import unicodedata

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con ~/.venvs/leyes-ec/bin/python."
    ) from exc

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "scripts"))
import auditar_fase5_caceria as af5  # noqa: E402
import auditar_fase5_codigos_ampliado_z3 as az5d  # noqa: E402
import lean_citas as lc  # noqa: E402

RES_DIR = ROOT / "lean" / "resultados"
OUT_JSON = RES_DIR / "z3-f6-deriva-rebote.json"

EXPECTED_156_HISTORICAL_IDS: frozenset[str] = (
    af5.EXPECTED_126_HISTORICAL_IDS
    | {f"LD{i:02d}" for i in range(1, 24)}
    | {"SR01", "SR02", "HB01", "GA01", "CA01", "CA02", "CA03"}
)


def check_req(cond: bool, msg: str) -> None:
    """Guarda determinista inmune a `python3 -O` (cero `assert`)."""
    if not cond:
        raise RuntimeError(f"ERROR auditor Fase 6A: {msg}")


def check_z3(solver: z3.Solver, etiqueta: str) -> str:
    """Distingue sat, unsat y unknown; lanza RuntimeError explícito ante z3.unknown."""
    r = solver.check()
    if r == z3.sat:
        return "SAT"
    if r == z3.unsat:
        return "UNSAT"
    reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "sin detalle"
    raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")


def normalizar_ascii(texto: str) -> str:
    s = unicodedata.normalize("NFKD", texto)
    s = "".join(ch for ch in s if not unicodedata.combining(ch))
    return re.sub(r"\s+", " ", s.lower()).strip()


def recortar_verbatim(texto: str, max_len: int = 360) -> str:
    """Normaliza espacios y recorta en frontera de palabra con elipsis `…` si excede `max_len`."""
    norm = re.sub(r"\s+", " ", texto).strip()
    if len(norm) <= max_len:
        return norm
    corte = norm[:max_len].rsplit(" ", 1)[0].rstrip(" ,;:")
    return (corte if corte else norm[:max_len]) + "…"


def extraer_extracto_verbatim(texto: str, patron: str, radio: int = 160) -> str:
    m = re.search(patron, texto, re.I | re.S)
    check_req(m is not None, f"Patrón verbatim ausente en texto del corpus: {patron!r}")
    ini = max(0, m.start() - radio)
    fin = min(len(texto), m.end() + radio)
    if ini > 0:
        sp = texto.find(" ", ini, m.start())
        if sp != -1:
            ini = sp + 1
    if fin < len(texto):
        sp = texto.rfind(" ", m.end(), fin)
        if sp != -1:
            fin = sp
    frag = re.sub(r"\s+", " ", texto[ini:fin]).strip()
    pref = "…" if ini > 0 else ""
    suf = "…" if fin < len(texto) else ""
    return f"{pref}{frag}{suf}"


def cargar_corpus_y_indices(root: pathlib.Path):
    huella_normas, huella_420, normas, norma_map, _titulos, articulos, art_map = (
        af5.cargar_corpus_completo(root)
    )
    idx_map: dict[str, dict[str, int]] = {}
    est_counts: collections.Counter[str] = collections.Counter()
    for slug, arts in articulos.items():
        idx_map[slug] = {}
        for i, u in enumerate(arts):
            idx_map[slug][u["id"]] = i
            est_counts[u["estado"]] += 1
    check_req(est_counts["vigente"] == 30009, f"Esperadas 30009 vigentes, halladas {est_counts['vigente']}")
    check_req(est_counts["derogado"] == 1110, f"Esperadas 1110 derogadas, halladas {est_counts['derogado']}")
    check_req(est_counts["inconstitucional"] == 165, f"Esperadas 165 inconstitucionales, halladas {est_counts['inconstitucional']}")
    check_req(est_counts["modulado"] == 96, f"Esperadas 96 moduladas, halladas {est_counts['modulado']}")
    return huella_normas, huella_420, normas, norma_map, articulos, art_map, idx_map, dict(est_counts)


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


def barrido_telemetria_420(
    normas: list[dict],
    articulos: dict[str, list[dict]],
    art_map: dict[str, dict[str, dict]],
    tabla: lc.Tabla,
) -> dict:
    """Telemetría determinista en vivo sobre las 420/420 leyes (Frente 1 y Frente 2)."""
    citas_vig_a_vig = 0
    citas_vig_a_vig_int = 0
    citas_vig_a_vig_ext = 0
    pares_vig_inconst: set[tuple[str, str, str, str]] = set()
    pares_vig_mod: set[tuple[str, str, str, str]] = set()
    pares_rel_inconst: set[tuple[str, str, str]] = set()
    pares_rel_mod: set[tuple[str, str, str]] = set()
    pares_parcial_a_stub_inconst: set[tuple[str, str, str, str]] = set()

    stubs_inconst: set[tuple[str, str]] = set()
    for slug, arts in articulos.items():
        for u in arts:
            t = u["texto"].strip().lower()
            if u["estado"] == "inconstitucional" and len(t) < 120 and ("inconstitucional" in t or "derogado" in t or "sin texto" in t):
                stubs_inconst.add((slug, u["id"]))

    rel_re = re.compile(r"art[íi]culos?\s+(?:anterior(?:es)?|precedente(?:s)?|siguiente(?:s)?|que\s+antecede|inmediato)", re.I)

    for n in normas:
        slug = n["slug"]
        arts = articulos[slug]
        for idx, u in enumerate(arts):
            est = u["estado"]
            if est == "derogado":
                continue
            txt = u["texto"]
            citas = lc.extraer(txt, tabla, slug)
            for c in citas:
                dest = c.get("destino") or {}
                dslug = dest.get("slug") or slug
                if dslug not in art_map:
                    continue
                for du in (dest.get("unidades") or []):
                    if (dslug, du) == (slug, u["id"]):
                        continue
                    du_obj = art_map[dslug].get(du)
                    if du_obj is None:
                        continue
                    dest_est = du_obj["estado"]
                    if est == "vigente" and dest_est == "vigente":
                        citas_vig_a_vig += 1
                        if slug == dslug:
                            citas_vig_a_vig_int += 1
                        else:
                            citas_vig_a_vig_ext += 1
                    elif est == "vigente" and dest_est == "inconstitucional":
                        pares_vig_inconst.add((slug, u["id"], dslug, du))
                    elif est == "vigente" and dest_est == "modulado":
                        pares_vig_mod.add((slug, u["id"], dslug, du))
                    elif est == "inconstitucional" and (slug, u["id"]) not in stubs_inconst and (dslug, du) in stubs_inconst:
                        pares_parcial_a_stub_inconst.add((slug, u["id"], dslug, du))

            if est == "vigente" and rel_re.search(txt):
                for off in (-2, -1, 1, 2):
                    j = idx + off
                    if 0 <= j < len(arts):
                        adj = arts[j]
                        if adj["estado"] == "inconstitucional":
                            pares_rel_inconst.add((slug, u["id"], adj["id"]))
                        elif adj["estado"] == "modulado":
                            pares_rel_mod.add((slug, u["id"], adj["id"]))

    return {
        "normas_barridas": len(normas),
        "citas_vigente_a_vigente_totales": citas_vig_a_vig,
        "citas_vigente_a_vigente_internas": citas_vig_a_vig_int,
        "citas_vigente_a_vigente_externas": citas_vig_a_vig_ext,
        "unidades_inconstitucionales_corpus": 165,
        "unidades_inconstitucionales_expulsion_stub": len(stubs_inconst),
        "unidades_moduladas_corpus": 96,
        "pares_explicitos_vigente_a_inconstitucional": len(pares_vig_inconst),
        "pares_relativos_vigente_a_inconstitucional": len(pares_rel_inconst),
        "pares_explicitos_vigente_a_modulado": len(pares_vig_mod),
        "pares_relativos_vigente_a_modulado": len(pares_rel_mod),
        "pares_parcial_activo_a_stub_inconstitucional": len(pares_parcial_a_stub_inconst),
    }


# ---------------------------------------------------------------------------
# Especificación declarativa de los 10 hallazgos de Frente 1 (Deriva Semántica)
# ---------------------------------------------------------------------------
# Cada entrada define patrones regex que se evalúan EN VIVO sobre el texto real del corpus:
#   - `patron_cita_origen`: prueba verbatim de la cita y la materia/objeto exigido en el origen
#   - `patrones_dominio_exigido`: marcadores que el destino debería tener si conservara la materia
#     (se exige 0 coincidencias en el destino vigente real)
#   - `patrones_dominio_destino`: marcadores reales de la materia incompatible que regula hoy el destino
#     (se exige >= 1 coincidencia en el destino vigente real)
#   - `texto_mutacion_coherente`: texto sintético coherente con el dominio exigido que se inyecta en
#     una copia profunda de `u_dest` para ejecutar una prueba de mutación negativa end-to-end
#     (re-extracción textual + Z3 5.5.0).
#   - `ref_verdadera`: opcional `(slug, art_id, estado_esperado)` del artículo al que migró la materia
#     tras la reforma/codificación (se verifica que SÍ contiene los marcadores del dominio exigido).

ESPEC_DERIVA_SEMANTICA: tuple[dict, ...] = (
    {
        "id": "DS01",
        "subclase": "1A_deriva_interna",
        "origen_norma": "codigo-tributario",
        "origen_id": "art-56-7",
        "destino_norma": "codigo-tributario",
        "destino_id": "art-56-6",
        "ref_verdadera": ("codigo-tributario", "art-56-2", "vigente"),
        "patron_cita_origen": r"art[íi]culo\s+56\.6\s+que\s+define\s+los\s+aspectos\s+transigibles\s+en\s+materia\s+tributaria",
        "patrones_dominio_exigido": (
            r"transacci[óo]n\s+podr[áa]\s+versar",
            r"aspectos\s+transigibles",
            r"determinaci[óo]n\s+y\s+recaudaci[óo]n",
            r"intereses,\s+recargos\s+y\s+multas",
        ),
        "patrones_dominio_destino": (
            r"solicitud\s+de\s+transacci[óo]n",
            r"requisitos\s+establecidos\s+en\s+el\s+art[íi]culo\s+119",
        ),
        "texto_mutacion_coherente": "La transacción podrá versar sobre la determinación y recaudación de obligaciones tributarias, incluidos intereses, recargos y multas.",
        "dominio_exigido": "definición de aspectos transigibles en materia tributaria",
        "dominio_destino_actual": "remisión formal a requisitos de solicitud del art. 119",
        "resumen": "El art. 56.7 del Código Tributario remite expresamente al «artículo 56.6 que define los aspectos transigibles en materia tributaria», pero el art. 56.6 vigente se limita a remitir a los requisitos formales de la solicitud (art. 119); los aspectos transigibles constan en el art. 56.2.",
    },
    {
        "id": "DS02",
        "subclase": "1A_deriva_interna",
        "origen_norma": "ley-de-companias",
        "origen_id": "art-445",
        "destino_norma": "ley-de-companias",
        "destino_id": "art-369",
        "ref_verdadera": ("ley-de-companias", "art-377", "vigente"),
        "patron_cita_origen": r"sanci[óo]n\s+de\s+multa\s+se\s+entiende\s+sin\s+perjuicio[^.]{0,140}Art[íi]culo\s+369\s+de\s+esta\s+Ley",
        "patrones_dominio_exigido": (
            r"declarar\s+disuelta",
            r"inobserve\s+o\s+contravenga",
            r"sanci[óo]n|infracci[óo]n|contravenci[óo]n",
        ),
        "patrones_dominio_destino": (
            r"concluido\s+el\s+proceso\s+de\s+liquidaci[óo]n,\s+la\s+compa[ñn][íi]a\s+se\s+cancelar[áa]",
            r"no\s+podr[áa]\s+solicitar\s+documentos\s+adicionales",
        ),
        "texto_mutacion_coherente": "El Superintendente podrá declarar disuelta de oficio a la compañía que inobserve o contravenga la ley o sus estatutos.",
        "dominio_exigido": "disolución de oficio sancionatoria por contravención legal o estatutaria",
        "dominio_destino_actual": "cancelación registral post-liquidación y simplificación documental en disolución de pleno derecho",
        "resumen": "El art. 445 de la Ley de Compañías reserva la multa «sin perjuicio de lo previsto en el Artículo 369» (antigua disolución de oficio por infracción legal), pero tras la reforma societaria el art. 369 vigente regula la cancelación post-liquidación en disolución de pleno derecho; la disolución de oficio por inobservancia pasó al art. 377 num. 2.",
    },
    {
        "id": "DS03",
        "subclase": "1A_deriva_interna",
        "origen_norma": "ley-organica-de-comunicacion",
        "origen_id": "disposicion-transitoria-decima-cuarta",
        "destino_norma": "ley-organica-de-comunicacion",
        "destino_id": "art-105",
        "ref_verdadera": None,
        "patron_cita_origen": r"beneficio\s+del\s+20%\s+del\s+puntaje\s+total\s+al\s+que\s+hace\s+referencia\s+el\s+Art\.\s*105\s+de\s+esta\s+Ley",
        "patrones_dominio_exigido": (
            r"20\s*%|veinte\s+por\s+ciento",
            r"puntaje",
            r"beneficio|bonificaci[óo]n",
        ),
        "patrones_dominio_destino": (
            r"espectro\s+radioel[ée]ctrico\s+es\s+un\s+bien\s+de\s+dominio\s+p[úu]blico",
            r"concesionar\s+el\s+espacio\s+radioel[ée]ctrico\s+por\s+quince\s+a[ñn]os",
        ),
        "texto_mutacion_coherente": "En el concurso público de renovación se reconocerá un beneficio del 20% del puntaje total como bonificación a concesionarios previos.",
        "dominio_exigido": "beneficio del 20 % del puntaje total en concurso de renovación de frecuencias",
        "dominio_destino_actual": "naturaleza de dominio público del espectro radioeléctrico y plazo general de concesión de 15 años (sin mención de puntaje ni del 20 %)",
        "resumen": "La Disposición Transitoria Décima Cuarta de la LOC concede a herederos de concesionarios fallecidos «el beneficio del 20% del puntaje total al que hace referencia el Art. 105», pero tras las reformas a la LOC el art. 105 vigente suprimió dicho beneficio y ya no menciona puntaje ni porcentaje alguno (el puntaje adicional pasó al art. 107 con un tope de hasta el 30 % por etapa).",
    },
    {
        "id": "DS04",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "ley-de-los-corredores-de-bienes-raices",
        "origen_id": "art-3",
        "destino_norma": "codigo-de-comercio",
        "destino_id": "art-77",
        "ref_verdadera": None,
        "patron_cita_origen": r"cumplir\s+lo\s+dispuesto\s+en\s+el\s+art[íi]culo\s+77\s+del\s+C[óo]digo\s+de\s+Comercio",
        "patrones_dominio_exigido": (
            r"corredor(?:es)?|corretaje|bienes\s+ra[íi]ces",
            r"idoneidad|habilitaci[óo]n|licencia\s+de\s+corredor",
        ),
        "patrones_dominio_destino": (
            r"contratos\s+inteligentes",
            r"programas\s+inform[áa]ticos",
            r"condici[óo]n\s+pre-?programada",
        ),
        "texto_mutacion_coherente": "Para ejercer como corredor de comercio se requiere acreditar idoneidad, domicilio mercantil y licencia de corredor.",
        "dominio_exigido": "requisitos legales para ejercer como corredor (antiguo CCom 1960 art. 77)",
        "dominio_destino_actual": "definición y régimen de contratos inteligentes producidos por programas informáticos (CCom 2019)",
        "resumen": "El art. 3 lit. d) de la Ley de los Corredores de Bienes Raíces exige para ser corredor cumplir el art. 77 del Código de Comercio (antiguo régimen de corredores de 1960), pero en el Código de Comercio vigente (2019) el art. 77 regula exclusivamente los contratos inteligentes basados en software.",
    },
    {
        "id": "DS05",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "ley-de-empresas-unipersonales-de-responsabilidad-limitada",
        "origen_id": "art-33",
        "destino_norma": "codigo-de-comercio",
        "destino_id": "art-33",
        "ref_verdadera": None,
        "patron_cita_origen": r"sin\s+necesidad\s+de\s+la\s+fijaci[óo]n\s+a\s+que\s+se\s+refiere\s+el\s+art[íi]culo\s+33\s+del\s+C[óo]digo\s+de\s+Comercio",
        "patrones_dominio_exigido": (
            r"fijaci[óo]n",
            r"registro\s+mercantil|extracto|cartel",
        ),
        "patrones_dominio_destino": (
            r"trasladar\s+su\s+contabilidad\s+fuera\s+de\s+su\s+oficina\s+mercantil",
            r"examen\s+o\s+compulsa",
        ),
        "texto_mutacion_coherente": "El Registrador Mercantil dispondrá la fijación del extracto de inscripción en cartel público durante seis meses.",
        "dominio_exigido": "fijación registral de extractos en el Registro Mercantil (antiguo CCom 1960 art. 33)",
        "dominio_destino_actual": "prohibición de trasladar libros de contabilidad fuera de la oficina mercantil y regla de compulsa (CCom 2019)",
        "resumen": "El art. 33 de la Ley de EURL dispensa «la fijación a que se refiere el artículo 33 del Código de Comercio» (fijación de extractos en el Registro Mercantil bajo el CCom 1960), pero en el Código de Comercio vigente (2019) el art. 33 prohíbe trasladar la contabilidad fuera de la oficina mercantil.",
    },
    {
        "id": "DS06",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "codigo-organico-monetario-y-financiero",
        "origen_id": "libro-ii-ley-de-mercado-de-valores-codif--art-148",
        "destino_norma": "codigo-de-comercio",
        "destino_id": "art-204",
        "ref_verdadera": None,
        "patron_cita_origen": r"negociaci[óo]n\s+secundaria\s+de\s+estos\s+valores\s+se\s+regir[áa]\s+por\s+las\s+disposiciones\s+contenidas\s+en\s+el\s+Art\.\s*204\s+del\s+C[óo]digo\s+de\s+Comercio",
        "patrones_dominio_exigido": (
            r"titularizaci[óo]n|negociaci[óo]n\s+secundaria",
            r"cesi[óo]n\s+de\s+cr[ée]ditos|t[íi]tulos\s+nominativos|a\s+la\s+orden",
        ),
        "patrones_dominio_destino": (
            r"facturas\s+comerciales\s+negociables",
            r"tres\s+ejemplares",
            r"NO\s+NEGOCIABLE",
        ),
        "texto_mutacion_coherente": "La cesión de créditos mercantiles y la negociación secundaria de títulos nominativos o a la orden se perfecciona mediante endoso o notificación.",
        "dominio_exigido": "reglas de cesión y negociación secundaria de valores nominativos o a la orden derivados de titularización (antiguo CCom 1960 art. 204)",
        "dominio_destino_actual": "emisión física en tres ejemplares y envío electrónico de facturas comerciales negociables (CCom 2019)",
        "resumen": "El art. 148 del Libro II (Ley de Mercado de Valores) del COMF somete la negociación secundaria de valores de titularización al art. 204 del Código de Comercio (cesión de créditos en el CCom 1960), pero el art. 204 del CCom vigente (2019) regula únicamente la emisión física o electrónica de facturas comerciales negociables.",
    },
    {
        "id": "DS07",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "ley-de-empresas-unipersonales-de-responsabilidad-limitada",
        "origen_id": "art-64",
        "destino_norma": "ley-de-companias",
        "destino_id": "art-393",
        "ref_verdadera": ("ley-de-companias", "art-380", "vigente"),
        "patron_cita_origen": r"publicaci[óo]n\s+del\s+[úu]ltimo\s+aviso\s+a\s+los\s+acreedores\s+a\s+que\s+se\s+refiere\s+el\s+art[íi]culo\s+393\s+de\s+la\s+Ley\s+de\s+Compa[ñn][íi]as",
        "patrones_dominio_exigido": (
            r"aviso\s+a\s+los\s+acreedores|publicaci[óo]n|notificaci[óo]n[^.]{0,60}acreedores|presenten[^.]{0,40}acreencias",
        ),
        "patrones_dominio_destino": (
            r"balance\s+inicial\s+de\s+liquidaci[óo]n",
            r"t[ée]rmino\s+no\s+mayor\s+a\s+treinta\s+d[íi]as",
        ),
        "texto_mutacion_coherente": "El liquidador dispondrá la publicación del aviso a los acreedores para que presenten sus acreencias documentadas.",
        "dominio_exigido": "publicación de aviso / llamamiento a los acreedores en liquidación (hito de inicio de prescripción de 5 años)",
        "dominio_destino_actual": "elaboración del balance inicial de liquidación por el liquidador dentro de 30 días (sin avisos ni publicaciones a acreedores)",
        "resumen": "El art. 64 de la Ley de EURL cuenta la prescripción de 5 años desde «la publicación del último aviso a los acreedores a que se refiere el artículo 393 de la Ley de Compañías», pero tras la reforma societaria el art. 393 vigente solo ordena elaborar el balance inicial de liquidación (el llamamiento a acreedores migró al art. 380).",
    },
    {
        "id": "DS08",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "ley-organica-del-servicio-exterior",
        "origen_id": "art-169",
        "destino_norma": "ley-organica-del-servicio-publico",
        "destino_id": "art-49",
        "ref_verdadera": ("ley-organica-del-servicio-publico", "art-48", "modulado"),
        "patron_cita_origen": r"Son\s+causales\s+de\s+destituci[óo]n[^.]{0,80}Art\.\s*49\s+de\s+la\s+Ley\s+Org[áa]nica\s+del\s+Servicio\s+P[úu]blico",
        "patrones_dominio_exigido": (
            r"son\s+causales\s+de\s+destituci[óo]n",
            r"abandono\s+injustificado|incapacidad\s+probada",
        ),
        "patrones_dominio_destino": (
            r"quedar[áa]\s+inhabilitado\s+para\s+el\s+desempe[ñn]o\s+de\s+un\s+puesto\s+p[úu]blico",
            r"quien\s+hubiere\s+sido\s+destituido",
        ),
        "texto_mutacion_coherente": "Son causales de destitución de las servidoras y servidores públicos el abandono injustificado y la incapacidad probada.",
        "dominio_exigido": "catálogo de causales de destitución del servicio público (art. 49 de la derogada LOSCCA, hoy art. 48 LOSEP)",
        "dominio_destino_actual": "inhabilidad sobreviniente para desempeñar puestos públicos de quien ya fue destituido",
        "resumen": "El art. 169 de la Ley Orgánica del Servicio Exterior remite a las «causales de destitución... determinadas en el Art. 49 de la LOSEP», conservando la numeración de la derogada LOSCCA; en la LOSEP vigente las causales de destitución están en el art. 48, mientras el art. 49 regula la inhabilidad posterior a la destitución.",
    },
    {
        "id": "DS09",
        "subclase": "1B_deriva_externa_leyes",
        "origen_norma": "ley-para-la-concesion-de-la-loteria-del-futbol",
        "origen_id": "art-12",
        "destino_norma": "ley-de-regimen-tributario-interno",
        "destino_id": "art-100",
        "ref_verdadera": None,
        "patron_cita_origen": r"ajustar[áa]\s+anual\s+y\s+acumulativamente,\s+siguiendo\s+el\s+procedimiento\s+establecido\s+en\s+el\s+art[íi]culo\s+100\s+de\s+la\s+Ley\s+de\s+R[ée]gimen\s+Tributario\s+Interno",
        "patrones_dominio_exigido": (
            r"ajust\w+\s+anual|indexaci[óo]n|inflaci[óo]n|correcci[óo]n\s+monetaria|unidad\s+de\s+valor\s+constante",
        ),
        "patrones_dominio_destino": (
            r"no\s+presenten\s+las\s+declaraciones\s+tributarias",
            r"multa\s+equivalente\s+al\s+3%",
        ),
        "texto_mutacion_coherente": "Los valores monetarios se ajustarán anualmente conforme al índice oficial de inflación mediante corrección monetaria.",
        "dominio_exigido": "procedimiento de ajuste anual y acumulativo de cuantías (antigua LRTI 1989 art. 100)",
        "dominio_destino_actual": "multa sancionatoria del 3 % mensual por retraso en la presentación de declaraciones tributarias (Codificación 2004)",
        "resumen": "El art. 12 inciso final de la Ley para la Concesión de la Lotería del Fútbol manda ajustar anual y acumulativamente las garantías según el art. 100 de la LRTI, pero en la LRTI vigente (Codificación 2004) el art. 100 regula únicamente la multa del 3 % mensual por declaración tardía.",
    },
    {
        "id": "DS10",
        "subclase": "1C_deriva_externa_const_politica_a_cre2008",
        "origen_norma": "ley-de-hidrocarburos",
        "origen_id": "art-12-a",
        "destino_norma": "constitucion-de-la-republica-del-ecuador",
        "destino_id": "art-46",
        "ref_verdadera": None,
        "patron_cita_origen": r"delega\s+a\s+la\s+contratista\s+con\s+sujeci[óo]n\s+a\s+lo\s+dispuesto\s+en\s+el\s+numeral\s+uno\s+del\s+art[íi]culo\s+46\s+de\s+la\s+Constituci[óo]n\s+Pol[íi]tica",
        "patrones_dominio_exigido": (
            r"hidrocarburos|recursos\s+naturales|sectores\s+estrat[ée]gicos|delegaci[óo]n|explotaci[óo]n\s+petrolera",
        ),
        "patrones_dominio_destino": (
            r"ni[ñn]as,\s+ni[ñn]os\s+y\s+adolescentes",
            r"menores\s+de\s+seis\s+a[ñn]os",
            r"nutrici[óo]n,\s+salud,\s+educaci[óo]n\s+y\s+cuidado\s+diario",
        ),
        "texto_mutacion_coherente": "El Estado podrá delegar de forma excepcional la explotación petrolera y de recursos naturales en sectores estratégicos.",
        "dominio_exigido": "delegación excepcional de exploración/explotación de hidrocarburos (sectores estratégicos en la derogada Constitución Política de 1978/1993 art. 46 num. 1; hoy arts. 316 y 408 CRE 2008)",
        "dominio_destino_actual": "medidas estatales de protección y atención nutricional de niñas, niños y adolescentes menores de seis años (Constitución de la República 2008 art. 46 num. 1)",
        "resumen": "El art. 12-A de la Ley de Hidrocarburos —reformado expresamente en 2010 sin armonizar la remisión— sujeta los contratos de participación petrolera al «numeral uno del artículo 46 de la Constitución Política» (referencia remanente a la derogada Carta de 1978/1993 cuyo alias constitucional resuelve al art. 46 de la CRE 2008, que regula la atención nutricional de niños menores de seis años).",
    },
)


def evaluar_deriva_semantica_en_vivo(
    espec: dict,
    u_orig: dict,
    u_dest: dict,
    u_ref: dict | None = None,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """Evalúa EN VIVO un candidato de deriva semántica con extracción textual y Z3 5.5.0."""
    hid = espec["id"]
    src_vigente = u_orig["estado"] == "vigente"
    dest_vigente = u_dest["estado"] == "vigente"

    m_cita = re.search(espec["patron_cita_origen"], u_orig["texto"], re.I | re.S)
    src_exige_dominio = m_cita is not None

    dest_hits_exigido = [
        p for p in espec["patrones_dominio_exigido"]
        if re.search(p, u_dest["texto"], re.I | re.S)
    ]
    dest_tiene_dominio_exigido = len(dest_hits_exigido) > 0

    dest_hits_incomp = [
        p for p in espec["patrones_dominio_destino"]
        if re.search(p, u_dest["texto"], re.I | re.S)
    ]
    dest_tiene_dominio_incompatible = len(dest_hits_incomp) > 0

    ref_tiene_dominio_exigido = False
    ref_estado_valido = True
    if u_ref is not None and espec.get("ref_verdadera") is not None:
        _, _, ref_est_esp = espec["ref_verdadera"]
        ref_estado_valido = u_ref["estado"] == ref_est_esp
        ref_hits = [
            p for p in espec["patrones_dominio_exigido"]
            if re.search(p, u_ref["texto"], re.I | re.S)
        ]
        ref_tiene_dominio_exigido = len(ref_hits) > 0

    # Modelo Z3 5.5.0: verificar que coherencia semántica es UNSAT y testigo de deriva es SAT
    def _resolver_z3(sv: bool, dv: bool, sex: bool, d_ok: bool, d_inc: bool, etiqueta: str):
        v_sv, v_dv, v_sex, v_dok, v_dinc = z3.Bools("src_vig dest_vig src_exige dest_ok dest_incomp")
        hechos = [
            v_sv == sv,
            v_dv == dv,
            v_sex == sex,
            v_dok == d_ok,
            v_dinc == d_inc,
        ]
        s_coh = z3.Solver()
        s_coh.add(*hechos)
        s_coh.add(z3.And(v_sv, v_dv, v_sex, v_dok))
        res_coh = check_z3(s_coh, f"{etiqueta}:coherencia")

        s_der = z3.Solver()
        s_der.add(*hechos)
        s_der.add(z3.And(v_sv, v_dv, v_sex, z3.Not(v_dok), v_dinc))
        res_der = check_z3(s_der, f"{etiqueta}:deriva")
        return res_coh, res_der

    res_coh, res_der = _resolver_z3(
        src_vigente,
        dest_vigente,
        src_exige_dominio,
        dest_tiene_dominio_exigido,
        dest_tiene_dominio_incompatible,
        hid,
    )

    mutacion_ok = None
    if ejecutar_mutacion:
        # Mutación negativa end-to-end: re-evaluar el pipeline completo (extracción regex + Z3)
        # inyectando un texto coherente con el dominio exigido en una copia profunda de `u_dest`
        u_dest_mut = copy.deepcopy(u_dest)
        u_dest_mut["texto"] = espec["texto_mutacion_coherente"]
        m_res = evaluar_deriva_semantica_en_vivo(
            espec, u_orig, u_dest_mut, u_ref, ejecutar_mutacion=False
        )
        mutacion_ok = (
            m_res["z3_coherencia"] == "SAT"
            and m_res["z3_testigo_deriva"] == "UNSAT"
            and (not m_res["certificado"])
        )

    certificado = (
        res_coh == "UNSAT"
        and res_der == "SAT"
        and (u_ref is None or (ref_estado_valido and ref_tiene_dominio_exigido))
    )

    return {
        "id": hid,
        "frente": "Frente 1 — Deriva semántica en citas vigentes",
        "subclase": espec["subclase"],
        "norma": espec["origen_norma"],
        "articulo_id": espec["origen_id"],
        "origen_estado": u_orig["estado"],
        "destino_norma": espec["destino_norma"],
        "destino_id": espec["destino_id"],
        "destino_estado": u_dest["estado"],
        "ref_verdadera": (
            {"norma": espec["ref_verdadera"][0], "articulo_id": espec["ref_verdadera"][1], "estado": u_ref["estado"]}
            if (u_ref is not None and espec.get("ref_verdadera") is not None)
            else None
        ),
        "dominio_exigido": espec["dominio_exigido"],
        "dominio_destino_actual": espec["dominio_destino_actual"],
        "hechos_en_vivo": {
            "src_vigente": src_vigente,
            "dest_vigente": dest_vigente,
            "src_exige_dominio": src_exige_dominio,
            "dest_tiene_dominio_exigido": dest_tiene_dominio_exigido,
            "dest_tiene_dominio_incompatible": dest_tiene_dominio_incompatible,
            "dest_coincidencias_dominio_exigido": len(dest_hits_exigido),
            "dest_coincidencias_dominio_incompatible": len(dest_hits_incomp),
            "ref_verdadera_tiene_dominio_exigido": ref_tiene_dominio_exigido if u_ref is not None else None,
        },
        "z3_coherencia": res_coh,
        "z3_testigo_deriva": res_der,
        "z3_mutacion_negativa_ok": mutacion_ok,
        "certificado": certificado,
        "cita_origen_verbatim": extraer_extracto_verbatim(u_orig["texto"], espec["patron_cita_origen"], 140) if src_exige_dominio else "",
        "texto_destino_verbatim": recortar_verbatim(u_dest["texto"], 360),
        "resumen": espec["resumen"],
    }


# ---------------------------------------------------------------------------
# Evaluación en vivo de los 4 hallazgos de Frente 2 (Rebotes CC)
# ---------------------------------------------------------------------------

def _fecha_iso_a_ord(fecha_iso: str) -> int:
    m = re.fullmatch(r"(\d{4})-(\d{2})-(\d{2})", fecha_iso.strip())
    check_req(m is not None, f"Fecha ISO inválida: {fecha_iso!r}")
    return int(m.group(1)) * 10000 + int(m.group(2)) * 100 + int(m.group(3))


def _fecha_ro_ec_a_ord(ro_str: str) -> int:
    m = re.search(r"(\d{2})-(\d{2})-(\d{4})", ro_str)
    check_req(m is not None, f"No se pudo parsear fecha DD-MM-YYYY en ro_origen: {ro_str!r}")
    return int(m.group(3)) * 10000 + int(m.group(2)) * 100 + int(m.group(1))


def evaluar_cc6_01_o_02_en_vivo(
    hid: str,
    u_orig: dict,
    u_exp: dict,
    u_mod: dict,
    sentencia_yaml_txt: str,
    *,
    patron_orig: str,
    unidad_exp_yaml: str,
    resumen: str,
    ejecutar_mutacion: bool = True,
) -> dict:
    """Evalúa EN VIVO `CC6_01` (LOSPT art-58) y `CC6_02` (LOSPT art-59) tras Sentencia 22-19-IN/25."""
    orig_vig = u_orig["estado"] == "vigente"
    exp_inconst = u_exp["estado"] == "inconstitucional"
    mod_estado_ok = u_mod["estado"] == "modulado"
    orig_interpreta_exp = re.search(patron_orig, u_orig["texto"], re.I | re.S) is not None
    exp_stub_total = "declarado inconstitucional" in normalizar_ascii(u_exp["texto"]) and len(u_exp["texto"].strip()) < 100
    sent_confirma = (
        "22-19-IN/25" in sentencia_yaml_txt
        and f"unidad: {unidad_exp_yaml}" in sentencia_yaml_txt
        and "accion: inconstitucional" in sentencia_yaml_txt
    )

    def _resolver(ov: bool, ei: bool, mi: bool, oie: bool, est_tot: bool, sc: bool, etq: str):
        b_ov, b_ei, b_mi, b_oie, b_tot, b_sc = z3.Bools("ov ei mi oie tot sc")
        hechos = [b_ov == ov, b_ei == ei, b_mi == mi, b_oie == oie, b_tot == est_tot, b_sc == sc]
        s_val = z3.Solver()
        s_val.add(*hechos)
        s_val.add(z3.And(b_ov, b_oie, z3.Not(b_ei), z3.Not(b_tot)))
        r_val = check_z3(s_val, f"{etq}:validez_objeto")

        s_reb = z3.Solver()
        s_reb.add(*hechos)
        s_reb.add(z3.And(b_ov, b_ei, b_mi, b_oie, b_tot, b_sc))
        r_reb = check_z3(s_reb, f"{etq}:rebote")
        return r_val, r_reb

    r_val, r_reb = _resolver(orig_vig, exp_inconst, mod_estado_ok, orig_interpreta_exp, exp_stub_total, sent_confirma, hid)
    mut_ok = None
    if ejecutar_mutacion:
        # Mutación negativa end-to-end sobre copia profunda de `u_exp` restaurado a `.vigente`
        u_exp_mut = copy.deepcopy(u_exp)
        u_exp_mut["estado"] = "vigente"
        u_exp_mut["texto"] = "Deróguese la disposición legal señalada en esta Ley."
        m_res = evaluar_cc6_01_o_02_en_vivo(
            f"{hid}:mut_vig",
            u_orig,
            u_exp_mut,
            u_mod,
            sentencia_yaml_txt,
            patron_orig=patron_orig,
            unidad_exp_yaml=unidad_exp_yaml,
            resumen=resumen,
            ejecutar_mutacion=False,
        )
        mut_ok = (
            m_res["z3_validez_objeto"] == "SAT"
            and m_res["z3_testigo_rebote"] == "UNSAT"
            and (not m_res["certificado"])
        )

    return {
        "id": hid,
        "frente": "Frente 2 — Rebote de sentencias de la Corte Constitucional",
        "subclase": "2A_interpretativa_vigente_sobre_derogatoria_expulsada",
        "sentencia_cc": "22-19-IN/25 (R.O. Edición Constitucional No. 23, 2025-04-15)",
        "norma": u_orig["norma"],
        "articulo_id": u_orig["id"],
        "origen_estado": u_orig["estado"],
        "destino_norma": u_exp["norma"],
        "destino_id": u_exp["id"],
        "destino_estado": u_exp["estado"],
        "unidad_modulada_vinculada": {
            "norma": u_mod["norma"],
            "articulo_id": u_mod["id"],
            "estado": u_mod["estado"],
        },
        "hechos_en_vivo": {
            "orig_vigente": orig_vig,
            "exp_inconstitucional": exp_inconst,
            "mod_estado_modulado": mod_estado_ok,
            "orig_interpreta_derogatoria_expulsada": orig_interpreta_exp,
            "exp_es_expulsion_total_stub": exp_stub_total,
            "sentencia_yaml_confirma_expulsion": sent_confirma,
        },
        "z3_validez_objeto": r_val,
        "z3_testigo_rebote": r_reb,
        "z3_mutacion_negativa_ok": mut_ok,
        "certificado": (r_val == "UNSAT") and (r_reb == "SAT"),
        "cita_origen_verbatim": re.sub(r"\s+", " ", u_orig["texto"]).strip(),
        "texto_destino_verbatim": re.sub(r"\s+", " ", u_exp["texto"]).strip(),
        "resumen": resumen,
    }


def evaluar_cc6_03_en_vivo(
    u_ref: dict,
    norma_ref_meta: dict,
    u_exp: dict,
    sentencia_yaml_txt: str,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """Evalúa EN VIVO `CC6_03`: reforma legislativa posterior (2025-10-01) al inciso octavo de
    `ley-de-seguridad-social:art-28-1`, expulsado íntegramente por Sentencia CCE `72-24-IN/25`
    (R.O. Edición Constitucional No. 2, 2025-03-20)."""
    ref_vig = u_ref["estado"] == "vigente"
    exp_inconst = u_exp["estado"] == "inconstitucional"
    reforma_inciso_8 = (
        re.search(r"Sustit[úu]yase\s+el\s+inciso\s+octavo\s+del\s+art[íi]culo\s+28\.1", u_ref["texto"], re.I)
        is not None
    )
    m_f_sent = re.search(r"fecha_registro_oficial:\s*['\"]?(\d{4}-\d{2}-\d{2})['\"]?", sentencia_yaml_txt)
    check_req(m_f_sent is not None, "No se encontró fecha_registro_oficial en 72-24-IN_25.yaml")
    fecha_sent_iso = m_f_sent.group(1)
    fecha_sent_ord = _fecha_iso_a_ord(fecha_sent_iso)
    fecha_ref_ord = _fecha_ro_ec_a_ord(str(norma_ref_meta["ro_origen"]))

    # Verificar que art-28-1 vigente/inconstitucional carece de la norma matriz electoral expulsada
    # (elección directa / registro electoral / sufragio voluntario) y conserva únicamente el presupuesto huérfano
    t_exp_n = normalizar_ascii(u_exp["texto"])
    exp_carece_matriz_electoral = (
        "eleccion directa" not in t_exp_n
        and "registro electoral" not in t_exp_n
        and "sufragio es voluntario" not in t_exp_n
    )
    exp_contiene_presupuesto_huerfano = (
        "presupuesto del costo operativo del proceso electoral" in t_exp_n
        and "causal de destitucion de los vocales" in t_exp_n
    )
    sent_confirma = (
        "72-24-IN/25" in sentencia_yaml_txt
        and "unidad: art-28-1" in sentencia_yaml_txt
        and "alcance: artículo" in sentencia_yaml_txt
        and "accion: inconstitucional" in sentencia_yaml_txt
    )

    def _resolver(rv: bool, ei: bool, ri8: bool, f_ref: int, f_sent: int, sin_mat: bool, huerf: bool, sc: bool, etq: str):
        b_rv, b_ei, b_ri8, b_sm, b_hu, b_sc = z3.Bools("rv ei ri8 sm hu sc")
        i_fref, i_fsent = z3.Ints("f_ref f_sent")
        hechos = [
            b_rv == rv, b_ei == ei, b_ri8 == ri8, b_sm == sin_mat, b_hu == huerf, b_sc == sc,
            i_fref == f_ref, i_fsent == f_sent,
        ]
        # Reforma válida sobre norma matriz vigente exigiría target no inconstitucional O anterior a la expulsión
        s_val = z3.Solver()
        s_val.add(*hechos)
        s_val.add(z3.And(b_rv, b_ri8, z3.Or(z3.Not(b_ei), i_fref <= i_fsent)))
        r_val = check_z3(s_val, f"{etq}:validez_reforma")

        s_reb = z3.Solver()
        s_reb.add(*hechos)
        s_reb.add(z3.And(b_rv, b_ei, b_ri8, i_fref > i_fsent, b_sm, b_hu, b_sc))
        r_reb = check_z3(s_reb, f"{etq}:rebote_post_expulsion")
        return r_val, r_reb

    r_val, r_reb = _resolver(
        ref_vig, exp_inconst, reforma_inciso_8, fecha_ref_ord, fecha_sent_ord,
        exp_carece_matriz_electoral, exp_contiene_presupuesto_huerfano, sent_confirma, "CC6_03",
    )
    mut_ok = None
    if ejecutar_mutacion:
        # Mutación negativa end-to-end: fecha de reforma anterior a la sentencia (15-01-2025 <= 20-03-2025)
        meta_mut = copy.deepcopy(norma_ref_meta)
        meta_mut["ro_origen"] = "R.O. 10, Suplemento, 15-01-2025"
        m_res = evaluar_cc6_03_en_vivo(
            u_ref, meta_mut, u_exp, sentencia_yaml_txt, ejecutar_mutacion=False
        )
        mut_ok = (
            m_res["z3_validez_objeto"] == "SAT"
            and m_res["z3_testigo_rebote"] == "UNSAT"
            and (not m_res["certificado"])
        )

    return {
        "id": "CC6_03",
        "frente": "Frente 2 — Rebote de sentencias de la Corte Constitucional",
        "subclase": "2B_reforma_legislativa_posterior_sobre_inciso_de_articulo_expulsado",
        "sentencia_cc": f"72-24-IN/25 (R.O. Edición Constitucional No. 2, {fecha_sent_iso})",
        "norma": u_ref["norma"],
        "articulo_id": u_ref["id"],
        "origen_estado": u_ref["estado"],
        "destino_norma": u_exp["norma"],
        "destino_id": u_exp["id"],
        "destino_estado": u_exp["estado"],
        "fecha_reforma_ro": norma_ref_meta["ro_origen"],
        "fecha_reforma_ord": fecha_ref_ord,
        "fecha_sentencia_ro": fecha_sent_iso,
        "fecha_sentencia_ro_ord": fecha_sent_ord,
        "hechos_en_vivo": {
            "ref_vigente": ref_vig,
            "exp_inconstitucional": exp_inconst,
            "reforma_sustituye_inciso_octavo_28_1": reforma_inciso_8,
            "reforma_posterior_a_sentencia_ro": fecha_ref_ord > fecha_sent_ord,
            "exp_carece_matriz_electoral": exp_carece_matriz_electoral,
            "exp_contiene_presupuesto_huerfano": exp_contiene_presupuesto_huerfano,
            "sentencia_yaml_confirma_expulsion_integra": sent_confirma,
        },
        "z3_validez_objeto": r_val,
        "z3_testigo_rebote": r_reb,
        "z3_mutacion_negativa_ok": mut_ok,
        "certificado": (r_val == "UNSAT") and (r_reb == "SAT"),
        "cita_origen_verbatim": extraer_extracto_verbatim(u_ref["texto"], r"Sustit[úu]yase\s+el\s+inciso\s+octavo\s+del\s+art[íi]culo\s+28\.1", 220) if reforma_inciso_8 else "",
        "texto_destino_verbatim": recortar_verbatim(u_exp["texto"], 1100),
        "resumen": "La Disposición Reformatoria Segunda lit. c) de la Ley de Fortalecimiento y Sostenibilidad Crediticia (R.O. 136-5S, 01-10-2025) sustituye únicamente el «inciso octavo del artículo 28.1» de la Ley de Seguridad Social más de seis meses después de que la Sentencia CCE 72-24-IN/25 (R.O. E.C. 2, 20-03-2025) expulsara íntegramente dicho art. 28.1, dejando en el corpus un mandato presupuestario huérfano (con causal de destitución a vocales del IESS) para un proceso electoral jurídicamente inexistente.",
    }


def evaluar_cc6_04_en_vivo(
    u_orig: dict,
    u_dest: dict,
    *,
    ejecutar_mutacion: bool = True,
) -> dict:
    """Evalúa EN VIVO `CC6_04`: `ley-de-camaras-provinciales-de-turismo:art-3` (inconstitucionalidad
    parcial en Res. 0038-2007-TC con cuerpo operativo subsistente en lit. a) -> `art-4`
    (expulsión íntegra `(Declarado inconstitucional)` por Res. 0038-2007-TC)."""
    orig_est_parcial = u_orig["estado"] == "inconstitucional"
    orig_cuerpo_operativo = (
        len(u_orig["texto"].strip()) >= 400
        and re.search(r"cada\s+sector\s+de\s+actividad\s+ante\s+la\s+Asamblea\s+General,\s+seg[úu]n\s+lo\s+previsto\s+en\s+el\s+art[íi]culo\s+4\s+de\s+esta\s+Ley", u_orig["texto"], re.I)
        is not None
    )
    dest_inconst = u_dest["estado"] == "inconstitucional"
    dest_stub_total = "declarado inconstitucional" in normalizar_ascii(u_dest["texto"]) and len(u_dest["texto"].strip()) < 100

    def _resolver(op: bool, oco: bool, di: bool, dst: bool, etq: str):
        b_op, b_oco, b_di, b_dst = z3.Bools("op oco di dst")
        hechos = [b_op == op, b_oco == oco, b_di == di, b_dst == dst]
        s_val = z3.Solver()
        s_val.add(*hechos)
        s_val.add(z3.And(b_oco, z3.Not(b_di), z3.Not(b_dst)))
        r_val = check_z3(s_val, f"{etq}:validez_remision")

        s_reb = z3.Solver()
        s_reb.add(*hechos)
        s_reb.add(z3.And(b_op, b_oco, b_di, b_dst))
        r_reb = check_z3(s_reb, f"{etq}:rebote_parcial_sobre_integra")
        return r_val, r_reb

    r_val, r_reb = _resolver(orig_est_parcial, orig_cuerpo_operativo, dest_inconst, dest_stub_total, "CC6_04")
    mut_ok = None
    if ejecutar_mutacion:
        # Mutación negativa end-to-end sobre copia profunda de `u_dest` restaurado a `.vigente`
        u_dest_mut = copy.deepcopy(u_dest)
        u_dest_mut["estado"] = "vigente"
        u_dest_mut["texto"] = "Son sectores de actividad turística: alojamiento, alimentos y bebidas, operación, intermediación y transporte."
        m_res = evaluar_cc6_04_en_vivo(u_orig, u_dest_mut, ejecutar_mutacion=False)
        mut_ok = (
            m_res["z3_validez_objeto"] == "SAT"
            and m_res["z3_testigo_rebote"] == "UNSAT"
            and (not m_res["certificado"])
        )

    return {
        "id": "CC6_04",
        "frente": "Frente 2 — Rebote de sentencias de la Corte Constitucional",
        "subclase": "2C_cuerpo_operativo_subsistente_remitido_a_expulsion_integra",
        "sentencia_cc": "Resolución 0038-2007-TC (R.O. 336-2S, 2008-05-14)",
        "norma": u_orig["norma"],
        "articulo_id": u_orig["id"],
        "origen_estado": u_orig["estado"],
        "destino_norma": u_dest["norma"],
        "destino_id": u_dest["id"],
        "destino_estado": u_dest["estado"],
        "hechos_en_vivo": {
            "orig_estado_parcial_inconstitucional": orig_est_parcial,
            "orig_tiene_cuerpo_operativo_subsistente": orig_cuerpo_operativo,
            "dest_inconstitucional": dest_inconst,
            "dest_expulsion_integra_stub": dest_stub_total,
        },
        "z3_validez_objeto": r_val,
        "z3_testigo_rebote": r_reb,
        "z3_mutacion_negativa_ok": mut_ok,
        "certificado": (r_val == "UNSAT") and (r_reb == "SAT"),
        "cita_origen_verbatim": extraer_extracto_verbatim(u_orig["texto"], r"seg[úu]n\s+lo\s+previsto\s+en\s+el\s+art[íi]culo\s+4\s+de\s+esta\s+Ley", 120) if orig_cuerpo_operativo else "",
        "texto_destino_verbatim": re.sub(r"\s+", " ", u_dest["texto"]).strip(),
        "resumen": "La Res. 0038-2007-TC expulsó del art. 3 únicamente el inciso segundo del literal a), dejando subsistente la regla orgánica que exige designar representantes «por cada sector de actividad ante la Asamblea General, según lo previsto en el artículo 4 de esta Ley»; pero la misma resolución expulsó íntegramente el art. 4 («(Declarado inconstitucional)»), dejando sin definición legal los sectores de representación.",
    }


# ---------------------------------------------------------------------------
# Deduplicación 156/156 y cero regresiones contra 234/234 descartes históricos
# ---------------------------------------------------------------------------

def cargar_156_historicos_y_234_descartes(root: pathlib.Path, normas: list[dict]):
    ids_153, clave_a_ids_153, claves_desc_177, reg_desc_177, claves_desc_5abc, meta_5d = (
        az5d.cargar_153_historicos_y_223_descartes(root, normas)
    )
    z5d = json.loads((root / "lean" / "resultados" / "z3-f5-codigos-ampliado.json").read_text(encoding="utf-8"))
    ids_156 = set(ids_153)
    clave_a_ids_156 = {k: set(v) for k, v in clave_a_ids_153.items()}
    for h in z5d["hallazgos"]:
        ids_156.add(h["id"])
        clave_a_ids_156.setdefault((h["norma"], h["articulo_id"]), set()).add(h["id"])
        for a in h.get("articulos", []):
            clave_a_ids_156.setdefault((h["norma"], a), set()).add(h["id"])

    check_req(len(ids_156) == 156, f"Esperados 156 IDs históricos, hallados {len(ids_156)}")
    check_req(ids_156 == EXPECTED_156_HISTORICAL_IDS, f"Diferencia en conjunto 156 IDs históricos: {ids_156 ^ EXPECTED_156_HISTORICAL_IDS}")

    claves_desc_5abcd = set(claves_desc_5abc)
    n_desc_5d = len(z5d["candidatos_descartados"])
    check_req(n_desc_5d == 11, f"Esperados 11 descartes en 5D, hallados {n_desc_5d}")
    for d in z5d["candidatos_descartados"]:
        if d.get("norma") and d.get("articulo_id"):
            claves_desc_5abcd.add((d["norma"], d["articulo_id"]))

    por_origen = dict(meta_5d["descartados_historicos_por_origen"])
    por_origen["z3-f5-codigos-ampliado.json"] = n_desc_5d
    total_desc = sum(por_origen.values())
    check_req(total_desc == 234, f"Esperados 234 descartes históricos, hallados {total_desc}")

    meta = {
        "hallazgos_previos_verificados": len(ids_156),
        "claves_historicas_previas_verificadas": len(clave_a_ids_156),
        "duplicados_contra_156_previos": 0,
        "solapes_clave_contra_156_previos": 0,
        "descartados_historicos_totales": total_desc,
        "regresiones_contra_234_descartes": 0,
        "descartados_historicos_por_origen": por_origen,
    }
    return ids_156, clave_a_ids_156, claves_desc_177, reg_desc_177, claves_desc_5abcd, meta


def verificar_dedup_156_y_234(
    hallazgos: list[dict],
    ids_156: set[str],
    clave_a_ids_156: dict[tuple[str, str], set[str]],
    claves_desc_177: set[tuple[str, str]],
    reg_desc_177: list[dict],
    claves_desc_5abcd: set[tuple[str, str]],
) -> None:
    vistos_ids: set[str] = set()
    vistas_claves: set[tuple[str, str]] = set()
    for h in hallazgos:
        hid = h["id"]
        check_req(hid not in ids_156, f"Colisión de ID contra 156 previos: {hid}")
        check_req(hid not in vistos_ids, f"ID duplicado interno en Fase 6A: {hid}")
        vistos_ids.add(hid)

        clave = (h["norma"], h["articulo_id"])
        check_req(clave not in vistas_claves, f"Clave primaria duplicada en Fase 6A: {clave}")
        vistas_claves.add(clave)
        check_req(
            clave not in clave_a_ids_156,
            f"Solape de clave contra 156 previos en {hid}: {clave} -> {sorted(clave_a_ids_156.get(clave, set()))}",
        )
        check_req(
            clave not in claves_desc_5abcd,
            f"Regresión contra descartes históricos Fase 5 en {hid}: {clave}",
        )
        regs_177 = af5.verificar_regresion_descartes_177(
            [{"id": hid, "norma": h["norma"], "articulo_id": h["articulo_id"], "titulo": "", "descripcion": h.get("resumen", "")}],
            claves_desc_177,
            reg_desc_177,
        )
        check_req(not regs_177, f"Regresión contra 177 descartes históricos en {hid}: {regs_177}")


# ---------------------------------------------------------------------------
# Descartes documentados (19 candidatos auditados verbatim)
# ---------------------------------------------------------------------------

def construir_descartes_6a(art_map: dict[str, dict[str, dict]]) -> list[dict]:
    descartes = [
        {
            "id": "D6A_01",
            "frente": "Frente 1",
            "norma": "codigo-del-trabajo",
            "articulo_id": "art-409",
            "destino": "codigo-del-trabajo:art-539",
            "categoria": "falsa_alarma_solape_lexico",
            "motivo": "Aunque el primer inciso del art. 539 trata competencias generales del Ministerio de Trabajo, su inciso tercero sí fija las jurisdicciones territoriales de las Direcciones Regionales del Trabajo (Quito, Guayaquil, Cuenca, etc.) a las que remite el art. 409.",
        },
        {
            "id": "D6A_02",
            "frente": "Frente 1",
            "norma": "ley-de-inquilinato",
            "articulo_id": "art-35",
            "destino": "ley-de-inquilinato:art-28",
            "categoria": "falsa_alarma_solape_lexico",
            "motivo": "El art. 28 vigente sí contiene íntegramente vigentes los literales a), b) y c) sobre excepciones de plazo mínimo (hoteles/pensiones, residencia transitoria y exhibiciones/espectáculos de corta duración).",
        },
        {
            "id": "D6A_03",
            "frente": "Frente 1",
            "norma": "ley-de-companias",
            "articulo_id": "art-440",
            "destino": "ley-de-companias:art-442",
            "categoria": "falsa_alarma_solape_lexico",
            "motivo": "El art. 442 vigente regula exactamente el procedimiento de notificación de informes escritos de inspección, término de treinta días para descargos y resolución del Superintendente.",
        },
        {
            "id": "D6A_04",
            "frente": "Frente 1",
            "norma": "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p",
            "articulo_id": "art-18",
            "destino": "ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-20",
            "categoria": "lectura_compatible_no_incontrovertible",
            "motivo": "Aunque el art. 19 enumera los requisitos habilitantes de denuncia/declaración, el art. 20 fija los cuatro elementos obligatorios de validez del consentimiento informado; admite lectura literal compatible y se descarta bajo estándar de 0 falsos positivos.",
        },
        {
            "id": "D6A_05",
            "frente": "Frente 1",
            "norma": "ley-para-la-reforma-de-las-finanzas-publicas",
            "articulo_id": "art-57",
            "destino": "constitucion-de-la-republica-del-ecuador:art-35",
            "categoria": "transitoria_plazo_historico_agotado",
            "motivo": "La remisión al «numeral 9 del artículo 35» de la Constitución Política de 1998 forma parte de un mandato transitorio de 30 días posteriores a la promulgación de 1999 para reclasificar cargos públicos, ya agotado.",
        },
        {
            "id": "D6A_06",
            "frente": "Frente 1",
            "norma": "ley-para-la-reforma-de-las-finanzas-publicas",
            "articulo_id": "disposicion-general-quinta",
            "destino": "codigo-tributario:art-323",
            "categoria": "regimen_tributario_extinto",
            "motivo": "Aunque el art. 323 del Código Tributario vigente regula penas y no pago indebido, la Disposición General Quinta regula exclusivamente la devolución del extinto Impuesto a la Circulación de Capitales de 1999–2000.",
        },
        {
            "id": "D6A_07",
            "frente": "Frente 1",
            "norma": "ley-organica-de-comunicacion",
            "articulo_id": "disposicion-transitoria-decima-octava",
            "destino": "ley-de-companias:art-408",
            "categoria": "transitoria_plazo_historico_agotado",
            "motivo": "Aunque los arts. 406–410 de la Ley de Compañías migraron a cancelación de compañías domésticas, la DT 18.ª de la LOC fijó un plazo cerrado de adecuación de dos años desde 2013 ya vencido.",
        },
        {
            "id": "D6A_08",
            "frente": "Frente 1",
            "norma": "ley-de-reforma-tributaria",
            "articulo_id": "disposicion-final-unica",
            "destino": "codigo-tributario:art-10",
            "categoria": "clausula_entrada_en_vigencia_historica",
            "motivo": "Pese al desplazamiento +1 hacia el art. 11 del Código Tributario (Codificación 2005), la Disposición Final Única únicamente reguló la entrada en vigencia inicial de la Ley de Reforma Tributaria de 2001.",
        },
        {
            "id": "D6A_09",
            "frente": "Frente 2",
            "norma": "codigo-organico-general-de-procesos",
            "articulo_id": "art-104",
            "destino": "codigo-organico-general-de-procesos:art-363",
            "categoria": "salvado_por_sentencia_cc",
            "motivo": "La propia Sentencia CCE 6-22-IN/25 (párr. 19 y resolutiva 2) declaró que tras la Disposición Derogatoria Segunda de la LFP (2018) los arts. 102–106 COGEP ya no rigen para laudos arbitrales extranjeros y moduló retroactivamente el art. 363 num. 5 desde 2018.",
        },
        {
            "id": "D6A_10",
            "frente": "Frente 2",
            "norma": "ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de",
            "articulo_id": "art-4",
            "destino": "ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de:art-1",
            "categoria": "salvado_por_sentencia_cc",
            "motivo": "La Sentencia CCE 56-21-IN/23 (párrs. 97.iii y 100–103) mantuvo deliberadamente vigentes/modulados los arts. 4 y 5 como fuente de financiamiento mientras se expide una nueva ley orgánica para los beneficiarios con ultractividad.",
        },
        {
            "id": "D6A_11",
            "frente": "Frente 2",
            "norma": "ley-de-regimen-tributario-interno",
            "articulo_id": "disposicion-transitoria-tercera-2",
            "destino": "ley-de-regimen-tributario-interno:art-89-innum-2",
            "categoria": "efectos_diferidos_obligaciones_pasadas",
            "motivo": "La Sentencia CCE 58-11-IN/22 expulsó el Impuesto Ambiental a la Contaminación Vehicular con efectos diferidos desde 01-01-2025; la regla de extinción de obligaciones pendientes por chatarrización sigue siendo coherente respecto de deudas devengadas hasta 2024.",
        },
        {
            "id": "D6A_12",
            "frente": "Frente 2",
            "norma": "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj",
            "articulo_id": "disposicion-transitoria-tercera",
            "destino": "ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-15",
            "categoria": "transitoria_plazo_historico_agotado",
            "motivo": "Aunque la Sentencia 002-18-SIN-CC expulsó el art. 15 (tope de 24 SBU a utilidades), la DT Tercera únicamente fijó la fecha de entrada en vigor al 1 de enero de 2016, ya agotada.",
        },
        {
            "id": "D6A_13",
            "frente": "Frente 2",
            "norma": "ley-organica-del-sistema-nacional-de-contratacion-publica",
            "articulo_id": "disposicion-transitoria-primera",
            "destino": "ley-organica-de-integridad-publica",
            "categoria": "clausula_transitoria_seguridad_juridica",
            "motivo": "La Sentencia CCE 52-25-IN/25 expulsó la LOIP con efectos hacia el futuro en contratación pública; la cláusula transitoria de la LOSNCP que respeta trámites y contratos ya iniciados al amparo de la LOIP es coherente y no un rebote roto.",
        },
        {
            "id": "D6A_14",
            "frente": "Frente 2",
            "norma": "codigo-organico-de-la-funcion-judicial",
            "articulo_id": "art-230-3",
            "destino": "codigo-organico-de-la-funcion-judicial:art-230-1",
            "categoria": "salvado_por_restitucion_sentencia_cc",
            "motivo": "La Sentencia CCE 51-25-IN/25 expulsó la adición de «conflicto armado interno» al art. 230.1 restableciendo su texto de 2020; el numeral 1 del art. 230.1 sigue vigente y operativo para delitos de corrupción y crimen organizado.",
        },
        {
            "id": "D6A_15",
            "frente": "Frente 1",
            "norma": "ley-para-la-reforma-de-las-finanzas-publicas",
            "articulo_id": "art-42",
            "destino": "codigo-tributario:art-20",
            "categoria": "regimen_tributario_extinto",
            "motivo": "Los arts. 38–43 de la Ley 99-24 crearon un impuesto extraordinario único por el año 1999 sobre vehículos motorizados (no el impuesto anual permanente, que rige en la Ley de Reforma Tributaria de 2001 cuyo art. 11 ya incluye la concordancia «20 (21)»); se descarta por régimen tributario histórico extinguido.",
        },
        {
            "id": "D6A_16",
            "frente": "Frente 1",
            "norma": "ley-del-registro-unico-de-contribuyentes",
            "articulo_id": "art-20",
            "destino": "codigo-tributario:art-355",
            "categoria": "concordancia_editorial_no_oficial",
            "motivo": "La Codificación de la Ley del RUC (12-08-2004) es anterior a la Codificación del Código Tributario (14-06-2005); el paréntesis «(355)» tras «artículo 394» constituye una concordancia editorial no oficial desplazada en +1 respecto del antiguo art. 354, consistente con el descarte previo del Bloque 2 sobre el art. 21 de la misma Ley.",
        },
        {
            "id": "D6A_17",
            "frente": "Frente 1",
            "norma": "ley-para-la-reforma-de-las-finanzas-publicas",
            "articulo_id": "disposicion-general-tercera",
            "destino": "constitucion-de-la-republica-del-ecuador:art-271",
            "categoria": "habilitacion_constitucional_1998_superada_art301_cre",
            "motivo": "La habilitación al Presidente para otorgar exoneraciones tributarias por Decreto bajo el art. 271 inc. 2 de la Constitución de 1998 fue materialmente suprimida por la reserva de ley estricta del art. 301 de la Constitución de 2008 (no se trata de una deriva vigente->vigente por mera renumeración).",
        },
        {
            "id": "D6A_18",
            "frente": "Frente 1",
            "norma": "ley-organica-de-la-procuraduria-general-del-estado",
            "articulo_id": "disposicion-final-segunda",
            "destino": "constitucion-de-la-republica-del-ecuador:art-143",
            "categoria": "clausula_entrada_en_vigencia_historica",
            "motivo": "Cláusula final declarativa de jerarquía orgánica y entrada en vigencia de la Codificación de 2004 que invoca el art. 143 de la Constitución de 1998; sin impacto operativo sustantivo en régimen vigente, consistente con D6A_08.",
        },
        {
            "id": "D6A_19",
            "frente": "Frente 2",
            "norma": "ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional",
            "articulo_id": "art-6",
            "destino": "ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-4",
            "categoria": "par_gemelo_consolidado_en_cc6_04",
            "motivo": "Segundo de los dos pares detectados en `pares_parcial_activo_a_stub_inconstitucional`: remite al mismo art. 4 expulsado por Res. 0038-2007-TC ya certificado en `CC6_04` (`art-3 -> art-4`), y `art-6` consta además referenciado como destino parcial en el descarte histórico de Fase 4A; se documenta como descarte para cerrar el 2/2 de la telemetría sin duplicar el hallazgo ni solapar el catálogo previo.",
        },
    ]
    # Verificar en vivo que todos los descartes anclan a unidades existentes del corpus
    for d in descartes:
        check_req(
            d["articulo_id"] in art_map.get(d["norma"], {}),
            f"Descarte {d['id']} apunta a unidad ausente en corpus: {d['norma']}:{d['articulo_id']}",
        )
    return descartes


def construir_auditoria_z3(root: pathlib.Path = ROOT) -> dict:
    huella_normas, huella_420, normas, norma_map, articulos, art_map, idx_map, est_counts = (
        cargar_corpus_y_indices(root)
    )
    tabla = construir_tabla_citas(root, normas)
    telemetria = barrido_telemetria_420(normas, articulos, art_map, tabla)

    # Evaluar Frente 1 (10 hallazgos DS01..DS10)
    hallazgos_f1: list[dict] = []
    for esp in ESPEC_DERIVA_SEMANTICA:
        u_orig = art_map[esp["origen_norma"]][esp["origen_id"]]
        u_dest = art_map[esp["destino_norma"]][esp["destino_id"]]
        u_ref = None
        if esp.get("ref_verdadera") is not None:
            rs, rid, _ = esp["ref_verdadera"]
            u_ref = art_map[rs][rid]
        res = evaluar_deriva_semantica_en_vivo(esp, u_orig, u_dest, u_ref, ejecutar_mutacion=True)
        check_req(res["certificado"], f"Hallazgo Frente 1 no certificó en vivo: {esp['id']}")
        check_req(res["z3_mutacion_negativa_ok"] is True, f"Mutación negativa falló en {esp['id']}")
        res["origen_idx"] = idx_map[esp["origen_norma"]][esp["origen_id"]]
        res["destino_idx"] = idx_map[esp["destino_norma"]][esp["destino_id"]]
        if esp.get("ref_verdadera") is not None:
            rs, rid, _ = esp["ref_verdadera"]
            res["ref_verdadera"]["idx"] = idx_map[rs][rid]
        hallazgos_f1.append(res)

    # Evaluar Frente 2 (4 hallazgos CC6_01..CC6_04)
    sent_22_19 = (root / "fuentes" / "sentencias" / "22-19-IN_25.yaml").read_text(encoding="utf-8")
    sent_72_24 = (root / "fuentes" / "sentencias" / "72-24-IN_25.yaml").read_text(encoding="utf-8")

    cc1 = evaluar_cc6_01_o_02_en_vivo(
        "CC6_01",
        art_map["ley-organica-de-simplificacion-y-progresividad-tributaria"]["art-58"],
        art_map["ley-organica-de-las-personas-adultas-mayores"]["disposicion-derogatoria-novena"],
        art_map["ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud"]["art-47"],
        sent_22_19,
        patron_orig=r"Interpr[ée]tese\s+la\s+Disposici[óo]n\s+Derogatoria\s+Novena",
        unidad_exp_yaml="disposicion-derogatoria-novena",
        resumen="El art. 58 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria contiene una interpretación auténtica cuyo único objeto normativo es la Disposición Derogatoria Novena de la LOPAM, expulsada íntegramente por la Sentencia CCE 22-19-IN/25 (R.O. E.C. 23, 15-04-2025), que además moduló el art. 47 de la Ley de Incentivos.",
        ejecutar_mutacion=True,
    )
    cc1["origen_idx"] = idx_map["ley-organica-de-simplificacion-y-progresividad-tributaria"]["art-58"]
    cc1["destino_idx"] = idx_map["ley-organica-de-las-personas-adultas-mayores"]["disposicion-derogatoria-novena"]
    cc1["unidad_modulada_vinculada"]["idx"] = idx_map["ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud"]["art-47"]

    cc2 = evaluar_cc6_01_o_02_en_vivo(
        "CC6_02",
        art_map["ley-organica-de-simplificacion-y-progresividad-tributaria"]["art-59"],
        art_map["ley-organica-de-las-personas-adultas-mayores"]["disposicion-derogatoria-decima"],
        art_map["ley-organica-para-el-equilibrio-de-las-finanzas-publicas"]["art-5"],
        sent_22_19,
        patron_orig=r"Interpr[ée]tese\s+la\s+Disposici[óo]n\s+Derogatoria\s+D[ée]cima",
        unidad_exp_yaml="disposicion-derogatoria-decima",
        resumen="El art. 59 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria interpreta exclusivamente la Disposición Derogatoria Décima de la LOPAM, expulsada íntegramente por la Sentencia CCE 22-19-IN/25 (R.O. E.C. 23, 15-04-2025), que además moduló el art. 5 de la Ley Orgánica para el Equilibrio de las Finanzas Públicas.",
        ejecutar_mutacion=True,
    )
    cc2["origen_idx"] = idx_map["ley-organica-de-simplificacion-y-progresividad-tributaria"]["art-59"]
    cc2["destino_idx"] = idx_map["ley-organica-de-las-personas-adultas-mayores"]["disposicion-derogatoria-decima"]
    cc2["unidad_modulada_vinculada"]["idx"] = idx_map["ley-organica-para-el-equilibrio-de-las-finanzas-publicas"]["art-5"]

    cc3 = evaluar_cc6_03_en_vivo(
        art_map["ley-de-fortalecimiento-y-sostenibilidad-crediticia"]["disposicion-reformatoria-segunda"],
        norma_map["ley-de-fortalecimiento-y-sostenibilidad-crediticia"],
        art_map["ley-de-seguridad-social"]["art-28-1"],
        sent_72_24,
        ejecutar_mutacion=True,
    )
    cc3["origen_idx"] = idx_map["ley-de-fortalecimiento-y-sostenibilidad-crediticia"]["disposicion-reformatoria-segunda"]
    cc3["destino_idx"] = idx_map["ley-de-seguridad-social"]["art-28-1"]

    cc4 = evaluar_cc6_04_en_vivo(
        art_map["ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional"]["art-3"],
        art_map["ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional"]["art-4"],
        ejecutar_mutacion=True,
    )
    cc4["origen_idx"] = idx_map["ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional"]["art-3"]
    cc4["destino_idx"] = idx_map["ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional"]["art-4"]

    hallazgos_f2 = [cc1, cc2, cc3, cc4]
    for hf2 in hallazgos_f2:
        check_req(hf2["certificado"], f"Hallazgo Frente 2 no certificó en vivo: {hf2['id']}")
        check_req(hf2["z3_mutacion_negativa_ok"] is True, f"Mutación negativa falló en {hf2['id']}")

    hallazgos = hallazgos_f1 + hallazgos_f2
    ids_156, clave_a_ids_156, claves_desc_177, reg_desc_177, claves_desc_5abcd, meta_dedup = (
        cargar_156_historicos_y_234_descartes(root, normas)
    )
    verificar_dedup_156_y_234(hallazgos, ids_156, clave_a_ids_156, claves_desc_177, reg_desc_177, claves_desc_5abcd)

    descartes = construir_descartes_6a(art_map)

    return {
        "bloque": "Fase 6A — Deriva semántica en citas vigentes y rebotes de sentencias CC (420 leyes)",
        "z3_version": z3.get_version_string(),
        "corpus": {
            "huella_normas_sha256_12": huella_normas,
            "huella_articulos420_sha256_12": huella_420,
            "total_normas": 420,
            "total_unidades": 31380,
            "estados_unidades": est_counts,
        },
        "telemetria_barrido_420": telemetria,
        "resumen": {
            "errores_previos_certificados": 156,
            "nuevos_frente1_deriva_semantica": len(hallazgos_f1),
            "nuevos_frente2_rebote_cc": len(hallazgos_f2),
            "total_nuevos_fase6a": len(hallazgos),
            "total_acumulado_certificado": 156 + len(hallazgos),
            "descartes_documentados_fase6a": len(descartes),
            "descartes_frente1": sum(1 for d in descartes if d["frente"] == "Frente 1"),
            "descartes_frente2": sum(1 for d in descartes if d["frente"] == "Frente 2"),
            "pruebas_mutacion_negativa_z3_ok": sum(1 for h in hallazgos if h["z3_mutacion_negativa_ok"]),
        },
        "deduplicacion": meta_dedup,
        "hallazgos": hallazgos,
        "candidatos_descartados": descartes,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Auditor Z3 5.5.0 del Bloque 6A (Deriva Semántica y Rebotes CC).")
    parser.add_argument("--verificar", action="store_true", help="Verifica byte a byte el JSON existente sin reescribir.")
    args = parser.parse_args()

    out = construir_auditoria_z3(ROOT)
    serial = json.dumps(out, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(OUT_JSON.exists(), f"Falta {OUT_JSON}")
        actual = OUT_JSON.read_text(encoding="utf-8")
        check_req(actual == serial, f"{OUT_JSON} está desactualizado respecto de la ejecución en vivo")
        print(
            f"  OK z3-f6-deriva-rebote.json verificado: {out['resumen']['total_nuevos_fase6a']} nuevos "
            f"(F1={out['resumen']['nuevos_frente1_deriva_semantica']}, F2={out['resumen']['nuevos_frente2_rebote_cc']}), "
            f"acum={out['resumen']['total_acumulado_certificado']}, descartes={out['resumen']['descartes_documentados_fase6a']}"
        )
        return 0

    RES_DIR.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(serial, encoding="utf-8")
    print(
        f"  OK generado {OUT_JSON.relative_to(ROOT)}: {out['resumen']['total_nuevos_fase6a']} nuevos "
        f"(F1={out['resumen']['nuevos_frente1_deriva_semantica']}, F2={out['resumen']['nuevos_frente2_rebote_cc']}), "
        f"acum={out['resumen']['total_acumulado_certificado']}, descartes={out['resumen']['descartes_documentados_fase6a']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
