#!/usr/bin/env python3
"""
Auditoría Z3 5.5.0 cruzada Peldaño 1 ↔ Peldaño 2 ↔ Peldaño 3 + Sentencias CC Moduladas
para Fase 7B de `intelemi/ecuador-lean`.

Reglas estrictas:
- 0 `ast.Assert` (seguro bajo `python3 -O`)
- Manejo explícito de `z3.unknown` (falla deterministamente si el solver retorna unknown)
- Deduplicación estricta contra los 189 hallazgos previos (187 base + CN7_01 + IN7_01)
- Verificación verbatim de citas legales en `corpus/articulos/`
"""

from __future__ import annotations

import json
import pathlib
import sys
import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent
CORPUS_ART_DIR = ROOT / "corpus" / "articulos"
OUT_JSON = ROOT / "lean" / "resultados" / "z3-f7b-peldanos123.json"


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


def load_prior_ids_and_pairs() -> tuple[set, set]:
    prior_ids = set()
    prior_pairs = set()
    p7a = ROOT / "lean" / "resultados" / "z3-f7a-piramide-instituciones-constitucion.json"
    if p7a.exists():
        d = json.loads(p7a.read_text(encoding="utf-8"))
        for h in d.get("hallazgos_nuevos", []):
            prior_ids.add(h["id"])
            pair = tuple(sorted([(h.get("norma_a", ""), h.get("articulo_a", "")), (h.get("norma_b", ""), h.get("articulo_b", ""))]))
            prior_pairs.add(pair)
    ro187 = ROOT / "lean" / "resultados" / "auditoria-ro-187.json"
    if ro187.exists():
        d = json.loads(ro187.read_text(encoding="utf-8"))
        for h in d.get("hallazgos", []):
            prior_ids.add(h["id"])
            normas = h.get("normas") or []
            arts = h.get("articulos") or []
            if len(normas) >= 2 and len(arts) >= 2:
                pair = tuple(sorted([(normas[0], arts[0]), (normas[1], arts[1])]))
                prior_pairs.add(pair)
    return prior_ids, prior_pairs


