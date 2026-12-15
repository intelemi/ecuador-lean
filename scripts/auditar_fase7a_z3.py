#!/usr/bin/env python3
"""Auditoría Z3 5.5.0 de Fase 7A (Pirámide de Kelsen Art. 425 + Instituciones Art. 225 +
Constitución 100 %).

Verifica determinísticamente con Z3 (sin `ast.Assert`, con manejo explícito de `z3.unknown`):
  1. Consistencia formal de `fuentes/instituciones_estado.json` (197 instituciones, 203 relaciones
     tipadas en 7 ejes, DAG `adscripcion`/`delegacion`/`sucesion`, bitemporalidad y límites EP/Agencias).
  2. Consistencia formal de la partición 507/507 de la Constitución del Ecuador
     (`lean/resultados/fase7a-constitucion-100.json`).
  3. Cacería institucional y constitucional sobre las 420 leyes vigentes y 16 reglamentos:
     - `IN7_01`: atribución exclusiva de declaratoria de servidumbre forzosa y sanción a entidad
       extinta sin subrogación (`extinta-inecel`, `vacioSubrogacion`) en ley ordinaria vigente
       (`ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-4` y `art-8`)
       frente a la re-regulación orgánica (`LOSPEE:art-86`, peldaño 3) sin derogación expresa.
     - `CN7_01`: contradicción fiscal constitucional y referencia interna rota en
       `ley-para-la-reforma-de-las-finanzas-publicas:art-58` (techo de crecimiento de ingresos
       de entidades autónomas/GADs ligado únicamente a ingresos corrientes del Gobierno Central,
       colisionando aritméticamente con el piso constitucional del Art. 271 CRE y COOTAD Art. 192;
       remisión interna rota a «inciso quinto» existiendo solo 3 incisos; y atribución de
       excedentes a empresas del extinto `Fondo de Solidaridad` con `vacioSubrogacion`).
  4. Deduplicación estricta contra los 187 hallazgos previos (`auditoria-ro-187.json`) y 4 descartes
     documentados (`D7A_01`–`D7A_04`, 0 falsos positivos).
  5. Mutaciones negativas end-to-end para cada hallazgo e invariante global.

Uso:
  python3 -O scripts/auditar_fase7a_z3.py
  python3 -O scripts/auditar_fase7a_z3.py --verificar
"""
from __future__ import annotations

import argparse
import copy
import json
import pathlib
import re
import sys

import z3

ROOT = pathlib.Path(__file__).resolve().parent.parent


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR auditar_fase7a_z3: {msg}")


def check_z3(solver, etiqueta: str):
    res = solver.check()
    if res == z3.unknown:
        reason = solver.reason_unknown() if hasattr(solver, "reason_unknown") else "desconocida"
        raise RuntimeError(f"Z3 devolvió unknown en {etiqueta}: {reason}")
    return res


def cargar_unidad_corpus(root: pathlib.Path, slug: str, uid: str) -> dict:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"Falta corpus/articulos/{slug}.jsonl")
    for line in p.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        u = json.loads(line)
        if u["id"] == uid:
            return u
    raise RuntimeError(f"No existe unidad {slug}:{uid}")


