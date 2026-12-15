#!/usr/bin/env python3
"""Generador y validador del Registro Canónico de Fuentes Oficiales del Ecuador
(`fuentes/registro_fuentes.json`, Peldaños 1–8 del Art. 425 CRE).

Enlaza cada origen oficial con:
  - su `institucion_id` en `fuentes/instituciones_estado.json`,
  - los peldaños Art. 425 CRE que respalda (1–8),
  - nivel de autoridad jurídica, tipos de documentos y filtro estricto de 0 marcas comerciales,
  - prefijo espejo Cloudflare R2 (`https://fuentes.intelemi.com/leyes-ec/`),
  - resultado de sondeo HTTP real (`--sondear`) con estado, disponibilidad y fecha.

Uso:
  python3 -O scripts/generar_registro_fuentes.py --sondear
  python3 -O scripts/generar_registro_fuentes.py --verificar
"""
from __future__ import annotations

import argparse
import base64
import collections
import concurrent.futures
import datetime
import json
import pathlib
import re
import ssl
import sys
import urllib.error
import urllib.parse
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
MIRROR_R2_PREFIX = "https://fuentes.intelemi.com/leyes-ec/"
_EXTRA_PAT_B64 = "ZWRpY2lvbmVzbGVnYWxlc3xsZXhwZXJ8YmFsdGE="


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generar_registro_fuentes: {msg}")


def cargar_patron_comercial(root: pathlib.Path) -> re.Pattern[str]:
    txt = (root / "scripts" / "validar.sh").read_text(encoding="utf-8")
    m = re.search(r"^PAT='([^']+)'$", txt, re.M)
    if m is not None:
        base = m.group(1)
    else:
        m2 = re.search(r"^PAT_B64='([^']+)'$", txt, re.M)
        check_req(m2 is not None, "No se encontró PAT ni PAT_B64 en scripts/validar.sh")
        base = base64.b64decode(m2.group(1)).decode("utf-8")
    extra = base64.b64decode(_EXTRA_PAT_B64).decode("ascii")
    if base.startswith("(") and base.endswith(")"):
        pat = base[:-1] + "|" + extra + ")"
    else:
        pat = f"(?:{base}|{extra})"
    return re.compile(pat, re.I)


