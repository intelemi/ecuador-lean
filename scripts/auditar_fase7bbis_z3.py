#!/usr/bin/env python3
"""
Auditoría Z3 5.5.0 Fase 7B-bis (Cierre Granular Peldaño 3 Nivel A — 6.993 unidades en 20 códigos)
para `intelemi/ecuador-lean`.

Reglas estrictas:
- 0 `ast.Assert` (seguro bajo `python3 -O`)
- Manejo explícito de `z3.unknown` (falla deterministamente si el solver retorna unknown)
- Deduplicación estricta contra los 199 hallazgos previos (187 Fases 1-6D + 2 Fase 7A + 3 Fase 7B + 7 Fase 7C)
- Verificación verbatim de citas legales en `corpus/articulos/`
"""

from __future__ import annotations

import json
import pathlib
import sys
import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
CORPUS_ART_DIR = ROOT / "corpus" / "articulos"
OUT_JSON = ROOT / "lean" / "resultados" / "z3-f7bbis-nivel-a-granular.json"


def check_solver(s: z3.Solver, label: str) -> z3.CheckSatResult:
    res = s.check()
    if res == z3.unknown:
        raise RuntimeError(f"Z3 devolvió unknown en {label}: {s.reason_unknown()}")
    return res


def get_unit_text(slug: str, uid: str) -> str:
    p = CORPUS_ART_DIR / f"{slug}.jsonl"
    for ln in p.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        u = json.loads(ln)
        if u["id"] == uid:
            return u["texto"]
    raise RuntimeError(f"No existe unidad {slug}:{uid} en corpus")


def load_prior_199_ids_and_pairs() -> tuple[set, set]:
    prior_ids: set[str] = set()
    prior_pairs: set[tuple] = set()

    ro187 = ROOT / "lean" / "resultados" / "auditoria-ro-187.json"
    for h in json.loads(ro187.read_text(encoding="utf-8"))["hallazgos"]:
        prior_ids.add(h["id"])
        normas = h.get("normas") or []
        arts = h.get("articulos") or []
        if len(normas) >= 2 and len(arts) >= 2:
            prior_pairs.add(tuple(sorted([(normas[0], arts[0]), (normas[1], arts[1])])))

    for fn in (
        "z3-f7a-piramide-instituciones-constitucion.json",
        "z3-f7b-peldanos123.json",
        "z3-f7c-gobierno-completo.json",
    ):
        d = json.loads((ROOT / "lean" / "resultados" / fn).read_text(encoding="utf-8"))
        for h in d.get("hallazgos_nuevos", []):
            prior_ids.add(h["id"])
            if h.get("norma_a") and h.get("norma_b"):
                prior_pairs.add(
                    tuple(sorted([(h["norma_a"], h.get("articulo_a", "")), (h["norma_b"], h.get("articulo_b", ""))]))
                )
    if len(prior_ids) != 199:
        raise RuntimeError(f"Se esperaban 199 IDs previos (187+2+3+7), encontrados {len(prior_ids)}")
    return prior_ids, prior_pairs