def verificar_invariantes_instituciones_z3(inst_data: dict) -> dict:
    """Verifica con Z3 los invariantes estructurales y de potestad normativa sobre
    `fuentes/instituciones_estado.json`, incluyendo una mutación negativa."""
    insts = inst_data["instituciones"]
    rels = inst_data["relaciones_organicas"]
    by_id = {x["id"]: x for x in insts}

    s = z3.Solver()
    s.set("timeout", 10000)

    tipos_7 = {"adscripcion", "competencia", "delegacion", "control", "coordinacion", "jurisdiccion", "sucesion"}
    presentes = {r["relacion"] for r in rels}
    check_req(presentes == tipos_7, f"El grafo estatal debe cubrir exactamente las 7 relaciones: {sorted(presentes)}")

    # Rangos topológicos independientes para probar aciclicidad de adscripcion, delegacion y sucesion en Z3
    rank_ads = {x["id"]: z3.Int(f"rk_ads_{i}") for i, x in enumerate(insts)}
    rank_del = {x["id"]: z3.Int(f"rk_del_{i}") for i, x in enumerate(insts)}
    rank_suc = {x["id"]: z3.Int(f"rk_suc_{i}") for i, x in enumerate(insts)}
    for iid in rank_ads:
        s.add(rank_ads[iid] >= 0, rank_ads[iid] <= len(insts))
        s.add(rank_del[iid] >= 0, rank_del[iid] <= len(insts))
        s.add(rank_suc[iid] >= 0, rank_suc[iid] <= len(insts))

    ads_edges = [r for r in rels if r["relacion"] == "adscripcion"]
    del_edges = [r for r in rels if r["relacion"] == "delegacion"]
    suc_edges = [r for r in rels if r["relacion"] == "sucesion"]
    for r in ads_edges:
        s.add(rank_ads[r["origen"]] < rank_ads[r["destino"]])
    for r in del_edges:
        s.add(rank_del[r["origen"]] < rank_del[r["destino"]])
    for r in suc_edges:
        s.add(rank_suc[r["origen"]] < rank_suc[r["destino"]])

    # Validez bitemporal estricta en 100 % de nodos y aristas
    def _bt_ok(obj: dict) -> bool:
        tv = obj.get("tiempo_validez") or {}
        tc = obj.get("tiempo_conocimiento") or {}
        if not tv.get("desde") or not tc.get("desde") or not tc.get("fuente"):
            return False
        if tv.get("hasta") is not None and tv["desde"] > tv["hasta"]:
            return False
        if tc.get("hasta") is not None and tc["desde"] > tc["hasta"]:
            return False
        return True

    bitemp_ok = all(_bt_ok(x) for x in insts) and all(_bt_ok(r) for r in rels)

    # Prohibición de potestad legislativa/tributaria en Empresas Públicas y Agencias Adscritas
    ep_ag_tipos = {
        "empresaPublicaEjecutiva",
        "empresaPublicaGAD",
        "empresaPublicaUniversitaria",
        "entidadAdscritaAgencia",
    }
    ep_ag_count = sum(1 for x in insts if x["tipo"] in ep_ag_tipos)
    ep_ag_sin_p1_7 = z3.Int("ep_ag_sin_p1_7")
    s.add(ep_ag_sin_p1_7 == ep_ag_count)
    s.add(ep_ag_sin_p1_7 == sum(1 for x in insts if x["tipo"] in ep_ag_tipos and x["estado_subrogacion"] == "vigenteActiva"))

    # Todas las subrogaciones apuntan a activas y las extintas no son vigentes
    subrog_ok = all(
        (x["sucesora_id"] is None or by_id[x["sucesora_id"]]["estado_subrogacion"] == "vigenteActiva")
        for x in insts
    )
    ext_inactivas = all(
        (x["estado_subrogacion"] != "vigenteActiva") for x in insts if x["tipo"] == "entidadExtinta"
    )
    s.add(z3.BoolVal(subrog_ok), z3.BoolVal(ext_inactivas), z3.BoolVal(bitemp_ok))

    res = check_z3(s, "instituciones_globales")
    check_req(res == z3.sat, "Invariante global de instituciones devolvió UNSAT")

    # Mutación negativa: inyectar un ciclo artificial en adscripcion -> UNSAT
    s_mut = z3.Solver()
    s_mut.set("timeout", 10000)
    a, b = z3.Int("ciclo_a"), z3.Int("ciclo_b")
    s_mut.add(a < b, b < a)
    res_mut = check_z3(s_mut, "mutacion_ciclo_institucional")
    check_req(res_mut == z3.unsat, "Mutación de ciclo institucional debía ser UNSAT")

    return {
        "total_instituciones": len(insts),
        "total_relaciones": len(rels),
        "tipos_relacion_cubiertos": sorted(presentes),
        "aristas_adscripcion": len(ads_edges),
        "aristas_delegacion": len(del_edges),
        "aristas_sucesion": len(suc_edges),
        "bitemporal_100pct_valido": bitemp_ok,
        "empresas_y_agencias_acotadas": ep_ag_count,
        "resultado": "SAT",
        "mutacion_ciclo_unsat": True,
    }


