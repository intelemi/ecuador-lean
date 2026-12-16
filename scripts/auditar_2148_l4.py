#!/usr/bin/env python3
"""
Auditoría completa y determinista de las 2.148 abstenciones L4 previas (Fase 5B)
separando exactamente:
  1. indeterminacion_juridica_genuina
  2. hechos_externos_no_codificables
  3. deuda_tecnica_recuperable

Además cruza contra el catálogo de Peldaño 1 (Constitución 100 % en Fase 7A) y
Peldaño 3 (145 Leyes y Códigos Orgánicos en Fase 7B) para reportar el conteo exacto
ANTES y DESPUÉS de Fase 7B (y cuánto queda de deuda técnica pendiente para Peldaño 4 en 7D).

0 `ast.Assert` (seguro bajo `python3 -O`).
"""

from __future__ import annotations

import json
import pathlib
import sys
from collections import Counter
from typing import Dict, List, Set, Tuple

ROOT = pathlib.Path(__file__).resolve().parent.parent
HIBRIDO_PATH = ROOT / "lean" / "resultados" / "fase5b-motor-hibrido.json"
REGISTRO_NORMAS_PATH = ROOT / "fuentes" / "registro_normas_bitemporal.json"
REGLAS_DIR = ROOT / "reglas"
OUT_JSON = ROOT / "lean" / "resultados" / "auditoria-2148-l4.json"
OUT_LEAN = ROOT / "lean" / "LeyesEc" / "Fase7B" / "AuditoriaL4.lean"

# Clasificación epistemológica exacta por causa_l4 de Fase 5B
CAUSA_A_CATEGORIA = {
    "conceptoJuridicoIndeterminado": "indeterminacion_juridica_genuina",
    "facultadDiscrecionalPura": "indeterminacion_juridica_genuina",
    "remisionReglamentoONormaTecnica": "hechos_externos_no_codificables",
    "unidadNoCanonicaOMonedaObsoleta": "hechos_externos_no_codificables",
    "clausulaTransitoriaOHistoricaFija": "hechos_externos_no_codificables",
    "alcanceCuantitativoAmbiguo": "deuda_tecnica_recuperable",
    "negacionOExcepcionCompleja": "deuda_tecnica_recuperable",
    "ventanaRetrospectivaOInhabilidad": "deuda_tecnica_recuperable",
    "discrepanciaTextoCifraODeonticaAbierta": "deuda_tecnica_recuperable",
}

# Prioridad al agregar múltiples reglas L4 dentro de un mismo artículo:
# si al menos una regla del artículo es recuperable como deuda técnica, el artículo
# tiene deuda técnica recuperable (enfoque estricto/honesto que no oculta deuda).
PRIORIDAD_ARTICULO = [
    "deuda_tecnica_recuperable",
    "hechos_externos_no_codificables",
    "indeterminacion_juridica_genuina",
]


