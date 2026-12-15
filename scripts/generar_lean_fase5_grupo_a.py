#!/usr/bin/env python3
"""Generador determinista del Bloque 5C (Cierre 100 % Grupo A en Lean 4 + pruebas + informe).

Construye y verifica byte a byte:
  - `lean/resultados/fase5c-grupo-a.json` (`--etapa-json`)
  - `lean/LeyesEc/Fase5/GrupoACierre/Base5C.lean`
  - `lean/LeyesEc/Fase5/GrupoACierre/A1GrupoA.lean` (12 leyes + GA01)
  - `lean/LeyesEc/Fase5/GrupoACierre/A3GrupoA.lean` (1 ley)
  - `lean/LeyesEc/Fase5/GrupoACierre/A4GrupoA.lean` (11 leyes)
  - `lean/LeyesEc/Fase5/GrupoACierre/A5GrupoA.lean` (4 leyes + discontinuidad descriptiva D5C_11)
  - `lean/LeyesEc/Fase5/GrupoACierre/A6GrupoA.lean` (10 leyes)
  - `lean/LeyesEc/Fase5/GrupoACierre/GrupoACierre.lean`
  - Agregadores compartidos de Fase 5 (`lean/LeyesEc/Fase5.lean`, `lean/pruebas/fase5-axiomas.lean`,
    `lean/pruebas/fase5-control.lean`) preservando 100 % de Fase 5A y Fase 5B.
  - 24 pruebas sembradas negativas aisladas `lean/pruebas/sembrada-fase5c-*.lean`.
  - `informes/fase5c-grupo-a-completo.md` (Markdown puro, 0 HTML).

Garantías:
  - 0 `sorry`, 0 `axiom`, 0 `native_decide`, 0 `ast.Assert` (ejecutable bajo `python3 -O`).
  - 0 bytes modificados en artefactos congelados de A1–A6, Fase 4A–4D, Fase 5A, Fase 5B e informe maestro.
  - Cierre estructural probado en kernel `81/81 = 100 %` del Grupo A (`43` en 4D + `38` en 5C),
    `0` solape con las 146 leyes profundas previas (`146 + 38 = 184`), `0` solape de anclas,
    `100 %` anclas `.vigente` verificadas en kernel, `0` definiciones/funciones huérfanas y
    separación explícita entre hallazgos certificados (`GA01`, acumulado `152 + 1 = 153`) y
    descartes conservadores (`D5C_01`–`D5C_11`).

Uso:
  python3 -O scripts/generar_lean_fase5_grupo_a.py --etapa-json
  python3 -O scripts/generar_lean_fase5_grupo_a.py --etapa-lean
  python3 -O scripts/generar_lean_fase5_grupo_a.py --verificar
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(msg)


def calcular_huella_articulos_420(root: pathlib.Path, slugs: list[str]) -> str:
    h = hashlib.sha256()
    for slug in sorted(slugs):
        h.update(slug.encode("utf-8"))
        h.update(b"\0")
        h.update((root / "corpus" / "articulos" / f"{slug}.jsonl").read_bytes())
        h.update(b"\0")
    return h.hexdigest()[:12]


def mapear_shards_corpus(root: pathlib.Path) -> dict[str, str]:
    shards: dict[str, str] = {}
    for p in sorted((root / "lean" / "LeyesEc" / "Corpus").glob("C*.lean")):
        mod = f"LeyesEc.Corpus.{p.stem}"
        for m in re.finditer(r"(?m)^(?:noncomputable\s+)?def\s+«([^»]+)»\s*:\s*Norma", p.read_text(encoding="utf-8")):
            shards[m.group(1)] = mod
    check_req(len(shards) == 420, f"Shards corpus incompletos: {len(shards)} != 420")
    return shards


def cargar_indices_y_estados(root: pathlib.Path, slug: str) -> dict[str, tuple[int, str]]:
    p = root / "corpus" / "articulos" / f"{slug}.jsonl"
    check_req(p.exists(), f"Falta {p}")
    out: dict[str, tuple[int, str]] = {}
    for idx, line in enumerate(p.read_text(encoding="utf-8").splitlines()):
        if not line.strip():
            continue
        u = json.loads(line)
        out[u["id"]] = (idx, u["estado"])
    return out


# Plan exacto de las 38 leyes pendientes del Grupo A (12 A1 + 1 A3 + 11 A4 + 4 A5 + 10 A6 = 38)
SPEC_AREAS_5C: tuple[dict, ...] = (
    {
        "area": "A1",
        "modulo": "A1GrupoA",
        "nombre": "Tributario, Financiero y Monetario",
        "leyes": (
            (
                "ley-de-reforma-tributaria",
                ["art-6", "art-7", "art-9", "art-61", "art-62"],
                [
                    "reformaTributariaVehiculoExencionYRebaja",
                    "reformaTributariaEsRemisionRotaArt62",
                    "reformaTributariaTopeCompensacionArt62",
                ],
            ),
            (
                "ley-de-regulacion-del-costo-maximo-efectivo-del-credito",
                ["art-5", "art-12", "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"],
                ["costoMaximoCreditoReposicionYPlazos", "costoMaximoCreditoTasaValida"],
            ),
            (
                "ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud",
                ["art-4", "art-7", "art-12", "art-18", "disposicion-transitoria-segunda"],
                [
                    "incentivosResidenciaFiscalArt4",
                    "incentivosExoneracionIndustriaBasicaAnios",
                    "incentivosTarifaSociedadesHistorica2014Art18",
                ],
            ),
            (
                "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2",
                ["art-3", "art-4", "art-5", "art-6", "art-7", "art-16"],
                ["solidaridadMesesRemuneracionArt3", "solidaridadMultaMoraMensualQ", "solidaridadCuotaManoObra75"],
            ),
            (
                "ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador",
                [
                    "art-3",
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-octava",
                    "disposicion-transitoria-decima-quinta",
                    "disposicion-transitoria-vigesima-tercera",
                ],
                ["alivioSeguroDesempleoElegible", "alivioPlanPagosSriValido"],
            ),
            (
                "ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999",
                ["art-9", "art-13", "art-14", "disposicion-general-quinta"],
                ["crisisBancariaPagoAcreenciaTope75k", "crisisBancariaSancionFiduciaria"],
            ),
            (
                "ley-organica-para-el-equilibrio-de-las-finanzas-publicas",
                [
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-quinta",
                    "disposicion-transitoria-sexta",
                    "disposicion-transitoria-duodecima",
                ],
                ["equilibrioRemisionInteresesCgePct", "equilibrioRebajaIceVehiculo30k"],
            ),
            (
                "ley-organica-para-el-fomento-productivo-atraccion-de-inversiones",
                ["art-2", "art-5", "art-14", "disposicion-general-novena"],
                ["fomentoReduccionIessPct", "fomentoFacilidadesSubsistentes"],
            ),
            (
                "ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento",
                [
                    "disposicion-general-decima",
                    "disposicion-transitoria-octava",
                    "disposicion-transitoria-novena",
                    "disposicion-transitoria-decima-cuarta",
                ],
                ["reactivacionPlanPagosRangoSbu", "reactivacionRebajaTierrasRuralesTope"],
            ),
            (
                "ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p",
                ["art-3", "art-5", "art-6", "art-7", "art-11", "art-15", "art-16"],
                ["reestructuracionPlazoYTasa5Pct", "reestructuracionReactivaCoactiva6m", "reestructuracionVinculado25k"],
            ),
            (
                "ley-para-la-reforma-de-las-finanzas-publicas",
                ["art-41", "art-46", "art-48", "disposicion-general-quinta", "disposicion-transitoria-sexta"],
                ["finanzasPublicasMultaPatrimonio3Pct", "finanzasPublicasTransferencia10Pct"],
            ),
            (
                "ley-para-la-transformacion-economica-del-ecuador-ley-trole-i",
                [
                    "disposicion-general-sexta",
                    "disposicion-general-decima-tercera",
                    "disposicion-general-decima-quinta",
                    "disposicion-transitoria-decima-quinta",
                ],
                ["troleLimiteVentaSectorPrivado51", "troleTasasInteresDolarYNoCongelacion"],
            ),
        ),
    },
    {
        "area": "A3",
        "modulo": "A3GrupoA",
        "nombre": "Societario, Mercantil y Civil",
        "leyes": (
            (
                "ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador",
                [
                    "art-7",
                    "disposicion-reformatoria-sexta",
                    "disposicion-transitoria-primera",
                    "disposicion-transitoria-quinta",
                    "disposicion-transitoria-novena",
                ],
                ["mujeresEmprendedorasReporteCrediticioValido", "mujeresEmprendedorasPlazosImplementacion"],
            ),
        ),
    },
    {
        "area": "A4",
        "modulo": "A4GrupoA",
        "nombre": "Procesal, Penal y Administrativo",
        "leyes": (
            (
                "ley-de-la-comision-de-control-civico-de-la-corrupcion",
                ["art-10", "art-15", "art-16", "art-19", "art-20", "art-21"],
                ["ccccSuspensionPorCausalDestitucion", "ccccTerminosHabilesProcesoDisciplinario"],
            ),
            (
                "ley-de-seguridad-publica-y-del-estado",
                ["art-19", "art-20", "art-31", "art-40"],
                [
                    "seguridadPublicaDesclasificacionAnios",
                    "seguridadPublicaOperacionEncubiertaPlazo",
                    "seguridadPublicaNotificacionExcepcion48h",
                ],
            ),
            (
                "ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion",
                ["art-18", "art-20", "art-67", "art-71", "art-81", "art-96", "art-101"],
                [
                    "servicioMilitarAnticipoYDiferimiento",
                    "servicioMilitarSueldoReservaPct",
                    "servicioMilitarLicenciaFinal55",
                    "servicioMilitarRetornoExterior30d",
                ],
            ),
            (
                "ley-de-situacion-militar-y-ascenso",
                ["art-22", "art-31", "art-36", "art-37", "art-97"],
                ["situacionMilitarDisponibilidadYVacante", "situacionMilitarSeleccionMerito"],
            ),
            (
                "ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional",
                ["art-27", "art-31", "art-73"],
                ["situacionPolicialVacanteYTransitoria", "situacionPolicialGarantiaPermitida"],
            ),
            (
                "ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes",
                [
                    "art-40",
                    "art-42",
                    "disposicion-transitoria-primera",
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-tercera",
                ],
                ["trataAcogimientoVoluntarioAdultos", "trataPlazosReglamentoYPlan"],
            ),
            (
                "ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex",
                ["art-22", "art-23", "art-47", "disposicion-transitoria-primera", "disposicion-transitoria-tercera"],
                ["desaparecidasBusquedaNoConcluye", "desaparecidasEntregaInformacion5d"],
            ),
            (
                "ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional",
                ["art-11", "art-14", "art-15", "art-17", "art-20"],
                ["cpiDetencionYEntregaPlazos", "cpiAterrizajeImprevistoDetencionValida"],
            ),
            (
                "ley-organica-de-inteligencia",
                ["art-12", "art-17", "art-39", "art-57", "disposicion-transitoria-unica"],
                ["inteligenciaRequisitosMaximaAutoridad", "inteligenciaInterrupcionPrescripcion"],
            ),
            (
                "ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport",
                ["art-5", "art-12", "disposicion-general-segunda", "disposicion-transitoria-primera"],
                ["violenciaDeporteClasificarAsistencia", "violenciaDeporteAutoridadPlan"],
            ),
            (
                "ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional",
                ["art-9", "art-10", "art-12", "art-16"],
                ["apoyoFfaaRenovacionValida", "apoyoFfaaPlazosCosepeYCese"],
            ),
        ),
    },
    {
        "area": "A5",
        "modulo": "A5GrupoA",
        "nombre": "Constitucional, Territorial y Derechos",
        "leyes": (
            (
                "ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero",
                ["art-4", "art-15", "disposicion-transitoria-tercera", "disposicion-transitoria-decima-segunda"],
                ["femicidioExencionTasasArt4", "femicidioCreditoPreferenteArt15", "femicidioPlazosRegistroYReglamento"],
            ),
            (
                "ley-organica-de-hogares-de-proteccion-social",
                ["art-8", "art-11", "art-24", "art-25", "art-27", "art-40"],
                [
                    "hogaresEnDominioSistemaC",
                    "hogaresEnRangoDescritoArts25y27",
                    "hogaresSistemaCEstablecimiento",
                    "hogaresDirectorGeneralRequisitos",
                ],
            ),
            (
                "ley-organica-para-la-accion-voluntaria",
                ["art-9", "art-17", "art-20", "disposicion-transitoria-unica"],
                ["voluntariadoEdadAdolescenteArt9", "voluntariadoPermisoCapacitacion4d"],
            ),
            (
                "ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co",
                ["art-22", "art-24", "art-25", "art-27", "art-33", "art-63", "art-69"],
                ["inmunidadesTopeVehiculoUsd", "inmunidadesFraccionDerechosVenta", "inmunidadesPrimeraInstalacion120d"],
            ),
        ),
    },
    {
        "area": "A6",
        "modulo": "A6GrupoA",
        "nombre": "Sectorial Económico y Social",
        "leyes": (
            (
                "ley-de-produccion-importacion-comercializacion-y-expendio-de-me",
                ["art-14", "art-16", "art-21", "art-23", "art-24", "art-26"],
                ["medicamentosGenericosExpiracionSectorPublico", "medicamentosGenericosSancionArt23"],
            ),
            (
                "ley-organica-de-extincion-de-universidades-y-escuelas-politecnica",
                ["art-3", "art-4", "art-12", "disposicion-transitoria-primera"],
                ["extincionUniversidadesPlazosFideicomiso", "extincionUniversidadesAcreenciaExtinguible"],
            ),
            (
                "ley-organica-para-el-fortalecimiento-de-las-actividades-turistica",
                [
                    "art-13",
                    "disposicion-general-primera",
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-sexta",
                    "disposicion-transitoria-novena",
                ],
                ["fortalecimientoTurismoTasaCombustibleAviacion", "fortalecimientoTurismoIvaFeriado8Pct"],
            ),
            (
                "ley-organica-para-el-fortalecimiento-de-las-areas-protegidas",
                [
                    "art-4",
                    "disposicion-general-primera",
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-tercera",
                    "disposicion-transitoria-cuarta",
                ],
                ["areasProtegidasNoPrivatizacionYPlazos"],
            ),
            (
                "ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia",
                ["art-5", "art-7", "art-10", "art-14"],
                ["mineriaPatenteConservacion", "mineriaExploracion15AniosYRegalia"],
            ),
            (
                "ley-organica-para-la-atencion-integral-del-cancer",
                ["art-5", "art-6", "art-51", "disposicion-transitoria-primera"],
                ["cancerDerechoOlvidoOncologico", "cancerRegistroCondicionalValido"],
            ),
            (
                "ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion",
                [
                    "art-11",
                    "disposicion-transitoria-primera",
                    "disposicion-transitoria-segunda",
                    "disposicion-transitoria-cuarta",
                    "disposicion-transitoria-decima-segunda",
                ],
                ["formacionDualRegimenAcademicoYPlazos"],
            ),
            (
                "ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador",
                ["art-11", "art-13", "disposicion-general-primera", "disposicion-transitoria-unica"],
                ["malnutricionPaquetePriorizadoElegible"],
            ),
            (
                "ley-para-formulacion-fabricacion-importacion-comercializacion",
                ["art-14", "art-15", "art-16", "art-31", "art-33"],
                ["plaguicidasRequisitosYTasasSbu", "plaguicidasMultaSbuValida"],
            ),
            (
                "ley-para-la-concesion-de-la-loteria-del-futbol",
                ["art-12", "art-14", "art-15", "art-16", "art-17"],
                ["loteriaFutbolComisionYPremiosMinimos", "loteriaFutbolRepartoExacto100"],
            ),
        ),
    },
)


def construir_json_fase5c(root: pathlib.Path) -> dict:
    normas = [
        json.loads(l)
        for l in (root / "corpus" / "normas.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    normas_by_slug = {n["slug"]: n for n in normas}
    huella = hashlib.sha256((root / "corpus" / "normas.jsonl").read_bytes()).hexdigest()[:12]
    huella_420 = calcular_huella_articulos_420(root, [n["slug"] for n in normas])

    d4d = json.loads((root / "lean" / "resultados" / "fase4d-leyes-restantes.json").read_text(encoding="utf-8"))
    cat_329 = d4d["triage_329"]["catalogo_329"]
    grupo_a_81 = [x for x in cat_329 if x["grupo_triage"] == "A"]
    grupo_a_43_4d = [x["slug"] for x in grupo_a_81 if x["profundizada_en_4d"]]
    pend_38 = [x for x in grupo_a_81 if not x["profundizada_en_4d"]]
    pend_by_slug = {x["slug"]: x for x in pend_38}

    check_req(len(grupo_a_81) == 81, f"Grupo A esperado 81, obtenido {len(grupo_a_81)}")
    check_req(len(grupo_a_43_4d) == 43, f"Grupo A en 4D esperado 43, obtenido {len(grupo_a_43_4d)}")
    check_req(len(pend_38) == 38, f"Pendientes Grupo A esperadas 38, obtenidas {len(pend_38)}")

    slugs_4d_55 = {
        ley["slug"] for area_obj in d4d["por_area_4d"] for ley in area_obj["leyes"]
    }
    check_req(len(slugs_4d_55) == 55, f"Esperadas 55 leyes 4D, obtenidas {len(slugs_4d_55)}")
    slugs_329 = {x["slug"] for x in cat_329}
    slugs_91 = sorted(set(normas_by_slug.keys()) - slugs_329)
    check_req(len(slugs_91) == 91, f"Esperadas 91 leyes A1-A6 previas, obtenidas {len(slugs_91)}")
    slugs_146_previas = set(slugs_91) | slugs_4d_55
    check_req(len(slugs_146_previas) == 146, f"Esperadas 146 leyes profundas previas, obtenidas {len(slugs_146_previas)}")

    anclas_previas_4cd: set[tuple[str, str]] = set()
    for area_obj in d4d["por_area_4d"]:
        for ley in area_obj["leyes"]:
            for aid in ley["anclas"]:
                anclas_previas_4cd.add((ley["slug"], aid))
    d4c = json.loads((root / "lean" / "resultados" / "fase4c-codigos-profundo.json").read_text(encoding="utf-8"))
    for cod in d4c.get("codigos", []):
        for aid in cod.get("anclas_nuevas", []):
            anclas_previas_4cd.add((cod["slug"], aid))

    shards = mapear_shards_corpus(root)

    por_area_out: list[dict] = []
    todos_slugs_spec: list[str] = []
    todas_anclas_5c: list[tuple[str, str]] = []
    todas_funciones_5c: list[str] = []

    for area_spec in SPEC_AREAS_5C:
        area_id = area_spec["area"]
        leyes_out: list[dict] = []
        anclas_area = 0
        for slug, anclas_ids, funcs in area_spec["leyes"]:
            check_req(slug in pend_by_slug, f"Slug no pertenece a las 38 pendientes Grupo A: {slug}")
            check_req(pend_by_slug[slug]["area"] == area_id, f"Área incoherente para {slug}")
            check_req(slug not in slugs_146_previas, f"Solape con 146 leyes previas: {slug}")
            check_req(slug not in todos_slugs_spec, f"Slug duplicado en SPEC_AREAS_5C: {slug}")
            todos_slugs_spec.append(slug)

            idx_map = cargar_indices_y_estados(root, slug)
            anclas_det: list[dict] = []
            seen_a: set[str] = set()
            for aid in anclas_ids:
                check_req(aid in idx_map, f"Ancla inexistente en corpus: {slug}:{aid}")
                idx_u, est_u = idx_map[aid]
                check_req(est_u == "vigente", f"Ancla no vigente en corpus: {slug}:{aid} ({est_u})")
                check_req(aid not in seen_a, f"Ancla duplicada en {slug}: {aid}")
                check_req((slug, aid) not in anclas_previas_4cd, f"Solape de ancla con 4C/4D: {slug}:{aid}")
                seen_a.add(aid)
                todas_anclas_5c.append((slug, aid))
                anclas_det.append({"articulo_id": aid, "indice_corpus": idx_u, "estado": est_u})
            anclas_area += len(anclas_det)
            todas_funciones_5c.extend(funcs)
            leyes_out.append({
                "slug": slug,
                "titulo": normas_by_slug[slug]["titulo"],
                "shard_lean": shards[slug],
                "total_vigentes": pend_by_slug[slug]["total_vigentes"],
                "ejecutables": pend_by_slug[slug]["ejecutables"],
                "anclas": anclas_ids,
                "anclas_detalle": anclas_det,
                "funciones_dominio": funcs,
            })
        por_area_out.append({
            "area": area_id,
            "modulo": area_spec["modulo"],
            "nombre": area_spec["nombre"],
            "total_leyes": len(leyes_out),
            "total_anclas": anclas_area,
            "leyes": leyes_out,
        })

    check_req(
        set(todos_slugs_spec) == set(pend_by_slug.keys()) and len(todos_slugs_spec) == 38,
        f"Desajuste exacto con las 38 leyes pendientes Grupo A: faltan={set(pend_by_slug.keys()) - set(todos_slugs_spec)}",
    )
    check_req(len(todas_funciones_5c) == len(set(todas_funciones_5c)), "Nombres de funciones de dominio duplicados")

    h_38 = hashlib.sha256("\n".join(sorted(todos_slugs_spec)).encode("utf-8")).hexdigest()[:12]

    return {
        "fase": "5C",
        "huella_corpus": huella,
        "huella_articulos_420": huella_420,
        "huella_38_leyes": h_38,
        "trazabilidad_epistemica": {
            "extraido_en_vivo_desde_corpus": [
                "catalogo_grupo_a_81 y diferencial exacto 43 (4D) + 38 (5C) desde fase4d-leyes-restantes.json",
                "183 anclas .vigente con indice exacto verificadas contra corpus/articulos/*.jsonl y LeyesEc.Corpus",
                "parametros Z3 en vivo para GA01, LP5C_01..LP5C_10 y D5C_01..D5C_11 con mutaciones textuales",
            ],
            "formalizacion_manual_lean4": [
                "funciones ejecutables de dominio en A1GrupoA, A3GrupoA, A4GrupoA, A5GrupoA y A6GrupoA",
                "abstencion explicita .indeterminadoL4 en remisiones reglamentarias, discrecionalidad y mundo abierto",
            ],
            "hipotesis_y_alcance_del_modelo": [
                "incentivosTarifaSociedadesHistorica2014Art18 modela el texto historico de la reforma 2014 (el texto consolidado posterior en LRTI art. 37 fija tarifa general 25 %)",
                "ley-de-seguridad-publica-y-del-estado arts. 19 y 20 conviven con referencias moduladas (auto 86-25-IN) en ley-organica-de-inteligencia",
                "ley-organica-de-hogares-de-proteccion-social arts. 24, 25 y 27 se modelan con abstencion .indeterminadoL4 en 17 y 18 (D5C_11) por clausula abierta del art. 24 y art. 3",
                "fortalecimientoTurismoTasaCombustibleAviacion aplica la convencion base 2024 = 5 % con reduccion anual de 1 pp hasta 0 % en 2029",
            ],
        },
        "totales": {
            "grupo_a_total": 81,
            "grupo_a_profundizadas_4d": 43,
            "grupo_a_profundizadas_5c": len(todos_slugs_spec),
            "grupo_a_cobertura_pct": 100.0,
            "leyes_profundas_previas": 146,
            "leyes_profundas_acumuladas": 146 + len(todos_slugs_spec),
            "solape_con_146_previas": 0,
            "solape_anclas_con_previas": 0,
            "modulos_lean_nuevos": 7,
            "anclas_nuevas_5c": len(todas_anclas_5c),
            "anclas_profundas_acumuladas": 1126 + len(todas_anclas_5c),
            "funciones_dominio_5c": len(todas_funciones_5c),
        },
        "catalogo_grupo_a_81": sorted(x["slug"] for x in grupo_a_81),
        "grupo_a_43_en_4d": sorted(grupo_a_43_4d),
        "grupo_a_38_en_5c": todos_slugs_spec,
        "por_area_5c": por_area_out,
    }


# ===========================================================================
# 2. Generación de módulos Lean 4 (`lean/LeyesEc/Fase5/GrupoACierre/`)
# ===========================================================================

def _lean_list_str(items: list[str]) -> str:
    return "[" + ", ".join(json.dumps(s, ensure_ascii=False) for s in items) + "]"


def _lean_anclas_list(anclas_det: list[dict]) -> str:
    parts = [f'({json.dumps(a["articulo_id"], ensure_ascii=False)}, {a["indice_corpus"]})' for a in anclas_det]
    return "[" + ", ".join(parts) + "]"


def construir_base5c_lean(cab: str) -> str:
    return (
        cab
        + """import LeyesEc.Fase4.LeyesRestantes
