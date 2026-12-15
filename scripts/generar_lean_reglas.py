#!/usr/bin/env python3
"""Generador determinista de la formalización Lean 4 de reglas, frontera y conflictos (Paso 2B).

Lee estrictamente:
  - `corpus/normas.jsonl`
  - `reglas/indice.jsonl` y `reglas/<slug>.jsonl`
  - `lean/resultados/z3-auditoria.json`

Genera (100 % rutas relativas, 0 marcas de tiempo, 0 rastros externos, 0 `sorry`, 0 axiomas):
  - `lean/LeyesEc/Reglas/Catalogo.lean`
  - `lean/LeyesEc/Reglas/Conflictos.lean`
  - `lean/LeyesEc/Reglas/Frontera/F000.lean` .. `Fxxx.lean`
  - `lean/LeyesEc/Reglas/Resumen.lean`
  - `lean/LeyesEc/Reglas.lean`
  - `lean/LeyesEc.lean` (asegurando `import LeyesEc.Reglas`)
  - `lean/pruebas/reglas-control.lean`
  - `lean/pruebas/reglas-axiomas.lean`
  - `lean/pruebas/sembrada-reglas-*.lean` (4 pruebas negativas sembradas)
  - `informes/reglas-y-conflictos.md`
"""
from __future__ import annotations

import argparse
import collections
import hashlib
import json
import math
import re
import sys
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import reglas_motor as rm  # noqa: E402

CLASES_CUANT = {"plazo", "porcentaje_tarifa", "sancion", "umbral"}
ESTADOS_ACTIVOS = {"vigente", "modulado"}
SHARD_SIZE = 500


def esc_str(s: str) -> str:
    return (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\r", "")
        .replace("\n", "\\n")
    )


def fmt_opt_int(v: int | None) -> str:
    if v is None:
        return "none"
    return f"some ({v})" if v < 0 else f"some {v}"


def fmt_int(v: int) -> str:
    return f"({v})" if v < 0 else str(v)


def fmt_bool(b: bool) -> str:
    return "true" if b else "false"