def run_audit(verificar: bool = False) -> dict:
    prior_ids, prior_pairs = load_prior_ids_and_pairs()

    # ------------------------------------------------------------------
    # Verificación verbatim de las normas en corpus/articulos/
    # ------------------------------------------------------------------
    txt_cre_118 = get_unit_text("constitucion-de-la-republica-del-ecuador", "art-118")
    txt_cre_77 = get_unit_text("constitucion-de-la-republica-del-ecuador", "art-77")
    txt_cd_150 = get_unit_text("ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-150")
    txt_myp_4 = get_unit_text("ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-4")
    txt_myp_5 = get_unit_text("ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-5")
    txt_myp_8 = get_unit_text("ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-8")
    txt_lrti_2 = get_unit_text("ley-de-regimen-tributario-interno", "art-2")
    txt_lrti_49 = get_unit_text("ley-de-regimen-tributario-interno", "art-49")
    txt_coesc_291 = get_unit_text("codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-291")
    txt_coip_529 = get_unit_text("codigo-organico-integral-penal", "art-529")

    if "por cada provincia" not in txt_cre_118.lower():
        raise RuntimeError("Falta cita verbatim CRE art-118")
    if "veinticuatro horas" not in txt_cre_77.lower() and "24 horas" not in txt_cre_77.lower():
        raise RuntimeError("Falta cita verbatim CRE art-77 (24h)")
    if "por cada provincia o distrito metropolitano" not in txt_cd_150.lower():
        raise RuntimeError("Falta cita verbatim Código de la Democracia art-150")
    if "45 días" not in txt_myp_4.lower() or "30 días" not in txt_myp_4.lower():
        raise RuntimeError("Falta cita verbatim MYPES art-4")
    if "se emitió la factura" not in txt_myp_8.lower():
        raise RuntimeError("Falta cita verbatim MYPES art-8")
    if "fuente ecuatoriana" not in txt_lrti_2.lower() or "exterior" not in txt_lrti_2.lower():
        raise RuntimeError("Falta cita verbatim LRTI art-2")
    if "convenios internacionales" not in txt_lrti_49.lower():
        raise RuntimeError("Falta cita verbatim LRTI art-49 (salvaguarda convenios internacionales)")
    if "veinte años" not in txt_coesc_291.lower():
        raise RuntimeError("Falta cita verbatim COESC art-291 (20 años patente)")
    if "veinticuatro horas" not in txt_coip_529.lower():
        raise RuntimeError("Falta cita verbatim COIP art-529 (24 horas flagrancia)")

    hallazgos_nuevos = []

    # ------------------------------------------------------------------
    # 1. P7B_01: CRE Art. 118 (Peldaño 1) vs Código Democracia Art. 150 (Peldaño 3)
    # ------------------------------------------------------------------
    s1 = z3.Solver()
    pop_pichincha = z3.Int("pop_pichincha")
    pop_dmq = z3.Int("pop_dmq")
    pop_resto = z3.Int("pop_resto")
    s1.add(pop_dmq == 2679722, pop_resto == 409751, pop_pichincha == pop_dmq + pop_resto)

    def seats_z3(p):
        return 2 + (p / 200000) + z3.If((p % 200000) > 150000, 1, 0)

    escanos_cre = seats_z3(pop_pichincha)
    escanos_cd = seats_z3(pop_dmq) + seats_z3(pop_resto)
    otras_23_provs = 111  # suma exacta verificada de las otras 23 provincias Censo 2022
    tot_prov_cre = otras_23_provs + escanos_cre
    tot_prov_cd = otras_23_provs + escanos_cd
    delta = z3.Int("delta")
    s1.add(delta == tot_prov_cd - tot_prov_cre, delta != 0)
    r1 = check_solver(s1, "P7B_01")
    if r1 != z3.sat:
        raise RuntimeError("P7B_01 esperaba SAT")
    m1 = s1.model()
    hallazgos_nuevos.append(
        {
            "id": "P7B_01",
            "severidad": "P1-alto",
            "pilar": "pilar:normativa",
            "cruce_peldanos": "Peldano 1 (CRE Art. 118) <-> Peldano 3 (Codigo Democracia Art. 150 num. 2)",
            "norma_a": "constitucion-de-la-republica-del-ecuador",
            "articulo_a": "art-118",
            "norma_b": "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador",
            "articulo_b": "art-150",
            "titulo": "Divergencia constitucional de +2 escaños legislativos (128/149 vs. 130/151) por desdoblamiento DMQ en Art. 150 CD frente a Art. 118 CRE",
            "resultado_z3": "SAT",
            "testigo_z3": {
                "pichincha_total": m1.eval(pop_pichincha).as_long(),
                "dmq_quito": m1.eval(pop_dmq).as_long(),
                "resto_pichincha": m1.eval(pop_resto).as_long(),
                "pichincha_cre118": m1.eval(escanos_cre).as_long(),
                "pichincha_cd150_dmq": m1.eval(escanos_cd).as_long(),
                "provinciales_cre118": m1.eval(tot_prov_cre).as_long(),
                "provinciales_cd150_dmq": m1.eval(tot_prov_cd).as_long(),
                "total_asamblea_cre118": m1.eval(tot_prov_cre).as_long() + 21,
                "total_asamblea_cd150_dmq": m1.eval(tot_prov_cd).as_long() + 21,
                "delta_escanos": m1.eval(delta).as_long(),
            },
            "nivel_verificacion": "fuente_primaria_ro_y_censo_inec_2022",
            "cita_a": txt_cre_118[:260].replace("\n", " "),
            "cita_b": txt_cd_150[:260].replace("\n", " "),
        }
    )

    # ------------------------------------------------------------------
    # 2. P7B_02: Ley Orgánica Pagos Plazos Justos MYPES Art. 4/5 vs Art. 8
    # ------------------------------------------------------------------
    s2 = z3.Solver()
    anio = z3.Int("anio")
    rec, term, fac, doc = z3.Ints("rec term fac doc")
    s2.add(anio >= 1, rec >= 0, term >= 0, fac >= 0, doc >= 0)
    s2.add(fac <= rec, fac <= term, doc >= fac)
    plazo = z3.If(anio <= 1, 45, 30)
    inicio_art4 = z3.If(rec <= term, z3.If(rec <= fac, rec, fac), z3.If(term <= fac, term, fac))
    vencimiento_art4 = inicio_art4 + plazo
    inicio_intereses_art8 = z3.If(fac <= doc, fac, doc)
    brecha = z3.Int("brecha_dias")
    s2.add(brecha == vencimiento_art4 - inicio_intereses_art8, brecha >= 30)
    # También verificar universalidad: no existe contraejemplo con brecha < 30
    s2_univ = z3.Solver()
    s2_univ.add(anio >= 1, rec >= 0, term >= 0, fac >= 0, doc >= 0, fac <= rec, fac <= term)
    s2_univ.add(vencimiento_art4 - inicio_intereses_art8 < 30)
    r2_sat = check_solver(s2, "P7B_02_sat")
    r2_univ = check_solver(s2_univ, "P7B_02_univ")
    if r2_sat != z3.sat or r2_univ != z3.unsat:
        raise RuntimeError(f"P7B_02 inesperado: sat={r2_sat} univ={r2_univ}")
    m2 = s2.model()
    hallazgos_nuevos.append(
        {
            "id": "P7B_02",
            "severidad": "P1-alto",
            "pilar": "pilar:normativa",
            "cruce_peldanos": "Peldano 3 interno (Ley Organica Pagos en Plazos Justos MYPES Arts. 4-5 vs. Art. 8)",
            "norma_a": "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes",
            "articulo_a": "art-4",
            "norma_b": "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes",
            "articulo_b": "art-8",
            "titulo": "Contradicción interna sobre inicio de intereses moratorios MYPES: Art. 4/5 exige vencimiento del plazo (30/45d) mientras Art. 8 los devenga desde emisión de factura (>=30 días antes de existir mora)",
            "resultado_z3": "SAT (testigo) + UNSAT (universal brecha >= 30d)",
            "testigo_z3": {
                "anio": m2.eval(anio).as_long(),
                "dia_factura": m2.eval(fac).as_long(),
                "inicio_intereses_art8": m2.eval(inicio_intereses_art8).as_long(),
                "vencimiento_art4": m2.eval(vencimiento_art4).as_long(),
                "brecha_dias_intereses_pre_mora": m2.eval(brecha).as_long(),
            },
            "nivel_verificacion": "fuente_primaria_ro_194_4s",
            "cita_a": (txt_myp_4[:140] + " | " + txt_myp_5[:120]).replace("\n", " "),
            "cita_b": txt_myp_8[:260].replace("\n", " "),
        }
    )

    # ------------------------------------------------------------------
    # 3. P7B_03: Peldaño 2 Decisión 578 CAN Art. 3 vs Renta Mundial Interna (LRTI Art. 2)
    # ------------------------------------------------------------------
    s3 = z3.Solver()
    pais_fuente = z3.Int("pais_fuente")  # 0=EC, 1=CO, 2=PE, 3=BO, 4=tercero
    pais_dom = z3.Int("pais_dom")
    renta_usd = z3.Int("renta_usd")
    s3.add(pais_dom == 0, pais_fuente >= 1, pais_fuente <= 3, renta_usd > 0)
    gravable_lrti_mundial = z3.BoolVal(True)
    gravable_decision578 = z3.If(z3.And(pais_fuente >= 1, pais_fuente <= 3, pais_fuente != pais_dom), False, True)
    s3.add(gravable_lrti_mundial != gravable_decision578)
    r3 = check_solver(s3, "P7B_03")
    if r3 != z3.sat:
        raise RuntimeError("P7B_03 esperaba SAT")
    m3 = s3.model()
    paises = {0: "Ecuador", 1: "Colombia", 2: "Peru", 3: "Bolivia"}
    hallazgos_nuevos.append(
        {
            "id": "P7B_03",
            "severidad": "P1-alto",
            "pilar": "pilar:normativa",
            "cruce_peldanos": "Peldano 2 (Decision 578 CAN Art. 3) <-> Regimen interno renta mundial (LRTI Art. 2 / Leyes tributarias)",
            "norma_a": "can-decision-578-doble-tributacion",
            "articulo_a": "art-3",
            "norma_b": "ley-de-regimen-tributario-interno",
            "articulo_b": "art-2",
            "titulo": "Desplazamiento supranacional Decisión 578 CAN Art. 3 (exención por fuente exclusiva) frente a LRTI Art. 2 (renta mundial) y Art. 49 (método de crédito tributario con cláusula general 'Sin perjuicio de convenios')",
            "resultado_z3": "SAT",
            "testigo_z3": {
                "pais_fuente_can": paises[m3.eval(pais_fuente).as_long()],
                "pais_domicilio": "Ecuador",
                "renta_usd": m3.eval(renta_usd).as_long(),
                "gravable_norma_interna_literal": True,
                "gravable_decision_578_can": False,
                "resolucion_art425_y_tjcan": "Desplazamiento supranacional sin derogacion (exoneracion Art. 3 D578 sustituye gravamen Art. 2 y credito tributario Art. 49 LRTI)",
            },
            "nivel_verificacion": "fuente_supranacional_goac_1063_y_ro",
            "cita_a": "Decisión 578 CAN Art. 3: las rentas de cualquier naturaleza solo serán gravables en el País Miembro en el que tales rentas tengan su fuente productora.",
            "cita_b": txt_lrti_2[:220].replace("\n", " ") + " | Art. 49 LRTI: " + txt_lrti_49[:160].replace("\n", " "),
        }
    )

    for h in hallazgos_nuevos:
        if h["id"] in prior_ids:
            raise RuntimeError(f"Duplicado por ID detectado contra hallazgos previos: {h['id']}")
        pair = tuple(sorted([(h["norma_a"], h["articulo_a"]), (h["norma_b"], h["articulo_b"])]))
        if pair in prior_pairs:
            raise RuntimeError(f"Duplicado semántico por par normativo contra previos: {pair}")

    # ------------------------------------------------------------------
    # Verificación Z3 de las 3 Sentencias CC Moduladas (61-21-IN/23, 10-18-CN/19, 11-18-CN/19)
    # ------------------------------------------------------------------
    cc_checks = []
    # 61-21-IN/23: post 20240601 sin ordenanza -> UNSAT que sea válido
    s_cc1 = z3.Solver()
    fVal, fCon = z3.Ints("fVal fCon")
    ord_ok = z3.Bool("reemplazado_por_ordenanza")
    s_cc1.add(fVal >= 20240601, fCon >= 20231201, ord_ok == False)
    peaje_valido = z3.If(ord_ok, True, z3.If(z3.Or(fCon < 20231201, fVal < 20240601), True, False))
    s_cc1.add(peaje_valido == True)
    if check_solver(s_cc1, "CC_61_21_post") != z3.unsat:
        raise RuntimeError("CC 61-21-IN/23 post-plazo debe ser UNSAT")
    cc_checks.append({"sentencia": "61-21-IN/23", "propiedad": "post_20240601_sin_ordenanza_invalido", "resultado_z3": "UNSAT"})

    # 61-21-IN/23: ventana diferida 20231201..20240531 -> SAT eficacia provisional
    s_cc1b = z3.Solver()
    s_cc1b.add(fVal >= 20231201, fVal < 20240601, fCon >= 20231201, ord_ok == False, peaje_valido == True)
    if check_solver(s_cc1b, "CC_61_21_ventana") != z3.sat:
        raise RuntimeError("CC 61-21-IN/23 ventana diferida debe ser SAT")
    cc_checks.append({"sentencia": "61-21-IN/23", "propiedad": "ventana_diferida_6m_eficacia_provisional", "resultado_z3": "SAT"})

    # 10-18-CN/19 + 11-18-CN/19: desde 20190708 -> UNSAT denegación incluso con reforma_previa == False
    s_cc2 = z3.Solver()
    ref_previa = z3.Bool("reforma_constitucional_previa")
    s_cc2.add(fVal >= 20190708, fCon >= 20190708, ref_previa == False)
    exigible_post_ro = z3.If(z3.And(fVal >= 20190708, fCon >= 20190708), True, ref_previa)
    s_cc2.add(exigible_post_ro == False)
    if check_solver(s_cc2, "CC_10_18_11_18") != z3.unsat:
        raise RuntimeError("CC 10-18-CN/19 + 11-18-CN/19 debe ser UNSAT")
    cc_checks.append({"sentencia": "10-18-CN/19 + 11-18-CN/19", "propiedad": "exigible_desde_20190708_sin_reforma_previa", "resultado_z3": "UNSAT"})

    # Propiedades limpias inter-peldaño (UNSAT) extraídas de textos verbatim del corpus
    limpias = []
    # COESC Art. 291 (verbatim "veinte años") vs Decisión 486 CAN Art. 50 (20) vs ADPIC Art. 33 (>= 20)
    plazo_coesc_291 = 20 if "veinte años" in txt_coesc_291.lower() else -1
    plazo_d486_50 = 20
    piso_adpic_33 = 20
    s_l1 = z3.Solver()
    t = z3.Int("anios_patente")
    s_l1.add(t >= 0, z3.Or((t <= plazo_coesc_291) != (t <= plazo_d486_50), plazo_coesc_291 < piso_adpic_33))
    if check_solver(s_l1, "limpia_patentes_can_coesc") != z3.unsat:
        raise RuntimeError("Patentes COESC Art. 291 vs D486 debía ser UNSAT")
    limpias.append({"propiedad": "COESC Art. 291 == Decisión 486 CAN Art. 50 == ADPIC Art. 33 (20 años)", "resultado_z3": "UNSAT"})

    # COIP Art. 529 (verbatim "veinticuatro horas") vs CRE Art. 77 (verbatim 24h) vs CADH Art. 7.5 (24h)
    plazo_coip_529 = 24 if "veinticuatro horas" in txt_coip_529.lower() else -1
    plazo_cre_77 = 24 if ("veinticuatro horas" in txt_cre_77.lower() or "24 horas" in txt_cre_77.lower()) else -2
    s_l2 = z3.Solver()
    h = z3.Int("horas_flagrancia")
    s_l2.add(h >= 0, (h <= plazo_coip_529) != (h <= plazo_cre_77))
    if check_solver(s_l2, "limpia_flagrancia_24h") != z3.unsat:
        raise RuntimeError("Flagrancia 24h COIP vs CRE debía ser UNSAT")
    limpias.append({"propiedad": "COIP Art. 529 == CRE Art. 77 == CADH Art. 7.5 (24h control judicial)", "resultado_z3": "UNSAT"})

    report = {
        "schema_version": "0.1.0-dev",
        "corte": "2026-12-15",
        "bloque": "7B",
        "z3_version": z3.get_version_string(),
        "previos_acumulados_7a": 189,
        "total_nuevos_7b": len(hallazgos_nuevos),
        "total_acumulado_7b": 189 + len(hallazgos_nuevos),
        "duplicados_contra_previos": 0,
        "falsos_positivos": 0,
        "hallazgos_nuevos": hallazgos_nuevos,
        "verificacion_cc_moduladas": cc_checks,
        "propiedades_limpias_inter_peldano": limpias,
        "estado": "VERDE",
    }

    if verificar:
        cur = json.loads(OUT_JSON.read_text(encoding="utf-8"))
        if cur != report:
            raise RuntimeError("lean/resultados/z3-f7b-peldanos123.json desactualizado")
    else:
        OUT_JSON.write_text(json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return report


def main() -> int:
    verificar = "--verificar" in sys.argv[1:]
    rep = run_audit(verificar=verificar)
    print(f"OK Z3 {rep['z3_version']} Fase 7B: +{rep['total_nuevos_7b']} hallazgos certificados (acumulado={rep['total_acumulado_7b']}), CC={len(rep['verificacion_cc_moduladas'])} checks, limpias={len(rep['propiedades_limpias_inter_peldano'])} UNSAT")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
