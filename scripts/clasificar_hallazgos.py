#!/usr/bin/env python3
"""Clasificación determinista (P0–P3, tipo, verificación oficial, área jurídica y
enriquecimiento de títulos/módulos) para los 187 hallazgos certificados de `leyes-ecuador`.

Uso:
  python3 -O scripts/clasificar_hallazgos.py --resumen
"""
from __future__ import annotations

import argparse
import collections
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent

BLOQUE_META = {
    "Paso2B": ("lean/LeyesEc/Reglas/Conflictos.lean", "lean/resultados/z3-auditoria.json", "informes/reglas-y-conflictos.md"),
    "B1": ("lean/LeyesEc/Tecnica/TecnicaLegislativa.lean", "lean/resultados/z3-tecnica-y-tablas.json", "informes/tecnica-y-tablas.md"),
    "B2": ("lean/LeyesEc/Contradicciones.lean", "lean/resultados/z3-contradicciones.json", "informes/contradicciones-cruzadas.md"),
    "B3_A1": ("lean/LeyesEc/Ejecutable/A1.lean", "lean/resultados/ejecutable-a1.json", "informes/ejecutable-a1-tributario-financiero.md"),
    "B3_A2": ("lean/LeyesEc/Ejecutable/A2.lean", "lean/resultados/z3-a2-anomalias.json", "informes/ejecutable-a2-laboral-seguridad-social.md"),
    "B3_A3": ("lean/LeyesEc/Ejecutable/A3.lean", "lean/resultados/z3-a3-anomalias.json", "informes/ejecutable-a3-societario-mercantil-civil.md"),
    "B3_A4": ("lean/LeyesEc/Ejecutable/A4.lean", "lean/resultados/z3-a4-anomalias.json", "informes/ejecutable-a4-procesal-penal-administrativo.md"),
    "B3_A5": ("lean/LeyesEc/Ejecutable/A5.lean", "lean/resultados/z3-a5-anomalias.json", "informes/ejecutable-a5-constitucional-territorial-derechos.md"),
    "B3_A6": ("lean/LeyesEc/Ejecutable/A6.lean", "lean/resultados/z3-a6-anomalias.json", "informes/ejecutable-a6-sectorial-economico-social.md"),
    "4A": ("lean/LeyesEc/Fase4/Remisiones.lean", "lean/resultados/z3-f4-remisiones.json", "informes/fase4a-remisiones-420.md"),
    "4B": ("lean/LeyesEc/Fase4/CrucesInterarea.lean", "lean/resultados/z3-f4-cruces-interarea.json", "informes/fase4b-cruces-interarea.md"),
    "4C": ("lean/LeyesEc/Fase4/CodigosProfundo.lean", "lean/resultados/z3-f4-codigos-profundo.json", "informes/fase4c-codigos-profundo.md"),
    "4D": ("lean/LeyesEc/Fase4/LeyesRestantes.lean", "lean/resultados/z3-f4-leyes-restantes.json", "informes/fase4d-leyes-restantes.md"),
    "5A": ("lean/LeyesEc/Fase5/CaceriaAltoRetorno.lean", "lean/resultados/z3-f5-caceria.json", "informes/fase5a-caceria-alto-retorno.md"),
    "5B": ("lean/LeyesEc/Fase5/MotorHibrido/MotorHibrido.lean", "lean/resultados/z3-f5-hibrido.json", "informes/fase5b-motor-hibrido.md"),
    "5C": ("lean/LeyesEc/Fase5/GrupoACierre/GrupoACierre.lean", "lean/resultados/z3-f5-grupo-a.json", "informes/fase5c-grupo-a-completo.md"),
    "5D": ("lean/LeyesEc/Fase5/CodigosAmpliado/CodigosAmpliado.lean", "lean/resultados/z3-f5-codigos-ampliado.json", "informes/fase5d-codigos-ampliado.md"),
    "6A": ("lean/LeyesEc/Fase6/DerivaYReboteCC.lean", "lean/resultados/z3-f6-deriva-rebote.json", "informes/fase6a-deriva-rebote-cc.md"),
    "6B": ("lean/LeyesEc/Fase6/CrucesTransversales.lean", "lean/resultados/z3-f6-cruces-transversales.json", "informes/fase6b-cruces-transversales.md"),
    "6C": ("lean/LeyesEc/Fase6/LeyesVsReglamentos.lean", "lean/resultados/z3-f6-leyes-vs-reglamentos.json", "informes/fase6c-leyes-vs-reglamentos.md"),
}