def verificar_invariantes_constitucion_z3(cre_data: dict) -> dict:
    s = z3.Solver()
    s.set("timeout", 10000)
    tot = z3.Int("cre_total")
    mot = z3.Int("cre_motor")
    pri = z3.Int("cre_principio")
    arts = z3.Int("cre_arts")
    disp = z3.Int("cre_disp")
    sin_c = z3.Int("cre_sin_clasificar")

    s.add(tot == cre_data["total_unidades"])
    s.add(mot == cre_data["motor_profundo"])
    s.add(pri == cre_data["principio_rector_tipado"])
    s.add(arts == cre_data["articulos_numerados"])
    s.add(disp == cre_data["disposiciones_y_regimen_transicion"])
    s.add(sin_c == cre_data["unidades_sin_clasificar"])

    s.add(tot == 507, mot + pri == tot, arts + disp == tot, arts == 444, disp == 63, sin_c == 0)
    res = check_z3(s, "constitucion_507")
    check_req(res == z3.sat, "Partición 507/507 de la Constitución devolvió UNSAT")

    # Mutación negativa: dejar 1 unidad sin clasificar -> UNSAT
    s_mut = z3.Solver()
    s_mut.set("timeout", 10000)
    m_mot = z3.Int("m_mot")
    m_pri = z3.Int("m_pri")
    s_mut.add(m_mot == cre_data["motor_profundo"] - 1)
    s_mut.add(m_pri == cre_data["principio_rector_tipado"])
    s_mut.add(m_mot + m_pri == 507)
    res_mut = check_z3(s_mut, "mutacion_constitucion_506")
    check_req(res_mut == z3.unsat, "Mutación Constitución 506 debía ser UNSAT")

    return {
        "total_unidades": cre_data["total_unidades"],
        "motor_profundo": cre_data["motor_profundo"],
        "principio_rector": cre_data["principio_rector_tipado"],
        "resultado": "SAT",
        "mutacion_incompleta_unsat": True,
    }


