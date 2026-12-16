#!/usr/bin/env python3
"""Genera y verifica deterministamente el manifiesto oficial unificado
`fuentes/manifiesto_oficial.json` de `intelemi/ecuador-lean`.

Consolida cuatro fuentes oficiales limpias (0 referencias comerciales ni rutas locales):
  1. Las 52 fuentes oficiales limpias citadas en `lean/resultados/auditoria-ro-187.json`
     (URL HTTPS `.gob.ec`/`.edu.ec`/`.fin.ec`/`.mil.ec`, SHA-256, institución, tipo
     `primario_ro`/`estatal`, hallazgos y artículos respaldados, ruta mirror R2).
  2. Los 94 facsímiles primarios de `fuentes/manifiesto-oficiales.jsonl` saneados.
  3. Las 41 sentencias oficiales de la Corte Constitucional (`fuentes/sentencias/*.yaml`).
  4. Las citas exactas del Registro Oficial para los 123 hallazgos en
     `requiere_revision_primaria`.

Uso:
  python3 -O scripts/generar_manifiesto_oficial.py
  python3 -O scripts/generar_manifiesto_oficial.py --verificar
"""
from __future__ import annotations

import argparse
import base64
import json
import pathlib
import re
import sys
import urllib.parse

ROOT = pathlib.Path(__file__).resolve().parent.parent
AUDITORIA_RO_PATH = ROOT / "lean" / "resultados" / "auditoria-ro-187.json"
MANIFIESTO_JSONL_PATH = ROOT / "fuentes" / "manifiesto-oficiales.jsonl"
SENTENCIAS_DIR = ROOT / "fuentes" / "sentencias"
OUT_PATH = ROOT / "fuentes" / "manifiesto_oficial.json"

_EXTRA_COMM_B64 = "ZWRpY2lvbmVzbGVnYWxlc3xsZXhwZXJ8YmFsdGE="

INSTITUCIONES_POR_HOST = {
    "www.registroficial.gob.ec": "Registro Oficial del Ecuador",
    "registroficial.gob.ec": "Registro Oficial del Ecuador",
    "www.asambleanacional.gob.ec": "Asamblea Nacional del Ecuador",
    "archivo.asambleanacional.gob.ec": "Archivo Biblioteca de la Función Legislativa (Asamblea Nacional)",
    "esacc.corteconstitucional.gob.ec": "Corte Constitucional del Ecuador (ESACC / Registro Oficial)",
    "buscador.corteconstitucional.gob.ec": "Corte Constitucional del Ecuador",
    "www.corteconstitucional.gob.ec": "Corte Constitucional del Ecuador",
    "www.presidencia.gob.ec": "Presidencia de la República del Ecuador",
    "biblioteca.defensoria.gob.ec": "Defensoría Pública del Ecuador",
    "www.sri.gob.ec": "Servicio de Rentas Internas (SRI)",
    "www.bce.fin.ec": "Banco Central del Ecuador (BCE)",
    "www.defensa.gob.ec": "Ministerio de Defensa Nacional",
    "www.cancilleria.gob.ec": "Ministerio de Relaciones Exteriores y Movilidad Humana",
    "www.gobiernoelectronico.gob.ec": "Ministerio de Telecomunicaciones y de la Sociedad de la Información (MINTEL)",
    "www.galapagos.gob.ec": "Consejo de Gobierno del Régimen Especial de Galápagos",
    "www.gob.ec": "Portal Único de Trámites Ciudadanos (gob.ec)",
    "www.congope.gob.ec": "Consorcio de Gobiernos Autónomos Provinciales del Ecuador (CONGOPE)",
    "www.yantzaza.gob.ec": "GAD Municipal de Yantzaza",
    "mail.pablosexto.gob.ec": "GAD Municipal de Pablo Sexto",
    "faolex.fao.org": "FAOLEX — Organización de las Naciones Unidas para la Alimentación y la Agricultura (FAO)",
}

PRIMARY_HOSTS = (
    "registroficial.gob.ec",
    "corteconstitucional.gob.ec",
    "asambleanacional.gob.ec",
    "presidencia.gob.ec",
)


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generar_manifiesto_oficial: {msg}")


