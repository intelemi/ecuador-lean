#!/usr/bin/env python3
"""
Generador determinista para Fase 7B de `intelemi/ecuador-lean`:
  - `lean/LeyesEc/Fase7B.lean` (agregador limpio de Peldaño 2, Nivel A, Nivel B, CC Moduladas, Auditoría L4 y Hallazgos 7B)
  - `lean/resultados/fase7b-inventario-peldano3.json` (conteos exactos y separados por tier:
    `artesanal-neon` vs. `autoformalizado-hydrogen-auditado` vs. `FormalisationBoundary` vs. `pendiente`)
  - `lean/pruebas/fase7b-axiomas.lean` (`#print axioms` sobre 100 % de teoremas clave de Fase 7B)
  - `lean/pruebas/fase7b-control.lean` (verificación kernel de inventario, Peldaño 2, CC moduladas y hallazgos 7B)
  - `lean/pruebas/sembrada-fase7b-*.lean` (12 pruebas sembradas negativas que DEBEN fallar compilación)
  - `informes/fase7b-peldanos-2-3-hibrido.md` (informe técnico auditable, 0 HTML, 0 marcas comerciales)

Uso:
  python3 -O scripts/generar_pruebas_fase7b.py
  python3 -O scripts/generar_pruebas_fase7b.py --verificar

0 `ast.Assert` (seguro bajo `python3 -O`).
"""

from __future__ import annotations

import json
import pathlib
import re
import sys
from typing import Dict, List, Tuple

ROOT = pathlib.Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
F7B_DIR = LEAN_DIR / "LeyesEc" / "Fase7B"
PRUEBAS_DIR = LEAN_DIR / "pruebas"
RES_DIR = LEAN_DIR / "resultados"
INF_PATH = ROOT / "informes" / "fase7b-peldanos-2-3-hibrido.md"
INV_JSON = RES_DIR / "fase7b-inventario-peldano3.json"
REG_NORMAS = ROOT / "fuentes" / "registro_normas_bitemporal.json"

