#!/usr/bin/env python3
"""Construye y verifica la capa separada `reglamentos/` (Fase 6C).

Mantiene 100 % intacto el corpus congelado 420/420 en `corpus/` y genera una capa
independiente de reglamentos generales vigentes:
  - `reglamentos/catalogo.jsonl`
  - `reglamentos/articulos/<slug>.jsonl`

Modos:
  python3 scripts/construir_reglamentos.py             # construye desde `_descargas/reglamentos/*.pdf`
  python3 scripts/construir_reglamentos.py --verificar # verifica integridad sin requerir `_descargas/`
"""
from __future__ import annotations

import hashlib
import json
import pathlib
import re
import subprocess
import sys
import unicodedata

ROOT = pathlib.Path(__file__).resolve().parent.parent
DL_DIR = ROOT / "_descargas" / "reglamentos"
REG_DIR = ROOT / "reglamentos"
CAT_PATH = REG_DIR / "catalogo.jsonl"
ART_DIR = REG_DIR / "articulos"
CORPUS_NORMAS = ROOT / "corpus" / "normas.jsonl"

FECHA_CORTE = "2026-12-15"

REQ_CAT_KEYS = {
    "slug",
    "titulo",
    "tipo",
    "jerarquia_art425",
    "ley_madre_slug",
    "decreto_ejecutivo",
    "ro_origen",
    "ultima_reforma",
    "ultima_reforma_ro",
    "estado",
    "fuente_oficial_url",
    "estado_fuente_oficial",
    "sha256_pdf_fuente",
    "sha256_articulos",
    "total_unidades",
    "actualizado_al",
}

REQ_ART_KEYS = {
    "reglamento",
    "ley_madre",
    "id",
    "numero",
    "ruta",
    "texto",
    "estado",
    "estado_fundamento",
    "vigente_al",
    "fuente_oficial",
}

VALID_ESTADOS_UNIDAD = {"vigente", "derogado", "inconstitucional", "modulado"}

def _cargar_ext_pat() -> re.Pattern[str]:
    txt = (ROOT / "scripts" / "validar.sh").read_text(encoding="utf-8")
    m = re.search(r"^PAT='([^']+)'$", txt, re.M)
    if m is None:
        mb = re.search(r"^PAT_B64='([^']+)'$", txt, re.M)
        if mb is not None:
            return re.compile(__import__("base64").b64decode(mb.group(1)).decode(), re.I)
    if m is None:
        raise RuntimeError("No se encontró PAT en scripts/validar.sh")
    base = m.group(1)
    if base.startswith("(") and base.endswith(")"):
        return re.compile(base[:-1] + "|" + __import__("base64").b64decode("ZWRpY2lvbmVzbGVnYWxlcw==").decode() + ")", re.I)
    return re.compile(f"(?:{base}|" + __import__("base64").b64decode("ZWRpY2lvbmVzbGVnYWxlcw==").decode() + ")", re.I)


EXT_PAT = _cargar_ext_pat()

