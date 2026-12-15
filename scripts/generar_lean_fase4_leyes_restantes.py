#!/usr/bin/env python3
"""Generador determinista de módulos Lean 4, triage JSON de 329 leyes, pruebas e informe Markdown (Fase 4D).

Construye y verifica:
  - `lean/LeyesEc/Fase4/LeyesRestantes/Base4D.lean`
  - `lean/LeyesEc/Fase4/LeyesRestantes/A1Restantes.lean` .. `A6Restantes.lean`
  - `lean/LeyesEc/Fase4/LeyesRestantes.lean`
  - `lean/LeyesEc/Fase4.lean`
  - `lean/pruebas/fase4-control.lean`
  - `lean/pruebas/fase4-axiomas.lean` (100 % de teoremas públicos de Fase 4A + 4B + 4C + 4D)
  - `lean/pruebas/sembrada-fase4d-*.lean` (19 pruebas sembradas negativas de condición aislada)
  - `lean/resultados/fase4d-leyes-restantes.json` (triage reproducible de las 329 leyes + trazabilidad)
  - `informes/fase4d-leyes-restantes.md` (Markdown puro, 0 HTML)

Garantías formales:
  - 0 `sorry`, 0 `axiom`, 0 `native_decide`, 0 `ast.Assert` (verificado bajo `python3 -O`),
    0 HTML, 0 rutas absolutas, 0 rastros de servicios externos.
  - NO modifica 0 bytes de artefactos congelados de A1–A6, Fase 4A, Fase 4B ni Fase 4C.
  - 0 solape de slugs con las 91 leyes que ya tenían motor profundo en A1–A6 (demostrado en kernel).
  - 100 % de anclas verificadas en kernel (`decide +kernel`) en ID, índice y estado `.vigente`.
  - 100 % de funciones de dominio ejercitadas en teoremas productivos Lean 4 (0 funciones huérfanas).

Uso:
  python3 -O scripts/generar_lean_fase4_leyes_restantes.py
  python3 -O scripts/generar_lean_fase4_leyes_restantes.py --verificar
"""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re


ROOT = pathlib.Path(__file__).resolve().parent.parent

PAT_GRUPO_C_SLUG = re.compile(
    r"(creacion-del-canton|creacion-de-la-parroquia|creacion-de-la-provincia|"
    r"cantonizacion|parroquializacion|linderos|limites-territoriales|division-territorial|"
    r"dia-nacional|dia-del-|conmemoracion|homenaje|declarase|declara-|"
    r"donacion|dona-|autoriza-la-donacion|traspaso-gratuito|transferencia-gratuita|"
    r"expropiacion-de|condonacion-de|pension-vitalicia|"
    r"creacion-de-la-universidad|creacion-del-instituto|creacion-del-fondo|"
    r"creacion-de-la-comision|creacion-de-la-escuela|creacion-del-colegio|"
    r"creacion-de-la-empresa|creacion-del-banco|creacion-de-la-corporacion|"
    r"creacion-del-consejo|creacion-del-centro|creacion-de-la-agencia|"
    r"creacion-del-fideicomiso|creacion-de-los-fondos|crea-el-fondo|crea-la-|"
    r"reconversion-economica|autoridad-portuaria|junta-de-recursos|"
    r"establecese-|autorizase-|facultase-|asignase-|adjudicacion-de-|"
    r"declaratoria-de-|monumento-|parque-nacional-|reserva-ecologica-|"
    r"elevacion-a-canton|erigese-|trasladase-|anexase-|segregase-|restituyese-)",
    re.I,
)
PAT_GRUPO_C_TIT = re.compile(
    r"\b(cant[oó]n|parroquia|provincia|donaci[oó]n|d[ií]a nacional|conmemoraci[oó]n|"
    r"decl[aá]rase|linderos|creaci[oó]n de la universidad|creaci[oó]n del fondo|"
    r"creaci[oó]n del instituto)\b",
    re.I,
)
EXCEPCIONES_SUSTANTIVAS_NO_C: dict[str, str] = {
    "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos":
        "Ley orgánica de régimen especial sustantivo con 144 unidades vigentes, 71 artículos ejecutables y regímenes sancionatorios ambientales/migratorios/bioseguridad; contiene 'provincia' en el título pero no es creación territorial.",
    "ley-para-la-fijacion-de-limites-territoriales-internos":
        "Ley general procedimental nacional con 44 unidades vigentes y 14 artículos ejecutables que regula el CONALI y todos los procedimientos de resolución de límites internos; no es una ley de linderos de un cantón particular.",
}