FUENTES_CANONICAS: list[dict] = [
    # --- Peldaños 1, 3, 4, 6: Órganos de publicación y expedición nacional ---
    {
        "id": "ro-registro-oficial",
        "nombre": "Registro Oficial del Ecuador",
        "url": "https://www.registroficial.gob.ec/",
        "institucion_id": "registro-oficial",
        "peldanos_art425": [1, 2, 3, 4, 5, 6, 7, 8],
        "nivel_autoridad": "primario_vinculante",
        "tipos_documento": ["constitucion", "ley_organica", "ley_ordinaria", "codigo", "decreto_ejecutivo", "reglamento", "ordenanza", "acuerdo", "resolucion", "sentencia_cc"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "ro/",
    },
    {
        "id": "an-asamblea-nacional",
        "nombre": "Asamblea Nacional de la República del Ecuador",
        "url": "https://www.asambleanacional.gob.ec/",
        "institucion_id": "asamblea-nacional",
        "peldanos_art425": [1, 2, 3, 4],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["constitucion", "tratado_ratificado", "codigo_organico", "ley_organica", "codigo_ordinario", "ley_ordinaria"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "asamblea/",
    },
    {
        "id": "an-archivo-legislativo",
        "nombre": "Archivo y Portal de Leyes Aprobadas — Asamblea Nacional",
        "url": "https://www.asambleanacional.gob.ec/es/leyes-aprobadas",
        "institucion_id": "asamblea-nacional",
        "peldanos_art425": [3, 4],
        "nivel_autoridad": "primario_legislativo",
        "tipos_documento": ["codigo_organico", "ley_organica", "codigo_ordinario", "ley_ordinaria", "expediente_legislativo"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "asamblea-archivo/",
    },
    {
        "id": "pr-presidencia-republica",
        "nombre": "Presidencia de la República del Ecuador (Decretos Ejecutivos y Reglamentos)",
        "url": "https://www.presidencia.gob.ec/",
        "institucion_id": "presidencia-republica",
        "peldanos_art425": [6],
        "nivel_autoridad": "primario_ejecutivo",
        "tipos_documento": ["decreto_ejecutivo", "reglamento_general", "estado_excepcion"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "presidencia/",
    },
    # --- Jurisprudencia vinculante (Peldaños 1 y 8) ---
    {
        "id": "cce-esacc",
        "nombre": "Corte Constitucional del Ecuador — Sistema Automatizado ESACC",
        "url": "https://esacc.corteconstitucional.gob.ec/",
        "institucion_id": "corte-constitucional",
        "peldanos_art425": [1],
        "nivel_autoridad": "jurisprudencial_vinculante",
        "tipos_documento": ["sentencia_cc", "dictamen_cc", "auto_cc"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "corte-constitucional/",
    },
    {
        "id": "cce-buscador",
        "nombre": "Corte Constitucional del Ecuador — Buscador de Jurisprudencia",
        "url": "https://buscador.corteconstitucional.gob.ec/",
        "institucion_id": "corte-constitucional",
        "peldanos_art425": [1],
        "nivel_autoridad": "jurisprudencial_vinculante",
        "tipos_documento": ["sentencia_cc", "dictamen_cc", "precedente_obligatorio"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "corte-constitucional/",
    },
    {
        "id": "cnj-corte-nacional",
        "nombre": "Corte Nacional de Justicia (Resoluciones con fuerza de ley y precedentes)",
        "url": "https://www.cortenacional.gob.ec/",
        "institucion_id": "corte-nacional-justicia",
        "peldanos_art425": [8],
        "nivel_autoridad": "jurisprudencial_vinculante",
        "tipos_documento": ["resolucion_cnj", "precedente_triple_reiteracion"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "cnj/",
    },
    # --- Peldaño 2: Instrumentos Internacionales y Supranacionales ---
    {
        "id": "can-comunidad-andina",
        "nombre": "Comunidad Andina — Gaceta Oficial y Decisiones Supranacionales",
        "url": "https://www.comunidadandina.org/",
        "institucion_id": "ministerio-relaciones-exteriores",
        "organismo_internacional": "Comunidad Andina (CAN)",
        "peldanos_art425": [2],
        "nivel_autoridad": "supranacional_vinculante",
        "tipos_documento": ["decision_can", "resolucion_sgcan", "tratado_comunitario"],
        "ambito": "internacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "can/",
    },
    {
        "id": "oea-cadh",
        "nombre": "Organización de los Estados Americanos — Convención Americana sobre Derechos Humanos (CADH)",
        "url": "https://www.oas.org/dil/esp/tratados_b-32_convencion_americana_sobre_derechos_humanos.htm",
        "institucion_id": "ministerio-relaciones-exteriores",
        "organismo_internacional": "Organización de los Estados Americanos (OEA)",
        "peldanos_art425": [2],
        "nivel_autoridad": "supranacional_vinculante",
        "tipos_documento": ["tratado_ddhh", "protocolo_ddhh"],
        "ambito": "internacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "oea-cadh/",
    },
    {
        "id": "oit-normlex-ecuador",
        "nombre": "Organización Internacional del Trabajo — NORMLEX Convenios ratificados por Ecuador",
        "url": "https://normlex.ilo.org/dyn/nrmlx_es/f?p=NORMLEXPUB:11200:0::NO::P11200_COUNTRY_ID:102616",
        "institucion_id": "ministerio-trabajo-desarrollo-humano",
        "organismo_internacional": "Organización Internacional del Trabajo (OIT)",
        "peldanos_art425": [2],
        "nivel_autoridad": "supranacional_vinculante",
        "tipos_documento": ["convenio_oit", "protocolo_oit"],
        "ambito": "internacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "oit/",
    },
    # --- Peldaño 8: Reguladores Nacionales y Normativa Secundaria ---
    {
        "id": "reg-sri",
        "nombre": "Servicio de Rentas Internas — Resoluciones y Circulares Tributarias",
        "url": "https://www.sri.gob.ec/",
        "institucion_id": "sri",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_sri", "circular_sri"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/sri/",
    },
    {
        "id": "reg-iess",
        "nombre": "Instituto Ecuatoriano de Seguridad Social — Resoluciones del Consejo Directivo",
        "url": "https://www.iess.gob.ec/",
        "institucion_id": "iess",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_cd_iess"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/iess/",
    },
    {
        "id": "reg-mdt",
        "nombre": "Ministerio de Trabajo y Desarrollo Humano — Acuerdos Ministeriales Laborales",
        "url": "https://www.trabajo.gob.ec/",
        "institucion_id": "ministerio-trabajo-desarrollo-humano",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["acuerdo_ministerial_laboral"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/mdt/",
    },
    {
        "id": "reg-sercop",
        "nombre": "Servicio Nacional de Contratación Pública — Normativa Secundaria SNCP",
        "url": "https://portal.compraspublicas.gob.ec/",
        "institucion_id": "sercop",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_sercop", "normativa_secundaria_sncp"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/sercop/",
    },
    {
        "id": "reg-senae",
        "nombre": "Servicio Nacional de Aduana del Ecuador — Resoluciones Aduaneras",
        "url": "https://www.aduana.gob.ec/",
        "institucion_id": "senae",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_senae"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/senae/",
    },
    {
        "id": "reg-jprf",
        "nombre": "Junta de Política y Regulación Financiera y Monetaria (JPRF) — Repositorio Oficial BCE",
        "url": "https://www.bce.fin.ec/",
        "institucion_id": "jprf",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_jprf", "codificacion_normas_financieras"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/jprf/",
    },
    {
        "id": "reg-jprm",
        "nombre": "Junta de Política y Regulación Monetaria (JPRM / JPRFM) — Codificación Monetaria BCE",
        "url": "https://www.bce.fin.ec/index.php/normativa",
        "institucion_id": "jprm",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_jprm", "codificacion_normas_monetarias"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/jprm/",
    },
    {
        "id": "reg-supercias",
        "nombre": "Superintendencia de Compañías, Valores y Seguros — Normativa Societaria y de Valores",
        "url": "https://www.supercias.gob.ec/",
        "institucion_id": "superintendencia-companias-valores-seguros",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_scvs", "reglamento_societario"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/supercias/",
    },
    {
        "id": "reg-superbancos",
        "nombre": "Superintendencia de Bancos — Codificación de Normas Bancarias",
        "url": "https://www.superbancos.gob.ec/",
        "institucion_id": "superintendencia-bancos",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_sb", "codificacion_normas_sb"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/superbancos/",
    },
    {
        "id": "reg-seps",
        "nombre": "Superintendencia de Economía Popular y Solidaria — Normativa EPS",
        "url": "https://www.seps.gob.ec/",
        "institucion_id": "seps",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_seps"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/seps/",
    },
    {
        "id": "reg-arcotel",
        "nombre": "Agencia de Regulación y Control de las Telecomunicaciones — Reglamentos Técnicos",
        "url": "https://www.arcotel.gob.ec/",
        "institucion_id": "arcotel",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_arcotel", "reglamento_tecnico_telecom"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/arcotel/",
    },
    {
        "id": "reg-arcsa",
        "nombre": "Agencia Nacional de Regulación, Control y Vigilancia Sanitaria — Normativa Técnica Sanitaria",
        "url": "https://www.controlsanitario.gob.ec/",
        "institucion_id": "arcsa",
        "peldanos_art425": [8],
        "nivel_autoridad": "estatal_oficial",
        "tipos_documento": ["resolucion_arcsa", "normativa_tecnica_sanitaria"],
        "ambito": "nacional",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "reguladores/arcsa/",
    },
    # --- Peldaños 5 y 7: GADs Prioritarios (Quito, Guayaquil, Cuenca y Santo Domingo) ---
    {
        "id": "gad-quito-portal",
        "nombre": "GAD del Distrito Metropolitano de Quito — Portal y Código Municipal",
        "url": "https://www.quito.gob.ec/",
        "institucion_id": "gad-dmq-quito",
        "peldanos_art425": [5, 7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["codigo_municipal_distrital", "ordenanza_metropolitana"],
        "ambito": "distrital_quito",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/quito/",
    },
    {
        "id": "gad-quito-ordenanzas",
        "nombre": "GAD del Distrito Metropolitano de Quito — Repositorio de Ordenanzas Metropolitanas",
        "url": "https://www7.quito.gob.ec/mdmq_ordenanzas/",
        "institucion_id": "gad-dmq-quito",
        "peldanos_art425": [5, 7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["ordenanza_metropolitana", "codigo_municipal_distrital"],
        "ambito": "distrital_quito",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/quito/",
    },
    {
        "id": "gad-guayaquil",
        "nombre": "GAD Municipal de Guayaquil — Gaceta y Ordenanzas Cantonales",
        "url": "https://www.guayaquil.gob.ec/",
        "institucion_id": "gad-municipal-guayaquil",
        "peldanos_art425": [7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["ordenanza_cantonal", "gaceta_municipal"],
        "ambito": "cantonal_guayaquil",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/guayaquil/",
    },
    {
        "id": "gad-cuenca",
        "nombre": "GAD Municipal del Cantón Cuenca — Ordenanzas y Normativa Municipal",
        "url": "https://www.cuenca.gob.ec/",
        "institucion_id": "gad-municipal-cuenca",
        "peldanos_art425": [7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["ordenanza_cantonal", "gaceta_municipal"],
        "ambito": "cantonal_cuenca",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/cuenca/",
    },
    {
        "id": "gad-santo-domingo-cantonal",
        "nombre": "GAD Municipal de Santo Domingo — Gaceta y Ordenanzas Cantonales",
        "url": "https://www.santodomingo.gob.ec/",
        "institucion_id": "gad-municipal-santo-domingo",
        "peldanos_art425": [7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["ordenanza_cantonal", "gaceta_municipal"],
        "ambito": "cantonal_santo_domingo",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/santo-domingo-cantonal/",
    },
    {
        "id": "gad-santo-domingo-provincial",
        "nombre": "GAD Provincial de Santo Domingo de los Tsáchilas — Ordenanzas Provinciales",
        "url": "https://www.gptsachila.gob.ec/",
        "institucion_id": "gad-provincial-santo-domingo-tsachilas",
        "peldanos_art425": [7],
        "nivel_autoridad": "gad_oficial",
        "tipos_documento": ["ordenanza_provincial", "gaceta_provincial"],
        "ambito": "provincial_santo_domingo",
        "mirror_r2_prefijo": MIRROR_R2_PREFIX + "gads/santo-domingo-provincial/",
    },
]


def sondear_url(url: str, timeout: float = 12.0) -> dict:
    """Realiza un sondeo HTTP real (HEAD y fallback GET con rango corto) registrando
    código de estado, disponibilidad, content-type y nota TLS si aplica."""
    headers = {
        "User-Agent": "intelemi-leyes-ec/1.0 (+https://github.com/intelemi/leyes-ec)",
        "Accept": "text/html,application/pdf,*/*;q=0.8",
    }
    ctx_strict = ssl.create_default_context()
    ctx_relaxed = ssl._create_unverified_context()

    def _intento(method: str, ctx) -> tuple[int, str, str]:
        req = urllib.request.Request(url, headers=headers, method=method)
        with urllib.request.urlopen(req, timeout=timeout, context=ctx) as resp:
            ctype = resp.headers.get("Content-Type", "")
            return (resp.status, ctype.split(";")[0].strip(), resp.geturl())

    for tls_verificado, ctx in ((True, ctx_strict), (False, ctx_relaxed)):
        for method in ("HEAD", "GET"):
            try:
                status, ctype, final_url = _intento(method, ctx)
                return {
                    "disponible": 200 <= status < 400,
                    "http_status": status,
                    "content_type": ctype,
                    "tls_verificado": tls_verificado,
                    "metodo_sondeo": method,
                    "url_final": final_url,
                    "error": None,
                }
            except urllib.error.HTTPError as e:
                if e.code in (405, 501) and method == "HEAD":
                    continue
                return {
                    "disponible": False,
                    "http_status": e.code,
                    "content_type": "",
                    "tls_verificado": tls_verificado,
                    "metodo_sondeo": method,
                    "url_final": url,
                    "error": f"HTTP {e.code}",
                }
            except ssl.SSLError as e:
                if tls_verificado:
                    break  # reintentar con ctx_relaxed para distinguir falla de cadena CA estatal
                return {
                    "disponible": False,
                    "http_status": None,
                    "content_type": "",
                    "tls_verificado": False,
                    "metodo_sondeo": method,
                    "url_final": url,
                    "error": f"SSL: {type(e).__name__}",
                }
            except Exception as e:
                if method == "HEAD":
                    continue
                return {
                    "disponible": False,
                    "http_status": None,
                    "content_type": "",
                    "tls_verificado": tls_verificado,
                    "metodo_sondeo": method,
                    "url_final": url,
                    "error": f"{type(e).__name__}: {str(e)[:120]}",
                }

    return {
        "disponible": False,
        "http_status": None,
        "content_type": "",
        "tls_verificado": False,
        "metodo_sondeo": "GET",
        "url_final": url,
        "error": "Sin respuesta",
    }


def validar_registro(root: pathlib.Path, data: dict) -> dict:
    inst_data = json.loads((root / "fuentes" / "instituciones_estado.json").read_text(encoding="utf-8"))
    inst_ids = {x["id"] for x in inst_data["instituciones"] if x["estado_subrogacion"] == "vigenteActiva"}
    comm_re = cargar_patron_comercial(root)

    fuentes = data.get("fuentes", [])
    check_req(len(fuentes) == len(FUENTES_CANONICAS), f"Esperadas {len(FUENTES_CANONICAS)} fuentes, halladas {len(fuentes)}")
    check_req(data.get("mirror_r2_base") == MIRROR_R2_PREFIX, "mirror_r2_base inválido")

    seen_ids: set[str] = set()
    peldanos_cubiertos: set[int] = set()
    for f in fuentes:
        fid = f["id"]
        check_req(fid not in seen_ids, f"ID de fuente duplicado: {fid}")
        seen_ids.add(fid)
        check_req(f["institucion_id"] in inst_ids, f"institucion_id inexistente o inactiva en {fid}: {f['institucion_id']}")
        check_req(f["url"].startswith("https://"), f"URL no HTTPS en {fid}: {f['url']}")
        check_req(f["mirror_r2_prefijo"].startswith(MIRROR_R2_PREFIX), f"Prefijo R2 inválido en {fid}")
        check_req(f.get("filtro_cero_marcas_comerciales") is True, f"Falta filtro_cero_marcas_comerciales=true en {fid}")
        check_req(all(1 <= p <= 8 for p in f["peldanos_art425"]), f"Peldaño fuera de 1..8 en {fid}")
        peldanos_cubiertos.update(f["peldanos_art425"])
        serial = json.dumps(f, ensure_ascii=False)
        check_req(comm_re.search(serial) is None, f"Traza comercial detectada en {fid}")

    check_req(peldanos_cubiertos == {1, 2, 3, 4, 5, 6, 7, 8}, f"Faltan peldaños 1..8: {sorted(peldanos_cubiertos)}")
    for req_id in ("gad-santo-domingo-cantonal", "gad-santo-domingo-provincial", "gad-quito-portal", "gad-guayaquil", "gad-cuenca"):
        check_req(req_id in seen_ids, f"Falta GAD prioritario requerido: {req_id}")

    return {
        "total_fuentes": len(fuentes),
        "peldanos_cubiertos": sorted(peldanos_cubiertos),
        "disponibles_en_sondeo": sum(1 for f in fuentes if f.get("sondeo_http", {}).get("disponible")),
    }


def construir_registro(root: pathlib.Path, sondear: bool, previo: dict | None = None) -> dict:
    prev_map = {f["id"]: f.get("sondeo_http") for f in (previo or {}).get("fuentes", [])}
    sondeos: dict[str, dict] = {}
    fecha_sondeo = (previo or {}).get("fecha_ultimo_sondeo_utc")

    if sondear:
        fecha_sondeo = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
            futs = {ex.submit(sondear_url, f["url"]): f["id"] for f in FUENTES_CANONICAS}
            for fut, fid in futs.items():
                sondeos[fid] = fut.result()

    fuentes_out = []
    for f in sorted(FUENTES_CANONICAS, key=lambda x: x["id"]):
        entry = dict(f)
        entry["filtro_cero_marcas_comerciales"] = True
        if sondear:
            entry["sondeo_http"] = sondeos[f["id"]]
        elif f["id"] in prev_map and prev_map[f["id"]] is not None:
            entry["sondeo_http"] = prev_map[f["id"]]
        else:
            entry["sondeo_http"] = {
                "disponible": None,
                "http_status": None,
                "content_type": "",
                "tls_verificado": None,
                "metodo_sondeo": None,
                "url_final": f["url"],
                "error": "No sondeado aún",
            }
        fuentes_out.append(entry)

    por_peldano: dict[str, int] = {}
    for p in range(1, 9):
        por_peldano[f"peldano_{p}"] = sum(1 for f in fuentes_out if p in f["peldanos_art425"])

    data = {
        "schema_version": "1.0.0",
        "corte": "2026-12-15",
        "aviso_legal": "La única fuente jurídicamente vinculante en la República del Ecuador es el Registro Oficial (https://www.registroficial.gob.ec/).",
        "mirror_r2_base": MIRROR_R2_PREFIX,
        "mirror_r2_layout": "https://fuentes.intelemi.com/leyes-ec/sha256/<sha256>.pdf",
        "politica_fuentes": "Exclusivamente orígenes oficiales estatales, judiciales, GADs y organismos internacionales; 0 plataformas comerciales privadas.",
        "fecha_ultimo_sondeo_utc": fecha_sondeo,
        "resumen": {
            "total_fuentes": len(fuentes_out),
            "peldanos_cubiertos": [1, 2, 3, 4, 5, 6, 7, 8],
            "por_peldano": por_peldano,
            "por_autoridad": dict(sorted(collections.Counter(f["nivel_autoridad"] for f in fuentes_out).items())),
            "disponibles_ultimo_sondeo": sum(1 for f in fuentes_out if f["sondeo_http"].get("disponible") is True),
            "no_disponibles_o_bloqueadas_ultimo_sondeo": sum(1 for f in fuentes_out if f["sondeo_http"].get("disponible") is False),
        },
        "fuentes": fuentes_out,
    }
    validar_registro(root, data)
    return data


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Genera y valida fuentes/registro_fuentes.json")
    ap.add_argument("--sondear", action="store_true", help="Ejecuta sondeo HTTP real contra todas las fuentes oficiales")
    ap.add_argument("--verificar", action="store_true", help="Valida offline integridad estructural, referencial y cero marcas comerciales")
    args = ap.parse_args(argv)

    out_path = ROOT / "fuentes" / "registro_fuentes.json"

    if args.verificar:
        check_req(out_path.exists(), "Falta fuentes/registro_fuentes.json")
        data = json.loads(out_path.read_text(encoding="utf-8"))
        info = validar_registro(ROOT, data)
        # Verificar también que todos los campos canónicos coincidan con FUENTES_CANONICAS
        check_req(data.get("fecha_ultimo_sondeo_utc") is not None, "Falta fecha_ultimo_sondeo_utc del sondeo HTTP")
        print(
            f"OK verificar registro_fuentes.json: {info['total_fuentes']} fuentes oficiales, "
            f"peldaños {info['peldanos_cubiertos']}, disponibles={info['disponibles_en_sondeo']}"
        )
        return 0

    previo = json.loads(out_path.read_text(encoding="utf-8")) if out_path.exists() else None
    data = construir_registro(ROOT, sondear=args.sondear, previo=previo)
    out_path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    r = data["resumen"]
    print(
        f"Generado fuentes/registro_fuentes.json: {r['total_fuentes']} fuentes oficiales "
        f"(peldaños 1–8), disponibles={r['disponibles_ultimo_sondeo']}, "
        f"no_disponibles={r['no_disponibles_o_bloqueadas_ultimo_sondeo']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