P0_EXPLICIT_IDS = {
    # Rebotes Corte Constitucional + dependencia a artículo inconstitucional
    "CC6_01", "CC6_02", "CC6_03", "CC6_04", "DI01",
    # Excesos reglamentarios ultra vires
    "UV6_01", "UV6_02", "UV6_03",
    # Colisiones directas con la Constitución
    "R05", "CD01", "CD02", "EA12", "EA14", "DS10",
    # Colisiones de competencias exclusivas
    "CC01", "CM6_01",
    # Inaplicabilidades graves penales / sancionatorias / deónticas
    "ET04", "ET05", "ET07", "HB01", "EA01", "EA05", "PL01", "PL02", "PC02", "IX01",
}

P1_REMISIONES_IMPACTO_DIRECTO = {
    "LD05", "LD06", "LD07", "LD08", "LD17", "LD21",
    "SR01", "SR02", "RR6_01", "RR6_03",
    "DD09", "DD10", "DD11", "DD12", "DD13", "DD14", "DD15", "DD16", "DD17",
    "DD24", "DD25", "DD26", "DD27", "DD28", "DD29", "DD30", "DD31", "DD32",
    "RM05", "RM08", "RM09", "RM10", "RM11", "RM15", "RM16", "GA01",
}

P3_EXPLICIT_IDS = {
    "MN6_01", "MN6_02", "MN6_03",
    "D01", "D02", "LC01",
    "RC01", "RC02", "RC03",
    "CI03", "CI04", "RM12",
}


def _cargar_detalles_enriquecidos(root: pathlib.Path) -> dict[str, dict]:
    """Extrae descripciones ricas y citas literales de los JSON Z3 subyacentes."""
    res = root / "lean" / "resultados"
    detalles: dict[str, dict] = {}

    b1 = json.loads((res / "z3-tecnica-y-tablas.json").read_text(encoding="utf-8"))
    for it in b1.get("tablas_escalas_defectos", []):
        detalles[it["id"]] = {"titulo": it.get("titulo", ""), "detalle": it.get("explicacion") or it.get("nota") or ""}
    for it in b1.get("letras_cifras_nuevas", []):
        detalles[it["id"]] = {
            "titulo": f"Discrepancia letras vs. cifras ({it['val_letras']} vs. {it['val_cifras']} {it['unidad']}) en {it['articulo_id']}",
            "detalle": it.get("nota") or it.get("cita_literal") or "",
        }
    for it in b1.get("referencias_circulares", []):
        detalles[it["id"]] = {"titulo": f"Referencia circular en {it['articulo_id']}", "detalle": it.get("explicacion", "")}
    for it in b1.get("citas_relativas_rotas", []):
        detalles[it["id"]] = {
            "titulo": f"Cita relativa rota («{it.get('expresion', '')}») desde {it['origen_id']} hacia {it['destino_id']}",
            "detalle": it.get("explicacion") or it.get("cita_literal") or "",
        }
    for it in b1.get("citas_subunidad_rotas", []):
        detalles[it["id"]] = {
            "titulo": f"Remisión a subunidad inexistente ({it.get('sub_etiqueta', '')} de {it['destino_id']}) desde {it['origen_id']}",
            "detalle": it.get("explicacion") or it.get("cita_literal") or "",
        }
    for it in b1.get("deps_explicitas_inconstitucional", []):
        detalles[it["id"]] = {
            "titulo": f"Dependencia explícita en {it['origen_id']} hacia norma inconstitucional ({it['destino_id']})",
            "detalle": f"Cita textual: «{it.get('cita_extraida', '')}».",
        }
    for it in b1.get("deps_explicitas_derogado", []):
        detalles[it["id"]] = {
            "titulo": f"Remisión desde {it['origen_id']} a artículo derogado ({it['destino_id']})",
            "detalle": f"Cita textual: «{it.get('cita_extraida', '')}».",
        }

    # Paso2B T06
    z0 = json.loads((res / "z3-auditoria.json").read_text(encoding="utf-8"))
    for t in z0.get("tablas_tramos", []):
        if t["id"] == "T06":
            detalles["T06"] = {
                "titulo": t.get("titulo") or "Defecto estructural en tabla de tramos (LRTI)",
                "detalle": t.get("explicacion") or t.get("nota") or "Hueco/solape formalmente verificado en tabla de tramos.",
            }

    # 4A remisiones
    f4a = json.loads((res / "z3-f4-remisiones.json").read_text(encoding="utf-8"))
    for it in f4a.get("hallazgos", []):
        detalles[it["id"]] = {
            "titulo": f"Remisión rota ({it.get('categoria', it.get('tipo', '4A'))}) desde {it.get('origen_id', '')} hacia {it.get('destino_ref', it.get('destino_id', ''))}".strip(),
            "detalle": it.get("cita_literal") or it.get("explicacion") or "",
        }

    # 5C GA01
    f5c = json.loads((res / "z3-f5-grupo-a.json").read_text(encoding="utf-8"))
    for it in f5c.get("hallazgos_nuevos", []):
        detalles[it["id"]] = {
            "titulo": it.get("titulo") or f"Remisión interna inexistente en {it.get('norma', '')} ({it.get('articulo_id', '')})",
            "detalle": it.get("explicacion") or it.get("cita_literal") or "",
        }

    return detalles