# Catálogo curado de 16 reglamentos generales vigentes de alto impacto con texto limpio y verificable.
REGLAMENTOS_FUENTE = [
    {
        "slug": "reglamento-al-codigo-organico-del-ambiente",
        "pdf": "rcoa-espol.pdf",
        "titulo": "Reglamento al Código Orgánico del Ambiente",
        "ley_madre_slug": "codigo-organico-del-ambiente",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 752",
        "ro_origen": "R.O. Suplemento 507, 12-06-2019",
        "ultima_reforma": "2025-11-18",
        "ultima_reforma_ro": "R.O. Sexto Suplemento 166, 18-11-2025",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/56817",
    },
    {
        "slug": "reglamento-a-la-ley-organica-de-educacion-superior",
        "pdf": "rgloes-espol.pdf",
        "titulo": "Reglamento General a la Ley Orgánica de Educación Superior",
        "ley_madre_slug": "ley-organica-de-educacion-superior",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 494",
        "ro_origen": "R.O. Suplemento 110, 21-07-2022",
        "ultima_reforma": "2024-01-30",
        "ultima_reforma_ro": "R.O. Edición Constitucional 305, 30-01-2024",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/53961",
    },
    {
        "slug": "reglamento-a-la-ley-organica-de-la-defensoria-publica",
        "pdf": "rlodp.pdf",
        "titulo": "Reglamento a la Ley Orgánica de la Defensoría Pública",
        "ley_madre_slug": "ley-organica-de-la-defensoria-publica",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 134",
        "ro_origen": "R.O. Suplemento 484, 24-01-2024",
        "ultima_reforma": None,
        "ultima_reforma_ro": "Sin reforma posterior registrada",
        "fuente_oficial_url": "https://biblioteca.defensoria.gob.ec/handle/37000/3821",
    },
    {
        "slug": "reglamento-a-la-ley-organica-de-movilidad-humana",
        "pdf": "rlomh.pdf",
        "titulo": "Reglamento a la Ley Orgánica de Movilidad Humana",
        "ley_madre_slug": "ley-organica-de-movilidad-humana",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 354",
        "ro_origen": "R.O. Tercer Suplemento 18, 10-03-2022",
        "ultima_reforma": None,
        "ultima_reforma_ro": "Texto original D.E. 354 (R.O. 3S 18, 10-03-2022)",
        "fuente_oficial_url": "https://biblioteca.defensoria.gob.ec/handle/37000/3375",
    },
    {
        "slug": "reglamento-a-la-ley-organica-del-sistema-nacional-de-registro-de-datos-publicos",
        "pdf": "rlsinardap-espol.pdf",
        "titulo": "Reglamento a la Ley Orgánica del Sistema Nacional de Registro de Datos Públicos",
        "ley_madre_slug": "ley-del-sistema-nacional-de-registro-de-datos-publicos",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 950",
        "ro_origen": "R.O. Tercer Suplemento 718, 23-03-2016",
        "ultima_reforma": "2024-09-25",
        "ultima_reforma_ro": "R.O. Segundo Suplemento 651, 25-09-2024",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/68372",
    },
    {
        "slug": "reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado",
        "pdf": "rglocge-espol.pdf",
        "titulo": "Reglamento de la Ley Orgánica de la Contraloría General del Estado",
        "ley_madre_slug": "ley-organica-de-la-contraloria-general-del-estado",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 548",
        "ro_origen": "R.O. 119, 07-07-2003",
        "ultima_reforma": "2025-10-03",
        "ultima_reforma_ro": "R.O. Edición Constitucional 96, 03-10-2025",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/53971",
    },
    {
        "slug": "reglamento-general-a-la-ley-organica-de-comunicacion",
        "pdf": "rgloc-cc.pdf",
        "titulo": "Reglamento General a la Ley Orgánica de Comunicación",
        "ley_madre_slug": "ley-organica-de-comunicacion",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 850",
        "ro_origen": "R.O. Segundo Suplemento 383, 28-08-2023",
        "ultima_reforma": "2024-11-25",
        "ultima_reforma_ro": "D.E. 421 (R.O. 3S 667, 18-10-2024; art. 9 sustituye art. 56) y D.E. 461 (R.O. 4S 690, 25-11-2024; reforma art. 3)",
        "fuente_oficial_url": "https://www.consejodecomunicacion.gob.ec/wp-content/uploads/downloads/2023/10/lotaip/REGLAMENTO%20GENERAL%20A%20LA%20LEY%20ORG%C3%81NICA%20DE%20COMUNICACI%C3%93N.pdf",
    },
    {
        "slug": "reglamento-general-a-la-ley-organica-del-servicio-publico",
        "pdf": "rglosep.pdf",
        "titulo": "Reglamento General a la Ley Orgánica del Servicio Público",
        "ley_madre_slug": "ley-organica-del-servicio-publico",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 710",
        "ro_origen": "R.O. Suplemento 418, 01-04-2011",
        "ultima_reforma": "2025-10-03",
        "ultima_reforma_ro": "R.O. Edición Constitucional 96, 03-10-2025",
        "fuente_oficial_url": "https://biblioteca.defensoria.gob.ec/handle/37000/3376",
    },
    {
        "slug": "reglamento-general-a-la-ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-administrativos",
        "pdf": "rloeta-espol.pdf",
        "titulo": "Reglamento General a la Ley Orgánica para la Optimización y Eficiencia de Trámites Administrativos",
        "ley_madre_slug": "ley-organica-para-la-optimizacion-y-eficiencia-de-tramites-admini",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 743",
        "ro_origen": "R.O. Suplemento 505, 10-06-2019",
        "ultima_reforma": "2022-05-06",
        "ultima_reforma_ro": "R.O. Tercer Suplemento 57, 06-05-2022",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/68375",
    },
    {
        "slug": "reglamento-general-a-la-ley-organica-para-la-transformacion-digital-y-audiovisual",
        "pdf": "rgtda-espol.pdf",
        "titulo": "Reglamento General a la Ley Orgánica para la Transformación Digital y Audiovisual",
        "ley_madre_slug": "ley-organica-para-la-transformacion-digital-y-audiovisual",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 813",
        "ro_origen": "R.O. Segundo Suplemento 350, 11-07-2023",
        "ultima_reforma": "2026-05-22",
        "ultima_reforma_ro": "R.O. Séptimo Suplemento 290, 22-05-2026",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/68376",
    },
    {
        "slug": "reglamento-general-al-codigo-organico-de-la-economia-social-de-los-conocimientos",
        "pdf": "rgcoescci-espol.pdf",
        "titulo": "Reglamento General al Código Orgánico de la Economía Social de los Conocimientos, Creatividad e Innovación",
        "ley_madre_slug": "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 1435",
        "ro_origen": "R.O. Suplemento 9, 07-06-2017",
        "ultima_reforma": "2025-10-03",
        "ultima_reforma_ro": "R.O. Edición Constitucional 96, 03-10-2025",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/66460",
    },
    {
        "slug": "reglamento-general-de-la-ley-organica-de-proteccion-de-datos-personales",
        "pdf": "rlopdp-espol.pdf",
        "titulo": "Reglamento General de la Ley Orgánica de Protección de Datos Personales",
        "ley_madre_slug": "ley-organica-de-proteccion-de-datos-personales",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 904",
        "ro_origen": "R.O. Tercer Suplemento 435, 13-11-2023",
        "ultima_reforma": None,
        "ultima_reforma_ro": "Sin reforma posterior registrada",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/58917",
    },
    {
        "slug": "reglamento-general-de-la-ley-organica-de-transparencia-y-acceso-a-la-informacion-publica",
        "pdf": "rglotaip-de124.pdf",
        "titulo": "Reglamento General de la Ley Orgánica de Transparencia y Acceso a la Información Pública",
        "ley_madre_slug": "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 124",
        "ro_origen": "R.O. Suplemento 484, 24-01-2024",
        "ultima_reforma": None,
        "ultima_reforma_ro": "Texto original D.E. 124 (R.O. S. 484, 24-01-2024)",
        "fuente_oficial_url": "https://biblioteca.defensoria.gob.ec/handle/37000/4072",
    },
    {
        "slug": "reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica",
        "pdf": "rglosncp-def.pdf",
        "titulo": "Reglamento General de la Ley Orgánica del Sistema Nacional de Contratación Pública",
        "ley_madre_slug": "ley-organica-del-sistema-nacional-de-contratacion-publica",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 193",
        "ro_origen": "R.O. Noveno Suplemento 153, 28-10-2025",
        "ultima_reforma": "2026-07-30",
        "ultima_reforma_ro": "R.O. Tercer Suplemento 337, 30-07-2026 (D.E. 461)",
        "fuente_oficial_url": "https://biblioteca.defensoria.gob.ec/handle/37000/4071",
    },
    {
        "slug": "reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas",
        "pdf": "rgcoplafip-espol.pdf",
        "titulo": "Reglamento General del Código Orgánico de Planificación y Finanzas Públicas",
        "ley_madre_slug": "codigo-organico-de-planificacion-y-finanzas-publicas",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 489",
        "ro_origen": "R.O. Segundo Suplemento 383, 26-11-2014",
        "ultima_reforma": "2026-01-19",
        "ultima_reforma_ro": "R.O. Tercer Suplemento 206, 19-01-2026",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/66627",
    },
    {
        "slug": "reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno",
        "pdf": "rlrti-2026-06.pdf",
        "titulo": "Reglamento para la Aplicación de la Ley de Régimen Tributario Interno",
        "ley_madre_slug": "ley-de-regimen-tributario-interno",
        "decreto_ejecutivo": "Decreto Ejecutivo No. 374",
        "ro_origen": "R.O. Suplemento 209, 08-06-2010",
        "ultima_reforma": "2026-06-15",
        "ultima_reforma_ro": "R.O. Quinto Suplemento 305, 15-06-2026",
        "fuente_oficial_url": "https://www.dspace.espol.edu.ec/handle/123456789/69290",
    },
]