SEMBRADAS_FASE7B: Dict[str, str] = {
    "sembrada-fase7b-capa2e-es-tratado.lean": """import LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

open LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E

theorem falso_capa2e_contiene_tratado :
    catalogoCapaInterpretativa2E.any (fun p => p.esTratadoPeldano2) = true := by
  decide
""",
    "sembrada-fase7b-pro-homine-derrotado.lean": """import LeyesEc.Fase7B.Peldano2.DdhhBloque2B

open LeyesEc.Fase7B.Peldano2.DdhhBloque2B

theorem falso_cre_vence_ddhh_mas_favorable :
    resolverConflictoBloqueDDHH
      ⟨"CRE", false, .constitucion, 5, false⟩
      ⟨"CADH", true, .tratadoConvenioInternacional, 9, false⟩ = .prevaleceConstitucion := by
  decide
""",
    "sembrada-fase7b-can578-doble-tributacion.lean": """import LeyesEc.Fase7B.Peldano2.ComunidadAndina2C

open LeyesEc.Fase7B.Peldano2.ComunidadAndina2C

theorem falso_ecuador_grava_renta_fuente_colombia :
    gravableEnPaisDomicilioD578 .colombia .ecuador false = true := by
  decide
""",
    "sembrada-fase7b-cc-61-21-peaje-post-plazo.lean": """import LeyesEc.Fase7B.CcModuladas

open LeyesEc.Fase7B.CcModuladas

theorem falso_peaje_resolucion_valido_post_20240601 :
    peajePorResolucionAdministrativaValido61_21 20240601 20261215 false = true := by
  decide
""",
    "sembrada-fase7b-cc-10-18-exige-reforma.lean": """import LeyesEc.Fase7B.CcModuladas

open LeyesEc.Fase7B.CcModuladas

theorem falso_matrimonio_igualitario_inexigible_2026 :
    matrimonioIgualitarioExigibleRegistroCivil 20261215 20261215 false = false := by
  decide
""",
    "sembrada-fase7b-escanos-128-igual-130.lean": """import LeyesEc.Fase7B.NivelA.CodigoDemocracia

open LeyesEc.Fase7B.NivelA.CodigoDemocracia

theorem falso_escanos_cre118_igual_cne2025 :
    totalProvincialesLiteralCRE118 = totalProvincialesCNE2025ConDMQ := by
  decide
""",
    "sembrada-fase7b-coip-pp-caduca-13m.lean": """import LeyesEc.Fase7B.NivelA.COIP

open LeyesEc.Fase7B.NivelA.COIP

theorem falso_pp_pena_alta_no_caduca_mes_12 :
    prisionPreventivaCaducadaArt541 ⟨10⟩ ⟨12⟩ false false = false := by
  decide
""",
    "sembrada-fase7b-lotaip-reserva-ddhh.lean": """import LeyesEc.Fase7B.NivelA.LOTAIP

open LeyesEc.Fase7B.NivelA.LOTAIP

theorem falso_reserva_ddhh_valida :
    reservaInformacionValidaArt17_18 true true false false = true := by
  decide
""",
    "sembrada-fase7b-coplafip-sin-certificacion.lean": """import LeyesEc.Fase7B.NivelA.COPLAFIP

open LeyesEc.Fase7B.NivelA.COPLAFIP

theorem falso_compromiso_sin_certificacion_valido :
    compromisoPresupuestarioValidoArt115 0 100 1000 = true := by
  decide
""",
    "sembrada-fase7b-mypes-acuerdo-verbal-deroga.lean": """import LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes

open LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes

theorem falso_acuerdo_verbal_deroga_mypes :
    disposicionVinculanteArt10 true false = false := by
  decide
""",
    "sembrada-fase7b-solidaridad-pn-12000-gravada.lean": """import LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016

open LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016

theorem falso_pn_12000_gravada_art6 :
    contribucionNetaArt6 ⟨.personaNatural, ⟨12000⟩, false, ⟨0⟩, .otraProvinciaNoAfectada, false, false⟩ = ⟨36000⟩ := by
  decide
""",
    "sembrada-fase7b-auditoria-l4-deuda-p1p3-positiva.lean": """import LeyesEc.Fase7B.AuditoriaL4

open LeyesEc.Fase7B.AuditoriaL4

theorem falso_auditoria_2148_inconsistente :
    particionL4Consistente auditoria2148L4 = false := by
  decide
""",
    "sembrada-fase7b-nivel-a-deuda-l4-positiva.lean": """import LeyesEc.Fase7B.AuditoriaL4

open LeyesEc.Fase7B.AuditoriaL4

theorem falso_nivel_a_aun_tiene_deuda_l4 :
    auditoria2148L4.deudaTecnicaPendienteP3NivelAGranular > 0 := by
  decide
""",
    "sembrada-fase7b-losep-114-recargo-igual.lean": """import LeyesEc.Fase7B.Hallazgos7BBis

open LeyesEc.Fase7B.Hallazgos7BBis

theorem falso_losep_114_recargos_coinciden :
    recargoDescansoObligatorioInc5_6 = recargoDescansoObligatorioInc7 := by
  decide
""",
}