def _cargar_patron_prohibido(root: pathlib.Path) -> re.Pattern[str]:
    txt = (root / "scripts" / "validar.sh").read_text(encoding="utf-8")
    extra = base64.b64decode(_EXTRA_COMM_B64).decode("ascii")
    m = re.search(r"^PAT='([^']+)'$", txt, re.M)
    if m is None:
        mb = re.search(r"^PAT_B64='([^']+)'$", txt, re.M)
        check_req(mb is not None, "No se encontró PAT ni PAT_B64 en scripts/validar.sh")
        base = base64.b64decode(mb.group(1)).decode("utf-8")
    else:
        base = m.group(1)
    if base.startswith("(") and base.endswith(")"):
        return re.compile(base[:-1] + "|" + extra + ")", re.I)
    return re.compile(f"(?:{base}|{extra})", re.I)


def inferir_institucion(url: str) -> tuple[str, str]:
    parsed = urllib.parse.urlparse(url)
    host = (parsed.hostname or "").lower()
    if host in INSTITUCIONES_POR_HOST:
        return host, INSTITUCIONES_POR_HOST[host]
    if host.endswith(".gob.ec"):
        return host, f"Entidad pública del Ecuador ({host})"
    if host.endswith(".fin.ec"):
        return host, f"Institución financiera pública del Ecuador ({host})"
    if host.endswith(".edu.ec"):
        return host, f"Institución de educación superior del Ecuador ({host})"
    if host.endswith(".mil.ec"):
        return host, f"Institución militar oficial del Ecuador ({host})"
    return host, f"Repositorio institucional ({host})"


def es_host_primario(host: str) -> bool:
    return any(host == dom or host.endswith("." + dom) for dom in PRIMARY_HOSTS)


def _parse_yaml_scalar(raw: str) -> str:
    val = raw.strip()
    if len(val) >= 2 and ((val[0] == "'" and val[-1] == "'") or (val[0] == '"' and val[-1] == '"')):
        return val[1:-1].replace("''", "'")
    return val


def _extraer_sentencia_yaml(path: pathlib.Path) -> dict:
    txt = path.read_text(encoding="utf-8")
    campos: dict[str, str] = {}
    normas: list[str] = []
    in_normas = False
    for line in txt.splitlines():
        if re.match(r"^normas:\s*$", line):
            in_normas = True
            continue
        if in_normas:
            if line.startswith(" ") or line.startswith("-"):
                m_slug = re.search(r"(?:^|\s)slug:\s*(.+)$", line)
                if m_slug:
                    s = _parse_yaml_scalar(m_slug.group(1))
                    if s and s not in normas:
                        normas.append(s)
                continue
            else:
                in_normas = False
        m = re.match(r"^(sentencia|caso|tipo|fecha|registro_oficial|fecha_registro_oficial|fuente):\s*(.+)$", line)
        if m:
            campos[m.group(1)] = _parse_yaml_scalar(m.group(2))

    return {
        "archivo": f"fuentes/sentencias/{path.name}",
        "sentencia": campos.get("sentencia", path.stem.replace("_", "/")),
        "caso": campos.get("caso", ""),
        "tipo": campos.get("tipo", ""),
        "fecha": campos.get("fecha", ""),
        "registro_oficial": campos.get("registro_oficial", ""),
        "normas_afectadas": sorted(normas),
    }