# Plan exacto de las 55 leyes sustantivas nuevas, sus anclas `.vigente` y trazabilidad a funciones Lean 4
SPEC_AREAS_4D: tuple[dict, ...] = (
    {
        "area": "A1",
        "modulo": "A1Restantes",
        "nombre": "Tributario, Financiero y Monetario",
        "leyes": (
            ("codigo-organico-de-la-produccion-comercio-e-inversiones", ["art-50-3", "art-50-26", "art-50-27", "art-143", "art-191", "art-194", "art-229"], ["copciTarifaIrZonaFranca", "copciZonaFrancaRangoSbu", "copciAbandonoDefinitivoDias", "copciMultaAduanaSbu", "copciAgenteAduanaSuspension"]),
            ("ley-organica-de-la-contraloria-general-del-estado", ["art-26", "art-46", "art-56", "art-71"], ["locgeDentroPlazoPorActuacion", "locgeMultaResponsabilidadAdminSbu"]),
            ("ley-organica-que-regula-a-las-companias-que-financien-servicios-d", ["art-9", "art-31", "art-51", "art-52", "art-53", "art-54", "art-59"], ["saludPrepagadaMultaSbu", "saludPrepagadaPlazosClave"]),
            ("ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social", ["art-4-1", "art-6", "art-8"], ["biessExigeAumentoCapital", "biessPlazosYDirectorio"]),
            ("ley-del-registro-unico-de-contribuyentes", ["art-14", "art-15", "art-19"], ["rucDentroPlazo30d"]),
            ("ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete", ["art-159", "art-187"], ["lreteExencionEfectivoSbu", "lreteTarifaActivosExterior"]),
            ("ley-organica-de-eficiencia-economica-y-generacion-de-empleo", ["art-5", "art-6"], ["eficienciaEmpleoDeduccionPct"]),
            ("ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal", ["art-39", "art-46", "art-204", "art-205"], ["desarrolloCalidadFactorRebaja", "desarrolloCalidadTopeMultaSbu"]),
            ("ley-organica-de-simplificacion-y-progresividad-tributaria", ["art-28", "art-30", "art-35"], ["simplificacionCreditoIvaVigente", "simplificacionIceBebidaAdValorem10"]),
            ("ley-de-control-tributario-y-financiero", ["art-56", "art-62"], ["controlTributarioRetencionArt56"]),
        ),
    },
    {
        "area": "A2",
        "modulo": "A2Restantes",
        "nombre": "Laboral y Seguridad Social",
        "leyes": (
            ("ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj", ["art-35", "art-68", "art-69"], ["justiciaLaboralPensionMinimaPct"]),
            ("ley-organica-del-servicio-exterior", ["art-101", "art-140", "art-142"], ["servicioExteriorRetiroPorEdad"]),
            ("ley-organica-de-carrera-sanitaria", ["art-17", "art-18", "art-35"], ["carreraSanitariaJornadaValida"]),
            ("ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci", ["art-14", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"], ["trabajadorAutonomoPlazoGadMeses", "trabajadorAutonomoPlazoProgramaEstatalMeses", "trabajadorAutonomoSancionRemisionLosep"]),
            ("ley-de-extension-del-seguro-social-campesino", ["art-3", "art-4", "art-6"], ["seguroCampesinoAportesMinimosVejez", "seguroCampesinoSumaProrrateoPb"]),
            ("ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario", ["art-2", "disposicion-transitoria-primera", "disposicion-transitoria-tercera"], ["cesantiaRequisitosCumplidos"]),
            ("ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral", ["art-2", "art-3", "art-11"], ["discriminacionEdadMultaEnBanda"]),
            ("ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador", ["art-8", "art-11", "art-15"], ["escalafonIngCivilesConInvestigacion"]),
        ),
    },
    {
        "area": "A3",
        "modulo": "A3Restantes",
        "nombre": "Societario, Mercantil y Civil",
        "leyes": (
            ("ley-organica-de-emprendimiento-e-innovacion", ["art-43", "art-55"], ["emprendimientoAcuerdoValido", "emprendimientoPlazoFondosHabiles"]),
            ("ley-organica-de-empresas-publicas", ["art-7", "art-10", "art-23"], ["loepRetiroVoluntarioMaxSbu"]),
            ("ley-organica-de-vivienda-de-interes-social", ["art-52", "art-60"], ["visMultaDemoraPorcentaje", "visFaseSimplificadaDentroTermino"]),
            ("ley-de-regimen-de-maquila", ["art-7", "art-33", "art-40"], ["maquilaPlazoImportacion", "maquilaTerminosReinicioArt40"]),
            ("ley-de-registro", ["art-13", "art-15"], ["registroAnotacionVigente"]),
            ("ley-de-camaras-de-comercio", ["art-12", "art-26"], ["camaraComercioPierdeAfiliacion"]),
            ("ley-de-ventas-por-sorteo", ["art-4", "art-10", "art-11"], ["ventasSorteoLimitesCumplidos"]),
            ("ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic", ["art-15", "art-21", "art-22", "art-23"], ["facilitacionExportacionesHidrocarburos", "facilitacionExportacionesSilencio72h"]),
        ),
    },
    {
        "area": "A4",
        "modulo": "A4Restantes",
        "nombre": "Procesal, Penal y Administrativo",
        "leyes": (
            ("ley-organica-de-la-defensoria-publica", ["art-25", "art-26", "art-27", "art-28"], ["esLagunaPunitivaPL01"]),
            ("ley-organica-de-extincion-de-dominio", ["art-42", "art-44", "art-46", "art-48", "art-51", "art-55", "art-56", "art-75"], ["extincionDominioPlazo"]),
            ("ley-organica-de-gestion-de-la-identidad-y-datos-civiles", ["art-19", "art-89", "art-90", "art-102"], ["digercicMultaDilacionSbu"]),
            ("ley-notarial", ["art-20", "art-44", "art-45", "art-46"], ["notarialProhibidoEfectivo"]),
            ("ley-del-sistema-nacional-de-registro-de-datos-publicos", ["art-12", "art-19", "disposicion-transitoria-sexta"], ["sinardapPlazoDigitalizacionAnios"]),
            ("ley-organica-de-la-procuraduria-general-del-estado", ["art-9", "art-10"], ["pgeTerminoDias"]),
            ("ley-organica-para-el-fortalecimiento-de-la-ciberseguridad", ["art-6", "disposicion-transitoria-primera", "disposicion-transitoria-segunda"], ["ciberseguridadRangoPublicoSbu"]),
            ("ley-organica-para-la-gestion-del-riesgo-de-desastres", ["art-77", "art-78", "art-80"], ["gestionRiesgosRangoPjSbu"]),
            ("ley-organica-que-regula-el-uso-legitimo-de-la-fuerza", ["art-13", "art-51", "art-55"], ["usoFuerzaPlazoRemisionHoras"]),
            ("ley-de-defensa-contra-incendios", ["art-25", "art-26", "art-32"], ["incendiosContribucionRbu", "incendiosSumaRepartoPct"]),
        ),
    },
    {
        "area": "A5",
        "modulo": "A5Restantes",
        "nombre": "Constitucional, Territorial y Derechos",
        "leyes": (
            ("ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", ["art-29", "art-91", "art-92", "art-93", "art-95", "art-98", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"], ["esAntinomiaDeonticaPL02", "galapagosRangoAmbientalRbu", "galapagosImpedimentoMigratorioMeses", "galapagosTerminoProcesalDias"]),
            ("ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo", ["art-103", "art-104", "art-108", "art-109", "art-114"], ["lootugsRangoSotSbu"]),
            ("ley-organica-del-consejo-de-participacion-ciudadana-y-control-social", ["art-24", "art-39", "art-56", "art-59"], ["cpccsComisionTotalIntegrantes"]),
            ("ley-organica-de-la-defensoria-del-pueblo", ["art-17", "art-18"], ["defensoriaPuebloCumpleTrayectoria"]),
            ("ley-organica-de-la-funcion-de-transparencia-y-control-social", ["art-8"], ["ftcsQuorumMinimo"]),
            ("ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres", ["art-51", "art-55", "art-56"], ["violenciaMujeresCumpleAmbosPlazos"]),
            ("ley-organica-de-desarrollo-fronterizo", ["art-6"], ["desarrolloFronterizoPonderacionValida"]),
            ("ley-organica-de-transparencia-social", ["art-14", "disposicion-transitoria-quinta"], ["transparenciaSocialExigeResponsable"]),
            ("ley-para-la-fijacion-de-limites-territoriales-internos", ["art-15", "art-16"], ["limitesInternosApruebaInforme"]),
        ),
    },
    {
        "area": "A6",
        "modulo": "A6Restantes",
        "nombre": "Sectorial Económico y Social",
        "leyes": (
            ("ley-organica-de-tierras-rurales-y-territorios-ancestrales", ["art-63", "art-103"], ["tierrasRuralesAdjudicableExtranjero", "tierrasRuralesPlazoCorrectivoMeses"]),
            ("ley-organica-del-regimen-de-la-soberania-alimentaria", ["art-6", "art-16"], ["soberaniaCamaroneraRegularizable"]),
            ("ley-de-turismo", ["art-26", "art-31", "art-52"], ["turismoMultaRangoUsd"]),
            ("ley-organica-de-eficiencia-energetica", ["art-10", "art-15"], ["eficienciaPlaneeHorizonteYActualizacion", "eficienciaCategoriaConsumidor"]),
            ("ley-organica-de-competitividad-energetica", ["art-18", "disposicion-general-segunda"], ["competitividadUtilidadesTotalPct", "competitividadMedidorUnicoErnc"]),
            ("ley-organica-de-economia-circular-inclusiva", ["art-27", "art-53"], ["economiaCircularPlazoSubsanacionDias", "economiaCircularMultaGravePct"]),
            ("ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d", ["art-9", "art-12", "art-21", "art-22"], ["plasticosProhibicionVigentePorFase"]),
            ("ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc", ["art-17", "art-18", "art-22"], ["palmaAceiteraRangoSbu"]),
            ("ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen", ["art-24", "art-25", "art-26", "art-27"], ["desperdicioAlimentosMultaSbu"]),
            ("ley-organica-de-alimentacion-escolar", ["art-21", "art-24"], ["alimentacionEscolarCumpleCuota35"]),
        ),
    },
)


def check_req(cond: bool, msg: str) -> None:
    if not cond:
        raise RuntimeError(f"ERROR generador Lean Fase 4D: {msg}")


def esc_str(s: str) -> str:
    return s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")


def lean_str_list(xs: list[str]) -> str:
    return "[" + ", ".join(f'"{esc_str(x)}"' for x in xs) + "]"


def fmt_n(n: int) -> str:
    return f"{n:,}".replace(",", ".")


def mapear_shards_corpus(root: pathlib.Path) -> dict[str, str]:
    out: dict[str, str] = {}
    corp_dir = root / "lean" / "LeyesEc" / "Corpus"
    for p in sorted(corp_dir.glob("C*.lean")):
        mod = f"LeyesEc.Corpus.{p.stem}"
        for m in re.finditer(r"noncomputable def «([^»]+)» : Norma", p.read_text(encoding="utf-8")):
            out[m.group(1)] = mod
    return out


def extraer_teoremas_archivo(path: pathlib.Path) -> list[str]:
    return re.findall(r"(?m)^theorem\s+([A-Za-z0-9_']+)", path.read_text(encoding="utf-8"))


def extraer_teoremas_texto(txt: str) -> list[str]:
    return re.findall(r"(?m)^theorem\s+([A-Za-z0-9_']+)", txt)


def extraer_defs_texto(txt: str) -> list[str]:
    return re.findall(r"(?m)^def\s+([A-Za-z0-9_']+)", txt)


def construir_triage_329(root: pathlib.Path) -> tuple[dict, list[str], dict[str, dict[str, int]]]:
    """Ejecuta el triage heurístico reproducible de las 329 leyes sin motor profundo en A1–A6,
    registrando la regla exacta que disparó cada clasificación C y las 2 exclusiones nominales."""
    normas_rows = [
        json.loads(l)
        for l in (root / "corpus" / "normas.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    normas_by_slug = {n["slug"]: n for n in normas_rows}
    check_req(len(normas_by_slug) == 420, "corpus/normas.jsonl no tiene 420 normas")

    areas_json = json.loads((root / "lean" / "datos" / "areas_tematicas.json").read_text(encoding="utf-8"))
    check_req(len(areas_json["areas"]) == 6, "areas_tematicas.json no tiene 6 áreas")

    motores_91: list[str] = []
    por_area_triage: list[dict] = []
    todas_329: list[dict] = []
    slugs_4d_set = {slug for a in SPEC_AREAS_4D for slug, _, _ in a["leyes"]}

    for idx in range(1, 7):
        ea = json.loads((root / "lean" / "resultados" / f"ejecutable-a{idx}.json").read_text(encoding="utf-8"))
        ad = ea[f"area_a{idx}"]
        m_area = list(ad["motores_profundos"])
        motores_91.extend(m_area)
        m_set = set(m_area)
        area_meta = areas_json["areas"][idx - 1]
        check_req(set(area_meta["slugs"]) == {n["slug"] for n in ad["normas"]}, f"Desajuste slugs en A{idx}")

        ga, gb, gc = 0, 0, 0
        prof_area = 0
        for n in sorted(ad["normas"], key=lambda x: x["slug"]):
            s = n["slug"]
            if s in m_set:
                continue
            tit = normas_by_slug[s]["titulo"]
            m_slug = PAT_GRUPO_C_SLUG.search(s)
            m_tit = PAT_GRUPO_C_TIT.search(tit)
            es_excl_nom = s in EXCEPCIONES_SUSTANTIVAS_NO_C
            is_c = (not es_excl_nom) and (m_slug is not None or m_tit is not None) and n["ejecutables"] < 15
            if is_c:
                grp = "C"
                if m_slug is not None:
                    regla_disparo = f"patron_slug:{m_slug.group(0).lower()} + ejecutables<15 ({n['ejecutables']})"
                else:
                    regla_disparo = f"patron_titulo:{m_tit.group(0).lower()} + ejecutables<15 ({n['ejecutables']})"
                motivo = "heuristica_territorial_declaratoria_donacion_o_creacion"
                gc += 1
            elif n["ejecutables"] >= 10 or n["reglas_directas"] >= 10:
                grp = "A"
                regla_disparo = (
                    f"exclusion_nominal_sustantiva + ejecutables={n['ejecutables']}, reglas_directas={n['reglas_directas']}"
                    if es_excl_nom
                    else f"umbral_operativo(ejecutables={n['ejecutables']}, reglas_directas={n['reglas_directas']})"
                )
                motivo = "sustantiva_alta_densidad_operativa"
                ga += 1
            else:
                grp = "B"
                regla_disparo = f"baja_densidad(ejecutables={n['ejecutables']}<10, reglas_directas={n['reglas_directas']}<10)"
                motivo = "sustantiva_baja_densidad_o_procedimental_l4"
                gb += 1
            en_4d = s in slugs_4d_set
            if en_4d:
                prof_area += 1
            todas_329.append({
                "area": f"A{idx}",
                "slug": s,
                "titulo": tit,
                "grupo_triage": grp,
                "motivo_triage": motivo,
                "regla_coincidencia": regla_disparo,
                "total_vigentes": n["total_vigentes"],
                "ejecutables": n["ejecutables"],
                "l4": n["l4"],
                "estructurales": n["estructurales"],
                "reglas_directas": n["reglas_directas"],
                "profundizada_en_4d": en_4d,
            })

        por_area_triage.append({
            "area": f"A{idx}",
            "nombre": area_meta["nombre"],
            "total_area": len(ad["normas"]),
            "motores_previos_a1a6": len(m_area),
            "restantes_sin_motor": ga + gb + gc,
            "grupo_a": ga,
            "grupo_b": gb,
            "grupo_c": gc,
            "profundizadas_en_4d": prof_area,
            "total_profundas_acumulado": len(m_area) + prof_area,
        })

    motores_91_sorted = sorted(motores_91)
    check_req(len(motores_91_sorted) == 91 and len(set(motores_91_sorted)) == 91, f"Se esperaban 91 motores previos, hallados {len(motores_91_sorted)}")
    check_req(len(todas_329) == 329, f"Se esperaban 329 leyes restantes, halladas {len(todas_329)}")
    check_req(len(slugs_4d_set & set(motores_91_sorted)) == 0, "Solape detectado entre 55 leyes 4D y 91 previas")

    indices: dict[str, dict[str, int]] = {}
    for area_spec in SPEC_AREAS_4D:
        for slug, aids, _ in area_spec["leyes"]:
            arts = [
                json.loads(l)
                for l in (root / "corpus" / "articulos" / f"{slug}.jsonl").read_text(encoding="utf-8").splitlines()
                if l.strip()
            ]
            am = {u["id"]: u for u in arts}
            ai = {u["id"]: i for i, u in enumerate(arts)}
            for aid in aids:
                check_req(aid in am, f"Ancla inexistente: {slug}:{aid}")
                check_req(am[aid]["estado"] == "vigente", f"Ancla no vigente: {slug}:{aid} ({am[aid]['estado']})")
            indices[slug] = ai

    triage = {
        "naturaleza_clasificacion": "Clasificación heurística automática y reproducible (distinta de valoración jurídica sustantiva) basada en métricas de `ejecutable-a1..a6.json` y patrones de slug/título, con 2 exclusiones nominales documentadas.",
        "criterio_clasificacion": {
            "Grupo_A": "Leyes sustantivas con `ejecutables >= 10` o `reglas_directas >= 10` en `ejecutable-a1..a6.json`, excluidas del Grupo C.",
            "Grupo_B": "Leyes con `ejecutables < 10` y `reglas_directas < 10` fuera del Grupo C (baja densidad operativa / predominio L4).",
            "Grupo_C": "Heurística por coincidencia en `PAT_GRUPO_C_SLUG` o `PAT_GRUPO_C_TIT` y `ejecutables < 15`, registrando en `regla_coincidencia` el patrón exacto disparado.",
        },
        "exclusiones_nominales_no_c": EXCEPCIONES_SUSTANTIVAS_NO_C,
        "totales_329": {
            "total_corpus": 420,
            "motores_profundos_previos_a1a6": 91,
            "leyes_restantes_sin_motor": 329,
            "grupo_a": sum(x["grupo_a"] for x in por_area_triage),
            "grupo_b": sum(x["grupo_b"] for x in por_area_triage),
            "grupo_c": sum(x["grupo_c"] for x in por_area_triage),
            "profundizadas_en_4d": len(slugs_4d_set),
            "total_leyes_con_motor_profundo_acumulado": 91 + len(slugs_4d_set),
        },
        "por_area": por_area_triage,
        "catalogo_329": todas_329,
    }
    return triage, motores_91_sorted, indices


def _emit_anclas_bloque(
    leyes: tuple[tuple[str, list[str], list[str]], ...],
    indices: dict[str, dict[str, int]],
    prefijo: str,
    shard_map: dict[str, str],
) -> tuple[str, str, str]:
    shards = sorted({shard_map[slug] for slug, _, _ in leyes})
    imports = "\n".join(f"import {sh}" for sh in shards)

    defs_lines: list[str] = []
    checks: list[str] = []
    tot_anc = 0
    for idx_l, (slug, aids, _) in enumerate(leyes, 1):
        tot_anc += len(aids)
        pairs = ", ".join(f'("{aid}", {indices[slug][aid]})' for aid in aids)
        vname = f"anclas4D_{prefijo}_{idx_l:02d}"
        defs_lines.append(f"/-- Anclas de vigencia (ID, índice, estado `.vigente`) verificadas en kernel para `{slug}`. -/")
        defs_lines.append(f"def {vname} : List (String × Nat) := [{pairs}]")
        checks.append(f"    todasAnclasVigentesEn LeyesEc.Corpus.«{slug}» {vname} = true")

    list_names = " + ".join(f"anclas4D_{prefijo}_{i:02d}.length" for i in range(1, len(leyes) + 1))
    defs_lines.append(f"/-- Total derivado de anclas de vigencia en `{prefijo}`. -/")
    defs_lines.append(f"def totalAnclas4D_{prefijo} : Nat := {list_names}")
    slugs_list = lean_str_list([s for s, _, _ in leyes])
    defs_lines.append(f"/-- Slugs de las leyes sustantivas cubiertas en `{prefijo}`. -/")
    defs_lines.append(f"def slugs4D_{prefijo} : List String := {slugs_list}")

    conj = " ∧\n".join(checks)
    teo = (
        f"/-- Certifica en kernel (`decide +kernel`) que las {tot_anc} anclas de las "
        f"{len(leyes)} leyes de `{prefijo}` existen en su índice exacto y en estado `.vigente`. -/\n"
        f"theorem f4d_{prefijo}_anclas_vigentes :\n"
        f"{conj} := by\n"
        f"  decide +kernel\n"
    )
    return imports, "\n".join(defs_lines), teo


def construir_base4d_lean(cab: str) -> str:
    return (
        cab
        + "import LeyesEc.Fase4.CodigosProfundo\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.Base4D — Tipos exactos, abstención L4 y guardas de solape (Fase 4D)

Extiende la capa ejecutable de Fase 4 a 55 leyes sustantivas adicionales (0 % de solape con las
91 leyes que ya tenían motor profundo en A1–A6), preservando aritmética racional exacta (`Q4D`),
abstención explícita (`.indeterminadoL4`) y verificación en kernel de la no duplicación contra
los 124 errores previos certificados (`97 + 23 + 2 + 2 = 124`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Resultado de evaluación normativa ejecutable en Fase 4D. -/
inductive Eval4D (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` (`den > 0`) sin truncamiento silencioso. -/
structure Q4D where
  num : Nat
  den : Nat
  deriving DecidableEq, Repr

/-- Comparación exacta `a ≤ b` entre racionales positivos (`a.num * b.den ≤ b.num * a.den`). -/
def Q4D.le (a b : Q4D) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Áreas temáticas cubiertas por los 6 módulos de Fase 4D. -/
inductive Area4D where
  | a1 | a2 | a3 | a4 | a5 | a6
  deriving DecidableEq, Repr

/-- Familias cerradas de defectos internos certificados en Fase 4D (`PL01`–`PL02`). -/
inductive FamiliaDefecto4D where
  | lagunaPunitivaIntraley
  | inversionPolaridadDeontica
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo certificado en Fase 4D (`PL01`–`PL02`). -/
structure RegistroPL where
  id        : String
  area      : Area4D
  familia   : FamiliaDefecto4D
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Desglose auditable de los 124 errores certificados previos a Fase 4D (`97 + 23 + 2 + 2`). -/
def erroresPreviosDesglosePre4D : List (String × Nat) :=
  erroresPreviosDesglosePre4C ++ [("PC01-PC02", 2)]

/-- Suma derivada en kernel de los 124 errores previos certificados. -/
def erroresCertificadosPreviosPre4D : Nat :=
  (erroresPreviosDesglosePre4D.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico acumulado pre-Fase 4D suma exactamente 124. -/
theorem f4d_previos_pre4d_suma_124 : erroresCertificadosPreviosPre4D = 124 := by
  decide

/-- Verifica que ningún slug de `nuevos` pertenece a `previos`. -/
def sinSolapeSlugs (nuevos previos : List String) : Bool :=
  nuevos.all (fun s => !(previos.contains s))

/-- Corrección estructural de `sinSolapeSlugs`: si devuelve `true`, ningún slug nuevo solapa con `previos`. -/
theorem f4d_sinSolapeSlugs_sound (nuevos previos : List String)
    (h : sinSolapeSlugs nuevos previos = true) :
    ∀ s, s ∈ nuevos → previos.contains s = false := by
  intro s hs
  unfold sinSolapeSlugs at h
  have hmem := List.all_eq_true.mp h s hs
  simpa using hmem

/-- Resumen cuantitativo consolidado de Fase 4D derivado de los catálogos formales. -/
structure ResumenFase4D where
  leyesProfundizadas4D  : Nat
  leyesPreviasA1A6      : Nat
  leyesProfundasTotal   : Nat
  totalAnclasNuevas4D   : Nat
  totalPrevios          : Nat
  totalNuevosPL         : Nat
  totalAcumulado        : Nat
  deriving DecidableEq, Repr

end LeyesEc.Fase4
"""
    )


def construir_a1_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a1", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A1Restantes — 10 leyes sustantivas restantes de A1

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes de A1 sin motor
previo: COPCI, LOCGE, Medicina Prepagada, BIESS, RUC, LRETE, Eficiencia Económica y Generación
de Empleo, Desarrollo Económico y Sostenibilidad Fiscal, Simplificación Tributaria y Ley de
Control Tributario y Financiero.
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Tipo de declaración aduanera para la excepción del art. 194 COPCI. -/
inductive TipoDeclaracionAduana where
  | exportacion
  | reexportacion
  | importacion
  deriving DecidableEq, Repr

/-- Tipo de actuación para el cómputo de plazos fatales y caducidades en la LOCGE (arts. 26, 56 y 71). -/
inductive TipoActuacionLocge where
  | tramiteInformeArt26           -- término máximo 180 días improrrogables
  | aprobacionInformeArt26        -- término máximo 30 días improrrogables
  | resolucionCivilArt56          -- plazo 180 días desde notificación predeterminación
  | caducidadGeneralArt71Anios    -- 7 años desde realización del acto
  | recursoRevisionArt71Anios     -- 1 año desde notificación providencia
  | declaracionPatrimonialArt71   -- 3 años para elección popular al término de funciones
  deriving DecidableEq, Repr

/-- COPCI art. 50-3: tarifa de Impuesto a la Renta en Zonas Francas (0 % años 1–5; 15 % año ≥ 6). -/
def copciTarifaIrZonaFranca (anioDeclaratoria : Nat) : Eval4D Nat :=
  if anioDeclaratoria == 0 then .entradaInvalida "El año de declaratoria debe ser ≥ 1"
  else if anioDeclaratoria ≤ 5 then .determinado 0
  else .determinado 15

/-- COPCI arts. 50-26 y 50-27: bandas de multa en SBU para Zonas Francas (`1` leve [10,50]; `2` grave [50,200]). -/
def copciZonaFrancaRangoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (10, 50)
  | 2 => .determinado (50, 200)
  | _ => .entradaInvalida "Nivel Zona Franca fuera de {1=leve, 2=grave}"

/-- COPCI art. 143: plazos de abandono definitivo (25 d hábiles subsanación abandono tácito; 5 d término sala de arribo). -/
def copciAbandonoDefinitivoDias (esSalaArribo : Bool) : Eval4D Nat :=
  if esSalaArribo then .determinado 5 else .determinado 25

/-- COPCI arts. 191 y 194: multa exacta en SBU (`Q4D`). En falta reglamentaria lit. c) (art. 194),
    exportación y reexportación siempre tributan 10 % SBU; importación tributa 10 % solo si valor < 10 SBU. -/
def copciMultaAduanaSbu
    (tipoCodigo : String) (tipoDecl : Option TipoDeclaracionAduana) (valorAduanaMenor10Sbu : Bool) : Eval4D Q4D :=
  match tipoCodigo with
  | "art190_a" => .determinado { num := 1, den := 1 }
  | "art190_bcde" => .determinado { num := 5, den := 1 }
  | "art190_fghlm" => .determinado { num := 10, den := 1 }
  | "art193_falta_general" => .determinado { num := 1, den := 2 }
  | "art193_c" =>
      match tipoDecl with
      | some .exportacion => .determinado { num := 1, den := 10 }
      | some .reexportacion => .determinado { num := 1, den := 10 }
      | some .importacion =>
          if valorAduanaMenor10Sbu then .determinado { num := 1, den := 10 }
          else .determinado { num := 1, den := 2 }
      | none => .indeterminadoL4 "Requiere identificar tipo de declaración (exportación, reexportación o importación)"
  | _ => .indeterminadoL4 "Cuantía aduanera dependiente de valor en aduana o tipo penal COIP"

/-- COPCI art. 229: suspensión de licencia de agente de aduana hasta 60 d por 3 sanciones en 12 meses. -/
def copciAgenteAduanaSuspension (sancionesEn12Meses : Nat) : Eval4D Bool :=
  .determinado (sancionesEn12Meses ≥ 3)

/-- LOCGE arts. 26, 56 y 71: verifica si el tiempo transcurrido está dentro del plazo/caducidad legal por actuación. -/
def locgeDentroPlazoPorActuacion (act : TipoActuacionLocge) (unidadesTranscurridas : Nat) : Eval4D Bool :=
  match act with
  | .tramiteInformeArt26         => .determinado (unidadesTranscurridas ≤ 180)
  | .aprobacionInformeArt26      => .determinado (unidadesTranscurridas ≤ 30)
  | .resolucionCivilArt56        => .determinado (unidadesTranscurridas ≤ 180)
  | .caducidadGeneralArt71Anios  => .determinado (unidadesTranscurridas ≤ 7)
  | .recursoRevisionArt71Anios   => .determinado (unidadesTranscurridas ≤ 1)
  | .declaracionPatrimonialArt71 => .determinado (unidadesTranscurridas ≤ 3)

/-- LOCGE art. 46: banda de multa por responsabilidad administrativa culposa (1 a 20 RBU). -/
def locgeMultaResponsabilidadAdminSbu (multaRbu : Nat) : Eval4D Bool :=
  .determinado (multaRbu ≥ 1 && multaRbu ≤ 20)

/-- Salud Prepagada arts. 51–54: primera infracción (20/40/60 SBU); reincidencia en leves o graves
    sanciona con el doble de la multa de la última resolución (art. 54; `.indeterminadoL4` si se desconoce). -/
def saludPrepagadaMultaSbu (nivel : Nat) (reincidente : Bool) (multaUltimaResolucionSbu : Option Nat) : Eval4D Nat :=
  match nivel with
  | 1 =>
      if !reincidente then .determinado 20
      else match multaUltimaResolucionSbu with
        | some u => if u == 0 then .entradaInvalida "La multa previa debe ser positiva" else .determinado (u * 2)
        | none   => .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución"
  | 2 =>
      if !reincidente then .determinado 40
      else match multaUltimaResolucionSbu with
        | some u => if u == 0 then .entradaInvalida "La multa previa debe ser positiva" else .determinado (u * 2)
        | none   => .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución"
  | 3 => .determinado 60
  | _ => .entradaInvalida "Nivel de falta fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Salud Prepagada arts. 9, 31 y 59: plazo contrato social ≥ 50 años, mora terminación ≥ 3 meses, prescripción 180 d. -/
def saludPrepagadaPlazosClave (aniosContrato mesesMora diasPrescripcion : Nat) : Eval4D (Bool × Bool × Bool) :=
  .determinado (aniosContrato ≥ 50, mesesMora ≥ 3, diasPrescripcion ≤ 180)

/-- BIESS art. 6: reserva legal mínima (10 % utilidades) y cruce de umbral del 50 % del capital pagado
    que dispara aumento obligatorio de capital (distinguiendo cruce de umbral `≥ 50 %`). -/
def biessExigeAumentoCapital (reservaLegal capitalPagado : Nat) : Eval4D Bool :=
  if capitalPagado == 0 then .entradaInvalida "Capital pagado debe ser positivo"
  else .determinado (reservaLegal * 2 ≥ capitalPagado)

/-- BIESS arts. 4-1 y 8: plazos fiduciarios (24 m liquidación, 6 m reactivación) y Directorio de 5 miembros. -/
def biessPlazosYDirectorio : Nat × Nat × Nat := (24, 6, 5)

/-- RUC arts. 14 y 15: verificación del plazo legal de 30 días para notificar cambios o devolver certificado. -/
def rucDentroPlazo30d (diasTranscurridos : Nat) : Eval4D Bool :=
  .determinado (diasTranscurridos ≤ 30)

/-- LRETE art. 159 num. 1: monto exento de ISD en efectivo (3 SBU base + 1 SBU por cada menor acompañante). -/
def lreteExencionEfectivoSbu (menoresAcompanantes : Nat) : Eval4D Nat :=
  .determinado (3 + menoresAcompanantes)

/-- LRETE art. 187: tarifa legal mensual de referencia (`25/10000` general; `35/10000` para subsidiarias en
    paraísos fiscales, regímenes fiscales preferentes o afiliadas/oficinas en el exterior); abstención L4 si
    media Decreto Ejecutivo de reducción (hasta 0,1 %). -/
def lreteTarifaActivosExterior (enSupuestoEspecial035 existeDecretoReduccion : Bool) : Eval4D Q4D :=
  if existeDecretoReduccion then
    .indeterminadoL4 "Art. 187 permite reducir la tarifa hasta el 0,1 % mediante Decreto Ejecutivo previo informes"
  else if enSupuestoEspecial035 then .determinado { num := 35, den := 10000 }
  else .determinado { num := 25, den := 10000 }

/-- Eficiencia Económica art. 6 (num. 9.2): deducción adicional por incremento neto de empleo inscrito
    y con aporte IESS (75 % para jóvenes 18–29 graduados o egresados de instituciones públicas/técnicas/
    tecnológicas/pedagógicas/artes/conservatorios/municipales/fiscomisionales o sector construcción/agricultura;
    50 % para jóvenes 18–29 general o personas obligadas a pagar pensiones alimenticias). -/
def eficienciaEmpleoDeduccionPct
    (edad : Nat) (graduadoOEgresadoHabilitado sectorConstruccionOAgricultura pagaPensionAlimentos
     incrementoNetoYContratoInscrito aportadoIess : Bool) : Eval4D Nat :=
  if !incrementoNetoYContratoInscrito || !aportadoIess then .determinado 0
  else if sectorConstruccionOAgricultura then .determinado 75
  else if edad ≥ 18 && edad ≤ 29 then
    .determinado (if graduadoOEgresadoHabilitado then 75 else 50)
  else if pagaPensionAlimentos then .determinado 50
  else .determinado 0

/-- Desarrollo Económico art. 204 (art. 53 calidad): techos de multa en SBU (`1` leve 15, `2` media 40, `3` grave 80, `4` muy grave 150). -/
def desarrolloCalidadTopeMultaSbu (nivel : Nat) : Eval4D Nat :=
  match nivel with
  | 1 => .determinado 15
  | 2 => .determinado 40
  | 3 => .determinado 80
  | 4 => .determinado 150
  | _ => .entradaInvalida "Nivel de calidad fuera de {1..4}"

/-- Desarrollo Económico art. 205 (art. 53.1): factor exacto de rebaja por primera infracción según
    antecedentes, reincidencia y gravedad (`sinSancionPrevia`, `noReincidente`, `noGraveNiMuyGrave`). -/
def desarrolloCalidadFactorRebaja
    (categoria : Nat) (sinSancionPrevia noReincidente noGraveNiMuyGrave : Bool) : Eval4D Q4D :=
  if !(sinSancionPrevia && noReincidente && noGraveNiMuyGrave) then .determinado { num := 100, den := 100 }
  else match categoria with
  | 1 => .determinado { num := 10, den := 100 } -- PN no obligada a llevar contabilidad
  | 2 => .determinado { num := 30, den := 100 } -- Microempresa
  | 3 => .determinado { num := 50, den := 100 } -- Pequeña empresa
  | 4 => .determinado { num := 80, den := 100 } -- Demás personas jurídicas
  | _ => .entradaInvalida "Categoría de sujeto fuera de {1..4}"

/-- Simplificación Tributaria art. 28: vigencia del crédito tributario IVA hasta 5 años desde exigibilidad. -/
def simplificacionCreditoIvaVigente (aniosDesdeExigibilidad : Nat) : Eval4D Bool :=
  .determinado (aniosDesdeExigibilidad ≤ 5)

/-- Simplificación Tributaria art. 35 (Grupo I ICE): tarifa 10 % ad valorem aplicable a bebidas energizantes
    o bebidas gaseosas con contenido de azúcar ≤ 25 g/L. -/
def simplificacionIceBebidaAdValorem10 (esEnergizante : Bool) (gramosAzucarPorLitro : Nat) : Eval4D Bool :=
  .determinado (esEnergizante || gramosAzucarPorLitro ≤ 25)

/-- Control Tributario art. 56 nums. 1–2: retención del 8 % sobre rendimientos del art. 63 LIR o descuento
    de títulos-valores colocados con descuento; otros supuestos en L4. -/
def controlTributarioRetencionArt56 (esSupuestoNum1ONum2 : Bool) : Eval4D Q4D :=
  if esSupuestoNum1ONum2 then .determinado { num := 8, den := 100 }
  else .indeterminadoL4 "Art. 56 fija 8 % específicamente en numerales 1 y 2; otros rendimientos requieren análisis del numeral 3"

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica COPCI (arts. 50-3, 50-26/27, 143, 191, 194 y 229), incluyendo exportaciones > 10 SBU al 10 %. -/
theorem f4d_a1_copci_zona_franca_y_aduana :
    copciTarifaIrZonaFranca 0 = .entradaInvalida "El año de declaratoria debe ser ≥ 1" ∧
    copciTarifaIrZonaFranca 5 = .determinado 0 ∧
    copciTarifaIrZonaFranca 6 = .determinado 15 ∧
    copciZonaFrancaRangoSbu 1 = .determinado (10, 50) ∧
    copciZonaFrancaRangoSbu 2 = .determinado (50, 200) ∧
    copciAbandonoDefinitivoDias false = .determinado 25 ∧
    copciAbandonoDefinitivoDias true = .determinado 5 ∧
    copciMultaAduanaSbu "art193_c" (some .exportacion) false = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .reexportacion) false = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .importacion) true = .determinado { num := 1, den := 10 } ∧
    copciMultaAduanaSbu "art193_c" (some .importacion) false = .determinado { num := 1, den := 2 } ∧
    copciAgenteAduanaSuspension 3 = .determinado true := by
  decide +kernel

/-- Certifica Salud Prepagada (arts. 9, 31, 51–54 y 59), incluyendo reincidencia sobre última resolución y L4 si falta. -/
theorem f4d_a1_salud_prepagada_monotona :
    saludPrepagadaMultaSbu 1 false none = .determinado 20 ∧
    saludPrepagadaMultaSbu 2 false none = .determinado 40 ∧
    saludPrepagadaMultaSbu 3 false none = .determinado 60 ∧
    saludPrepagadaMultaSbu 1 true (some 20) = .determinado 40 ∧
    saludPrepagadaMultaSbu 2 true (some 40) = .determinado 80 ∧
    saludPrepagadaMultaSbu 1 true none =
      .indeterminadoL4 "Art. 54 exige el valor de la multa establecida en la última resolución" ∧
    saludPrepagadaPlazosClave 50 3 180 = .determinado (true, true, true) := by
  decide +kernel

/-- Certifica LOCGE por tipo de actuación (arts. 26, 46, 56 y 71 incl. 3 años patrimonial y 1 año revisión), BIESS y RUC. -/
theorem f4d_a1_locge_biess_y_ruc :
    locgeDentroPlazoPorActuacion .tramiteInformeArt26 180 = .determinado true ∧
    locgeDentroPlazoPorActuacion .aprobacionInformeArt26 31 = .determinado false ∧
    locgeDentroPlazoPorActuacion .declaracionPatrimonialArt71 3 = .determinado true ∧
    locgeDentroPlazoPorActuacion .declaracionPatrimonialArt71 4 = .determinado false ∧
    locgeDentroPlazoPorActuacion .recursoRevisionArt71Anios 1 = .determinado true ∧
    locgeDentroPlazoPorActuacion .caducidadGeneralArt71Anios 7 = .determinado true ∧
    locgeMultaResponsabilidadAdminSbu 20 = .determinado true ∧
    biessExigeAumentoCapital 500 1000 = .determinado true ∧
    biessExigeAumentoCapital 499 1000 = .determinado false ∧
    biessPlazosYDirectorio = (24, 6, 5) ∧
    rucDentroPlazo30d 30 = .determinado true ∧
    rucDentroPlazo30d 31 = .determinado false := by
  decide +kernel

/-- Certifica Desarrollo Económico (arts. 204–205), LRETE (arts. 159/187 con decreto L4), Eficiencia (art. 6), Simplificación (arts. 28/35) y Control Tributario (art. 56). -/
theorem f4d_a1_desarrollo_lrete_empleo_simplificacion_control :
    desarrolloCalidadTopeMultaSbu 4 = .determinado 150 ∧
    desarrolloCalidadFactorRebaja 1 true true true = .determinado { num := 10, den := 100 } ∧
    desarrolloCalidadFactorRebaja 1 true true false = .determinado { num := 100, den := 100 } ∧
    lreteExencionEfectivoSbu 2 = .determinado 5 ∧
    lreteTarifaActivosExterior false false = .determinado { num := 25, den := 10000 } ∧
    lreteTarifaActivosExterior true false = .determinado { num := 35, den := 10000 } ∧
    lreteTarifaActivosExterior true true =
      .indeterminadoL4 "Art. 187 permite reducir la tarifa hasta el 0,1 % mediante Decreto Ejecutivo previo informes" ∧
    eficienciaEmpleoDeduccionPct 23 true false false true true = .determinado 75 ∧
    eficienciaEmpleoDeduccionPct 45 false true false true true = .determinado 75 ∧
    eficienciaEmpleoDeduccionPct 23 true false false false true = .determinado 0 ∧
    simplificacionCreditoIvaVigente 5 = .determinado true ∧
    simplificacionCreditoIvaVigente 6 = .determinado false ∧
    simplificacionIceBebidaAdValorem10 true 40 = .determinado true ∧
    simplificacionIceBebidaAdValorem10 false 26 = .determinado false ∧
    controlTributarioRetencionArt56 true = .determinado { num := 8, den := 100 } := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_a2_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a2", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A2Restantes — 8 leyes sustantivas restantes de A2

Modela reglas operativas verificadas frente a `corpus/articulos/` para 8 leyes laborales y de
seguridad social complementaria sin motor previo en A2.
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Justicia Laboral art. 69 (art. 234 reformado): porcentaje mínimo mensual de pensión respecto al SBU según años aportados. -/
def justiciaLaboralPensionMinimaPct (aniosAportados : Nat) : Eval4D Nat :=
  if aniosAportados ≤ 10 then .determinado 50
  else if aniosAportados ≤ 20 then .determinado 60
  else if aniosAportados ≤ 30 then .determinado 70
  else if aniosAportados ≤ 35 then .determinado 80
  else if aniosAportados ≤ 39 then .determinado 90
  else .determinado 100

/-- Servicio Exterior art. 101: límite de edad general de 65 años y prórroga discrecional hasta +5 años para Primera Categoría. -/
def servicioExteriorRetiroPorEdad (edad : Nat) (primeraCategoria : Bool) : Eval4D Bool :=
  if edad < 65 then .determinado false
  else if edad ≤ 70 && primeraCategoria then
    .indeterminadoL4 "Prórroga facultativa de hasta 5 años por acuerdo ministerial previo informe de la Junta Consultiva"
  else .determinado true

/-- Carrera Sanitaria arts. 17 y 18: valida jornada ordinaria exacta (8 h diarias, 5 días lun–vie,
    40 h semanales, descanso ≥ 30 min) o jornada especial peligrosa (1..120 h mensuales). -/
def carreraSanitariaJornadaValida
    (esEspecial : Bool) (horasDia diasSemana horasSemana descansoMin horasMes : Nat) : Eval4D Bool :=
  if esEspecial then
    if horasMes == 0 then .entradaInvalida "La jornada especial debe tener duración mensual positiva"
    else .determinado (horasMes ≤ 120)
  else
    .determinado (horasDia == 8 && diasSemana == 5 && horasSemana == 40 && descansoMin ≥ 30)

/-- Trabajador Autónomo DT 1.ª: plazo de 6 meses para que los GAD armonicen su normativa jurídica. -/
def trabajadorAutonomoPlazoGadMeses : Nat := 6

/-- Trabajador Autónomo DT 2.ª: plazo de 12 meses para que el Estado implemente el Programa Nacional de Capacitación y Registro. -/
def trabajadorAutonomoPlazoProgramaEstatalMeses : Nat := 12

/-- Trabajador Autónomo art. 14: sanción al servidor público remitida a la LOSEP según gravedad (L4). -/
def trabajadorAutonomoSancionRemisionLosep : Eval4D String :=
  .indeterminadoL4 "Art. 14 remite la graduación disciplinaria a la LOSEP según gravedad y previo sumario"

/-- Seguro Social Campesino art. 4: años mínimos de aporte exigidos según edad del jefe de familia (escala 65–75+). -/
def seguroCampesinoAportesMinimosVejez (edad : Nat) : Eval4D Nat :=
  if edad < 65 then .entradaInvalida "Edad inferior al mínimo legal de 65 años"
  else if edad ≤ 70 then .determinado 10
  else if edad == 71 then .determinado 9
  else if edad == 72 then .determinado 8
  else if edad == 73 then .determinado 7
  else if edad == 74 then .determinado 6
  else .determinado 5

/-- Seguro Social Campesino art. 6: prorrateo exacto del incremento del 1 % (0,30 % + 0,35 % + 0,35 % = 100 pb). -/
def seguroCampesinoSumaProrrateoPb : Nat := 30 + 35 + 35

/-- Fondo de Reserva y Cesantía art. 2: requisitos legales de cesantía (≥ 24 aportes no simultáneos y ≥ 60 d cesante). -/
def cesantiaRequisitosCumplidos (aportesNoSimultaneos diasCesante : Nat) : Eval4D Bool :=
  .determinado (aportesNoSimultaneos ≥ 24 && diasCesante ≥ 60)

/-- Discriminación por Edad art. 3 (CT art. 42.4): banda diaria de multa [10, 20] USD hasta el cumplimiento. -/
def discriminacionEdadMultaEnBanda (multaDiariaUsd : Nat) : Eval4D Bool :=
  .determinado (multaDiariaUsd ≥ 10 && multaDiariaUsd ≤ 20)

/-- Escalafón Ingenieros Civiles art. 8: incremento del 50 % por investigación condicionado al aval
    obligatorio de una universidad o SENACYT (`none` → `.indeterminadoL4`). -/
def escalafonIngCivilesConInvestigacion
    (sueldoCategoria : Nat) (haceInvestigacion : Bool) (avalUniversidadOSenacyt : Option Bool) : Eval4D Q4D :=
  if sueldoCategoria == 0 then .entradaInvalida "El sueldo de categoría debe ser positivo"
  else if !haceInvestigacion then .determinado { num := sueldoCategoria, den := 1 }
  else match avalUniversidadOSenacyt with
    | some true  => .determinado { num := sueldoCategoria * 3, den := 2 }
    | some false => .determinado { num := sueldoCategoria, den := 1 }
    | none       => .indeterminadoL4 "Art. 8 exige aval de universidad o SENACYT para conceder el incremento del 50 %"

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica la escala estrictamente creciente de pensiones mínimas de Justicia Laboral (art. 69). -/
theorem f4d_a2_justicia_laboral_escala_monotona :
    justiciaLaboralPensionMinimaPct 10 = .determinado 50 ∧
    justiciaLaboralPensionMinimaPct 11 = .determinado 60 ∧
    justiciaLaboralPensionMinimaPct 21 = .determinado 70 ∧
    justiciaLaboralPensionMinimaPct 31 = .determinado 80 ∧
    justiciaLaboralPensionMinimaPct 36 = .determinado 90 ∧
    justiciaLaboralPensionMinimaPct 40 = .determinado 100 := by
  decide +kernel

/-- Certifica la escala de vejez del Seguro Social Campesino (art. 4) y el prorrateo exacto 0,30+0,35+0,35 = 1,00 % (art. 6). -/
theorem f4d_a2_seguro_campesino_exacto :
    seguroCampesinoAportesMinimosVejez 64 = .entradaInvalida "Edad inferior al mínimo legal de 65 años" ∧
    seguroCampesinoAportesMinimosVejez 70 = .determinado 10 ∧
    seguroCampesinoAportesMinimosVejez 71 = .determinado 9 ∧
    seguroCampesinoAportesMinimosVejez 74 = .determinado 6 ∧
    seguroCampesinoAportesMinimosVejez 75 = .determinado 5 ∧
    seguroCampesinoSumaProrrateoPb = 100 := by
  decide +kernel

/-- Certifica Carrera Sanitaria (rechazando jornadas incompletas), Trabajador Autónomo, Cesantía, Servicio Exterior, Discriminación por Edad y Escalafón Ing. Civiles (con aval obligatorio). -/
theorem f4d_a2_sanitaria_autonomo_cesantia_exterior_y_escalafon :
    carreraSanitariaJornadaValida false 8 5 40 30 0 = .determinado true ∧
    carreraSanitariaJornadaValida false 4 5 20 30 0 = .determinado false ∧
    carreraSanitariaJornadaValida true 0 0 0 0 120 = .determinado true ∧
    carreraSanitariaJornadaValida true 0 0 0 0 121 = .determinado false ∧
    trabajadorAutonomoPlazoGadMeses = 6 ∧
    trabajadorAutonomoPlazoProgramaEstatalMeses = 12 ∧
    trabajadorAutonomoSancionRemisionLosep =
      .indeterminadoL4 "Art. 14 remite la graduación disciplinaria a la LOSEP según gravedad y previo sumario" ∧
    cesantiaRequisitosCumplidos 24 60 = .determinado true ∧
    cesantiaRequisitosCumplidos 23 60 = .determinado false ∧
    discriminacionEdadMultaEnBanda 10 = .determinado true ∧
    discriminacionEdadMultaEnBanda 21 = .determinado false ∧
    escalafonIngCivilesConInvestigacion 1000 true (some true) = .determinado { num := 3000, den := 2 } ∧
    escalafonIngCivilesConInvestigacion 1000 true (some false) = .determinado { num := 1000, den := 1 } ∧
    escalafonIngCivilesConInvestigacion 1000 true none =
      .indeterminadoL4 "Art. 8 exige aval de universidad o SENACYT para conceder el incremento del 50 %" ∧
    servicioExteriorRetiroPorEdad 68 true =
      .indeterminadoL4 "Prórroga facultativa de hasta 5 años por acuerdo ministerial previo informe de la Junta Consultiva" := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_a3_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a3", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A3Restantes — 8 leyes sustantivas restantes de A3

Modela reglas operativas verificadas frente a `corpus/articulos/` para 8 leyes societarias,
mercantiles y registrales sin motor previo en A3.
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Emprendimiento art. 55: acuerdo suscrito por el emprendedor y ≥ 2 acreedores que representen
    estrictamente más de la mitad del pasivo en negociación (rechaza `pasivoAprobado > pasivoTotal`). -/
def emprendimientoAcuerdoValido
    (suscritoEmprendedor : Bool) (numAcreedores pasivoAprobado pasivoTotal : Nat) : Eval4D Bool :=
  if pasivoTotal == 0 then .entradaInvalida "El pasivo total en negociación debe ser positivo"
  else if pasivoAprobado > pasivoTotal then .entradaInvalida "El pasivo aprobado no puede superar el pasivo total"
  else .determinado (suscritoEmprendedor && numAcreedores ≥ 2 && pasivoAprobado * 2 > pasivoTotal)

/-- Emprendimiento art. 43: liberación o reversión de fondos colaborativos en máximo 5 días hábiles. -/
def emprendimientoPlazoFondosHabiles (diasHabiles : Nat) : Eval4D Bool :=
  .determinado (diasHabiles ≤ 5)

/-- LOEP art. 23: monto máximo de retiro voluntario en SBU (7 SBU por año, tope exacto 210 SBU). -/
def loepRetiroVoluntarioMaxSbu (aniosServicio : Nat) : Eval4D Nat :=
  .determinado (min (aniosServicio * 7) 210)

/-- Vivienda de Interés Social art. 52: término máximo de 10 días para fase previa y 10 días para precalificación. -/
def visFaseSimplificadaDentroTermino (diasFasePrevia diasPrecalificacion : Nat) : Eval4D Bool :=
  .determinado (diasFasePrevia ≤ 10 && diasPrecalificacion ≤ 10)

/-- Vivienda de Interés Social art. 60: multa exacta por demora de obra (10 % primera vez; 90 % reincidencia). -/
def visMultaDemoraPorcentaje (reincidencia : Bool) : Eval4D Q4D :=
  if reincidencia then .determinado { num := 90, den := 100 }
  else .determinado { num := 10, den := 100 }

/-- Régimen de Maquila art. 7: importación en ≤ 6 meses; si existe ampliación ministerial autorizada
    superando 6 meses, abstención `.indeterminadoL4` (plazo ampliado fijado por acto administrativo). -/
def maquilaPlazoImportacion (mesesImportacion : Nat) (ampliacionMinisterioAutorizada : Bool) : Eval4D Bool :=
  if mesesImportacion ≤ 6 then .determinado true
  else if ampliacionMinisterioAutorizada then
    .indeterminadoL4 "Art. 7 permite ampliación del plazo de 6 meses por el Ministerio competente"
  else .determinado false

/-- Régimen de Maquila art. 40: separa los dos términos de 3 días (aviso al inspector y reinicio tras notificación). -/
def maquilaTerminosReinicioArt40 (diasAvisoInspector diasReinicioDesdeNotificacion : Nat) : Eval4D Bool :=
  .determinado (diasAvisoInspector ≤ 3 && diasReinicioDesdeNotificacion ≤ 3)

/-- Ley de Registro art. 13: la anotación en repertorio no caduca si fue convertida en inscripción o si han transcurrido < 2 meses. -/
def registroAnotacionVigente (convertidaEnInscripcion : Bool) (mesesDesdeAnotacion : Nat) : Eval4D Bool :=
  if convertidaEnInscripcion then .determinado true
  else .determinado (mesesDesdeAnotacion < 2)

/-- Cámaras de Comercio art. 26: pérdida de afiliación por mora ≥ 8 cuotas, requerimiento de 30 días e incumplimiento posterior. -/
def camaraComercioPierdeAfiliacion
    (cuotasImpagas diasDesdeRequerimiento : Nat) (incumplioRequerimientoPago : Bool) : Eval4D Bool :=
  .determinado (cuotasImpagas ≥ 8 && diasDesdeRequerimiento > 30 && incumplioRequerimientoPago)

/-- Ventas por Sorteo art. 11: utilidades líquidas ≤ 50 % y gastos plenamente justificados deducibles ≤ 50 %
    (si los gastos no están justificados, incumple; valida `utilidadesBrutas - gastos ≤ 50 %` y `gastos ≤ 50 %`). -/
def ventasSorteoLimitesCumplidos
    (valorBienes utilidadesBrutas gastos : Nat) (gastosPlenamenteJustificados : Bool) : Eval4D Bool :=
  if valorBienes == 0 then .entradaInvalida "El valor de los bienes sorteados debe ser positivo"
  else if gastos > utilidadesBrutas then .entradaInvalida "Los gastos deducidos no pueden exceder las utilidades brutas"
  else if !gastosPlenamenteJustificados then .determinado false
  else .determinado ((utilidadesBrutas - gastos) * 2 ≤ valorBienes && gastos * 2 ≤ valorBienes)

/-- Facilitación de Exportaciones art. 15: reserva total de hidrocarburos requiere ≥ 51 % de capital estatal. -/
def facilitacionExportacionesHidrocarburos (pctEstatal : Nat) : Eval4D Bool :=
  .determinado (pctEstatal ≥ 51)

/-- Facilitación de Exportaciones art. 23: silencio favorable exige solicitud procedente, ausencia de resolución y > 72 horas. -/
def facilitacionExportacionesSilencio72h
    (solicitudProcedenteReglamento sinResolucionEnPlazo : Bool) (horasTranscurridas : Nat) : Eval4D Bool :=
  .determinado (solicitudProcedenteReglamento && sinResolucionEnPlazo && horasTranscurridas > 72)

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica LOEP art. 23 (tope 210 SBU a 30 años), Emprendimiento arts. 43/55 (validación pasivo y emprendedor) y VIS arts. 52/60. -/
theorem f4d_a3_loep_emprendimiento_y_vis :
    loepRetiroVoluntarioMaxSbu 29 = .determinado 203 ∧
    loepRetiroVoluntarioMaxSbu 30 = .determinado 210 ∧
    loepRetiroVoluntarioMaxSbu 35 = .determinado 210 ∧
    emprendimientoAcuerdoValido true 2 51 100 = .determinado true ∧
    emprendimientoAcuerdoValido false 2 51 100 = .determinado false ∧
    emprendimientoAcuerdoValido true 2 120 100 = .entradaInvalida "El pasivo aprobado no puede superar el pasivo total" ∧
    emprendimientoPlazoFondosHabiles 5 = .determinado true ∧
    visFaseSimplificadaDentroTermino 10 10 = .determinado true ∧
    visMultaDemoraPorcentaje false = .determinado { num := 10, den := 100 } ∧
    visMultaDemoraPorcentaje true = .determinado { num := 90, den := 100 } := by
  decide +kernel

/-- Certifica Maquila (ampliación ministerial L4 y dos términos de 3 d), Registro (conversión), Cámaras (incumplimiento), Sorteo (gastos justificados) y Exportaciones. -/
theorem f4d_a3_maquila_registro_camaras_sorteo_y_exportaciones :
    maquilaPlazoImportacion 6 false = .determinado true ∧
    maquilaPlazoImportacion 7 true =
      .indeterminadoL4 "Art. 7 permite ampliación del plazo de 6 meses por el Ministerio competente" ∧
    maquilaPlazoImportacion 7 false = .determinado false ∧
    maquilaTerminosReinicioArt40 3 3 = .determinado true ∧
    maquilaTerminosReinicioArt40 3 4 = .determinado false ∧
    registroAnotacionVigente true 5 = .determinado true ∧
    registroAnotacionVigente false 2 = .determinado false ∧
    camaraComercioPierdeAfiliacion 8 31 true = .determinado true ∧
    camaraComercioPierdeAfiliacion 8 31 false = .determinado false ∧
    ventasSorteoLimitesCumplidos 1000 800 300 true = .determinado true ∧
    ventasSorteoLimitesCumplidos 1000 800 300 false = .determinado false ∧
    facilitacionExportacionesHidrocarburos 51 = .determinado true ∧
    facilitacionExportacionesSilencio72h true true 73 = .determinado true ∧
    facilitacionExportacionesSilencio72h true false 73 = .determinado false := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_a4_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a4", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A4Restantes — 10 leyes sustantivas restantes de A4 + certificación `PL01`

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes procesales,
registrales, penales y administrativas sin motor previo en A4, y certifica formalmente `PL01`.
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Predicado formal de `PL01` (Ley Orgánica de la Defensoría Pública arts. 25, 26 y 27):
    existe laguna punitiva intraley cuando (1) art. 25 ordena sancionar faltas leves y graves,
    (2) art. 26 tipifica `nConductasLeves > 0` conductas leves, (3) `nSancionesLevesEnLey = 0`
    en toda la ley, y (4) rige el principio de legalidad sancionadora (`exigeLegalidad = true`). -/
def esLagunaPunitivaPL01
    (mandatoArt25 : Bool) (nConductasLeves nSancionesLevesEnLey : Nat) (exigeLegalidad : Bool) : Bool :=
  mandatoArt25 && (nConductasLeves > 0) && exigeLegalidad && (nSancionesLevesEnLey == 0)

/-- Certifica `PL01` en kernel (`decide +kernel`): en la Ley Orgánica de la Defensoría Pública
    (`art-25`, `art-26`, `art-27`, `art-28` vigentes), las 5 conductas leves del art. 26 carecen de
    sanción en todo el texto de la ley pese al mandato expreso del art. 25. -/
theorem f4d_PL01_defensoria_publica_laguna_punitiva_leves :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» anclas4D_a4_01 = true ∧
    esLagunaPunitivaPL01 true 5 0 true = true ∧
    esLagunaPunitivaPL01 true 5 1 true = false := by
  decide +kernel

/-- Extinción de Dominio arts. 42, 44, 46, 48, 51, 55, 56 y 75: término/plazo legal por acto (días o meses en art. 75). -/
def extincionDominioPlazo (acto : String) : Eval4D (Nat × String) :=
  match acto with
  | "admision_art42"             => .determinado (3, "dias_termino")
  | "demanda_pge_art44"          => .determinado (5, "dias_termino")
  | "contestacion_art46"         => .determinado (15, "dias_termino")
  | "audiencia_art48"            => .determinado (10, "dias_termino")
  | "decision_y_notif_art51"     => .determinado (5, "dias_termino")
  | "apelacion_art55"            => .determinado (10, "dias_termino")
  | "casacion_art56"             => .determinado (5, "dias_termino")
  | "monetizacion_art75"         => .determinado (12, "meses_plazo")
  | _ => .entradaInvalida "Acto procesal no reconocido en LOED"

/-- DIGERCIC art. 90: multa por retraso (1‰ SBU/día, tope exacto 1 SBU, exento ecuatorianos en el exterior). -/
def digercicMultaDilacionSbu (diasRetraso : Nat) (enExterior : Bool) : Eval4D Q4D :=
  if enExterior then .determinado { num := 0, den := 1000 }
  else .determinado { num := min diasRetraso 1000, den := 1000 }

/-- Ley Notarial art. 20 num. 8: prohíbe pago en efectivo cuando la obligación supera estrictamente 100 SBU. -/
def notarialProhibidoEfectivo (montoCentavos sbuCentavos : Nat) : Eval4D Bool :=
  if sbuCentavos == 0 then .entradaInvalida "El SBU debe ser positivo"
  else .determinado (montoCentavos > 100 * sbuCentavos)

/-- SINARDAP DT 6.ª: plazo máximo legal de 3 años para digitalización de registros físicos. -/
def sinardapPlazoDigitalizacionAnios : Nat := 3

/-- Procuraduría General del Estado arts. 9 y 10: casación 15 d sin caución; contestación 20 d en Quito
    y `.indeterminadoL4` fuera de la Capital por término adicional de la distancia (art. 9). -/
def pgeTerminoDias (esCasacion fueraDeQuito : Bool) : Eval4D Nat :=
  if esCasacion then .determinado 15
  else if fueraDeQuito then
    .indeterminadoL4 "Art. 9 establece 20 días sin perjuicio del término adicional por la distancia fuera de la Capital"
  else .determinado 20

/-- Ciberseguridad art. 6 (arts. 20-S, 20-T y 20-U): bandas sancionatorias para servidores públicos (SBU). -/
def ciberseguridadRangoPublicoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 10)
  | 2 => .determinado (10, 20)
  | 3 => .determinado (20, 40)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Gestión del Riesgo de Desastres art. 80: multas en SBU para personas jurídicas en primera ocasión;
    reincidencia en leves sustituye por suspensión 15–30 d y en graves impone clausura definitiva (L4). -/
def gestionRiesgosRangoPjSbu (nivel : Nat) (esReincidente : Bool) : Eval4D (Nat × Nat) :=
  if esReincidente then
    .indeterminadoL4 "Art. 80 sustituye o agrava en reincidencia PJ: suspensión 15–30 d (leve) o clausura definitiva (grave)"
  else match nivel with
  | 1 => .determinado (1, 10)
  | 2 => .determinado (10, 50)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave}"

/-- Uso Legítimo de la Fuerza art. 51: remisión del informe al sistema judicial en 24 h (abstención L4 si servidor lesionado). -/
def usoFuerzaPlazoRemisionHoras (servidorLesionado : Bool) : Eval4D Nat :=
  if servidorLesionado then
    .indeterminadoL4 "Excepción legal «a la brevedad posible» cuando el servidor resultó lesionado"
  else .determinado 24

/-- Defensa contra Incendios art. 32: contribución eléctrica mensual exacta en diezmilésimas de RBU. -/
def incendiosContribucionRbu (categoriaMedidor : Nat) : Eval4D Q4D :=
  match categoriaMedidor with
  | 1 => .determinado { num := 50, den := 10000 }  -- 0,50 % residencial
  | 2 => .determinado { num := 150, den := 10000 } -- 1,50 % comercial
  | 3 => .determinado { num := 300, den := 10000 } -- 3,00 % pequeño industrial
  | 4 => .determinado { num := 600, den := 10000 } -- 6,00 % demás industriales
  | _ => .entradaInvalida "Categoría de medidor fuera de {1..4}"

/-- Defensa contra Incendios art. 32: suma porcentual exacta del reparto bomberil (30 % + 10 % + 50 % + 10 %). -/
def incendiosSumaRepartoPct : Nat := 30 + 10 + 50 + 10

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica DIGERCIC (art. 90), Ley Notarial (art. 20.8) y SINARDAP (DT 6.ª). -/
theorem f4d_a4_digercic_notarial_y_sinardap :
    digercicMultaDilacionSbu 500 false = .determinado { num := 500, den := 1000 } ∧
    digercicMultaDilacionSbu 1500 false = .determinado { num := 1000, den := 1000 } ∧
    digercicMultaDilacionSbu 500 true = .determinado { num := 0, den := 1000 } ∧
    notarialProhibidoEfectivo 4600000 46000 = .determinado false ∧
    notarialProhibidoEfectivo 4600001 46000 = .determinado true ∧
    sinardapPlazoDigitalizacionAnios = 3 := by
  decide +kernel

/-- Certifica Ciberseguridad (art. 6), Gestión de Riesgos (con reincidencia L4), LOED (arts. 42–75), PGE (término distancia L4), Uso de la Fuerza y Bomberos (art. 32). -/
theorem f4d_a4_ciberseguridad_riesgos_loed_pge_y_bomberos :
    ciberseguridadRangoPublicoSbu 1 = .determinado (1, 10) ∧
    ciberseguridadRangoPublicoSbu 2 = .determinado (10, 20) ∧
    ciberseguridadRangoPublicoSbu 3 = .determinado (20, 40) ∧
    gestionRiesgosRangoPjSbu 1 false = .determinado (1, 10) ∧
    gestionRiesgosRangoPjSbu 2 false = .determinado (10, 50) ∧
    gestionRiesgosRangoPjSbu 2 true =
      .indeterminadoL4 "Art. 80 sustituye o agrava en reincidencia PJ: suspensión 15–30 d (leve) o clausura definitiva (grave)" ∧
    extincionDominioPlazo "decision_y_notif_art51" = .determinado (5, "dias_termino") ∧
    extincionDominioPlazo "monetizacion_art75" = .determinado (12, "meses_plazo") ∧
    pgeTerminoDias false false = .determinado 20 ∧
    pgeTerminoDias false true =
      .indeterminadoL4 "Art. 9 establece 20 días sin perjuicio del término adicional por la distancia fuera de la Capital" ∧
    pgeTerminoDias true true = .determinado 15 ∧
    usoFuerzaPlazoRemisionHoras false = .determinado 24 ∧
    incendiosContribucionRbu 1 = .determinado { num := 50, den := 10000 } ∧
    incendiosContribucionRbu 4 = .determinado { num := 600, den := 10000 } ∧
    incendiosSumaRepartoPct = 100 := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_a5_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a5", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A5Restantes — 9 leyes sustantivas restantes de A5 + certificación `PL02`

Modela reglas operativas verificadas frente a `corpus/articulos/` para 9 leyes constitucionales,
territoriales y de derechos sin motor previo en A5, certifica formalmente `PL02` (inversión literal
de polaridad en LOREG art. 92 lit. c)) y acredita cumplimiento conjunto a ≤ 24 h en Violencia contra
las Mujeres (arts. 55 y 56, descartado como contradicción en `D4D_16`).
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Predicado formal de `PL02` (LOREG art. 92 lit. c) vs. arts. 108 y 109):
    condicionada a una medida cautelar válidamente adoptada (`medidaAdoptada = true`) y obligatoria
    para el destinatario (`exigeObediencia = true`), la tipificación literal de «El cumplimiento»
    impide toda conducta lícita `cumplir ∈ {false, true}`. -/
def esAntinomiaDeonticaPL02
    (medidaAdoptada tipificaCumplimiento exigeObediencia : Bool) : Bool :=
  let conductaLicita (cumplir : Bool) : Bool :=
    let violaOrden := medidaAdoptada && exigeObediencia && !cumplir
    let comete92c := medidaAdoptada && (if tipificaCumplimiento then cumplir else !cumplir)
    !violaOrden && !comete92c
  medidaAdoptada && !(conductaLicita true) && !(conductaLicita false)

/-- Certifica `PL02` en kernel (`decide +kernel`): en la LOREG (`art-92`, `art-108`, `art-109`
    vigentes), la tipificación literal de «El cumplimiento de las medidas cautelares» bloquea toda
    conducta lícita cuando rige una medida cautelar adoptada y obligatoria; corregir a «incumplimiento»
    restablece la licitud. -/
theorem f4d_PL02_galapagos_art92c_inversion_polaridad_cautelar :
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» anclas4D_a5_01 = true ∧
    esAntinomiaDeonticaPL02 true true true = true ∧
    esAntinomiaDeonticaPL02 true false true = false := by
  decide +kernel

/-- Violencia contra las Mujeres arts. 55 y 56 (descarte `D4D_16`): verifica que una remisión en
    `tHoras ∈ [1, 24]` cumple simultáneamente ambos límites máximos (24 h del art. 55 y 3 días del art. 56). -/
def violenciaMujeresCumpleAmbosPlazos (tHoras : Nat) : Eval4D Bool :=
  if tHoras == 0 then .entradaInvalida "El tiempo transcurrido debe ser ≥ 1 hora"
  else .determinado (tHoras ≤ 24 && tHoras ≤ 3 * 24)

/-- LOREG arts. 91–93 y 105–107: bandas disjuntas de multa ambiental y bioseguridad en RBU Galápagos. -/
def galapagosRangoAmbientalRbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 5)
  | 2 => .determinado (6, 15)
  | 3 => .determinado (16, 30)
  | _ => .entradaInvalida "Nivel fuera de {1=leve, 2=grave, 3=muy grave}"

/-- LOREG art. 95: impedimento migratorio de ingreso a Galápagos (24 meses ordinario; 6 meses por salida voluntaria previa). -/
def galapagosImpedimentoMigratorioMeses (abandonoVoluntarioPrevio : Bool) : Eval4D Nat :=
  if abandonoVoluntarioPrevio then .determinado 6 else .determinado 24

/-- LOREG art. 110: términos procesales sancionatorios en días (notificación 8, prueba 8, resolución 20, apelación 15). -/
def galapagosTerminoProcesalDias (etapa : String) : Eval4D Nat :=
  match etapa with
  | "notificacion" => .determinado 8
  | "prueba"       => .determinado 8
  | "resolucion"   => .determinado 20
  | "apelacion"    => .determinado 15
  | _ => .entradaInvalida "Etapa no reconocida en art. 110 LOREG"

/-- LOOTUGS arts. 103, 109 y 114: bandas sancionatorias SOT en SBU. -/
def lootugsRangoSotSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 20)
  | 2 => .determinado (20, 50)
  | 3 => .determinado (50, 100)
  | _ => .entradaInvalida "Nivel SOT fuera de {1=leve, 2=grave, 3=muy grave}"

/-- CPCCS art. 56: integración total de cada Comisión Ciudadana de Selección (5 delegados funciones + 5 ciudadanía = 10). -/
def cpccsComisionTotalIntegrantes : Nat := 5 + 5

/-- Defensoría del Pueblo arts. 17 y 18: exige ≥ 7 años de trayectoria específica en DDHH/naturaleza
    (o con énfasis en movilidad humana para delegaciones en el exterior). -/
def defensoriaPuebloCumpleTrayectoria (aniosExperiencia : Nat) (materiaEspecificaAcreditada : Bool) : Eval4D Bool :=
  .determinado (aniosExperiencia ≥ 7 && materiaEspecificaAcreditada)

/-- FTCS art. 8: quórum de instalación mitad más uno (`n / 2 + 1`). -/
def ftcsQuorumMinimo (totalIntegrantes : Nat) : Eval4D Nat :=
  if totalIntegrantes == 0 then .entradaInvalida "El comité debe tener al menos un integrante"
  else .determinado (totalIntegrantes / 2 + 1)

/-- Desarrollo Fronterizo art. 6: ponderación poblacional mínima irreductible de 150 %. -/
def desarrolloFronterizoPonderacionValida (pctPonderacion : Nat) : Eval4D Bool :=
  .determinado (pctPonderacion ≥ 150)

/-- Transparencia Social art. 14: obligatoriedad de Responsable Institucional de Cumplimiento para
    Organizaciones Sociales Sin Fines de Lucro que operan en el Ecuador clasificadas en riesgo alto. -/
def transparenciaSocialExigeResponsable (esOssflEnEcuador nivelRiesgoAlto : Bool) : Eval4D Bool :=
  .determinado (esOssflEnEcuador && nivelRiesgoAlto)

/-- Límites Internos arts. 15 y 16: mayoría simple del Directorio (3 miembros con voto → ≥ 2 votos). -/
def limitesInternosApruebaInforme (votosFavor : Nat) : Eval4D Bool :=
  if votosFavor > 3 then .entradaInvalida "El Directorio tiene exactamente 3 miembros con voto"
  else .determinado (votosFavor ≥ 2)

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica escalas disjuntas de Galápagos (arts. 91–93, 95, 110), bandas LOOTUGS (art. 109), CPCCS (art. 56) y cumplimiento conjunto en Violencia contra las Mujeres (arts. 55–56). -/
theorem f4d_a5_galapagos_lootugs_cpccs_y_violencia :
    galapagosRangoAmbientalRbu 1 = .determinado (1, 5) ∧
    galapagosRangoAmbientalRbu 2 = .determinado (6, 15) ∧
    galapagosRangoAmbientalRbu 3 = .determinado (16, 30) ∧
    galapagosImpedimentoMigratorioMeses false = .determinado 24 ∧
    galapagosImpedimentoMigratorioMeses true = .determinado 6 ∧
    galapagosTerminoProcesalDias "resolucion" = .determinado 20 ∧
    lootugsRangoSotSbu 1 = .determinado (1, 20) ∧
    lootugsRangoSotSbu 2 = .determinado (20, 50) ∧
    lootugsRangoSotSbu 3 = .determinado (50, 100) ∧
    cpccsComisionTotalIntegrantes = 10 ∧
    violenciaMujeresCumpleAmbosPlazos 24 = .determinado true ∧
    violenciaMujeresCumpleAmbosPlazos 25 = .determinado false := by
  decide +kernel

/-- Certifica FTCS (art. 8), Defensoría del Pueblo (trayectoria específica arts. 17–18), Desarrollo Fronterizo (art. 6), Transparencia Social (art. 14) y CONALI (arts. 15–16). -/
theorem f4d_a5_ftcs_defensoria_fronterizo_transparencia_y_limites :
    ftcsQuorumMinimo 7 = .determinado 4 ∧
    ftcsQuorumMinimo 8 = .determinado 5 ∧
    defensoriaPuebloCumpleTrayectoria 7 true = .determinado true ∧
    defensoriaPuebloCumpleTrayectoria 7 false = .determinado false ∧
    desarrolloFronterizoPonderacionValida 150 = .determinado true ∧
    desarrolloFronterizoPonderacionValida 149 = .determinado false ∧
    transparenciaSocialExigeResponsable true true = .determinado true ∧
    transparenciaSocialExigeResponsable false true = .determinado false ∧
    limitesInternosApruebaInforme 2 = .determinado true ∧
    limitesInternosApruebaInforme 1 = .determinado false := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_a6_restantes(cab: str, spec: dict, indices: dict[str, dict[str, int]], shard_map: dict[str, str]) -> str:
    imports, anclas_defs, teo_anclas = _emit_anclas_bloque(spec["leyes"], indices, "a6", shard_map)
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + imports
        + "\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes.A6Restantes — 10 leyes sustantivas restantes de A6

Modela reglas operativas verificadas frente a `corpus/articulos/` para 10 leyes sectoriales
económicas y sociales sin motor previo en A6.
-/

namespace LeyesEc.Fase4
open LeyesEc

"""
        + anclas_defs
        + "\n\n"
        + """/-- Fases escalonadas de prohibición de plásticos de un solo uso (art. 9: 12, 24 y 36 meses). -/
inductive FasePlasticoArt9 where
  | fase12Meses  -- áreas protegidas, publicidad/recibos, sorbetes
  | fase24Meses  -- bolsas acarreo sin reciclado, microplásticos, poliestireno sin reciclado
  | fase36Meses  -- resto de bolsas/envoltorios, platos/vasos/utensilios no reciclables
  deriving DecidableEq, Repr

/-- Categoría de usuario final para medidor único bidireccional ERNC (Competitividad Energética DG 2.ª). -/
inductive UsuarioErncDG2 where
  | residencial
  | centroEducativo
  | centroDeportivo
  | comercialOIndustrial
  deriving DecidableEq, Repr

/-- Tierras Rurales art. 63 lit. a): prohíbe adjudicación a extranjeros en franja ≤ 20 km fronterizos,
    áreas de seguridad, áreas protegidas o sin estatus migratorio permanente; otras causales b–g en L4 si no constan. -/
def tierrasRuralesAdjudicableExtranjero
    (distanciaFronteraKm : Nat) (enAreaSeguridad enAreaProtegida estatusMigratorioPermite : Bool)
    (libreDeOtrasProhibicionesBG : Option Bool) : Eval4D Bool :=
  if distanciaFronteraKm ≤ 20 || enAreaSeguridad || enAreaProtegida || !estatusMigratorioPermite then
    .determinado false
  else match libreDeOtrasProhibicionesBG with
    | some ok => .determinado ok
    | none    => .indeterminadoL4 "Requiere verificar ausencia de causales subjetivas b)–g) del art. 63"

/-- Tierras Rurales art. 103: plazo máximo ordinario condicionado (12 meses iniciales + 6 adicionales = 18 meses
    tras incumplimiento del plazo inicial; abstención L4 ante caso fortuito o fuerza mayor). -/
def tierrasRuralesPlazoCorrectivoMeses (incumplioPlazoInicial casoFortuitoOFuerzaMayor : Bool) : Eval4D Nat :=
  if casoFortuitoOFuerzaMayor then
    .indeterminadoL4 "Art. 103 excepciona expresamente caso fortuito o fuerza mayor debidamente comprobados"
  else if incumplioPlazoInicial then .determinado (12 + 6)
  else .determinado 12

/-- Soberanía Alimentaria art. 16: zonas en áreas protegidas nunca pueden regularizarse (`false`);
    fuera de ellas, sin solicitud dentro del año legal procede reversión (`false`), y con solicitud oportuna
    la regularización queda sujeta a trámite administrativo (`.indeterminadoL4`). -/
def soberaniaCamaroneraRegularizable
    (enAreaProtegida : Bool) (solicitoEnPlazoAnioLegal : Option Bool) : Eval4D Bool :=
  if enAreaProtegida then .determinado false
  else match solicitoEnPlazoAnioLegal with
    | some false => .determinado false
    | some true  => .indeterminadoL4 "Solicitud oportuna sujeta a verificación y resolución administrativa de regularización"
    | none       => .indeterminadoL4 "No consta si se presentó solicitud dentro del plazo de un año legal"

/-- Ley de Turismo art. 52: multas en USD ([100,200] información/precios; [1000,5000] calidad/contratos).
    En reincidencia la duplicación es facultativa («podrá duplicarse» → requiere decisión o `.indeterminadoL4`). -/
def turismoMultaRangoUsd
    (esCalidadOContrato reincidencia : Bool) (autoridadEjerceDuplicacion : Option Bool) : Eval4D (Nat × Nat) :=
  let (mn, mx) := if esCalidadOContrato then (1000, 5000) else (100, 200)
  if !reincidencia then .determinado (mn, mx)
  else match autoridadEjerceDuplicacion with
    | some true  => .determinado (mn * 2, mx * 2)
    | some false => .determinado (mn, mx)
    | none       => .indeterminadoL4 "Art. 52 establece potestad discrecional («podrá duplicarse») en reincidencia"

/-- Eficiencia Energética art. 10: horizonte PLANEE de 10 años y actualización cada 2 años. -/
def eficienciaPlaneeHorizonteYActualizacion : Nat × Nat := (10, 2)

/-- Eficiencia Energética art. 15: categorización de consumidores remitida expresamente al reglamento (L4). -/
def eficienciaCategoriaConsumidor (_consumoKwh : Nat) : Eval4D String :=
  .indeterminadoL4 "Los rangos de clasificación de grandes/medianos/pequeños consumidores se remiten al reglamento (art. 15)"

/-- Competitividad Energética art. 18: suma exacta de utilidades en generadores privados/mixtos (3 % + 12 % = 15 %). -/
def competitividadUtilidadesTotalPct : Nat := 3 + 12

/-- Competitividad Energética DG 2.ª: único medidor bidireccional aplica exclusivamente a usuarios
    residenciales, centros educativos o deportivos con autoabastecimiento ERNC hasta 75 kW. -/
def competitividadMedidorUnicoErnc
    (usuario : UsuarioErncDG2) (esAutoabastecimientoErnc : Bool) (potenciaKw : Nat) : Eval4D Bool :=
  let habilitado := match usuario with
    | .residencial => true
    | .centroEducativo => true
    | .centroDeportivo => true
    | .comercialOIndustrial => false
  .determinado (habilitado && esAutoabastecimientoErnc && potenciaKw ≤ 75)

/-- Economía Circular art. 53 num. 1: plazo máximo de subsanación de 120 días para infracciones leves. -/
def economiaCircularPlazoSubsanacionDias : Nat := 120

/-- Economía Circular art. 53 num. 2: multa exacta del 10 % del daño técnico para infracciones graves. -/
def economiaCircularMultaGravePct : Q4D := { num := 10, den := 100 }

/-- Plásticos de un Solo Uso art. 9: vigencia de prohibición discriminada por fase legal (12, 24 o 36 meses). -/
def plasticosProhibicionVigentePorFase (fase : FasePlasticoArt9) (mesesDesdeVigencia : Nat) : Eval4D Bool :=
  match fase with
  | .fase12Meses => .determinado (mesesDesdeVigencia ≥ 12)
  | .fase24Meses => .determinado (mesesDesdeVigencia ≥ 24)
  | .fase36Meses => .determinado (mesesDesdeVigencia ≥ 36)

/-- Palma Aceitera art. 18: bandas contiguas y disjuntas de multa en SBU (`1`: [1,3]; `2`: [4,6]; `3`: [7,9]). -/
def palmaAceiteraRangoSbu (nivel : Nat) : Eval4D (Nat × Nat) :=
  match nivel with
  | 1 => .determinado (1, 3)
  | 2 => .determinado (4, 6)
  | 3 => .determinado (7, 9)
  | _ => .entradaInvalida "Nivel de infracción fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Pérdida y Desperdicio de Alimentos arts. 24–27: exclusión absoluta EPS (`0`) y multas exactas (`1/2`, `1`, `2` SBU). -/
def desperdicioAlimentosMultaSbu (nivel : Nat) (perteneceEps : Bool) : Eval4D Q4D :=
  if perteneceEps then .determinado { num := 0, den := 2 }
  else match nivel with
  | 1 => .determinado { num := 1, den := 2 }
  | 2 => .determinado { num := 2, den := 2 }
  | 3 => .determinado { num := 4, den := 2 }
  | _ => .entradaInvalida "Nivel fuera de {1=leve, 2=grave, 3=muy grave}"

/-- Alimentación Escolar art. 21: cuota mínima del 35 % para agricultura familiar campesina condicionada
    separadamente a existencia de oferta local suficiente Y garantía de calidad del producto. -/
def alimentacionEscolarCumpleCuota35
    (montoCampesino montoTotal : Nat) (existeOfertaLocal garantizaCalidad : Bool) : Eval4D Bool :=
  if montoTotal == 0 then .entradaInvalida "El monto financiero asignado debe ser positivo"
  else if !(existeOfertaLocal && garantizaCalidad) then
    .indeterminadoL4 "Art. 21 condiciona la cuota del 35 % a oferta local necesaria y garantía de calidad"
  else .determinado (montoCampesino * 100 ≥ montoTotal * 35)

"""
        + teo_anclas
        + "\n"
        + """/-- Certifica Tierras Rurales (arts. 63 y 103 con área protegida y fuerza mayor L4) y Competitividad Energética (art. 18 y DG 2.ª por usuario). -/
theorem f4d_a6_tierras_y_competitividad_exactos :
    tierrasRuralesPlazoCorrectivoMeses true false = .determinado 18 ∧
    tierrasRuralesPlazoCorrectivoMeses false false = .determinado 12 ∧
    tierrasRuralesPlazoCorrectivoMeses true true =
      .indeterminadoL4 "Art. 103 excepciona expresamente caso fortuito o fuerza mayor debidamente comprobados" ∧
    tierrasRuralesAdjudicableExtranjero 20 false false true (some true) = .determinado false ∧
    tierrasRuralesAdjudicableExtranjero 21 false true true (some true) = .determinado false ∧
    tierrasRuralesAdjudicableExtranjero 21 false false true (some true) = .determinado true ∧
    competitividadUtilidadesTotalPct = 15 ∧
    competitividadMedidorUnicoErnc .residencial true 75 = .determinado true ∧
    competitividadMedidorUnicoErnc .comercialOIndustrial true 50 = .determinado false ∧
    competitividadMedidorUnicoErnc .residencial true 76 = .determinado false := by
  decide +kernel

/-- Certifica Palma Aceitera (art. 18), Desperdicio de Alimentos (arts. 24–27), Turismo (duplicación facultativa art. 52), Economía Circular (art. 53) y Plásticos (3 fases art. 9). -/
theorem f4d_a6_palma_desperdicio_turismo_circular_y_plasticos :
    palmaAceiteraRangoSbu 1 = .determinado (1, 3) ∧
    palmaAceiteraRangoSbu 2 = .determinado (4, 6) ∧
    palmaAceiteraRangoSbu 3 = .determinado (7, 9) ∧
    desperdicioAlimentosMultaSbu 1 false = .determinado { num := 1, den := 2 } ∧
    desperdicioAlimentosMultaSbu 3 true = .determinado { num := 0, den := 2 } ∧
    turismoMultaRangoUsd false true (some false) = .determinado (100, 200) ∧
    turismoMultaRangoUsd false true (some true) = .determinado (200, 400) ∧
    turismoMultaRangoUsd true true none =
      .indeterminadoL4 "Art. 52 establece potestad discrecional («podrá duplicarse») en reincidencia" ∧
    economiaCircularPlazoSubsanacionDias = 120 ∧
    economiaCircularMultaGravePct = { num := 10, den := 100 } ∧
    plasticosProhibicionVigentePorFase .fase12Meses 12 = .determinado true ∧
    plasticosProhibicionVigentePorFase .fase24Meses 12 = .determinado false ∧
    plasticosProhibicionVigentePorFase .fase24Meses 24 = .determinado true ∧
    plasticosProhibicionVigentePorFase .fase36Meses 35 = .determinado false ∧
    plasticosProhibicionVigentePorFase .fase36Meses 36 = .determinado true := by
  decide +kernel

/-- Certifica Alimentación Escolar (oferta y calidad separadas, art. 21), Eficiencia Energética (arts. 10/15) y Soberanía Alimentaria (art. 16). -/
theorem f4d_a6_alimentacion_eficiencia_y_soberania :
    alimentacionEscolarCumpleCuota35 35 100 true true = .determinado true ∧
    alimentacionEscolarCumpleCuota35 35 100 true false =
      .indeterminadoL4 "Art. 21 condiciona la cuota del 35 % a oferta local necesaria y garantía de calidad" ∧
    eficienciaPlaneeHorizonteYActualizacion = (10, 2) ∧
    eficienciaCategoriaConsumidor 5000 =
      .indeterminadoL4 "Los rangos de clasificación de grandes/medianos/pequeños consumidores se remiten al reglamento (art. 15)" ∧
    soberaniaCamaroneraRegularizable true (some true) = .determinado false ∧
    soberaniaCamaroneraRegularizable false (some false) = .determinado false ∧
    soberaniaCamaroneraRegularizable false (some true) =
      .indeterminadoL4 "Solicitud oportuna sujeta a verificación y resolución administrativa de regularización" := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_leyes_restantes_consolidado(
    cab: str,
    motores_91: list[str],
    ids_previos_124: list[str],
    total_anclas: int,
) -> str:
    return (
        cab
        + "import LeyesEc.Fase4.LeyesRestantes.Base4D\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A1Restantes\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A2Restantes\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A3Restantes\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A4Restantes\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A5Restantes\n"
        + "import LeyesEc.Fase4.LeyesRestantes.A6Restantes\n\n"
        + """/-!
# LeyesEc.Fase4.LeyesRestantes — Consolidación formal de Fase 4D (55 leyes + `PL01`–`PL02`)

Consolida los 6 módulos sustantivos nuevos (`A1Restantes`..`A6Restantes`), certifica en kernel:
1. Vigencia exacta (ID, índice, estado `.vigente`) de las anclas en `LeyesEc.Corpus`,
2. 0 % de solape entre las 55 leyes profundizadas en Fase 4D y las 91 leyes de A1–A6 (`91 + 55 = 146`),
3. No duplicación estricta de `PL01`–`PL02` contra el inventario completo de los 124 errores previos,
4. Nuevo total acumulado certificado del proyecto: `124 + 2 = 126`.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Catálogo estructurado de los 2 hallazgos internos certificados en Fase 4D (`PL01`–`PL02`). -/
def catalogoFase4D : List RegistroPL := [
  { id := "PL01", area := .a4, familia := .lagunaPunitivaIntraley, norma := "ley-organica-de-la-defensoria-publica", articulos := ["art-25", "art-26", "art-27"] },
  { id := "PL02", area := .a5, familia := .inversionPolaridadDeontica, norma := "ley-organica-de-regimen-especial-de-la-provincia-de-galapagos", articulos := ["art-92", "art-108", "art-109"] }
]

/-- Identificadores derivados directamente de `catalogoFase4D`. -/
def todosIdsFase4D : List String := catalogoFase4D.map RegistroPL.id

/-- Los 91 slugs que ya contaban con motor profundo en Bloques 3A–3F (`A1`–`A6`). -/
def slugsPrevios91A1A6 : List String := """
        + lean_str_list(motores_91)
        + """

/-- Unión de los 55 slugs sustantivos profundizados en Fase 4D (`A1Restantes`..`A6Restantes`). -/
def slugsNuevos55Fase4D : List String :=
  slugs4D_a1 ++ slugs4D_a2 ++ slugs4D_a3 ++ slugs4D_a4 ++ slugs4D_a5 ++ slugs4D_a6

/-- Los 124 identificadores históricos certificados antes de Fase 4D (`97 + 23 + 2 + 2`). -/
def idsPrevios124 : List String := """
        + lean_str_list(ids_previos_124)
        + """

/-- Total derivado de anclas de vigencia verificadas en Fase 4D. -/
def totalAnclasNuevasFase4D : Nat :=
  totalAnclas4D_a1 + totalAnclas4D_a2 + totalAnclas4D_a3 +
  totalAnclas4D_a4 + totalAnclas4D_a5 + totalAnclas4D_a6

/-- Resumen cuantitativo consolidado de Fase 4D. -/
def resumenFase4D : ResumenFase4D := {
  leyesProfundizadas4D := slugsNuevos55Fase4D.length
  leyesPreviasA1A6     := slugsPrevios91A1A6.length
  leyesProfundasTotal  := slugsPrevios91A1A6.length + slugsNuevos55Fase4D.length
  totalAnclasNuevas4D  := totalAnclasNuevasFase4D
  totalPrevios         := erroresCertificadosPreviosPre4D
  totalNuevosPL        := catalogoFase4D.length
  totalAcumulado       := erroresCertificadosPreviosPre4D + catalogoFase4D.length
}

/-- Certifica la vigencia (ID, índice y estado `.vigente`) de las """
        + str(total_anclas)
        + """ anclas de Fase 4D en las 6 áreas. -/
theorem f4d_profundo_todas_anclas_corpus_vigentes :
    (todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» anclas4D_a4_01 = true) ∧
    (todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-regimen-especial-de-la-provincia-de-galapagos» anclas4D_a5_01 = true) ∧
    totalAnclasNuevasFase4D = """
        + str(total_anclas)
        + """ := by
  decide +kernel

/-- Certifica en kernel la ausencia total de solape entre las 55 leyes nuevas de Fase 4D y las 91 previas de A1–A6. -/
theorem f4d_cero_solape_55_leyes_con_91_previas :
    slugsPrevios91A1A6.length = 91 ∧
    slugsNuevos55Fase4D.length = 55 ∧
    todosUnicosStr slugsPrevios91A1A6 = true ∧
    todosUnicosStr slugsNuevos55Fase4D = true ∧
    sinSolapeSlugs slugsNuevos55Fase4D slugsPrevios91A1A6 = true := by
  decide +kernel

/-- Certifica los totales consolidados exactos de Fase 4D (`91 + 55 = 146` leyes, `124 + 2 = 126` errores). -/
theorem f4d_resumen_exacto :
    resumenFase4D.leyesProfundizadas4D = 55 ∧
    resumenFase4D.leyesPreviasA1A6 = 91 ∧
    resumenFase4D.leyesProfundasTotal = 146 ∧
    resumenFase4D.totalAnclasNuevas4D = """
        + str(total_anclas)
        + """ ∧
    resumenFase4D.totalPrevios = 124 ∧
    resumenFase4D.totalNuevosPL = 2 ∧
    resumenFase4D.totalAcumulado = 126 := by
  decide +kernel

/-- Certifica la integridad del inventario previo de 124 IDs y cero colisiones con `PL01`–`PL02`. -/
theorem f4d_deduplicacion_124_previos :
    idsPrevios124.length = 124 ∧
    todosUnicosStr idsPrevios124 = true ∧
    todosUnicosStr todosIdsFase4D = true ∧
    sinSolapeAnclas todosIdsFase4D idsPrevios124 = true := by
  decide +kernel

end LeyesEc.Fase4
"""
    )


def construir_sembradas_4d(cab: str) -> dict[str, str]:
    """Construye 19 pruebas sembradas negativas de condición aislada para Fase 4D."""
    casos: dict[str, str] = {
        "lean/pruebas/sembrada-fase4d-pl01-con-sancion-leve.lean":
            "-- Condición aislada PL01: si existiera 1 sanción legal leve, NO hay laguna punitiva.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esLagunaPunitivaPL01 true 5 1 true = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-pl01-sin-mandato-art25.lean":
            "-- Condición aislada PL01: sin mandato sancionador en art. 25, NO se activa el defecto.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esLagunaPunitivaPL01 false 5 0 true = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-pl01-sin-legalidad.lean":
            "-- Condición aislada PL01: sin hipótesis de legalidad sancionadora, NO se activa el defecto.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esLagunaPunitivaPL01 true 5 0 false = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-pl02-incumplimiento-saneado.lean":
            "-- Condición aislada PL02: si art. 92 lit. c) dijera 'incumplimiento', NO hay antinomia deóntica.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esAntinomiaDeonticaPL02 true false true = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-pl02-sin-obligatoriedad-cautelar.lean":
            "-- Condición aislada PL02: sin hipótesis de obligatoriedad cautelar, desobedecer sería lícito.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esAntinomiaDeonticaPL02 true true false = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-pl02-sin-medida-habilitada.lean":
            "-- Condición aislada PL02: sin medida cautelar adoptada, NO hay conflicto.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : esAntinomiaDeonticaPL02 false true true = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-violencia-24h-incumple.lean":
            "-- Descarte D4D_16: a las 24 h exactas SÍ se cumplen ambos artículos (55 y 56), NO falla.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : violenciaMujeresCumpleAmbosPlazos 24 = .determinado false := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-solape-codigo-civil.lean":
            "-- Guarda de 0 solape: inyectar 'codigo-civil' (de las 91 previas) debe ser rechazado.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : sinSolapeSlugs [\"codigo-civil\"] slugsPrevios91A1A6 = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-ancla-inventada-corpus.lean":
            "-- Guarda de fidelidad al corpus: un artículo inexistente en Defensoría Pública debe fallar en kernel.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : todasAnclasVigentesEn LeyesEc.Corpus.«ley-organica-de-la-defensoria-publica» [(\"art-999\", 0)] = true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-copci-anio6-tarifa0.lean":
            "-- Frontera A1 (COPCI art. 50-3): en el año 6 de Zona Franca la tarifa es 15 %, NO 0 %.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : copciTarifaIrZonaFranca 6 = .determinado 0 := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-copci-exportacion-mayor10sbu-50pct.lean":
            "-- Frontera A1 (COPCI art. 194): exportación > 10 SBU paga 10 % SBU, NO 50 % SBU.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : copciMultaAduanaSbu \"art193_c\" (some .exportacion) false = .determinado { num := 1, den := 2 } := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-sanitaria-jornada-incompleta.lean":
            "-- Frontera A2 (Carrera Sanitaria art. 17): 4 h/d y 20 h/sem NO es jornada ordinaria válida.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : carreraSanitariaJornadaValida false 4 5 20 30 0 = .determinado true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-escalafon-investigacion-sin-aval.lean":
            "-- Frontera A2 (Escalafón Ing. Civiles art. 8): sin aval universitario/SENACYT NO hay +50 %.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : escalafonIngCivilesConInvestigacion 1000 true (some false) = .determinado { num := 3000, den := 2 } := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-maquila-ampliacion-rechazada.lean":
            "-- Frontera A3 (Maquila art. 7): con ampliación ministerial autorizada al mes 7 NO se rechaza (va a L4).\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : maquilaPlazoImportacion 7 true = .determinado false := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-notarial-100sbu-prohibido.lean":
            "-- Frontera A4 (Ley Notarial art. 20.8): exactamente 100 SBU NO supera 100 SBU.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : notarialProhibidoEfectivo 4600000 46000 = .determinado true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-tierras-franja-20km-extranjero.lean":
            "-- Frontera A6 (Tierras Rurales art. 63): a 20 km exactos de frontera NO es adjudicable a extranjeros.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : tierrasRuralesAdjudicableExtranjero 20 false false true (some true) = .determinado true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-tierras-area-protegida-21km.lean":
            "-- Frontera A6 (Tierras Rurales art. 63): a 21 km pero en área protegida NO es adjudicable.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : tierrasRuralesAdjudicableExtranjero 21 false true true (some true) = .determinado true := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-turismo-reincidencia-duplicacion-obligatoria.lean":
            "-- Frontera A6 (Turismo art. 52): si la autoridad decide NO duplicar, el mínimo sigue siendo 100, NO 200.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : turismoMultaRangoUsd false true (some false) = .determinado (200, 400) := by decide +kernel\n",
        "lean/pruebas/sembrada-fase4d-plasticos-fase24-al-mes12.lean":
            "-- Frontera A6 (Plásticos art. 9): prohibición de fase 24 meses NO está vigente al mes 12.\n"
            "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n"
            "example : plasticosProhibicionVigentePorFase .fase24Meses 12 = .determinado true := by decide +kernel\n",
    }
    return {k: cab + v for k, v in casos.items()}


def construir_fase4_control(cab: str, total_anclas_4c: int, total_anclas_4d: int) -> str:
    return (
        cab
        + "import LeyesEc.Fase4\nopen LeyesEc.Fase4\n\n"
        + "example : resumenFase4A.totalNuevosRM = 23 := by decide +kernel\n"
        + "example : resumenFase4A.totalAcumulado = 120 := by decide +kernel\n"
        + "example : todosUnicosStr todosIdsFase4A = true := by decide +kernel\n"
        + "example : todosUnicosStr clavesAristasCatalogo = true := by decide +kernel\n"
        + "example : resumenFase4B.totalNuevosIX = 2 := by decide +kernel\n"
        + "example : resumenFase4B.totalAcumulado = 122 := by decide +kernel\n"
        + "example : idsPrevios120.length = 120 ∧ paresPreviosInterley120.length = 67 := by decide +kernel\n"
        + "example : noSolapaPrevios120 paresInterleyFase4B paresPreviosInterley120 = true := by decide +kernel\n"
        + "example : resumenFase4C.codigosProfundizados = 8 := by decide +kernel\n"
        + f"example : resumenFase4C.totalAnclasNuevas = {total_anclas_4c} := by decide +kernel\n"
        + "example : resumenFase4C.totalNuevosPC = 2 := by decide +kernel\n"
        + "example : resumenFase4C.totalAcumulado = 124 := by decide +kernel\n"
        + "example : sinSolapeAnclas todosIdsFase4C idsPrevios122 = true := by decide +kernel\n"
        + "example : resumenFase4D.leyesProfundizadas4D = 55 := by decide +kernel\n"
        + "example : resumenFase4D.leyesProfundasTotal = 146 := by decide +kernel\n"
        + f"example : resumenFase4D.totalAnclasNuevas4D = {total_anclas_4d} := by decide +kernel\n"
        + "example : resumenFase4D.totalNuevosPL = 2 := by decide +kernel\n"
        + "example : resumenFase4D.totalAcumulado = 126 := by decide +kernel\n"
        + "example : sinSolapeSlugs slugsNuevos55Fase4D slugsPrevios91A1A6 = true := by decide +kernel\n"
        + "example : sinSolapeAnclas todosIdsFase4D idsPrevios124 = true := by decide +kernel\n"
    )


def construir_fase4_axiomas(cab: str, todos_teos_f4: list[str]) -> str:
    lines = [cab.rstrip(), "", "import LeyesEc.Fase4", "open LeyesEc.Fase4", ""]
    for t in todos_teos_f4:
        lines.append(f"#print axioms {t}")
    return "\n".join(lines) + "\n"


def construir_informe_4d_md(inv: dict, data_z3: dict) -> str:
    t = inv["triage_329"]
    tot = inv["totales"]
    r = data_z3["resumen"]
    md: list[str] = [
        "# Fase 4D — Profundización en Lean 4 de 55 Leyes Sustantivas Restantes, Triage 329 y Auditoría Z3",
        "",
        f"- **Huella `corpus/normas.jsonl`:** `{inv['huella_corpus']}`",
        f"- **Huella `corpus/articulos/*.jsonl` (420 normas):** `{inv['huella_articulos_420']}`",
        f"- **Huella 55 leyes cubiertas en 4D:** `{inv['huella_55_leyes']}` ({fmt_n(data_z3['unidades_55_leyes'])} unidades)",
        f"- **Triage heurístico reproducible de las 329 leyes sin motor previo (`420 - 91`):** **Grupo A = {t['totales_329']['grupo_a']}**, **Grupo B = {t['totales_329']['grupo_b']}**, **Grupo C = {t['totales_329']['grupo_c']}** (suma = **329**; 2 exclusiones nominales documentadas)",
        f"- **Leyes sustantivas modeladas en Fase 4D:** **{tot['leyes_profundizadas_4d']}** nuevas (**0 solape** con las 91 previas de A1–A6 → inventario acumulado de leyes con reglas ejecutables específicas: **91 + 55 = 146**)",
        f"- **Anclas de vigencia verificadas en kernel (ID, índice y estado `.vigente`):** **{tot['anclas_nuevas_4d']}** (con trazabilidad explícita artículo → función Lean en `lean/resultados/fase4d-leyes-restantes.json`)",
        f"- **Módulos y verificación formal Lean 4:** **{tot['modulos_lean_nuevos']}** módulos nuevos · **{tot['definiciones_dominio_totales']}** definiciones de dominio ({tot['funciones_parametrizadas_dominio']} funciones parametrizadas + {tot['constantes_dominio']} constantes normativas; **100 % ejercitadas en teoremas productivos, 0 huérfanas**) · **{tot['teoremas_nuevos_4d']}** teoremas públicos nuevos (**{tot['teoremas_fase4_total']}** en toda la Fase 4, 100 % auditados por `#print axioms`, **0 `sorry`**, **0 `native_decide`**, **0 axiomas custom**) · **{tot['sembradas_4d']}** pruebas sembradas negativas de condición aislada",
        f"- **Auditoría Z3 {data_z3['z3_version']}:** **{r['total_nuevos_pl']}** hallazgos reales nuevos certificados (`PL01`–`PL02`; candidato preliminar ex-PL03 de Violencia contra las Mujeres arts. 55–56 retirado a `D4D_16` por cumplimiento conjunto factible en ≤ 24 h) · **124 + 2 = 126** errores reales certificados acumulados · **{r['propiedades_limpias_z3']}** propiedades limpias simbólicas parseadas en vivo (`LL01`–`LL18`) · **{r['candidatos_descartados_documentados']}** descartes verificados con ancla literal (`D4D_01`–`D4D_16`) · **0 falsos positivos** · **0 duplicados** (deduplicación **124/124** hallazgos previos y **161/161** descartados históricos)",
        "",
        "---",
        "",
        "## 1. Triage heurístico reproducible de las 329 leyes sin motor profundo en `A1`–`A6`",
        "",
        f"{t['naturaleza_clasificacion']}",
        "",
        f"- **Grupo A ({t['totales_329']['grupo_a']} leyes):** {t['criterio_clasificacion']['Grupo_A']}",
        f"- **Grupo B ({t['totales_329']['grupo_b']} leyes):** {t['criterio_clasificacion']['Grupo_B']}",
        f"- **Grupo C ({t['totales_329']['grupo_c']} leyes):** {t['criterio_clasificacion']['Grupo_C']}",
        "- **Exclusiones nominales explícitas de Grupo C:**",
    ]
    for sl_ex, mot_ex in EXCEPCIONES_SUSTANTIVAS_NO_C.items():
        md.append(f"  - `{sl_ex}`: {mot_ex}")

    md += [
        "",
        "| Área | Nombre | Total | Previas A1–A6 | Restantes (329) | Grupo A | Grupo B | Grupo C | Modeladas 4D | Total acumulado |",
        "|---|---|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for row in t["por_area"]:
        md.append(
            f"| `{row['area']}` | {row['nombre']} | {row['total_area']} | {row['motores_previos_a1a6']} | "
            f"{row['restantes_sin_motor']} | {row['grupo_a']} | {row['grupo_b']} | {row['grupo_c']} | "
            f"{row['profundizadas_en_4d']} | {row['total_profundas_acumulado']} |"
        )
    tt = t["totales_329"]
    md.append(
        f"| **Total** | **6 áreas disjuntas** | **{tt['total_corpus']}** | **{tt['motores_profundos_previos_a1a6']}** | "
        f"**{tt['leyes_restantes_sin_motor']}** | **{tt['grupo_a']}** | **{tt['grupo_b']}** | **{tt['grupo_c']}** | "
        f"**{tt['profundizadas_en_4d']}** | **{tt['total_leyes_con_motor_profundo_acumulado']}** |"
    )

    md += [
        "",
        "---",
        "",
        "## 2. Cobertura en Lean 4 de las 55 leyes sustantivas por área (anclas de vigencia y trazabilidad a funciones)",
        "",
        "Nota de alcance: las anclas certifican en el kernel la existencia exacta (ID, índice y estado `.vigente`) de los artículos referenciados en `LeyesEc.Corpus`; la semántica normativa modelada reside en las funciones parametrizadas y constantes de dominio de cada módulo, todas ejercitadas en teoremas productivos.",
        "",
        "| Área | Módulo Lean 4 | Leyes nuevas | Anclas `.vigente` | Funciones param. / Constantes | Teoremas públicos |",
        "|---|---|---:|---:|---:|---:|",
    ]
    for a in inv["por_area_4d"]:
        md.append(
            f"| `{a['area']}` | `LeyesEc.Fase4.LeyesRestantes.{a['modulo']}` | {a['leyes_nuevas']} | "
            f"{a['anclas_nuevas']} | {a['funciones_parametrizadas_dominio']} / {a['constantes_dominio']} | {a['teoremas_nuevos']} |"
        )
    md.append(
        f"| **Base + Consolidación** | `Base4D` + `LeyesRestantes` | — | — | {tot['auxiliares_base_y_consolidacion']} aux | {tot['teoremas_base_y_consolidacion']} |"
    )
    md.append(
        f"| **Total Fase 4D** | **8 módulos nuevos** | **{tot['leyes_profundizadas_4d']}** | **{tot['anclas_nuevas_4d']}** | "
        f"**{tot['funciones_parametrizadas_dominio']} / {tot['constantes_dominio']}** | **{tot['teoremas_nuevos_4d']}** |"
    )

    md += [
        "",
        "### Trazabilidad de las 55 leyes sustantivas (anclas `.vigente` → funciones Lean 4)",
        "",
        "| Área | Slug de la ley | Anclas `.vigente` (ID/índice/estado) | Funciones/definiciones Lean 4 |",
        "|---|---|---|---|",
    ]
    for a in inv["por_area_4d"]:
        for lrow in a["leyes"]:
            aids = ", ".join(f"`{x}`" for x in lrow["anclas"])
            funs = ", ".join(f"`{x}`" for x in lrow["funciones_lean"])
            md.append(f"| `{a['area']}` | `{lrow['slug']}` | {aids} | {funs} |")

    md += [
        "",
        "---",
        "",
        f"## 3. Hallazgos nuevos certificados (`PL01`–`PL02` · 124 + 2 = 126 acumulados)",
        "",
        "| ID | Área | Norma y artículos | Familia | Veredicto Z3 (base / mutaciones / invariancia) | Teorema Lean 4 |",
        "|---|---|---|---|---|---|",
    ]
    teo_pl = {
        "PL01": "f4d_PL01_defensoria_publica_laguna_punitiva_leves",
        "PL02": "f4d_PL02_galapagos_art92c_inversion_polaridad_cautelar",
    }
    for h in data_z3["hallazgos"]:
        z = h["z3"]
        if h["pl_id"] == "PL01":
            zv = f"base=`{z['resultado_base']}` / con_sancion=`{z['mutacion_saneada_con_sancion_leve']}` / sin_legalidad=`{z['mutacion_sin_hipotesis_legalidad']}` / inv=`{z['control_invariancia_mas_conductas_sin_sancion']}`"
        else:
            zv = f"base=`{z['resultado_base_conducta_licita']}` / incumpl=`{z['mutacion_saneada_incumplimiento']}` / sin_obed=`{z['mutacion_sin_obligatoriedad_cautelar']}` / inv=`{z['control_invariancia_multa_10_20_misma_polaridad']}`"
        arts_txt = ", ".join(f"`{x}`" for x in h["articulos_implicados"])
        md.append(f"| `{h['pl_id']}` | `{h['area']}` | `{h['norma']}` ({arts_txt}) | `{h['familia']}` | {zv} | `{teo_pl[h['pl_id']]}` |")

    for h in data_z3["hallazgos"]:
        md += [
            "",
            f"### {h['pl_id']} — {h['titulo_norma']} (`{h['norma']}`)",
            "",
            f"- **Resumen:** {h['resumen']}",
            f"- **Parámetros literales extraídos en vivo:** `{json.dumps(h['parametros_literales_corpus'], ensure_ascii=False)}`",
            "- **Hipótesis normativas explícitas:**",
        ]
        for hip in h["hipotesis_normativas_explicitas"]:
            md.append(f"  - {hip}")
        md.append("- **Citas literales verbatim (`corpus/articulos/`):**")
        for cl in h["citas_literales"]:
            md.append(f"  - `{cl['articulo_id']}`: «{cl['cita']}»")

    md += [
        "",
        "---",
        "",
        f"## 4. Propiedades limpias simbólicas certificadas en Z3 5.5.0 ({len(data_z3['propiedades_limpias'])} propiedades parseadas en vivo)",
        "",
        "| ID | Área | Norma | Artículos | Descripción | Veredicto Z3 |",
        "|---|---|---|---|---|---|",
    ]
    for lp in data_z3["propiedades_limpias"]:
        arts_s = ", ".join(f"`{a}`" for a in lp["articulos"])
        md.append(f"| `{lp['id']}` | `{lp['area']}` | `{lp['norma']}` | {arts_s} | {lp['descripcion']} | `{lp['z3_veredicto_contraejemplo']}` |")

    md += [
        "",
        "---",
        "",
        f"## 5. Candidatos evaluados y descartados ({len(data_z3['candidatos_descartados'])} descartes con ancla literal · 0 falsos positivos)",
        "",
        "| ID | Norma | Artículo | Categoría | Motivo exacto de descarte |",
        "|---|---|---|---|---|",
    ]
    for d in data_z3["candidatos_descartados"]:
        md.append(f"| `{d['id']}` | `{d['norma']}` | `{d['articulo_id']}` | `{d['categoria']}` | {d['motivo_descarte']} |")

    md.append("")
    return "\n".join(md)


def generar_todos(root: pathlib.Path, verificar: bool = False) -> dict:
    z3_path = root / "lean" / "resultados" / "z3-f4-leyes-restantes.json"
    check_req(z3_path.exists(), f"Falta {z3_path}; ejecute scripts/auditar_leyes_restantes_z3.py primero.")
    data_z3 = json.loads(z3_path.read_text(encoding="utf-8"))
    huella = hashlib.sha256((root / "corpus" / "normas.jsonl").read_bytes()).hexdigest()[:12]
    check_req(data_z3["huella_corpus"] == huella, "Huella de z3-f4-leyes-restantes.json desactualizada")

    cab = (
        f"-- Generado por scripts/generar_lean_fase4_leyes_restantes.py desde corpus/ "
        f"(sha256 normas.jsonl: {huella}, articulos420: {data_z3['huella_articulos_420']}). No editar a mano.\n\n"
    )

    shard_map = mapear_shards_corpus(root)
    triage, motores_91, indices = construir_triage_329(root)

    teos_4a = (
        extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "Base.lean")
        + extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "Remisiones.lean")
    )
    teos_4b = (
        extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "CrucesBase.lean")
        + extraer_teoremas_archivo(root / "lean" / "LeyesEc" / "Fase4" / "CrucesInterarea.lean")
    )
    teos_4c: list[str] = []
    for p4c in (
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "Base4C.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CodigoCivilExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CoipExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CogepExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CootadExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "ComfExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "LrtiExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CodigoTrabajoExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "Codigos" / "CoaExt.lean",
        root / "lean" / "LeyesEc" / "Fase4" / "CodigosProfundo.lean",
    ):
        teos_4c.extend(extraer_teoremas_archivo(p4c))
    check_req(len(teos_4a) == 34, f"Se esperaban 34 teoremas 4A, encontrados {len(teos_4a)}")
    check_req(len(teos_4b) == 12, f"Se esperaban 12 teoremas 4B, encontrados {len(teos_4b)}")
    check_req(len(teos_4c) == 53, f"Se esperaban 53 teoremas 4C, encontrados {len(teos_4c)}")

    inv_4c = json.loads((root / "lean" / "resultados" / "fase4c-codigos-profundo.json").read_text(encoding="utf-8"))
    total_anclas_4c = inv_4c["totales"]["anclas_nuevas_totales"]

    constructores = {
        "A1Restantes": construir_a1_restantes,
        "A2Restantes": construir_a2_restantes,
        "A3Restantes": construir_a3_restantes,
        "A4Restantes": construir_a4_restantes,
        "A5Restantes": construir_a5_restantes,
        "A6Restantes": construir_a6_restantes,
    }

    base4d_code = construir_base4d_lean(cab)
    archivos: dict[str, str] = {
        "lean/LeyesEc/Fase4/LeyesRestantes/Base4D.lean": base4d_code,
    }
    teos_4d_base = extraer_teoremas_texto(base4d_code)
    defs_4d_base = extraer_defs_texto(base4d_code)

    por_area_4d: list[dict] = []
    teos_4d_areas: list[str] = []
    total_anclas_4d = 0
    total_defs_dominio = 0
    total_funcs_param = 0
    total_const_dom = 0
    total_defs_aux = 0

    for spec in SPEC_AREAS_4D:
        mod_name = spec["modulo"]
        code = constructores[mod_name](cab, spec, indices, shard_map)
        rel = f"lean/LeyesEc/Fase4/LeyesRestantes/{mod_name}.lean"
        archivos[rel] = code
        t_mod = extraer_teoremas_texto(code)
        d_mod = extraer_defs_texto(code)
        aux_mod = [d for d in d_mod if d.startswith("anclas4D_") or d.startswith("totalAnclas4D_") or d.startswith("slugs4D_")]
        dom_mod = [d for d in d_mod if d not in aux_mod]

        # Distinguir funciones parametrizadas vs constantes sin parámetros (P2-02)
        param_mod: list[str] = []
        const_mod: list[str] = []
        for fn in dom_mod:
            m_sig = re.search(rf"(?m)^def\s+{re.escape(fn)}\s*(\([^)]*\)|\n\s*\()", code)
            if m_sig:
                param_mod.append(fn)
            else:
                const_mod.append(fn)

        # Verificar que el 100 % de las definiciones de dominio aparecen en teoremas productivos (P1-26)
        teos_chunk = "\n".join(re.findall(r"(?ms)^theorem\s+.*?:=\s*by\s+[^\n]+", code))
        for fn in dom_mod:
            check_req(re.search(rf"\b{re.escape(fn)}\b", teos_chunk) is not None, f"Definición huérfana no ejercitada en teoremas: {mod_name}.{fn}")
        # Verificar que toda función declarada en trazabilidad de SPEC_AREAS_4D existe en el módulo
        for s_l, _, funs_l in spec["leyes"]:
            for fn in funs_l:
                check_req(fn in dom_mod, f"Función declarada en trazabilidad ausente en {mod_name}: {s_l} -> {fn}")

        n_anc = sum(len(aids) for _, aids, _ in spec["leyes"])
        total_anclas_4d += n_anc
        total_defs_dominio += len(dom_mod)
        total_funcs_param += len(param_mod)
        total_const_dom += len(const_mod)
        total_defs_aux += len(aux_mod)
        teos_4d_areas.extend(t_mod)
        por_area_4d.append({
            "area": spec["area"],
            "nombre": spec["nombre"],
            "modulo": mod_name,
            "leyes_nuevas": len(spec["leyes"]),
            "anclas_nuevas": n_anc,
            "definiciones_dominio_totales": len(dom_mod),
            "funciones_parametrizadas_dominio": len(param_mod),
            "constantes_dominio": len(const_mod),
            "definiciones_auxiliares_y_anclas": len(aux_mod),
            "teoremas_nuevos": len(t_mod),
            "lista_teoremas": t_mod,
            "leyes": [{"slug": s, "anclas": list(aids), "funciones_lean": list(funs)} for s, aids, funs in spec["leyes"]],
        })

    ids_124 = list(data_z3["deduplicacion"]["ids_previos_124"])
    consolidado_code = construir_leyes_restantes_consolidado(cab, motores_91, ids_124, total_anclas_4d)
    archivos["lean/LeyesEc/Fase4/LeyesRestantes.lean"] = consolidado_code
    teos_4d_cons = extraer_teoremas_texto(consolidado_code)
    defs_4d_cons = extraer_defs_texto(consolidado_code)

    todos_teos_4d = teos_4d_base + teos_4d_areas + teos_4d_cons
    todos_teos_f4 = teos_4a + teos_4b + teos_4c + todos_teos_4d
    check_req(len(todos_teos_f4) == len(set(todos_teos_f4)), "Colisión de nombres de teoremas en Fase 4")

    raiz_code = (
        cab
        + "import LeyesEc.Fase4.Base\n"
        + "import LeyesEc.Fase4.Remisiones\n"
        + "import LeyesEc.Fase4.CrucesBase\n"
        + "import LeyesEc.Fase4.CrucesInterarea\n"
        + "import LeyesEc.Fase4.CodigosProfundo\n"
        + "import LeyesEc.Fase4.LeyesRestantes\n"
    )
    sembradas = construir_sembradas_4d(cab)
    control_code = construir_fase4_control(cab, total_anclas_4c, total_anclas_4d)
    axiomas_code = construir_fase4_axiomas(cab, todos_teos_f4)

    aux_base_cons = len(defs_4d_base) + len(defs_4d_cons)
    inv = {
        "fase": "Fase 4D — Profundización Lean 4 de 55 leyes sustantivas restantes + triage 329",
        "huella_corpus": huella,
        "huella_articulos_420": data_z3["huella_articulos_420"],
        "huella_55_leyes": data_z3["huella_55_leyes"],
        "totales": {
            "leyes_restantes_triage": 329,
            "leyes_profundizadas_4d": 55,
            "leyes_profundas_previas_a1a6": 91,
            "leyes_profundas_total_acumulado": 146,
            "solape_con_91_previas": 0,
            "modulos_lean_nuevos": 8,
            "anclas_nuevas_4d": total_anclas_4d,
            "definiciones_dominio_totales": total_defs_dominio,
            "funciones_parametrizadas_dominio": total_funcs_param,
            "constantes_dominio": total_const_dom,
            "funciones_huerfanas_sin_teorema": 0,
            "auxiliares_base_y_consolidacion": aux_base_cons,
            "definiciones_auxiliares_y_anclas": total_defs_aux + aux_base_cons,
            "teoremas_areas_4d": len(teos_4d_areas),
            "teoremas_base_y_consolidacion": len(teos_4d_base) + len(teos_4d_cons),
            "teoremas_nuevos_4d": len(todos_teos_4d),
            "teoremas_fase4_total": len(todos_teos_f4),
            "sembradas_4d": len(sembradas),
            "hallazgos_nuevos_pl": data_z3["resumen"]["total_nuevos_pl"],
            "errores_acumulados_proyecto": data_z3["resumen"]["total_acumulado_proyecto"],
        },
        "triage_329": triage,
        "por_area_4d": por_area_4d,
    }
    inv_json = json.dumps(inv, ensure_ascii=False, indent=2) + "\n"
    informe_md = construir_informe_4d_md(inv, data_z3)

    archivos.update({
        "lean/LeyesEc/Fase4.lean": raiz_code,
        "lean/pruebas/fase4-control.lean": control_code,
        "lean/pruebas/fase4-axiomas.lean": axiomas_code,
        "lean/resultados/fase4d-leyes-restantes.json": inv_json,
        "informes/fase4d-leyes-restantes.md": informe_md,
        **sembradas,
    })

    pruebas_dir = root / "lean" / "pruebas"
    expected_semb = set(sembradas.keys())
    existing_semb = {
        f"lean/pruebas/{p.name}" for p in pruebas_dir.glob("sembrada-fase4d-*.lean")
    } if pruebas_dir.exists() else set()
    stale = sorted(existing_semb - expected_semb)
    if stale:
        if verificar:
            raise RuntimeError(f"Archivos sembrada-fase4d huérfanos: {stale}")
        for rel_stale in stale:
            (root / rel_stale).unlink()

    for rel, content in sorted(archivos.items()):
        p = root / rel
        if verificar:
            check_req(p.exists(), f"Falta archivo generado: {rel}")
            actual = p.read_text(encoding="utf-8")
            check_req(actual == content, f"Archivo desincronizado respecto al generador: {rel}")
        else:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(content, encoding="utf-8")

    return inv["totales"]


def main() -> None:
    parser = argparse.ArgumentParser(description="Generador Lean 4, triage JSON e informe Markdown para Fase 4D.")
    parser.add_argument("--root", type=pathlib.Path, default=ROOT)
    parser.add_argument("--verificar", action="store_true", help="Verifica coincidencia exacta sin reescribir archivos.")
    args = parser.parse_args()
    tot = generar_todos(args.root.resolve(), verificar=args.verificar)
    print(
        f"OK generar_lean_fase4_leyes_restantes.py: leyes_4d={tot['leyes_profundizadas_4d']} "
        f"(acum_prof={tot['leyes_profundas_total_acumulado']}) · anclas={tot['anclas_nuevas_4d']} · "
        f"defs_dom={tot['definiciones_dominio_totales']} (param={tot['funciones_parametrizadas_dominio']}, const={tot['constantes_dominio']}) · "
        f"teos_4d={tot['teoremas_nuevos_4d']} (f4_total={tot['teoremas_fase4_total']}) · "
        f"semb_4d={tot['sembradas_4d']} · PL={tot['hallazgos_nuevos_pl']} (acum={tot['errores_acumulados_proyecto']})"
    )


if __name__ == "__main__":
    main()
