#!/usr/bin/env python3
"""Auditor determinista de conflictos normativos y tablas progresivas con Z3 (Paso 2B).

Lee exclusivamente:
  - `corpus/normas.jsonl` y `corpus/articulos/<slug>.jsonl`
  - `reglas/indice.jsonl` y `reglas/<slug>.jsonl`
  - `lean/datos/conflictos_catalogo.json`

Verifica con Z3 (aritmética racional exacta `z3.Real` / `z3.Q`, `core.minimize=True`):
  1. Cero reglas `indeterminado_l4`, `derogado` o `inconstitucional` entran al solver.
  2. Inconsistencias individuales (rangos invertidos) sobre el 100 % de reglas cuantitativas activas.
  3. Discordancias literales letras-cifras detectadas automáticamente en las 420 leyes.
  4. Tablas markdown de tramos progresivos (huecos en centavos, solapes estrictos y continuidad
     aritmética del impuesto a la fracción básica).
  5. Resolución en vivo (sin cifras hardcodeadas) y prueba Z3 de cada par del catálogo curado
     (`asimetria`, `insatisfacible`, `solape_mutuo`, `plazo_vs_termino`, `inversion_unidades`,
     `frontera_abierta`).

Salida determinista: `lean/resultados/z3-auditoria.json` (sin marcas de tiempo ni rutas absolutas).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import math
import re
import sys
from fractions import Fraction
from pathlib import Path

try:
    import z3
except ImportError as exc:
    raise SystemExit(
        "ERROR: z3-solver no está instalado en este intérprete Python. "
        "Ejecute con python3 o instale z3-solver."
    ) from exc

sys.path.insert(0, str(Path(__file__).resolve().parent))
import reglas_motor as rm  # noqa: E402

CLASES_CUANT = {"plazo", "porcentaje_tarifa", "sancion", "umbral"}
ESTADOS_ACTIVOS = {"vigente", "modulado"}


def _q(f: Fraction):
    return z3.Q(f.numerator, f.denominator)


def _lcm(a: int, b: int) -> int:
    return abs(a * b) // math.gcd(a, b) if a and b else max(abs(a), abs(b), 1)


def _escala_comun(fracs: list[Fraction | None]) -> int:
    esc = 1
    for f in fracs:
        if f is not None:
            esc = _lcm(esc, f.denominator)
    return esc


def _cota_regla(r: dict) -> dict:
    """Extrae la cota racional exacta de una regla de `reglas/<slug>.jsonl`."""
    lo = rm.json_a_fraction(r["val_min"])
    hi = rm.json_a_fraction(r["val_max"])
    lo_est = r["op_min"] == ">"
    hi_est = r["op_max"] == "<"
    excl = bool(r["excluye"])
    return {
        "lo": lo,
        "hi": hi,
        "lo_est": lo_est,
        "hi_est": hi_est,
        "excluye": excl,
        "unidad": r["unidad"],
    }


def _z3_predicado(v, c: dict):
    """Predicado Z3 de admisibilidad de una cota (incluyendo complemento si `excluye=True`)."""
    conj = []
    if c["lo"] is not None:
        q = _q(c["lo"])
        conj.append(v > q if c["lo_est"] else v >= q)
    if c["hi"] is not None:
        q = _q(c["hi"])
        conj.append(v < q if c["hi_est"] else v <= q)
    base = z3.And(*conj) if conj else z3.BoolVal(True)
    return z3.Not(base) if c["excluye"] else base


def _eval_cota(c: dict, x: Fraction) -> bool:
    ok = True
    if c["lo"] is not None:
        ok = ok and (x > c["lo"] if c["lo_est"] else x >= c["lo"])
    if c["hi"] is not None:
        ok = ok and (x < c["hi"] if c["hi_est"] else x <= c["hi"])
    return (not ok) if c["excluye"] else ok


def _frac_de_modelo_z3(val) -> Fraction:
    if z3.is_rational_value(val):
        return Fraction(val.numerator_as_long(), val.denominator_as_long())
    if z3.is_int_value(val):
        return Fraction(val.as_long(), 1)
    s = val.as_decimal(12).rstrip("?")
    return Fraction(s)


def _elegir_testigo_limpio(ca: dict, cb: dict, pred_py, fallback: Fraction) -> Fraction:
    """Busca un testigo racional estrictamente interior y limpio entre los puntos críticos."""
    pts = set()
    for c in (ca, cb):
        for b in (c["lo"], c["hi"]):
            if b is not None:
                pts.add(b)
    orden = sorted(pts)
    candidatos: list[Fraction] = []
    # Puntos medios y enteros estrictamente entre puntos críticos consecutivos
    for i in range(len(orden) - 1):
        a, b = orden[i], orden[i + 1]
        mid = (a + b) / 2
        candidatos.append(mid)
        lo_i, hi_i = math.floor(a) + 1, math.ceil(b) - 1
        if lo_i <= hi_i:
            # Entero más cercano al punto medio
            c_mid = round(float(mid))
            for k in (c_mid, lo_i, hi_i):
                if a < k < b:
                    candidatos.append(Fraction(k))
    # También enteros cercanos fuera de extremos por si la región es no acotada
    for p in orden:
        fl = math.floor(p)
        for k in (fl - 1, fl, fl + 1, fl + 2):
            candidatos.append(Fraction(k))
    validos = [x for x in set(candidatos) if pred_py(x)]
    if validos:
        # Preferir: estrictamente interior (no en frontera), entre min/max de pts,
        # denominador pequeño (entero > mitad > ...), y en intervalos > mínimo de pts
        p_min, p_max = (orden[0], orden[-1]) if orden else (Fraction(0), Fraction(0))
        validos.sort(key=lambda x: (
            x in pts,
            not (p_min < x < p_max),
            x.denominator,
            abs(x - (p_min + p_max) / 2),
        ))
        return validos[0]
    return fallback


def _vence_termino(d: int, n: int) -> int:
    """Calendario determinista: día 0 = lunes, hábiles d % 7 < 5."""
    cur = d
    rem = n
    while rem > 0:
        cur += 1
        if cur % 7 < 5:
            rem -= 1
    return cur


def _serializar_cota_entera(c: dict, escala: int, r: dict) -> dict:
    return {
        "regla_id": r["id"],
        "norma": r["norma"],
        "articulo_id": r["articulo_id"],
        "estado_articulo": r["estado_articulo"],
        "unidad": r["unidad"],
        "op_min": r["op_min"],
        "val_min": r["val_min"],
        "op_max": r["op_max"],
        "val_max": r["val_max"],
        "excluye": bool(c["excluye"]),
        "lo_int": int(c["lo"] * escala) if c["lo"] is not None else None,
        "hi_int": int(c["hi"] * escala) if c["hi"] is not None else None,
        "lo_estricto": bool(c["lo_est"]),
        "hi_estricto": bool(c["hi_est"]),
        "cita_literal": r["cita_literal"],
    }


def _resolver_selector(reglas_por_norma: dict[str, list[dict]], sel: dict, cid: str, lado: str) -> dict:
    norma = sel["norma"]
    uid = sel["articulo_id"]
    if norma not in reglas_por_norma:
        raise SystemExit(f"ERROR catálogo {cid}.{lado}: norma inexistente en reglas/: {norma}")
    cands = [r for r in reglas_por_norma[norma] if r["articulo_id"] == uid]
    if "clase" in sel:
        cands = [r for r in cands if r["clase"] == sel["clase"]]
    if "unidad" in sel:
        cands = [r for r in cands if r["unidad"] == sel["unidad"]]
    if "excluye" in sel:
        cands = [r for r in cands if bool(r["excluye"]) == bool(sel["excluye"])]
    if "op_min" in sel:
        cands = [r for r in cands if r["op_min"] == sel["op_min"]]
    if "op_max" in sel:
        cands = [r for r in cands if r["op_max"] == sel["op_max"]]
    if "val_min" in sel:
        cands = [r for r in cands if r["val_min"] == sel["val_min"]]
    if "val_max" in sel:
        cands = [r for r in cands if r["val_max"] == sel["val_max"]]
    if "contiene" in sel:
        sub = sel["contiene"]
        cands = [r for r in cands if sub in r["cita_literal"]]
    if len(cands) != 1:
        raise SystemExit(
            f"ERROR catálogo {cid}.{lado} ({norma} {uid}): selector devolvió {len(cands)} reglas (esperada 1)"
        )
    r = cands[0]
    if r["estado_articulo"] not in ESTADOS_ACTIVOS:
        raise SystemExit(f"ERROR catálogo {cid}.{lado}: estado no activo ({r['estado_articulo']})")
    if r["clase"] == "indeterminado_l4":
        raise SystemExit(f"ERROR catálogo {cid}.{lado}: regla indeterminado_l4 no puede entrar a Z3")
    return r


def auditar_par_z3(entry: dict, reglas_por_norma: dict[str, list[dict]], normas_meta: dict[str, dict]) -> dict:
    cid = entry["id"]
    tipo = entry["tipo_prueba"]
    ra = _resolver_selector(reglas_por_norma, entry["regla_a"], cid, "regla_a")
    rb = _resolver_selector(reglas_por_norma, entry["regla_b"], cid, "regla_b")
    ca = _cota_regla(ra)
    cb = _cota_regla(rb)

    base_out = {
        "id": cid,
        "clasificacion": entry["clasificacion"],
        "alcance": entry["alcance"],
        "tipo_prueba": tipo,
        "ambito": entry["ambito"],
        "titulo": entry["titulo"],
        "explicacion": entry["explicacion"],
        "rango_a": normas_meta[ra["norma"]]["jerarquia_art425"],
        "rango_b": normas_meta[rb["norma"]]["jerarquia_art425"],
        "titulo_norma_a": normas_meta[ra["norma"]]["titulo"],
        "titulo_norma_b": normas_meta[rb["norma"]]["titulo"],
    }

    if tipo == "asimetria":
        if ca["unidad"] != cb["unidad"]:
            raise RuntimeError(f"{cid}: unidades distintas {ca['unidad']} vs {cb['unidad']}")
        v = z3.Real("v")
        s = z3.Solver()
        s.add(_z3_predicado(v, ca))
        s.add(z3.Not(_z3_predicado(v, cb)))
        if s.check() != z3.sat:
            raise SystemExit(f"ERROR Z3 {cid}: no se halló testigo de asimetría A ∧ ¬B")
        w_raw = _frac_de_modelo_z3(s.model().eval(v, model_completion=True))
        w = _elegir_testigo_limpio(ca, cb, lambda x: _eval_cota(ca, x) and not _eval_cota(cb, x), w_raw)
        # Re-verificar testigo elegido con Z3
        sv = z3.Solver()
        sv.add(v == _q(w), _z3_predicado(v, ca), z3.Not(_z3_predicado(v, cb)))
        if sv.check() != z3.sat:
            raise RuntimeError(f"{cid}: testigo limpio falló verificación Z3")
        esc = _escala_comun([ca["lo"], ca["hi"], cb["lo"], cb["hi"], w])
        return {
            **base_out,
            "unidad_comun": ca["unidad"],
            "escala": esc,
            "testigo_q": str(w),
            "testigo_int": int(w * esc),
            "cota_a": _serializar_cota_entera(ca, esc, ra),
            "cota_b": _serializar_cota_entera(cb, esc, rb),
            "z3_resultado": "SAT(A ∧ ¬B)",
        }

    if tipo == "insatisfacible":
        if ca["unidad"] != cb["unidad"]:
            raise RuntimeError(f"{cid}: unidades distintas {ca['unidad']} vs {cb['unidad']}")
        v = z3.Real("v")
        s = z3.Solver()
        s.set("core.minimize", True)
        s.assert_and_track(_z3_predicado(v, ca), "A")
        s.assert_and_track(_z3_predicado(v, cb), "B")
        if s.check() != z3.unsat:
            raise SystemExit(f"ERROR Z3 {cid}: esperaba UNSAT pero obtuvo {s.check()}")
        core = sorted(str(x) for x in s.unsat_core())
        if core != ["A", "B"]:
            raise RuntimeError(f"{cid}: núcleo UNSAT inesperado {core}")
        esc = _escala_comun([ca["lo"], ca["hi"], cb["lo"], cb["hi"]])
        return {
            **base_out,
            "unidad_comun": ca["unidad"],
            "escala": esc,
            "unsat_core": core,
            "cota_a": _serializar_cota_entera(ca, esc, ra),
            "cota_b": _serializar_cota_entera(cb, esc, rb),
            "z3_resultado": "UNSAT(A ∧ B)",
        }

    if tipo == "solape_mutuo":
        if ca["unidad"] != cb["unidad"]:
            raise RuntimeError(f"{cid}: unidades distintas {ca['unidad']} vs {cb['unidad']}")
        v = z3.Real("v")
        s = z3.Solver()
        s.add(_z3_predicado(v, ca))
        s.add(_z3_predicado(v, cb))
        if s.check() != z3.sat:
            raise SystemExit(f"ERROR Z3 {cid}: no se halló testigo de solapamiento A ∧ B")
        w_raw = _frac_de_modelo_z3(s.model().eval(v, model_completion=True))
        w = _elegir_testigo_limpio(ca, cb, lambda x: _eval_cota(ca, x) and _eval_cota(cb, x), w_raw)
        sv = z3.Solver()
        sv.add(v == _q(w), _z3_predicado(v, ca), _z3_predicado(v, cb))
        if sv.check() != z3.sat:
            raise RuntimeError(f"{cid}: testigo limpio falló verificación Z3")
        esc = _escala_comun([ca["lo"], ca["hi"], cb["lo"], cb["hi"], w])
        return {
            **base_out,
            "unidad_comun": ca["unidad"],
            "escala": esc,
            "testigo_q": str(w),
            "testigo_int": int(w * esc),
            "cota_a": _serializar_cota_entera(ca, esc, ra),
            "cota_b": _serializar_cota_entera(cb, esc, rb),
            "z3_resultado": "SAT(A ∧ B)",
        }

    if tipo == "plazo_vs_termino":
        if not (ca["unidad"] == "dias_habiles" and cb["unidad"] == "dias"):
            raise RuntimeError(f"{cid}: unidades inesperadas")
        n_hab = int(ca["lo"] if ca["lo"] is not None else ca["hi"])
        n_cal = int(cb["hi"] if cb["hi"] is not None else cb["lo"])
        # Buscar día de inicio d in 0..6 donde vencen distinto (d=0 lunes)
        dia_inicio = None
        v_plazo = v_termino = None
        for d in range(7):
            vp = d + n_cal
            vt = _vence_termino(d, n_hab)
            if vp != vt:
                dia_inicio, v_plazo, v_termino = d, vp, vt
                break
        if dia_inicio is None:
            raise RuntimeError(f"{cid}: plazo y término nunca difieren")
        # Confirmar con Z3 que los vencimientos difieren
        s = z3.Solver()
        s.add(z3.IntVal(v_plazo) == z3.IntVal(v_termino))
        if s.check() != z3.unsat:
            raise RuntimeError(f"{cid}: vencimientos no difieren en Z3")
        return {
            **base_out,
            "unidad_comun": "dias_habiles_vs_dias",
            "n_habiles": n_hab,
            "n_calendario": n_cal,
            "dia_inicio": dia_inicio,
            "vence_plazo": v_plazo,
            "vence_termino": v_termino,
            "cota_a": _serializar_cota_entera(ca, 1, ra),
            "cota_b": _serializar_cota_entera(cb, 1, rb),
            "z3_resultado": f"UNSAT({v_plazo} == {v_termino})",
        }

    if tipo == "inversion_unidades":
        if not (ca["unidad"] == "SBU" and cb["unidad"] == "USD"):
            raise RuntimeError(f"{cid}: unidades inesperadas")
        k_sbu = int(ca["lo"])
        k_usd = int(cb["lo"])
        sbu = z3.Int("sbu")
        umbral_sbu = k_usd // k_sbu  # p.ej. 6 // 3 = 2
        s = z3.Solver()
        s.add(sbu > umbral_sbu, z3.Not(k_usd < k_sbu * sbu))
        if s.check() != z3.unsat:
            raise RuntimeError(f"{cid}: no se probó inversión universal")
        return {
            **base_out,
            "unidad_comun": "SBU_vs_USD",
            "k_sbu": k_sbu,
            "k_usd": k_usd,
            "umbral_sbu": umbral_sbu,
            "cota_a": _serializar_cota_entera(ca, 1, ra),
            "cota_b": _serializar_cota_entera(cb, 1, rb),
            "z3_resultado": f"UNSAT(sbu > {umbral_sbu} ∧ ¬({k_usd} < {k_sbu} * sbu))",
        }

    if tipo == "frontera_abierta":
        if ca["unidad"] != cb["unidad"]:
            raise RuntimeError(f"{cid}: unidades distintas")
        v = z3.Real("v")
        s = z3.Solver()
        pa, pb = _z3_predicado(v, ca), _z3_predicado(v, cb)
        s.add(pa != pb)
        if s.check() != z3.sat:
            raise RuntimeError(f"{cid}: reglas idénticas")
        w = _frac_de_modelo_z3(s.model().eval(v, model_completion=True))
        # Probar que SOLO difieren en ese punto frontera w
        s2 = z3.Solver()
        s2.add(v != _q(w), pa != pb)
        if s2.check() != z3.unsat:
            raise RuntimeError(f"{cid}: difieren en más de un punto frontera")
        esc = _escala_comun([ca["lo"], ca["hi"], cb["lo"], cb["hi"], w])
        return {
            **base_out,
            "unidad_comun": ca["unidad"],
            "escala": esc,
            "frontera_q": str(w),
            "frontera_int": int(w * esc),
            "a_cumple_frontera": _eval_cota(ca, w),
            "b_cumple_frontera": _eval_cota(cb, w),
            "cota_a": _serializar_cota_entera(ca, esc, ra),
            "cota_b": _serializar_cota_entera(cb, esc, rb),
            "z3_resultado": f"UNIQUE_DIFF(v = {w})",
        }

    raise SystemExit(f"ERROR: tipo_prueba desconocido en catálogo: {tipo}")


def auditar_tablas_z3(normas: list[dict], art_dir: Path) -> list[dict]:
    """Audita con Z3 todas las tablas markdown de tramos de las 420 leyes."""
    resultados = []
    tid = 0
    for n in normas:
        slug = n["slug"]
        arts = [json.loads(l) for l in (art_dir / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        for u in arts:
            if u["estado"] not in ESTADOS_ACTIVOS:
                continue
            tabs = rm.extraer_tablas_tramos(u["texto"])
            for tab_idx, t in enumerate(tabs):
                cab = t["cabecera"]
                cab_l = [c.lower() for c in cab]
                # Identificar columnas desde, hasta, impuesto_basica, tarifa_pct
                col_desde = col_hasta = col_base = col_tarifa = None
                for ci, h in enumerate(cab_l):
                    if col_desde is None and re.search(r"desde|l[ií]mite\s+inferior|fracci[oó]n\s+b[aá]sica", h) and "impuesto" not in h:
                        col_desde = ci
                    elif col_hasta is None and re.search(r"hasta|l[ií]mite\s+superior|exceso", h) and "impuesto" not in h and "%" not in h and "marginal" not in h:
                        col_hasta = ci
                    elif col_base is None and re.search(r"impuesto.*fracci[oó]n|impuesto\s+a\s+pagar", h):
                        col_base = ci
                    elif col_tarifa is None and re.search(r"%|marginal|tarifa", h):
                        col_tarifa = ci
                if col_desde is None or col_hasta is None:
                    continue

                tramos = []
                for fila in t["filas"]:
                    vals = fila["valores"]
                    if col_desde >= len(vals) or col_hasta >= len(vals):
                        continue
                    d_v = vals[col_desde]
                    h_v = vals[col_hasta]
                    # Primera fila con "-" en DESDE significa 0
                    if d_v is None and len(tramos) == 0:
                        d_v = Fraction(0)
                    if d_v is None:
                        continue
                    b_v = vals[col_base] if (col_base is not None and col_base < len(vals)) else None
                    t_v = vals[col_tarifa] if (col_tarifa is not None and col_tarifa < len(vals)) else None
                    tramos.append({
                        "desde_c": int(round(d_v * 100)),
                        "hasta_c": int(round(h_v * 100)) if h_v is not None else None,
                        "base_c": int(round(b_v * 100)) if b_v is not None else None,
                        "tarifa_pb": int(round(t_v * 100)) if t_v is not None else None,  # puntos básicos (1% = 100)
                        "linea": fila["linea"],
                    })
                if len(tramos) < 3:
                    continue

                tid += 1
                huecos = []
                solapes = []
                discontinuidades = []
                x = z3.Int("x")
                for i in range(len(tramos) - 1):
                    t1, t2 = tramos[i], tramos[i + 1]
                    if t1["hasta_c"] is not None:
                        # Verificar hueco en centavos: ∃ x, hasta1 < x < desde2
                        sg = z3.Solver()
                        sg.add(x > t1["hasta_c"], x < t2["desde_c"])
                        if sg.check() == z3.sat:
                            huecos.append({
                                "entre_filas": [i, i + 1],
                                "testigo_centavos": sg.model().eval(x).as_long(),
                            })
                        # Verificar solape estricto interior: ∃ x, desde1 < x < hasta1 ∧ desde2 < x (< hasta2)
                        so = z3.Solver()
                        so.add(x > t1["desde_c"], x < t1["hasta_c"], x > t2["desde_c"])
                        if t2["hasta_c"] is not None:
                            so.add(x < t2["hasta_c"])
                        if so.check() == z3.sat:
                            solapes.append({
                                "entre_filas": [i, i + 1],
                                "testigo_centavos": so.model().eval(x).as_long(),
                            })
                        # Verificar continuidad del impuesto a la fracción básica cuando existe tarifa marginal
                        if (
                            col_base is not None
                            and col_tarifa is not None
                            and t1["tarifa_pb"] is not None
                            and t2["base_c"] is not None
                            and (t1["base_c"] is not None or t1["tarifa_pb"] == 0 or i <= 1)
                        ):
                            base1 = Fraction(t1["base_c"] or 0, 100)
                            # Si el tramo anterior empieza en k + 0.01 (centavo siguiente), el ancho fiscal es hasta - floor(desde)
                            desde1_eff = Fraction(t1["desde_c"] - (1 if t1["desde_c"] % 100 == 1 else 0), 100)
                            hasta1 = Fraction(t1["hasta_c"], 100)
                            tar1 = Fraction(t1["tarifa_pb"], 10000)
                            esperado = base1 + (hasta1 - desde1_eff) * tar1
                            declarado = Fraction(t2["base_c"], 100)
                            sd = z3.Solver()
                            sd.add(_q(esperado) != _q(declarado))
                            if sd.check() == z3.sat:
                                discontinuidades.append({
                                    "fila_a": i,
                                    "fila_b": i + 1,
                                    "frontera_usd_centavos": t1["hasta_c"],
                                    "impuesto_esperado_centavos": int(round(esperado * 100)),
                                    "impuesto_declarado_centavos": t2["base_c"],
                                    "linea_a": t1["linea"],
                                    "linea_b": t2["linea"],
                                })

                resultados.append({
                    "id": f"T{tid:02d}",
                    "norma": slug,
                    "titulo_norma": n["titulo"],
                    "articulo_id": u["id"],
                    "tabla_idx": tab_idx,
                    "cabecera": cab,
                    "tramos": tramos,
                    "huecos": huecos,
                    "solapes": solapes,
                    "discontinuidades": discontinuidades,
                })
    return resultados


def ejecutar_auditoria(root: Path) -> dict:
    normas_p = root / "corpus" / "normas.jsonl"
    art_dir = root / "corpus" / "articulos"
    reg_dir = root / "reglas"
    cat_p = root / "lean" / "datos" / "conflictos_catalogo.json"

    huella_corpus = hashlib.sha256(normas_p.read_bytes()).hexdigest()[:12]
    huella_reglas = hashlib.sha256((reg_dir / "indice.jsonl").read_bytes()).hexdigest()[:12]

    normas = [json.loads(l) for l in normas_p.read_text(encoding="utf-8").splitlines() if l.strip()]
    normas_meta = {n["slug"]: n for n in normas}
    catalogo = json.loads(cat_p.read_text(encoding="utf-8"))

    reglas_por_norma: dict[str, list[dict]] = {}
    stats = {
        "normas": len(normas),
        "total_reglas": 0,
        "cuantitativas_activas": 0,
        "deonticas": 0,
        "indeterminado_l4": 0,
        "inactivas_excluidas_z3": 0,
        "l4_excluidas_z3": 0,
        "l4_entradas_z3": 0,
    }
    rangos_invertidos = []
    discrepancias_lc = []
    disc_idx = 0

    for n in normas:
        slug = n["slug"]
        regs = [json.loads(l) for l in (reg_dir / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        reglas_por_norma[slug] = regs
        stats["total_reglas"] += len(regs)

        for r in regs:
            if r["estado_articulo"] not in ESTADOS_ACTIVOS:
                stats["inactivas_excluidas_z3"] += 1
                if r["clase"] == "vigencia":
                    stats["deonticas"] += 1
                continue
            if r["clase"] == "indeterminado_l4":
                stats["indeterminado_l4"] += 1
                stats["l4_excluidas_z3"] += 1
                continue
            if r["clase"] not in CLASES_CUANT:
                stats["deonticas"] += 1
                continue

            stats["cuantitativas_activas"] += 1
            c = _cota_regla(r)

            # Comprobación Z3 individual de consistencia de rango (solo cuando hay lo y hi)
            if c["lo"] is not None and c["hi"] is not None and not c["excluye"]:
                v = z3.Real("v")
                s = z3.Solver()
                s.add(_z3_predicado(v, c))
                if s.check() == z3.unsat:
                    rangos_invertidos.append({
                        "regla_id": r["id"],
                        "norma": slug,
                        "articulo_id": r["articulo_id"],
                        "unidad": r["unidad"],
                        "val_min": r["val_min"],
                        "val_max": r["val_max"],
                        "cita_literal": r["cita_literal"],
                    })

            # Discordancias literales letras-cifras
            if r["condicion"].startswith("discrepancia_letras_cifras:"):
                expr = r["condicion"].split(":", 1)[1]
                s_c, s_l = expr.split("!=", 1)
                vc, vl = Fraction(s_c), Fraction(s_l)
                s = z3.Solver()
                s.add(_q(vc) == _q(vl))
                if s.check() != z3.unsat:
                    raise RuntimeError(f"Falsa discrepancia en {r['id']}: {vc} == {vl}")
                esc = _escala_comun([vc, vl])
                disc_idx += 1
                discrepancias_lc.append({
                    "id": f"D{disc_idx:02d}",
                    "clasificacion": "real",
                    "alcance": "interno_texto",
                    "tipo_prueba": "letras_cifras",
                    "regla_id": r["id"],
                    "norma": slug,
                    "titulo_norma": n["titulo"],
                    "articulo_id": r["articulo_id"],
                    "unidad": r["unidad"],
                    "cifras_q": str(vc),
                    "letras_q": str(vl),
                    "escala": esc,
                    "cifras_int": int(vc * esc),
                    "letras_int": int(vl * esc),
                    "cita_literal": r["cita_literal"],
                    "z3_resultado": f"UNSAT({vc} == {vl})",
                })

    pares_res = [auditar_par_z3(e, reglas_por_norma, normas_meta) for e in catalogo]
    tablas_res = auditar_tablas_z3(normas, art_dir)

    discont_total = sum(len(t["discontinuidades"]) for t in tablas_res)
    huecos_total = sum(len(t["huecos"]) for t in tablas_res)
    solapes_total = sum(len(t["solapes"]) for t in tablas_res)

    reales_catalogo = sum(1 for p in pares_res if p["clasificacion"] == "real")
    abiertos_catalogo = sum(1 for p in pares_res if p["clasificacion"] == "abierto_frontera")

    out = {
        "huella_corpus": huella_corpus,
        "huella_reglas": huella_reglas,
        "z3_version": z3.get_version_string(),
        "resumen": {
            **stats,
            "conflictos_reales_catalogo": reales_catalogo,
            "conflictos_abiertos_frontera": abiertos_catalogo,
            "discrepancias_letras_cifras": len(discrepancias_lc),
            "rangos_invertidos": len(rangos_invertidos),
            "tablas_auditadas": len(tablas_res),
            "tablas_huecos": huecos_total,
            "tablas_solapes": solapes_total,
            "tablas_discontinuidades": discont_total,
            "total_inconsistencias_reales": reales_catalogo + len(discrepancias_lc) + len(rangos_invertidos) + discont_total,
        },
        "pares": pares_res,
        "discrepancias_letras_cifras": discrepancias_lc,
        "rangos_invertidos": rangos_invertidos,
        "tablas_tramos": tablas_res,
    }
    return out


def main() -> None:
    parser = argparse.ArgumentParser(description="Auditor Z3 de conflictos normativos y tablas progresivas.")
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parent.parent)
    parser.add_argument("--verificar", action="store_true", help="Verifica que lean/resultados/z3-auditoria.json coincide exactamente.")
    args = parser.parse_args()
    root = args.root.resolve()

    out = ejecutar_auditoria(root)
    payload = json.dumps(out, ensure_ascii=False, indent=2) + "\n"
    dest = root / "lean" / "resultados" / "z3-auditoria.json"

    if args.verificar:
        if not dest.exists():
            raise SystemExit(f"ERROR: falta {dest}")
        actual = dest.read_text(encoding="utf-8")
        if actual != payload:
            raise SystemExit("ERROR: lean/resultados/z3-auditoria.json difiere de la auditoría Z3 en vivo")
    else:
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(payload, encoding="utf-8")

    r = out["resumen"]
    print(
        f"OK auditar_conflictos_z3.py (Z3 {out['z3_version']}): "
        f"reglas_cuant_activas={r['cuantitativas_activas']} · L4_excluidas={r['l4_excluidas_z3']} · "
        f"reales={r['total_inconsistencias_reales']} "
        f"(pares={r['conflictos_reales_catalogo']}, letras_cifras={r['discrepancias_letras_cifras']}, "
        f"rangos_inv={r['rangos_invertidos']}, tablas_discont={r['tablas_discontinuidades']}) · "
        f"abiertos_frontera={r['conflictos_abiertos_frontera']} · "
        f"tablas={r['tablas_auditadas']} (huecos={r['tablas_huecos']}, solapes={r['tablas_solapes']})"
    )


if __name__ == "__main__":
    main()