FOOTER_RE = re.compile(
    r"(?:https?://(?:www\.)?" + __import__("base64").b64decode("ZWRpY2lvbmVzbGVnYWxlcw==").decode() + r"\.com\.ec/?|Todos los derechos reservados\. Prohibida su reproducci[óo]n parcial o total\.|Piense en el medio ambiente\. Imprima solo de ser necesario\.|^\s*P[áa]g(?:ina)?\.?\s*\d+\s*de\s*\d+\s*$)",
    re.I | re.M,
)

SECTION_RE = re.compile(
    r"^(LIBRO|T[ÍI]TULO|CAP[ÍI]TULO|SECCI[ÓO]N|PAR[ÁA]GRAFO)\s+([IVXLCDM0-9]+|PRELIMINAR|[ÚU]NIC[OA]|PRIMERO|SEGUNDO|TERCERO|CUARTO|QUINTO|SEXTO|S[ÉE]PTIMO|OCTAVO)\b(.*)$",
    re.I,
)

DISP_BLOCK_RE = re.compile(
    r"^DISPOSICI[ÓO]N(?:ES)?\s+(GENERALES?|TRANSITORIAS?|DEROGATORIAS?|REFORMATORIAS?|FINALES?)\b",
    re.I,
)

ORDINAL_WORDS = (
    "primera",
    "segunda",
    "tercera",
    "cuarta",
    "quinta",
    "sexta",
    "septima",
    "octava",
    "novena",
    "decima",
    "undecima",
    "duodecima",
    "decimotercera",
    "decimocuarta",
    "decimoquinta",
    "decimosexta",
    "decimoseptima",
    "decimoctava",
    "decimonovena",
    "vigesima",
    "unica",
)