def clasificar_prioridad(h: dict) -> tuple[str, str]:
    hid = h["id"]
    sub = h["subtipo"]
    bloque = h["bloque"]

    if hid in P3_EXPLICIT_IDS:
        if hid.startswith("MN6_"):
            return "P3-bajo", "Rezago monetario histórico (sucres o SMV) en norma especial vigente."
        if hid in ("D01", "D02", "LC01"):
            return "P3-bajo", "Discrepancia literal acotada entre monto en letras y cifras en un artículo."
        return "P3-bajo", "Error técnico acotado (referencia circular o subunidad transitoria/especial sin colisión jerárquica)."

    if hid in P0_EXPLICIT_IDS or "constitucion-de-la-republica-del-ecuador" in h["normas"]:
        if hid.startswith("CC6_") or hid == "DI01":
            return "P0-critico", "Rebote de sentencia de la Corte Constitucional o dependencia viva hacia disposición inconstitucional."
        if hid.startswith("UV6_"):
            return "P0-critico", "Exceso reglamentario ultra vires frente a ley orgánica o reserva constitucional."
        if "constitucion-de-la-republica-del-ecuador" in h["normas"]:
            return "P0-critico", "Contradicción directa con la Constitución de la República del Ecuador."
        if hid in ("CC01", "CM6_01"):
            return "P0-critico", "Colisión de competencias regulatorias o sancionatorias exclusivas entre órganos estatales."
        return "P0-critico", "Inaplicabilidad penal, deóntica o sancionatoria grave con vacío o solape directo."

    if hid.startswith("DR6_"):
        return "P1-alto", "Desfase reglamentario vigente tras reforma legal sustantiva."

    if hid in P1_REMISIONES_IMPACTO_DIRECTO:
        return "P1-alto", "Remisión rota con impacto directo en régimen sancionatorio, tributario, penal, procesal o de derechos."

    if bloque in ("Paso2B", "B2", "B3_A1", "B3_A2", "B3_A3", "B3_A4", "B3_A5", "B3_A6", "4B", "4C", "6B"):
        return "P1-alto", "Contradicción normativa, aritmética, temporal o definitoria directa entre disposiciones vigentes."

    if sub in ("fila_ausente_tabla", "hueco_frontera", "inversion_monto", "ambiguedad_fronteras", "tabla_tramos"):
        return "P1-alto", "Defecto estructural en tabla o escala legal con impacto directo en cálculo tributario, pensional o sancionatorio."

    if hid.startswith("DS"):
        return "P2-medio", "Deriva semántica en cita vigente cuya norma destino cambió de objeto tras reformas."

    return "P2-medio", "Remisión rota a artículo derogado, inexistente o subunidad desfasada de impacto procedimental o supletorio."