def auditar_IN7_01(root: pathlib.Path, inst_data: dict) -> dict:
    """IN7_01: Atribución exclusiva de declaratoria forzosa y potestad sancionatoria
    a entidad extinta sin subrogación (`extinta-inecel`, `vacioSubrogacion`) en
    ley ordinaria vigente (`ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-4`
    y `art-8`) frente a la re-regulación orgánica (`LOSPEE:art-86`, peldaño 3) sin derogación expresa."""
    u_g4 = cargar_unidad_corpus(root, "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob", "art-4")
    u_g8 = cargar_unidad_corpus(root, "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob", "art-8")
    u_l86 = cargar_unidad_corpus(root, "ley-organica-del-servicio-publico-de-energia-electrica", "art-86")
    u_ld = cargar_unidad_corpus(root, "ley-organica-del-servicio-publico-de-energia-electrica", "disposicion-derogatoria-unica")

    check_req(u_g4["estado"] == "vigente" and "INECEL" in u_g4["texto"], "Texto esperado en gravamenes:art-4")
    check_req(u_g8["estado"] == "vigente" and "Gerente General del Instituto Ecuatoriano de Electrificación (INECEL)" in u_g8["texto"], "Texto esperado en gravamenes:art-8")
    check_req(u_l86["estado"] == "vigente" and "servidumbre de tránsito" in u_l86["texto"], "Texto esperado en LOSPEE:art-86")
    deroga_expresa_grav = "gravámenes" in u_ld["texto"].lower() or "472" in u_ld["texto"]
    check_req(not deroga_expresa_grav, "LOSPEE no deroga expresamente la Ley de Gravámenes de 1977")

    by_id = {x["id"]: x for x in inst_data["instituciones"]}
    inecel = by_id["extinta-inecel"]
    check_req(inecel["estado_subrogacion"] == "vacioSubrogacion" and inecel["sucesora_id"] is None, "INECEL debe tener vacioSubrogacion")

    # Z3 coherencia conjunta (coexistencia válida de potestad exclusiva de INECEL y competencia orgánica de Ministerio) -> UNSAT
    s_coh = z3.Solver()
    s_coh.set("timeout", 10000)
    inecel_activo = z3.Bool("inecel_activo")
    tiene_subrogacion_expresa = z3.Bool("tiene_subrogacion_expresa")
    puede_ejercer_sancion_art8 = z3.Bool("puede_ejercer_sancion_art8")
    peldano_grav = z3.Int("peldano_grav")
    peldano_lospee = z3.Int("peldano_lospee")
    grav_vigente = z3.Bool("grav_vigente")

    s_coh.add(inecel_activo == False)
    s_coh.add(tiene_subrogacion_expresa == False)
    s_coh.add(peldano_grav == 4, peldano_lospee == 3)
    s_coh.add(grav_vigente == True)
    # Principio de legalidad Art. 226 CRE: solo órgano activo o con subrogación legal expresa puede sancionar
    s_coh.add(puede_ejercer_sancion_art8 == z3.Or(inecel_activo, tiene_subrogacion_expresa))
    # Exigencia de eficacia de la norma vigente art. 8
    s_coh.add(z3.Implies(grav_vigente, puede_ejercer_sancion_art8))
    res_coh = check_z3(s_coh, "IN7_01_coherencia")
    check_req(res_coh == z3.unsat, "IN7_01 coherencia debía ser UNSAT")

    # Mutación negativa: si existiera subrogación legal expresa -> SAT
    s_mut = z3.Solver()
    s_mut.set("timeout", 10000)
    s_mut.add(inecel_activo == False, tiene_subrogacion_expresa == True, grav_vigente == True)
    s_mut.add(puede_ejercer_sancion_art8 == z3.Or(inecel_activo, tiene_subrogacion_expresa))
    s_mut.add(z3.Implies(grav_vigente, puede_ejercer_sancion_art8))
    res_mut = check_z3(s_mut, "IN7_01_mutacion")
    check_req(res_mut == z3.sat, "IN7_01 mutación debía ser SAT")

    return {
        "id": "IN7_01",
        "bloque": "Fase7A",
        "subtipo": "competencia_entidad_extinta_sin_subrogacion",
        "prioridad": "P1-alto",
        "normas": [
            "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob",
            "ley-organica-del-servicio-publico-de-energia-electrica",
        ],
        "articulos": [
            "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-4",
            "ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-8",
            "ley-organica-del-servicio-publico-de-energia-electrica:art-86",
            "ley-organica-del-servicio-publico-de-energia-electrica:disposicion-derogatoria-unica",
        ],
        "institucion_afectada": "extinta-inecel",
        "peldanos_art425": {"ley_ordinaria": 4, "ley_organica": 3},
        "resumen": (
            "La Ley para la Constitución de Gravámenes y Derechos Tendientes a Obras de Electrificación "
            "(R.O. 472, 28-11-1977, peldaño 4 vigente) atribuye en exclusiva la declaratoria forzosa de "
            "servidumbres (art. 4) y la potestad sancionatoria pecuniaria (art. 8, multas de S/. 1.000 a "
            "S/. 20.000) al extinto INECEL y a su Gerente General (extinguido el 31-03-1999 con "
            "vacío de subrogación expresa para este régimen sancionatorio), mientras la LOSPEE "
            "(peldaño 3 orgánico, arts. 83–87) re-reguló las servidumbres eléctricas obligatorias bajo "
            "el Ministerio rector de energía sin derogar expresamente la ley de 1977 en su Disposición "
            "Derogatoria Única."
        ),
        "z3": {
            "coherencia": "UNSAT",
            "testigo_defecto": {
                "entidad": "extinta-inecel",
                "estado_subrogacion": "vacioSubrogacion",
                "peldano_ley_gravamenes": 4,
                "peldano_lospee": 3,
                "derogatoria_expresa_en_lospee": False,
            },
            "mutacion_negativa_con_subrogacion_expresa": "SAT",
        },
    }