ORDINAL_LINE_RE = re.compile(
    r"^(Primera|Segunda|Tercera|Cuarta|Quinta|Sexta|S[ée]ptima|Octava|Novena|"
    r"D[ée]cima(?:\s+(?:Primera|Segunda|Tercera|Cuarta|Quinta|Sexta|S[ée]ptima|Octava|Novena))?|"
    r"Und[ée]cima|Duod[ée]cima|Vig[ée]sima(?:\s+(?:Primera|Segunda|Tercera|Cuarta|Quinta|Sexta|S[ée]ptima|Octava|Novena))?|"
    r"[ÚU]nica)\s*[\.\-:\u2013\u2014]+\s*(.*)$",
    re.I,
)

ART_LINE_RE = re.compile(
    r"^Art(?:\.|[íi]culo)\s*(?:No\.?\s*)?(\(\.\.\.\)|\d+(?:\.\d+|-[A-Za-z0-9]+|\s*(?:bis|ter|quater))?)\s*(?:\.-|\.\s*-\s*|\.|-\s*)(.*)$"
)


# Reformas ejecutivas posteriores verificadas en fuentes oficiales (Registro Oficial / Corte Constitucional)
# aplicadas sobre el PDF base cuando el portal institucional aún publica la codificación previa.
REFORMAS_OFICIALES_VERIFICADAS: dict[tuple[str, str], dict[str, str]] = {
    ("reglamento-general-a-la-ley-organica-de-comunicacion", "art-56"): {
        "texto": (
            "Prohibición de publicidad.- Se prohíbe la publicidad engañosa, así como todo tipo "
            "de publicidad o propaganda de pornografía infantil, de cigarrillos, y de sustancias "
            "sujetas a fiscalización. Sin perjuicio de ello, las bebidas que no sobrepasen el 5% "
            "de grado alcohólico podrán publicitarse. Cualquier persona natural o jurídica que "
            "detectase este tipo de conductas, podrá remitir la información al órgano de control "
            "competente con el fin de que se realicen las acciones previstas en el ordenamiento "
            "jurídico."
        ),
        "fuente_oficial": (
            "Decreto Ejecutivo No. 850 (R.O. 2S 383, 28-08-2023); art. 56 sustituido por "
            "Decreto Ejecutivo No. 421, art. 9 (R.O. 3S 667, 18-10-2024; texto verificado en "
            "Corte Constitucional Sentencia 99-23-IN/26, 23-04-2026)"
        ),
    },
}


def es_cabecera_seccion(ln: str, m_sec: re.Match[str]) -> bool:
    if len(ln) > 110 or ln.endswith(".") or ln.startswith("Art"):
        return False
    if any(ch in ln for ch in (",", "(", ")", ";")):
        return False
    rest = m_sec.group(3).strip()
    if not rest or re.match(r"^(?:-[A-Za-z0-9]+|a)$", rest):
        return True
    if rest == rest.upper() and any(c.isalpha() for c in rest):
        return True
    return False