import LeyesEc.Fase5.MotorHibrido.MotorHibrido

/-!
# LeyesEc.Fase5.GrupoACierre.Base5C — Tipos exactos, abstención L4 y guardas de kernel (Fase 5C)

Define los tipos exactos (`Eval5C`, `Q5C` con invariante `den > 0`), los registros de hallazgos
(`RegistroGA`) y los predicados verificados en kernel para el cierre al 100 % del Grupo A
(`81/81` leyes sustantivas, `146 + 38 = 184` leyes con motor profundo).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido

/-- Resultado de evaluación normativa ejecutable en Fase 5C (con abstención explícita L4). -/
inductive Eval5C (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` con invariante de tipo `den > 0` (prohíbe denominador cero). -/
structure Q5C where
  num    : Nat
  den    : Nat
  denPos : den > 0 := by decide
  deriving DecidableEq

instance : Repr Q5C where
  reprPrec q _ := s!"{q.num}/{q.den}"

/-- Equivalencia matemática exacta entre racionales no negativos (`a.num * b.den = b.num * a.den`). -/
def Q5C.equiv (a b : Q5C) : Bool :=
  a.num * b.den == b.num * a.den

/-- Comparación exacta `a ≤ b` entre racionales no negativos (`a.num * b.den ≤ b.num * a.den`). -/
def Q5C.le (a b : Q5C) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Reflexividad universal de la equivalencia racional exacta `Q5C.equiv`. -/
theorem f5c_q5c_equiv_refl : ∀ q : Q5C, Q5C.equiv q q = true := by
  intro q
  simp [Q5C.equiv]

/-- Reflexividad universal del orden racional exacto `Q5C.le`. -/
theorem f5c_q5c_le_refl : ∀ q : Q5C, Q5C.le q q = true := by
  intro q
  simp [Q5C.le]

/-- Áreas temáticas con leyes sustantivas pendientes del Grupo A cubiertas en Fase 5C. -/
inductive Area5C where
  | a1 | a3 | a4 | a5 | a6
  deriving DecidableEq, Repr

/-- Familia cerrada de defectos formales certificados en Fase 5C (`GA01`). -/
inductive FamiliaDefecto5C where
  | remisionInternaInexistente
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo certificado en Fase 5C. -/
structure RegistroGA where
  id        : String
  area      : Area5C
  familia   : FamiliaDefecto5C
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Resumen cuantitativo consolidado del Bloque 5C derivado de catálogos formales. -/
structure ResumenFase5C where
  grupoATotal              : Nat
  grupoA4D                 : Nat
  grupoA5C                 : Nat
  leyesProfundasPrevias    : Nat
  leyesProfundasAcumuladas : Nat
  totalAnclasNuevas5C      : Nat
  totalPrevios             : Nat
  totalNuevosGA            : Nat
  totalAcumulado           : Nat
  deriving DecidableEq, Repr

/-- Verifica en kernel que todas las anclas `(id, idx)` existen en `n` en su índice exacto y estado `.vigente`. -/
def todasAnclasVigentesEn5C (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p =>
    match n.unidades[p.2]? with
    | some u => (u.id == p.1) && (u.estado == .vigente)
    | none   => false)

/-- Corrección estructural de `todasAnclasVigentesEn5C`. -/
theorem f5c_todasAnclasVigentesEn5C_sound (n : Norma) (anclas : List (String × Nat))
    (h : todasAnclasVigentesEn5C n anclas = true) :
    ∀ p, p ∈ anclas → ∃ u, n.unidades[p.2]? = some u ∧ u.id = p.1 ∧ u.estado = .vigente := by
  intro p hp
  unfold todasAnclasVigentesEn5C at h
  have hmem := List.all_eq_true.mp h p hp
  cases hget : n.unidades[p.2]? with
  | none =>
      simp [hget] at hmem
  | some u =>
      simp [hget, Bool.and_eq_true] at hmem
      exact ⟨u, rfl, hmem.1, hmem.2⟩

/-- Verifica en kernel que ninguna unidad del corpus de `n` tiene identificador `targetId`. -/
def articuloAusenteEnNorma5C (n : Norma) (targetId : String) : Bool :=
  n.unidades.all (fun u => !(u.id == targetId))

/-- Corrección estructural de `articuloAusenteEnNorma5C`. -/
theorem f5c_articuloAusenteEnNorma5C_sound (n : Norma) (targetId : String)
    (h : articuloAusenteEnNorma5C n targetId = true) :
    ∀ u, u ∈ n.unidades → u.id ≠ targetId := by
  intro u hu heq
  unfold articuloAusenteEnNorma5C at h
  have hmem := List.all_eq_true.mp h u hu
  simp [heq] at hmem

/-- Verifica que ningún slug de `nuevos` pertenece a `previos`. -/
def sinSolapeSlugs5C (nuevos previos : List String) : Bool :=
  nuevos.all (fun s => !(previos.contains s))

/-- Corrección estructural de `sinSolapeSlugs5C`. -/
theorem f5c_sinSolapeSlugs5C_sound (nuevos previos : List String)
    (h : sinSolapeSlugs5C nuevos previos = true) :
    ∀ s, s ∈ nuevos → previos.contains s = false := by
  intro s hs
  unfold sinSolapeSlugs5C at h
  have hmem := List.all_eq_true.mp h s hs
  simpa using hmem

/-- Si los slugs de `nuevos` no solapan con `previos`, ningún par de ancla `(s, a)` de `nuevos` puede coincidir con un par de `previos`. -/
theorem f5c_sinSolapeSlugs_implica_sinSolapeAnclas
    (nuevos previos : List String) (h : sinSolapeSlugs5C nuevos previos = true) :
    ∀ (s1 s2 a1 a2 : String), s1 ∈ nuevos → s2 ∈ previos → (s1, a1) ≠ (s2, a2) := by
  intro s1 s2 a1 a2 hs1 hs2 heq
  have h1 := f5c_sinSolapeSlugs5C_sound nuevos previos h s1 hs1
  have hseq : s1 = s2 := (Prod.mk.inj heq).1
  rw [hseq] at h1
  have hcon : previos.contains s2 = true := List.elem_eq_true_of_mem hs2
  rw [h1] at hcon
  cases hcon

/-- Verifica igualdad de conjuntos de cadenas mediante inclusión mutua. -/
def mismoConjuntoStr5C (a b : List String) : Bool :=
  a.all (fun x => b.contains x) && b.all (fun x => a.contains x)

/-- Corrección estructural de `mismoConjuntoStr5C`. -/
theorem f5c_mismoConjuntoStr5C_sound (a b : List String)
    (h : mismoConjuntoStr5C a b = true) :
    ∀ x, x ∈ a ↔ x ∈ b := by
  unfold mismoConjuntoStr5C at h
  rw [Bool.and_eq_true] at h
  intro x
  constructor
  · intro hx
    have hc := List.all_eq_true.mp h.1 x hx
    exact List.mem_of_elem_eq_true hc
  · intro hx
    have hc := List.all_eq_true.mp h.2 x hx
    exact List.mem_of_elem_eq_true hc

/-- Desglose auditable de los 152 errores certificados previos a Fase 5C (`126 + 25 + 1`). -/
def erroresPreviosDesglosePre5C : List (String × Nat) :=
  erroresPreviosDesglosePre4D ++ [("PL01-PL02", 2), ("LD01-LD23/SR01-SR02", 25), ("HB01", 1)]

/-- Suma derivada en kernel de los 152 errores certificados previos a Fase 5C. -/
def erroresCertificadosPreviosPre5C : Nat :=
  (erroresPreviosDesglosePre5C.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica en kernel que los errores previos suman exactamente 152 y valida `Q5C.le` y `Q5C.equiv`. -/
theorem f5c_base_previos_152_y_q5c :
    erroresCertificadosPreviosPre5C = 152 ∧
    Q5C.le { num := 1, den := 24 } { num := 1, den := 12 } = true ∧
    Q5C.le { num := 1, den := 12 } { num := 1, den := 24 } = false ∧
    Q5C.equiv { num := 1, den := 2 } { num := 50, den := 100 } = true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def _bloque_anclas_area(area_obj: dict) -> tuple[str, str, str]:
    """Devuelve (imports_corpus, defs_anclas_y_slugs, conj_teorema_anclas)."""
    aid_l = area_obj["area"].lower()
    shards = sorted({ley["shard_lean"] for ley in area_obj["leyes"]})
    imports = "\n".join(f"import {sh}" for sh in shards)

    defs: list[str] = []
    sum_terms: list[str] = []
    conjs: list[str] = []
    slugs: list[str] = []
    for idx, ley in enumerate(area_obj["leyes"], 1):
        nm = f"anclas5C_{aid_l}_{idx:02d}"
        slug = ley["slug"]
        slugs.append(slug)
        defs.append(f"/-- Anclas `.vigente` verificadas en kernel para `{slug}`. -/")
        defs.append(f"def {nm} : List (String × Nat) := {_lean_anclas_list(ley['anclas_detalle'])}")
        sum_terms.append(f"{nm}.length")
        conjs.append(f"    todasAnclasVigentesEn5C LeyesEc.Corpus.«{slug}» {nm} = true")

    defs.append(f"/-- Total derivado de anclas `.vigente` verificadas en `{aid_l}`. -/")
    defs.append(f"def totalAnclas5C_{aid_l} : Nat := " + " + ".join(sum_terms))
    defs.append(f"/-- Slugs de las leyes sustantivas del Grupo A cerradas en `{aid_l}`. -/")
    defs.append(f"def slugs5C_{aid_l} : List String := {_lean_list_str(slugs)}")
    return imports, "\n".join(defs), " ∧\n".join(conjs)


def construir_a1_lean(cab: str, area_obj: dict) -> str:
    imports, defs_anclas, conj_anclas = _bloque_anclas_area(area_obj)
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
{imports}

/-!
# LeyesEc.Fase5.GrupoACierre.A1GrupoA — 12 leyes sustantivas restantes de A1 + certificación `GA01`

Cierra el 100 % del Grupo A en el Área A1 (`10` en Fase 4D + `12` en Fase 5C = `22/22`) y
certifica en kernel el defecto `GA01` (`ley-de-reforma-tributaria` `art-62` → `art-64` inexistente;
referente material propuesto `art-61`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

{defs_anclas}

/-- Categoría jurídica diferenciada de beneficio vehicular (Reforma Tributaria arts. 6, 7 y 9).
    Separa exención total, porcentaje sobre impuesto causado y rebaja sobre fracción básica de base imponible. -/
inductive BeneficioVehicularLRT where
  | exentoTotal (literalArt6 : String)
  | rebajaImpuestoCausado (pct : Q5C)
  | rebajaBaseFraccionBasica (pctFraccionBasica : Q5C)
  | sinBeneficio
  deriving DecidableEq, Repr

/-- Supuestos expresos de exención del art. 6 (lits. a–e) y rebajas de los arts. 7 y 9 de la Ley de Reforma Tributaria. -/
inductive SupuestoVehicularLRT where
  | sectorPublicoNoEmpresaPublica
  | turismoOTransitoHasta3Meses (mesesPermanencia : Nat)
  | servicioPublicoChoferOOperadora (vehiculoUnicoOTitularOperadora : Bool)
  | cruzRojaSolcaOJbg
  | electricoUsoParticularCeroEmisionesNoMoto
  | servicioPublicoNoExentoArt7a
  | carga1ToneladaUsoExclusivoProductivo (toneladas : Nat) (usoExclusivoProductivo : Bool)
  | adultoMayorUnicoVehiculo (aplicaAjusteDepreciacionAnual : Bool)
  | discapacidadUsoTraslado
  | generalSinBeneficio
  deriving DecidableEq, Repr

/-- Reforma Tributaria arts. 6, 7 y 9: separa exención total (art. 6 a–e), rebaja del `80 %` del
    impuesto causado (art. 7 a–b) y rebaja especial de `70 %` de fracción básica sobre base imponible
    para adulto mayor (art. 9, con abstención `.indeterminadoL4` si aplica tabla de depreciación/valor
    residual o régimen de discapacidad). -/
def reformaTributariaVehiculoExencionYRebaja (sup : SupuestoVehicularLRT) : Eval5C BeneficioVehicularLRT :=
  match sup with
  | .sectorPublicoNoEmpresaPublica => .determinado (.exentoTotal "art-6-a")
  | .turismoOTransitoHasta3Meses meses =>
      if meses ≤ 3 then .determinado (.exentoTotal "art-6-b") else .determinado .sinBeneficio
  | .servicioPublicoChoferOOperadora ok =>
      if ok then .determinado (.exentoTotal "art-6-c") else .determinado .sinBeneficio
  | .cruzRojaSolcaOJbg => .determinado (.exentoTotal "art-6-d")
  | .electricoUsoParticularCeroEmisionesNoMoto => .determinado (.exentoTotal "art-6-e")
  | .servicioPublicoNoExentoArt7a => .determinado (.rebajaImpuestoCausado {{ num := 80, den := 100 }})
  | .carga1ToneladaUsoExclusivoProductivo ton excl =>
      if ton ≥ 1 && excl then .determinado (.rebajaImpuestoCausado {{ num := 80, den := 100 }})
      else .determinado .sinBeneficio
  | .adultoMayorUnicoVehiculo aplicaDepr =>
      if aplicaDepr then
        .indeterminadoL4 "Art. 9 inc. 1 reduce anualmente la rebaja del 70 % FB según tabla de depreciación hasta valor residual"
      else .determinado (.rebajaBaseFraccionBasica {{ num := 70, den := 100 }})
  | .discapacidadUsoTraslado =>
      .indeterminadoL4 "Art. 9 inc. 2 sujeta la rebaja de 1 FB por discapacidad a depreciación legal y procedimiento reglamentario"
  | .generalSinBeneficio => .determinado .sinBeneficio

/-- Resultado tipado de la compensación presupuestaria del art. 62 (separa límite superior «hasta por el 110 %»,
    exclusión del inciso 1 y régimen municipal especial del inciso 2). -/
inductive ResultadoCompensacionArt62 where
  | topePresupuestarioHasta (techo : Q5C)
  | excluidoIncisoPrimero
  | regimenMunicipalIncisoSegundo (base2001 : Nat)
  deriving DecidableEq, Repr

/-- Detector objetivo `GA01`: identifica la remisión literal del art. 62 al inexistente art. 64. -/
def reformaTributariaEsRemisionRotaArt62 (artCitado : Nat) : Bool :=
  artCitado == 64

/-- Reforma Tributaria arts. 61 y 62 (`GA01`): si se evalúa la remisión literal al inexistente art. 64
    devuelve `.entradaInvalida`; sobre el referente material propuesto `art. 61` devuelve el límite
    superior presupuestario (`hasta por el 110 %`), la exclusión expresa de los numerales `4, 6, 7, 8, 9, 10`,
    el régimen municipal especial del inciso 2 para el numeral `2`, y abstención `.indeterminadoL4` si el
    numeral `11` carece de acreditación de naturaleza tributaria compensable. -/
def reformaTributariaTopeCompensacionArt62
    (artEvaluado numeralImpuesto valor2001 : Nat) (naturalezaTributariaConfirmada : Bool) :
    Eval5C ResultadoCompensacionArt62 :=
  if reformaTributariaEsRemisionRotaArt62 artEvaluado || artEvaluado != 61 then
    .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61"
  else if numeralImpuesto == 0 || numeralImpuesto > 12 then
    .entradaInvalida "El art. 61 solo contiene numerales del 1 al 12"
  else if numeralImpuesto == 2 then
    .determinado (.regimenMunicipalIncisoSegundo valor2001)
  else if [4, 6, 7, 8, 9, 10].contains numeralImpuesto then
    .determinado .excluidoIncisoPrimero
  else if numeralImpuesto == 11 && !naturalezaTributariaConfirmada then
    .indeterminadoL4 "Numeral 11 (art. 245 Código de la Salud) exige acreditar naturaleza tributaria compensable"
  else
    .determinado (.topePresupuestarioHasta {{ num := valor2001 * 110, den := 100 }})

/-- Costo Máximo Efectivo del Crédito art. 5 y DT 2.ª/3.ª: reposición en ≤ 8 días y normativa/CFN en ≤ 30 días. -/
def costoMaximoCreditoReposicionYPlazos (diasReposicion diasNormativa : Nat) : Eval5C Bool :=
  .determinado (diasReposicion ≤ 8 && diasNormativa ≤ 30)

/-- Costo Máximo Efectivo del Crédito art. 12: la tasa efectiva pactada no puede exceder la tasa máxima BCE
    correspondiente al segmento vigente a la fecha del reajuste (abstención `.indeterminadoL4` si falta publicación o segmento/fecha). -/
def costoMaximoCreditoTasaValida
    (tasaPactadaPb tasaMaxBcePb : Nat) (tasaBcePublicada segmentoYFechaReajusteVerificados : Bool) : Eval5C Bool :=
  if !tasaBcePublicada || !segmentoYFechaReajusteVerificados then
    .indeterminadoL4 "Art. 12 remite a la tasa efectiva máxima por segmento publicada por el BCE vigente a la fecha del reajuste"
  else .determinado (tasaPactadaPb ≤ tasaMaxBcePb)

/-- Incentivos a la Producción art. 4 (Art. 4.1 LRTI): residencia fiscal de persona natural cubriendo
    los cuatro literales independientes (a: ≥ 183 d en mismo ejercicio con ausencias esporádicas;
    b: ≥ 183 d en 12 meses dentro de dos ejercicios con excepción de residencia fiscal exterior salvo paraíso fiscal < 4 años;
    c: núcleo principal de actividades/intereses económicos; d: vínculos familiares más estrechos en Ecuador). -/
def incentivosResidenciaFiscalArt4
    (diasMismoEjercicio diasEn12MesesDosEjercicios : Nat)
    (acreditaResidenciaExterior ultimoParaisoFiscalMenos4Anios nucleoEconomicoEcuador vinculosFamiliaresEcuador : Bool) :
    Eval5C Bool :=
  if diasMismoEjercicio > 366 || diasEn12MesesDosEjercicios > 366 then
    .entradaInvalida "Los días computados no pueden exceder 366 en un período anual"
  else
    let litA := diasMismoEjercicio ≥ 183
    let litB := diasEn12MesesDosEjercicios ≥ 183 && (!acreditaResidenciaExterior || ultimoParaisoFiscalMenos4Anios)
    .determinado (litA || litB || nucleoEconomicoEcuador || vinculosFamiliaresEcuador)

/-- Incentivos a la Producción art. 7 (Art. 9.2 LRTI): exoneración IR industrias básicas = 10 años (+2 en cantones fronterizos = 12). -/
def incentivosExoneracionIndustriaBasicaAnios (enCantonFronterizo : Bool) : Eval5C Nat :=
  .determinado (if enCantonFronterizo then 12 else 10)

/-- Incentivos a la Producción art. 18 (texto reformatorio histórico 2014 del Art. 37 LRTI): tarifa IR sociedades
    `22 %` general y `25 %` si participación en paraíso fiscal ≥ 50 % o incumple informar.
    Nota lex posterior: el texto consolidado posterior en LRTI art. 37 fija tarifa general `25 %`. -/
def incentivosTarifaSociedadesHistorica2014Art18 (pctParaisoFiscal : Nat) (incumpleInformar : Bool) : Eval5C Q5C :=
  if pctParaisoFiscal > 100 then .entradaInvalida "El porcentaje de participación no puede exceder 100 %"
  else if incumpleInformar || pctParaisoFiscal ≥ 50 then .determinado {{ num := 25, den := 100 }}
  else if pctParaisoFiscal > 0 then .indeterminadoL4 "Art. 18 (texto 2014) aplica 25 % proporcionalmente según reglamento cuando participación < 50 %"
  else .determinado {{ num := 22, den := 100 }}

/-- Solidaridad Terremoto art. 3: número de meses de contribución de 1 día según tabla de 8 tramos de remuneración USD,
    incorporando la exoneración territorial expresa de Manabí y Esmeraldas. -/
def solidaridadMesesRemuneracionArt3 (remuneracionUsd : Nat) (exoneradoTerritorialManabiEsmeraldas : Bool) : Eval5C Nat :=
  if exoneradoTerritorialManabiEsmeraldas then .determinado 0
  else if remuneracionUsd < 1000 then .determinado 0
  else if remuneracionUsd < 2000 then .determinado 1
  else if remuneracionUsd < 3000 then .determinado 2
  else if remuneracionUsd < 4000 then .determinado 3
  else if remuneracionUsd < 5000 then .determinado 4
  else if remuneracionUsd < 7500 then .determinado 5
  else if remuneracionUsd < 12000 then .determinado 6
  else if remuneracionUsd < 20000 then .determinado 7
  else .determinado 8

/-- Solidaridad Terremoto art. 7: multa exacta del `3 %` mensual por cada mes de retraso sobre valores no pagados. -/
def solidaridadMultaMoraMensualQ (valorNoPagado mesesRetraso : Nat) : Eval5C Q5C :=
  .determinado {{ num := valorNoPagado * 3 * mesesRetraso, den := 100 }}

/-- Solidaridad Terremoto art. 16: contratación prioritaria de al menos `75 %` de mano de obra no calificada de zonas afectadas
    (si no consta verificación de regulación laboral secundaria → `.indeterminadoL4`). -/
def solidaridadCuotaManoObra75 (locales totalNoCalificada : Nat) (regulacionLaboralVerificada : Bool) : Eval5C Bool :=
  if totalNoCalificada == 0 then .entradaInvalida "El total de mano de obra no calificada debe ser positivo"
  else if locales > totalNoCalificada then .entradaInvalida "El personal local no puede exceder el total"
  else if !regulacionLaboralVerificada then
    .indeterminadoL4 "Art. 16 sujeta la cuota de mano de obra local a la regulación laboral aplicable"
  else .determinado (locales * 100 ≥ totalNoCalificada * 75)

/-- Alivio Financiero art. 3: elegibilidad del seguro de desempleo temporal excepcional exigiendo causa ajena a la voluntad,
    aviso de salida en ventana nov-2024 a feb-2025, ≥ 24 aportes acumulados no simultáneos, ≥ 6 continuos e inmediatamente
    anteriores, desempleo ≥ 10 días, coherencia cronológica (`diaSolicitud ≤ diasDesempleado`) y solicitud en `[10, 100]` días. -/
def alivioSeguroDesempleoElegible
    (aportesAcumNoSimultaneos aportesContinuosInmediatos diasDesempleado diaSolicitud : Nat)
    (causaAjenaVoluntad avisoEnVentanaNov24Feb25 esJubilado avisoSalidaVerificado : Bool) : Eval5C Bool :=
  if aportesContinuosInmediatos > aportesAcumNoSimultaneos then
    .entradaInvalida "Aportes continuos inmediatos no pueden superar los aportes acumulados"
  else if diaSolicitud > diasDesempleado then
    .entradaInvalida "El día de solicitud no puede exceder los días efectivos en situación de desempleo"
  else .determinado (
    causaAjenaVoluntad &&
    avisoEnVentanaNov24Feb25 &&
    aportesAcumNoSimultaneos ≥ 24 &&
    aportesContinuosInmediatos ≥ 6 &&
    diasDesempleado ≥ 10 &&
    diaSolicitud ≥ 10 &&
    diaSolicitud ≤ 100 &&
    !esJubilado &&
    avisoSalidaVerificado
  )

/-- Alivio Financiero DT 2.ª, 15.ª y 23.ª: plan excepcional SRI hasta 12 meses en cuotas iguales, solicitado en ≤ 60 días
    calendario, exclusivamente para impuestos retenidos o percibidos en mora al 31 de octubre de 2024. -/
def alivioPlanPagosSriValido
    (mesesPlan diasDesdeVigencia : Nat)
    (esImpuestoRetenidoOPercibido enMoraAl31Oct2024 cuotasIguales incumplioCuota : Bool) : Eval5C Bool :=
  .determinado (
    esImpuestoRetenidoOPercibido &&
    enMoraAl31Oct2024 &&
    cuotasIguales &&
    mesesPlan ≥ 1 &&
    mesesPlan ≤ 12 &&
    diasDesdeVigencia ≤ 60 &&
    !incumplioCuota
  )

/-- Cierre Crisis Bancaria 1999 arts. 9 y 13: pago en efectivo hasta tope agregado de USD 75.000 por acreedor
    y por una sola vez, exigiendo identificación del beneficiario, reclamo en ≤ 180 días y plazo global ≤ 365 días. -/
def crisisBancariaPagoAcreenciaTope75k
    (montoUsd montoPrevioAcreedorUsd diasDesdeConvocatoria diasProcesoGlobal : Nat)
    (esVinculado beneficiarioIdentificado : Bool) : Eval5C Nat :=
  if esVinculado || !beneficiarioIdentificado || diasDesdeConvocatoria > 180 || diasProcesoGlobal > 365 then
    .determinado 0
  else if montoPrevioAcreedorUsd ≥ 75000 then
    .determinado 0
  else
    .determinado (min montoUsd (75000 - montoPrevioAcreedorUsd))

/-- Sanción tipada a administradoras de fondos y fideicomisos (Crisis Bancaria 1999 DG 5.ª). -/
inductive SancionFiduciariaCrisis where
  | multaSbu (sbu : Nat)
  | suspensionAutorizacionHastaCumplir
  deriving DecidableEq, Repr

/-- Cierre Crisis Bancaria 1999 DG 5.ª: 20 SBU primera infracción; reiteración impone suspensión de autorización hasta cumplir. -/
def crisisBancariaSancionFiduciaria (reiteracion : Bool) : Eval5C SancionFiduciariaCrisis :=
  if reiteracion then .determinado .suspensionAutorizacionHastaCumplir
  else .determinado (.multaSbu 20)

/-- Equilibrio Finanzas Públicas DT 5.ª: remisión de intereses CGE (`100 %` en 1..60 d hábiles; `50 %` en 61..90 d; `0 %` fuera),
    condicionada al pago íntegro del capital y a realizarse antes del cierre del remate en coactiva. -/
def equilibrioRemisionInteresesCgePct
    (diasHabiles : Nat) (pagoTotalCapital antesDeCierreRemate : Bool) : Eval5C Q5C :=
  if diasHabiles == 0 then .entradaInvalida "El día hábil de pago debe ser al menos 1"
  else if !pagoTotalCapital || !antesDeCierreRemate then .determinado {{ num := 0, den := 100 }}
  else if diasHabiles ≤ 60 then .determinado {{ num := 100, den := 100 }}
  else if diasHabiles ≤ 90 then .determinado {{ num := 50, den := 100 }}
  else .determinado {{ num := 0, den := 100 }}

/-- Equilibrio Finanzas Públicas DT 12.ª: rebaja 5 pp ICE únicamente para vehículos terminados o CKD que al 25-abr-2016
    estaban físicamente en el país, comercializados hasta 31-dic-2016 sin causación previa de ICE, PVP ≤ USD 30.000
    y traslado ≥ 140 % del beneficio. -/
def equilibrioRebajaIceVehiculo30k
    (precioPvpUsd trasladoBeneficioPct : Nat)
    (fisicamenteEnPais25Abr2016 comercializadoHasta31Dic2016 terminadoOCkd sinCausacionPreviaIce : Bool) : Eval5C Bool :=
  .determinado (
    fisicamenteEnPais25Abr2016 &&
    comercializadoHasta31Dic2016 &&
    terminadoOCkd &&
    sinCausacionPreviaIce &&
    precioPvpUsd ≤ 30000 &&
    trasladoBeneficioPct ≥ 140
  )

/-- Fomento Productivo art. 14: reducción de intereses, multas y recargos IESS (`99 %` en 1..90 d, `75 %` en 91..150 d,
    `50 %` en 151..180 d) e incorporación expresa del régimen especial lit. d (`99 %` Deudores No Vinculados Banca Cerrada 1999). -/
def fomentoReduccionIessPct (diasDesdePublicacion : Nat) (esDeudorNoVinculadoBancaCerrada1999 : Bool) : Eval5C Q5C :=
  if diasDesdePublicacion == 0 then .entradaInvalida "El día de pago debe ser positivo"
  else if esDeudorNoVinculadoBancaCerrada1999 then .determinado {{ num := 99, den := 100 }}
  else if diasDesdePublicacion ≤ 90 then .determinado {{ num := 99, den := 100 }}
  else if diasDesdePublicacion ≤ 150 then .determinado {{ num := 75, den := 100 }}
  else if diasDesdePublicacion ≤ 180 then .determinado {{ num := 50, den := 100 }}
  else .determinado {{ num := 0, den := 100 }}

/-- Fomento Productivo arts. 2 y 5: facilidades de pago hasta 24 meses; incumplir ≥ 2 cuotas consecutivas extingue la remisión. -/
def fomentoFacilidadesSubsistentes (mesesPlazo cuotasIncumplidasConsecutivas : Nat) : Eval5C Bool :=
  .determinado (mesesPlazo ≥ 1 && mesesPlazo ≤ 24 && cuotasIncumplidasConsecutivas < 2)

/-- Reactivación Económica DT 8.ª y 14.ª: deudas SRI en `[0.5 SBU, 100 SBU]` (`50..10000` centésimas) solicitadas en ≤ 120 d
    hasta 48 meses (excluidos retenidos/percibidos); régimen fronterizo DT 14.ª acotado a IR/ISD en ≤ 90 d hasta 72 meses. -/
def reactivacionPlanPagosRangoSbu
    (deudaCentesimasSbu mesesPlan diasSolicitud : Nat)
    (esRetenidoOPercibido esFronterizo esIrOIsd : Bool) : Eval5C Bool :=
  if esRetenidoOPercibido then .determinado false
  else if esFronterizo then
    .determinado (esIrOIsd && diasSolicitud ≤ 90 && mesesPlan ≥ 1 && mesesPlan ≤ 72)
  else
    .determinado (
      diasSolicitud ≤ 120 &&
      deudaCentesimasSbu ≥ 50 &&
      deudaCentesimasSbu ≤ 10000 &&
      mesesPlan ≥ 1 &&
      mesesPlan ≤ 48
    )

/-- Reactivación Económica DT 9.ª: tope legal de rebaja de hasta 2 SBU en impuesto a tierras rurales para predios ≤ 100 ha
    vigente únicamente para el ejercicio fiscal 2017; la liquidación concreta requiere parámetros reglamentarios → `.indeterminadoL4`. -/
def reactivacionRebajaTierrasRuralesTope
    (hectareas ejercicioFiscal : Nat) (parametrosReglamentariosCompletos : Bool) : Eval5C Nat :=
  if ejercicioFiscal != 2017 || hectareas > 100 then .determinado 0
  else if !parametrosReglamentariosCompletos then
    .indeterminadoL4 "DT 9.ª remite desgravaciones, equivalencias y liquidación efectiva al Reglamento (tope máximo legal 2 SBU)"
  else .determinado 2

/-- Reestructuración Deudas Banca Pública arts. 5 y 16: plazo hasta 12 años (crédito hipotecario incluye hasta 1 año de gracia)
    y tasa de interés fija `5 %`. -/
def reestructuracionPlazoYTasa5Pct
    (aniosPlazo aniosGraciaIncluidos : Nat) (esCreditoHipotecario : Bool) : Eval5C Q5C :=
  if aniosPlazo == 0 || aniosPlazo > 12 || aniosGraciaIncluidos > aniosPlazo then
    .entradaInvalida "El plazo máximo legal es de 12 años y la gracia no puede superar el plazo"
  else if esCreditoHipotecario && aniosGraciaIncluidos > 1 then
    .entradaInvalida "Art. 5 limita la gracia incluida en créditos hipotecarios a 1 año"
  else .determinado {{ num := 5, den := 100 }}

/-- Reestructuración Deudas Banca Pública art. 6: mora estrictamente superior a 6 meses reactiva coactivas. -/
def reestructuracionReactivaCoactiva6m (mesesIncumplimiento : Nat) (concurrioSuscripcion : Bool) : Eval5C Bool :=
  .determinado (mesesIncumplimiento > 6 || !concurrioSuscripcion)

/-- Reestructuración Deudas Banca Pública art. 11: deudores vinculados acceden al recálculo hasta capital acumulado de USD 25.000. -/
def reestructuracionVinculado25k (capitalAcumuladoUsd : Nat) : Eval5C Bool :=
  .determinado (capitalAcumuladoUsd ≤ 25000)

/-- Reforma Finanzas Públicas art. 46: multa exacta `3 %` mensual por mora en impuesto al patrimonio. -/
def finanzasPublicasMultaPatrimonio3Pct (tributoCausado mesesMora : Nat) : Eval5C Q5C :=
  .determinado {{ num := tributoCausado * 3 * mesesMora, den := 100 }}

/-- Reforma Finanzas Públicas art. 48 y DT 6.ª: transferencia anual `10 %` de ingresos propios limitada a las instituciones enumeradas en art. 48. -/
def finanzasPublicasTransferencia10Pct (ingresosPropios : Nat) (esEntidadEnumeradaArt48 : Bool) : Eval5C Q5C :=
  if !esEntidadEnumeradaArt48 then .determinado {{ num := 0, den := 100 }}
  else .determinado {{ num := ingresosPropios * 10, den := 100 }}

/-- Trole I DG 15.ª: límite de venta al sector privado de hasta `51 %` del capital social total en enajenaciones del Fondo de Solidaridad. -/
def troleLimiteVentaSectorPrivado51 (pctVenta : Nat) (enajenacionPorFondoSolidaridad : Bool) : Eval5C Bool :=
  if pctVenta > 100 then .entradaInvalida "El porcentaje accionario no puede exceder 100 %"
  else if !enajenacionPorFondoSolidaridad then
    .indeterminadoL4 "DG 15.ª acota el límite del 51 % a enajenaciones efectuadas por el Fondo de Solidaridad"
  else .determinado (pctVenta ≤ 51)

/-- Trole I DG 6.ª y DG 13.ª: tasas de interés pactadas exclusivamente en dólares y prohibición absoluta de congelación de depósitos. -/
def troleTasasInteresDolarYNoCongelacion (tasasInteresEnUsd congelacionDepositos : Bool) : Eval5C Bool :=
  .determinado (tasasInteresEnUsd && !congelacionDepositos)

/-- Certifica en kernel (`decide +kernel`) que las {area_obj["total_anclas"]} anclas de las 12 leyes de A1 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a1_anclas_vigentes :
{conj_anclas} := by
  decide +kernel

/-- Certifica en kernel `GA01`: `art-61` y `art-62` están vigentes en `ley-de-reforma-tributaria`,
    `art-64` no existe en ninguna unidad del corpus, el detector `reformaTributariaEsRemisionRotaArt62`
    marca `64` y el límite presupuestario del art. 62 separa tope «hasta 110 %», régimen municipal (numeral 2),
    exclusiones (`4,6,7,8,9,10`) y abstención de numeral `11`. -/
theorem f5c_a1_GA01_lrt62_kernel :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» anclas5C_a1_01 = true ∧
    articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true ∧
    reformaTributariaEsRemisionRotaArt62 64 = true ∧
    reformaTributariaEsRemisionRotaArt62 61 = false ∧
    reformaTributariaTopeCompensacionArt62 64 1 1000 true =
      .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61" ∧
    reformaTributariaTopeCompensacionArt62 61 1 1000 true =
      .determinado (.topePresupuestarioHasta {{ num := 110000, den := 100 }}) ∧
    reformaTributariaTopeCompensacionArt62 61 2 1000 true =
      .determinado (.regimenMunicipalIncisoSegundo 1000) ∧
    reformaTributariaTopeCompensacionArt62 61 4 1000 true = .determinado .excluidoIncisoPrimero ∧
    reformaTributariaTopeCompensacionArt62 61 11 1000 false =
      .indeterminadoL4 "Numeral 11 (art. 245 Código de la Salud) exige acreditar naturaleza tributaria compensable" := by
  decide +kernel

/-- Teorema universal A1: en `solidaridadMesesRemuneracionArt3`, el resultado determinado nunca excede 8 meses. -/
theorem f5c_a1_solidaridad_universal_max_8_meses :
    ∀ (r : Nat) (ex : Bool), ∃ m, solidaridadMesesRemuneracionArt3 r ex = .determinado m ∧ m ≤ 8 := by
  intro r ex
  unfold solidaridadMesesRemuneracionArt3
  cases ex
  · simp only [Bool.false_eq_true, ↓reduceIte]
    repeat (first | exact ⟨_, rfl, by decide⟩ | split)
  · exact ⟨0, rfl, by decide⟩

/-- Teorema universal A1: en `alivioSeguroDesempleoElegible`, sin causa involuntaria o fuera de la ventana
    nov-2024..feb-2025 o con menos de 10 días de desempleo, nunca se concede `.determinado true`. -/
theorem f5c_a1_alivio_universal_guardas :
    ∀ (a c d s : Nat) (caj vent jub av : Bool),
      (caj = false ∨ vent = false ∨ d < 10) →
      alivioSeguroDesempleoElegible a c d s caj vent jub av ≠ .determinado true := by
  intro a c d s caj vent jub av h
  unfold alivioSeguroDesempleoElegible
  split
  · simp
  · split
    · simp
    · rcases h with rfl | rfl | hd
      · simp
      · simp
      · intro heq
        simp [Bool.and_eq_true] at heq
        omega

/-- Teorema universal A1: en `troleLimiteVentaSectorPrivado51`, toda venta del Fondo de Solidaridad > 51 % y ≤ 100 % es falsa. -/
theorem f5c_a1_trole_universal_limite_51 :
    ∀ pct : Nat, pct > 51 → pct ≤ 100 →
      troleLimiteVentaSectorPrivado51 pct true = .determinado false := by
  intro pct hgt hle
  unfold troleLimiteVentaSectorPrivado51
  have h1 : ¬(pct > 100) := by omega
  have h2 : ¬(pct ≤ 51) := by omega
  simp [h1, h2]

/-- Certifica reglas ejecutables de Reforma Tributaria, Costo del Crédito, Incentivos y Solidaridad. -/
theorem f5c_a1_reforma_credito_incentivos_solidaridad :
    reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg = .determinado (.exentoTotal "art-6-d") ∧
    reformaTributariaVehiculoExencionYRebaja .electricoUsoParticularCeroEmisionesNoMoto = .determinado (.exentoTotal "art-6-e") ∧
    reformaTributariaVehiculoExencionYRebaja (.carga1ToneladaUsoExclusivoProductivo 2 true) =
      .determinado (.rebajaImpuestoCausado {{ num := 80, den := 100 }}) ∧
    reformaTributariaVehiculoExencionYRebaja (.carga1ToneladaUsoExclusivoProductivo 2 false) = .determinado .sinBeneficio ∧
    reformaTributariaVehiculoExencionYRebaja (.adultoMayorUnicoVehiculo false) =
      .determinado (.rebajaBaseFraccionBasica {{ num := 70, den := 100 }}) ∧
    reformaTributariaVehiculoExencionYRebaja .discapacidadUsoTraslado =
      .indeterminadoL4 "Art. 9 inc. 2 sujeta la rebaja de 1 FB por discapacidad a depreciación legal y procedimiento reglamentario" ∧
    costoMaximoCreditoReposicionYPlazos 8 30 = .determinado true ∧
    costoMaximoCreditoTasaValida 1500 1600 true true = .determinado true ∧
    costoMaximoCreditoTasaValida 1500 1600 true false =
      .indeterminadoL4 "Art. 12 remite a la tasa efectiva máxima por segmento publicada por el BCE vigente a la fecha del reajuste" ∧
    incentivosResidenciaFiscalArt4 183 0 false false false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 100 183 false false false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 100 183 true false false false = .determinado false ∧
    incentivosResidenciaFiscalArt4 100 183 true true false false = .determinado true ∧
    incentivosResidenciaFiscalArt4 50 50 false false false true = .determinado true ∧
    incentivosExoneracionIndustriaBasicaAnios false = .determinado 10 ∧
    incentivosExoneracionIndustriaBasicaAnios true = .determinado 12 ∧
    incentivosTarifaSociedadesHistorica2014Art18 0 false = .determinado {{ num := 22, den := 100 }} ∧
    incentivosTarifaSociedadesHistorica2014Art18 50 false = .determinado {{ num := 25, den := 100 }} ∧
    solidaridadMesesRemuneracionArt3 20000 true = .determinado 0 ∧
    solidaridadMesesRemuneracionArt3 20000 false = .determinado 8 ∧
    solidaridadMultaMoraMensualQ 1000 2 = .determinado {{ num := 6000, den := 100 }} ∧
    solidaridadCuotaManoObra75 75 100 true = .determinado true ∧
    solidaridadCuotaManoObra75 74 100 true = .determinado false := by
  decide +kernel

/-- Certifica reglas ejecutables de Alivio Financiero, Crisis Bancaria 1999, Equilibrio y Fomento Productivo. -/
theorem f5c_a1_alivio_crisis_equilibrio_fomento :
    alivioSeguroDesempleoElegible 24 6 10 10 true true false true = .determinado true ∧
    alivioSeguroDesempleoElegible 24 6 10 10 false true false true = .determinado false ∧
    alivioSeguroDesempleoElegible 24 6 9 10 true true false true =
      .entradaInvalida "El día de solicitud no puede exceder los días efectivos en situación de desempleo" ∧
    alivioPlanPagosSriValido 12 60 true true true false = .determinado true ∧
    alivioPlanPagosSriValido 12 60 false true true false = .determinado false ∧
    crisisBancariaPagoAcreenciaTope75k 90000 20000 180 365 false true = .determinado 55000 ∧
    crisisBancariaPagoAcreenciaTope75k 50000 0 180 366 false true = .determinado 0 ∧
    crisisBancariaSancionFiduciaria false = .determinado (.multaSbu 20) ∧
    crisisBancariaSancionFiduciaria true = .determinado .suspensionAutorizacionHastaCumplir ∧
    equilibrioRemisionInteresesCgePct 60 true true = .determinado {{ num := 100, den := 100 }} ∧
    equilibrioRemisionInteresesCgePct 61 true true = .determinado {{ num := 50, den := 100 }} ∧
    equilibrioRemisionInteresesCgePct 60 false true = .determinado {{ num := 0, den := 100 }} ∧
    equilibrioRebajaIceVehiculo30k 30000 140 true true true true = .determinado true ∧
    equilibrioRebajaIceVehiculo30k 29000 140 true false true true = .determinado false ∧
    fomentoReduccionIessPct 90 false = .determinado {{ num := 99, den := 100 }} ∧
    fomentoReduccionIessPct 91 false = .determinado {{ num := 75, den := 100 }} ∧
    fomentoReduccionIessPct 200 true = .determinado {{ num := 99, den := 100 }} ∧
    fomentoFacilidadesSubsistentes 24 1 = .determinado true ∧
    fomentoFacilidadesSubsistentes 24 2 = .determinado false := by
  decide +kernel

/-- Certifica reglas ejecutables de Reactivación, Reestructuración Banca Pública, Reforma Finanzas Públicas y Trole I. -/
theorem f5c_a1_reactivacion_reestructuracion_finanzas_trole :
    reactivacionPlanPagosRangoSbu 50 48 120 false false false = .determinado true ∧
    reactivacionPlanPagosRangoSbu 50 72 90 false true true = .determinado true ∧
    reactivacionPlanPagosRangoSbu 50 72 90 false true false = .determinado false ∧
    reactivacionRebajaTierrasRuralesTope 100 2017 true = .determinado 2 ∧
    reactivacionRebajaTierrasRuralesTope 100 2017 false =
      .indeterminadoL4 "DT 9.ª remite desgravaciones, equivalencias y liquidación efectiva al Reglamento (tope máximo legal 2 SBU)" ∧
    reactivacionRebajaTierrasRuralesTope 100 2018 true = .determinado 0 ∧
    reestructuracionPlazoYTasa5Pct 12 1 true = .determinado {{ num := 5, den := 100 }} ∧
    reestructuracionPlazoYTasa5Pct 12 2 true =
      .entradaInvalida "Art. 5 limita la gracia incluida en créditos hipotecarios a 1 año" ∧
    reestructuracionReactivaCoactiva6m 6 true = .determinado false ∧
    reestructuracionReactivaCoactiva6m 7 true = .determinado true ∧
    reestructuracionVinculado25k 25000 = .determinado true ∧
    reestructuracionVinculado25k 25001 = .determinado false ∧
    finanzasPublicasMultaPatrimonio3Pct 1000 3 = .determinado {{ num := 9000, den := 100 }} ∧
    finanzasPublicasTransferencia10Pct 5000 true = .determinado {{ num := 50000, den := 100 }} ∧
    finanzasPublicasTransferencia10Pct 5000 false = .determinado {{ num := 0, den := 100 }} ∧
    troleLimiteVentaSectorPrivado51 51 true = .determinado true ∧
    troleLimiteVentaSectorPrivado51 52 true = .determinado false ∧
    troleTasasInteresDolarYNoCongelacion true false = .determinado true ∧
    troleTasasInteresDolarYNoCongelacion true true = .determinado false := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def construir_a3_lean(cab: str, area_obj: dict) -> str:
    imports, defs_anclas, conj_anclas = _bloque_anclas_area(area_obj)
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
{imports}

/-!
# LeyesEc.Fase5.GrupoACierre.A3GrupoA — Cierre de la última ley pendiente de Grupo A en A3

Cierra el 100 % del Grupo A en el Área A3 (`5` en Fase 4D + `1` en Fase 5C = `6/6`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

{defs_anclas}

/-- Mujeres Emprendedoras DR 6.ª (reforma art. 358 COMF): evalúa independientemente el límite de `≤ 4` años
    a partir de la última fecha de vigencia de la operación de crédito y el límite de `≤ 2` años anteriores
    a la fecha de expedición del reporte crediticio. -/
def mujeresEmprendedorasReporteCrediticioValido
    (aniosDesdeUltimaVigencia aniosDesdeExpedicionReporte : Nat) : Eval5C Bool :=
  .determinado (aniosDesdeUltimaVigencia ≤ 4 && aniosDesdeExpedicionReporte ≤ 2)

/-- Mujeres Emprendedoras DT 1.ª, 5.ª y 9.ª: reglamento ≤ 180 d, pagos MEF ≤ 60 d, programa garantías CFN ≤ 3 meses. -/
def mujeresEmprendedorasPlazosImplementacion (diasReglamento diasPagosMef mesesGarantiasCfn : Nat) : Eval5C Bool :=
  .determinado (diasReglamento ≤ 180 && diasPagosMef ≤ 60 && mesesGarantiasCfn ≤ 3)

/-- Certifica en kernel (`decide +kernel`) las 5 anclas `.vigente` de la ley pendiente de Grupo A en A3. -/
theorem f5c_a3_anclas_vigentes :
{conj_anclas} := by
  decide +kernel

/-- Teorema universal A3: `mujeresEmprendedorasReporteCrediticioValido` aprueba si y solo si ambas cotas
    independientes (`≤ 4` años desde última vigencia y `≤ 2` años desde expedición) se cumplen. -/
theorem f5c_a3_universal_cotas_independientes :
    ∀ h r : Nat,
      mujeresEmprendedorasReporteCrediticioValido h r = .determinado true ↔ (h ≤ 4 ∧ r ≤ 2) := by
  intro h r
  unfold mujeresEmprendedorasReporteCrediticioValido
  simp [Bool.and_eq_true]

/-- Certifica reglas ejecutables de la Ley Orgánica para Impulsar la Economía de las Mujeres Emprendedoras. -/
theorem f5c_a3_mujeres_emprendedoras :
    mujeresEmprendedorasReporteCrediticioValido 4 2 = .determinado true ∧
    mujeresEmprendedorasReporteCrediticioValido 1 2 = .determinado true ∧
    mujeresEmprendedorasReporteCrediticioValido 4 3 = .determinado false ∧
    mujeresEmprendedorasReporteCrediticioValido 5 2 = .determinado false ∧
    mujeresEmprendedorasPlazosImplementacion 180 60 3 = .determinado true ∧
    mujeresEmprendedorasPlazosImplementacion 180 61 3 = .determinado false := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def construir_a4_lean(cab: str, area_obj: dict) -> str:
    imports, defs_anclas, conj_anclas = _bloque_anclas_area(area_obj)
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
{imports}

/-!
# LeyesEc.Fase5.GrupoACierre.A4GrupoA — 11 leyes sustantivas restantes de A4

Cierra el 100 % del Grupo A en el Área A4 (`7` en Fase 4D + `11` en Fase 5C = `18/18`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

{defs_anclas}

/-- Causales de destitución de la CCCC (art. 15 lits. a–f). -/
inductive CausalCccc where
  | a | b | c | d | e | f
  deriving DecidableEq, Repr

/-- CCCC art. 16: suspensión automática al iniciar proceso solo por causales `b, c, d, e` del art. 15. -/
def ccccSuspensionPorCausalDestitucion (causal : CausalCccc) : Eval5C Bool :=
  match causal with
  | .b | .c | .d | .e => .determinado true
  | .a | .f           => .determinado false

/-- CCCC arts. 19, 20 y 21: términos hábiles máximos del procedimiento disciplinario
    (contestación ≤ 15, convocatoria ≤ 3, prueba ≤ 15, valoración ≤ 10, resolución ≤ 10). -/
def ccccTerminosHabilesProcesoDisciplinario
    (diasHabilesContestacion diasHabilesConvocatoria diasHabilesPrueba diasHabilesValoracion diasHabilesResolucion : Nat) :
    Eval5C Bool :=
  .determinado (
    diasHabilesContestacion ≤ 15 &&
    diasHabilesConvocatoria ≤ 3 &&
    diasHabilesPrueba ≤ 15 &&
    diasHabilesValoracion ≤ 10 &&
    diasHabilesResolucion ≤ 10
  )

/-- Nivel de clasificación de información de inteligencia (Seguridad Pública art. 19). -/
inductive NivelClasificacionSp where
  | reservada | secreta | secretisima
  deriving DecidableEq, Repr

/-- Seguridad Pública art. 19 (nota: convive con referencias moduladas por auto 86-25-IN en Ley de Inteligencia):
    desclasificación a 5 años (reservada), 10 años (secreta), 15 años (secretísima); reclasificación motivada → `.indeterminadoL4`. -/
def seguridadPublicaDesclasificacionAnios (nivel : NivelClasificacionSp) (reclasificada : Bool) : Eval5C Nat :=
  match nivel with
  | .reservada   => .determinado 5
  | .secreta     => .determinado 10
  | .secretisima =>
      if reclasificada then .indeterminadoL4 "Art. 19 permite reclasificación motivada de información secretísima"
      else .determinado 15

/-- Seguridad Pública art. 20 (nota: modulación 86-25-IN documentada): resolución judicial ≤ 24 h, autorización ≤ 60 d,
    y renovación por una sola vez sujeta a solicitud debidamente justificada y nueva autorización del juez interviniente. -/
def seguridadPublicaOperacionEncubiertaPlazo
    (horasJuez diasAutorizacion : Nat)
    (esRenovacion yaRenovada solicitudJustificada nuevaAutorizacionJuez : Bool) : Eval5C Bool :=
  if esRenovacion && (yaRenovada || !solicitudJustificada || !nuevaAutorizacionJuez) then
    .determinado false
  else .determinado (horasJuez ≤ 24 && diasAutorizacion ≥ 1 && diasAutorizacion ≤ 60)

/-- Seguridad Pública art. 31: notificación del estado de excepción o renovación en ≤ 48 horas; caso contrario caduca. -/
def seguridadPublicaNotificacionExcepcion48h (horasNotificacion : Nat) : Eval5C Bool :=
  .determinado (horasNotificacion ≤ 48)

/-- Servicio Militar Obligatorio art. 71: anticipo ≤ 1 año y diferimiento ≤ 2 años (excluyentes). -/
def servicioMilitarAnticipoYDiferimiento (aniosAnticipo aniosDiferimiento : Nat) : Eval5C Bool :=
  if aniosAnticipo > 0 && aniosDiferimiento > 0 then
    .entradaInvalida "No pueden concurrir simultáneamente anticipo y diferimiento"
  else .determinado (aniosAnticipo ≤ 1 && aniosDiferimiento ≤ 2)

/-- Servicio Militar Obligatorio art. 81: sueldo en llamamiento de reservas (mes 1 = 100 %, mes 2 = 50 %, mes 3 = 25 %). -/
def servicioMilitarSueldoReservaPct (mesAusencia : Nat) : Eval5C Q5C :=
  match mesAusencia with
  | 1 => .determinado {{ num := 100, den := 100 }}
  | 2 => .determinado {{ num := 50, den := 100 }}
  | 3 => .determinado {{ num := 25, den := 100 }}
  | _ => .entradaInvalida "El art. 81 regula los meses 1, 2 y 3 de ausencia"

/-- Servicio Militar Obligatorio art. 67: licencia final militar al cumplir 55 años de edad. -/
def servicioMilitarLicenciaFinal55 (edad : Nat) : Eval5C Bool :=
  .determinado (edad ≥ 55)

/-- Servicio Militar Obligatorio art. 20: legalización de situación militar dentro de 30 días desde el arribo al país. -/
def servicioMilitarRetornoExterior30d (diasDesdeArribo : Nat) : Eval5C Bool :=
  .determinado (diasDesdeArribo ≤ 30)

/-- Situación Militar y Ascenso arts. 31, 36 y 37: reserva de vacante ≤ 6 meses, mala conducta ≤ 60 d,
    y no separación si el proceso sub judice no excede de un año civil ni existe sentencia condenatoria. -/
def situacionMilitarDisponibilidadYVacante
    (mesesLicenciaVacante diasMalaConducta : Nat)
    (subJudiceExcedeUnAnioCivil sentenciaCondenatoria : Bool) : Eval5C Bool :=
  .determinado (
    mesesLicenciaVacante ≤ 6 &&
    diasMalaConducta ≤ 60 &&
    !subJudiceExcedeUnAnioCivil &&
    !sentenciaCondenatoria
  )

/-- Situación Militar y Ascenso art. 97: lista de selección por mérito exige ≥ 4 circunstancias, indispensables `d` y `e`, y mayoría absoluta. -/
def situacionMilitarSeleccionMerito
    (numCircunstancias : Nat) (cumpleD cumpleE : Bool) (votosFavor totalVocales : Nat) : Eval5C Bool :=
  if totalVocales == 0 then .entradaInvalida "El Consejo Superior debe tener vocales"
  else if votosFavor > totalVocales then .entradaInvalida "Los votos a favor no pueden exceder el total de vocales"
  else .determinado (numCircunstancias ≥ 4 && cumpleD && cumpleE && votosFavor * 2 > totalVocales)

/-- Estado funcional policial (Situación Policial art. 73). -/
inductive EstadoPolicial5C where
  | servicioActivo | transitoria | pasivo
  deriving DecidableEq, Repr

/-- Clase de garantía (Situación Policial art. 73: prohíbe solo causas políticas o servicios administrativos en activo/transitoria). -/
inductive ClaseGarantiaPolicial where
  | causaPolitica | servicioAdministrativo | otraGarantiaPrivada
  deriving DecidableEq, Repr

/-- Situación Policial arts. 27 y 31: reserva de vacante hasta 3 meses y transitoria por mala conducta ≤ 60 días
    percibiendo el `50 %` del sueldo. -/
def situacionPolicialVacanteYTransitoria (mesesVacante diasTransitoria : Nat) : Eval5C Q5C :=
  if mesesVacante > 3 then .entradaInvalida "Art. 27 limita la reserva de vacante a 3 meses"
  else if diasTransitoria > 60 then .entradaInvalida "Art. 31 limita la transitoria por mala conducta a 60 días"
  else .determinado {{ num := 50, den := 100 }}

/-- Situación Policial art. 73: prohíbe únicamente a funcionarios en servicio activo o en transitoria
    servir de garantes en causas políticas o en servicios administrativos. -/
def situacionPolicialGarantiaPermitida (estado : EstadoPolicial5C) (garantia : ClaseGarantiaPolicial) : Eval5C Bool :=
  match estado, garantia with
  | .servicioActivo, .causaPolitica => .determinado false
  | .servicioActivo, .servicioAdministrativo => .determinado false
  | .transitoria, .causaPolitica => .determinado false
  | .transitoria, .servicioAdministrativo => .determinado false
  | _, _ => .determinado true

/-- Trata de Personas art. 42: para víctimas mayores de 18 años el acogimiento es estrictamente voluntario;
    para menores de 18 años remite al régimen protector integral → `.indeterminadoL4`. -/
def trataAcogimientoVoluntarioAdultos (edad : Nat) (consintio : Bool) : Eval5C Bool :=
  if edad > 18 then .determinado consintio
  else .indeterminadoL4 "Art. 42 regula el acogimiento voluntario para mayores de 18 años; menores sujetos a régimen protector integral"

/-- Trata de Personas DT 1.ª, 2.ª y 3.ª: reglamento ≤ 90 d, protocolos ≤ 90 d, plan nacional ≤ 12 meses. -/
def trataPlazosReglamentoYPlan (diasReglamento diasProtocolos mesesPlan : Nat) : Eval5C Bool :=
  .determinado (diasReglamento ≤ 90 && diasProtocolos ≤ 90 && mesesPlan ≤ 12)

/-- Personas Desaparecidas art. 22: la búsqueda NO concluye ni por muerte presunta; únicamente concluye
    cuando el paradero cierto o los restos identificados han sido certificados por la autoridad competente. -/
def desaparecidasBusquedaNoConcluye
    (paraderoCiertoCertificado restosIdentificadosCertificados muertePresuntaDeclarada : Bool) : Eval5C Bool :=
  let _ := muertePresuntaDeclarada
  .determinado (!(paraderoCiertoCertificado || restosIdentificadosCertificados))

/-- Personas Desaparecidas art. 47 y DT 1.ª/3.ª: entrega de información al Registro Nacional en término ≤ 5 días. -/
def desaparecidasEntregaInformacion5d (diasEntrega : Nat) : Eval5C Bool :=
  .determinado (diasEntrega ≤ 5)

/-- Cooperación con la CPI arts. 11, 14 y 17: controla de forma independiente el tope de detención ≤ 60 d
    y el plazo de entrega ≤ 30 d contados desde que existe decisión definitiva de entrega (causa justificada → `.indeterminadoL4`). -/
def cpiDetencionYEntregaPlazos
    (diasDetencion diasEntregaDesdeDecision : Nat)
    (decisionDefinitivaEmitida retrasoJustificadoProvidencia : Bool) : Eval5C Bool :=
  if diasDetencion > 60 then .determinado false
  else if !decisionDefinitivaEmitida then
    .indeterminadoL4 "Art. 17 cuenta el plazo de 30 días a partir de la decisión definitiva de entrega"
  else if diasEntregaDesdeDecision ≤ 30 then .determinado true
  else if retrasoJustificadoProvidencia then
    .indeterminadoL4 "Art. 17 permite superar 30 días cuando constan causas debidamente justificadas en providencia CNJ"
  else .determinado false

/-- Cooperación con la CPI art. 20: detención por aterrizaje imprevisto en ningún caso puede prolongarse más de 96 horas. -/
def cpiAterrizajeImprevistoDetencionValida (horasDetencion : Nat) : Eval5C Bool :=
  .determinado (horasDetencion ≤ 96)

/-- Ley de Inteligencia art. 12: requisitos acumulativos de la máxima autoridad del Sistema Nacional de Inteligencia
    (incluyendo no servicio activo en FFAA, Policía ni entidades complementarias de seguridad, y requisitos LOSEP). -/
def inteligenciaRequisitosMaximaAutoridad
    (ecuatorianoNacimiento goceDerechosPoliticos sinSentenciaDelito
     noServicioActivoFfaaPnNiComplementarias aproboConfianza sinInhabilidad cumpleRequisitosLosep : Bool) : Eval5C Bool :=
  .determinado (
    ecuatorianoNacimiento && goceDerechosPoliticos && sinSentenciaDelito &&
    noServicioActivoFfaaPnNiComplementarias && aproboConfianza && sinInhabilidad && cumpleRequisitosLosep
  )

/-- Ley de Inteligencia art. 57: si existió clasificación y al levantarse se conocen indicios de responsabilidad,
    se presume retroactivamente que operó la interrupción de prescripción y caducidad (reiniciándose el cómputo
    desde el acceso público); también permanece interrumpida mientras la información sigue clasificada. -/
def inteligenciaInterrupcionPrescripcion
    (infoClasificadaActualmente existioClasificacion indiciosResponsabilidad conocidosTrasLevantamiento : Bool) : Eval5C Bool :=
  if existioClasificacion && indiciosResponsabilidad && conocidosTrasLevantamiento then
    .determinado true
  else .determinado infoClasificadaActualmente

/-- Nivel de evento deportivo según asistencia de espectadores y participantes (Violencia en el Deporte art. 5). -/
inductive NivelEventoDeportivo where
  | micro | meso | macro | mega
  deriving DecidableEq, Repr

/-- Autoridad competente para aprobar el Plan de Seguridad según aforo autorizado (Violencia en el Deporte art. 12 lit. a). -/
inductive AutoridadPlanDeporte where
  | gadMunicipal | enteRectorRiesgos
  deriving DecidableEq, Repr

/-- Violencia en el Deporte art. 5: clasificación exacta por espectadores y participantes
    (`1..500` micro, `501..1500` meso, `1501..5000` macro, `5001+` mega). -/
def violenciaDeporteClasificarAsistencia (asistentesArt5 : Nat) : Eval5C NivelEventoDeportivo :=
  if asistentesArt5 == 0 then .entradaInvalida "El número de asistentes del evento deportivo debe ser positivo"
  else if asistentesArt5 ≤ 500 then .determinado .micro
  else if asistentesArt5 ≤ 1500 then .determinado .meso
  else if asistentesArt5 ≤ 5000 then .determinado .macro
  else .determinado .mega

/-- Violencia en el Deporte art. 12 lit. a): GAD municipal/metropolitano si aforo autorizado ≤ 5000;
    ente rector de riesgos si aforo autorizado > 5000. -/
def violenciaDeporteAutoridadPlan (aforoAutorizadoArt12 : Nat) : Eval5C AutoridadPlanDeporte :=
  if aforoAutorizadoArt12 == 0 then .entradaInvalida "El aforo autorizado del evento deportivo debe ser positivo"
  else if aforoAutorizadoArt12 ≤ 5000 then .determinado .gadMunicipal
  else .determinado .enteRectorRiesgos

/-- Apoyo Complementario FFAA a Policía arts. 9 y 16: renovación por una sola vez ≤ 30 días, con ≥ 10 días de antelación
    compatibles con la duración del decreto inicial (`diasAntelacion ≤ diasInicial ≤ 180`) y persistencia de causas. -/
def apoyoFfaaRenovacionValida
    (diasInicial diasRenovacion diasAntelacion : Nat) (persistenCausas yaRenovado : Bool) : Eval5C Bool :=
  if diasInicial == 0 || diasInicial > 180 || diasAntelacion > diasInicial then
    .entradaInvalida "La antelación de renovación debe ser compatible con el decreto inicial (1..180 días)"
  else .determinado (
    persistenCausas && !yaRenovado &&
    diasRenovacion ≥ 1 && diasRenovacion ≤ 30 &&
    diasAntelacion ≥ 10
  )

/-- Apoyo Complementario FFAA a Policía arts. 9, 10 y 12: plazo inicial ≤ 180 d, sesión COSEPE ≤ 24 h y decreto de cese ≤ 48 h. -/
def apoyoFfaaPlazosCosepeYCese (diasInicial horasCosepe horasDecretoCese : Nat) : Eval5C Bool :=
  .determinado (diasInicial ≥ 1 && diasInicial ≤ 180 && horasCosepe ≤ 24 && horasDecretoCese ≤ 48)

/-- Certifica en kernel (`decide +kernel`) que las {area_obj["total_anclas"]} anclas de las 11 leyes de A4 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a4_anclas_vigentes :
{conj_anclas} := by
  decide +kernel

/-- Teorema universal A4: la declaratoria de muerte presunta jamás altera la obligación de continuar la búsqueda (art. 22). -/
theorem f5c_a4_desaparecidas_muerte_presunta_irrelevante :
    ∀ (p r : Bool), desaparecidasBusquedaNoConcluye p r true = desaparecidasBusquedaNoConcluye p r false := by
  intro p r
  rfl

/-- Teorema universal A4: bajo igualdad de asistencia y aforo autorizado (`n > 0`), evento `.mega` coincide
    exactamente con la competencia del ente rector de riesgos. -/
theorem f5c_a4_deporte_alineacion_universal :
    ∀ n : Nat, n > 0 →
      (violenciaDeporteClasificarAsistencia n = .determinado .mega ↔
       violenciaDeporteAutoridadPlan n = .determinado .enteRectorRiesgos) := by
  intro n hn
  unfold violenciaDeporteClasificarAsistencia violenciaDeporteAutoridadPlan
  have hne : (n == 0) = false := by
    cases n with
    | zero => omega
    | succ k => rfl
  simp only [hne, Bool.false_eq_true, ↓reduceIte]
  by_cases h500 : n ≤ 500
  · have h5000 : n ≤ 5000 := by omega
    simp [h500, h5000]
  · by_cases h1500 : n ≤ 1500
    · have h5000 : n ≤ 5000 := by omega
      simp [h500, h1500, h5000]
    · by_cases h5000 : n ≤ 5000
      · simp [h500, h1500, h5000]
      · simp [h500, h1500, h5000]

/-- Teorema universal A4: toda renovación válida de Apoyo Complementario FFAA garantiza techo acumulado `≤ 210` días. -/
theorem f5c_a4_apoyo_ffaa_techo_210 :
    ∀ (dIni dRen dAnt : Nat) (pc yr : Bool),
      apoyoFfaaRenovacionValida dIni dRen dAnt pc yr = .determinado true →
      dIni + dRen ≤ 210 := by
  intro dIni dRen dAnt pc yr h
  unfold apoyoFfaaRenovacionValida at h
  split at h
  · simp at h
  · rename_i hneg
    simp [Bool.and_eq_true] at h
    have hle180 : dIni ≤ 180 := by
      by_cases hle : dIni ≤ 180
      · exact hle
      · exfalso
        apply hneg
        have : dIni > 180 := by omega
        simp [this]
    omega

/-- Certifica reglas ejecutables de CCCC, Seguridad Pública, Servicio Militar, Situación Militar y Situación Policial. -/
theorem f5c_a4_cccc_seguridad_militar_policial :
    ccccSuspensionPorCausalDestitucion .b = .determinado true ∧
    ccccSuspensionPorCausalDestitucion .a = .determinado false ∧
    ccccTerminosHabilesProcesoDisciplinario 15 3 15 10 10 = .determinado true ∧
    seguridadPublicaDesclasificacionAnios .reservada false = .determinado 5 ∧
    seguridadPublicaDesclasificacionAnios .secreta false = .determinado 10 ∧
    seguridadPublicaDesclasificacionAnios .secretisima false = .determinado 15 ∧
    seguridadPublicaDesclasificacionAnios .secretisima true =
      .indeterminadoL4 "Art. 19 permite reclasificación motivada de información secretísima" ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true false true true = .determinado true ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true false false true = .determinado false ∧
    seguridadPublicaOperacionEncubiertaPlazo 24 60 true true true true = .determinado false ∧
    seguridadPublicaNotificacionExcepcion48h 48 = .determinado true ∧
    seguridadPublicaNotificacionExcepcion48h 49 = .determinado false ∧
    servicioMilitarAnticipoYDiferimiento 1 0 = .determinado true ∧
    servicioMilitarAnticipoYDiferimiento 0 2 = .determinado true ∧
    servicioMilitarSueldoReservaPct 1 = .determinado {{ num := 100, den := 100 }} ∧
    servicioMilitarSueldoReservaPct 2 = .determinado {{ num := 50, den := 100 }} ∧
    servicioMilitarSueldoReservaPct 3 = .determinado {{ num := 25, den := 100 }} ∧
    servicioMilitarLicenciaFinal55 55 = .determinado true ∧
    servicioMilitarRetornoExterior30d 30 = .determinado true ∧
    situacionMilitarDisponibilidadYVacante 6 60 false false = .determinado true ∧
    situacionMilitarSeleccionMerito 4 true true 4 7 = .determinado true ∧
    situacionPolicialVacanteYTransitoria 3 60 = .determinado {{ num := 50, den := 100 }} ∧
    situacionPolicialGarantiaPermitida .servicioActivo .causaPolitica = .determinado false ∧
    situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado true ∧
    situacionPolicialGarantiaPermitida .pasivo .causaPolitica = .determinado true := by
  decide +kernel

/-- Certifica reglas ejecutables de Trata, Personas Desaparecidas, Cooperación CPI, Inteligencia, Violencia Deporte y Apoyo FFAA. -/
theorem f5c_a4_trata_desaparecidas_cpi_inteligencia_deporte_apoyo :
    trataAcogimientoVoluntarioAdultos 19 false = .determinado false ∧
    trataAcogimientoVoluntarioAdultos 19 true = .determinado true ∧
    trataAcogimientoVoluntarioAdultos 17 false =
      .indeterminadoL4 "Art. 42 regula el acogimiento voluntario para mayores de 18 años; menores sujetos a régimen protector integral" ∧
    trataPlazosReglamentoYPlan 90 90 12 = .determinado true ∧
    desaparecidasBusquedaNoConcluye false false true = .determinado true ∧
    desaparecidasBusquedaNoConcluye true false false = .determinado false ∧
    desaparecidasEntregaInformacion5d 5 = .determinado true ∧
    cpiDetencionYEntregaPlazos 60 30 true false = .determinado true ∧
    cpiDetencionYEntregaPlazos 60 31 true true =
      .indeterminadoL4 "Art. 17 permite superar 30 días cuando constan causas debidamente justificadas en providencia CNJ" ∧
    cpiDetencionYEntregaPlazos 60 10 false false =
      .indeterminadoL4 "Art. 17 cuenta el plazo de 30 días a partir de la decisión definitiva de entrega" ∧
    cpiAterrizajeImprevistoDetencionValida 96 = .determinado true ∧
    cpiAterrizajeImprevistoDetencionValida 97 = .determinado false ∧
    inteligenciaRequisitosMaximaAutoridad true true true true true true true = .determinado true ∧
    inteligenciaInterrupcionPrescripcion false true true true = .determinado true ∧
    inteligenciaInterrupcionPrescripcion true false false false = .determinado true ∧
    violenciaDeporteClasificarAsistencia 500 = .determinado .micro ∧
    violenciaDeporteClasificarAsistencia 501 = .determinado .meso ∧
    violenciaDeporteClasificarAsistencia 5000 = .determinado .macro ∧
    violenciaDeporteClasificarAsistencia 5001 = .determinado .mega ∧
    violenciaDeporteAutoridadPlan 5000 = .determinado .gadMunicipal ∧
    violenciaDeporteAutoridadPlan 5001 = .determinado .enteRectorRiesgos ∧
    apoyoFfaaRenovacionValida 180 30 10 true false = .determinado true ∧
    apoyoFfaaRenovacionValida 180 30 9 true false = .determinado false ∧
    apoyoFfaaPlazosCosepeYCese 180 24 48 = .determinado true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def construir_a5_lean(cab: str, area_obj: dict) -> str:
    imports, defs_anclas, conj_anclas = _bloque_anclas_area(area_obj)
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
{imports}

/-!
# LeyesEc.Fase5.GrupoACierre.A5GrupoA — 4 leyes sustantivas restantes de A5 + discontinuidad descriptiva `D5C_11`

Cierra el 100 % del Grupo A en el Área A5 (`8` en Fase 4D + `4` en Fase 5C = `12/12`) y
modela con rigor prudencial (abstención `.indeterminadoL4` en 17 y 18, descarte `D5C_11`)
la discontinuidad descriptiva del Sistema C de la Ley Orgánica de Hogares de Protección Social.
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

{defs_anclas}

/-- Categoría de beneficiario familiar en la Ley de Reparación por Femicidio (arts. 4 y 15). -/
inductive CategoriaFamiliarFemicidio where
  | nucleoDirecto
  | otroFamiliarDependiente (gradoConsanguinidad : Nat)
  | noDependienteFueraNucleo
  deriving DecidableEq, Repr

/-- Femicidio art. 4: exención de tasas notariales, consulares, registro y peritajes para hijas, hijos,
    madres, padres (núcleo directo) y familiares dependientes hasta el 4.º grado de consanguinidad. -/
def femicidioExencionTasasArt4 (fam : CategoriaFamiliarFemicidio) : Eval5C Bool :=
  match fam with
  | .nucleoDirecto => .determinado true
  | .otroFamiliarDependiente g =>
      if g == 0 then .entradaInvalida "El grado de consanguinidad debe ser positivo"
      else .determinado (g ≤ 4)
  | .noDependienteFueraNucleo => .determinado false

/-- Femicidio art. 15: acceso a líneas de crédito preferentes con tasas reducidas para beneficiarios
    del art. 4 y adicionalmente para quienes ejerzan su cuidado. -/
def femicidioCreditoPreferenteArt15 (fam : CategoriaFamiliarFemicidio) (ejerceCuidado : Bool) : Eval5C Bool :=
  if ejerceCuidado then .determinado true
  else femicidioExencionTasasArt4 fam

/-- Femicidio DT 3.ª y 12.ª: recopilación registro ≤ 30 días y reglamento ≤ 90 días. -/
def femicidioPlazosRegistroYReglamento (diasRegistro diasReglamento : Nat) : Eval5C Bool :=
  .determinado (diasRegistro ≤ 30 && diasReglamento ≤ 90)

/-- Establecimientos expresamente descritos en el Título IV (arts. 25 y 27) de Hogares de Protección Social.
    La edad 14 cumple simultáneamente ambos rangos expresos (`10 a 14` y `14 a 16`). -/
inductive EstablecimientoSistemaC where
  | casaDeMenores
  | escuelaDelTrabajo
  | ambosCasaOEscuela14
  deriving DecidableEq, Repr

/-- Hogares de Protección Social art. 24: dominio etario declarado del Sistema C (`10 a 14` y `14 a 18` → `[10, 18]`). -/
def hogaresEnDominioSistemaC (edad : Nat) : Bool :=
  10 ≤ edad && edad ≤ 18

/-- Hogares de Protección Social arts. 25 y 27: unión de los dos rangos etarios expresamente descritos (`[10, 14] ∪ [14, 16]`). -/
def hogaresEnRangoDescritoArts25y27 (edad : Nat) : Bool :=
  (10 ≤ edad && edad ≤ 14) || (14 ≤ edad && edad ≤ 16)

/-- Hogares de Protección Social arts. 24, 25 y 27 (modelo abierto prudencial `D5C_11`):
    - `10..13` → `.casaDeMenores`;
    - `14` → `.ambosCasaOEscuela14` (concurrencia textual arts. 25 y 27);
    - `15..16` → `.escuelaDelTrabajo`;
    - `17..18` → `.indeterminadoL4` (discontinuidad descriptiva: el art. 24 refiere establecimientos «existentes o que se crearen» y el art. 3 deja abierta su creación, sin prohibición cerrada). -/
def hogaresSistemaCEstablecimiento (edad : Nat) : Eval5C EstablecimientoSistemaC :=
  if 10 ≤ edad && edad < 14 then .determinado .casaDeMenores
  else if edad == 14 then .determinado .ambosCasaOEscuela14
  else if 14 < edad && edad ≤ 16 then .determinado .escuelaDelTrabajo
  else if 17 ≤ edad && edad ≤ 18 then
    .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado"
  else
    .entradaInvalida "Edad fuera del rango etario 10..18 declarado en el art. 24 del Sistema C"

/-- Hogares de Protección Social art. 40: requisitos específicos de Director General (título bachiller/normalista,
    ≥ 10 años en Magisterio primario o especial, cargo de Visitador Escolar/Director de Estudios/Inspector de Educación
    Primaria y Normal, sin conducta inmoral ni enfermedad contagiosa). -/
def hogaresDirectorGeneralRequisitos
    (tituloBachillerONormalista : Bool) (aniosMagisterioPrimarioOEspecial : Nat)
    (cargoVisitadorDirectorOInspectorPrimariaNormal sinConductaInmoral sinEnfermedadContagiosa : Bool) : Eval5C Bool :=
  .determinado (
    tituloBachillerONormalista &&
    aniosMagisterioPrimarioOEspecial ≥ 10 &&
    cargoVisitadorDirectorOInspectorPrimariaNormal &&
    sinConductaInmoral &&
    sinEnfermedadContagiosa
  )

/-- Modalidad de voluntariado adolescente (Acción Voluntaria art. 9). -/
inductive ModalidadVoluntariadoAdol where
  | voluntariado
  | preVoluntariado
  | sinAutorizacion
  deriving DecidableEq, Repr

/-- Acción Voluntaria art. 9: regula el voluntariado de adolescentes (12 a < 18 años conforme CNA art. 4):
    16–17 años voluntariado con capacitación y consentimiento parental escrito; 12–15 años pre-voluntariado
    con consentimiento parental escrito; edades fuera del rango adolescente → `.indeterminadoL4`. -/
def voluntariadoEdadAdolescenteArt9
    (edad : Nat) (consentimientoParentalEscrito capacitacionInduccion : Bool) : Eval5C ModalidadVoluntariadoAdol :=
  if edad < 12 || edad ≥ 18 then
    .indeterminadoL4 "Art. 9 aplica específicamente a adolescentes conforme al Código de la Niñez y Adolescencia (12 a < 18 años)"
  else if !consentimientoParentalEscrito then .determinado .sinAutorizacion
  else if edad ≥ 16 then
    if capacitacionInduccion then .determinado .voluntariado else .determinado .sinAutorizacion
  else .determinado .preVoluntariado

/-- Acción Voluntaria art. 20: permiso laboral remunerado hasta 4 días laborables acumulados/año por capacitación
    con aviso previo al empleador y Talento Humano (≤ 48 h antes); períodos superiores por catástrofe/emergencia
    cuando la entidad lo requiera como imprescindible → `.indeterminadoL4`. -/
def voluntariadoPermisoCapacitacion4d
    (diasUsadosAnio diasSolicitados horasAvisoPrevio : Nat)
    (acreditado emergenciaCatastrofe requeridoImprescindible : Bool) : Eval5C Bool :=
  if !acreditado then .determinado false
  else if diasUsadosAnio + diasSolicitados ≤ 4 then .determinado (horasAvisoPrevio ≤ 48)
  else if emergenciaCatastrofe && requeridoImprescindible then
    .indeterminadoL4 "Art. 20 inc. 2 permite períodos superiores en catástrofe si la entidad lo requiere como imprescindible"
  else .determinado false

/-- Inmunidades Diplomáticas art. 22: techo ex-fábrica USD de automóvil para categorías 2.ª a 7.ª
    (1.ª categoría sin límite; revisión por Acuerdo Interministerial → `.indeterminadoL4`). -/
def inmunidadesTopeVehiculoUsd (categoria : Nat) (revisadoPorAcuerdo : Bool) : Eval5C Nat :=
  if revisadoPorAcuerdo then
    .indeterminadoL4 "Art. 22 inc. final permite revisión de límites mediante Acuerdo Interministerial"
  else
    match categoria with
    | 2 => .determinado 5800
    | 3 => .determinado 5200
    | 4 => .determinado 4600
    | 5 => .determinado 4000
    | 6 => .determinado 3400
    | 7 => .determinado 2800
    | _ => .entradaInvalida "Categoría con techo numérico ex-fábrica en art. 22 es 2..7 (1.ª sin límite)"

/-- Inmunidades Diplomáticas arts. 24 y 25: fracción exacta de derechos aduaneros por venta anticipada,
    exigiendo autorización y causal de traslado o defunción antes de 24 meses (régimen general `1/24` por mes faltante;
    con reciprocidad y legislación equivalente art. 25: `1/12` sobre 12 meses). -/
def inmunidadesFraccionDerechosVenta
    (mesesTranscurridos : Nat)
    (autorizacionVentaAnticipada esTrasladoODefuncion reciprocidadYLegislacionEquivalente : Bool) : Eval5C Q5C :=
  if mesesTranscurridos ≥ 24 then .determinado {{ num := 0, den := 24 }}
  else if !autorizacionVentaAnticipada || !esTrasladoODefuncion then
    .entradaInvalida "Art. 24 autoriza venta anticipada únicamente con autorización en caso de traslado o defunción"
  else if reciprocidadYLegislacionEquivalente then
    if mesesTranscurridos ≥ 12 then .determinado {{ num := 0, den := 12 }}
    else .determinado {{ num := 12 - mesesTranscurridos, den := 12 }}
  else
    .determinado {{ num := 24 - mesesTranscurridos, den := 24 }}

/-- Inmunidades Diplomáticas art. 33 y art. 69: primera instalación ≤ 120 días (ampliación justificada SENAE → `.indeterminadoL4`). -/
def inmunidadesPrimeraInstalacion120d (diasDesdeArribo : Nat) (ampliacionSenaeJustificada : Bool) : Eval5C Bool :=
  if diasDesdeArribo ≤ 120 then .determinado true
  else if ampliacionSenaeJustificada then
    .indeterminadoL4 "Art. 33 faculta al SENAE a ampliar el plazo de 120 días en casos justificados"
  else .determinado false

/-- Certifica en kernel (`decide +kernel`) que las 21 anclas de las 4 leyes de A5 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a5_anclas_vigentes :
{conj_anclas} := by
  decide +kernel

/-- Teorema universal descriptivo (`D5C_11`, no certificado como defecto cerrado): para todo `e : Nat`,
    `e` está en el dominio `[10, 18]` del art. 24 pero fuera de los rangos expresamente descritos en arts. 25 y 27
    (`[10, 14] ∪ [14, 16]`) si y solo si `e = 17 ∨ e = 18`. -/
theorem f5c_a5_D5C11_discontinuidad_descriptiva_sistema_c :
    ∀ e : Nat,
      (hogaresEnDominioSistemaC e = true ∧ hogaresEnRangoDescritoArts25y27 e = false) ↔
      (e = 17 ∨ e = 18) := by
  intro e
  unfold hogaresEnDominioSistemaC hogaresEnRangoDescritoArts25y27
  constructor
  · intro ⟨hdom, hfuera⟩
    simp [Bool.and_eq_true] at hdom
    simp [Bool.or_eq_false_iff] at hfuera
    omega
  · intro h1718
    rcases h1718 with rfl | rfl <;> decide

/-- Teorema universal prudencial (`D5C_11`): para `e = 17` y `e = 18`, `hogaresSistemaCEstablecimiento`
    se abstiene explícitamente con `.indeterminadoL4` respetando las cláusulas abiertas de los arts. 24 y 3. -/
theorem f5c_a5_D5C11_abstencion_prudencial_17_18 :
    ∀ e : Nat, (e = 17 ∨ e = 18) →
      hogaresSistemaCEstablecimiento e =
        .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado" := by
  intro e h
  rcases h with rfl | rfl <;> rfl

/-- Certifica reglas ejecutables de Femicidio, Hogares (arts. 24/25/27/40), Acción Voluntaria e Inmunidades Diplomáticas. -/
theorem f5c_a5_femicidio_hogares_voluntariado_inmunidades :
    femicidioExencionTasasArt4 .nucleoDirecto = .determinado true ∧
    femicidioExencionTasasArt4 (.otroFamiliarDependiente 4) = .determinado true ∧
    femicidioExencionTasasArt4 (.otroFamiliarDependiente 5) = .determinado false ∧
    femicidioCreditoPreferenteArt15 .noDependienteFueraNucleo true = .determinado true ∧
    femicidioPlazosRegistroYReglamento 30 90 = .determinado true ∧
    hogaresSistemaCEstablecimiento 14 = .determinado .ambosCasaOEscuela14 ∧
    hogaresSistemaCEstablecimiento 16 = .determinado .escuelaDelTrabajo ∧
    hogaresDirectorGeneralRequisitos true 10 true true true = .determinado true ∧
    hogaresDirectorGeneralRequisitos true 9 true true true = .determinado false ∧
    voluntariadoEdadAdolescenteArt9 16 true true = .determinado .voluntariado ∧
    voluntariadoEdadAdolescenteArt9 15 true false = .determinado .preVoluntariado ∧
    voluntariadoEdadAdolescenteArt9 11 true false =
      .indeterminadoL4 "Art. 9 aplica específicamente a adolescentes conforme al Código de la Niñez y Adolescencia (12 a < 18 años)" ∧
    voluntariadoPermisoCapacitacion4d 2 2 48 true false false = .determinado true ∧
    voluntariadoPermisoCapacitacion4d 3 2 24 true false false = .determinado false ∧
    voluntariadoPermisoCapacitacion4d 2 4 24 true true true =
      .indeterminadoL4 "Art. 20 inc. 2 permite períodos superiores en catástrofe si la entidad lo requiere como imprescindible" ∧
    inmunidadesTopeVehiculoUsd 2 false = .determinado 5800 ∧
    inmunidadesTopeVehiculoUsd 7 false = .determinado 2800 ∧
    inmunidadesFraccionDerechosVenta 18 true true false = .determinado {{ num := 6, den := 24 }} ∧
    inmunidadesFraccionDerechosVenta 24 false false false = .determinado {{ num := 0, den := 24 }} ∧
    inmunidadesFraccionDerechosVenta 9 true true true = .determinado {{ num := 3, den := 12 }} ∧
    inmunidadesPrimeraInstalacion120d 120 false = .determinado true ∧
    inmunidadesPrimeraInstalacion120d 121 true =
      .indeterminadoL4 "Art. 33 faculta al SENAE a ampliar el plazo de 120 días en casos justificados" := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def construir_a6_lean(cab: str, area_obj: dict) -> str:
    imports, defs_anclas, conj_anclas = _bloque_anclas_area(area_obj)
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
{imports}

/-!
# LeyesEc.Fase5.GrupoACierre.A6GrupoA — 10 leyes sustantivas restantes de A6

Cierra el 100 % del Grupo A en el Área A6 (`10` en Fase 4D + `10` en Fase 5C = `20/20`).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc

{defs_anclas}

/-- Medicamentos Genéricos art. 21: prohíbe venta/recepción en sector público con expiración < 12 meses (salvo degradables). -/
def medicamentosGenericosExpiracionSectorPublico (mesesHastaExpiracion : Nat) (degradablePorNaturaleza : Bool) : Eval5C Bool :=
  .determinado (degradablePorNaturaleza || mesesHastaExpiracion ≥ 12)

/-- Sanción tipada del art. 23 de Medicamentos Genéricos (separa multa de suspensión). -/
inductive SancionMedicamentosArt23 where
  | multaUsd (monto : Nat)
  deriving DecidableEq, Repr

/-- Medicamentos Genéricos art. 23: distingue explícitamente `0` (inválida), `1.ª` ocasión (`25..50 USD`),
    `2.ª` ocasión (`2×`), `3.ª` ocasión (suspensión discrecional 30..90 d → `.indeterminadoL4`) y `≥ 4.ª` ocasión (`.indeterminadoL4`). -/
def medicamentosGenericosSancionArt23 (numeroOcasion multaBaseUsd : Nat) : Eval5C SancionMedicamentosArt23 :=
  if multaBaseUsd < 25 || multaBaseUsd > 50 then
    .entradaInvalida "La multa base del art. 23 debe ubicarse entre 25 y 50 USD"
  else
    match numeroOcasion with
    | 0 => .entradaInvalida "El número de ocasión sancionatoria debe ser al menos 1"
    | 1 => .determinado (.multaUsd multaBaseUsd)
    | 2 => .determinado (.multaUsd (multaBaseUsd * 2))
    | 3 => .indeterminadoL4 "Art. 23 tercera ocasión impone suspensión profesional de 30 a 90 días (graduación discrecional)"
    | _ => .indeterminadoL4 "Art. 23 no fija sanción escalonada explícita más allá de la tercera ocasión"

/-- Extinción de Universidades arts. 3, 4 y DT 1.ª: archivos ≤ 30 d, fideicomiso ≤ 45 d, extinción ≤ 60 d,
    y plazo de liquidación de 3 años iniciales más hasta 2 prórrogas expresamente autorizadas por la junta (`≤ 3 + 3 * prorrogas`). -/
def extincionUniversidadesPlazosFideicomiso
    (diasArchivos diasFideicomiso diasExtincion aniosLiquidacion prorrogasAutorizadasJunta : Nat) : Eval5C Bool :=
  .determinado (
    diasArchivos ≤ 30 &&
    diasFideicomiso ≤ 45 &&
    diasExtincion ≤ 60 &&
    prorrogasAutorizadasJunta ≤ 2 &&
    aniosLiquidacion ≤ 3 + 3 * prorrogasAutorizadasJunta
  )

/-- Extinción de Universidades art. 12: extinción de acreencias no reclamadas en > 60 d, exceptuando trabajadores y sector público. -/
def extincionUniversidadesAcreenciaExtinguible (diasSinReclamo : Nat) (esTrabajadorOSectorPublico : Bool) : Eval5C Bool :=
  .determinado (!esTrabajadorOSectorPublico && diasSinReclamo > 60)

/-- Fortalecimiento Actividades Turísticas DT 2.ª: tasa `5 %` sobre combustible de aviación bajo convención
    base 2024 = `5 %`, reduciendo `1 pp/año` hasta `0 %` en 2029 (o mantiene `5 %` con descuento por decreto ejecutivo). -/
def fortalecimientoTurismoTasaCombustibleAviacion (anio : Nat) (conDescuentoDecreto : Bool) : Eval5C Q5C :=
  if anio < 2024 then .entradaInvalida "La escala de la DT 2.ª rige a partir del año 2024"
  else if conDescuentoDecreto then .determinado {{ num := 5, den := 100 }}
  else
    let trans := anio - 2024
    let tasa := if trans ≥ 5 then 0 else 5 - trans
    .determinado {{ num := tasa, den := 100 }}

/-- Fortalecimiento Actividades Turísticas art. 13: tarifa IVA `8 %` condicionada a actividad turística,
    fecha comprendida en Decreto Ejecutivo, dictamen favorable MEF y tope anual ≤ 12 días. -/
def fortalecimientoTurismoIvaFeriado8Pct
    (diasAnualesReducidos : Nat)
    (esActividadTuristica fechaEnDecretoEjecutivo dictamenMefFavorable : Bool) : Eval5C Q5C :=
  if diasAnualesReducidos > 12 then
    .entradaInvalida "Art. 13 prohíbe superar 12 días anuales totales de reducción del IVA"
  else if !esActividadTuristica then
    .entradaInvalida "Art. 13 restringe la tarifa reducida del 8 % a actividades turísticas"
  else if dictamenMefFavorable && fechaEnDecretoEjecutivo then
    .determinado {{ num := 8, den := 100 }}
  else
    .indeterminadoL4 "Art. 13 exige dictamen favorable del MEF y Decreto Ejecutivo vigente para las fechas"

/-- Fortalecimiento Áreas Protegidas art. 4 y DT 2.ª/3.ª/4.ª: prohíbe absolutamente la privatización
    (sin excluir la gestión privada contractual autorizada) y verifica plazos (≤ 45 d reglamento, ≤ 12 m implementación). -/
def areasProtegidasNoPrivatizacionYPlazos
    (implicaPrivatizacion gestionPrivadaContractualAutorizada : Bool)
    (diasReglamento mesesImpl : Nat) : Eval5C Bool :=
  let _ := gestionPrivadaContractualAutorizada
  .determinado (!implicaPrivatizacion && diasReglamento ≤ 45 && mesesImpl ≤ 12)

/-- Minería y Energía art. 5 (reforma art. 34 Ley de Minería): distingue el primer pago (dentro de 30 días del
    otorgamiento a prorrata del año calendario → `.indeterminadoL4`, no restringido a marzo) de la renovación anual
    (única y exclusivamente hasta marzo sin prórroga). La tarifa `2 %` (`20/1000`) de pequeña minería exige actividades
    simultáneas de exploración-explotación; régimen general: `25/1000` (años 1–4 expl.), `50/1000` (> 4), `100/1000` (explotación). -/
def mineriaPatenteConservacion
    (esPrimerPago : Bool) (diasDesdeOtorgamiento mesPago anioExploracion : Nat)
    (enExplotacion esPequenaMineria actividadesSimultaneasPm : Bool) : Eval5C Q5C :=
  if esPrimerPago then
    if diasDesdeOtorgamiento > 30 then
      .entradaInvalida "Art. 5 (art. 34 LM): el primer pago debe efectuarse dentro de 30 días del otorgamiento"
    else
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario"
  else if mesPago == 0 || mesPago > 12 then
    .entradaInvalida "Mes de pago fuera de 1..12"
  else if mesPago > 3 then
    .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga"
  else if esPequenaMineria && actividadesSimultaneasPm then
    .determinado {{ num := 20, den := 1000 }}
  else if enExplotacion then
    .determinado {{ num := 100, den := 1000 }}
  else if anioExploracion == 0 then
    .entradaInvalida "El año de exploración debe ser positivo"
  else if anioExploracion ≤ 4 then
    .determinado {{ num := 25, den := 1000 }}
  else
    .determinado {{ num := 50, den := 1000 }}

/-- Minería y Energía arts. 7 y 10: exploración inicial ≤ 4 a, avanzada ≤ 11 a (total ≤ 15 a); pequeña minería regalía fija `3 %`,
    régimen general entre `3 %` y `8 %` según reglamento → `.indeterminadoL4`. -/
def mineriaExploracion15AniosYRegalia (aniosInicial aniosAvanzada : Nat) (esPequenaMineria : Bool) : Eval5C Q5C :=
  if aniosInicial > 4 || aniosAvanzada > 11 || aniosInicial + aniosAvanzada > 15 then
    .entradaInvalida "Excede plazos máximos del art. 7 (4 inicial, 11 avanzada, 15 total)"
  else if esPequenaMineria then .determinado {{ num := 3, den := 100 }}
  else .indeterminadoL4 "Art. 10 fija tarifa de regalía entre 3 % y 8 % conforme a criterios progresivos del reglamento"

/-- Atención Integral del Cáncer art. 6: derecho al olvido oncológico contado desde la finalización del
    tratamiento con intención curativa sin recaída (`≥ 5` años general; `≥ 3` años si diagnóstico `< 18` años). -/
def cancerDerechoOlvidoOncologico
    (edadDiagnostico aniosDesdeFinTratamientoCurativo : Nat)
    (tratamientoCurativoFinalizado sinRecaida : Bool) : Eval5C Bool :=
  if !tratamientoCurativoFinalizado || !sinRecaida then .determinado false
  else if edadDiagnostico < 18 then .determinado (aniosDesdeFinTratamientoCurativo ≥ 3)
  else .determinado (aniosDesdeFinTratamientoCurativo ≥ 5)

/-- Atención Integral del Cáncer art. 51: registro sanitario condicional (1 reinscripción solicitada ≥ 3 meses antes),
    con abstención `.indeterminadoL4` si no constan acreditados los requisitos técnicos, clínicos y administrativos reglamentarios. -/
def cancerRegistroCondicionalValido
    (mesesAntesVencimiento : Nat) (yaReinscrito requisitosReglamentariosAcreditados : Bool) : Eval5C Bool :=
  if yaReinscrito || mesesAntesVencimiento < 3 then .determinado false
  else if !requisitosReglamentariosAcreditados then
    .indeterminadoL4 "Art. 51 exige cumplir requisitos técnicos, clínicos y administrativos establecidos en el Reglamento"
  else .determinado true

/-- Vinculación Educación-Sector Productivo art. 11 y DT 1.ª–12.ª: subcondiciones legales de formación dual
    (fin pedagógico exclusivo, póliza obligatoria, sin tareas ajenas y reglamento ≤ 90 días). -/
def formacionDualRegimenAcademicoYPlazos
    (finPedagogicoExclusivo tienePolizaAccidentes tareasAjenasFormacion : Bool) (diasReglamento : Nat) : Eval5C Bool :=
  .determinado (finPedagogicoExclusivo && tienePolizaAccidentes && !tareasAjenasFormacion && diasReglamento ≤ 90)

/-- Malnutrición arts. 11 y 13: población destinataria (< 6 años o gestante/lactante en territorio nacional)
    con abstención `.indeterminadoL4` cuando la focalización concreta reglamentaria aún no está acreditada. -/
def malnutricionPaquetePriorizadoElegible
    (edadAnios : Nat)
    (esGestanteOLactante enTerritorioNacional focalizacionReglamentariaAcreditada : Bool) : Eval5C Bool :=
  if !enTerritorioNacional || !(esGestanteOLactante || edadAnios < 6) then .determinado false
  else if !focalizacionReglamentariaAcreditada then
    .indeterminadoL4 "Art. 11 sujeta la entrega del Paquete Priorizado a criterios de focalización reglamentarios"
  else .determinado true

/-- Plaguicidas arts. 14, 15, 16 y 31: apelación ≤ 8 d, vigencia registral ≤ 5 a, asesor agrónomo colegiado en libre
    ejercicio con ≥ 3 a de experiencia; tasa de registro = 2 SBU (mantenimiento/inscripción = 1 SBU). -/
def plaguicidasRequisitosYTasasSbu
    (diasApelacion aniosVigenciaRegistro aniosExpAgronomo : Nat)
    (libreEjercicioYColegiado esRegistroProducto : Bool) : Eval5C Nat :=
  if diasApelacion > 8 then .entradaInvalida "Art. 14 fija término máximo de 8 días para apelación"
  else if aniosVigenciaRegistro > 5 then .entradaInvalida "Art. 15 fija vigencia máxima de 5 años del registro"
  else if !libreEjercicioYColegiado || aniosExpAgronomo < 3 then
    .entradaInvalida "Art. 16 exige ingeniero agrónomo colegiado en libre ejercicio con experiencia ≥ 3 años"
  else .determinado (if esRegistroProducto then 2 else 1)

/-- Plaguicidas art. 33: valida multa administrativa SBU en bandas `[15, 20]` (lits. a, e, f, g) o `[10, 20]` (lits. b, c, d). -/
def plaguicidasMultaSbuValida (multaSbu : Nat) (esBandaGrave15a20 : Bool) : Eval5C Bool :=
  if esBandaGrave15a20 then .determinado (multaSbu ≥ 15 && multaSbu ≤ 20)
  else .determinado (multaSbu ≥ 10 && multaSbu ≤ 20)

/-- Lotería del Fútbol arts. 12 y 15: comisión ≥ 15 % ingresos brutos, premios ≥ 35 % ingresos brutos
    y entrega dentro del plazo máximo de 8 días desde el depósito/recaudación. -/
def loteriaFutbolComisionYPremiosMinimos (comisionPctBrutos premiosPctBrutos diasDesdeDeposito : Nat) : Eval5C Bool :=
  if comisionPctBrutos + premiosPctBrutos > 100 then
    .entradaInvalida "Comisión más premios no pueden superar 100 % de ingresos brutos"
  else .determinado (comisionPctBrutos ≥ 15 && premiosPctBrutos ≥ 35 && diasDesdeDeposito ≤ 8)

/-- Lotería del Fútbol arts. 14, 16 y 17: verifica conservación exacta al 100 % (en décimas porcentuales = 1000)
    sobre cada una de sus tres bases de distribución diferenciadas. -/
def loteriaFutbolRepartoExacto100 : Eval5C Bool :=
  let baseArt14 := 500 + 500
  let baseArt16 := 200 + 550 + 150 + 100
  let baseArt17 := 530 + 140 + 100 + 150 + 20 + 30 + 20 + 5 + 5
  .determinado (baseArt14 == 1000 && baseArt16 == 1000 && baseArt17 == 1000)

/-- Certifica en kernel (`decide +kernel`) que las 47 anclas de las 10 leyes de A6 existen en su índice exacto y estado `.vigente`. -/
theorem f5c_a6_anclas_vigentes :
{conj_anclas} := by
  decide +kernel

/-- Teorema universal A6: sin prórrogas autorizadas por la junta, `extincionUniversidadesPlazosFideicomiso`
    jamás aprueba liquidaciones > 3 años. -/
theorem f5c_a6_extincion_sin_prorroga_max_3_anios :
    ∀ (da df de al : Nat), al > 3 →
      extincionUniversidadesPlazosFideicomiso da df de al 0 = .determinado false := by
  intro da df de al hgt
  unfold extincionUniversidadesPlazosFideicomiso
  have hnot : ¬(al ≤ 3 + 3 * 0) := by omega
  simp [hnot]

/-- Teorema universal A6: en renovación anual minera (`esPrimerPago = false`), todo mes `4..12` es rechazado
    por `mineriaPatenteConservacion`, mientras el primer pago en `≤ 30` días nunca se rechaza por mes posterior a marzo. -/
theorem f5c_a6_mineria_renovacion_vs_primer_pago :
    (∀ (d mes a : Nat) (ex pm sim : Bool), 4 ≤ mes → mes ≤ 12 →
      mineriaPatenteConservacion false d mes a ex pm sim =
        .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga") ∧
    (∀ (d mes a : Nat) (ex pm sim : Bool), d ≤ 30 →
      mineriaPatenteConservacion true d mes a ex pm sim =
        .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario") := by
  constructor
  · intro d mes a ex pm sim h4 h12
    unfold mineriaPatenteConservacion
    have h0 : ¬(mes == 0) := by
      cases mes with
      | zero => omega
      | succ k => simp
    have hgt12 : ¬(mes > 12) := by omega
    have hgt3 : mes > 3 := by omega
    simp [h0, hgt12, hgt3]
  · intro d mes a ex pm sim hd
    unfold mineriaPatenteConservacion
    have hgt30 : ¬(d > 30) := by omega
    simp [hgt30]

/-- Teorema universal A6: en `cancerDerechoOlvidoOncologico`, un adulto (`edad ≥ 18`) con menos de 5 años
    desde el fin del tratamiento curativo nunca obtiene `.determinado true`. -/
theorem f5c_a6_cancer_olvido_adulto_piso_5 :
    ∀ (edad anios : Nat) (fin sr : Bool), edad ≥ 18 → anios < 5 →
      cancerDerechoOlvidoOncologico edad anios fin sr = .determinado false := by
  intro edad anios fin sr hed han
  unfold cancerDerechoOlvidoOncologico
  cases fin <;> cases sr <;> simp
  have h1 : ¬(edad < 18) := by omega
  have h2 : ¬(anios ≥ 5) := by omega
  simp [h1, h2]

/-- Certifica reglas ejecutables de Medicamentos Genéricos, Extinción Universidades, Turismo, Áreas Protegidas y Minería-Energía. -/
theorem f5c_a6_medicamentos_extincion_turismo_areas_mineria :
    medicamentosGenericosExpiracionSectorPublico 12 false = .determinado true ∧
    medicamentosGenericosExpiracionSectorPublico 11 false = .determinado false ∧
    medicamentosGenericosExpiracionSectorPublico 6 true = .determinado true ∧
    medicamentosGenericosSancionArt23 0 30 = .entradaInvalida "El número de ocasión sancionatoria debe ser al menos 1" ∧
    medicamentosGenericosSancionArt23 1 30 = .determinado (.multaUsd 30) ∧
    medicamentosGenericosSancionArt23 2 30 = .determinado (.multaUsd 60) ∧
    medicamentosGenericosSancionArt23 3 30 =
      .indeterminadoL4 "Art. 23 tercera ocasión impone suspensión profesional de 30 a 90 días (graduación discrecional)" ∧
    extincionUniversidadesPlazosFideicomiso 30 45 60 9 2 = .determinado true ∧
    extincionUniversidadesPlazosFideicomiso 30 45 60 9 0 = .determinado false ∧
    extincionUniversidadesAcreenciaExtinguible 61 false = .determinado true ∧
    extincionUniversidadesAcreenciaExtinguible 61 true = .determinado false ∧
    fortalecimientoTurismoTasaCombustibleAviacion 2024 false = .determinado {{ num := 5, den := 100 }} ∧
    fortalecimientoTurismoTasaCombustibleAviacion 2029 false = .determinado {{ num := 0, den := 100 }} ∧
    fortalecimientoTurismoIvaFeriado8Pct 12 true true true = .determinado {{ num := 8, den := 100 }} ∧
    fortalecimientoTurismoIvaFeriado8Pct 13 true true true =
      .entradaInvalida "Art. 13 prohíbe superar 12 días anuales totales de reducción del IVA" ∧
    areasProtegidasNoPrivatizacionYPlazos false true 45 12 = .determinado true ∧
    areasProtegidasNoPrivatizacionYPlazos true false 45 12 = .determinado false ∧
    mineriaPatenteConservacion false 0 3 4 false false false = .determinado {{ num := 25, den := 1000 }} ∧
    mineriaPatenteConservacion false 0 3 5 false false false = .determinado {{ num := 50, den := 1000 }} ∧
    mineriaPatenteConservacion false 0 3 1 true false false = .determinado {{ num := 100, den := 1000 }} ∧
    mineriaPatenteConservacion false 0 3 1 false true true = .determinado {{ num := 20, den := 1000 }} ∧
    mineriaPatenteConservacion false 0 3 1 false true false = .determinado {{ num := 25, den := 1000 }} ∧
    mineriaPatenteConservacion true 20 4 1 false false false =
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario" ∧
    mineriaExploracion15AniosYRegalia 4 11 true = .determinado {{ num := 3, den := 100 }} := by
  decide +kernel

/-- Certifica reglas ejecutables de Cáncer, Vinculación Educación, Malnutrición, Plaguicidas y Lotería del Fútbol. -/
theorem f5c_a6_cancer_educacion_malnutricion_plaguicidas_loteria :
    cancerDerechoOlvidoOncologico 30 5 true true = .determinado true ∧
    cancerDerechoOlvidoOncologico 30 4 true true = .determinado false ∧
    cancerDerechoOlvidoOncologico 15 3 true true = .determinado true ∧
    cancerRegistroCondicionalValido 3 false true = .determinado true ∧
    cancerRegistroCondicionalValido 3 false false =
      .indeterminadoL4 "Art. 51 exige cumplir requisitos técnicos, clínicos y administrativos establecidos en el Reglamento" ∧
    formacionDualRegimenAcademicoYPlazos true true false 90 = .determinado true ∧
    formacionDualRegimenAcademicoYPlazos true true true 90 = .determinado false ∧
    malnutricionPaquetePriorizadoElegible 5 false true true = .determinado true ∧
    malnutricionPaquetePriorizadoElegible 5 false true false =
      .indeterminadoL4 "Art. 11 sujeta la entrega del Paquete Priorizado a criterios de focalización reglamentarios" ∧
    malnutricionPaquetePriorizadoElegible 6 false true true = .determinado false ∧
    plaguicidasRequisitosYTasasSbu 8 5 3 true true = .determinado 2 ∧
    plaguicidasRequisitosYTasasSbu 8 5 3 true false = .determinado 1 ∧
    plaguicidasMultaSbuValida 15 true = .determinado true ∧
    plaguicidasMultaSbuValida 14 true = .determinado false ∧
    plaguicidasMultaSbuValida 10 false = .determinado true ∧
    loteriaFutbolComisionYPremiosMinimos 15 35 8 = .determinado true ∧
    loteriaFutbolComisionYPremiosMinimos 14 35 8 = .determinado false ∧
    loteriaFutbolRepartoExacto100 = .determinado true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def construir_consolidador_lean(cab: str, f5c_data: dict) -> str:
    total_anclas = f5c_data["totales"]["anclas_nuevas_5c"]
    return (
        cab
        + f"""import LeyesEc.Fase5.GrupoACierre.Base5C
import LeyesEc.Fase5.GrupoACierre.A1GrupoA
import LeyesEc.Fase5.GrupoACierre.A3GrupoA
import LeyesEc.Fase5.GrupoACierre.A4GrupoA
import LeyesEc.Fase5.GrupoACierre.A5GrupoA
import LeyesEc.Fase5.GrupoACierre.A6GrupoA

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase5.GrupoACierre — Consolidación formal del Bloque 5C (`81/81` Grupo A + `GA01`)

Certifica directamente en el kernel de Lean 4 (`decide +kernel`):
1. Cierre estructural exacto `81/81 = 100 %` de las leyes sustantivas del Grupo A (`43` en Fase 4D + `38` en Fase 5C).
2. `0` solape entre las 38 leyes nuevas de Fase 5C y las 146 leyes profundas previas (`91` A1–A6 + `55` 4D = `146`, acumulado `184`).
3. `0` solape de anclas contra las leyes previas (derivado por teorema universal `f5c_sinSolapeSlugs_implica_sinSolapeAnclas`) y vigencia exacta `.vigente` de las `{total_anclas}` nuevas anclas en `LeyesEc.Corpus`.
4. Deduplicación estricta de `GA01` contra los 152 errores históricos (`126 + 25 + 1`) y nuevo acumulado certificado `152 + 1 = 153`.
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido

/-- Catálogo exacto de los 81 slugs del Grupo A extraídos de `fase4d-leyes-restantes.json`. -/
def slugsGrupoA81Catalogo : List String := {_lean_list_str(f5c_data["catalogo_grupo_a_81"])}

/-- Los 43 slugs del Grupo A que ya contaban con motor profundo desde Fase 4D. -/
def slugsGrupoA43En4D : List String := {_lean_list_str(f5c_data["grupo_a_43_en_4d"])}

/-- Unión exacta de los 38 slugs del Grupo A modelados en Fase 5C (`12 + 1 + 11 + 4 + 10 = 38`). -/
def slugsNuevos38GrupoA5C : List String :=
  slugs5C_a1 ++ slugs5C_a3 ++ slugs5C_a4 ++ slugs5C_a5 ++ slugs5C_a6

/-- Los 146 slugs con motor profundo previos a Fase 5C (`91` A1–A6 + `55` Fase 4D). -/
def slugsPrevios146Profundos : List String :=
  slugsPrevios91A1A6 ++ slugsNuevos55Fase4D

/-- Total derivado de nuevas anclas `.vigente` verificadas en Fase 5C. -/
def totalAnclasNuevas5C : Nat :=
  totalAnclas5C_a1 + totalAnclas5C_a3 + totalAnclas5C_a4 + totalAnclas5C_a5 + totalAnclas5C_a6

/-- Catálogo estructurado del hallazgo formal certificado en Fase 5C (`GA01`). -/
def catalogoFase5C : List RegistroGA := [
  {{ id := "GA01", area := .a1, familia := .remisionInternaInexistente, norma := "ley-de-reforma-tributaria", articulos := ["art-61", "art-62"] }}
]

/-- Identificadores de los hallazgos nuevos de Fase 5C. -/
def idsHallazgos5C : List String := catalogoFase5C.map RegistroGA.id

/-- Inventario completo de los 152 identificadores históricos previos (`151` pre-5B + `HB01`). -/
def idsPrevios152 : List String := idsPrevios151 ++ idsHallazgos5B

/-- Resumen cuantitativo consolidado del Bloque 5C. -/
def resumenFase5C : ResumenFase5C := {{
  grupoATotal              := slugsGrupoA81Catalogo.length
  grupoA4D                 := slugsGrupoA43En4D.length
  grupoA5C                 := slugsNuevos38GrupoA5C.length
  leyesProfundasPrevias    := slugsPrevios146Profundos.length
  leyesProfundasAcumuladas := slugsPrevios146Profundos.length + slugsNuevos38GrupoA5C.length
  totalAnclasNuevas5C      := totalAnclasNuevas5C
  totalPrevios             := erroresCertificadosPreviosPre5C
  totalNuevosGA            := catalogoFase5C.length
  totalAcumulado           := erroresCertificadosPreviosPre5C + catalogoFase5C.length
}}

/-- Certifica en kernel el cierre estructural al 100 % (`81/81`) del Grupo A: `43` de 4D + `38` de 5C disjuntos y exactos. -/
theorem f5c_cierre_grupo_a_81_de_81 :
    slugsGrupoA81Catalogo.length = 81 ∧
    slugsGrupoA43En4D.length = 43 ∧
    slugsNuevos38GrupoA5C.length = 38 ∧
    todosUnicosStr5 slugsGrupoA81Catalogo = true ∧
    todosUnicosStr5 slugsGrupoA43En4D = true ∧
    todosUnicosStr5 slugsNuevos38GrupoA5C = true ∧
    slugsGrupoA43En4D.all (fun s => slugsNuevos55Fase4D.contains s) = true ∧
    sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsGrupoA43En4D = true ∧
    mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C) slugsGrupoA81Catalogo = true := by
  decide +kernel

/-- Certifica en kernel `0` solape entre las 38 leyes nuevas de Fase 5C y las 146 leyes profundas previas (`146 + 38 = 184`). -/
theorem f5c_cero_solape_38_con_146_previas :
    slugsPrevios146Profundos.length = 146 ∧
    todosUnicosStr5 slugsPrevios146Profundos = true ∧
    sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsPrevios146Profundos = true ∧
    todosUnicosStr5 (slugsPrevios146Profundos ++ slugsNuevos38GrupoA5C) = true ∧
    (slugsPrevios146Profundos ++ slugsNuevos38GrupoA5C).length = 184 := by
  decide +kernel

/-- Teorema universal: cero solape de anclas `(slug, artId)` entre cualquier ley de 5C y cualquier ley de las 146 previas. -/
theorem f5c_cero_solape_anclas_con_146_previas :
    ∀ (s1 s2 a1 a2 : String),
      s1 ∈ slugsNuevos38GrupoA5C → s2 ∈ slugsPrevios146Profundos → (s1, a1) ≠ (s2, a2) :=
  f5c_sinSolapeSlugs_implica_sinSolapeAnclas slugsNuevos38GrupoA5C slugsPrevios146Profundos
    f5c_cero_solape_38_con_146_previas.2.2.1

/-- Certifica en kernel la vigencia de todas las anclas nuevas de las 5 áreas y su suma exacta `{total_anclas}`. -/
theorem f5c_todas_anclas_vigentes_y_totales :
    totalAnclas5C_a1 = {f5c_data["por_area_5c"][0]["total_anclas"]} ∧
    totalAnclas5C_a3 = {f5c_data["por_area_5c"][1]["total_anclas"]} ∧
    totalAnclas5C_a4 = {f5c_data["por_area_5c"][2]["total_anclas"]} ∧
    totalAnclas5C_a5 = {f5c_data["por_area_5c"][3]["total_anclas"]} ∧
    totalAnclas5C_a6 = {f5c_data["por_area_5c"][4]["total_anclas"]} ∧
    totalAnclasNuevas5C = {total_anclas} ∧
    1126 + totalAnclasNuevas5C = {1126 + total_anclas} := by
  decide +kernel

/-- Certifica `GA01` en el consolidador enlazando anclas vigentes, ausencia de `art-64`, detector y tope presupuestario. -/
theorem f5c_GA01_certificado :
    todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» anclas5C_a1_01 = true ∧
    articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true ∧
    reformaTributariaEsRemisionRotaArt62 64 = true ∧
    reformaTributariaTopeCompensacionArt62 64 1 1000 true =
      .entradaInvalida "Remisión rota GA01: el art. 62 cita el inexistente art. 64; referente material propuesto art. 61" ∧
    reformaTributariaTopeCompensacionArt62 61 1 1000 true =
      .determinado (.topePresupuestarioHasta {{ num := 110000, den := 100 }}) := by
  decide +kernel

/-- Certifica deduplicación estricta contra los 152 IDs históricos y el resumen consolidado exacto (`152 + 1 = 153`). -/
theorem f5c_dedup_152_y_acumulado_153 :
    idsPrevios152.length = 152 ∧
    todosUnicosStr5 idsPrevios152 = true ∧
    todosUnicosStr5 idsHallazgos5C = true ∧
    sinSolapeStr5 idsHallazgos5C idsPrevios152 = true ∧
    resumenFase5C.grupoATotal = 81 ∧
    resumenFase5C.grupoA4D = 43 ∧
    resumenFase5C.grupoA5C = 38 ∧
    resumenFase5C.leyesProfundasPrevias = 146 ∧
    resumenFase5C.leyesProfundasAcumuladas = 184 ∧
    resumenFase5C.totalAnclasNuevas5C = {total_anclas} ∧
    resumenFase5C.totalPrevios = 152 ∧
    resumenFase5C.totalNuevosGA = 1 ∧
    resumenFase5C.totalAcumulado = 153 := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
"""
    )


def extraer_teoremas_de_archivo(texto: str, ns_default: str) -> list[str]:
    ns_m = re.search(r"(?m)^namespace\s+([A-Za-z0-9_.]+)", texto)
    ns = ns_m.group(1) if ns_m else ns_default
    sin_block = re.sub(r"/-.*?-/", "", texto, flags=re.S)
    sin_com = re.sub(r"--[^\n]*", "", sin_block)
    pat = re.compile(r"(?m)^[ \t]*(?:@\[[^\]]+\]\s*)*(?:(private|protected)\s+)?theorem\s+([A-Za-z0-9_']+)")
    out: list[str] = []
    for m in pat.finditer(sin_com):
        if m.group(1) == "private":
            continue
        out.append(f"{ns}.{m.group(2)}")
    return out


def construir_sembradas_fase5c(cab: str) -> dict[str, str]:
    """24 pruebas sembradas negativas de condición aislada que deben ser rechazadas en kernel por `decide +kernel`."""
    s: dict[str, str] = {}
    hdr = cab + "import LeyesEc.Fase5\nopen LeyesEc LeyesEc.Fase5 LeyesEc.Fase5.GrupoACierre\n\n"

    s["lean/pruebas/sembrada-fase5c-ancla-inventada-corpus.lean"] = (
        hdr
        + "-- DEBE FALLAR: art-999 no existe en ley-de-reforma-tributaria\n"
        + 'example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» [("art-999", 0)] = true := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-ancla-derogada-rechazada.lean"] = (
        hdr
        + "-- DEBE FALLAR: art-10 de medicamentos genéricos está en estado .derogado\n"
        + 'example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» [("art-10", 9)] = true := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-grupo-a-incompleto-80.lean"] = (
        hdr
        + "-- DEBE FALLAR: omitir 1 ley rompe el cierre 81/81 del Grupo A\n"
        + "example : mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C.tail) slugsGrupoA81Catalogo = true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-solape-146-previas.lean"] = (
        hdr
        + "-- DEBE FALLAR: inyectar codigo-civil en nuevos rompe cero solape contra 146 previas\n"
        + 'example : sinSolapeSlugs5C ("codigo-civil" :: slugsNuevos38GrupoA5C) slugsPrevios146Profundos = true := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-dedup-colision-152.lean"] = (
        hdr
        + "-- DEBE FALLAR: inyectar HB01 en nuevos rompe deduplicación contra 152 previos\n"
        + 'example : sinSolapeStr5 ("HB01" :: idsHallazgos5C) idsPrevios152 = true := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-q5c-denominador-cero.lean"] = (
        hdr
        + "-- DEBE FALLAR: el tipo Q5C prohíbe denominador cero mediante invariante den > 0\n"
        + "example : Q5C := { num := 1, den := 0 }\n"
    )
    s["lean/pruebas/sembrada-fase5c-ga01-art64-existente.lean"] = (
        hdr
        + "-- DEBE FALLAR: art-64 está ausente en ley-de-reforma-tributaria (GA01)\n"
        + 'example : articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = false := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-ga01-referencia-resuelta-art64.lean"] = (
        hdr
        + "-- DEBE FALLAR: evaluar art. 64 inexistente no puede producir tope presupuestario determinado\n"
        + "example : reformaTributariaTopeCompensacionArt62 64 1 1000 true = .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-reforma-cruz-roja-sin-beneficio.lean"] = (
        hdr
        + "-- DEBE FALLAR: vehículo de Cruz Roja (art. 6 lit. d) está exento totalmente, no sinBeneficio\n"
        + "example : reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg = .determinado .sinBeneficio := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-reforma-adulto-mayor-confunde-impuesto.lean"] = (
        hdr
        + "-- DEBE FALLAR: rebaja adulto mayor (art. 9) opera sobre fracción básica, no sobre impuesto causado\n"
        + "example : reformaTributariaVehiculoExencionYRebaja (.adultoMayorUnicoVehiculo false) = .determinado (.rebajaImpuestoCausado { num := 70, den := 100 }) := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-alivio-cese-voluntario.lean"] = (
        hdr
        + "-- DEBE FALLAR: el seguro de desempleo art. 3 exige cese por causa ajena a la voluntad\n"
        + "example : alivioSeguroDesempleoElegible 24 6 15 10 false true false true = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-alivio-desempleo-9dias.lean"] = (
        hdr
        + "-- DEBE FALLAR: 9 días de desempleo incumple el piso de 10 días del art. 3\n"
        + "example : alivioSeguroDesempleoElegible 24 6 9 9 true true false true = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-inteligencia-prescripcion-desclasificada.lean"] = (
        hdr
        + "-- DEBE FALLAR: art. 57 presume interrupción retrospectiva al conocerse indicios tras levantarse la clasificación\n"
        + "example : inteligenciaInterrupcionPrescripcion false true true true = .determinado false := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-desaparecidas-sin-certificacion.lean"] = (
        hdr
        + "-- DEBE FALLAR: la declaratoria de muerte presunta sin certificación de paradero o restos no concluye la búsqueda (art. 22)\n"
        + "example : desaparecidasBusquedaNoConcluye false false true = .determinado false := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-situacion-policial-garantia-privada.lean"] = (
        hdr
        + "-- DEBE FALLAR: art. 73 solo prohíbe garantías en causas políticas o servicios administrativos, no toda garantía privada\n"
        + "example : situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado false := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-violencia-deporte-5001-gad.lean"] = (
        hdr
        + "-- DEBE FALLAR: aforo autorizado 5001 corresponde al ente rector de riesgos, no al GAD municipal\n"
        + "example : violenciaDeporteAutoridadPlan 5001 = .determinado .gadMunicipal := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-apoyo-ffaa-renovacion-9dias.lean"] = (
        hdr
        + "-- DEBE FALLAR: antelación de 9 días incumple mínimo de 10 días (art. 16)\n"
        + "example : apoyoFfaaRenovacionValida 180 30 9 true false = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-cpi-aterrizaje-97h.lean"] = (
        hdr
        + "-- DEBE FALLAR: detención de 97 h excede tope absoluto de 96 h (art. 20)\n"
        + "example : cpiAterrizajeImprevistoDetencionValida 97 = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-hogares-edad14-excluye-escuela.lean"] = (
        hdr
        + "-- DEBE FALLAR: la edad 14 encaja en ambos establecimientos descritos (arts. 25 y 27), no solo casaDeMenores\n"
        + "example : hogaresSistemaCEstablecimiento 14 = .determinado .casaDeMenores := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-hogares-edad17-cerrado-rechazado.lean"] = (
        hdr
        + "-- DEBE FALLAR: por cláusula abierta (arts. 24 y 3, D5C_11), edad 17 debe abstenerse en .indeterminadoL4 y no asignarse cerradamente\n"
        + "example : hogaresSistemaCEstablecimiento 17 = .determinado .escuelaDelTrabajo := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-mineria-patente-renovacion-mes4.lean"] = (
        hdr
        + "-- DEBE FALLAR: renovación anual de patente minera en abril (mes 4 > 3) prohibida sin prórroga (art. 5)\n"
        + "example : mineriaPatenteConservacion false 0 4 1 false false false = .determinado { num := 25, den := 1000 } := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-mineria-primer-pago-mes4-rechazado.lean"] = (
        hdr
        + "-- DEBE FALLAR: primer pago minero dentro de 30 días en abril no puede rechazarse bajo regla de renovación hasta marzo\n"
        + 'example : mineriaPatenteConservacion true 20 4 1 false false false = .entradaInvalida "Art. 5 (art. 34 LM): renovación anual única y exclusivamente hasta marzo sin prórroga" := by\n'
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-extincion-9anios-sin-prorroga.lean"] = (
        hdr
        + "-- DEBE FALLAR: liquidación universitaria de 9 años sin prórrogas autorizadas por la junta infringe art. 4\n"
        + "example : extincionUniversidadesPlazosFideicomiso 30 45 60 9 0 = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    s["lean/pruebas/sembrada-fase5c-cancer-olvido-adulto-4anios.lean"] = (
        hdr
        + "-- DEBE FALLAR: diagnóstico adulto exige 5 años sin recaída tras tratamiento curativo, no 4 (art. 6)\n"
        + "example : cancerDerechoOlvidoOncologico 30 4 true true = .determinado true := by\n"
        + "  decide +kernel\n"
    )
    return s


def construir_control_fase5_combinado(cab: str, ctrl_5b_base: str) -> str:
    """Preserva íntegramente los controles de Fase 5A + 5B y añade los controles positivos de Fase 5C."""
    cuerpo_prev = re.sub(r"^-- Generado por [^\n]+\n\n", "", ctrl_5b_base, count=1)
    cuerpo_prev = cuerpo_prev.split("\n-- Controles positivos Fase 5C")[0].rstrip("\n")
    bloque_5c = """

-- Controles positivos Fase 5C (Cierre 100 % Grupo A + GA01)
section ControlesFase5C
open LeyesEc.Fase5.GrupoACierre
#check f5c_q5c_equiv_refl
#check f5c_q5c_le_refl
#check f5c_todasAnclasVigentesEn5C_sound
#check f5c_articuloAusenteEnNorma5C_sound
#check f5c_sinSolapeSlugs5C_sound
#check f5c_sinSolapeSlugs_implica_sinSolapeAnclas
#check f5c_mismoConjuntoStr5C_sound
#check f5c_base_previos_152_y_q5c
#check f5c_a1_anclas_vigentes
#check f5c_a1_GA01_lrt62_kernel
#check f5c_a1_solidaridad_universal_max_8_meses
#check f5c_a1_alivio_universal_guardas
#check f5c_a1_trole_universal_limite_51
#check f5c_a3_anclas_vigentes
#check f5c_a3_universal_cotas_independientes
#check f5c_a4_anclas_vigentes
#check f5c_a4_desaparecidas_muerte_presunta_irrelevante
#check f5c_a4_deporte_alineacion_universal
#check f5c_a4_apoyo_ffaa_techo_210
#check f5c_a5_anclas_vigentes
#check f5c_a5_D5C11_discontinuidad_descriptiva_sistema_c
#check f5c_a5_D5C11_abstencion_prudencial_17_18
#check f5c_a6_anclas_vigentes
#check f5c_a6_extincion_sin_prorroga_max_3_anios
#check f5c_a6_mineria_renovacion_vs_primer_pago
#check f5c_a6_cancer_olvido_adulto_piso_5
#check f5c_cierre_grupo_a_81_de_81
#check f5c_cero_solape_38_con_146_previas
#check f5c_cero_solape_anclas_con_146_previas
#check f5c_todas_anclas_vigentes_y_totales
#check f5c_GA01_certificado
#check f5c_dedup_152_y_acumulado_153

-- Contrapruebas positivas complementarias de las 24 sembradas negativas de Fase 5C
example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» [("art-999", 0)] = false := by
  decide +kernel

example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» [("art-10", 9)] = false := by
  decide +kernel

example : mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C) slugsGrupoA81Catalogo = true := by
  decide +kernel

example : sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsPrevios146Profundos = true := by
  decide +kernel

example : sinSolapeStr5 idsHallazgos5C idsPrevios152 = true := by
  decide +kernel

example : ({ num := 1, den := 100 } : Q5C).den = 100 := by
  decide +kernel

example : articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true := by
  decide +kernel

example : reformaTributariaTopeCompensacionArt62 61 1 1000 true =
    .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) := by
  decide +kernel

example : reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg =
    .determinado (.exentoTotal "art-6-d") := by
  decide +kernel

example : reformaTributariaVehiculoExencionYRebaja (.adultoMayorUnicoVehiculo false) =
    .determinado (.rebajaBaseFraccionBasica { num := 70, den := 100 }) := by
  decide +kernel

example : alivioSeguroDesempleoElegible 24 6 10 10 true true false true = .determinado true := by
  decide +kernel

example : inteligenciaInterrupcionPrescripcion false true true true = .determinado true := by
  decide +kernel

example : desaparecidasBusquedaNoConcluye false false true = .determinado true := by
  decide +kernel

example : situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado true := by
  decide +kernel

example : violenciaDeporteAutoridadPlan 5000 = .determinado .gadMunicipal ∧
    violenciaDeporteAutoridadPlan 5001 = .determinado .enteRectorRiesgos := by
  decide +kernel

example : apoyoFfaaRenovacionValida 180 30 10 true false = .determinado true := by
  decide +kernel

example : cpiAterrizajeImprevistoDetencionValida 96 = .determinado true := by
  decide +kernel

example : hogaresSistemaCEstablecimiento 14 = .determinado .ambosCasaOEscuela14 ∧
    hogaresSistemaCEstablecimiento 17 =
      .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado" := by
  decide +kernel

example : mineriaPatenteConservacion false 0 3 1 false false false = .determinado { num := 25, den := 1000 } ∧
    mineriaPatenteConservacion true 20 4 1 false false false =
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario" := by
  decide +kernel

example : extincionUniversidadesPlazosFideicomiso 30 45 60 9 2 = .determinado true := by
  decide +kernel

example : cancerDerechoOlvidoOncologico 30 5 true true = .determinado true := by
  decide +kernel
end ControlesFase5C
"""
    return cab + cuerpo_prev + bloque_5c


def construir_informe_md(f5c_data: dict, z3_data: dict, total_teos_5c: int, total_teos_f5: int, total_semb_5c: int) -> str:
    t = f5c_data["totales"]
    zr = z3_data["resumen"]
    lines = [
        "# Fase 5C — Cierre 100 % Grupo A (38 leyes sustantivas) + Auditoría Z3 5.5.0",
        "",
        "## 1. Resumen ejecutivo y cierre del Grupo A",
        "",
        f"- **Huella corpus / artículos 420:** `{f5c_data['huella_corpus']}` / `{f5c_data['huella_articulos_420']}` (huella 38 leyes: `{f5c_data['huella_38_leyes']}`).",
        f"- **Cierre estructural exacto del Grupo A:** **`{t['grupo_a_profundizadas_4d']} (4D) + {t['grupo_a_profundizadas_5c']} (5C) = {t['grupo_a_total']}/81 (100,00 %)`**, verificado en el kernel de Lean 4 (`f5c_cierre_grupo_a_81_de_81`).",
        f"- **Leyes con motor profundo acumulado:** **`{t['leyes_profundas_previas']} + {t['grupo_a_profundizadas_5c']} = {t['leyes_profundas_acumuladas']}`** (`91` A1–A6 + `55` 4D + `38` 5C; `0` solape con las 146 previas probado en kernel).",
        f"- **Nuevas anclas `.vigente` verificadas en kernel:** **`{t['anclas_nuevas_5c']}`** (acumulado profundo: `{t['anclas_profundas_acumuladas']}`; `0` solape de anclas probado por teorema universal).",
        f"- **Funciones ejecutables de dominio nuevas:** **`{t['funciones_dominio_5c']}`** (0 definiciones o funciones huérfanas inalcanzables desde teoremas).",
        f"- **Hallazgos formales certificados (`GA01`):** **`+{zr['total_nuevos_5c']}`** → nuevo total acumulado del proyecto: **`{zr['hallazgos_previos_verificados']} + {zr['total_nuevos_5c']} = {zr['total_acumulado_proyecto']}`** errores reales certificados (`0` duplicados de ID, `0` solapes sobre `{zr['claves_historicas_previas_verificadas']}` claves históricas, `0` regresiones sobre `{zr['descartados_historicos_verificados']}` descartes históricos).",
        f"- **Propiedades limpias Z3 y descartes conservadores:** `{zr['propiedades_limpias_5c']}` propiedades limpias (`LP5C_01`–`LP5C_10`, extracción 100 % en vivo y mutación contextual) y `{zr['candidatos_descartados_5c']}` descartes conservadores (`D5C_01`–`D5C_11`, incluyendo el retiro prudencial de la discontinuidad descriptiva del Sistema C a `D5C_11`).",
        f"- **Rigor formal Lean 4 (`0 sorry`, `0 native_decide`, `0` axiomas custom):** `{total_teos_5c}` teoremas públicos nuevos (`{total_teos_f5}/{total_teos_f5}` en `#print axioms` de `LeyesEc.Fase5`, `{4294 + total_teos_5c}` acumulados en el repositorio) y `{total_semb_5c}` pruebas sembradas negativas aisladas (`{260 + total_semb_5c}` acumuladas).",
        "",
        "## 2. Alcance epistémico y trazabilidad de la formalización",
        "",
        "- **Verificado mecánicamente en vivo desde el corpus (`corpus/articulos/*.jsonl` y `LeyesEc.Corpus`):** cierre estructural `81/81` del Grupo A, disjunción contra las `146` leyes previas, existencia e índice exacto de las `183` anclas en estado `.vigente`, ausencia total de `art-64` en `ley-de-reforma-tributaria` (`GA01`), y extracción contextual en vivo de parámetros Z3 para `GA01`, `LP5C_01`–`LP5C_10` y `D5C_01`–`D5C_11`.",
        "- **Formalización jurídica manual en Lean 4 con abstención explícita (`.indeterminadoL4`):** las funciones de dominio de `A1GrupoA`–`A6GrupoA` traducen las reglas sustantivas literales de las anclas verificadas y devuelven `.indeterminadoL4` ante remisiones reglamentarias, graduaciones discrecionales o cláusulas de mundo abierto.",
        "- **Versionamiento y cruces normativos relevantes:** `incentivosTarifaSociedadesHistorica2014Art18` modela explícitamente el texto reformatorio de 2014 (mientras la LRTI consolidada vigente art. 37 elevó la tarifa general a `25 %`); `ley-de-seguridad-publica-y-del-estado` arts. 19 y 20 se anotan con la modulación constitucional `86-25-IN` referida en `ley-organica-de-inteligencia`; `ley-organica-de-hogares-de-proteccion-social` arts. 24/25/27 aplica abstención `.indeterminadoL4` en edades `17` y `18` (`D5C_11`).",
        "",
        "## 3. Cobertura por área de las 38 leyes restantes del Grupo A",
        "",
        "| Área | Módulo Lean 4 | Leyes 5C | Anclas `.vigente` | Cierre Grupo A área |",
        "|---|---|---:|---:|---|",
    ]
    cierre_area = {
        "A1": "10 (4D) + 12 (5C) = 22/22 (100 %)",
        "A3": "5 (4D) + 1 (5C) = 6/6 (100 %)",
        "A4": "7 (4D) + 11 (5C) = 18/18 (100 %)",
        "A5": "8 (4D) + 4 (5C) = 12/12 (100 %)",
        "A6": "10 (4D) + 10 (5C) = 20/20 (100 %)",
    }
    for aobj in f5c_data["por_area_5c"]:
        lines.append(
            f"| {aobj['area']} ({aobj['nombre']}) | `LeyesEc.Fase5.GrupoACierre.{aobj['modulo']}` | "
            f"{aobj['total_leyes']} | {aobj['total_anclas']} | {cierre_area[aobj['area']]} |"
        )
    lines.append("| A2 (Laboral y Seguridad Social) | *(cerrada en Fase 4D)* | 0 | 0 | 3 (4D) + 0 (5C) = 3/3 (100 %) |")
    lines.append(f"| **Total Grupo A** | **7 módulos (`Base5C`, 5 áreas, `GrupoACierre`)** | **38** | **{t['anclas_nuevas_5c']}** | **43 + 38 = 81/81 (100 %)** |")
    lines.extend(["", "## 4. Detalle de las 38 leyes modeladas, anclas y funciones de dominio", ""])

    for aobj in f5c_data["por_area_5c"]:
        lines.append(f"### {aobj['area']} — {aobj['nombre']} (`{aobj['total_leyes']}` leyes, `{aobj['total_anclas']}` anclas)")
        lines.append("")
        lines.append("| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |")
        lines.append("|---|---|---|")
        for ley in aobj["leyes"]:
            anclas_s = ", ".join(f"`{a}`" for a in ley["anclas"])
            funcs_s = ", ".join(f"`{fn}`" for fn in ley["funciones_dominio"])
            lines.append(f"| `{ley['slug']}` | {anclas_s} | {funcs_s} |")
        lines.append("")

    lines.extend(["## 5. Hallazgo formal certificado (`GA01`)", ""])
    for h in z3_data["hallazgos"]:
        lines.extend([
            f"### {h['id']} — `{h['norma']}` (`{h['articulo_id']}`, Área {h['area']})",
            "",
            f"- **Familia:** `{h['familia']}`",
            f"- **Anclas verificadas:** {', '.join(f'`{a}`' for a in h['articulos'])}",
            f"- **Teorema Lean 4:** `{h['teorema_lean']}`",
            f"- **Cita literal:** {h['cita_literal']}",
            f"- **Análisis formal:** {h['explicacion']}",
            f"- **Verificación Z3 5.5.0 (en vivo + mutación + contramutación):** `{json.dumps(h['z3'], ensure_ascii=False)}`",
            "",
        ])

    lines.extend([
        "## 6. Propiedades limpias verificadas en Z3 (`LP5C_01`–`LP5C_10`)",
        "",
        "| ID | Área | Norma | Anclas | Garantía | Resultado Z3 (en vivo / mutación / contramutación) |",
        "|---|---|---|---|---|---|",
    ])
    for p in z3_data["propiedades_limpias"]:
        anclas_s = ", ".join(f"`{a}`" for a in p["anclas_completas"])
        z3_s = ", ".join(f"{k}={v}" for k, v in p["z3"].items())
        lines.append(f"| `{p['id']}` | {p['area']} | `{p['norma']}` | {anclas_s} | `{p['clase_garantia']}` | {z3_s} |")

    lines.extend([
        "",
        "## 7. Candidatos descartados conservadoramente (`D5C_01`–`D5C_11`)",
        "",
        "| ID | Clase | Norma | Artículo | Motivo técnico-jurídico |",
        "|---|---|---|---|---|",
    ])
    for d in z3_data["candidatos_descartados"]:
        lines.append(f"| `{d['id']}` | `{d['clase_descarte']}` | `{d['norma']}` | `{d['articulo_id']}` | {d['motivo']} |")

    lines.extend([
        "",
        "## 8. Remediación integral de auditoría independiente de solo lectura",
        "",
        "- Se retiró conservadoramente la discontinuidad descriptiva del Sistema C de `ley-organica-de-hogares-de-proteccion-social` al descarte `D5C_11` (con abstención `.indeterminadoL4` en edades `17` y `18`, manteniendo únicamente `GA01` certificado → `152 + 1 = 153`).",
        "- Se corrigieron los modelos Lean 4 de exenciones vehiculares (separando exención total, porcentaje sobre impuesto causado y rebaja sobre fracción básica), tope presupuestario art. 62 (diferenciando detector `GA01`, tope «hasta 110 %» y régimen municipal), residencia fiscal art. 4 (4 literales completos), seguro de desempleo (causa involuntaria, ventana temporal y coherencia cronológica), rebaja ICE 2016, tierras rurales 2017 con abstención reglamentaria, patente minera (distinguiendo primer pago de 30 días vs renovación hasta marzo y simultaneidad en pequeña minería), prescripción tras desclasificación en Inteligencia, certificación en desapariciones, alcance de garantías policiales, edad 14 en Hogares y prórrogas en Extinción de Universidades.",
        "- Se reforzó `Q5C` con invariante de tipo `den > 0` y equivalencia racional `Q5C.equiv`, se ampliaron los teoremas universales (`∀`) y las pruebas sembradas negativas aisladas a `24`, se pasó a extracción 100 % en vivo y mutación contextual en las 10 `LP5C` y 11 `D5C`, y se endureció la expansión de artículos secundarios contra los 212 descartes históricos y el grafo de alcanzabilidad de definiciones.",
        "",
    ])
    return "\n".join(lines)