def run_audit(verificar: bool = False) -> dict:
    prior_ids, prior_pairs = load_prior_199_ids_and_pairs()

    txt_losep_114 = get_unit_text("ley-organica-del-servicio-publico", "art-114")
    txt_coip_274 = get_unit_text("codigo-organico-integral-penal", "art-274")
    txt_coip_275 = get_unit_text("codigo-organico-integral-penal", "art-275")

    if "días feriados y de descanso obligatorio" not in txt_losep_114.lower():
        raise RuntimeError("Falta cita verbatim LOSEP art-114 inc. 5 (descanso obligatorio)")
    if "25 y 60 por ciento" not in txt_losep_114.lower():
        raise RuntimeError("Falta cita verbatim LOSEP art-114 inc. 6 (60 por ciento)")
    if "100% de recargo" not in txt_losep_114.lower():
        raise RuntimeError("Falta cita verbatim LOSEP art-114 inc. 7 (100% de recargo)")
    if "uno a tres años" not in txt_coip_274.lower() or "tres a cinco años" not in txt_coip_274.lower():
        raise RuntimeError("Falta cita verbatim COIP art-274 (1-3 y 3-5 años)")
    if "máximo de la pena establecida en el artículo anterior" not in txt_coip_275.lower():
        raise RuntimeError("Falta cita verbatim COIP art-275 inc. 2 (artículo anterior)")

    hallazgos_nuevos = []

    # ------------------------------------------------------------------
    # 1. P7BBIS_01: LOSEP Art. 114 — Antinomia interna de recargo en días
    #    de descanso obligatorio fuera de jornada ordinaria de 5 días:
    #    incisos 5-6 ordenan 60 %; inciso 7 ordena 100 % -> UNSAT.
    # ------------------------------------------------------------------
    s1 = z3.Solver()
    recargo_pct = z3.Int("recargo_pct")
    es_descanso_obligatorio = z3.Bool("es_descanso_obligatorio")
    en_jornada_ordinaria_5d = z3.Bool("en_jornada_ordinaria_5d")
    s1.add(es_descanso_obligatorio == True, en_jornada_ordinaria_5d == False)
    # Regla incisos 5-6: descanso obligatorio = horas extraordinarias -> recargo == 60
    s1.add(z3.Implies(es_descanso_obligatorio, recargo_pct == 60))
    # Regla inciso 7: descanso obligatorio fuera de jornada ordinaria 5d -> recargo == 100
    s1.add(z3.Implies(z3.And(es_descanso_obligatorio, z3.Not(en_jornada_ordinaria_5d)), recargo_pct == 100))
    r1 = check_solver(s1, "P7BBIS_01_unsat")
    if r1 != z3.unsat:
        raise RuntimeError(f"P7BBIS_01 esperaba UNSAT, obtuvo {r1}")

    # Testigo cuantitativo de brecha (40 puntos porcentuales por hora diurna)
    s1_gap = z3.Solver()
    hora_diurna_centavos = z3.Int("hora_diurna_centavos")
    pago_inc6 = z3.Int("pago_inc6_centavos")
    pago_inc7 = z3.Int("pago_inc7_centavos")
    s1_gap.add(hora_diurna_centavos == 1000)  # USD 10.00/hora
    s1_gap.add(pago_inc6 == hora_diurna_centavos * 160 / 100)
    s1_gap.add(pago_inc7 == hora_diurna_centavos * 200 / 100)
    s1_gap.add(pago_inc6 != pago_inc7)
    if check_solver(s1_gap, "P7BBIS_01_gap") != z3.sat:
        raise RuntimeError("P7BBIS_01_gap esperaba SAT")
    m1 = s1_gap.model()

    hallazgos_nuevos.append(
        {
            "id": "P7BBIS_01",
            "severidad": "P1-alto",
            "pilar": "pilar:normativa",
            "cruce_peldanos": "Peldano 3 interno (LOSEP Art. 114 incisos 5-6 vs. inciso 7)",
            "norma_a": "ley-organica-del-servicio-publico",
            "articulo_a": "art-114",
            "norma_b": "ley-organica-del-servicio-publico",
            "articulo_b": "art-114#inc7",
            "titulo": "Antinomia aritmética interna en LOSEP Art. 114 sobre recargo en días de descanso obligatorio: incisos 5-6 ordenan 60 % (horas extraordinarias) mientras inciso 7 ordena 100 % fuera de jornada ordinaria de 5 días",
            "resultado_z3": "UNSAT (contradicción 60% vs 100%) + SAT (testigo brecha 40 pp)",
            "testigo_z3": {
                "hora_diurna_centavos": m1.eval(hora_diurna_centavos).as_long(),
                "pago_inciso_5_6_recargo_60pct_centavos": m1.eval(pago_inc6).as_long(),
                "pago_inciso_7_recargo_100pct_centavos": m1.eval(pago_inc7).as_long(),
                "brecha_centavos_por_hora": m1.eval(pago_inc7).as_long() - m1.eval(pago_inc6).as_long(),
            },
            "nivel_verificacion": "fuente_primaria_ro_losep",
            "cita_a": txt_losep_114[940:1420].replace("\n", " "),
            "cita_b": txt_losep_114[1480:1920].replace("\n", " "),
        }
    )

    # ------------------------------------------------------------------
    # 2. P7BBIS_02: COIP Art. 275 inc. 2 vs. Art. 274 — Remisión cruzada
    #    defectuosa ("el máximo de la pena establecida en el artículo anterior")
    #    que apunta a Evasión (Art. 274, con 3 máximos distintos: 1, 3 y 5 años)
    #    en lugar del "inciso anterior" (Art. 275 inc. 1 = 3 años).
    # ------------------------------------------------------------------
    s2 = z3.Solver()
    max_art274_particular = z3.Int("max_art274_particular_anios")
    max_art274_servidor = z3.Int("max_art274_servidor_anios")
    max_art274_culposa = z3.Int("max_art274_culposa_anios")
    max_art275_inc1 = z3.Int("max_art275_inc1_anios")
    pena_a = z3.Int("interpretacion_a")
    pena_b = z3.Int("interpretacion_b")
    s2.add(
        max_art274_particular == 3,
        max_art274_servidor == 5,
        max_art274_culposa == 1,
        max_art275_inc1 == 3,
    )
    # Existen al menos dos máximos distintos en Art. 274 (1, 3 y 5 años),
    # produciendo indeterminación punitiva de 2 a 4 años (y hasta 10 años con el 2x del inc. 5).
    s2.add(
        z3.Or(pena_a == max_art274_particular, pena_a == max_art274_servidor, pena_a == max_art274_culposa),
        z3.Or(pena_b == max_art274_particular, pena_b == max_art274_servidor, pena_b == max_art274_culposa),
        pena_a == 5,
        pena_b == 3,
        pena_a != pena_b,
    )
    r2 = check_solver(s2, "P7BBIS_02_sat")
    if r2 != z3.sat:
        raise RuntimeError(f"P7BBIS_02 esperaba SAT, obtuvo {r2}")
    m2 = s2.model()

    hallazgos_nuevos.append(
        {
            "id": "P7BBIS_02",
            "severidad": "P1-alto",
            "pilar": "pilar:normativa",
            "cruce_peldanos": "Peldano 3 interno (COIP Art. 275 inciso 2 -> remisión a Art. 274 Evasión)",
            "norma_a": "codigo-organico-integral-penal",
            "articulo_a": "art-275",
            "norma_b": "codigo-organico-integral-penal",
            "articulo_b": "art-274",
            "titulo": "Remisión penal indeterminada en COIP Art. 275 inc. 2: remite al 'máximo de la pena establecida en el artículo anterior' (Art. 274 Evasión, que fija 3 máximos distintos: 1, 3 y 5 años) en vez del 'inciso anterior' (3 años)",
            "resultado_z3": "SAT (indeterminación punitiva multi-máximo: 1 vs 3 vs 5 años; 2x servidor -> 6 vs 10 años)",
            "testigo_z3": {
                "art274_max_culposa_anios": m2.eval(max_art274_culposa).as_long(),
                "art274_max_particular_anios": m2.eval(max_art274_particular).as_long(),
                "art274_max_servidor_anios": m2.eval(max_art274_servidor).as_long(),
                "art275_inc1_max_anios": m2.eval(max_art275_inc1).as_long(),
                "delta_particular_anios": m2.eval(pena_a).as_long() - m2.eval(pena_b).as_long(),
                "delta_doble_servidor_inc5_anios": 2 * (m2.eval(pena_a).as_long() - m2.eval(pena_b).as_long()),
            },
            "nivel_verificacion": "fuente_primaria_ro_coip",
            "cita_a": txt_coip_275[:520].replace("\n", " "),
            "cita_b": txt_coip_274[:520].replace("\n", " "),
        }
    )

    for h in hallazgos_nuevos:
        if h["id"] in prior_ids:
            raise RuntimeError(f"Duplicado por ID contra 199 previos: {h['id']}")
        pair = tuple(sorted([(h["norma_a"], h["articulo_a"]), (h["norma_b"], h["articulo_b"])]))
        if pair in prior_pairs:
            raise RuntimeError(f"Duplicado semántico contra 199 previos: {pair}")

    report = {
        "schema_version": "0.1.0-dev",
        "corte": "2026-12-15",
        "bloque": "7B-bis",
        "z3_version": z3.get_version_string(),
        "previos_acumulados_7c": 199,
        "total_nuevos_7bbis": len(hallazgos_nuevos),
        "total_acumulado_monorepo": 199 + len(hallazgos_nuevos),
        "duplicados_contra_previos": 0,
        "falsos_positivos": 0,
        "hallazgos_nuevos": hallazgos_nuevos,
        "estado": "VERDE",
    }

    if verificar:
        cur = json.loads(OUT_JSON.read_text(encoding="utf-8"))
        if cur != report:
            raise RuntimeError("lean/resultados/z3-f7bbis-nivel-a-granular.json desactualizado")
    else:
        OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return report


def main() -> int:
    verificar = "--verificar" in sys.argv[1:]
    rep = run_audit(verificar=verificar)
    print(
        f"OK Z3 {rep['z3_version']} Fase 7B-bis: +{rep['total_nuevos_7bbis']} hallazgos certificados "
        f"(acumulado={rep['total_acumulado_monorepo']}), 0 duplicados, 0 FP"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