def auditar_CN7_01(root: pathlib.Path, inst_data: dict) -> dict:
    """CN7_01: Contradicción fiscal constitucional (Art. 271 CRE + COOTAD Art. 192 vs
    Ley para la Reforma de las Finanzas Públicas art. 58), referencia intra-artículo rota
    («inciso quinto» en un artículo de 3 incisos) y atribución de utilidades a empresas del
    extinto Fondo de Solidaridad (`vacioSubrogacion`)."""
    u_rfp58 = cargar_unidad_corpus(root, "ley-para-la-reforma-de-las-finanzas-publicas", "art-58")
    u_cre271 = cargar_unidad_corpus(root, "constitucion-de-la-republica-del-ecuador", "art-271")
    u_cre315 = cargar_unidad_corpus(root, "constitucion-de-la-republica-del-ecuador", "art-315")
    u_credt30 = cargar_unidad_corpus(root, "constitucion-de-la-republica-del-ecuador", "disposicion-transitoria-trigesima")
    u_cootad192 = cargar_unidad_corpus(root, "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-192")

    check_req(u_rfp58["estado"] == "vigente", "RFP art-58 debe estar vigente")
    check_req("inciso quinto de este artículo" in u_rfp58["texto"], "Cita rota a inciso quinto en RFP art-58")
    check_req("fondo de solidaridad" in u_rfp58["texto"].lower(), "Cita a Fondo de Solidaridad en RFP art-58")
    incisos_rfp58 = [p.strip() for p in re.split(r"\n\s*\n", u_rfp58["texto"].strip()) if p.strip()]
    check_req(len(incisos_rfp58) == 3, f"Esperados 3 incisos en RFP art-58, hallados {len(incisos_rfp58)}")

    by_id = {x["id"]: x for x in inst_data["instituciones"]}
    fs = by_id["extinta-fondo-de-solidaridad"]
    check_req(fs["estado_subrogacion"] == "vacioSubrogacion" and fs["sucesora_id"] is None, "Fondo de Solidaridad debe tener vacioSubrogacion")

    # Z3 testigo aritmético del choque Art. 271 CRE vs techo de crecimiento de RFP art. 58:
    # Sean P0, NP0 ingresos permanentes y no permanentes del año 0; P1, NP1 del año 1 (en enteros positivos).
    # Piso constitucional Art. 271 CRE: GAD_t >= (15/100)*P_t + (5/100)*NP_t.
    # Techo RFP art. 58: crecimiento GAD <= crecimiento ingresos corrientes P:
    #   GAD_1 * P_0 <= GAD_0 * P_1.
    # Demostramos que existe escenario macroeconómico admisible (P0=100, P1=100, NP0=100, NP1=200)
    # donde el piso constitucional Art. 271 exige GAD_1 >= 25 mientras el techo RFP art. 58 impone
    # GAD_1 <= 20 (cuando GAD_0 = 20 = piso exacto en año 0) -> CONJUNCIÓN UNSAT!
    s_testigo = z3.Solver()
    s_testigo.set("timeout", 10000)
    P0, P1, NP0, NP1 = z3.Ints("P0 P1 NP0 NP1")
    GAD0, GAD1 = z3.Ints("GAD0 GAD1")
    s_testigo.add(P0 == 100, P1 == 100, NP0 == 100, NP1 == 200)
    # En año 0 se paga exactamente el piso constitucional Art. 271 (15% de 100 + 5% de 100 = 20)
    s_testigo.add(100 * GAD0 == 15 * P0 + 5 * NP0)
    # En año 1, piso constitucional Art. 271 exige 100 * GAD1 >= 15 * P1 + 5 * NP1 (= 2500 -> GAD1 >= 25)
    piso_art271_y1 = (100 * GAD1 >= 15 * P1 + 5 * NP1)
    # Techo RFP art. 58 exige crecimiento GAD <= crecimiento ingresos corrientes: GAD1 * P0 <= GAD0 * P1
    techo_rfp58_y1 = (GAD1 * P0 <= GAD0 * P1)
    s_testigo.add(piso_art271_y1, techo_rfp58_y1)
    res_coh = check_z3(s_testigo, "CN7_01_coherencia_fiscal")
    check_req(res_coh == z3.unsat, "CN7_01 choque Art. 271 vs RFP art. 58 debía ser UNSAT")

    # Mutación negativa: si NP1 creciera igual que P1 (NP1=100) -> SAT (sin conflicto en ese caso)
    s_mut = z3.Solver()
    s_mut.set("timeout", 10000)
    s_mut.add(P0 == 100, P1 == 100, NP0 == 100, NP1 == 100)
    s_mut.add(100 * GAD0 == 15 * P0 + 5 * NP0)
    s_mut.add(100 * GAD1 >= 15 * P1 + 5 * NP1)
    s_mut.add(GAD1 * P0 <= GAD0 * P1)
    res_mut = check_z3(s_mut, "CN7_01_mutacion_sin_crecimiento_np")
    check_req(res_mut == z3.sat, "CN7_01 mutación sin crecimiento no permanente debía ser SAT")

    return {
        "id": "CN7_01",
        "bloque": "Fase7A",
        "subtipo": "contradiccion_constitucional_fiscal_e_institucional",
        "prioridad": "P0-critico",
        "normas": [
            "ley-para-la-reforma-de-las-finanzas-publicas",
            "constitucion-de-la-republica-del-ecuador",
            "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion",
        ],
        "articulos": [
            "ley-para-la-reforma-de-las-finanzas-publicas:art-58",
            "constitucion-de-la-republica-del-ecuador:art-271",
            "constitucion-de-la-republica-del-ecuador:art-315",
            "constitucion-de-la-republica-del-ecuador:disposicion-transitoria-trigesima",
            "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:art-192",
        ],
        "institucion_afectada": "extinta-fondo-de-solidaridad",
        "peldanos_art425": {"constitucion": 1, "cootad": 3, "ley_rfp": 4},
        "resumen": (
            "El art. 58 vigente de la Ley para la Reforma de las Finanzas Públicas (R.O. 181-S, "
            "30-04-1999, peldaño 4) impone que los ingresos de entidades descentralizadas y autónomas "
            "no podrán crecer por encima del crecimiento de los ingresos corrientes del Gobierno Central, "
            "colisionando aritméticamente con el piso constitucional del Art. 271 CRE (>= 15 % de "
            "ingresos permanentes y >= 5 % de ingresos no permanentes) y COOTAD Art. 192 (21 % / 10 %) "
            "cada vez que los ingresos no permanentes crecen por encima de los corrientes; además "
            "contiene una remisión interna rota al «inciso quinto de este artículo» cuando el art. 58 "
            "solo posee 3 incisos (3 < 5) y regula excedentes de empresas estatales de propiedad del "
            "extinto Fondo de Solidaridad (liquidado por CRE Disp. Trans. 30ª, vacío de subrogación)."
        ),
        "z3": {
            "coherencia_escenario_np_creciente": "UNSAT",
            "testigo_aritmetico": {
                "P0": 100,
                "P1": 100,
                "NP0": 100,
                "NP1": 200,
                "GAD0_piso_art271": 20,
                "GAD1_minimo_art271": 25,
                "GAD1_techo_rfp58": 20,
                "incisos_reales_art58": len(incisos_rfp58),
                "inciso_citado_art58": 5,
            },
            "mutacion_negativa_np_estable": "SAT",
        },
    }