def clasificar_tipo(h: dict) -> str:
    hid = h["id"]
    sub = h["subtipo"]
    if hid.startswith("CC6_") or hid == "DI01":
        return "rebote-cc"
    if hid.startswith("UV6_"):
        return "ultra-vires"
    if hid.startswith("DR6_"):
        return "desfase-reglamentario"
    if hid.startswith("DS"):
        return "deriva-semantica"
    if hid.startswith("MN6_"):
        return "rezago-monetario"
    if (
        hid.startswith(("DD", "RM", "LD", "SR", "CI", "CR", "RC", "CA", "GA", "RR6_"))
        or "remision" in sub.lower()
        or "cita" in sub.lower()
        or "deps_explicitas" in sub.lower()
    ):
        return "remision-rota"
    if hid.startswith(("D0", "LC", "T0", "ET")) and hid not in ("ET04", "ET05", "ET07"):
        return "error-tecnico"
    return "contradiccion"


def clasificar_area(h: dict, regs_set: set[str]) -> list[str]:
    normas = h["normas"]
    joined = " ".join(normas)
    areas: list[str] = []

    if any(n in regs_set or n.startswith("reglamento-") for n in normas):
        areas.append("reglamentos")

    if any(k in joined for k in ("tributar", "monetario-y-financiero", "planificacion-y-finanzas", "rentas-internas", "transformacion-economica", "reactivacion", "fomento-productivo", "conflicto-armado", "simplificacion-y-progresividad", "costo-maximo", "fortalecimiento-y-sostenibilidad-crediticia", "reforma-tributaria", "lavado-de-activos")):
        areas.append("tributario-financiero")
    elif any(k in joined for k in ("trabajo", "seguridad-social", "justicia-laboral", "pensiones-jubilares", "cuidado-humano")):
        areas.append("laboral-seguridad-social")
    elif any(k in joined for k in ("integral-penal", "general-de-procesos", "funcion-judicial", "extincion-de-dominio", "defensoria-publica", "seguridad-ciudadana", "fuerzas-armadas", "transito-y-seguridad-vial")):
        areas.append("penal-procesal")
    elif any(k in joined for k in ("organico-administrativo", "servicio-publico", "contratacion-publica", "contraloria", "procuraduria", "empresas-publicas", "servicio-exterior", "organizacion-territorial", "transparencia-social")):
        areas.append("administrativo-publico")
    elif any(k in joined for k in ("constitucion", "electoral", "participacion-ciudadana", "funcion-legislativa", "ninez-y-adolescencia", "adultas-mayores", "discapacidad", "movilidad-humana", "comunicacion")):
        areas.append("constitucional-derechos")
    elif any(k in joined for k in ("codigo-civil", "codigo-de-comercio", "companias", "inquilinato", "corredores-de-bienes", "empresas-unipersonales", "competencia-desleal", "poder-de-mercado", "defensa-del-consumidor", "comercio-electronico", "camaras-de-comercio", "sistema-ecuatoriano-de-la-calidad")):
        areas.append("civil-mercantil-societario")
    else:
        areas.append("sectorial")

    # Deduplicar manteniendo orden
    out: list[str] = []
    for a in areas:
        if a not in out:
            out.append(a)
    return out


def construir_titulo_conciso(h: dict, detalle_enr: dict, normas_meta: dict, regs_meta: dict) -> str:
    hid = h["id"]
    resumen = (detalle_enr.get("titulo") or h.get("resumen") or "").strip()
    if not resumen or resumen == h["subtipo"]:
        resumen = f"{h['subtipo'].replace('_', ' ')} ({h['articulos'][0]})"
    # Limpiar espacios y acortar si excede ~110 chars para título limpio de GitHub Issue
    resumen = re.sub(r"\s+", " ", resumen)
    if len(resumen) > 105:
        corte = resumen[:102].rsplit(" ", 1)[0].rstrip(" ,;:-(")
        resumen = corte + "…"

    slug_principal = h["normas"][0]
    meta = normas_meta.get(slug_principal) or regs_meta.get(slug_principal) or {}
    nombre_norma = meta.get("titulo") or slug_principal
    if len(nombre_norma) > 65:
        nombre_norma = nombre_norma[:62].rsplit(" ", 1)[0].rstrip(" ,;:-") + "…"

    return f"[{hid}] {resumen} ({nombre_norma})"