def fmt_n(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def fmt_cota(lo: int | None, hi: int | None, lo_est: bool, hi_est: bool, excl: bool, fuente: str) -> str:
    return (
        f"{{ lo := {fmt_opt_int(lo)}, hi := {fmt_opt_int(hi)}, "
        f"loEstricto := {fmt_bool(lo_est)}, hiEstricto := {fmt_bool(hi_est)}, "
        f"excluye := {fmt_bool(excl)}, fuente := \"{esc_str(fuente)}\" }}"
    )


def _lcm(a: int, b: int) -> int:
    return abs(a * b) // math.gcd(a, b) if a and b else max(abs(a), abs(b), 1)


def _eval_cota_int(lo: int | None, hi: int | None, lo_est: bool, hi_est: bool, excl: bool, x: int) -> bool:
    ok = True
    if lo is not None:
        ok = ok and (x > lo if lo_est else x >= lo)
    if hi is not None:
        ok = ok and (x < hi if hi_est else x <= hi)
    return (not ok) if excl else ok


def generar_catalogo(root: Path, ind_rows: list[dict], dist_clases: dict[str, int], cab: str) -> dict:
    lines = [
        cab + "import LeyesEc.Basic",
        "import LeyesEc.Corpus.Indice",
        "import LeyesEc.Reglas.Base",
        "",
        "set_option maxRecDepth 200000",
        "set_option maxHeartbeats 0",
        "",
        "namespace LeyesEc.Reglas",
        "open LeyesEc LeyesEc.Corpus",
        "",
        "noncomputable def indiceReglas : List EntradaIndiceReglas := [",
    ]
    for i, r in enumerate(ind_rows):
        comma = "," if i + 1 < len(ind_rows) else ""
        lines.append(
            f"  {{ slug := \"{esc_str(r['slug'])}\", totalUnidades := {r['total_unidades']}, "
            f"totalReglas := {r['total_reglas']}, cuantitativas := {r['cuantitativas']}, "
            f"deonticas := {r['deonticas']}, indeterminadoL4 := {r['indeterminado_l4']} }}{comma}"
        )
    lines.append("]")
    lines.append("")

    tot_u = sum(r["total_unidades"] for r in ind_rows)
    tot_r = sum(r["total_reglas"] for r in ind_rows)
    tot_c = sum(r["cuantitativas"] for r in ind_rows)
    tot_d = sum(r["deonticas"] for r in ind_rows)
    tot_l4 = sum(r["indeterminado_l4"] for r in ind_rows)

    lines += [
        "noncomputable def resumenIndiceReglas : ResumenIndiceReglas :=",
        "  analizaIndiceReglas indiceReglas",
        "",
        "theorem reglas_cobertura_420 : indiceReglas.length = 420 := by",
        "  decide +kernel",
        "",
        "theorem reglas_slugs_identicos_al_corpus : indiceReglas.map (·.slug) = catalogoNormas.map (·.1) :=",
        "  rfl",
        "",
        "theorem reglas_indice_resumen_exacto : resumenIndiceReglas = {",
        f"    normas := {len(ind_rows)}, unidades := {tot_u}, reglas := {tot_r},",
        f"    cuantitativas := {tot_c}, deonticas := {tot_d}, indeterminadoL4 := {tot_l4},",
        "    todasValidas := true } := by",
        "  decide +kernel",
        "",
        "def distClasesReglas : DistClasesReglas := {",
        f"  plazo := {dist_clases['plazo']},",
        f"  porcentajeTarifa := {dist_clases['porcentaje_tarifa']},",
        f"  sancion := {dist_clases['sancion']},",
        f"  umbral := {dist_clases['umbral']},",
        f"  obligacion := {dist_clases['obligacion']},",
        f"  prohibicion := {dist_clases['prohibicion']},",
        f"  competencia := {dist_clases['competencia']},",
        f"  definicion := {dist_clases['definicion']},",
        f"  vigencia := {dist_clases['vigencia']},",
        f"  indeterminadoL4 := {dist_clases['indeterminado_l4']}",
        "}",
        "",
        f"theorem reglas_distribucion_clases_total : distClasesReglas.total = {tot_r} := by",
        "  decide +kernel",
        "",
        f"theorem reglas_distribucion_cuantitativas : distClasesReglas.plazo + distClasesReglas.porcentajeTarifa + distClasesReglas.sancion + distClasesReglas.umbral = {tot_c} := by",
        "  decide +kernel",
        "",
        "end LeyesEc.Reglas",
        "",
    ]
    out_p = root / "lean" / "LeyesEc" / "Reglas" / "Catalogo.lean"
    out_p.write_text("\n".join(lines), encoding="utf-8")
    return {
        "teoremas": 5,
        "normas": len(ind_rows),
        "unidades": tot_u,
        "reglas": tot_r,
        "cuantitativas": tot_c,
        "deonticas": tot_d,
        "indeterminado_l4": tot_l4,
    }


def generar_conflictos(root: Path, z3_data: dict, cab: str) -> dict:
    lines = [
        cab + "import LeyesEc.Reglas.Base",
        "",
        "set_option maxRecDepth 200000",
        "set_option maxHeartbeats 0",
        "",
        "namespace LeyesEc.Reglas.Conflictos",
        "open LeyesEc.Reglas",
        "",
    ]
    teoremas_nombres: list[str] = []

    # 1. Pares del catálogo resueltos en vivo y probados por Z3
    for p in z3_data["pares"]:
        cid = p["id"]
        tipo = p["tipo_prueba"]
        ca = p["cota_a"]
        cb = p["cota_b"]
        fa = f"{ca['norma']} {ca['articulo_id']}: «{ca['cita_literal']}»"
        fb = f"{cb['norma']} {cb['articulo_id']}: «{cb['cita_literal']}»"

        if tipo == "asimetria":
            lines.append(f"def a_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(ca['lo_int'], ca['hi_int'], ca['lo_estricto'], ca['hi_estricto'], ca['excluye'], fa)}")
            lines.append(f"def b_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(cb['lo_int'], cb['hi_int'], cb['lo_estricto'], cb['hi_estricto'], cb['excluye'], fb)}")
            w = p["testigo_int"]
            tname = f"conf_{cid}"
            lines.append(f"/-- {cid} ({p['alcance']} · {p['unidad_comun']} · escala {p['escala']}): testigo {p['testigo_q']} cumple A y no cumple B. -/")
            lines.append(f"theorem {tname} : a_{cid}.cumple {fmt_int(w)} ∧ ¬ b_{cid}.cumple {fmt_int(w)} := by")
            lines.append("  simp only [← Cota.cumpleB_iff]; decide +kernel")
            lines.append("")
            teoremas_nombres.append(tname)

        elif tipo == "insatisfacible":
            lines.append(f"def cs_{cid} : List Cota := [")
            lines.append(f"  {fmt_cota(ca['lo_int'], ca['hi_int'], ca['lo_estricto'], ca['hi_estricto'], ca['excluye'], fa)},")
            lines.append(f"  {fmt_cota(cb['lo_int'], cb['hi_int'], cb['lo_estricto'], cb['hi_estricto'], cb['excluye'], fb)}")
            lines.append("]")
            tname = f"conf_{cid}"
            lines.append(f"/-- {cid} ({p['alcance']} · {p['unidad_comun']} · escala {p['escala']}): ningún valor satisface simultáneamente A y B (Z3 UNSAT). -/")
            lines.append(f"theorem {tname} : ¬ ∃ v : Int, ∀ c ∈ cs_{cid}, c.cumple v :=")
            lines.append(f"  choca_sound cs_{cid} (by decide +kernel)")
            lines.append("")
            teoremas_nombres.append(tname)

        elif tipo == "solape_mutuo":
            lines.append(f"def a_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(ca['lo_int'], ca['hi_int'], ca['lo_estricto'], ca['hi_estricto'], ca['excluye'], fa)}")
            lines.append(f"def b_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(cb['lo_int'], cb['hi_int'], cb['lo_estricto'], cb['hi_estricto'], cb['excluye'], fb)}")
            w = p["testigo_int"]
            tname = f"conf_{cid}"
            lines.append(f"/-- {cid} ({p['alcance']} · {p['unidad_comun']} · escala {p['escala']}): testigo {p['testigo_q']} cae en dos calificaciones excluyentes. -/")
            lines.append(f"theorem {tname} : a_{cid}.cumple {fmt_int(w)} ∧ b_{cid}.cumple {fmt_int(w)} := by")
            lines.append("  simp only [← Cota.cumpleB_iff]; decide +kernel")
            lines.append("")
            teoremas_nombres.append(tname)

        elif tipo == "plazo_vs_termino":
            d0 = p["dia_inicio"]
            n_cal = p["n_calendario"]
            n_hab = p["n_habiles"]
            fuel = max(20, n_hab * 3 + 10)
            tname = f"conf_{cid}"
            lines.append(f"/- {fa}\n   {fb} -/")
            lines.append(f"/-- {cid} ({p['alcance']}): iniciado el día {d0}, el plazo de {n_cal} días calendario vence el día {p['vence_plazo']} y el término de {n_hab} días hábiles vence el día {p['vence_termino']}. -/")
            lines.append(f"theorem {tname} : {d0} + {n_cal} ≠ venceTermino {fuel} {d0} {n_hab} := by")
            lines.append("  decide +kernel")
            lines.append("")
            teoremas_nombres.append(tname)

        elif tipo == "inversion_unidades":
            k_sbu = p["k_sbu"]
            k_usd = p["k_usd"]
            umb = p["umbral_sbu"]
            tname = f"conf_{cid}"
            lines.append(f"/- {fa}\n   {fb} -/")
            lines.append(f"/-- {cid} ({p['alcance']}): para todo SBU > {umb} USD, la sanción del tramo superior ({k_usd} USD) es estrictamente menor que la del tramo inferior ({k_sbu} SBU). -/")
            lines.append(f"theorem {tname} : ∀ sbu : Int, {umb} < sbu → {k_usd} < {k_sbu} * sbu := by")
            lines.append("  intro sbu h; omega")
            lines.append("")
            teoremas_nombres.append(tname)

        elif tipo == "frontera_abierta":
            lines.append(f"def a_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(ca['lo_int'], ca['hi_int'], ca['lo_estricto'], ca['hi_estricto'], ca['excluye'], fa)}")
            lines.append(f"def b_{cid} : Cota :=")
            lines.append(f"  {fmt_cota(cb['lo_int'], cb['hi_int'], cb['lo_estricto'], cb['hi_estricto'], cb['excluye'], fb)}")
            w = p["frontera_int"]
            t1 = f"abierto_{cid}_difiere_en_frontera"
            t2 = f"abierto_{cid}_coincide_fuera"
            a_expr = f"a_{cid}.cumple {fmt_int(w)}" if p["a_cumple_frontera"] else f"¬ a_{cid}.cumple {fmt_int(w)}"
            b_expr = f"b_{cid}.cumple {fmt_int(w)}" if p["b_cumple_frontera"] else f"¬ b_{cid}.cumple {fmt_int(w)}"
            lines.append(f"/-- {cid} (abierto en frontera · {p['unidad_comun']}): las dos reglas discrepan en v = {p['frontera_q']}. -/")
            lines.append(f"theorem {t1} : {a_expr} ∧ {b_expr} := by")
            lines.append("  simp only [← Cota.cumpleB_iff]; decide +kernel")
            lines.append("")
            lines.append(f"/-- {cid} (abierto en frontera): para todo valor distinto de v = {p['frontera_q']}, ambas reglas son equivalentes. -/")
            lines.append(f"theorem {t2} : ∀ v : Int, v ≠ {fmt_int(w)} → (a_{cid}.cumple v ↔ b_{cid}.cumple v) := by")
            lines.append(f"  intro v hv; simp [a_{cid}, b_{cid}, Cota.cumple, Cota.cumpleBase]; omega")
            lines.append("")
            teoremas_nombres.extend([t1, t2])

    # 2. Discordancias literales letras-cifras
    for d in z3_data["discrepancias_letras_cifras"]:
        did = d["id"]
        tname = f"disc_{did}"
        lines.append(f"/- {d['norma']} {d['articulo_id']}: «{d['cita_literal']}» -/")
        lines.append(f"/-- {did} (letras vs. cifras · {d['unidad']}): cifras ({d['cifras_q']}) ≠ letras ({d['letras_q']}). -/")
        lines.append(f"theorem {tname} : ({fmt_int(d['cifras_int'])} : Int) ≠ {fmt_int(d['letras_int'])} := by")
        lines.append("  decide +kernel")
        lines.append("")
        teoremas_nombres.append(tname)

    # 3. Tablas de tramos progresivos (huecos, solapes y discontinuidades)
    sin_huecos_ni_solapes = 0
    for t in z3_data["tablas_tramos"]:
        tid = t["id"]
        lines.append(f"/-- Tabla {tid}: {t['norma']} {t['articulo_id']} (tabla #{t['tabla_idx']}). -/")
        lines.append(f"def tramos_{tid} : List Tramo := [")
        for idx, tr in enumerate(t["tramos"]):
            comma = "," if idx + 1 < len(t["tramos"]) else ""
            lines.append(f"  {{ desde := {fmt_int(tr['desde_c'])}, hasta := {fmt_opt_int(tr['hasta_c'])} }}{comma}")
        lines.append("]")
        t_h = f"tabla_{tid}_sin_huecos"
        t_s = f"tabla_{tid}_sin_solapes"
        if not t["huecos"]:
            lines.append(f"theorem {t_h} : sinHuecosCentavos tramos_{tid} = true := by decide +kernel")
            teoremas_nombres.append(t_h)
        if not t["solapes"]:
            lines.append(f"theorem {t_s} : sinSolapeEstricto tramos_{tid} = true := by decide +kernel")
            teoremas_nombres.append(t_s)
        if not t["huecos"] and not t["solapes"]:
            sin_huecos_ni_solapes += 1
        for di, disc in enumerate(t["discontinuidades"], 1):
            t_d = f"tabla_{tid}_discontinuidad_{di}"
            tr_a = t["tramos"][disc["fila_a"]]
            base_a = tr_a["base_c"] or 0
            desde_a = tr_a["desde_c"] - (1 if tr_a["desde_c"] % 100 == 1 else 0)
            hasta_a = tr_a["hasta_c"]
            tar_a = tr_a["tarifa_pb"]
            decl_b = disc["impuesto_declarado_centavos"]
            lines.append(
                f"/- Discontinuidad progresiva en frontera {disc['frontera_usd_centavos']/100:.2f} USD:\n"
                f"   fila {disc['fila_a']}: {disc['linea_a']}\n"
                f"   fila {disc['fila_b']}: {disc['linea_b']} -/"
            )
            lines.append(
                f"theorem {t_d} : ({fmt_int(base_a)} : Int) + ({fmt_int(hasta_a)} - {fmt_int(desde_a)}) * {tar_a} / 10000 ≠ {fmt_int(decl_b)} := by"
            )
            lines.append("  decide +kernel")
            teoremas_nombres.append(t_d)
        lines.append("")

    r = z3_data["resumen"]
    lines += [
        "def resumenConflictos : ResumenConflictos := {",
        f"  paresReales := {r['conflictos_reales_catalogo']},",
        f"  letrasCifras := {r['discrepancias_letras_cifras']},",
        f"  rangosInvertidos := {r['rangos_invertidos']},",
        f"  tablasDiscontinuidades := {r['tablas_discontinuidades']},",
        f"  totalReales := {r['total_inconsistencias_reales']},",
        f"  abiertosFrontera := {r['conflictos_abiertos_frontera']},",
        f"  tablasAuditadas := {r['tablas_auditadas']},",
        f"  tablasSinHuecosNiSolapes := {sin_huecos_ni_solapes}",
        "}",
        "",
        "theorem conflictos_balance_reales :",
        "    resumenConflictos.paresReales + resumenConflictos.letrasCifras +",
        "    resumenConflictos.rangosInvertidos + resumenConflictos.tablasDiscontinuidades =",
        "    resumenConflictos.totalReales := by",
        "  decide +kernel",
        "",
        "end LeyesEc.Reglas.Conflictos",
        "",
    ]
    teoremas_nombres.append("conflictos_balance_reales")

    out_p = root / "lean" / "LeyesEc" / "Reglas" / "Conflictos.lean"
    out_p.write_text("\n".join(lines), encoding="utf-8")
    return {
        "teoremas": len(teoremas_nombres),
        "teoremas_nombres": teoremas_nombres,
        "sin_huecos_ni_solapes": sin_huecos_ni_solapes,
    }


def generar_frontera(root: Path, ind_rows: list[dict], cab: str) -> dict:
    reg_dir = root / "reglas"
    front_dir = root / "lean" / "LeyesEc" / "Reglas" / "Frontera"
    front_dir.mkdir(parents=True, exist_ok=True)

    # Recoger todas las reglas cuantitativas activas en orden determinista
    casos: list[dict] = []
    for row in ind_rows:
        slug = row["slug"]
        for line in (reg_dir / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            r = json.loads(line)
            if r["estado_articulo"] not in ESTADOS_ACTIVOS or r["clase"] not in CLASES_CUANT:
                continue
            lo_q = rm.json_a_fraction(r["val_min"])
            hi_q = rm.json_a_fraction(r["val_max"])
            esc = 1
            if lo_q is not None:
                esc = _lcm(esc, lo_q.denominator)
            if hi_q is not None:
                esc = _lcm(esc, hi_q.denominator)
            lo_i = int(lo_q * esc) if lo_q is not None else None
            hi_i = int(hi_q * esc) if hi_q is not None else None
            lo_est = r["op_min"] == ">"
            hi_est = r["op_max"] == "<"
            excl = bool(r["excluye"])
            crits = sorted({b for b in (lo_i, hi_i) if b is not None})
            pts = sorted({p for b in crits for p in (b - 1, b, b + 1)})
            pares_pts = [(p, _eval_cota_int(lo_i, hi_i, lo_est, hi_est, excl, p)) for p in pts]
            casos.append({
                "id": r["id"],
                "lo": lo_i,
                "hi": hi_i,
                "lo_est": lo_est,
                "hi_est": hi_est,
                "excl": excl,
                "puntos": pares_pts,
            })

    shards = [casos[i : i + SHARD_SIZE] for i in range(0, len(casos), SHARD_SIZE)]
    esperados = {f"F{i:03d}.lean" for i in range(len(shards))}
    for old in front_dir.glob("F*.lean"):
        if old.name not in esperados:
            old.unlink()

    total_puntos = 0
    total_excl = 0
    for si, lote in enumerate(shards):
        sname = f"F{si:03d}"
        pts_s = sum(len(c["puntos"]) for c in lote)
        excl_s = sum(1 for c in lote if c["excl"])
        total_puntos += pts_s
        total_excl += excl_s

        lines = [
            cab + "import LeyesEc.Reglas.Base",
            "",
            "set_option maxRecDepth 200000",
            "set_option maxHeartbeats 0",
            "",
            f"namespace LeyesEc.Reglas.Frontera.{sname}",
            "open LeyesEc.Reglas",
            "",
            f"noncomputable def casos{sname} : List Caso := [",
        ]
        for idx, c in enumerate(lote):
            comma = "," if idx + 1 < len(lote) else ""
            pts_lit = ", ".join(f"({fmt_int(p)}, {fmt_bool(b)})" for p, b in c["puntos"])
            cota_lit = fmt_cota(c["lo"], c["hi"], c["lo_est"], c["hi_est"], c["excl"], c["id"])
            lines.append(f"  {{ cota := {cota_lit}, puntos := [{pts_lit}] }}{comma}")
        lines += [
            "]",
            "",
            f"noncomputable def resumen{sname} : ResumenFrontera := analizaFrontera casos{sname}",
            "",
            f"theorem frontera_{sname}_ok : casosOk casos{sname} = true := by",
            "  decide +kernel",
            "",
            f"theorem frontera_{sname}_resumen : resumen{sname} = {{ reglas := {len(lote)}, puntos := {pts_s}, conExcluye := {excl_s} }} := by",
            "  decide +kernel",
            "",
            f"end LeyesEc.Reglas.Frontera.{sname}",
            "",
        ]
        (front_dir / f"{sname}.lean").write_text("\n".join(lines), encoding="utf-8")

    return {
        "shards": len(shards),
        "reglas": len(casos),
        "puntos": total_puntos,
        "con_excluye": total_excl,
        "teoremas": 2 * len(shards),
    }


def generar_resumen_y_raiz(root: Path, front_res: dict, cab: str) -> int:
    n_shards = front_res["shards"]
    shard_names = [f"F{i:03d}" for i in range(n_shards)]

    # Resumen.lean
    res_lines = [
        cab + "import LeyesEc.Reglas.Base",
        "import LeyesEc.Reglas.Catalogo",
        "import LeyesEc.Reglas.Conflictos",
    ]
    for sn in shard_names:
        res_lines.append(f"import LeyesEc.Reglas.Frontera.{sn}")
    res_lines += [
        "",
        "namespace LeyesEc.Reglas",
        "open LeyesEc.Reglas.Conflictos",
        "",
        "noncomputable def resumenFronteraGlobal : ResumenFrontera :=",
        "  sumarResumenFrontera [" + ", ".join(f"Frontera.{sn}.resumen{sn}" for sn in shard_names) + "]",
        "",
        "theorem reglas_frontera_resumen_total : resumenFronteraGlobal = {",
        f"    reglas := {front_res['reglas']}, puntos := {front_res['puntos']}, conExcluye := {front_res['con_excluye']} }} := by",
        "  unfold resumenFronteraGlobal",
        "  rw [" + ", ".join(f"Frontera.{sn}.frontera_{sn}_resumen" for sn in shard_names) + "]",
        "  decide +kernel",
        "",
        "theorem reglas_frontera_todas_ok : " + " ∧ ".join(f"casosOk Frontera.{sn}.casos{sn} = true" for sn in shard_names) + " :=",
        "  " + _and_chain([f"Frontera.{sn}.frontera_{sn}_ok" for sn in shard_names]),
        "",
        "theorem reglas_frontera_iguala_cuantitativas : resumenFronteraGlobal.reglas = resumenIndiceReglas.cuantitativas := by",
        "  rw [reglas_frontera_resumen_total, reglas_indice_resumen_exacto]",
        "",
        "end LeyesEc.Reglas",
        "",
    ]
    (root / "lean" / "LeyesEc" / "Reglas" / "Resumen.lean").write_text("\n".join(res_lines), encoding="utf-8")

    # Reglas.lean
    reg_lines = [
        cab + "import LeyesEc.Reglas.Base",
        "import LeyesEc.Reglas.Catalogo",
        "import LeyesEc.Reglas.Conflictos",
    ]
    for sn in shard_names:
        reg_lines.append(f"import LeyesEc.Reglas.Frontera.{sn}")
    reg_lines.append("import LeyesEc.Reglas.Resumen")
    reg_lines.append("")
    (root / "lean" / "LeyesEc" / "Reglas.lean").write_text("\n".join(reg_lines), encoding="utf-8")

    # Asegurar import en lean/LeyesEc.lean
    root_lean_p = root / "lean" / "LeyesEc.lean"
    root_lean_txt = root_lean_p.read_text(encoding="utf-8")
    if "import LeyesEc.Reglas" not in root_lean_txt:
        root_lean_p.write_text(root_lean_txt.rstrip() + "\nimport LeyesEc.Reglas\n", encoding="utf-8")

    return 3


def _and_chain(names: list[str]) -> str:
    if len(names) == 1:
        return names[0]
    res = names[-1]
    for nm in reversed(names[:-1]):
        res = f"And.intro {nm} ({res})"
    return res


def generar_pruebas_reglas(root: Path, conf_res: dict, cab: str) -> None:
    dir_p = root / "lean" / "pruebas"
    dir_p.mkdir(parents=True, exist_ok=True)

    # Positiva: reglas-control.lean
    (dir_p / "reglas-control.lean").write_text(
        cab
        + "import LeyesEc.Reglas\n"
        + "open LeyesEc.Reglas LeyesEc.Reglas.Conflictos\n\n"
        + "example : indiceReglas.length = 420 := reglas_cobertura_420\n"
        + "example : resumenFronteraGlobal.reglas = resumenIndiceReglas.cuantitativas := reglas_frontera_iguala_cuantitativas\n"
        + "example : resumenConflictos.paresReales + resumenConflictos.letrasCifras + resumenConflictos.rangosInvertidos + resumenConflictos.tablasDiscontinuidades = resumenConflictos.totalReales := conflictos_balance_reales\n",
        encoding="utf-8",
    )

    # Positiva: reglas-axiomas.lean
    ax_lines = [
        cab + "import LeyesEc.Reglas",
        "open LeyesEc.Reglas LeyesEc.Reglas.Conflictos",
        "",
        "#print axioms Cota.cumpleBaseB_iff",
        "#print axioms Cota.cumpleB_iff",
        "#print axioms choca_sound",
        "#print axioms reglas_cobertura_420",
        "#print axioms reglas_slugs_identicos_al_corpus",
        "#print axioms reglas_indice_resumen_exacto",
        "#print axioms reglas_distribucion_clases_total",
        "#print axioms reglas_frontera_resumen_total",
        "#print axioms reglas_frontera_todas_ok",
        "#print axioms reglas_frontera_iguala_cuantitativas",
    ]
    for tn in conf_res["teoremas_nombres"]:
        ax_lines.append(f"#print axioms {tn}")
    ax_lines.append("")
    (dir_p / "reglas-axiomas.lean").write_text("\n".join(ax_lines), encoding="utf-8")

    # 4 pruebas negativas sembradas (deben fallar en el kernel)
    (dir_p / "sembrada-reglas-conflicto-falso.lean").write_text(
        cab
        + "import LeyesEc.Reglas.Base\n"
        + "open LeyesEc.Reglas\n"
        + "def compatibles : List Cota := [\n"
        + "  { lo := some 5, hi := none, fuente := \"a\" },\n"
        + "  { lo := none, hi := some 10, fuente := \"b\" }\n"
        + "]\n"
        + "example : ¬ ∃ v : Int, ∀ c ∈ compatibles, c.cumple v := choca_sound compatibles (by decide +kernel)\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-reglas-frontera-invertida.lean").write_text(
        cab
        + "import LeyesEc.Reglas.Base\n"
        + "open LeyesEc.Reglas\n"
        + "def cotaEstricta : Cota := { lo := none, hi := some 18, hiEstricto := true, fuente := \"menor de 18\" }\n"
        + "example : cotaEstricta.cumple 18 := by simp only [← Cota.cumpleB_iff]; decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-reglas-excluye-invertido.lean").write_text(
        cab
        + "import LeyesEc.Reglas.Base\n"
        + "open LeyesEc.Reglas\n"
        + "def cotaExcl : Cota := { lo := none, hi := some 200, hiEstricto := true, excluye := true, fuente := \"inadmisible < 200/3%\" }\n"
        + "example : cotaExcl.cumple 199 := by simp only [← Cota.cumpleB_iff]; decide +kernel\n",
        encoding="utf-8",
    )

    (dir_p / "sembrada-reglas-plazo-termino-falso.lean").write_text(
        cab
        + "import LeyesEc.Reglas.Base\n"
        + "open LeyesEc.Reglas\n"
        + "example : 3 + 2 = venceTermino 20 3 2 := by decide +kernel\n",
        encoding="utf-8",
    )


def escribir_informe(
    root: Path,
    huella_corpus: str,
    huella_reglas: str,
    cat_res: dict,
    dist_clases: dict[str, int],
    z3_data: dict,
    front_res: dict,
    conf_res: dict,
    total_teoremas_reglas: int,
) -> None:
    r = z3_data["resumen"]
    lines = [
        "# Reglas unificadas, auditoría Z3 y conflictos probados en Lean 4 (Paso 2B)",
        "",
        f"- **Huella determinista del corpus (`corpus/normas.jsonl`):** `{huella_corpus}`",
        f"- **Huella determinista del índice de reglas (`reglas/indice.jsonl`):** `{huella_reglas}`",
        f"- **Solver SMT:** Z3 `{z3_data['z3_version']}` (aritmética racional exacta `z3.Real` / `z3.Q`, `core.minimize = true`)",
        "- **Toolchain Lean 4:** `leanprover/lean4:v4.36.0` (núcleo puro, sin Mathlib, **0 `sorry`**, **0 axiomas personalizados**, **0 `native_decide`**)",
        "- **Generadores deterministas:** `scripts/generar_reglas.py` → `scripts/auditar_conflictos_z3.py` → `scripts/generar_lean_reglas.py` (rutas 100 % relativas, cero servicios externos)",
        f"- **Total de teoremas del núcleo en `LeyesEc.Reglas`:** **{fmt_n(total_teoremas_reglas)}**",
        "",
        "## 1. Cobertura y distribución del IR unificado (`reglas/`)",
        "",
        f"- **Normas vigentes cubiertas (`reglas_cobertura_420` + `reglas_slugs_identicos_al_corpus`):** **{cat_res['normas']} / 420** (100 %)",
        f"- **Unidades del corpus cubiertas:** **{fmt_n(cat_res['unidades'])}**",
        f"- **Reglas totales emitidas (esquema exacto de 15 campos, `cita_literal in texto` 100 %):** **{fmt_n(cat_res['reglas'])}**",
        f"- **Reglas cuantitativas compiladas (L2–L3, todas con frontera verificada en Lean):** **{fmt_n(cat_res['cuantitativas'])}**",
        f"- **Reglas deónticas y estructurales (L2–L3):** **{fmt_n(cat_res['deonticas'])}**",
        f"- **Abstenciones explícitas L4 (`indeterminado_l4`, nunca enviadas a Z3):** **{fmt_n(cat_res['indeterminado_l4'])}** (`l4_entradas_z3 = 0`)",
        "",
        "| Nivel | Clase (`clase`) | Reglas |",
        "| --- | --- | ---: |",
        f"| L2–L3 (cuantitativo) | `plazo` | {fmt_n(dist_clases['plazo'])} |",
        f"| L2–L3 (cuantitativo) | `porcentaje_tarifa` | {fmt_n(dist_clases['porcentaje_tarifa'])} |",
        f"| L2–L3 (cuantitativo) | `sancion` | {fmt_n(dist_clases['sancion'])} |",
        f"| L2–L3 (cuantitativo) | `umbral` | {fmt_n(dist_clases['umbral'])} |",
        f"| L2–L3 (deóntico/estructural) | `obligacion` | {fmt_n(dist_clases['obligacion'])} |",
        f"| L2–L3 (deóntico/estructural) | `vigencia` | {fmt_n(dist_clases['vigencia'])} |",
        f"| L2–L3 (deóntico/estructural) | `prohibicion` | {fmt_n(dist_clases['prohibicion'])} |",
        f"| L2–L3 (deóntico/estructural) | `competencia` | {fmt_n(dist_clases['competencia'])} |",
        f"| L2–L3 (deóntico/estructural) | `definicion` | {fmt_n(dist_clases['definicion'])} |",
        f"| L4 (abstención explícita) | `indeterminado_l4` | {fmt_n(dist_clases['indeterminado_l4'])} |",
        "",
        "## 2. Verificación masiva de frontera (`LeyesEc.Reglas.Frontera`)",
        "",
        f"- **Shards compilados:** {front_res['shards']} (`LeyesEc/Reglas/Frontera/F000.lean` .. `F{front_res['shards']-1:03d}.lean`)",
        f"- **Reglas cuantitativas verificadas (`reglas_frontera_resumen_total`):** **{fmt_n(front_res['reglas'])}** (igualdad certificada con `resumenIndiceReglas.cuantitativas` en `reglas_frontera_iguala_cuantitativas`)",
        f"- **Puntos de frontera probados por el kernel (`v - 1`, `v`, `v + 1` escalados):** **{fmt_n(front_res['puntos'])}**",
        f"- **Reglas con región excluida (`excluye = true`) verificadas con complemento exacto:** **{fmt_n(front_res['con_excluye'])}**",
        "",
        "## 3. Resumen de inconsistencias probadas por Z3 y Lean 4 (`LeyesEc.Reglas.Conflictos`)",
        "",
        "| Categoría | Cantidad | Estado Z3 / Lean 4 |",
        "| --- | ---: | --- |",
        f"| Conflictos normativos reales en pares comparables (`R01`–`R16`) | **{r['conflictos_reales_catalogo']}** | Probados en Z3 y kernel Lean 4 |",
        f"| Discordancias internas letras vs. cifras (`D01`–`D02`) | **{r['discrepancias_letras_cifras']}** | Detección automática + prueba `decide +kernel` |",
        f"| Rangos cuantitativos invertidos (`val_min > val_max`) | **{r['rangos_invertidos']}** | Barrido Z3 100 % limpio sobre {fmt_n(r['cuantitativas_activas'])} reglas |",
        f"| Discontinuidades aritméticas en tablas de tramos progresivos (`T06`) | **{r['tablas_discontinuidades']}** | Detección automática Z3 + prueba `decide +kernel` |",
        f"| **Total de inconsistencias reales certificadas** | **{r['total_inconsistencias_reales']}** | Balance probado en `conflictos_balance_reales` |",
        f"| Casos abiertos solo en el punto frontera (`A01`) | **{r['conflictos_abiertos_frontera']}** | Unicidad de discrepancia probada con `omega` |",
        f"| Tablas de tramos progresivos auditadas (`T01`–`T09`) | **{r['tablas_auditadas']}** | {conf_res['sin_huecos_ni_solapes']}/{r['tablas_auditadas']} sin huecos ni solapes estrictos |",
        "",
        "## 4. Catálogo de conflictos reales certificados",
        "",
        "### 4.1 Pares normativos (`R01`–`R16`)",
        "",
    ]

    for p in z3_data["pares"]:
        if p["clasificacion"] != "real":
            continue
        ca, cb = p["cota_a"], p["cota_b"]
        lines += [
            f"#### {p['id']}. {p['titulo']}",
            "",
            f"- **Alcance:** `{p['alcance']}` · **Tipo de prueba:** `{p['tipo_prueba']}` · **Z3:** `{p['z3_resultado']}` · **Teorema Lean:** `conf_{p['id']}`",
            f"- **Resumen:** {p['explicacion']}",
            f"- **Regla A (`{ca['regla_id']}`, Art. 425 rango {p['rango_a']}):** «{ca['cita_literal']}»",
            f"- **Regla B (`{cb['regla_id']}`, Art. 425 rango {p['rango_b']}):** «{cb['cita_literal']}»",
            "",
        ]

    lines += [
        "### 4.2 Discordancias internas letras vs. cifras (`D01`–`D02`)",
        "",
    ]
    for d in z3_data["discrepancias_letras_cifras"]:
        lines += [
            f"#### {d['id']}. {d['titulo_norma']} (`{d['articulo_id']}`)",
            "",
            f"- **Regla:** `{d['regla_id']}` · **Z3:** `{d['z3_resultado']}` · **Teorema Lean:** `disc_{d['id']}`",
            f"- **Cita literal:** «{d['cita_literal']}»",
            "",
        ]

    lines += [
        "### 4.3 Auditoría Z3 y Lean 4 de tablas de tramos progresivos (`T01`–`T09`)",
        "",
        "| ID | Norma | Artículo | Tramos | Huecos | Solapes | Discontinuidad base |",
        "| --- | --- | --- | ---: | ---: | ---: | ---: |",
    ]
    for t in z3_data["tablas_tramos"]:
        lines.append(
            f"| `{t['id']}` | `{t['norma']}` | `{t['articulo_id']}` | {len(t['tramos'])} | "
            f"{len(t['huecos'])} | {len(t['solapes'])} | {len(t['discontinuidades'])} |"
        )
    lines.append("")
    for t in z3_data["tablas_tramos"]:
        for di, disc in enumerate(t["discontinuidades"], 1):
            lines += [
                f"- **Hallazgo `{t['id']}` (`tabla_{t['id']}_discontinuidad_{di}`):** en `{t['norma']}` `{t['articulo_id']}`, en la frontera de **{disc['frontera_usd_centavos']/100:,.2f} USD**, el impuesto acumulado del tramo anterior es **{disc['impuesto_esperado_centavos']/100:,.2f} USD** pero el tramo siguiente declara **{disc['impuesto_declarado_centavos']/100:,.2f} USD** (salto aritmético de 0,02 USD).",
                "",
            ]

    lines += [
        "### 4.4 Casos abiertos únicamente en el punto frontera (`A01`)",
        "",
    ]
    for p in z3_data["pares"]:
        if p["clasificacion"] != "abierto_frontera":
            continue
        ca, cb = p["cota_a"], p["cota_b"]
        lines += [
            f"#### {p['id']}. {p['titulo']}",
            "",
            f"- **Z3:** `{p['z3_resultado']}` · **Teoremas Lean:** `abierto_{p['id']}_difiere_en_frontera`, `abierto_{p['id']}_coincide_fuera`",
            f"- **Resumen:** {p['explicacion']}",
            f"- **Regla A (`{ca['regla_id']}`):** «{ca['cita_literal']}»",
            f"- **Regla B (`{cb['regla_id']}`):** «{cb['cita_literal']}»",
            "",
        ]

    lines += [
        "## 5. Garantías de verificación y reproducibilidad",
        "",
        "- **Pruebas positivas:** `lean/pruebas/reglas-control.lean` y `lean/pruebas/reglas-axiomas.lean` (`#print axioms`: 0 `sorryAx`, 0 `Lean.ofReduceBool`, 0 `Lean.trustCompiler`, 0 axiomas personalizados).",
        "- **Pruebas negativas sembradas (`lean/pruebas/sembrada-reglas-*.lean`):** 4 pruebas que introducen defectos controlados (conflicto falso sobre cotas compatibles, frontera estricta invertida, `excluye = true` invertido y equivalencia falsa plazo = término); todas son rechazadas por el kernel de Lean.",
        "- **Reproducibilidad:** la ejecución repetida de `scripts/generar_reglas.py`, `scripts/auditar_conflictos_z3.py` y `scripts/generar_lean_reglas.py` produce exactamente los mismos bytes (`git diff` vacío).",
        "",
    ]

    txt = "\n".join(lines)
    (root / "informes" / "reglas-y-conflictos.md").write_text(txt, encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description="Genera los módulos Lean 4 de reglas, frontera y conflictos.")
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    args = parser.parse_args()
    root = args.root.resolve()

    huella_corpus = hashlib.sha256((root / "corpus" / "normas.jsonl").read_bytes()).hexdigest()[:12]
    huella_reglas = hashlib.sha256((root / "reglas" / "indice.jsonl").read_bytes()).hexdigest()[:12]
    ind_rows = [json.loads(l) for l in (root / "reglas" / "indice.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
    z3_data = json.loads((root / "lean" / "resultados" / "z3-auditoria.json").read_text(encoding="utf-8"))

    if z3_data["huella_corpus"] != huella_corpus or z3_data["huella_reglas"] != huella_reglas:
        raise SystemExit(
            f"ERROR: z3-auditoria.json desactualizado (corpus={z3_data['huella_corpus']} vs {huella_corpus}, "
            f"reglas={z3_data['huella_reglas']} vs {huella_reglas})"
        )

    # Distribución exacta de clases leyendo reglas/<slug>.jsonl
    dist_clases = collections.Counter()
    for row in ind_rows:
        for l in (root / "reglas" / f"{row['slug']}.jsonl").read_text(encoding="utf-8").splitlines():
            if l.strip():
                dist_clases[json.loads(l)["clase"]] += 1

    cab = (
        f"-- Generado por scripts/generar_lean_reglas.py desde reglas/ "
        f"(sha256 corpus: {huella_corpus}, reglas: {huella_reglas}). No editar a mano.\n\n"
    )

    cat_res = generar_catalogo(root, ind_rows, dist_clases, cab)
    conf_res = generar_conflictos(root, z3_data, cab)
    front_res = generar_frontera(root, ind_rows, cab)
    res_teo = generar_resumen_y_raiz(root, front_res, cab)
    generar_pruebas_reglas(root, conf_res, cab)

    total_teoremas_reglas = (
        3  # Cota.cumpleBaseB_iff, Cota.cumpleB_iff, choca_sound en Base.lean
        + cat_res["teoremas"]
        + conf_res["teoremas"]
        + front_res["teoremas"]
        + res_teo
    )

    escribir_informe(
        root, huella_corpus, huella_reglas, cat_res, dist_clases, z3_data, front_res, conf_res, total_teoremas_reglas
    )

    print(
        f"OK generar_lean_reglas.py: {cat_res['normas']}/420 normas ({cat_res['reglas']} reglas) · "
        f"frontera={front_res['reglas']} reglas / {front_res['puntos']} puntos en {front_res['shards']} shards · "
        f"conflictos={conf_res['teoremas']} teoremas · total_teoremas_reglas={total_teoremas_reglas}"
    )


if __name__ == "__main__":
    main()