def ejecutar_etapa_json(root: pathlib.Path, verificar: bool) -> dict:
    data = construir_json_fase5c(root)
    json_str = json.dumps(data, ensure_ascii=False, indent=2) + "\n"
    out_p = root / "lean" / "resultados" / "fase5c-grupo-a.json"
    if verificar:
        check_req(out_p.exists(), f"Falta {out_p.relative_to(root)}")
        check_req(out_p.read_text(encoding="utf-8") == json_str, "Desfase determinista en fase5c-grupo-a.json")
    else:
        out_p.parent.mkdir(parents=True, exist_ok=True)
        if not out_p.exists() or out_p.read_text(encoding="utf-8") != json_str:
            out_p.write_text(json_str, encoding="utf-8")
    t = data["totales"]
    modo = "OK verificación JSON" if verificar else "Generado JSON"
    print(
        f"{modo} Fase 5C: Grupo A {t['grupo_a_profundizadas_4d']} + {t['grupo_a_profundizadas_5c']} = "
        f"{t['grupo_a_total']}/81 (100 %) | anclas nuevas={t['anclas_nuevas_5c']} | funciones={t['funciones_dominio_5c']}."
    )
    return data


def ejecutar_etapa_lean(root: pathlib.Path, verificar: bool, f5c_data: dict | None = None) -> None:
    f5c_p = root / "lean" / "resultados" / "fase5c-grupo-a.json"
    z3_p = root / "lean" / "resultados" / "z3-f5-grupo-a.json"
    check_req(f5c_p.exists(), f"Falta {f5c_p.relative_to(root)}")
    check_req(z3_p.exists(), f"Falta {z3_p.relative_to(root)}")
    if f5c_data is None:
        f5c_data = json.loads(f5c_p.read_text(encoding="utf-8"))
    z3_data = json.loads(z3_p.read_text(encoding="utf-8"))

    huella = hashlib.sha256((root / "corpus" / "normas.jsonl").read_bytes()).hexdigest()[:12]
    normas = [
        json.loads(l)
        for l in (root / "corpus" / "normas.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    huella_420 = calcular_huella_articulos_420(root, [n["slug"] for n in normas])
    check_req(f5c_data["huella_corpus"] == huella, "Huella corpus desactualizada en fase5c-grupo-a.json")
    check_req(f5c_data["huella_articulos_420"] == huella_420, "Huella 420 desactualizada en fase5c-grupo-a.json")
    check_req(z3_data["huella_corpus"] == huella, "Huella corpus desactualizada en z3-f5-grupo-a.json")
    check_req(z3_data["huella_articulos_420"] == huella_420, "Huella 420 desactualizada en z3-f5-grupo-a.json")

    cab = (
        f"-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella}, articulos420: {huella_420}). No editar a mano.\n\n"
    )

    area_by_id = {a["area"]: a for a in f5c_data["por_area_5c"]}
    archivos: dict[str, str] = {}

    archivos["lean/LeyesEc/Fase5/GrupoACierre/Base5C.lean"] = construir_base5c_lean(cab)
    archivos["lean/LeyesEc/Fase5/GrupoACierre/A1GrupoA.lean"] = construir_a1_lean(cab, area_by_id["A1"])
    archivos["lean/LeyesEc/Fase5/GrupoACierre/A3GrupoA.lean"] = construir_a3_lean(cab, area_by_id["A3"])
    archivos["lean/LeyesEc/Fase5/GrupoACierre/A4GrupoA.lean"] = construir_a4_lean(cab, area_by_id["A4"])
    archivos["lean/LeyesEc/Fase5/GrupoACierre/A5GrupoA.lean"] = construir_a5_lean(cab, area_by_id["A5"])
    archivos["lean/LeyesEc/Fase5/GrupoACierre/A6GrupoA.lean"] = construir_a6_lean(cab, area_by_id["A6"])
    archivos["lean/LeyesEc/Fase5/GrupoACierre/GrupoACierre.lean"] = construir_consolidador_lean(cab, f5c_data)

    teos_5a: list[str] = []
    for rel_5a in ("lean/LeyesEc/Fase5/Base5.lean", "lean/LeyesEc/Fase5/CaceriaAltoRetorno.lean"):
        teos_5a.extend(extraer_teoremas_de_archivo((root / rel_5a).read_text(encoding="utf-8"), "LeyesEc.Fase5"))
    orden_5b = [
        "HibridoBase.lean", "HibridoA1.lean", "HibridoA2.lean", "HibridoA3.lean",
        "HibridoA4.lean", "HibridoA5.lean", "HibridoA6.lean", "MotorHibrido.lean",
    ]
    teos_5b: list[str] = []
    for fn in orden_5b:
        teos_5b.extend(
            extraer_teoremas_de_archivo(
                (root / "lean" / "LeyesEc" / "Fase5" / "MotorHibrido" / fn).read_text(encoding="utf-8"),
                "LeyesEc.Fase5.MotorHibrido",
            )
        )
    check_req(len(teos_5a) == 45 and len(teos_5b) == 55, f"Teoremas previos 5A/5B inesperados: {len(teos_5a)}, {len(teos_5b)}")

    orden_5c = [
        "lean/LeyesEc/Fase5/GrupoACierre/Base5C.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/A1GrupoA.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/A3GrupoA.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/A4GrupoA.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/A5GrupoA.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/A6GrupoA.lean",
        "lean/LeyesEc/Fase5/GrupoACierre/GrupoACierre.lean",
    ]
    teos_5c: list[str] = []
    for rel_5c in orden_5c:
        teos_5c.extend(extraer_teoremas_de_archivo(archivos[rel_5c], "LeyesEc.Fase5.GrupoACierre"))
    todos_teos_f5 = teos_5a + teos_5b + teos_5c

    archivos["lean/LeyesEc/Fase5.lean"] = (
        cab
        + "import LeyesEc.Fase5.Base5\n"
        + "import LeyesEc.Fase5.CaceriaAltoRetorno\n"
        + "import LeyesEc.Fase5.MotorHibrido.MotorHibrido\n"
        + "import LeyesEc.Fase5.GrupoACierre.GrupoACierre\n"
    )

    ax_lines = [cab.rstrip("\n"), "", "import LeyesEc.Fase5", ""]
    for t in todos_teos_f5:
        ax_lines.append(f"#print axioms {t}")
    archivos["lean/pruebas/fase5-axiomas.lean"] = "\n".join(ax_lines) + "\n"

    ctrl_actual = (root / "lean" / "pruebas" / "fase5-control.lean").read_text(encoding="utf-8")
    archivos["lean/pruebas/fase5-control.lean"] = construir_control_fase5_combinado(cab, ctrl_actual)

    sembradas = construir_sembradas_fase5c(cab)
    check_req(len(sembradas) == 24, f"Se esperaban 24 sembradas Fase 5C, generadas {len(sembradas)}")
    archivos.update(sembradas)

    archivos["informes/fase5c-grupo-a-completo.md"] = construir_informe_md(
        f5c_data, z3_data, len(teos_5c), len(todos_teos_f5), len(sembradas)
    )

    for rel, content in sorted(archivos.items()):
        p = root / rel
        if verificar:
            check_req(p.exists(), f"Falta archivo generado {rel}")
            check_req(p.read_text(encoding="utf-8") == content, f"Desfase determinista en {rel}")
        else:
            p.parent.mkdir(parents=True, exist_ok=True)
            if not p.exists() or p.read_text(encoding="utf-8") != content:
                p.write_text(content, encoding="utf-8")

    modo = "OK verificación Lean" if verificar else "Generados Lean"
    print(
        f"{modo} Fase 5C: {len(archivos)} archivos "
        f"({len(teos_5c)} teoremas nuevos, {len(todos_teos_f5)} totales Fase 5, "
        f"{len(sembradas)} pruebas sembradas, 1 informe MD)."
    )


def main() -> None:
    ap = argparse.ArgumentParser(description="Generador Lean 4 del Bloque 5C (Cierre 100 % Grupo A)")
    ap.add_argument("--etapa-json", action="store_true", help="Ejecuta solo generación/verificación de fase5c-grupo-a.json")
    ap.add_argument("--etapa-lean", action="store_true", help="Ejecuta solo generación/verificación de módulos Lean 4, sembradas e informe")
    ap.add_argument("--verificar", action="store_true", help="Verifica byte a byte los artefactos generados")
    args = ap.parse_args()

    if args.etapa_json and not args.etapa_lean:
        ejecutar_etapa_json(ROOT, args.verificar)
    elif args.etapa_lean and not args.etapa_json:
        ejecutar_etapa_lean(ROOT, args.verificar)
    else:
        data = ejecutar_etapa_json(ROOT, args.verificar)
        ejecutar_etapa_lean(ROOT, args.verificar, f5c_data=data)


if __name__ == "__main__":
    main()