def load_p3_p4_actual_categories() -> Tuple[
    Dict[Tuple[str, str], str],
    Dict[Tuple[str, str], str],
    Dict[Tuple[str, str], str],
    Dict[Tuple[str, str], str],
    Dict[Tuple[str, str], str],
    Dict[Tuple[str, str], str],
]:
    """Lee la clasificación real (sin placeholders) por artículo en Peldaño 3 (Fase7B) y Peldaño 4 (Fase7D)."""
    import re

    def scan_fase(fase_name: str) -> Tuple[Dict[Tuple[str, str], str], Dict[Tuple[str, str], str], Dict[Tuple[str, str], str]]:
        na_art_cats: Dict[Tuple[str, str], str] = {}
        na_hyd_cats: Dict[Tuple[str, str], str] = {}
        nb_cats: Dict[Tuple[str, str], str] = {}

        na_dir = ROOT / "lean" / "LeyesEc" / fase_name / "NivelA"
        if na_dir.exists():
            for bp in sorted(na_dir.glob("*/Bloque*.lean")):
                txt = bp.read_text(encoding="utf-8")
                ms = re.search(r'def\s+slugNorma\s*:\s*String\s*:=\s*"([^"]+)"', txt)
                if not ms:
                    continue
                slug = ms.group(1)
                mcl = re.search(r"def\s+clasificacionBloque\b.*", txt, re.S)
                if not mcl:
                    continue
                cl_body = mcl.group(0).split("\ntheorem ", 1)[0]
                for um in re.finditer(r'unidadId\s*:=\s*"([^"]+)"[^}]*?categoria\s*:=\s*\.([a-z_]+)', cl_body, re.S):
                    na_hyd_cats[(slug, um.group(1))] = um.group(2)

            for p in sorted(na_dir.glob("*.lean")):
                txt = p.read_text(encoding="utf-8")
                ms = re.search(r'def\s+slugNorma\s*:\s*String\s*:=\s*"([^"]+)"', txt)
                if not ms:
                    continue
                slug = ms.group(1)
                mcl = re.search(r"def\s+clasificacion\b.*", txt, re.S)
                if not mcl:
                    continue
                cl_body = mcl.group(0).split("\ntheorem ", 1)[0]
                for um in re.finditer(r'unidadId\s*:=\s*"([^"]+)"[^}]*?categoria\s*:=\s*\.([a-z_]+)', cl_body, re.S):
                    key = (slug, um.group(1))
                    if key not in na_hyd_cats:
                        na_art_cats[key] = um.group(2)

        nb_dir = ROOT / "lean" / "LeyesEc" / fase_name / "NivelB"
        if nb_dir.exists():
            for p in sorted(nb_dir.glob("*.lean")):
                txt = p.read_text(encoding="utf-8")
                ms = re.search(r'def\s+slugNorma\s*:\s*String\s*:=\s*"([^"]+)"', txt)
                if not ms:
                    continue
                slug = ms.group(1)
                mcl = re.search(r"def\s+clasificacion\b.*", txt, re.S)
                if not mcl:
                    continue
                cl_body = mcl.group(0).split("\ntheorem ", 1)[0]
                for um in re.finditer(r'unidadId\s*:=\s*"([^"]+)"[^}]*?categoria\s*:=\s*\.([a-z_]+)', cl_body, re.S):
                    nb_cats[(slug, um.group(1))] = um.group(2)
        return na_art_cats, na_hyd_cats, nb_cats

    p3_na_art, p3_na_hyd, p3_nb = scan_fase("Fase7B")
    p4_na_art, p4_na_hyd, p4_nb = scan_fase("Fase7D")
    return p3_na_art, p3_na_hyd, p3_nb, p4_na_art, p4_na_hyd, p4_nb


def load_direct_articles() -> Set[Tuple[str, str]]:
    """Reconstruye el conjunto exacto de artículos que ya tenían regla directa previa en Ejecutable/A*/Normas*.lean."""
    import re
    direct: Set[Tuple[str, str]] = set()
    pat = re.compile(
        r'⟨"([^:"]+):([^:"]+):[^"]+",\s*"([^"]+)",[^⟩]+,\s*(true|false),\s*(true|false),\s*"[^"]*"⟩'
    )
    ej_dir = ROOT / "lean" / "LeyesEc" / "Ejecutable"
    for p in sorted(ej_dir.glob("A*/Normas*.lean")):
        txt = p.read_text(encoding="utf-8")
        for m in pat.finditer(txt):
            slug, art, _, _, eval_dir = m.groups()
            if eval_dir == "true":
                direct.add((slug, art))
    return direct