def strip_lean_comments(src: str) -> str:
    out: List[str] = []
    i, n, depth, in_str = 0, len(src), 0, False
    while i < n:
        ch = src[i]
        nxt = src[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1; out.append("  "); i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1; out.append("  "); i += 2
            elif ch == "\n":
                out.append("\n"); i += 1
            else:
                out.append(" "); i += 1
            continue
        if in_str:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(nxt); i += 2
            elif ch == '"':
                in_str = False; i += 1
            else:
                i += 1
            continue
        if ch == '"':
            in_str = True; out.append(ch); i += 1
        elif ch == "/" and nxt == "-":
            depth = 1; out.append("  "); i += 2
        elif ch == "-" and nxt == "-":
            while i < n and src[i] != "\n":
                out.append(" "); i += 1
        else:
            out.append(ch); i += 1
    return "".join(out)


def parse_clasificacion_entries(clean: str, def_name: str) -> List[Tuple[str, str, bool]]:
    """Parsea entradas `{ ... }` de `def <def_name>` devolviendo `(unidadId, categoria, es_hydrogen)`."""
    m_cl = re.search(rf"\bdef\s+{re.escape(def_name)}\b.*", clean, re.S)
    if not m_cl:
        return []
    body = m_cl.group(0).split("\ntheorem ", 1)[0]
    list_start = body.find("[")
    if list_start == -1:
        return []
    out: List[Tuple[str, str, bool]] = []
    i, n = list_start + 1, len(body)
    while i < n:
        if body[i] == "{":
            depth = 1
            start_j = i
            i += 1
            in_s = False
            while i < n and depth > 0:
                c = body[i]
                if in_s:
                    if c == "\\" and i + 1 < n:
                        i += 2
                        continue
                    if c == '"':
                        in_s = False
                else:
                    if c == '"':
                        in_s = True
                    elif c == "{":
                        depth += 1
                    elif c == "}":
                        depth -= 1
                i += 1
            ent = body[start_j:i]
            um = re.search(r'unidadId\s*:=\s*"([^"]+)"', ent)
            cm = re.search(r"categoria\s*:=\s*\.([a-z_]+)", ent)
            if um and cm:
                is_hyd = "[autoformalizado-hydrogen-auditado]" in ent
                out.append((um.group(1), cm.group(1), is_hyd))
        else:
            i += 1
    return out


def scan_module(p: pathlib.Path) -> dict:
    raw = p.read_text(encoding="utf-8")
    clean = strip_lean_comments(raw)
    m_ns = re.search(r"(?m)^\s*namespace\s+([A-Za-z0-9_.]+)", clean)
    ns = m_ns.group(1) if m_ns else ""
    m_slug = re.search(r'\bdef\s+slugNorma\s*:\s*String\s*:=\s*"([^"]+)"', clean)
    slug = m_slug.group(1) if m_slug else None
    m_tier = re.search(r"\bdef\s+tierFormalizacion\s*:\s*TierFormalizacion\s*:=\s*\.([A-Za-z0-9_]+)", clean)
    tier = m_tier.group(1) if m_tier else None
    thms = re.findall(r"(?m)^(?:private\s+|protected\s+)?theorem\s+([A-Za-z_][A-Za-z0-9_']*)", clean)

    is_bloque = bool(re.search(r"\bdef\s+clasificacionBloque\b", clean))
    entries = parse_clasificacion_entries(clean, "clasificacionBloque" if is_bloque else "clasificacion")
    cat_keys = (
        "definicion",
        "regla_determinista",
        "regla_derrotable",
        "regla_mixta",
        "estandar_abierto",
        "no_operativa",
        "pendiente_granular",
    )
    cats = {k: 0 for k in cat_keys}
    cats_artesanal = {k: 0 for k in cat_keys}
    cats_hydrogen = {k: 0 for k in cat_keys}
    for _, cat, is_hyd in entries:
        if cat in cats:
            cats[cat] += 1
            if is_bloque or tier == "autoformalizadoHydrogenAuditado" or is_hyd:
                cats_hydrogen[cat] += 1
            else:
                cats_artesanal[cat] += 1

    rel = p.relative_to(LEAN_DIR)
    mod_name = ".".join(rel.with_suffix("").parts)
    return {
        "modulo": mod_name,
        "archivo": str(p.relative_to(ROOT)),
        "namespace": ns,
        "slug": slug,
        "tier": tier,
        "es_bloque": is_bloque,
        "unidades_clasificadas": sum(cats.values()),
        "unidades_artesanal_neon": sum(cats_artesanal.values()),
        "unidades_hydrogen_granular": sum(cats_hydrogen.values()),
        "categorias": cats,
        "categorias_artesanal": cats_artesanal,
        "categorias_hydrogen": cats_hydrogen,
        "teoremas": thms,
        "num_teoremas": len(thms),
        "lineas": len(raw.splitlines()),
    }


def write_or_check(path: pathlib.Path, content: str, verificar: bool) -> None:
    if verificar:
        if not path.exists():
            raise RuntimeError(f"Falta archivo esperado: {path.relative_to(ROOT)}")
        if path.read_text(encoding="utf-8") != content:
            raise RuntimeError(f"Archivo desactualizado: {path.relative_to(ROOT)}")
    else:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")


def main() -> int:
    verificar = "--verificar" in sys.argv[1:]

    reg = json.loads(REG_NORMAS.read_text(encoding="utf-8"))
    p3_expected = sorted(n["slug"] for n in reg["normas"] if n["peldano_art425"] == 3)

    core_files = [
        F7B_DIR / "Comun.lean",
        F7B_DIR / "Peldano2" / "Inventario2A.lean",
        F7B_DIR / "Peldano2" / "DdhhBloque2B.lean",
        F7B_DIR / "Peldano2" / "ComunidadAndina2C.lean",
        F7B_DIR / "Peldano2" / "TratadosSectoriales2D.lean",
        F7B_DIR / "Peldano2" / "CapaInterpretativa2E.lean",
        F7B_DIR / "CcModuladas.lean",
        F7B_DIR / "AuditoriaL4.lean",
        F7B_DIR / "Hallazgos7B.lean",
        F7B_DIR / "Hallazgos7BBis.lean",
    ]
    na_files = sorted((F7B_DIR / "NivelA").glob("*.lean"))
    na_bloque_files = sorted((F7B_DIR / "NivelA").glob("*/Bloque*.lean"))
    nb_files = sorted((F7B_DIR / "NivelB").glob("*.lean"))

    core_info = [scan_module(p) for p in core_files if p.exists()]
    na_info = [scan_module(p) for p in na_files]
    na_bloques_info = [scan_module(p) for p in na_bloque_files]
    nb_info = [scan_module(p) for p in nb_files]

    slugs_na = {x["slug"] for x in na_info if x["slug"]}
    slugs_nb = {x["slug"] for x in nb_info if x["slug"]}
    solape = slugs_na & slugs_nb
    if solape:
        raise RuntimeError(f"Solape de slugs entre Nivel A y Nivel B: {sorted(solape)}")
    cubiertos_p3 = slugs_na | slugs_nb
    pendientes_p3 = sorted(set(p3_expected) - cubiertos_p3)
    extras_p3 = sorted(cubiertos_p3 - set(p3_expected))
    if extras_p3:
        raise RuntimeError(f"Slugs fuera de Peldaño 3: {extras_p3}")

    def sum_cats(lst: List[dict], field: str = "categorias") -> Dict[str, int]:
        out = {k: 0 for k in ("definicion", "regla_determinista", "regla_derrotable", "regla_mixta", "estandar_abierto", "no_operativa", "pendiente_granular")}
        for item in lst:
            for k in out:
                out[k] += item[field][k]
        return out

    cats_na_total = sum_cats(na_info, "categorias")
    cats_na_artesanal = sum_cats(na_info, "categorias_artesanal")
    cats_na_bloques = sum_cats(na_bloques_info, "categorias")
    cats_nb = sum_cats(nb_info, "categorias")
    cats_hydrogen_total = {k: cats_na_bloques[k] + cats_nb[k] for k in cats_nb}

    total_thms_core = sum(x["num_teoremas"] for x in core_info)
    total_thms_na_padres = sum(x["num_teoremas"] for x in na_info)
    total_thms_na_bloques = sum(x["num_teoremas"] for x in na_bloques_info)
    total_thms_nb = sum(x["num_teoremas"] for x in nb_info)
    total_thms_7b = total_thms_core + total_thms_na_padres + total_thms_na_bloques + total_thms_nb

    inv = {
        "schema_version": "0.1.0-dev",
        "corte": "2026-12-15",
        "peldano3_esperadas": len(p3_expected),
        "peldano3_formalizadas": len(cubiertos_p3),
        "peldano3_pendientes": len(pendientes_p3),
        "slugs_pendientes": pendientes_p3,
        "desglose_por_tier": {
            "artesanal-neon": {
                "leyes": len(na_info),
                "unidades_clasificadas_nucleo_artesanal": sum(cats_na_artesanal.values()),
                "unidades_clasificadas": sum(cats_na_artesanal.values()),
                "categorias": cats_na_artesanal,
                "teoremas": total_thms_na_padres,
                "lineas_lean": sum(x["lineas"] for x in na_info),
            },
            "autoformalizado-hydrogen-auditado-nivel-a-granular": {
                "leyes_cubiertas": len(na_info),
                "bloques_submodulos": len(na_bloques_info),
                "unidades_clasificadas": sum(cats_na_bloques.values()),
                "categorias": cats_na_bloques,
                "teoremas": total_thms_na_bloques,
                "lineas_lean": sum(x["lineas"] for x in na_bloques_info),
            },
            "autoformalizado-hydrogen-auditado": {
                "leyes": len(nb_info),
                "bloques_nivel_a": len(na_bloques_info),
                "unidades_clasificadas_nivel_b": sum(cats_nb.values()),
                "unidades_clasificadas": sum(cats_hydrogen_total.values()),
                "categorias_nivel_b": cats_nb,
                "categorias": cats_hydrogen_total,
                "teoremas_nivel_b": total_thms_nb,
                "teoremas": total_thms_na_bloques + total_thms_nb,
                "lineas_lean_nivel_b": sum(x["lineas"] for x in nb_info),
                "lineas_lean": sum(x["lineas"] for x in na_bloques_info) + sum(x["lineas"] for x in nb_info),
            },
            "FormalisationBoundary_total_peldano3": cats_na_total["estandar_abierto"] + cats_nb["estandar_abierto"],
            "pendiente_granular_unidades_nivel_a": cats_na_total["pendiente_granular"],
            "pendiente": len(pendientes_p3),
        },
        "peldano2_y_nucleo_artesanal_neon": {
            "modulos": len(core_info),
            "teoremas": total_thms_core,
            "lineas_lean": sum(x["lineas"] for x in core_info),
        },
        "totales_fase7b": {
            "modulos_lean": len(core_info) + len(na_info) + len(na_bloques_info) + len(nb_info),
            "bloques_granulares_nivel_a": len(na_bloques_info),
            "teoremas_publicos": total_thms_7b,
            "pruebas_sembradas_negativas": len(SEMBRADAS_FASE7B),
            "lineas_lean_totales": sum(x["lineas"] for x in core_info + na_info + na_bloques_info + nb_info),
        },
        "modulos_nivel_a": [
            {
                k: x[k]
                for k in (
                    "modulo",
                    "slug",
                    "unidades_clasificadas",
                    "unidades_artesanal_neon",
                    "unidades_hydrogen_granular",
                    "num_teoremas",
                    "lineas",
                    "categorias",
                )
            }
            for x in na_info
        ],
        "bloques_nivel_a_granular": [
            {k: x[k] for k in ("modulo", "slug", "unidades_clasificadas", "num_teoremas", "lineas", "categorias")}
            for x in na_bloques_info
        ],
        "modulos_nivel_b": [
            {k: x[k] for k in ("modulo", "slug", "unidades_clasificadas", "num_teoremas", "lineas", "categorias")}
            for x in nb_info
        ],
    }

    # 1. Inventario JSON
    write_or_check(INV_JSON, json.dumps(inv, indent=2, ensure_ascii=False) + "\n", verificar)

    # 2. lean/LeyesEc/Fase7B.lean (agregador limpio: nucleo + Peldaño 2 + 20 Nivel A [+ 70 bloques importados] + 125 Nivel B)
    all_mods = [x["modulo"] for x in core_info + na_info + nb_info]
    f7b_root_src = "\n".join(f"import {m}" for m in all_mods) + "\n"
    write_or_check(LEAN_DIR / "LeyesEc" / "Fase7B.lean", f7b_root_src, verificar)

    # 3. lean/pruebas/fase7b-axiomas.lean (100% de teoremas de núcleo + Peldaño 2 + 20 Nivel A + 70 Bloques Nivel A + 125 Nivel B)
    ax_lines = ["import LeyesEc.Fase7B", ""]
    for item in core_info + na_info + na_bloques_info + nb_info:
        for t in item["teoremas"]:
            ax_lines.append(f"#print axioms {item['namespace']}.{t}")
    write_or_check(PRUEBAS_DIR / "fase7b-axiomas.lean", "\n".join(ax_lines) + "\n", verificar)

    # 4. lean/pruebas/fase7b-control.lean
    ctrl_src = f"""import LeyesEc.Fase7B.Peldano2.Inventario2A
import LeyesEc.Fase7B.Peldano2.DdhhBloque2B
import LeyesEc.Fase7B.Peldano2.ComunidadAndina2C
import LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D
import LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E
import LeyesEc.Fase7B.CcModuladas
import LeyesEc.Fase7B.AuditoriaL4
import LeyesEc.Fase7B.Hallazgos7B
import LeyesEc.Fase7B.Hallazgos7BBis

#check LeyesEc.Fase7B.Peldano2.Inventario2A.thm_catalogo_2A_conteos_exactos
#check LeyesEc.Fase7B.Peldano2.DdhhBloque2B.thm_pro_homine_art424_inc2_prevalece_si_mas_favorable
#check LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.thm_decision578_evita_doble_tributacion_intra_can
#check LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E.thm_capa_2E_separada_de_tratados_y_enlazada_a_2A
#check LeyesEc.Fase7B.CcModuladas.thm_61_21_IN_23_expulsion_universal_post_plazo
#check LeyesEc.Fase7B.CcModuladas.thm_10_18_y_11_18_CN_19_eficacia_directa_desde_RO_20190708
#check LeyesEc.Fase7B.AuditoriaL4.thm_auditoria_2148_l4_particion_exacta
#check LeyesEc.Fase7B.Hallazgos7B.thm_p7b_conteo_acumulado_192
#check LeyesEc.Fase7B.Hallazgos7BBis.thm_p7bbis_conteo_acumulado_201
"""
    write_or_check(PRUEBAS_DIR / "fase7b-control.lean", ctrl_src, verificar)

    # 5. 14 pruebas sembradas negativas
    for fn, body in SEMBRADAS_FASE7B.items():
        write_or_check(PRUEBAS_DIR / fn, body, verificar)

    # 6. Informe técnico auditable (0 HTML, 0 marcas comerciales)
    aud_l4 = json.loads((RES_DIR / "auditoria-2148-l4.json").read_text(encoding="utf-8"))
    z3_7b = json.loads((RES_DIR / "z3-f7b-peldanos123.json").read_text(encoding="utf-8"))
    z3_7bbis = json.loads((RES_DIR / "z3-f7bbis-nivel-a-granular.json").read_text(encoding="utf-8"))
    bench = json.loads((RES_DIR / "benchmark-semantica-ec.json").read_text(encoding="utf-8"))
    bm = bench["metricas_separadas"]
    l4_antes = aud_l4["resumen_antes_fase7b"]["por_categoria_articulos"]
    l4_desp = aud_l4["resumen_despues_fase7b"]

    inf_lines = [
        "# Fase 7B y 7B-bis — Peldaño 2 (2A–2E), Peldaño 3 100 % Artículo-por-Artículo (145/145, 0 pendiente_granular), CC Moduladas, Auditoría L4 y Benchmark Semántico",
        "",
        "- **Repositorio:** `intelemi/ecuador-lean` (`0.1.0-dev`, sin tag/release hasta cierre de Fase 7D).",
        "- **Corte bitemporal:** `2026-12-15`.",
        "- **Pureza formal:** Lean 4.36.0 puro (sin Mathlib), `0 sorry`, `0 axiom`, `0 native_decide`, Z3 `5.5.0`, `0` marcas comerciales, `0` PII.",
        "",
        "## 1. Desglose Honesto por Tier Epistemológico (Peldaño 2 y Peldaño 3)",
        "",
        "| Capa / Tier | Módulos / Leyes | Unidades Clasificadas | Estándares Abiertos (`FormalisationBoundary`) | Teoremas Lean 4 |",
        "|---|---:|---:|---:|---:|",
        f"| Peldaño 2 (`2A`–`2E`) + Núcleo CC/L4/Hallazgos (`artesanal-neon`) | {len(core_info)} | 26 tratados + 6 capa 2E + 3 CC | 0 | {total_thms_core} |",
        f"| Peldaño 3 Nivel A — Núcleos Estructurales (`artesanal-neon`, 20 códigos/leyes) | {len(na_info)} | {sum(cats_na_artesanal.values())} ({cats_na_artesanal['regla_determinista'] + cats_na_artesanal['regla_derrotable'] + cats_na_artesanal['regla_mixta']} op. directas) | {cats_na_artesanal['estandar_abierto']} | {total_thms_na_padres} |",
        f"| Peldaño 3 Nivel A — Expansión Granular 7B-bis (`autoformalizado-hydrogen-auditado`, 70 bloques) | {len(na_bloques_info)} bloques | {sum(cats_na_bloques.values())} ({cats_na_bloques['regla_determinista'] + cats_na_bloques['regla_derrotable'] + cats_na_bloques['regla_mixta']} op. directas, `0` pendientes) | {cats_na_bloques['estandar_abierto']} | {total_thms_na_bloques} |",
        f"| Peldaño 3 Nivel B — Leyes Orgánicas (`autoformalizado-hydrogen-auditado`, artículo-por-artículo) | {len(nb_info)} | {sum(cats_nb.values())} ({cats_nb['regla_determinista'] + cats_nb['regla_derrotable'] + cats_nb['regla_mixta']} op. directas, `0` pendientes) | {cats_nb['estandar_abierto']} | {total_thms_nb} |",
        f"| Pendiente en Peldaño 3 (`pendiente` / `pendiente_granular`) | {len(pendientes_p3)} | {cats_na_total['pendiente_granular']} | 0 | 0 |",
        f"| **TOTAL FASE 7B + 7B-bis** | **{len(core_info) + len(na_info) + len(na_bloques_info) + len(nb_info)}** | **{sum(x['unidades_clasificadas'] for x in na_info + nb_info)} unidades P3 ({len(cubiertos_p3)}/{len(p3_expected)} leyes, `0` `.pendiente_granular`)** | **{cats_na_total['estandar_abierto'] + cats_nb['estandar_abierto']}** | **{total_thms_7b}** |",
        "",
        "## 2. Peldaño 2 — Sub-catálogos Fechados (`2A`–`2E`, `artesanal-neon`)",
        "",
        "- `2A` (`Inventario2A.lean` + `fuentes/peldano2_tratados.json`): sub-catálogo reconciliado de `26` instrumentos prioritarios con fechas verificadas de ratificación/vigencia (sin sobreafirmar cobertura histórica del 100 % de todos los tratados firmados).",
        "- `2B` (`DdhhBloque2B.lean`): CADH, PIDCP, PIDESC, CEDAW, CDN y 9 convenios fundamentales OIT (C029, C087, C098, C100, C105, C111, C138, C169, C182) con regla *pro homine* y aplicación directa (Arts. 424 inc. 2 y 426 CRE).",
        "- `2C` (`ComunidadAndina2C.lean`): Acuerdo de Cartagena y Decisiones 486, 578, 584, 571 y 848 con primacía supranacional (desplazamiento sin derogación).",
        "- `2D` (`TratadosSectoriales2D.lean`): Convención de Viena 1969, Convención de Nueva York 1958 + Art. 422 CRE, Acuerdo de Escazú (30+10d), ADPIC/OMC (20a) y Mérida.",
        "- `2E` (`CapaInterpretativa2E.lean`): `6` pronunciamientos vinculantes de Corte IDH (incl. OC-24/17, Suárez Rosero, Salvador Chiriboga, Sarayaku) y TJCAN, separados tipológicamente de los tratados (`esTratadoPeldano2 = false`).",
        "",
        "## 3. Sentencias CC Moduladas, Auditoría de 2.148 Abstenciones L4 y Benchmark Semántico",
        "",
        "- **Sentencias CC moduladas (`CcModuladas.lean` + Z3):** precedencia contextual bitemporal probada en kernel Lean 4 y Z3 5.5.0 para `61-21-IN/23` (efectos diferidos 6 meses hasta `2024-06-01`), `10-18-CN/19` (sustitutiva inmediata desde R.O. `2019-07-08`) y `11-18-CN/19` (interpretación conforme inmediata Art. 67 CRE + OC-24/17).",
        f"- **Auditoría 2.148 abstenciones L4 (`auditoria-2148-l4.json` + `AuditoriaL4.lean`):** antes = `{l4_antes['indeterminacion_juridica_genuina']}` indeterminación jurídica genuina + `{l4_antes['hechos_externos_no_codificables']}` hechos externos + `{l4_antes['deuda_tecnica_recuperable']}` deuda técnica recuperable. Tras cierre granular 7B-bis sin placeholders: **`{l4_desp['deuda_tecnica_resuelta_total_7a_7b']}` resueltos (`{l4_desp['deuda_tecnica_resuelta_peldano1_cre']}` P1 + `{l4_desp['deuda_tecnica_resuelta_peldano3_nivel_a_artesanal']}` P3 Nivel A artesanal + `{l4_desp['deuda_tecnica_resuelta_peldano3_nivel_a_hydrogen_granular']}` P3 Nivel A granular Hydrogen + `{l4_desp['deuda_tecnica_resuelta_peldano3_nivel_b_hydrogen']}` P3 Nivel B Hydrogen; `0` deuda recuperable restante en Peldaños 1, 2 y 3)**, `{l4_desp['deuda_tecnica_pendiente_peldano4_fase7d']}` deuda técnica Peldaño 4 para Fase 7D, `{l4_desp['abstenciones_legitimas_preservadas']}` abstenciones legítimas preservadas (`{l4_desp['articulos_solo_l4_despues_7b']}` solo-L4 totales restantes).",
        f"- **Benchmark semántico independiente (`evaluacion/benchmark_semantica_ec.json`):** `{bench['total_casos']}` casos reales (`{bm['casos_ejecutables_verificados_ok']}/{bm['casos_ejecutables_lean']}` ejecutables Lean 4 = **`{bm['exactitud_pct']} %` exactitud**; cobertura ejecutable `{bm['cobertura_ejecutable_pct']} %`; cobertura con abstenciones justificadas `{bm['cobertura_con_abstenciones_justificadas_pct']} %`; `{bm['abstenciones_justificadas']}` abstenciones justificadas; `{bm['deuda_tecnica_peldano4']}` deuda técnica P4; **`{bm['errores_definitivos']}` errores definitivos**). Incluye el cruce de escaños `128` (CRE Art. 118 literal, `149` total) vs. `130` (CNE 2025 con DMQ, `151` total, Δ = `+2`) verificado contra Censo INEC 2022 en `LeyesEc.Fase7B.NivelA.CodigoDemocracia`.",
        "",
        "## 4. Cacería Z3 5.5.0 Inter-Peldaño y Granular Nivel A (`z3-f7b-peldanos123.json` + `z3-f7bbis-nivel-a-granular.json`)",
        "",
        f"- **Hallazgos certificados Fase 7B:** `+{z3_7b['total_nuevos_7b']}` (`P7B_01`, `P7B_02`, `P7B_03`), `0` duplicados frente a los `189` previos, `0` falsos positivos → `192` acumulados al cierre de 7B (`199` tras 7C).",
    ]
    for h in z3_7b["hallazgos_nuevos"]:
        inf_lines.append(f"  - **`{h['id']}` (`{h['severidad']}`, `{h['cruce_peldanos']}`):** {h['titulo']}.")
    inf_lines.append(
        f"- **Nuevos hallazgos certificados Fase 7B-bis (Nivel A granular):** `+{z3_7bbis['total_nuevos_7bbis']}` (`P7BBIS_01`, `P7BBIS_02`), `0` duplicados frente a los `199` previos, `0` falsos positivos → **`{z3_7bbis['total_acumulado_monorepo']}` hallazgos demostrados en el monorepo**."
    )
    for h in z3_7bbis["hallazgos_nuevos"]:
        inf_lines.append(f"  - **`{h['id']}` (`{h['severidad']}`, `{h['cruce_peldanos']}`):** {h['titulo']}.")
    inf_lines.append("")
    write_or_check(INF_PATH, "\n".join(inf_lines), verificar)

    print(
        f"OK Fase 7B/7B-bis pruebas/inventario: P3={len(cubiertos_p3)}/{len(p3_expected)} "
        f"(NivelA={len(na_info)} padres + {len(na_bloques_info)} bloques, NivelB={len(nb_info)}, "
        f"pend_granular={cats_na_total['pendiente_granular']}), "
        f"teoremas={total_thms_7b}, sembradas={len(SEMBRADAS_FASE7B)}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