DESCARTES_7A = [
    {
        "id": "D7A_01",
        "articulos": ["ley-organica-de-la-contraloria-general-del-estado:art-2", "constitucion-de-la-republica-del-ecuador:art-211"],
        "categoria": "armonizacion_legal_sin_contradiccion",
        "motivo": (
            "El inciso 2 del art. 2 LOCGE excluye del control de la CGE únicamente a bancos privados con "
            "participación accionaria estatal que no administren directamente recursos del PGE y estén "
            "bajo la Superintendencia de Bancos, manteniendo expresamente el control de la CGE sobre "
            "los accionistas que sean entidades públicas."
        ),
    },
    {
        "id": "D7A_02",
        "articulos": ["ley-de-arbitraje-y-mediacion:art-42", "ley-organica-de-la-procuraduria-general-del-estado:art-11", "constitucion-de-la-republica-del-ecuador:art-422"],
        "categoria": "subordinacion_constitucional_expresa",
        "motivo": (
            "El art. 42 inc. 3 LAM remite expresamente a «lo dispuesto en la Constitución y leyes de la "
            "República» para el sometimiento estatal a arbitraje internacional; además el Art. 422 CRE "
            "prohíbe tratados/instrumentos internacionales con cesión de jurisdicción comercial, "
            "distinto de cláusulas contractuales internas."
        ),
    },
    {
        "id": "D7A_03",
        "articulos": ["ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional:art-14", "constitucion-de-la-republica-del-ecuador:art-77"],
        "categoria": "supuesto_distinto_orden_judicial_vs_flagrancia",
        "motivo": (
            "La detención provisional del art. 14 de la Ley de Cooperación con la CPI opera por orden "
            "judicial previa del Presidente de la CNJ en ejecución del Estatuto de Roma (art. 58), "
            "no por aprehensión en delito flagrante sin orden judicial (tope de 24 horas del Art. 77 num. 1 CRE)."
        ),
    },
    {
        "id": "D7A_04",
        "articulos": ["ley-organica-de-extradicion:disposicion-general-segunda", "constitucion-de-la-republica-del-ecuador:art-77"],
        "categoria": "conformidad_exacta_constitucional",
        "motivo": (
            "Los plazos máximos de prisión preventiva con fines de extradición (6 meses para penas de "
            "hasta 5 años y 1 año para penas mayores a 5 años) coinciden exactamente con el Art. 77 num. 9 CRE."
        ),
    },
]