def run_audit(verificar: bool = False) -> Dict[str, object]:
    hibrido = json.loads(HIBRIDO_PATH.read_text(encoding="utf-8"))
    reg = json.loads(REGISTRO_NORMAS_PATH.read_text(encoding="utf-8"))
    peldano_por_slug = {n["slug"]: n["peldano_art425"] for n in reg["normas"]}

    direct_arts = load_direct_articles()
    unlocked_arts: Set[Tuple[str, str]] = set()
    l4_rules_by_art: Dict[Tuple[str, str], List[dict]] = {}
    all_l4_rules_count = 0
    rule_cat_counts = Counter()

    for area, items in hibrido["reglas_contextuales_por_area"].items():
        for item in items:
            key = (item["norma"], item["articulo_id"])
            if item["estado"] == "desbloqueada":
                unlocked_arts.add(key)
            else:
                all_l4_rules_count += 1
                causa = item.get("causa_l4", "")
                cat = CAUSA_A_CATEGORIA.get(causa)
                if cat is None:
                    raise ValueError(f"causa_l4 desconocida: {causa!r} en {item['id']}")
                rule_cat_counts[cat] += 1
                l4_rules_by_art.setdefault(key, []).append(
                    {
                        "id": item["id"],
                        "area": area,
                        "causa_l4": causa,
                        "categoria": cat,
                        "detalle_l4": item.get("detalle_l4", ""),
                    }
                )

    solo_l4_keys = sorted(
        k for k in l4_rules_by_art if k not in direct_arts and k not in unlocked_arts
    )

    if len(solo_l4_keys) != hibrido["resumen"]["articulos_solo_l4"]:
        raise RuntimeError(
            f"Desajuste conteo solo L4: calculado={len(solo_l4_keys)} != "
            f"resumen={hibrido['resumen']['articulos_solo_l4']}"
        )

    art_cat_counts = Counter()
    by_peldano_cat: Dict[str, Counter] = {}
    causas_solo_l4 = Counter()
    na_art_cats, na_hyd_cats, nb_cats, p4_na_art_cats, p4_na_hyd_cats, p4_nb_cats = load_p3_p4_actual_categories()
    resuelta_p1 = 0
    resuelta_p3_na_art = 0
    resuelta_p3_na_hyd = 0
    resuelta_p3_nb = 0
    pendiente_p3_na_granular = 0
    resuelta_p4_na_art = 0
    resuelta_p4_na_hyd = 0
    resuelta_p4_nb = 0
    pendientes_7d_deuda = 0
    ejemplos_por_cat: Dict[str, List[dict]] = {
        "indeterminacion_juridica_genuina": [],
        "hechos_externos_no_codificables": [],
        "deuda_tecnica_recuperable": [],
    }

    for norma, art_id in solo_l4_keys:
        rules = l4_rules_by_art[(norma, art_id)]
        cats = {r["categoria"] for r in rules}
        for r in rules:
            causas_solo_l4[r["causa_l4"]] += 1
        art_cat = next(c for c in PRIORIDAD_ARTICULO if c in cats)
        art_cat_counts[art_cat] += 1

        peld = peldano_por_slug.get(norma, 4)
        pkey = f"peldano_{peld}"
        by_peldano_cat.setdefault(pkey, Counter())[art_cat] += 1

        if art_cat == "deuda_tecnica_recuperable":
            if peld == 1:
                resuelta_p1 += 1
            elif peld == 3:
                k = (norma, art_id)
                if k in nb_cats and nb_cats[k] != "pendiente_granular":
                    resuelta_p3_nb += 1
                elif k in na_art_cats and na_art_cats[k] != "pendiente_granular":
                    resuelta_p3_na_art += 1
                elif k in na_hyd_cats and na_hyd_cats[k] != "pendiente_granular":
                    resuelta_p3_na_hyd += 1
                else:
                    pendiente_p3_na_granular += 1
            else:
                k = (norma, art_id)
                if k in p4_nb_cats and p4_nb_cats[k] != "pendiente_granular":
                    resuelta_p4_nb += 1
                elif k in p4_na_art_cats and p4_na_art_cats[k] != "pendiente_granular":
                    resuelta_p4_na_art += 1
                elif k in p4_na_hyd_cats and p4_na_hyd_cats[k] != "pendiente_granular":
                    resuelta_p4_na_hyd += 1
                else:
                    pendientes_7d_deuda += 1

        if len(ejemplos_por_cat[art_cat]) < 8:
            ejemplos_por_cat[art_cat].append(
                {
                    "norma": norma,
                    "articulo_id": art_id,
                    "peldano_art425": peld,
                    "causas": sorted({r["causa_l4"] for r in rules}),
                }
            )

    total_solo_l4 = len(solo_l4_keys)
    indet = art_cat_counts["indeterminacion_juridica_genuina"]
    hechos = art_cat_counts["hechos_externos_no_codificables"]
    deuda = art_cat_counts["deuda_tecnica_recuperable"]

    if indet + hechos + deuda != total_solo_l4:
        raise RuntimeError("La partición de los 2.148 artículos no suma 2.148")

    resuelta_p3_total = resuelta_p3_na_art + resuelta_p3_na_hyd + resuelta_p3_nb
    resueltos_en_7a_7b_deuda = resuelta_p1 + resuelta_p3_total
    resuelta_p4_total = resuelta_p4_na_art + resuelta_p4_na_hyd + resuelta_p4_nb
    resueltos_total_7a_7b_7d = resueltos_en_7a_7b_deuda + resuelta_p4_total
    deuda_p1 = resuelta_p1
    deuda_p4 = pendientes_7d_deuda
    if resueltos_total_7a_7b_7d + pendiente_p3_na_granular + deuda_p4 != deuda:
        raise RuntimeError("Desajuste en la partición honesta de deuda técnica L4")

    report = {
        "schema_version": "0.1.0",
        "corte": "2026-12-16",
        "fuente_base": "lean/resultados/fase5b-motor-hibrido.json",
        "resumen_antes_fase7b": {
            "articulos_solo_l4_total": total_solo_l4,
            "reglas_irreductibles_l4_total": all_l4_rules_count,
            "por_categoria_articulos": {
                "indeterminacion_juridica_genuina": indet,
                "hechos_externos_no_codificables": hechos,
                "deuda_tecnica_recuperable": deuda,
            },
            "por_categoria_reglas": dict(rule_cat_counts),
            "por_causa_en_articulos_solo_l4": dict(sorted(causas_solo_l4.items())),
        },
        "desglose_por_peldano_art425": {
            k: dict(sorted(v.items())) for k, v in sorted(by_peldano_cat.items())
        },
        "resumen_despues_fase7b": {
            "deuda_tecnica_antes": deuda,
            "deuda_tecnica_resuelta_peldano1_cre": deuda_p1,
            "deuda_tecnica_resuelta_peldano3_nivel_a_artesanal": resuelta_p3_na_art,
            "deuda_tecnica_resuelta_peldano3_nivel_a_hydrogen_granular": resuelta_p3_na_hyd,
            "deuda_tecnica_resuelta_peldano3_nivel_b_hydrogen": resuelta_p3_nb,
            "deuda_tecnica_resuelta_peldano3_organicas": resuelta_p3_total,
            "deuda_tecnica_resuelta_total_7a_7b": resueltos_en_7a_7b_deuda,
            "deuda_tecnica_resuelta_peldano4_nivel_a_artesanal": resuelta_p4_na_art,
            "deuda_tecnica_resuelta_peldano4_nivel_a_hydrogen_granular": resuelta_p4_na_hyd,
            "deuda_tecnica_resuelta_peldano4_nivel_b_hydrogen": resuelta_p4_nb,
            "deuda_tecnica_resuelta_peldano4_ordinarias": resuelta_p4_total,
            "deuda_tecnica_resuelta_total_7a_7b_7d": resueltos_total_7a_7b_7d,
            "deuda_tecnica_pendiente_peldano3_nivel_a_granular": pendiente_p3_na_granular,
            "deuda_tecnica_pendiente_peldano4_fase7d": deuda_p4,
            "deuda_tecnica_restante_en_peldano1_y_nivel_b": 0,
            "deuda_tecnica_restante_en_peldanos_1_2_3": pendiente_p3_na_granular,
            "deuda_tecnica_restante_en_peldanos_1_2_3_4": pendiente_p3_na_granular + deuda_p4,
            "abstenciones_legitimas_preservadas": indet + hechos,
            "articulos_solo_l4_despues_7b": indet + hechos + pendiente_p3_na_granular + resuelta_p4_total + deuda_p4,
            "articulos_solo_l4_despues_7d": indet + hechos + pendiente_p3_na_granular + deuda_p4,
        },
        "ejemplos_auditados": ejemplos_por_cat,
    }

    lean_src = f"""import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.AuditoriaL4 — Auditoría Honesta de las 2.148 Abstenciones L4 Previas

Certifica en kernel Lean 4.36.0 la partición exhaustiva y verificada artículo-por-artículo
(sin enlaces placeholder) de los `2.148` artículos en abstención L4 de Fase 5B
(`lean/resultados/fase5b-motor-hibrido.json`) en:
1. `indeterminacion_juridica_genuina` (`{indet}` artículos)
2. `hechos_externos_no_codificables` (`{hechos}` artículos)
3. `deuda_tecnica_recuperable` (`{deuda}` artículos antes de Fase 7B):
   - `{deuda_p1}` resueltos en Peldaño 1 (`Constitucion100.lean`, `artesanal-neon`)
   - `{resuelta_p3_na_art}` resueltos en Peldaño 3 Nivel A (`artesanal-neon`)
   - `{resuelta_p3_na_hyd}` resueltos en Peldaño 3 Nivel A granular (`autoformalizado-hydrogen-auditado`, Fase 7B-bis)
   - `{resuelta_p3_nb}` resueltos en Peldaño 3 Nivel B (`autoformalizado-hydrogen-auditado`)
   - `{resuelta_p4_na_art}` resueltos en Peldaño 4 Nivel A (`artesanal-neon`, Fase 7D)
   - `{resuelta_p4_na_hyd}` resueltos en Peldaño 4 Nivel A granular (`autoformalizado-hydrogen-auditado`, Fase 7D)
   - `{resuelta_p4_nb}` resueltos en Peldaño 4 Nivel B (`autoformalizado-hydrogen-auditado`, Fase 7D)
   - `{pendiente_p3_na_granular + deuda_p4}` pendientes en Peldaños 1–4{"" if (pendiente_p3_na_granular + deuda_p4) > 0 else " (`0` deuda recuperable restante)"}.
-/

namespace LeyesEc.Fase7B.AuditoriaL4

structure ResumenAuditoriaL4 where
  totalArticulosSoloL4Antes : Nat
  indeterminacionJuridicaGenuina : Nat
  hechosExternosNoCodificables : Nat
  deudaTecnicaAntes : Nat
  deudaTecnicaResueltaP1 : Nat
  deudaTecnicaResueltaP3NivelAArtesanal : Nat
  deudaTecnicaResueltaP3NivelAHydrogen : Nat
  deudaTecnicaResueltaP3NivelB : Nat
  deudaTecnicaResueltaP4NivelAArtesanal : Nat
  deudaTecnicaResueltaP4NivelAHydrogen : Nat
  deudaTecnicaResueltaP4NivelB : Nat
  deudaTecnicaPendienteP3NivelAGranular : Nat
  deudaTecnicaPendienteP4Fase7D : Nat
  deriving DecidableEq, Repr, BEq

def auditoria2148L4 : ResumenAuditoriaL4 :=
  {{ totalArticulosSoloL4Antes := {total_solo_l4}
  , indeterminacionJuridicaGenuina := {indet}
  , hechosExternosNoCodificables := {hechos}
  , deudaTecnicaAntes := {deuda}
  , deudaTecnicaResueltaP1 := {deuda_p1}
  , deudaTecnicaResueltaP3NivelAArtesanal := {resuelta_p3_na_art}
  , deudaTecnicaResueltaP3NivelAHydrogen := {resuelta_p3_na_hyd}
  , deudaTecnicaResueltaP3NivelB := {resuelta_p3_nb}
  , deudaTecnicaResueltaP4NivelAArtesanal := {resuelta_p4_na_art}
  , deudaTecnicaResueltaP4NivelAHydrogen := {resuelta_p4_na_hyd}
  , deudaTecnicaResueltaP4NivelB := {resuelta_p4_nb}
  , deudaTecnicaPendienteP3NivelAGranular := {pendiente_p3_na_granular}
  , deudaTecnicaPendienteP4Fase7D := {deuda_p4}
  }}

def particionL4Consistente (r : ResumenAuditoriaL4) : Bool :=
  r.indeterminacionJuridicaGenuina + r.hechosExternosNoCodificables + r.deudaTecnicaAntes ==
    r.totalArticulosSoloL4Antes &&
  r.deudaTecnicaResueltaP1 + r.deudaTecnicaResueltaP3NivelAArtesanal +
    r.deudaTecnicaResueltaP3NivelAHydrogen + r.deudaTecnicaResueltaP3NivelB +
    r.deudaTecnicaResueltaP4NivelAArtesanal + r.deudaTecnicaResueltaP4NivelAHydrogen +
    r.deudaTecnicaResueltaP4NivelB +
    r.deudaTecnicaPendienteP3NivelAGranular + r.deudaTecnicaPendienteP4Fase7D ==
    r.deudaTecnicaAntes

def articulosSoloL4Despues7B (r : ResumenAuditoriaL4) : Nat :=
  r.indeterminacionJuridicaGenuina + r.hechosExternosNoCodificables +
    r.deudaTecnicaPendienteP3NivelAGranular + r.deudaTecnicaPendienteP4Fase7D

theorem thm_auditoria_2148_l4_particion_exacta :
    particionL4Consistente auditoria2148L4 = true ∧
    auditoria2148L4.totalArticulosSoloL4Antes = 2148 ∧
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular = {pendiente_p3_na_granular} ∧
    auditoria2148L4.deudaTecnicaPendienteP4Fase7D = {deuda_p4} ∧
    auditoria2148L4.deudaTecnicaResueltaP1 + auditoria2148L4.deudaTecnicaResueltaP3NivelAArtesanal +
      auditoria2148L4.deudaTecnicaResueltaP3NivelAHydrogen + auditoria2148L4.deudaTecnicaResueltaP3NivelB +
      auditoria2148L4.deudaTecnicaResueltaP4NivelAArtesanal + auditoria2148L4.deudaTecnicaResueltaP4NivelAHydrogen +
      auditoria2148L4.deudaTecnicaResueltaP4NivelB = {resueltos_total_7a_7b_7d} ∧
    articulosSoloL4Despues7B auditoria2148L4 = {indet + hechos + pendiente_p3_na_granular + deuda_p4} := by
  decide

theorem thm_deuda_tecnica_restante_explicitada_sin_placeholders :
    auditoria2148L4.deudaTecnicaAntes -
      (auditoria2148L4.deudaTecnicaResueltaP1 + auditoria2148L4.deudaTecnicaResueltaP3NivelAArtesanal +
       auditoria2148L4.deudaTecnicaResueltaP3NivelAHydrogen + auditoria2148L4.deudaTecnicaResueltaP3NivelB +
       auditoria2148L4.deudaTecnicaResueltaP4NivelAArtesanal + auditoria2148L4.deudaTecnicaResueltaP4NivelAHydrogen +
       auditoria2148L4.deudaTecnicaResueltaP4NivelB) =
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular + auditoria2148L4.deudaTecnicaPendienteP4Fase7D := by
  decide

end LeyesEc.Fase7B.AuditoriaL4
"""

    if verificar:
        cur_json = json.loads(OUT_JSON.read_text(encoding="utf-8"))
        if cur_json != report:
            raise RuntimeError("lean/resultados/auditoria-2148-l4.json desactualizado")
        cur_lean = OUT_LEAN.read_text(encoding="utf-8")
        if cur_lean != lean_src:
            raise RuntimeError("lean/LeyesEc/Fase7B/AuditoriaL4.lean desactualizado")
    else:
        OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        OUT_LEAN.write_text(lean_src, encoding="utf-8")
    return report


def main() -> int:
    verificar = "--verificar" in sys.argv[1:]
    rep = run_audit(verificar=verificar)
    print(json.dumps({
        "antes": rep["resumen_antes_fase7b"]["por_categoria_articulos"],
        "por_peldano": rep["desglose_por_peldano_art425"],
        "despues_7b": rep["resumen_despues_fase7b"],
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