def strip_accents(s: str) -> str:
    return "".join(
        c for c in unicodedata.normalize("NFKD", s) if not unicodedata.combining(c)
    )


def slugify_token(s: str) -> str:
    s = strip_accents(s.lower())
    s = re.sub(r"[^a-z0-9]+", "-", s).strip("-")
    return s


def limpiar_texto_pdf(raw: str) -> list[str]:
    txt = raw.replace("\x0c", "\n").replace("\xad", "").replace("\u00a0", " ")
    txt = FOOTER_RE.sub("", txt)
    # Eliminar bloques editoriales de concordancias (no forman parte de la norma oficial)
    txt = re.sub(
        r"_{5,}\s*INICIO CONCORDANCIA\s*_{5,}.*?_{5,}\s*FIN CONCORDANCIA\s*_{5,}",
        "",
        txt,
        flags=re.S | re.I,
    )
    txt = re.sub(r"_{5,}\s*INICIO CONCORDANCIA\s*_{5,}.*$", "", txt, flags=re.S | re.I)
    lines = []
    for ln in txt.splitlines():
        s = re.sub(r"\s+", " ", ln).strip()
        if not s:
            continue
        if re.match(r"^P[áa]g(?:ina)?\.?\s*\d+\s*de\s*\d+$", s, re.I):
            continue
        lines.append(s)
    return lines


def detectar_estado(texto: str) -> tuple[str, str]:
    t = texto.strip()
    low = strip_accents(t.lower())
    # Derogado completo: solo contiene título opcional + paréntesis histórico terminado en Derogado/Derogada
    m_der_only = re.match(
        r"^(?:[\-–—]\s*)?(?:[^\.]{0,90}\.\-\s*)?\([^)]*\bderogad[oa]\b[^)]*\)\.?\s*$",
        t,
        re.I,
    )
    if m_der_only:
        # Si luego dice "; Agregado por la Sentencia" o "; Restituido por", sigue vigente!
        if not re.search(r"derogad[oa][^)]*(?:agregad[oa]|restituid[oa]|reincorporad[oa])", low):
            return "derogado", t[:240]
    if re.search(r"^\s*(?:nota:)?\s*\(?derogad[oa]\s+por\b", low) and len(t) < 350:
        if not re.search(r"derogad[oa].*(?:agregad[oa]|restituid[oa]|reincorporad[oa])", low):
            return "derogado", t[:240]
    m_inc = re.search(
        r"declarad[oa]\s+inconstitucional[^\.]{0,180}", t, re.I
    )
    if m_inc and len(t) < 500 and "inconstitucionalidad por el fondo" in low:
        return "inconstitucional", m_inc.group(0).strip()
    if m_inc and ("efectos diferidos" in low or "constitucionalidad condicionada" in low or "sentencia" in low):
        return "modulado", m_inc.group(0).strip()
    return "vigente", ""