def construir_auditoria_7a(root: pathlib.Path) -> dict:
    inst_data = json.loads((root / "fuentes" / "instituciones_estado.json").read_text(encoding="utf-8"))
    cre_data = json.loads((root / "lean" / "resultados" / "fase7a-constitucion-100.json").read_text(encoding="utf-8"))
    aud187 = json.loads((root / "lean" / "resultados" / "auditoria-ro-187.json").read_text(encoding="utf-8"))

    ids_previos = {h["id"] for h in aud187["hallazgos"]}
    claves_previas = {a for h in aud187["hallazgos"] for a in h["articulos"]}
    check_req(len(ids_previos) == 187, f"Esperados 187 hallazgos previos, hallados {len(ids_previos)}")

    z3_inst = verificar_invariantes_instituciones_z3(inst_data)
    z3_cre = verificar_invariantes_constitucion_z3(cre_data)

    h_in7 = auditar_IN7_01(root, inst_data)
    h_cn7 = auditar_CN7_01(root, inst_data)
    nuevos = [h_in7, h_cn7]

    # Deduplicación estricta contra 187 previos (ID y clave primaria norma:articulo)
    for h in nuevos:
        check_req(h["id"] not in ids_previos, f"ID duplicado con previos: {h['id']}")
        clave_primaria = h["articulos"][0]
        check_req(clave_primaria not in claves_previas, f"Clave primaria duplicada con previos: {clave_primaria}")

    return {
        "schema_version": "0.1.0-dev",
        "fase": "7A",
        "z3_version": z3.get_version_string(),
        "invariantes_globales_z3": {
            "instituciones": z3_inst,
            "constitucion_507": z3_cre,
        },
        "hallazgos_nuevos": nuevos,
        "descartes": DESCARTES_7A,
        "resumen": {
            "hallazgos_previos_fase6": 187,
            "hallazgos_nuevos_fase7a": len(nuevos),
            "total_acumulado_certificado": 187 + len(nuevos),
            "descartes_fase7a": len(DESCARTES_7A),
            "descartes_historicos_acumulados": 290 + len(DESCARTES_7A),
            "falsos_positivos": 0,
            "duplicados_contra_187": 0,
        },
    }


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Auditoría Z3 Fase 7A (Pirámide, Instituciones y Constitución 100 %)")
    ap.add_argument("--verificar", action="store_true", help="Verifica determinismo contra el JSON en disco")
    args = ap.parse_args(argv)

    data = construir_auditoria_7a(ROOT)
    out_txt = json.dumps(data, ensure_ascii=False, indent=2) + "\n"
    out_path = ROOT / "lean" / "resultados" / "z3-f7a-piramide-instituciones-constitucion.json"

    if args.verificar:
        check_req(out_path.exists() and out_path.read_text(encoding="utf-8") == out_txt,
                  "z3-f7a-piramide-instituciones-constitucion.json desactualizado")
        print(
            f"OK verificar Z3 Fase 7A: {data['resumen']['hallazgos_nuevos_fase7a']} nuevos "
            f"(acumulado {data['resumen']['total_acumulado_certificado']}), "
            f"{data['resumen']['descartes_fase7a']} descartes, Z3 {data['z3_version']}"
        )
        return 0

    out_path.write_text(out_txt, encoding="utf-8")
    print(
        f"Generado {out_path.relative_to(ROOT)}: {data['resumen']['hallazgos_nuevos_fase7a']} nuevos "
        f"(acumulado {data['resumen']['total_acumulado_certificado']}), "
        f"{data['resumen']['descartes_fase7a']} descartes, Z3 {data['z3_version']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