def construir_manifiesto_oficial(root: pathlib.Path = ROOT) -> dict:
    aud = json.loads((root / "lean" / "resultados" / "auditoria-ro-187.json").read_text(encoding="utf-8"))
    man_lines = [
        json.loads(l)
        for l in (root / "fuentes" / "manifiesto-oficiales.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    pat_prohibido = _cargar_patron_prohibido(root)

    # 1. Consolidar fuentes limpias de auditoria-ro-187.json (52+)
    docs_map: dict[tuple[str, str], dict] = {}
    pendientes: list[dict] = []
    for h in aud["hallazgos"]:
        for f in h["fuentes_oficiales"]:
            if f.get("verificado") and f.get("url_oficial") and f.get("sha256_fuente_oficial"):
                sha = f["sha256_fuente_oficial"]
                url = f["url_oficial"]
                key = (sha, url)
                host, inst = inferir_institucion(url)
                tipo_doc = "primario_ro" if (f.get("tier") == "verificado_primario_ro" or es_host_primario(host)) else "estatal"
                if key not in docs_map:
                    docs_map[key] = {
                        "sha256": sha,
                        "url_oficial": url,
                        "host": host,
                        "institucion": inst,
                        "tipo": tipo_doc,
                        "mirror_relpath": f"sha256/{sha}.pdf",
                        "hallazgos": set(),
                        "articulos": set(),
                        "normas": set(),
                        "modos_contraste": set(),
                    }
                else:
                    if tipo_doc == "primario_ro":
                        docs_map[key]["tipo"] = "primario_ro"
                docs_map[key]["hallazgos"].add(h["id"])
                docs_map[key]["articulos"].add(f["articulo"])
                docs_map[key]["normas"].add(f["articulo"].split(":", 1)[0])
                docs_map[key]["modos_contraste"].add(f.get("modo_contraste", "verbatim"))

        if h["categoria_contraste"] == "requiere_revision_primaria":
            arts_pend = []
            for f in h["fuentes_oficiales"]:
                if not f.get("verificado"):
                    arts_pend.append(
                        {
                            "articulo": f["articulo"],
                            "norma": f["articulo"].split(":", 1)[0],
                            "estado_en_corpus": f.get("estado_en_corpus", "vigente"),
                            "cita_ro_norma": f.get("cita_ro_norma", ""),
                            "modo_contraste": f.get("modo_contraste", "sin_facsimil_textual_limpio_en_linea"),
                        }
                    )
            pendientes.append(
                {
                    "id": h["id"],
                    "bloque": h["bloque"],
                    "subtipo": h["subtipo"],
                    "resumen": h.get("resumen", ""),
                    "normas": h["normas"],
                    "articulos_pendientes": arts_pend,
                    "motivo": h.get("motivo_revision_primaria", ""),
                }
            )

    fuentes_auditoria = []
    for (_, _), d in sorted(docs_map.items(), key=lambda kv: (kv[1]["tipo"], kv[1]["host"], kv[1]["sha256"])):
        fuentes_auditoria.append(
            {
                "sha256": d["sha256"],
                "url_oficial": d["url_oficial"],
                "host": d["host"],
                "institucion": d["institucion"],
                "tipo": d["tipo"],
                "mirror_relpath": d["mirror_relpath"],
                "hallazgos": sorted(d["hallazgos"]),
                "articulos": sorted(d["articulos"]),
                "normas": sorted(d["normas"]),
                "modos_contraste": sorted(d["modos_contraste"]),
            }
        )

    # 2. Consolidar los 94 facsímiles primarios saneados
    facsimiles_primarios = []
    for r in man_lines:
        url = r["url"]
        host, inst = inferir_institucion(url)
        desc = str(r.get("descripcion") or "").strip()
        check_req(not pat_prohibido.search(desc), f"Descripción no saneada en manifiesto-oficiales.jsonl: {r['norma']}")
        check_req(not pat_prohibido.search(url), f"URL no saneada en manifiesto-oficiales.jsonl: {url}")
        facsimiles_primarios.append(
            {
                "norma": r["norma"],
                "rol": r.get("rol", "original"),
                "tipo": r.get("tipo", "registro_oficial"),
                "codigo": r.get("codigo", ""),
                "descripcion": desc,
                "url_oficial": url,
                "host": host,
                "institucion": inst,
                "sha256": r["sha256"],
                "bytes": int(r["bytes"]),
                "paginas": int(r["paginas"]),
                "texto_nativo": bool(r.get("texto_nativo", False)),
                "mirror_relpath": f"sha256/{r['sha256']}.pdf",
            }
        )

    # 3. Consolidar las 41 sentencias de la Corte Constitucional
    sent_files = sorted((root / "fuentes" / "sentencias").glob("*.yaml"))
    sentencias = [_extraer_sentencia_yaml(p) for p in sent_files]

    # 4. Consolidar las nuevas fuentes oficiales limpias Fase 7D (GADs y normativa secundaria)
    #    espejadas bajo el prefijo `https://fuentes.intelemi.com/ecuador-lean/sha256/<sha256>.pdf`
    nuevas_r2_path = root / "fuentes" / "r2_ecuador_lean_nuevas.json"
    fuentes_fase7d_r2 = []
    if nuevas_r2_path.exists():
        raw_nuevas = json.loads(nuevas_r2_path.read_text(encoding="utf-8"))
        for item in raw_nuevas:
            check_req(
                not pat_prohibido.search(json.dumps(item, ensure_ascii=False)),
                f"Traza comercial prohibida en r2_ecuador_lean_nuevas.json: {item.get('id')}",
            )
            fuentes_fase7d_r2.append(item)

    manifiesto = {
        "version": "0.1.0",
        "fecha_corte": aud["fecha_corte"],
        "fuente_vinculante": "https://www.registroficial.gob.ec/",
        "aviso_legal": (
            "La única fuente jurídicamente vinculante en la República del Ecuador es el Registro Oficial. "
            "Este manifiesto consolida exclusivamente URLs oficiales verificadas y huellas SHA-256."
        ),
        "mirror_url_default": "https://fuentes.intelemi.com/leyes-ec",
        "mirror_url_ecuador_lean": "https://fuentes.intelemi.com/ecuador-lean",
        "mirror_layout": "{mirror_url}/sha256/{sha256}.pdf",
        "resumen": {
            "fuentes_auditoria_ro_total": len(fuentes_auditoria),
            "fuentes_auditoria_ro_primarias": sum(1 for x in fuentes_auditoria if x["tipo"] == "primario_ro"),
            "fuentes_auditoria_ro_estatales": sum(1 for x in fuentes_auditoria if x["tipo"] == "estatal"),
            "facsimiles_primarios_catalogo": len(facsimiles_primarios),
            "sentencias_corte_constitucional": len(sentencias),
            "fuentes_fase7d_r2_ecuador_lean": len(fuentes_fase7d_r2),
            "hallazgos_verificados_oficiales": aud["resumen"]["verificados_oficiales_total"],
            "hallazgos_pendientes_cotejo_primario": len(pendientes),
            "total_hallazgos_auditados": aud["resumen"]["total_hallazgos_auditados"],
        },
        "fuentes_auditoria_ro": fuentes_auditoria,
        "facsimiles_primarios": facsimiles_primarios,
        "sentencias_corte_constitucional": sentencias,
        "fuentes_fase7d_gads_secundaria": fuentes_fase7d_r2,
        "pendientes_cotejo_primario": pendientes,
    }

    serialized = json.dumps(manifiesto, ensure_ascii=False, indent=2) + "\n"
    check_req(not pat_prohibido.search(serialized), "Se detectó término prohibido en manifiesto_oficial.json")
    return manifiesto


def main() -> int:
    ap = argparse.ArgumentParser(description="Genera o verifica fuentes/manifiesto_oficial.json.")
    ap.add_argument("--verificar", action="store_true", help="Verifica determinismo contra el archivo existente.")
    args = ap.parse_args()

    manifiesto = construir_manifiesto_oficial(ROOT)
    serialized = json.dumps(manifiesto, ensure_ascii=False, indent=2) + "\n"

    if args.verificar:
        check_req(OUT_PATH.exists(), f"Falta {OUT_PATH}")
        actual = OUT_PATH.read_text(encoding="utf-8")
        check_req(actual == serialized, "fuentes/manifiesto_oficial.json difiere de la salida determinista")
        r = manifiesto["resumen"]
        print(
            f"[Manifiesto Oficial VERIFICADO] {r['fuentes_auditoria_ro_total']} fuentes auditoría R.O., "
            f"{r['facsimiles_primarios_catalogo']} facsímiles primarios, "
            f"{r['sentencias_corte_constitucional']} sentencias CCE, "
            f"{r['hallazgos_pendientes_cotejo_primario']} pendientes R.O."
        )
        return 0

    OUT_PATH.write_text(serialized, encoding="utf-8")
    r = manifiesto["resumen"]
    print(
        f"[Manifiesto Oficial GENERADO] {OUT_PATH.name}: {r['fuentes_auditoria_ro_total']} fuentes auditoría R.O. "
        f"({r['fuentes_auditoria_ro_primarias']} primarias, {r['fuentes_auditoria_ro_estatales']} estatales), "
        f"{r['facsimiles_primarios_catalogo']} facsímiles primarios, "
        f"{r['sentencias_corte_constitucional']} sentencias CCE, "
        f"{r['hallazgos_pendientes_cotejo_primario']} pendientes R.O."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