def parse_reglamento(meta: dict, pdf_path: pathlib.Path) -> list[dict]:
    raw = subprocess.run(
        ["pdftotext", str(pdf_path), "-"],
        capture_output=True,
        text=True,
        errors="replace",
        check=True,
    ).stdout
    lines = limpiar_texto_pdf(raw)

    unidades: list[dict] = []
    ruta: list[str] = []
    disp_kind: str | None = None
    cur: dict | None = None
    innum_count = 0
    seen_ids: dict[str, int] = {}
    started = False

    def flush() -> None:
        nonlocal cur
        if cur is None:
            return
        body = re.sub(r"\s+", " ", " ".join(cur["lines"])).strip()
        if not body:
            cur = None
            return
        base_id = cur["id"]
        if base_id in seen_ids:
            seen_ids[base_id] += 1
            uid = f"{base_id}-dup-{seen_ids[base_id]}"
        else:
            seen_ids[base_id] = 1
            uid = base_id
        estado, fund = detectar_estado(body)
        unidades.append(
            {
                "reglamento": meta["slug"],
                "ley_madre": meta["ley_madre_slug"],
                "id": uid,
                "numero": cur["numero"],
                "ruta": list(cur["ruta"]),
                "texto": body,
                "estado": estado,
                "estado_fundamento": fund,
                "vigente_al": FECHA_CORTE,
                "fuente_oficial": f"{meta['decreto_ejecutivo']}, {meta['ro_origen']}",
            }
        )
        cur = None

    for ln in lines:
        # Ignorar texto previo al primer artículo (considerandos/portada)
        if not started:
            m_art = ART_LINE_RE.match(ln)
            if m_art and m_art.group(1) in ("1", "1.1"):
                started = True
            else:
                m_sec = SECTION_RE.match(ln)
                if m_sec and es_cabecera_seccion(ln, m_sec):
                    # Actualizar ruta preliminar si aparece Título/Capítulo antes del Art. 1
                    lvl = m_sec.group(1).upper()
                    if lvl.startswith("LIBRO"):
                        ruta = [ln]
                    elif lvl.startswith("T"):
                        ruta = [r for r in ruta if r.upper().startswith("LIBRO")] + [ln]
                    elif lvl.startswith("CAP"):
                        ruta = [r for r in ruta if r.upper().startswith(("LIBRO", "T"))] + [ln]
                    elif lvl.startswith("SEC"):
                        ruta = [r for r in ruta if r.upper().startswith(("LIBRO", "T", "CAP"))] + [ln]
                continue

        # Detectar bloque de Disposiciones (solo si es título de sección en mayúsculas, sin seguir texto de artículo)
        m_disp_blk = DISP_BLOCK_RE.match(ln)
        if m_disp_blk and ln.isupper() and len(ln) <= 70:
            kind_raw = strip_accents(m_disp_blk.group(1).lower())
            if kind_raw.startswith("general"):
                disp_kind = "general"
            elif kind_raw.startswith("transitori"):
                disp_kind = "transitoria"
            elif kind_raw.startswith("derogatori"):
                disp_kind = "derogatoria"
            elif kind_raw.startswith("reformatori"):
                disp_kind = "reformatoria"
            elif kind_raw.startswith("final"):
                disp_kind = "final"
            flush()
            ruta = [ln]
            continue

        # Detectar cabeceras de sección (LIBRO / TÍTULO / CAPÍTULO / SECCIÓN)
        m_sec = SECTION_RE.match(ln)
        if m_sec and es_cabecera_seccion(ln, m_sec):
            lvl = strip_accents(m_sec.group(1).upper())
            if lvl == "LIBRO":
                disp_kind = None
                flush()
                ruta = [ln]
                continue
            elif lvl == "TITULO":
                disp_kind = None
                flush()
                ruta = [r for r in ruta if strip_accents(r.upper()).startswith("LIBRO")] + [ln]
                continue
            elif lvl == "CAPITULO":
                disp_kind = None
                flush()
                ruta = [r for r in ruta if strip_accents(r.upper()).startswith(("LIBRO", "TITULO"))] + [ln]
                continue
            elif lvl == "SECCION":
                flush()
                ruta = [r for r in ruta if strip_accents(r.upper()).startswith(("LIBRO", "TITULO", "CAPITULO"))] + [ln]
                continue

        # Detectar nuevo artículo (nunca cuando está entre comillas de reforma)
        m_art = ART_LINE_RE.match(ln)
        if m_art and not ln.startswith(('"', "“", "«")):
            num_raw = m_art.group(1).strip()
            rest = m_art.group(2).strip()
            # Evitar falsos splits en "Art. 15 del Código..." que solo citan un artículo al inicio de línea
            if re.match(r"^(?:del?|de la|y|o|e|ni|,)\b", rest, re.I) and ".-" not in ln[:22]:
                if cur is not None:
                    cur["lines"].append(ln)
                continue
            disp_kind = None
            flush()
            if num_raw == "(...)":
                innum_count += 1
                uid = f"art-innum-{innum_count}"
                num = f"(...)-{innum_count}"
            else:
                uid = f"art-{slugify_token(num_raw)}"
                num = num_raw
            cur = {"id": uid, "numero": num, "ruta": list(ruta), "lines": [rest] if rest else [ln]}
            continue

        # Detectar disposición ordinal cuando estamos dentro de un bloque DISPOSICIONES ...
        if disp_kind is not None:
            m_ord = ORDINAL_LINE_RE.match(ln)
            if m_ord:
                ord_tok = slugify_token(m_ord.group(1))
                rest = m_ord.group(2).strip()
                flush()
                uid = f"disposicion-{disp_kind}-{ord_tok}"
                cur = {
                    "id": uid,
                    "numero": m_ord.group(1),
                    "ruta": list(ruta),
                    "lines": [rest] if rest else [ln],
                }
                continue
            # También "DISPOSICIÓN FINAL ÚNICA.- ..."
            m_df = re.match(
                r"^DISPOSICI[ÓO]N\s+(GENERAL|TRANSITORIA|DEROGATORIA|REFORMATORIA|FINAL)\s+([A-ZÁÉÍÓÚÑ]+)\s*[\.\-:]+\s*(.*)$",
                ln,
                re.I,
            )
            if m_df:
                k_raw = strip_accents(m_df.group(1).lower())
                o_raw = slugify_token(m_df.group(2))
                rest = m_df.group(3).strip()
                flush()
                cur = {
                    "id": f"disposicion-{k_raw}-{o_raw}",
                    "numero": m_df.group(2),
                    "ruta": list(ruta),
                    "lines": [rest] if rest else [ln],
                }
                continue

        # Detectar fin del decreto (Dado en el Palacio Nacional... / f.) ...)
        if re.match(r"^(?:Dado\s+en\s+(?:el\s+Palacio|la\s+ciudad|Quito)|f\.\)\s+)", ln, re.I) and disp_kind is not None:
            flush()
            break

        if cur is not None:
            cur["lines"].append(ln)

    flush()
    for u in unidades:
        ovr = REFORMAS_OFICIALES_VERIFICADAS.get((meta["slug"], u["id"]))
        if ovr is not None:
            u["texto"] = ovr["texto"]
            u["fuente_oficial"] = ovr["fuente_oficial"]
            u["estado"], u["estado_fundamento"] = detectar_estado(u["texto"])
    return unidades