def clasificar_todos_187(root: pathlib.Path = ROOT) -> list[dict]:
    aud = json.loads((root / "lean" / "resultados" / "auditoria-ro-187.json").read_text(encoding="utf-8"))
    normas_meta = {
        json.loads(l)["slug"]: json.loads(l)
        for l in (root / "corpus" / "normas.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    }
    regs_meta = {
        json.loads(l)["slug"]: json.loads(l)
        for l in (root / "reglamentos" / "catalogo.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    }
    regs_set = set(regs_meta.keys())
    detalles = _cargar_detalles_enriquecidos(root)

    verif_map = {
        "verificado_primario_ro": "verificado-ro",
        "verificado_estatal": "verificado-estatal",
        "requiere_revision_primaria": "requiere-cotejo-ro",
    }

    salida: list[dict] = []
    for h in aud["hallazgos"]:
        hid = h["id"]
        prio, criterio_prio = clasificar_prioridad(h)
        tipo = clasificar_tipo(h)
        verif = verif_map[h["categoria_contraste"]]
        areas = clasificar_area(h, regs_set)
        det = detalles.get(hid, {})
        titulo = construir_titulo_conciso(h, det, normas_meta, regs_meta)
        lean_mod, z3_json, informe_md = BLOQUE_META[h["bloque"]]
        if hid.startswith(("ET", "T0")) and h["bloque"] == "B1":
            lean_mod = "lean/LeyesEc/Tecnica/TablasEscalas.lean"
        elif hid.startswith(("CQ",)) and h["bloque"] == "B2":
            lean_mod = "lean/LeyesEc/Contradicciones/Cuantitativas.lean"
        elif hid.startswith(("CD", "CC0")) and h["bloque"] == "B2":
            lean_mod = "lean/LeyesEc/Contradicciones/DeonticasDefinicionesCompetencia.lean"

        labels = [prio, tipo, verif, *areas]
        # Etiqueta `buen-primer-issue` en casos autocontenidos de cotejo R.O. P2/P3 de una sola norma
        if verif == "requiere-cotejo-ro" and prio in ("P2-medio", "P3-bajo") and len(h["normas"]) == 1 and len(h["articulos"]) <= 2:
            labels.append("buen-primer-issue")

        salida.append(
            {
                "id": hid,
                "titulo_issue": titulo,
                "prioridad": prio,
                "criterio_prioridad": criterio_prio,
                "tipo": tipo,
                "verificacion_label": verif,
                "categoria_contraste": h["categoria_contraste"],
                "areas": areas,
                "labels": labels,
                "bloque": h["bloque"],
                "subtipo": h["subtipo"],
                "normas": h["normas"],
                "articulos": h["articulos"],
                "resumen": h.get("resumen", ""),
                "detalle_enriquecido": det.get("detalle", ""),
                "fuentes_oficiales": h["fuentes_oficiales"],
                "motivo_revision_primaria": h.get("motivo_revision_primaria", ""),
                "lean_module": lean_mod,
                "z3_json": z3_json,
                "informe_md": informe_md,
            }
        )

    return salida


def main() -> int:
    ap = argparse.ArgumentParser(description="Clasifica los 187 hallazgos certificados en P0–P3, tipo y área.")
    ap.add_argument("--resumen", action="store_true", help="Imprime distribución por prioridad, tipo, verificación y área.")
    args = ap.parse_args()

    items = clasificar_todos_187(ROOT)
    if args.resumen or True:
        print(f"Total clasificados: {len(items)}")
        print("Prioridad:", dict(sorted(collections.Counter(x["prioridad"] for x in items).items())))
        print("Tipo:", dict(sorted(collections.Counter(x["tipo"] for x in items).items())))
        print("Verificación:", dict(sorted(collections.Counter(x["verificacion_label"] for x in items).items())))
        areas_c = collections.Counter(a for x in items for a in x["areas"])
        print("Áreas:", dict(sorted(areas_c.items())))
        bpi = sum(1 for x in items if "buen-primer-issue" in x["labels"])
        print(f"buen-primer-issue: {bpi}")
        print("\nMuestra P0-critico:")
        for x in items:
            if x["prioridad"] == "P0-critico":
                print(f"  {x['id']:8s} | {x['tipo']:20s} | {x['verificacion_label']:18s} | {x['titulo_issue'][:90]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