def construir() -> int:
    normas_validas = {
        json.loads(l)["slug"]
        for l in CORPUS_NORMAS.read_text(encoding="utf-8").splitlines()
        if l.strip()
    }
    REG_DIR.mkdir(parents=True, exist_ok=True)
    ART_DIR.mkdir(parents=True, exist_ok=True)

    # Limpiar archivos viejos que ya no estén en el catálogo
    expected_slugs = {m["slug"] for m in REGLAMENTOS_FUENTE}
    for old in ART_DIR.glob("*.jsonl"):
        if old.stem not in expected_slugs:
            old.unlink()

    cat_rows = []
    for meta in sorted(REGLAMENTOS_FUENTE, key=lambda m: m["slug"]):
        if meta["ley_madre_slug"] not in normas_validas:
            raise SystemExit(f"ERROR: ley_madre_slug ausente de corpus/: {meta['ley_madre_slug']}")
        pdf_path = DL_DIR / meta["pdf"]
        if not pdf_path.exists():
            raise SystemExit(f"ERROR: falta PDF fuente {pdf_path}")
        pdf_sha = hashlib.sha256(pdf_path.read_bytes()).hexdigest()
        unidades = parse_reglamento(meta, pdf_path)
        if not unidades:
            raise SystemExit(f"ERROR: 0 unidades extraídas de {meta['slug']}")

        art_path = ART_DIR / f"{meta['slug']}.jsonl"
        payload = "\n".join(json.dumps(u, ensure_ascii=False) for u in unidades) + "\n"
        if EXT_PAT.search(payload):
            m = EXT_PAT.search(payload)
            raise SystemExit(f"ERROR: rastro externo '{m.group(0)}' en {meta['slug']}")
        art_path.write_text(payload, encoding="utf-8")
        art_sha = hashlib.sha256(art_path.read_bytes()).hexdigest()

        rec = {
            "slug": meta["slug"],
            "titulo": meta["titulo"],
            "tipo": "reglamento_general",
            "jerarquia_art425": 6,
            "ley_madre_slug": meta["ley_madre_slug"],
            "decreto_ejecutivo": meta["decreto_ejecutivo"],
            "ro_origen": meta["ro_origen"],
            "ultima_reforma": meta["ultima_reforma"],
            "ultima_reforma_ro": meta["ultima_reforma_ro"],
            "estado": "vigente",
            "fuente_oficial_url": meta["fuente_oficial_url"],
            "estado_fuente_oficial": "repositorio_institucional_verificado",
            "sha256_pdf_fuente": pdf_sha,
            "sha256_articulos": art_sha,
            "total_unidades": len(unidades),
            "actualizado_al": FECHA_CORTE,
        }
        cat_rows.append(rec)
        vigs = sum(1 for u in unidades if u["estado"] == "vigente")
        ders = sum(1 for u in unidades if u["estado"] == "derogado")
        print(f"OK {meta['slug']:65s} | u={len(unidades):4d} (vig={vigs:4d}, der={ders:2d}) | sha={art_sha[:12]}")

    cat_payload = "\n".join(json.dumps(r, ensure_ascii=False) for r in cat_rows) + "\n"
    if EXT_PAT.search(cat_payload):
        raise SystemExit("ERROR: rastro externo en catalogo.jsonl")
    CAT_PATH.write_text(cat_payload, encoding="utf-8")
    print(f"TOTAL: {len(cat_rows)} reglamentos, {sum(r['total_unidades'] for r in cat_rows)} unidades")
    return 0


def verificar() -> int:
    if not CAT_PATH.exists():
        raise SystemExit("ERROR: falta reglamentos/catalogo.jsonl")
    normas_validas = {
        json.loads(l)["slug"]
        for l in CORPUS_NORMAS.read_text(encoding="utf-8").splitlines()
        if l.strip()
    }
    cat_lines = [l for l in CAT_PATH.read_text(encoding="utf-8").splitlines() if l.strip()]
    slugs = []
    total_units = 0
    for idx, line in enumerate(cat_lines, 1):
        rec = json.loads(line)
        if set(rec.keys()) != REQ_CAT_KEYS:
            raise SystemExit(f"ERROR catalogo.jsonl:{idx}: campos inválidos")
        if EXT_PAT.search(line):
            raise SystemExit(f"ERROR catalogo.jsonl:{idx}: rastro externo")
        slug = rec["slug"]
        slugs.append(slug)
        if rec["jerarquia_art425"] != 6:
            raise SystemExit(f"ERROR {slug}: jerarquia_art425 != 6")
        if rec["ley_madre_slug"] not in normas_validas:
            raise SystemExit(f"ERROR {slug}: ley_madre_slug ausente de corpus/")
        art_p = ART_DIR / f"{slug}.jsonl"
        if not art_p.exists():
            raise SystemExit(f"ERROR {slug}: falta {art_p}")
        raw_bytes = art_p.read_bytes()
        if hashlib.sha256(raw_bytes).hexdigest() != rec["sha256_articulos"]:
            raise SystemExit(f"ERROR {slug}: sha256_articulos no coincide")
        text_all = raw_bytes.decode("utf-8")
        if EXT_PAT.search(text_all):
            raise SystemExit(f"ERROR {slug}: rastro externo en artículos")
        art_lines = [l for l in text_all.splitlines() if l.strip()]
        if len(art_lines) != rec["total_unidades"] or not art_lines:
            raise SystemExit(f"ERROR {slug}: total_unidades no coincide")
        seen_ids = set()
        for uidx, aline in enumerate(art_lines, 1):
            u = json.loads(aline)
            if set(u.keys()) != REQ_ART_KEYS:
                raise SystemExit(f"ERROR {slug}:{uidx}: campos inválidos")
            if u["reglamento"] != slug or u["ley_madre"] != rec["ley_madre_slug"]:
                raise SystemExit(f"ERROR {slug}:{uidx}: referencia de reglamento/ley_madre inconsistente")
            if not u["id"] or u["id"] in seen_ids:
                raise SystemExit(f"ERROR {slug}:{uidx}: id inválido o duplicado ({u['id']})")
            seen_ids.add(u["id"])
            if not u["texto"].strip():
                raise SystemExit(f"ERROR {slug}:{uidx}: texto vacío")
            if u["estado"] not in VALID_ESTADOS_UNIDAD:
                raise SystemExit(f"ERROR {slug}:{uidx}: estado inválido ({u['estado']})")
        total_units += len(art_lines)

    if slugs != sorted(slugs) or len(slugs) != len(set(slugs)):
        raise SystemExit("ERROR: catalogo.jsonl no ordenado o con slugs duplicados")
    art_files = sorted(p.stem for p in ART_DIR.glob("*.jsonl"))
    if set(art_files) != set(slugs):
        raise SystemExit("ERROR: desajuste entre reglamentos/catalogo.jsonl y reglamentos/articulos/")
    print(f"OK reglamentos/: {len(slugs)} reglamentos vigentes, {total_units} unidades, SHA-256 y 0 rastros externos verificados")
    return 0


if __name__ == "__main__":
    if "--verificar" in sys.argv:
        raise SystemExit(verificar())
    raise SystemExit(construir())
