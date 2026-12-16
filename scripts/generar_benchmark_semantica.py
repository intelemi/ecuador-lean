#!/usr/bin/env python3
"""
Genera `evaluacion/benchmark_semantica_ec.json` (~312 casos reales de Ecuador,
incluyendo el cruce exacto de escaños 128 vs. 130 / 151 en LeyesEc.Fase7B.NivelA.CodigoDemocracia)
y valida deterministamente su estructura y cobertura.

0 `ast.Assert` (seguro bajo `python3 -O`).
"""

from __future__ import annotations

import json
import pathlib
import sys
from typing import List

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT_PATH = ROOT / "evaluacion" / "benchmark_semantica_ec.json"


def build_cases() -> List[dict]:
    cases: List[dict] = []

    def add(
        cid: str,
        suite: str,
        peldano: int,
        norma: str,
        articulo: str,
        descripcion: str,
        tipo_evaluacion: str,  # "ejecutable_lean" | "abstencion_justificada" | "deuda_tecnica_peldano4"
        lean_expr: str = "",
        esperado_lean: str = "",
        modulo_lean: str = "",
        referencia_montecristi: str = "",
    ) -> None:
        cases.append(
            {
                "id": cid,
                "suite": suite,
                "peldano_art425": peldano,
                "norma": norma,
                "articulo": articulo,
                "descripcion": descripcion,
                "tipo_evaluacion": tipo_evaluacion,
                "modulo_lean": modulo_lean,
                "lean_expr": lean_expr,
                "esperado_lean": esperado_lean,
                "referencia_montecristi": referencia_montecristi,
            }
        )

    # =========================================================================
    # SUITE 1: Constitución (Peldaño 1) + Cruce Escaños 128 vs 130 / 151 (48 casos)
    # =========================================================================
    provs_censo_2022 = [
        ("Guayas", 4391923, 24),
        ("Pichincha_sin_desdoblar", 3089473, 17),
        ("DMQ_Quito", 2679722, 15),
        ("Resto_Pichincha", 409751, 4),
        ("Manabi", 1592840, 10),
        ("Los_Rios", 898652, 6),
        ("Azuay", 801609, 6),
        ("El_Oro", 714592, 5),
        ("Tungurahua", 563532, 5),
        ("Esmeraldas", 553900, 5),
        ("Santo_Domingo_Tsachilas", 492969, 4),
        ("Loja", 485421, 4),
        ("Chimborazo", 471933, 4),
        ("Cotopaxi", 470210, 4),
        ("Imbabura", 469879, 4),
        ("Santa_Elena", 385735, 4),
        ("Canar", 227578, 3),
        ("Bolivar", 199078, 3),
        ("Sucumbios", 199014, 3),
        ("Morona_Santiago", 192508, 3),
        ("Orellana", 182166, 3),
        ("Carchi", 172828, 3),
        ("Napo", 131675, 2),
        ("Pastaza", 111915, 2),
        ("Zamora_Chinchipe", 110973, 2),
        ("Galapagos", 28583, 2),
    ]
    for idx, (prov, pop, seats) in enumerate(provs_censo_2022, 1):
        add(
            f"S1_ESC_{idx:02d}",
            "constitucion_y_escanos_montecristi",
            1,
            "constitucion-de-la-republica-del-ecuador",
            "art-118",
            f"Censo INEC 2022 — Escaños {prov} ({pop} hab.) = {seats} (Art. 118 CRE / Art. 150 CD)",
            "ejecutable_lean",
            f"LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 {pop}",
            str(seats),
            "LeyesEc.Fase7B.NivelA.CodigoDemocracia",
            "CRE:Art118:CensoINEC2022",
        )

    # Cruce agregado 128 vs 130 / 149 vs 151 y fronteras exactas 150.000 / 200.000
    s1_extra = [
        ("S1_MC_01", "art-118", "Total provincial literal CRE Art. 118 (24 provincias sin desdoblar DMQ) = 128",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalProvincialesLiteralCRE118", "128", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE:Art118:128_literal"),
        ("S1_MC_02", "art-118", "Total Asamblea literal CRE Art. 118 (15 + 128 + 6) = 149",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalAsambleaLiteralCRE118", "149", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE:Art118:149_literal"),
        ("S1_MC_03", "art-118", "Total provincial/distrital CNE 2025 (Art. 150 CD con desdoblamiento DMQ + Resto Pichincha) = 130",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalProvincialesCNE2025ConDMQ", "130", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CD:Art150:130_cne2025"),
        ("S1_MC_04", "art-118", "Total Asamblea CNE 2025 (15 nacionales + 130 provinciales/DMQ + 6 exterior) = 151",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalAsambleaCNE2025ConDMQ", "151", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CD:Art150:151_cne2025"),
        ("S1_MC_05", "art-118", "Delta exacto CNE 2025 (130) - Literal CRE Art. 118 (128) = +2 escaños por desdoblamiento DMQ",
         "(LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalProvincialesCNE2025ConDMQ - LeyesEc.Fase7B.NivelA.CodigoDemocracia.totalProvincialesLiteralCRE118)", "2", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118_vs_CD150:delta_2"),
        ("S1_MC_06", "art-118", "Frontera estricta > 150.000: exactamente 150.000 hab. otorga 2 escaños",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 150000", "2", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118:frontera_150000"),
        ("S1_MC_07", "art-118", "Frontera estricta > 150.000: 150.001 hab. otorga 3 escaños",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 150001", "3", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118:frontera_150001"),
        ("S1_MC_08", "art-118", "Frontera 200.000 exactos otorga 3 escaños",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 200000", "3", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118:frontera_200000"),
        ("S1_MC_09", "art-118", "Frontera 350.000 exactos otorga 3 escaños (resto 150.000 no supera 150.000)",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 350000", "3", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118:frontera_350000"),
        ("S1_MC_10", "art-118", "Frontera 350.001 otorga 4 escaños (resto 150.001 > 150.000)",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.escanosPorCircunscripcionArt150 350001", "4", "LeyesEc.Fase7B.NivelA.CodigoDemocracia", "CRE118:frontera_350001"),
        ("S1_CRE_01", "art-425", "Pirámide Art. 425 CRE tiene exactamente 9 peldaños",
         "LeyesEc.Jerarquia.todosLosPeldanos425.length", "9", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_02", "art-425", "Constitución (rango 1) prevalece estrictamente sobre Ley Orgánica (rango 3)",
         "LeyesEc.Jerarquia.rangoPeldano .constitucion < LeyesEc.Jerarquia.rangoPeldano .leyOrganica", "True", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_03", "art-425", "Código Orgánico tiene rango de Ley Orgánica (3) y prevalece sobre Código Ordinario (4)",
         "LeyesEc.Jerarquia.peldanoDeTipo .codigoOrganico == .leyOrganica", "true", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_04", "art-425", "Código Ordinario tiene rango de Ley Ordinaria (4)",
         "LeyesEc.Jerarquia.peldanoDeTipo .codigoOrdinario == .leyOrdinaria", "true", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_05", "art-425", "Reglamento General tiene rango 6 (Decreto/Reglamento), subordinado a Ley Ordinaria",
         "LeyesEc.Jerarquia.rangoPeldano (LeyesEc.Jerarquia.peldanoDeTipo .reglamentoGeneral)", "6", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_06", "art-425", "Ordenanza distrital tiene rango 5, superior a ordenanza cantonal (rango 7)",
         "LeyesEc.Jerarquia.rangoPeldano .normaRegionalOrdenanzaDistrital < LeyesEc.Jerarquia.rangoPeldano .ordenanza", "True", "LeyesEc.Jerarquia", ""),
        ("S1_CRE_07", "art-1", "Constitución 100 % particionada en Fase 7A: exactamente 507 unidades",
         "LeyesEc.Fase7.Constitucion.particionConstitucion507.length", "507", "LeyesEc.Fase7.Constitucion100", ""),
        ("S1_CRE_08", "art-225", "Catálogo institucional Art. 225 CRE: 197 instituciones del Estado formalizadas",
         "LeyesEc.Instituciones.catalogoInstituciones.length", "197", "LeyesEc.Instituciones", ""),
        ("S1_CRE_09", "art-225", "Grafo estatal tipado de exactamente 7 relaciones semánticas",
         "LeyesEc.Instituciones.todosLosTiposRelacionEstatal.length", "7", "LeyesEc.Instituciones", ""),
        ("S1_CRE_10", "art-1", "Arquitectura de Gobierno Completo tiene 4 pilares de primer nivel",
         "LeyesEc.Normativa.cuatroPilaresGobierno.length", "4", "LeyesEc.Normativa", ""),
        ("S1_CRE_11", "art-286", "Regla fiscal Art. 286 CRE: egresos permanentes 1000 <= ingresos permanentes 1000 cumple",
         "LeyesEc.Fase7B.NivelA.COPLAFIP.cumpleReglaFiscalArt286_COPLAFIP ⟨1000⟩ ⟨1000⟩ false", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP", ""),
        ("S1_CRE_12", "art-286", "Regla fiscal Art. 286 CRE: déficit permanente sin excepción constitucional viola regla",
         "LeyesEc.Fase7B.NivelA.COPLAFIP.cumpleReglaFiscalArt286_COPLAFIP ⟨1000⟩ ⟨1001⟩ false", "false", "LeyesEc.Fase7B.NivelA.COPLAFIP", ""),
    ]
    for cid, art, desc, expr, exp, mod, mc in s1_extra:
        add(cid, "constitucion_y_escanos_montecristi", 1, "constitucion-de-la-republica-del-ecuador", art, desc, "ejecutable_lean", expr, exp, mod, mc)

    # =========================================================================
    # SUITE 2: Peldaño 2 (2A–2E: DDHH, Bloque Pro Homine, CAN, Sectoriales, Capa 2E) (42 casos)
    # =========================================================================
    s2 = [
        ("S2_2A_01", "peldano2-inventario", "2A", "Sub-catálogo reconciliado 2A contiene exactamente 26 tratados fechados", "LeyesEc.Fase7B.Peldano2.Inventario2A.catalogoTratados2A.length", "26", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2A_02", "peldano2-inventario", "art-419", "Art. 419 CRE: tratado de DDHH requiere aprobación previa de Asamblea Nacional", "LeyesEc.Fase7B.Peldano2.Inventario2A.requiereAprobacionAsambleaArt419 .derechosYGarantiasConstitucionales", "true", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2A_03", "peldano2-inventario", "art-419", "Art. 419 CRE: acuerdo comercial requiere aprobación previa de Asamblea Nacional", "LeyesEc.Fase7B.Peldano2.Inventario2A.requiereAprobacionAsambleaArt419 .acuerdoComercial", "true", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2A_04", "peldano2-inventario", "art-419", "Art. 419 CRE: materia administrativa fuera de los 8 numerales no exige aprobación legislativa", "LeyesEc.Fase7B.Peldano2.Inventario2A.requiereAprobacionAsambleaArt419 .otraSinReservaArt419", "false", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2A_05", "peldano2-inventario", "art-419", "Art. 419 CRE: tratados de límites territoriales exigen aprobación legislativa", "LeyesEc.Fase7B.Peldano2.Inventario2A.requiereAprobacionAsambleaArt419 .materiaTerritorialOLimites", "true", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2A_06", "peldano2-inventario", "art-419", "Art. 419 CRE: tratados sobre patrimonio natural o agua exigen aprobación legislativa", "LeyesEc.Fase7B.Peldano2.Inventario2A.requiereAprobacionAsambleaArt419 .patrimonioNaturalOAgua", "true", "LeyesEc.Fase7B.Peldano2.Inventario2A"),
        ("S2_2B_01", "cadh-pacto-san-jose-1969", "art-424", "Pro homine Art. 424 inc. 2 CRE: tratado DDHH más favorable (nivel 9 > 7) prevalece sobre CRE", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.resolverConflictoBloqueDDHH ⟨\"CRE\", false, .constitucion, 7, false⟩ ⟨\"CADH\", true, .tratadoConvenioInternacional, 9, false⟩ == .prevaleceTratadoDDHHProHomine", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_02", "cadh-pacto-san-jose-1969", "art-424", "Pro homine Art. 424 inc. 2 CRE: si CRE es igual o más favorable (9 >= 7), prevalece CRE", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.resolverConflictoBloqueDDHH ⟨\"CRE\", false, .constitucion, 9, false⟩ ⟨\"CADH\", true, .tratadoConvenioInternacional, 7, false⟩ == .prevaleceConstitucion", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_03", "cadh-pacto-san-jose-1969", "art-426", "Art. 426 CRE: aplicación directa de tratado DDHH aun sin invocación ni ley secundaria", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.aplicableDirectamenteArt426 ⟨\"CADH\", true, .tratadoConvenioInternacional, 9, false⟩ false", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_04", "cadh-pacto-san-jose-1969", "art-7.5", "CADH Art. 7.5: presentación ante juez dentro de 24h cumple estándar", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.cumpleControlJudicialCADH ⟨24⟩", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_05", "cadh-pacto-san-jose-1969", "art-7.5", "CADH Art. 7.5: retención de 25h sin control judicial viola estándar", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.cumpleControlJudicialCADH ⟨25⟩", "false", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_06", "oit-c138-edad-minima", "art-2", "OIT C138: edad mínima 14 años inadmisible para empleo ordinario en Ecuador", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.admisibleEmpleoOIT ⟨14⟩ false", "false", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_07", "oit-c138-edad-minima", "art-2", "OIT C138: edad mínima 15 años admisible para empleo no peligroso", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.admisibleEmpleoOIT ⟨15⟩ false", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_08", "oit-c182-peores-formas-trabajo-infantil", "art-3", "OIT C182: trabajo peligroso prohibido absolutamente a los 17 años", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.admisibleEmpleoOIT ⟨17⟩ true", "false", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_09", "oit-c182-peores-formas-trabajo-infantil", "art-3", "OIT C182: adulto de 18 años habilitado para trabajo riesgoso regulado", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.admisibleEmpleoOIT ⟨18⟩ true", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_10", "oit-c169-pueblos-indigenas", "art-6", "OIT C169 / Sarayaku: proyecto extractivo en territorio indígena con consulta previa completa válido", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.proyectoValidoOIT169 ⟨true, true, true, true, true⟩", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_11", "oit-c169-pueblos-indigenas", "art-6", "OIT C169 / Sarayaku: consulta posterior a la autorización invalida el proyecto", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.proyectoValidoOIT169 ⟨true, true, true, true, false⟩", "false", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_12", "oit-c169-pueblos-indigenas", "art-6", "OIT C169: proyecto fuera de territorio indígena no exige consulta previa indígena", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.proyectoValidoOIT169 ⟨false, false, false, false, false⟩", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_13", "oit-c100-igualdad-remuneracion", "art-2", "OIT C100 / CEDAW: igual valor con igual salario cumple", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.cumpleIgualdadRemuneracionOIT100 true ⟨120000⟩ ⟨120000⟩", "true", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2B_14", "oit-c100-igualdad-remuneracion", "art-2", "OIT C100 / CEDAW: brecha salarial en trabajo de igual valor infringe convenio", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B.cumpleIgualdadRemuneracionOIT100 true ⟨120000⟩ ⟨110000⟩", "false", "LeyesEc.Fase7B.Peldano2.DdhhBloque2B"),
        ("S2_2C_01", "can-acuerdo-cartagena-1969", "primacia", "Primacía CAN desplaza Ley Orgánica interna incompatible sin derogarla", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.resolverColisionCANvsInterna .leyOrganica true true == .aplicaDecisionCANDesplazaInterna", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_02", "can-acuerdo-cartagena-1969", "primacia", "Primacía CAN desplaza Ley Ordinaria interna incompatible", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.resolverColisionCANvsInterna .leyOrdinaria true true == .aplicaDecisionCANDesplazaInterna", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_03", "can-acuerdo-cartagena-1969", "complemento", "Complemento indispensable: norma interna compatible con CAN sigue aplicable", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.resolverColisionCANvsInterna .leyOrganica true false == .aplicaNormaInternaComplementoIndispensable", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_04", "can-decision-486-propiedad-industrial", "art-50", "Decisión 486 CAN: patente de invención vigente al año 20", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.patenteVigenteD486 ⟨20⟩", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_05", "can-decision-486-propiedad-industrial", "art-50", "Decisión 486 CAN: patente vencida al año 21", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.patenteVigenteD486 ⟨21⟩", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_06", "can-decision-486-propiedad-industrial", "art-165", "Decisión 486 CAN: cancelación de marca por 3 años consecutivos sin uso injustificado", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.procedeCancelacionMarcaFaltaUsoD486 ⟨3⟩ false", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_07", "can-decision-486-propiedad-industrial", "art-165", "Decisión 486 CAN: 2 años sin uso no alcanzan para cancelar marca", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.procedeCancelacionMarcaFaltaUsoD486 ⟨2⟩ false", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_08", "can-decision-486-propiedad-industrial", "art-146", "Decisión 486 CAN: oposición marcaria en día 30 oportuna; día 31 extemporánea", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.oposicionMarcaOportunaD486 ⟨30⟩ && !(LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.oposicionMarcaOportunaD486 ⟨31⟩)", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_09", "can-decision-578-doble-tributacion", "art-3", "Decisión 578 CAN: renta de fuente Colombia exonerada en Ecuador (principio fuente exclusiva)", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.gravableEnPaisDomicilioD578 .colombia .ecuador false", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_10", "can-decision-578-doble-tributacion", "art-3", "Decisión 578 CAN: renta de fuente Perú exonerada en Ecuador", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.gravableEnPaisDomicilioD578 .peru .ecuador false", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_11", "can-decision-578-doble-tributacion", "art-3", "Decisión 578 CAN: renta de tercer país no CAN sí gravable en Ecuador bajo renta mundial", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.gravableEnPaisDomicilioD578 .terceroNoCAN .ecuador false", "true", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_12", "can-decision-584-seguridad-salud-trabajo", "art-11", "Decisión 584 CAN: omisión de EPP gratuito infringe obligación patronal andina", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.cumpleObligacionEmpleadorD584 true false true", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2C_13", "can-decision-571-valor-aduana", "art-3", "Decisión 571 CAN: si valor de transacción es aceptable, solo método 1 es válido", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C.valoracionAduaneraValidaD571 .m2MercanciasIdenticas true", "false", "LeyesEc.Fase7B.Peldano2.ComunidadAndina2C"),
        ("S2_2D_01", "convencion-viena-1969-tratados", "art-27", "CVDT Art. 27: prohibido invocar ley interna para incumplir tratado vigente", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.puedeAlegarDerechoInternoParaIncumplirCVDT true false", "false", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_02", "convencion-nueva-york-1958-arbitraje", "art-V", "NY 1958 + Art. 422 CRE: laudo arbitral comercial extranjero con debido proceso homologable", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.procedeReconocimientoLaudoNY58 ⟨true, true, true, true, true, false⟩", "true", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_03", "convencion-nueva-york-1958-arbitraje", "art-V", "NY 1958: violación de debido proceso impide reconocimiento del laudo", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.procedeReconocimientoLaudoNY58 ⟨true, false, true, true, true, false⟩", "false", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_04", "acuerdo-escazu-2018", "art-5", "Acuerdo de Escazú: entrega de información ambiental en día 30 hábil oportuna", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.entregaInfoAmbientalEnPlazoEscazu ⟨30⟩ false", "true", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_05", "acuerdo-escazu-2018", "art-5", "Acuerdo de Escazú: día 31 sin prórroga notificada vence plazo", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.entregaInfoAmbientalEnPlazoEscazu ⟨31⟩ false", "false", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_06", "acuerdo-escazu-2018", "art-5", "Acuerdo de Escazú: con prórroga excepcional notificada límite es 40 días (41 vence)", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.entregaInfoAmbientalEnPlazoEscazu ⟨40⟩ true && !(LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.entregaInfoAmbientalEnPlazoEscazu ⟨41⟩ true)", "true", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2D_07", "acuerdo-omc-adpic-1994", "art-33", "ADPIC Art. 33: piso mínimo de 20 años para patentes (19 incumple, 20 cumple)", "!(LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.leyInternaCumplePisoPatenteADPIC ⟨19⟩) && LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D.leyInternaCumplePisoPatenteADPIC ⟨20⟩", "true", "LeyesEc.Fase7B.Peldano2.TratadosSectoriales2D"),
        ("S2_2E_01", "capa-interpretativa-2E", "2E", "Capa interpretativa 2E (Corte IDH / TJCAN) contiene 6 precedentes vinculados a 2A", "LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E.catalogoCapaInterpretativa2E.length", "6", "LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E"),
        ("S2_2E_02", "capa-interpretativa-2E", "2E", "Integridad tipológica 2E: ningún pronunciamiento interpretativo se clasifica como tratado Peldaño 2", "LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E.capa2EIntegridadReferencial", "true", "LeyesEc.Fase7B.Peldano2.CapaInterpretativa2E"),
    ]
    for cid, norma, art, desc, expr, exp, mod in s2:
        add(cid, "peldano2_ddhh_can_sectoriales", 2, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    # =========================================================================
    # SUITE 3: Sentencias CC Moduladas / Diferidas (61-21-IN/23, 10-18-CN/19, 11-18-CN/19) (24 casos)
    # =========================================================================
    s3 = [
        ("S3_CC_01", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 antes de notificación (30-11-2023): sin modulación CC", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23 20231130 20261215 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_02", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 inicio ventana diferida (01-12-2023): eficacia provisional diferida", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23 20231201 20261215 == .inconstitucionalConEficaciaDiferidaProvisional", "true"),
        ("S3_CC_03", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 mitad ventana diferida (15-03-2024): eficacia provisional diferida", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23 20240315 20261215 == .inconstitucionalConEficaciaDiferidaProvisional", "true"),
        ("S3_CC_04", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 último día ventana diferida (31-05-2024): todavía eficacia provisional", "LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21 20240531 20261215 false", "true"),
        ("S3_CC_05", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 vencido plazo diferido (01-06-2024): expulsada definitivamente", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23 20240601 20261215 == .expulsadaPorInconstitucionalidad", "true"),
        ("S3_CC_06", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 post-plazo (01-06-2024) sin ordenanza: cobro por resolución administrativa inválido", "LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21 20240601 20261215 false", "false"),
        ("S3_CC_07", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 post-plazo (2025-01-10) con ordenanza sustitutiva del Concejo: válido Art. 301 CRE", "LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21 20250110 20261215 true", "true"),
        ("S3_CC_08", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 bitemporalidad conocimiento previo (fCon=20231120): fallo aún no notificado", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23 20240601 20231120 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_09", "10-18-CN/19", "art-81-cc-y-art-52-logidc", "10-18-CN/19 víspera R.O. Ed. Const. 96 (07-07-2019): sin modulación erga omnes aún", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_10_18_CN_19 20190707 20261215 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_10", "10-18-CN/19", "art-81-cc-y-art-52-logidc", "10-18-CN/19 desde publicación R.O. (08-07-2019): vigente con tenor sustituido CC", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_10_18_CN_19 20190708 20261215 == .vigenteConTenorSustituidoCC", "true"),
        ("S3_CC_11", "10-18-CN/19", "art-81-cc-y-art-52-logidc", "10-18-CN/19 conocimiento en fecha de sentencia (12-06-2019) previo a R.O. (08-07-2019): aún sin efecto erga omnes", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_10_18_CN_19 20190708 20190612 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_12", "10-18-CN/19", "art-81-cc-y-art-52-logidc", "10-18-CN/19 al corte 2026-12-15: vigente con tenor sustituido", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_10_18_CN_19 20261215 20261215 == .vigenteConTenorSustituidoCC", "true"),
        ("S3_CC_13", "11-18-CN/19", "art-67", "11-18-CN/19 víspera R.O. (07-07-2019): sin interpretación conforme erga omnes aún", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_11_18_CN_19 20190707 20261215 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_14", "11-18-CN/19", "art-67", "11-18-CN/19 desde publicación R.O. (08-07-2019): vigente con interpretación conforme vinculante", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_11_18_CN_19 20190708 20261215 == .vigenteConInterpretacionConformeCC", "true"),
        ("S3_CC_15", "11-18-CN/19", "art-67", "11-18-CN/19 conocimiento previo a R.O. (07-07-2019): no surte efecto todavía", "LeyesEc.Fase7B.CcModuladas.evaluarPrecedenciaBitemporalCC LeyesEc.Fase7B.CcModuladas.sentencia_11_18_CN_19 20190708 20190707 == .vigenteSinModulacionCC", "true"),
        ("S3_CC_16", "10-18-CN/19+11-18-CN/19", "art-67+81", "Efecto conjunto 10-18-CN/19 + 11-18-CN/19: exigible en Registro Civil desde 08-07-2019 sin reforma constitucional previa", "LeyesEc.Fase7B.CcModuladas.matrimonioIgualitarioExigibleRegistroCivil 20190708 20190708 false", "true"),
        ("S3_CC_17", "10-18-CN/19+11-18-CN/19", "art-67+81", "Efecto conjunto 10-18-CN/19 + 11-18-CN/19 en 2026-12-15 sin reforma previa: exigible", "LeyesEc.Fase7B.CcModuladas.matrimonioIgualitarioExigibleRegistroCivil 20261215 20261215 false", "true"),
        ("S3_CC_18", "10-18-CN/19+11-18-CN/19", "art-67+81", "Efecto conjunto 10-18-CN/19 + 11-18-CN/19 antes de publicación (07-07-2019): no exigible aún", "LeyesEc.Fase7B.CcModuladas.matrimonioIgualitarioExigibleRegistroCivil 20190707 20261215 false", "false"),
        ("S3_CC_19", "10-18-CN/19", "vinculo-2E", "Vínculo de 10-18-CN/19 a OC-24/17 en Capa 2E", "LeyesEc.Fase7B.CcModuladas.sentencia_10_18_CN_19.vinculoCapa2E == some \"corte-idh-oc-24-17\"", "true"),
        ("S3_CC_20", "11-18-CN/19", "vinculo-2E", "Vínculo de 11-18-CN/19 a OC-24/17 en Capa 2E", "LeyesEc.Fase7B.CcModuladas.sentencia_11_18_CN_19.vinculoCapa2E == some \"corte-idh-oc-24-17\"", "true"),
        ("S3_CC_21", "61-21-IN/23", "vinculo-2E", "61-21-IN/23 es control puramente interno Art. 301 CRE (sin vínculo 2E)", "LeyesEc.Fase7B.CcModuladas.sentencia_61_21_IN_23.vinculoCapa2E == none", "true"),
        ("S3_CC_22", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 año 2026 sin ordenanza: inaplicable", "LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21 20261215 20261215 false", "false"),
        ("S3_CC_23", "61-21-IN/23", "arts-1675-1682-1689", "61-21-IN/23 año 2026 con ordenanza Concejo: aplicable", "LeyesEc.Fase7B.CcModuladas.peajePorResolucionAdministrativaValido61_21 20261215 20261215 true", "true"),
        ("S3_CC_24", "catalogo-cc", "art-436", "Catálogo CC moduladas contiene exactamente los 3 precedentes obligatorios", "LeyesEc.Fase7B.CcModuladas.catalogoSentenciasCCModuladas.length", "3"),
    ]
    for cid, norma, art, desc, expr, exp in s3:
        add(cid, "sentencias_cc_moduladas_bitemporal", 1, norma, art, desc, "ejecutable_lean", expr, exp, "LeyesEc.Fase7B.CcModuladas")

    # =========================================================================
    # SUITE 4: Peldaño 3 Nivel A (20 Códigos y Leyes Orgánicas estructurales × 6 casos = 120 casos)
    # =========================================================================
    s4 = [
        # 1. COIP (6)
        ("S4_COIP_01", "codigo-organico-integral-penal", "art-59", "COIP Art. 59 vigente: tope 40a general y hasta 60a (máx 2x pena más grave) en 3+ delitos dolosos autónomos", "LeyesEc.Fase7B.NivelA.COIP.penaPrivativaAcumuladaArt59 ⟨45⟩ ⟨25⟩ false == ⟨40⟩ && LeyesEc.Fase7B.NivelA.COIP.penaPrivativaAcumuladaArt59 ⟨75⟩ ⟨35⟩ true == ⟨60⟩", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        ("S4_COIP_02", "codigo-organico-integral-penal", "art-529", "COIP Art. 529: flagrancia a las 24h en plazo; 25h fuera de plazo", "LeyesEc.Fase7B.NivelA.COIP.audienciaFlagranciaEnPlazoArt529 ⟨24⟩ && !(LeyesEc.Fase7B.NivelA.COIP.audienciaFlagranciaEnPlazoArt529 ⟨25⟩)", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        ("S4_COIP_03", "codigo-organico-integral-penal", "art-541", "COIP Art. 541: prisión preventiva pena <=5a caduca al mes 6", "LeyesEc.Fase7B.NivelA.COIP.prisionPreventivaCaducadaArt541 ⟨5⟩ ⟨6⟩ false false", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        ("S4_COIP_04", "codigo-organico-integral-penal", "art-541", "COIP Art. 541: prisión preventiva pena >5a no caduca al mes 11 pero sí al mes 12", "!(LeyesEc.Fase7B.NivelA.COIP.prisionPreventivaCaducadaArt541 ⟨6⟩ ⟨11⟩ false false) && LeyesEc.Fase7B.NivelA.COIP.prisionPreventivaCaducadaArt541 ⟨6⟩ ⟨12⟩ false false", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        ("S4_COIP_05", "codigo-organico-integral-penal", "art-592", "COIP Art. 592 vigente: instrucción fiscal topada en 120d ordinaria, 75d tránsito y 60d flagrancia", "LeyesEc.Fase7B.NivelA.COIP.plazoMaximoInstruccionFiscalArt592 .ordinaria true true == ⟨120⟩ && LeyesEc.Fase7B.NivelA.COIP.plazoMaximoInstruccionFiscalArt592 .transito true true == ⟨75⟩ && LeyesEc.Fase7B.NivelA.COIP.plazoMaximoInstruccionFiscalArt592 .flagrancia true true == ⟨60⟩", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        ("S4_COIP_06", "codigo-organico-integral-penal", "art-417", "COIP Art. 417: delito imprescriptible devuelve none; delito pena 3a prescribe en piso de 5a", "LeyesEc.Fase7B.NivelA.COIP.plazoPrescripcionAccionPenalArt417 ⟨10⟩ true == none && LeyesEc.Fase7B.NivelA.COIP.plazoPrescripcionAccionPenalArt417 ⟨3⟩ false == some ⟨5⟩", "true", "LeyesEc.Fase7B.NivelA.COIP"),
        # 2. COGEP (6)
        ("S4_COGEP_01", "codigo-organico-general-de-procesos", "art-55", "COGEP Art. 55: citación con 3 boletas en días distintos válida; 2 inválida", "LeyesEc.Fase7B.NivelA.COGEP.citacionBoletasValidaArt55 3 true && !(LeyesEc.Fase7B.NivelA.COGEP.citacionBoletasValidaArt55 2 true)", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        ("S4_COGEP_02", "codigo-organico-general-de-procesos", "art-56", "COGEP Art. 56: 3 publicaciones prensa día 10 -> contestación arranca día 30", "LeyesEc.Fase7B.NivelA.COGEP.inicioContestacionTrasPrensaArt56 3 ⟨10⟩ == some ⟨30⟩", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        ("S4_COGEP_03", "codigo-organico-general-de-procesos", "art-146", "COGEP Art. 146: calificación demanda 5d en término, 6d vencido", "LeyesEc.Fase7B.NivelA.COGEP.evaluarCalificacionDemandaArt146 ⟨5⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.COGEP.evaluarCalificacionDemandaArt146 ⟨6⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        ("S4_COGEP_04", "codigo-organico-general-de-procesos", "art-291", "COGEP Art. 291: contestación ordinaria 30d en término, 31d extemporánea", "LeyesEc.Fase7B.NivelA.COGEP.evaluarContestacionCOGEP .ordinario ⟨30⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.COGEP.evaluarContestacionCOGEP .ordinario ⟨31⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        ("S4_COGEP_05", "codigo-organico-general-de-procesos", "art-333", "COGEP Art. 333: sumario general 15d; niñez/embarazo 10d", "LeyesEc.Fase7B.NivelA.COGEP.plazoContestacionCOGEP .sumarioGeneral == ⟨15⟩ && LeyesEc.Fase7B.NivelA.COGEP.plazoContestacionCOGEP .sumarioNinezODespidoEmbarazada == ⟨10⟩", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        ("S4_COGEP_06", "codigo-organico-general-de-procesos", "art-245", "COGEP Art. 245: abandono a 6 meses salvo materia excluida (niñez/laboral)", "LeyesEc.Fase7B.NivelA.COGEP.procedeAbandonoProcesoArt245 ⟨6⟩ false && !(LeyesEc.Fase7B.NivelA.COGEP.procedeAbandonoProcesoArt245 ⟨12⟩ true)", "true", "LeyesEc.Fase7B.NivelA.COGEP"),
        # 3. COOTAD (6)
        ("S4_COOTAD_01", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-192", "COOTAD Art. 192: asignación GAD 21% permanentes + 10% no permanentes", "LeyesEc.Fase7B.NivelA.COOTAD.asignacionMinimaGAD_Art192 ⟨100000⟩ ⟨50000⟩ == ⟨26000⟩", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        ("S4_COOTAD_02", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-198", "COOTAD Art. 198: distribución 30% permanente / 70% inversión cumple", "LeyesEc.Fase7B.NivelA.COOTAD.distribucionTransferenciasGADValidaArt198 ⟨3000⟩ ⟨7000⟩", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        ("S4_COOTAD_03", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-198", "COOTAD Art. 198: gasto permanente 30.01% incumple tope", "!(LeyesEc.Fase7B.NivelA.COOTAD.cumpleTopeGastoPermanenteArt198 ⟨3001⟩ ⟨10000⟩)", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        ("S4_COOTAD_04", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-245", "COOTAD Art. 245: presupuesto GAD 2 sesiones al 10-dic válido; 11-dic fuera de plazo", "LeyesEc.Fase7B.NivelA.COOTAD.presupuestoGADAprobadoEnPlazoArt245 2 12 10 && !(LeyesEc.Fase7B.NivelA.COOTAD.presupuestoGADAprobadoEnPlazoArt245 2 12 11)", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        ("S4_COOTAD_05", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-568", "COOTAD Art. 568: tasa municipal con iniciativa Alcalde, mayoría Concejo y Ordenanza válida", "LeyesEc.Fase7B.NivelA.COOTAD.tasaMunicipalValidaArt322_568 1 8 15 true", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        ("S4_COOTAD_06", "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-568", "COOTAD Art. 568: tasa creada sin ordenanza es nula (coherente con 61-21-IN/23)", "!(LeyesEc.Fase7B.NivelA.COOTAD.tasaMunicipalValidaArt322_568 1 15 15 false)", "true", "LeyesEc.Fase7B.NivelA.COOTAD"),
        # 4. COPLAFIP (6)
        ("S4_COPLAFIP_01", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-106", "COPLAFIP Art. 106: proforma reelección en día 30 oportuna; día 31 tardía", "LeyesEc.Fase7B.NivelA.COPLAFIP.envioProformaReeleccionOportunoArt106 ⟨30⟩ && !(LeyesEc.Fase7B.NivelA.COPLAFIP.envioProformaReeleccionOportunoArt106 ⟨31⟩)", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        ("S4_COPLAFIP_02", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-115", "COPLAFIP Art. 115: compromiso sin certificación previa absolutamente prohibido", "!(LeyesEc.Fase7B.NivelA.COPLAFIP.compromisoPresupuestarioValidoArt115 0 100 1000)", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        ("S4_COPLAFIP_03", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-115", "COPLAFIP Art. 115: compromiso que excede monto certificado inválido", "!(LeyesEc.Fase7B.NivelA.COPLAFIP.compromisoPresupuestarioValidoArt115 1 501 500)", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        ("S4_COPLAFIP_04", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-126", "COPLAFIP Art. 126: deuda para infraestructura permitida; deuda para gasto corriente prohibida", "LeyesEc.Fase7B.NivelA.COPLAFIP.endeudamientoPermitidoArt126 .proyectoInfraestructuraConCapacidadPago && !(LeyesEc.Fase7B.NivelA.COPLAFIP.endeudamientoPermitidoArt126 .gastoCorrientePermanente)", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        ("S4_COPLAFIP_05", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-124", "COPLAFIP techo prudencial 40% PIB cumple exacto y rechaza 40.01%", "LeyesEc.Fase7B.NivelA.COPLAFIP.deudaDentroTechoPrudencial ⟨4000⟩ ⟨10000⟩ && !(LeyesEc.Fase7B.NivelA.COPLAFIP.deudaDentroTechoPrudencial ⟨4001⟩ ⟨10000⟩)", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        ("S4_COPLAFIP_06", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-286", "COPLAFIP/CRE Art. 286: excepción constitucional salud/educación/justicia habilita financiamiento", "LeyesEc.Fase7B.NivelA.COPLAFIP.cumpleReglaFiscalArt286_COPLAFIP ⟨1000⟩ ⟨1200⟩ true", "true", "LeyesEc.Fase7B.NivelA.COPLAFIP"),
        # 5. COA (6)
        ("S4_COA_01", "codigo-organico-administrativo", "art-207", "COA Art. 207: silencio administrativo positivo opera al día 31", "!(LeyesEc.Fase7B.NivelA.COA.operaSilencioAdministrativoPositivoArt207 ⟨30⟩ false false) && LeyesEc.Fase7B.NivelA.COA.operaSilencioAdministrativoPositivoArt207 ⟨31⟩ false false", "true", "LeyesEc.Fase7B.NivelA.COA"),
        ("S4_COA_02", "codigo-organico-administrativo", "art-207", "COA Art. 207: silencio positivo excluido en solicitudes LOTAIP", "!(LeyesEc.Fase7B.NivelA.COA.operaSilencioAdministrativoPositivoArt207 ⟨90⟩ true false)", "true", "LeyesEc.Fase7B.NivelA.COA"),
        ("S4_COA_03", "codigo-organico-administrativo", "art-212", "COA Art. 212: abandono a los 2 meses salvo impulso de oficio", "LeyesEc.Fase7B.NivelA.COA.procedeAbandonoProcedimientoArt212 ⟨2⟩ true false && !(LeyesEc.Fase7B.NivelA.COA.procedeAbandonoProcedimientoArt212 ⟨2⟩ true true)", "true", "LeyesEc.Fase7B.NivelA.COA"),
        ("S4_COA_04", "codigo-organico-administrativo", "art-224", "COA Art. 224: apelación administrativa 10d en término, 11d vencido", "LeyesEc.Fase7B.NivelA.COA.evaluarApelacionCOA_Art224 ⟨10⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.COA.evaluarApelacionCOA_Art224 ⟨11⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.COA"),
        ("S4_COA_05", "codigo-organico-administrativo", "art-230", "COA Art. 230: resolución de apelación dentro de 1 mes oportuna", "LeyesEc.Fase7B.NivelA.COA.resolucionApelacionEnPlazoArt230 ⟨1⟩ && !(LeyesEc.Fase7B.NivelA.COA.resolucionApelacionEnPlazoArt230 ⟨2⟩)", "true", "LeyesEc.Fase7B.NivelA.COA"),
        ("S4_COA_06", "codigo-organico-administrativo", "art-245", "COA Art. 245: prescripción sancionadora 1a leve / 3a grave / 5a muy grave", "LeyesEc.Fase7B.NivelA.COA.potestadSancionadoraPrescritaArt245 .leve ⟨1⟩ && LeyesEc.Fase7B.NivelA.COA.potestadSancionadoraPrescritaArt245 .grave ⟨3⟩ && LeyesEc.Fase7B.NivelA.COA.potestadSancionadoraPrescritaArt245 .muyGrave ⟨5⟩", "true", "LeyesEc.Fase7B.NivelA.COA"),
        # 6. COFJ (6)
        ("S4_COFJ_01", "codigo-organico-de-la-funcion-judicial", "art-107", "COFJ Art. 107: 3 faltas injustificadas en el mes configuran infracción leve", "LeyesEc.Fase7B.NivelA.COFJ.configuraInfraccionLeveAtrasosArt107 3 && !(LeyesEc.Fase7B.NivelA.COFJ.configuraInfraccionLeveAtrasosArt107 2)", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        ("S4_COFJ_02", "codigo-organico-de-la-funcion-judicial", "art-108", "COFJ Art. 108: suspensión temporal hasta 30 días válida; 31 inválida", "LeyesEc.Fase7B.NivelA.COFJ.suspensionJudicialValidaArt108 ⟨30⟩ && !(LeyesEc.Fase7B.NivelA.COFJ.suspensionJudicialValidaArt108 ⟨31⟩)", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        ("S4_COFJ_03", "codigo-organico-de-la-funcion-judicial", "art-109", "COFJ Art. 109 num. 7 + CC 3-19-CN/20: sin declaratoria jurisdiccional previa no procede destitución", "!(LeyesEc.Fase7B.NivelA.COFJ.destitucionErrorInexcusableValidaArt109 true false)", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        ("S4_COFJ_04", "codigo-organico-de-la-funcion-judicial", "art-109", "COFJ Art. 109 num. 7: con declaratoria jurisdiccional previa sí procede", "LeyesEc.Fase7B.NivelA.COFJ.destitucionErrorInexcusableValidaArt109 true true", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        ("S4_COFJ_05", "codigo-organico-de-la-funcion-judicial", "art-109", "COFJ: causal no jurisdiccional no requiere declaratoria previa", "LeyesEc.Fase7B.NivelA.COFJ.destitucionErrorInexcusableValidaArt109 false false", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        ("S4_COFJ_06", "codigo-organico-de-la-funcion-judicial", "art-109", "COFJ: nivel 3 con declaratoria devuelve destitución; sin declaratoria sin sanción", "LeyesEc.Fase7B.NivelA.COFJ.sancionCOFJPorNivel 3 true == .destitucionArt109 && LeyesEc.Fase7B.NivelA.COFJ.sancionCOFJPorNivel 3 false == .sinSancion", "true", "LeyesEc.Fase7B.NivelA.COFJ"),
        # 7. COPCI (6)
        ("S4_COPCI_01", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-25", "COPCI Art. 25: dictamen MEF 60d en término, 61d vencido", "LeyesEc.Fase7B.NivelA.COPCI.evaluarDictamenMEFArt25 ⟨60⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.COPCI.evaluarDictamenMEFArt25 ⟨61⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        ("S4_COPCI_02", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-25", "COPCI Art. 25 vigente: silencio positivo de ente rector al día 16 sin pronunciamiento", "!(LeyesEc.Fase7B.NivelA.COPCI.silencioPositivoInformeEnteRectorArt25 ⟨15⟩ false) && LeyesEc.Fase7B.NivelA.COPCI.silencioPositivoInformeEnteRectorArt25 ⟨16⟩ false", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        ("S4_COPCI_03", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-53", "COPCI Art. 53 inc. 2: ante inconformidad prevalece categoría por ventas brutas sobre trabajadores", "LeyesEc.Fase7B.NivelA.COPCI.resolverCategoriaMIPYMEArt53 .micro .mediana == .mediana", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        ("S4_COPCI_04", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-53", "COPCI Art. 53 inc. 2: trabajador grande pero ventas pequeña -> prevalece pequeña", "LeyesEc.Fase7B.NivelA.COPCI.resolverCategoriaMIPYMEArt53 .grande .pequena == .pequena", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        ("S4_COPCI_05", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-110", "COPCI Art. 110 (ref. R.O. 461-S): base arancelaria = valor en aduana + flete", "LeyesEc.Fase7B.NivelA.COPCI.baseImponibleArancelariaArt110 ⟨10000⟩ ⟨1500⟩ == ⟨11500⟩", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        ("S4_COPCI_06", "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-191", "COPCI Art. 191: contravención lit. a = 1 SBU; lits. b-e = 5 SBU", "LeyesEc.Fase7B.NivelA.COPCI.multaContravencionAduaneraSBUArt191 .litA_ingresoZonaPrimaria == ⟨1⟩ && LeyesEc.Fase7B.NivelA.COPCI.multaContravencionAduaneraSBUArt191 .litBCDE_transmisionTardiaOIncumplimiento == ⟨5⟩", "true", "LeyesEc.Fase7B.NivelA.COPCI"),
        # 8. COMF (6)
        ("S4_COMF_01", "codigo-organico-monetario-y-financiero", "art-36", "COMF Art. 36: BCE prohibido de financiar directamente gasto PGE", "!(LeyesEc.Fase7B.NivelA.COMF.operacionBCEValidaArt36 true true)", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        ("S4_COMF_02", "codigo-organico-monetario-y-financiero", "art-36", "COMF Art. 36: operación BCE con respaldo de liquidez y sin financiamiento PGE válida", "LeyesEc.Fase7B.NivelA.COMF.operacionBCEValidaArt36 false true", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        ("S4_COMF_03", "codigo-organico-monetario-y-financiero", "art-162", "COMF Art. 162: captación pública exige autorización de Superintendencia", "!(LeyesEc.Fase7B.NivelA.COMF.entidadAutorizadaCaptarDepositosArt162 false) && LeyesEc.Fase7B.NivelA.COMF.entidadAutorizadaCaptarDepositosArt162 true", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        ("S4_COMF_04", "codigo-organico-monetario-y-financiero", "art-190", "COMF Art. 190: solvencia 9.00% cumple; 8.99% incumple", "LeyesEc.Fase7B.NivelA.COMF.cumpleSolvenciaPatrimonialArt190 ⟨900⟩ ⟨10000⟩ && !(LeyesEc.Fase7B.NivelA.COMF.cumpleSolvenciaPatrimonialArt190 ⟨899⟩ ⟨10000⟩)", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        ("S4_COMF_05", "codigo-organico-monetario-y-financiero", "art-328", "COMF Art. 328 vigente: COSEDE = max(2*FB, piso USD 32.000)", "LeyesEc.Fase7B.NivelA.COMF.coberturaSeguroDepositosArt328 ⟨5000000⟩ ⟨1190200⟩ true == ⟨3200000⟩ && LeyesEc.Fase7B.NivelA.COMF.coberturaSeguroDepositosArt328 ⟨5000000⟩ ⟨1800000⟩ true == ⟨3600000⟩", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        ("S4_COMF_06", "codigo-organico-monetario-y-financiero", "art-328", "COMF Art. 328: entidad no aportante a COSEDE tiene cobertura 0", "LeyesEc.Fase7B.NivelA.COMF.coberturaSeguroDepositosArt328 ⟨1000000⟩ ⟨1190200⟩ false == ⟨0⟩", "true", "LeyesEc.Fase7B.NivelA.COMF"),
        # 9. COESC (6)
        ("S4_COESC_01", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-201", "COESC Art. 201 vigente: año 70 post mortem aún protegido", "!(LeyesEc.Fase7B.NivelA.COESC.obraEnDominioPublicoArt201 ⟨70⟩)", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        ("S4_COESC_02", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-201", "COESC Art. 201 vigente: año 71 post mortem ingresa a dominio público", "LeyesEc.Fase7B.NivelA.COESC.obraEnDominioPublicoArt201 ⟨71⟩", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        ("S4_COESC_03", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-291", "COESC Art. 291 vigente: patente vigente al año 20, vencida al 21 (coherente con D486 CAN)", "LeyesEc.Fase7B.NivelA.COESC.patenteCOESCVigenteArt291 ⟨20⟩ && !(LeyesEc.Fase7B.NivelA.COESC.patenteCOESCVigenteArt291 ⟨21⟩)", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        ("S4_COESC_04", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-365", "COESC Art. 365: marca vigente dentro de 10 años", "LeyesEc.Fase7B.NivelA.COESC.marcaVigenteORenovableArt365 ⟨10⟩ ⟨0⟩", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        ("S4_COESC_05", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-365", "COESC Art. 365: marca renovable en mes 6 de gracia", "LeyesEc.Fase7B.NivelA.COESC.marcaVigenteORenovableArt365 ⟨11⟩ ⟨6⟩", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        ("S4_COESC_06", "codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion", "art-365", "COESC Art. 365: mes 7 post vencimiento caduca marca", "!(LeyesEc.Fase7B.NivelA.COESC.marcaVigenteORenovableArt365 ⟨11⟩ ⟨7⟩)", "true", "LeyesEc.Fase7B.NivelA.COESC"),
        # 10. CODA (6)
        ("S4_CODA_01", "codigo-organico-del-ambiente", "art-9", "CODA Art. 9: principio de precaución bloquea riesgo grave sin certeza científica", "!(LeyesEc.Fase7B.NivelA.CODA.actividadPermitidaPrincipioPrecaucionArt9 true false)", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        ("S4_CODA_02", "codigo-organico-del-ambiente", "art-9", "CODA Art. 9: sin riesgo grave o con certeza de inocuidad permitido", "LeyesEc.Fase7B.NivelA.CODA.actividadPermitidaPrincipioPrecaucionArt9 false false && LeyesEc.Fase7B.NivelA.CODA.actividadPermitidaPrincipioPrecaucionArt9 true true", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        ("S4_CODA_03", "codigo-organico-del-ambiente", "art-179", "CODA Art. 179: mediano y alto impacto exigen Estudio de Impacto Ambiental", "LeyesEc.Fase7B.NivelA.CODA.requiereEstudioYLicenciaAmbientalArt179 .mediano && LeyesEc.Fase7B.NivelA.CODA.requiereEstudioYLicenciaAmbientalArt179 .alto", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        ("S4_CODA_04", "codigo-organico-del-ambiente", "art-179", "CODA Art. 179: impacto bajo no exige EsIA completo", "!(LeyesEc.Fase7B.NivelA.CODA.requiereEstudioYLicenciaAmbientalArt179 .bajo)", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        ("S4_CODA_05", "codigo-organico-del-ambiente", "art-316", "CODA Art. 316: iniciar proyecto de bajo impacto sin autorización es infracción", "!(LeyesEc.Fase7B.NivelA.CODA.inicioObraAutorizadoArt316 .bajo false)", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        ("S4_CODA_06", "codigo-organico-del-ambiente", "art-324", "CODA Arts. 324–326 vigentes: multas base ambientales por grupo A..D (1.0..200 SBU)", "LeyesEc.Fase7B.NivelA.CODA.multaBaseAmbientalDecimasSBUArt324_326 .leve .grupoA == 10 && LeyesEc.Fase7B.NivelA.CODA.multaBaseAmbientalDecimasSBUArt324_326 .muyGrave .grupoD == 2000", "true", "LeyesEc.Fase7B.NivelA.CODA"),
        # 11. CodigoTributario (6)
        ("S4_CT_01", "codigo-tributario", "art-94", "CT Art. 94 vigente: caducidad determinadora declarada en 4 años (3 no, 4 sí)", "!(LeyesEc.Fase7B.NivelA.CodigoTributario.facultadDeterminadoraCaducadaArt94 ⟨3⟩ true) && LeyesEc.Fase7B.NivelA.CodigoTributario.facultadDeterminadoraCaducadaArt94 ⟨4⟩ true", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        ("S4_CT_02", "codigo-tributario", "art-94", "CT Art. 94 vigente: caducidad determinadora sin declaración en 6 años", "!(LeyesEc.Fase7B.NivelA.CodigoTributario.facultadDeterminadoraCaducadaArt94 ⟨5⟩ false) && LeyesEc.Fase7B.NivelA.CodigoTributario.facultadDeterminadoraCaducadaArt94 ⟨6⟩ false", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        ("S4_CT_03", "codigo-tributario", "art-55", "CT Art. 55 vigente: prescripción cobro 5 años solo si alegada por parte (prohibida de oficio)", "LeyesEc.Fase7B.NivelA.CodigoTributario.accionCobroPrescritaArt55 ⟨5⟩ true false && !(LeyesEc.Fase7B.NivelA.CodigoTributario.accionCobroPrescritaArt55 ⟨10⟩ false false)", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        ("S4_CT_04", "codigo-tributario", "art-55", "CT Art. 55: prescripción interrumpida no opera", "!(LeyesEc.Fase7B.NivelA.CodigoTributario.accionCobroPrescritaArt55 ⟨10⟩ true true)", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        ("S4_CT_05", "codigo-tributario", "art-115", "CT Art. 115: reclamo tributario 20d en término, 21d extemporáneo", "LeyesEc.Fase7B.NivelA.CodigoTributario.evaluarReclamoTributarioArt115 ⟨20⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.CodigoTributario.evaluarReclamoTributarioArt115 ⟨21⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        ("S4_CT_06", "codigo-tributario", "art-349", "CT Art. 349 vigente: multa contravención tributaria dentro [6% SBU, 3 SBU]", "LeyesEc.Fase7B.NivelA.CodigoTributario.multaContravencionTributariaValidaArt349 ⟨46000⟩ ⟨2760⟩ && !(LeyesEc.Fase7B.NivelA.CodigoTributario.multaContravencionTributariaValidaArt349 ⟨46000⟩ ⟨138001⟩)", "true", "LeyesEc.Fase7B.NivelA.CodigoTributario"),
        # 12. COESCOP (6)
        ("S4_COESCOP_01", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-119", "COESCOP Art. 119: 1 día ausencia = falta leve", "LeyesEc.Fase7B.NivelA.COESCOP.clasificarAusenciaInjustificadaArt119_121 ⟨1⟩ == .faltaLeve", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        ("S4_COESCOP_02", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-120", "COESCOP Art. 120: 2 días consecutivos = falta grave", "LeyesEc.Fase7B.NivelA.COESCOP.clasificarAusenciaInjustificadaArt119_121 ⟨2⟩ == .faltaGrave", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        ("S4_COESCOP_03", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-121", "COESCOP Art. 121: 3+ días consecutivos = falta muy grave", "LeyesEc.Fase7B.NivelA.COESCOP.clasificarAusenciaInjustificadaArt119_121 ⟨3⟩ == .faltaMuyGrave", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        ("S4_COESCOP_04", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-126", "COESCOP Art. 126: descargos falta leve 2d en término, 3d extemporáneo", "LeyesEc.Fase7B.NivelA.COESCOP.evaluarDescargosFaltaLeveArt126 ⟨2⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.COESCOP.evaluarDescargosFaltaLeveArt126 ⟨3⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        ("S4_COESCOP_05", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-56", "COESCOP Art. 56: prescripción 30d leve / 120d grave", "LeyesEc.Fase7B.NivelA.COESCOP.faltaPrescritaCOESCOPArt56 .faltaLeve ⟨30⟩ && LeyesEc.Fase7B.NivelA.COESCOP.faltaPrescritaCOESCOPArt56 .faltaGrave ⟨120⟩", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        ("S4_COESCOP_06", "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico", "art-56", "COESCOP Art. 56: falta muy grave prescribe al día 180 (179 no)", "!(LeyesEc.Fase7B.NivelA.COESCOP.faltaPrescritaCOESCOPArt56 .faltaMuyGrave ⟨179⟩) && LeyesEc.Fase7B.NivelA.COESCOP.faltaPrescritaCOESCOPArt56 .faltaMuyGrave ⟨180⟩", "true", "LeyesEc.Fase7B.NivelA.COESCOP"),
        # 13. CodigoDemocracia (6)
        ("S4_CD_01", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-11", "CD Art. 11: 15 años no habilitado; 16-17 y >=65 facultativo; 18-64 obligatorio", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.clasificarSufragioArt11 ⟨15⟩ false false false == .noHabilitadoPorEdad && LeyesEc.Fase7B.NivelA.CodigoDemocracia.clasificarSufragioArt11 ⟨18⟩ false false false == .obligatorio", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        ("S4_CD_02", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-99", "CD Art. 99: paridad de género exacta en lista pluripersonal", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.cumpleParidadListaArt99 5 5 && !(LeyesEc.Fase7B.NivelA.CodigoDemocracia.cumpleParidadListaArt99 7 5)", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        ("S4_CD_03", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-150", "CD Art. 150: subdivisión de circunscripciones (7->1, 8->2, 13->3, 19->4)", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.subcircunscripcionesArt150 7 == 1 && LeyesEc.Fase7B.NivelA.CodigoDemocracia.subcircunscripcionesArt150 19 == 4", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        ("S4_CD_04", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-164", "CD Art. 164 vigente: método D'Hondt (divisores 1,2,3...)", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.cocienteDHondtArt164 1000 2 == 500", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        ("S4_CD_05", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-202", "CD Art. 202: campaña electoral máximo 45 días", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.campanaEnPlazoArt202 ⟨45⟩ && !(LeyesEc.Fase7B.NivelA.CodigoDemocracia.campanaEnPlazoArt202 ⟨46⟩)", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        ("S4_CD_06", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-269", "CD Art. 269: recurso subjetivo TCE 3 días en término, 4 extemporáneo", "LeyesEc.Fase7B.NivelA.CodigoDemocracia.evaluarRecursoSubjetivoArt269 ⟨3⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.CodigoDemocracia.evaluarRecursoSubjetivoArt269 ⟨4⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.CodigoDemocracia"),
        # 14. LOSNCP (6)
        ("S4_LOSNCP_01", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-50", "LOSNCP Art. 50 vigente: <= USD 10.000 no catalogado -> Ínfima Cuantía", "LeyesEc.Fase7B.NivelA.LOSNCP.seleccionarProcedimientoArt48_51 false false ⟨1000000⟩ == .infimaCuantia", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        ("S4_LOSNCP_02", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-48", "LOSNCP Art. 48 vigente: > USD 10.000 no catalogado -> Licitación/Subasta", "LeyesEc.Fase7B.NivelA.LOSNCP.seleccionarProcedimientoArt48_51 false false ⟨1000001⟩ == .licitacionOSubasta", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        ("S4_LOSNCP_03", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-50", "LOSNCP antifraccionamiento: dos contratos de USD 6.000 suman > USD 10.000 -> fraccionamiento", "LeyesEc.Fase7B.NivelA.LOSNCP.existeFraccionamientoIndebido [600000, 600000]", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        ("S4_LOSNCP_04", "ley-organico-losncp", "art-75", "LOSNCP Art. 75: inhabilidad bloquea contratación", "!(LeyesEc.Fase7B.NivelA.LOSNCP.habilitadoParaContratarArt75 false true false)", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        ("S4_LOSNCP_05", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-74", "LOSNCP garantía fiel cumplimiento 5% y terminación unilateral si multas > 5%", "LeyesEc.Fase7B.NivelA.LOSNCP.procedeTerminacionUnilateralPorMultas ⟨10000000⟩ ⟨500001⟩ && !(LeyesEc.Fase7B.NivelA.LOSNCP.procedeTerminacionUnilateralPorMultas ⟨10000000⟩ ⟨500000⟩)", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        ("S4_LOSNCP_06", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-95", "LOSNCP término de subsanación de 10 días antes de terminación unilateral", "LeyesEc.Fase7B.NivelA.LOSNCP.evaluarTerminoSubsanacionTerminacion ⟨10⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.LOSNCP.evaluarTerminoSubsanacionTerminacion ⟨11⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOSNCP"),
        # 15. LOSEP (6)
        ("S4_LOSEP_01", "ley-organica-del-servicio-publico", "art-6", "LOSEP Art. 6: nepotismo hasta 4to grado consanguinidad y 2do afinidad", "LeyesEc.Fase7B.NivelA.LOSEP.incurreEnNepotismoArt6 false 4 0 && !(LeyesEc.Fase7B.NivelA.LOSEP.incurreEnNepotismoArt6 false 5 0)", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        ("S4_LOSEP_02", "ley-organica-del-servicio-publico", "art-25", "LOSEP Art. 25: jornada ordinaria 8h/40h cumple; 9h incumple", "LeyesEc.Fase7B.NivelA.LOSEP.cumpleJornadaOrdinariaArt25 ⟨8⟩ ⟨40⟩ && !(LeyesEc.Fase7B.NivelA.LOSEP.cumpleJornadaOrdinariaArt25 ⟨9⟩ ⟨40⟩)", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        ("S4_LOSEP_03", "ley-organica-del-servicio-publico", "art-29", "LOSEP Art. 29: 30 días de vacaciones tras 11 meses; tope acumulación 60 días", "LeyesEc.Fase7B.NivelA.LOSEP.derechoVacacionesAnualesArt29 ⟨11⟩ == ⟨30⟩ && LeyesEc.Fase7B.NivelA.LOSEP.saldoVacacionesAcumuladoArt29 ⟨40⟩ ⟨30⟩ == ⟨60⟩", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        ("S4_LOSEP_04", "ley-organica-del-servicio-publico", "art-43", "LOSEP Art. 43: multa disciplinaria hasta 10% RMU válida; 10.01% inválida", "LeyesEc.Fase7B.NivelA.LOSEP.sancionPecuniariaValidaArt43 ⟨100000⟩ ⟨10000⟩ && !(LeyesEc.Fase7B.NivelA.LOSEP.sancionPecuniariaValidaArt43 ⟨100000⟩ ⟨10001⟩)", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        ("S4_LOSEP_05", "ley-organica-del-servicio-publico", "art-43", "LOSEP Art. 43: suspensión <= 30d válida; 31d inválida", "LeyesEc.Fase7B.NivelA.LOSEP.suspensionValidaArt43 ⟨30⟩ && !(LeyesEc.Fase7B.NivelA.LOSEP.suspensionValidaArt43 ⟨31⟩)", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        ("S4_LOSEP_06", "ley-organica-del-servicio-publico", "art-92", "LOSEP Art. 92: prescripción sancionadora al día 90", "LeyesEc.Fase7B.NivelA.LOSEP.evaluarPrescripcionLOSEPArt92 ⟨89⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.LOSEP.evaluarPrescripcionLOSEPArt92 ⟨90⟩ false == .caducado", "true", "LeyesEc.Fase7B.NivelA.LOSEP"),
        # 16. LOEP (6)
        ("S4_LOEP_01", "ley-organica-de-empresas-publicas", "art-5", "LOEP Art. 5: EP ejecutiva creada por Decreto Ejecutivo válida", "LeyesEc.Fase7B.NivelA.LOEP.creacionEPValidaArt5 .funcionEjecutiva .decretoEjecutivo", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        ("S4_LOEP_02", "ley-organica-de-empresas-publicas", "art-5", "LOEP Art. 5: EP municipal creada por acto normativo GAD válida (piloto Santo Domingo)", "LeyesEc.Fase7B.NivelA.LOEP.creacionEPValidaArt5 .gobiernoAutonomoDescentralizado .actoNormativoGAD", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        ("S4_LOEP_03", "ley-organica-de-empresas-publicas", "art-5", "LOEP Art. 5: resolución administrativa simple jamás crea EP", "!(LeyesEc.Fase7B.NivelA.LOEP.creacionEPValidaArt5 .gobiernoAutonomoDescentralizado .resolucionAdministrativaSimple)", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        ("S4_LOEP_04", "ley-organica-de-empresas-publicas", "art-26", "LOEP Art. 26: solo obreros pueden suscribir contratación colectiva", "LeyesEc.Fase7B.NivelA.LOEP.habilitadoContratacionColectivaArt26 .obreroCodigoTrabajo && !(LeyesEc.Fase7B.NivelA.LOEP.habilitadoContratacionColectivaArt26 .servidorPublicoCarreraEP)", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        ("S4_LOEP_05", "ley-organica-de-empresas-publicas", "art-4", "LOEP / Art. 315 CRE: EP carece de potestad legislativa y tributaria (ordenanza/ley)", "!(LeyesEc.Fase7B.NivelA.LOEP.empresaPublicaPuedeEmitirPeldano .ordenanza) && !(LeyesEc.Fase7B.NivelA.LOEP.empresaPublicaPuedeEmitirPeldano .leyOrdinaria)", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        ("S4_LOEP_06", "ley-organica-de-empresas-publicas", "art-34", "LOEP Art. 34: giro específico del negocio exige determinación SERCOP", "LeyesEc.Fase7B.NivelA.LOEP.aplicaRegimenGiroEspecificoArt34 true true && !(LeyesEc.Fase7B.NivelA.LOEP.aplicaRegimenGiroEspecificoArt34 false true)", "true", "LeyesEc.Fase7B.NivelA.LOEP"),
        # 17. LOTAIP (6)
        ("S4_LOTAIP_01", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-34", "LOTAIP Art. 34: respuesta en 10 días oportuna; 11 días sin prórroga vencida", "LeyesEc.Fase7B.NivelA.LOTAIP.evaluarRespuestaLOTAIPArt34 ⟨10⟩ false false == .enTermino && LeyesEc.Fase7B.NivelA.LOTAIP.evaluarRespuestaLOTAIPArt34 ⟨11⟩ false false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        ("S4_LOTAIP_02", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-34", "LOTAIP Art. 34: con prórroga justificada máximo 15 días; 16 vencido", "LeyesEc.Fase7B.NivelA.LOTAIP.evaluarRespuestaLOTAIPArt34 ⟨15⟩ true false == .enTermino && LeyesEc.Fase7B.NivelA.LOTAIP.evaluarRespuestaLOTAIPArt34 ⟨16⟩ true false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        ("S4_LOTAIP_03", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-41", "LOTAIP Art. 41: gestión oficiosa DPE dentro de 30 días", "LeyesEc.Fase7B.NivelA.LOTAIP.peticionGestionOficiosaEnPlazoArt41 ⟨30⟩ && !(LeyesEc.Fase7B.NivelA.LOTAIP.peticionGestionOficiosaEnPlazoArt41 ⟨31⟩)", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        ("S4_LOTAIP_04", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-17", "LOTAIP Art. 17: violaciones de DDHH jamás pueden clasificarse como reservadas", "!(LeyesEc.Fase7B.NivelA.LOTAIP.reservaInformacionValidaArt17_18 true true false false)", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        ("S4_LOTAIP_05", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-18", "LOTAIP Art. 18: expiración del plazo obliga a desclasificación pública", "!(LeyesEc.Fase7B.NivelA.LOTAIP.reservaInformacionValidaArt17_18 true false false true)", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        ("S4_LOTAIP_06", "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-19", "LOTAIP Art. 19: transparencia activa en portal accesible prohíbe PII sensible", "LeyesEc.Fase7B.NivelA.LOTAIP.publicacionTransparenciaActivaValidaArt19 true true false && !(LeyesEc.Fase7B.NivelA.LOTAIP.publicacionTransparenciaActivaValidaArt19 true true true)", "true", "LeyesEc.Fase7B.NivelA.LOTAIP"),
        # 18. LOGJCC (6)
        ("S4_LOGJCC_01", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-13", "LOGJCC Art. 13: calificación demanda en 24h y audiencia en 3 días", "LeyesEc.Fase7B.NivelA.LOGJCC.calificacionOportunaArt13 ⟨24⟩ && LeyesEc.Fase7B.NivelA.LOGJCC.audienciaOportunaArt13 ⟨3⟩", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        ("S4_LOGJCC_02", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-24", "LOGJCC Art. 24: apelación en 3 días hábiles oportuna; día 4 vencida", "LeyesEc.Fase7B.NivelA.LOGJCC.evaluarApelacionGarantiaArt24 ⟨3⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.LOGJCC.evaluarApelacionGarantiaArt24 ⟨4⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        ("S4_LOGJCC_03", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-40", "LOGJCC Arts. 40 y 42: Acción de Protección con los 3 requisitos y sin causal de improcedencia", "LeyesEc.Fase7B.NivelA.LOGJCC.procedeAccionProteccionArt40_42 ⟨true, true, true, false, false⟩", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        ("S4_LOGJCC_04", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-42", "LOGJCC Art. 42: impugnación abstracta de norma improcedente por Acción de Protección", "!(LeyesEc.Fase7B.NivelA.LOGJCC.procedeAccionProteccionArt40_42 ⟨true, true, true, false, true⟩)", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        ("S4_LOGJCC_05", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-54", "LOGJCC Art. 54: incumplimiento configurado a los 40 días tras reclamo previo", "LeyesEc.Fase7B.NivelA.LOGJCC.incumplimientoConfiguradoArt54 true ⟨40⟩ && !(LeyesEc.Fase7B.NivelA.LOGJCC.incumplimientoConfiguradoArt54 true ⟨39⟩)", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        ("S4_LOGJCC_06", "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-60", "LOGJCC Art. 60: Acción Extraordinaria de Protección 20d en término, 21d extemporánea", "LeyesEc.Fase7B.NivelA.LOGJCC.evaluarTerminoAEP_Art60 ⟨20⟩ false == .enTermino && LeyesEc.Fase7B.NivelA.LOGJCC.evaluarTerminoAEP_Art60 ⟨21⟩ false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOGJCC"),
        # 19. LOC (6)
        ("S4_LOC_01", "ley-organica-de-comunicacion", "art-23", "LOC Arts. 23-24: rectificación gratuita dentro de 72h válida; 73h incumple", "LeyesEc.Fase7B.NivelA.LOC.medioCumplioRectificacionOReplicaArt23_24 ⟨72⟩ true true && !(LeyesEc.Fase7B.NivelA.LOC.medioCumplioRectificacionOReplicaArt23_24 ⟨73⟩ true true)", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        ("S4_LOC_02", "ley-organica-de-comunicacion", "art-24", "LOC Art. 24: cobrar por réplica vulnera derecho", "!(LeyesEc.Fase7B.NivelA.LOC.medioCumplioRectificacionOReplicaArt23_24 ⟨12⟩ false true)", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        ("S4_LOC_03", "ley-organica-de-comunicacion", "art-36", "LOC Art. 36: cuota intercultural >= 5% cumple; 4.99% incumple", "LeyesEc.Fase7B.NivelA.LOC.cumpleCuotaInterculturalArt36 500 10000 && !(LeyesEc.Fase7B.NivelA.LOC.cumpleCuotaInterculturalArt36 499 10000)", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        ("S4_LOC_04", "ley-organica-de-comunicacion", "art-65", "LOC Art. 65: 10h es franja familiar y prohíbe contenido adultos", "LeyesEc.Fase7B.NivelA.LOC.franjaPorHoraArt65 ⟨10⟩ == .familiarAptaTodoPublico && !(LeyesEc.Fase7B.NivelA.LOC.contenidoPermitidoEnHoraArt65 ⟨10⟩ true)", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        ("S4_LOC_05", "ley-organica-de-comunicacion", "art-65", "LOC Art. 65: 22h habilita franja adultos", "LeyesEc.Fase7B.NivelA.LOC.contenidoPermitidoEnHoraArt65 ⟨22⟩ true", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        ("S4_LOC_06", "ley-organica-de-comunicacion", "art-103", "LOC Art. 103: cuota de música nacional >= 50%", "LeyesEc.Fase7B.NivelA.LOC.cumpleCuotaMusicaNacionalArt103 5000 10000 && !(LeyesEc.Fase7B.NivelA.LOC.cumpleCuotaMusicaNacionalArt103 4999 10000)", "true", "LeyesEc.Fase7B.NivelA.LOC"),
        # 20. LOPDP (6)
        ("S4_LOPDP_01", "ley-organica-de-proteccion-de-datos-personales", "art-13", "LOPDP Arts. 13-15: solicitud ARCO+ 15d en término, 16d vencida", "LeyesEc.Fase7B.NivelA.LOPDP.evaluarSolicitudARCO_Art13_15 ⟨15⟩ true false == .enTermino && LeyesEc.Fase7B.NivelA.LOPDP.evaluarSolicitudARCO_Art13_15 ⟨16⟩ true false == .vencidoExtemporaneo", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
        ("S4_LOPDP_02", "ley-organica-de-proteccion-de-datos-personales", "art-20", "LOPDP Art. 20: decisión 100% automatizada sin base legal prohibida", "!(LeyesEc.Fase7B.NivelA.LOPDP.decisionAutomatizadaValidaArt20 true false false false)", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
        ("S4_LOPDP_03", "ley-organica-de-proteccion-de-datos-personales", "art-43", "LOPDP Arts. 43 y 46: brecha notificada en 5d SPDP y 3d titular cumple; 6d o 4d incumple", "LeyesEc.Fase7B.NivelA.LOPDP.notificacionBrechaOportunaArt43_46 ⟨5⟩ ⟨3⟩ true && !(LeyesEc.Fase7B.NivelA.LOPDP.notificacionBrechaOportunaArt43_46 ⟨6⟩ ⟨3⟩ true)", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
        ("S4_LOPDP_04", "ley-organica-de-proteccion-de-datos-personales", "art-71", "LOPDP Art. 71: multa leve privada [0.1%, 0.7%] volumen de negocio", "LeyesEc.Fase7B.NivelA.LOPDP.multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨7000⟩ && !(LeyesEc.Fase7B.NivelA.LOPDP.multaPrivadaDentroRangoArt71_72 false ⟨1000000⟩ ⟨7001⟩)", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
        ("S4_LOPDP_05", "ley-organica-de-proteccion-de-datos-personales", "art-72", "LOPDP Art. 72: multa grave privada [0.7%, 1.0%] volumen de negocio", "LeyesEc.Fase7B.NivelA.LOPDP.multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨10000⟩ && !(LeyesEc.Fase7B.NivelA.LOPDP.multaPrivadaDentroRangoArt71_72 true ⟨1000000⟩ ⟨10001⟩)", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
        ("S4_LOPDP_06", "ley-organica-de-proteccion-de-datos-personales", "art-72", "LOPDP Arts. 71-72: multas sector público 1-10 SBU (leve) y 10-20 SBU (grave)", "LeyesEc.Fase7B.NivelA.LOPDP.multaPublicoDentroRangoArt71_72 false ⟨10⟩ && LeyesEc.Fase7B.NivelA.LOPDP.multaPublicoDentroRangoArt71_72 true ⟨20⟩ && !(LeyesEc.Fase7B.NivelA.LOPDP.multaPublicoDentroRangoArt71_72 true ⟨21⟩)", "true", "LeyesEc.Fase7B.NivelA.LOPDP"),
    ]
    for cid, norma, art, desc, expr, exp, mod in s4:
        add(cid, "peldano3_nivel_a_artesanal", 3, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    # =========================================================================
    # SUITE 5: Peldaño 3 Nivel B (autoformalizado-hydrogen-auditado) (42 casos)
    # =========================================================================
    s5 = [
        # PagosPlazosJustosMypes (14 casos)
        ("S5_MYP_01", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-2", "MYPE calificada SRI vs Gran Empresa sin exclusión aplica Ley", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.aplicaLeyArt2 ⟨.granEmpresa, .mype true, true, .mercantil, .ninguna⟩", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_02", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-2", "Exclusión por relación de consumo derrota aplicabilidad", "!(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.aplicaLeyArt2 ⟨.granEmpresa, .mype true, true, .mercantil, .relacionConsumo⟩)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_03", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-4", "Año 1 plazo máximo 45 días; año 2+ plazo máximo 30 días", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.plazoMaximoArt4 ⟨1⟩ == ⟨45⟩ && LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.plazoMaximoArt4 ⟨2⟩ == ⟨30⟩", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_04", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-5", "Art. 5 prorrateo en división única base 360 paramétrica sin doble truncamiento", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.interesMoraProrrateadoArt5 ⟨100000⟩ ⟨900⟩ ⟨360⟩ ⟨360⟩ == ⟨9000⟩", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_05", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-6", "Art. 6 indemnización acotada al doble de la deuda principal", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.indemnizacionCumpleTopeArt6 ⟨50000⟩ ⟨100000⟩ && !(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.indemnizacionCumpleTopeArt6 ⟨50000⟩ ⟨100001⟩)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_06", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-7", "Art. 7 propia culpa demostrada del acreedor exonera al deudor", "!(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.obligadoIndemnizarArt7 true (.propiaCulpaAcreedor true))", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_07", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-7", "Art. 7 propia culpa del deudor prohibida como exoneración", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.obligadoIndemnizarArt7 true .propiaCulpaDeudor", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_08", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-8", "Contradicción real Art. 4/5 vs Art. 8: intereses judiciales arrancan >= 30d antes del vencimiento", "(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.diaInicioInteresesArt8 ⟨10⟩ ⟨12⟩).valor + 30 ≤ (LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.diaVencimientoPrivadoArt4 ⟨2⟩ ⟨15⟩ ⟨20⟩ ⟨10⟩).valor", "True", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_09", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-10", "Art. 10 acuerdo verbal jamás deroga obligatoriedad de la Ley", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.disposicionVinculanteArt10 true false", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_10", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-12", "Art. 12 distintivo exige pago <= 30 días y RSE (31 falla)", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.estadoDistintivoArt12 ⟨30⟩ true && !(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.estadoDistintivoArt12 ⟨31⟩ true)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_11", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "disposicion-general-primera", "DG1 aceptación y requerimiento correcciones en 5 días (6 falla)", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.aceptacionComprobacionEnPlazoDG1 ⟨5⟩ && !(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.aceptacionComprobacionEnPlazoDG1 ⟨6⟩)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_12", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "disposicion-general-primera", "DG1 interrupción por subsanación topada exactamente en 15 días", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.diasInterrupcionEfectivaDG1 true ⟨20⟩ == ⟨15⟩", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_13", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "disposicion-general-tercera", "DG3 entrega de actas en 72 horas (73 incumple)", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.entregaActasEnPlazoDG3 ⟨72⟩ && !(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.entregaActasEnPlazoDG3 ⟨73⟩)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        ("S5_MYP_14", "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "disposicion-transitoria-unica", "DTU reglamento en 90 días (91 incumple)", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.reglamentoEnPlazoDTU ⟨90⟩ && !(LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes.reglamentoEnPlazoDTU ⟨91⟩)", "true", "LeyesEc.Fase7B.NivelB.PagosPlazosJustosMypes"),
        # SolidaridadTerremoto2016 (14 casos)
        ("S5_SOL_01", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-3", "Art. 3 frontera exacta USD 999 (0 meses) vs USD 1000 (1 mes)", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.mesesContribucionRemuneracion ⟨999⟩ == ⟨0⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.mesesContribucionRemuneracion ⟨1000⟩ == ⟨1⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_02", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-3", "Art. 3 tramo superior USD 20.000 = 8 meses máximo", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.mesesContribucionRemuneracion ⟨20000⟩ == ⟨8⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_03", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-3", "Art. 3 permanencia numérica corregida: 180 días exento, 181 días sujeto", "!(LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.modalidadSujetaArt3 (.serviciosPermanencia ⟨180⟩) false) && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.modalidadSujetaArt3 (.serviciosPermanencia ⟨181⟩) false", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_04", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-4", "Art. 4 patrimonio frontera USD 1.000.000 paga 0.90%; USD 999.999 paga 0", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.contribucionPatrimonioArt4 ⟨true, ⟨1200000⟩, ⟨0⟩, ⟨0⟩, ⟨200000⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, .otraProvinciaNoAfectada, false⟩ == ⟨900000⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.contribucionPatrimonioArt4 ⟨true, ⟨1200000⟩, ⟨0⟩, ⟨0⟩, ⟨200001⟩, ⟨0⟩, ⟨0⟩, ⟨0⟩, .otraProvinciaNoAfectada, false⟩ == ⟨0⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_05", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-5", "Art. 5 paraíso fiscal y residencia desconocida 1.80% vs otros 0.90%", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.tasaArt5 .paraisoFiscal == ⟨180⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.tasaArt5 .residenciaDesconocida == ⟨180⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.tasaArt5 .noResidenteOtro == ⟨90⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_06", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-6", "Art. 6 PN <= USD 12.000 exenta; USD 12.001 gravada al 3%", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.contribucionNetaArt6 ⟨.personaNatural, ⟨12000⟩, false, ⟨0⟩, .otraProvinciaNoAfectada, false, false⟩ == ⟨0⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.contribucionNetaArt6 ⟨.personaNatural, ⟨12001⟩, false, ⟨0⟩, .otraProvinciaNoAfectada, false, false⟩ == ⟨36003⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_07", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-15", "Art. 15 corregido: omisión o retraso >30d del llamado mantiene obligación patronal de reintegro", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.obligadoAReintegrarArt15 ⟨.manabi, true, true, ⟨31⟩, false⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_08", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-15", "Art. 15 corregido: llamado oportuno <=30d sin asistencia del trabajador extingue obligación", "!(LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.obligadoAReintegrarArt15 ⟨.manabi, true, true, ⟨30⟩, false⟩)", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_09", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-16", "Art. 16 cuota mínima 75% mano de obra local no calificada", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.cumpleCuotaLocalArt16 75 100 && !(LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.cumpleCuotaLocalArt16 74 100)", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_10", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-18", "Art. 18 moratoria IESS 60 días exactos (61 concluye)", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.enPeriodoSuspensionIESS_Art18 ⟨.esmeraldasMuisne, ⟨60⟩, true⟩ && !(LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.enPeriodoSuspensionIESS_Art18 ⟨.esmeraldasMuisne, ⟨61⟩, true⟩)", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_11", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "disposicion-general-septima", "DG7 corregida: actividad principal fuera de domicilio solo exonera a sociedades, no a PN", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.montoExoneradoODevueltoSinInteresesDG7 ⟨false, .otraProvinciaNoAfectada, true, true, ⟨500⟩⟩ == ⟨0⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.montoExoneradoODevueltoSinInteresesDG7 ⟨true, .otraProvinciaNoAfectada, true, true, ⟨500⟩⟩ == ⟨500⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_12", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "disposicion-transitoria-primera", "DT1 IVA 14% general vs 12% consumidor final en Manabí", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.tarifaIVA_DT1 false ⟨12⟩ == ⟨1400⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.tarifaIVAConsumidorFinalZonaAfectada_DT1 false ⟨12⟩ true .manabi == ⟨1200⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_13", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "disposicion-transitoria-cuarta", "DT4 corregida: RISE 2015 no exonerado, 2016 exonerado 100%, 2017 rebaja 50%", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.cuotaRISEExigibleDT4 2015 .manabi true ⟨10000⟩ == ⟨10000⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.cuotaRISEExigibleDT4 2016 .manabi true ⟨10000⟩ == ⟨0⟩ && LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.cuotaRISEExigibleDT4 2017 .manabi true ⟨10000⟩ == ⟨5000⟩", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        ("S5_SOL_14", "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "disposicion-transitoria-octava", "DT8 cheques protestados exentos hasta 04-05-2016 (05-05-2016 fuera)", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.chequeProtestadoExentoDT8 .manabi ⟨2016, 5, 4⟩ && !(LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016.chequeProtestadoExentoDT8 .manabi ⟨2016, 5, 5⟩)", "true", "LeyesEc.Fase7B.NivelB.SolidaridadTerremoto2016"),
        # Conflicto Armado Interno & Wave 1 Nivel B (14 casos)
        ("S5_CAI_01", "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "art-2", "CTS aplica estrictamente ejercicios fiscales 2024 y 2025 (2026 no)", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.aplicaEjercicioFiscalCTSArt2 2024 && LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.aplicaEjercicioFiscalCTSArt2 2025 && !(LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.aplicaEjercicioFiscalCTSArt2 2026)", "true", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa"),
        ("S5_CAI_02", "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "art-3", "CTS Art. 3: sociedad Art. 98 con ingresos 2022 sujeta; MYPES y bancos excluidos", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.esSujetoPasivoCTSArt3 .sociedadGeneralArt98 true && !(LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.esSujetoPasivoCTSArt3 .microOPequenaEmpresa true) && !(LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.esSujetoPasivoCTSArt3 .bancoOCooperativa true)", "true", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa"),
        ("S5_CAI_03", "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "art-2", "CTS Art. 2: destino policial/FFAA autorizado; gasto no relacionado prohibido", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.destinoAutorizadoCTSArt2 .fortalecimientoPoliciaFFAA false && !(LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.destinoAutorizadoCTSArt2 .gastoNoRelacionado true)", "true", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa"),
        ("S5_CAI_04", "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "art-2", "CTS Art. 2: turno judicial de legalización de detención requiere 24h", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.turnoLegalizacionDetencionActivoArt2 ⟨24⟩ && !(LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa.turnoLegalizacionDetencionActivoArt2 ⟨23⟩)", "true", "LeyesEc.Fase7B.NivelB.LO_EnfrentarElConflictoArmadoInternoLa"),
        ("S5_W1_05", "ley-organica-de-la-procuraduria-general-del-estado", "cobertura", "Nivel B PGE: cobertura 100 % verificada en kernel", "LeyesEc.Fase7B.NivelB.LO_ProcuraduriaGeneralDelEstado.unidadesOficiales.length == 25", "true", "LeyesEc.Fase7B.NivelB.LO_ProcuraduriaGeneralDelEstado"),
        ("S5_W1_06", "ley-organica-para-el-fortalecimiento-de-la-ciberseguridad", "cobertura", "Nivel B Ciberseguridad: cobertura 100 % (26 unidades)", "LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLaCiberseguridad.unidadesOficiales.length == 26", "true", "LeyesEc.Fase7B.NivelB.LO_FortalecimientoDeLaCiberseguridad"),
        ("S5_W1_07", "ley-organica-para-la-igualdad-salarial-entre-mujeres-y-hombres", "cobertura", "Nivel B Igualdad Salarial: cobertura 100 % (21 unidades)", "LeyesEc.Fase7B.NivelB.LO_IgualdadSalarialEntreMujeresYHombres.unidadesOficiales.length == 21", "true", "LeyesEc.Fase7B.NivelB.LO_IgualdadSalarialEntreMujeresYHombres"),
        ("S5_W1_08", "ley-organica-de-educacion-financiera", "cobertura", "Nivel B Educación Financiera: cobertura 100 % (18 unidades)", "LeyesEc.Fase7B.NivelB.LO_EducacionFinanciera.unidadesOficiales.length == 18", "true", "LeyesEc.Fase7B.NivelB.LO_EducacionFinanciera"),
        ("S5_W1_09", "ley-organica-de-remision-de-intereses-multas-y-recargos", "cobertura", "Nivel B Remisión Intereses: cobertura 100 % (18 unidades)", "LeyesEc.Fase7B.NivelB.LO_RemisionDeInteresesMultasYRecargos.unidadesOficiales.length == 18", "true", "LeyesEc.Fase7B.NivelB.LO_RemisionDeInteresesMultasYRecargos"),
        ("S5_W1_10", "ley-organica-de-cuidados-paliativos", "cobertura", "Nivel B Cuidados Paliativos: cobertura 100 % (30 unidades)", "LeyesEc.Fase7B.NivelB.LO_CuidadosPaliativos.unidadesOficiales.length == 30", "true", "LeyesEc.Fase7B.NivelB.LO_CuidadosPaliativos"),
        ("S5_W1_11", "ley-organica-de-la-funcion-de-transparencia-y-control-social", "cobertura", "Nivel B FTCS: cobertura 100 % (29 unidades)", "LeyesEc.Fase7B.NivelB.LO_FuncionDeTransparenciaYControlSocial.unidadesOficiales.length == 29", "true", "LeyesEc.Fase7B.NivelB.LO_FuncionDeTransparenciaYControlSocial"),
        ("S5_W1_12", "ley-organica-de-gobernanza-del-espacio-marino-costero", "cobertura", "Nivel B Espacio Marino Costero: cobertura 100 % (28 unidades)", "LeyesEc.Fase7B.NivelB.LO_GobernanzaDelEspacioMarinoCostero.unidadesOficiales.length == 28", "true", "LeyesEc.Fase7B.NivelB.LO_GobernanzaDelEspacioMarinoCostero"),
        ("S5_W1_13", "ley-organica-para-el-equilibrio-de-las-finanzas-publicas", "cobertura", "Nivel B Equilibrio Finanzas Públicas: cobertura 100 % (23 unidades)", "LeyesEc.Fase7B.NivelB.LO_EquilibrioDeLasFinanzasPublicas.unidadesOficiales.length == 23", "true", "LeyesEc.Fase7B.NivelB.LO_EquilibrioDeLasFinanzasPublicas"),
        ("S5_W1_14", "ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos", "cobertura", "Nivel B Créditos Vivienda/Vehículos: cobertura 100 % (15 unidades)", "LeyesEc.Fase7B.NivelB.LO_RegulacionDeLosCreditosParaVivienda.unidadesOficiales.length == 15", "true", "LeyesEc.Fase7B.NivelB.LO_RegulacionDeLosCreditosParaVivienda"),
    ]
    for cid, norma, art, desc, expr, exp, mod in s5:
        add(cid, "peldano3_nivel_b_hydrogen_auditado", 3, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    # =========================================================================
    # SUITE 6: Abstenciones Justificadas (FormalisationBoundary genuino) (24 casos)
    # =========================================================================
    s6_items = [
        ("S6_ABS_01", 3, "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-6", "Ponderación cualitativa de transparencia y proporcionalidad de costos de cobro"),
        ("S6_ABS_02", 3, "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-7", "Calificación judicial casuística de imprevisibilidad e irresistibilidad en fuerza mayor"),
        ("S6_ABS_03", 3, "ley-organica-de-pagos-en-plazos-justos-primero-las-mypes", "art-12", "Destacar en políticas de responsabilidad social empresarial (estándar abierto reglamentario)"),
        ("S6_ABS_04", 3, "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-14", "Priorización de contratación local sin porcentaje determinista"),
        ("S6_ABS_05", 3, "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-19-1", "Recursos necesarios y pertinencia territorial de carreras universitarias"),
        ("S6_ABS_06", 3, "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "art-19-2", "Condiciones laborales justas y dignas de promoción local"),
        ("S6_ABS_07", 3, "ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2", "disposicion-general-novena", "Simplificación oportuna y comunicación inmediata sin plazo fijo"),
        ("S6_ABS_08", 3, "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "disposicion-reformatoria-primera", "Evaluación macroeconómica para fijar tarifa IVA entre 13% y 15%"),
        ("S6_ABS_09", 3, "ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi", "disposicion-reformatoria-segunda", "Graduación ejecutiva de tarifa ISD por balanza de pagos"),
        ("S6_ABS_10", 1, "constitucion-de-la-republica-del-ecuador", "art-44", "Ponderación del principio de interés superior de niñas, niños y adolescentes"),
        ("S6_ABS_11", 3, "codigo-organico-integral-penal", "art-534", "Suficiencia probatoria cualitativa de riesgo de fuga para última ratio de prisión preventiva"),
        ("S6_ABS_12", 3, "codigo-organico-general-de-procesos", "art-164", "Valoración judicial de la prueba en conjunto bajo sana crítica"),
        ("S6_ABS_13", 3, "codigo-organico-administrativo", "art-16", "Proporcionalidad cualitativa entre fin público y carga administrativa"),
        ("S6_ABS_14", 3, "codigo-organico-del-ambiente", "art-9", "Ponderación ecológica de restauración integral según ecosistema afectado"),
        ("S6_ABS_15", 3, "codigo-organico-de-la-funcion-judicial", "art-109", "Calificación jurisdiccional sustantiva de error inexcusable en sentencia"),
        ("S6_ABS_16", 3, "ley-organica-de-garantias-jurisdiccionales-y-control-constitucional", "art-3", "Ponderación constitucional de principios en colisión"),
        ("S6_ABS_17", 3, "ley-organica-de-proteccion-de-datos-personales", "art-10", "Juicio cualitativo de necesidad y minimización de datos personales"),
        ("S6_ABS_18", 3, "ley-organica-de-comunicacion", "art-10", "Estándar deontológico de veracidad y verificación razonable periodística"),
        ("S6_ABS_19", 3, "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-6", "Calificación técnica de mejor costo y conveniencia institucional"),
        ("S6_ABS_20", 3, "codigo-organico-monetario-y-financiero", "art-190", "Criterios prudenciales dinámicos de ponderación de riesgo crediticio JPRF"),
        ("S6_ABS_21", 3, "codigo-organico-de-planificacion-y-finanzas-publicas", "art-74", "Evaluación macroeconómica de sostenibilidad fiscal de mediano plazo"),
        ("S6_ABS_22", 3, "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion", "art-3", "Ponderación de equidad interterritorial en proyectos concurrentes"),
        ("S6_ABS_23", 3, "codigo-organico-de-la-produccion-comercio-e-inversiones", "art-25", "Evaluación estratégica CEPAI de pertinencia de incentivos de inversión"),
        ("S6_ABS_24", 3, "ley-organica-de-transparencia-y-acceso-a-la-informacion-publica", "art-17", "Apreciación motivada de riesgo concreto para seguridad nacional"),
    ]
    for cid, peld, norma, art, desc in s6_items:
        add(cid, "abstenciones_justificadas_frontera", peld, norma, art, desc, "abstencion_justificada")

    # =========================================================================
    # SUITE 7: Peldaño 4 — Cierre Completo de los 12 Casos Ex-Deuda Técnica (Fase 7D, 12 casos)
    # =========================================================================
    s7_items = [
        ("S7_DT_01", 4, "codigo-civil", "art-7",
         "Código Civil Arts. 6–7 — Irretroactividad y plazo especial de vigencia diferida en ley posterior (resuelto Fase 7D)",
         "(LeyesEc.Fase7D.NivelA.CodigoCivil.leyVigenteEnFechaArt6 ⟨2024, 1, 1⟩ ⟨2025, 12, 31⟩ true ⟨2026, 1, 1⟩ == false && LeyesEc.Fase7D.NivelA.CodigoCivil.aplicaLeyPosteriorArt7 ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ false true true == false)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoCivil"),
        ("S7_DT_02", 4, "codigo-civil", "art-2411",
         "Código Civil Arts. 2410–2411 y 2414–2415 — Prescripción adquisitiva extraordinaria 15 años y extintiva 5/10 años (resuelto Fase 7D)",
         "(LeyesEc.Fase7D.NivelA.CodigoCivil.cumplePrescripcionExtraordinariaArt2411 ⟨14⟩ true true true == false && LeyesEc.Fase7D.NivelA.CodigoCivil.cumplePrescripcionExtraordinariaArt2411 ⟨15⟩ true true true == true && LeyesEc.Fase7D.NivelA.CodigoCivil.accionCivilPrescritaArt2415 .ejecutiva ⟨5⟩ == true)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoCivil"),
        ("S7_DT_03", 4, "codigo-del-trabajo", "art-188",
         "Código del Trabajo Art. 188 — Indemnización escalonada despido intempestivo (3 meses hasta 3 años, fracción cuenta como año, tope 25 meses)",
         "(LeyesEc.Fase7D.NivelA.CodigoTrabajo.mesesIndemnizacionDespidoArt188 ⟨3⟩ true == ⟨4⟩ && LeyesEc.Fase7D.NivelA.CodigoTrabajo.mesesIndemnizacionDespidoArt188 ⟨28⟩ false == ⟨25⟩)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoTrabajo"),
        ("S7_DT_04", 4, "codigo-del-trabajo", "art-185",
         "Código del Trabajo Art. 185 — Bonificación de desahucio 25 % última remuneración por cada año completo y liquidación en 15 días",
         "(LeyesEc.Fase7D.NivelA.CodigoTrabajo.bonificacionDesahucioCentavosArt185 ⟨100000⟩ ⟨4⟩ == ⟨100000⟩ && LeyesEc.Fase7D.NivelA.CodigoTrabajo.liquidacionDesahucioEnPlazoArt185 ⟨15⟩ == true)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoTrabajo"),
        ("S7_DT_05", 4, "codigo-de-comercio", "art-179",
         "Código de Comercio Arts. 113, 114 y 179 — Validez letra de cambio y prescripción uniforme de 5 años de acciones cambiarias",
         "(LeyesEc.Fase7D.NivelA.CodigoComercio.accionCambiariaPrescritaArt179 .contraAceptante ⟨4⟩ == false && LeyesEc.Fase7D.NivelA.CodigoComercio.accionCambiariaPrescritaArt179 .contraAceptante ⟨5⟩ == true)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoComercio"),
        ("S7_DT_06", 4, "codigo-de-la-ninez-y-adolescencia", "art-2",
         "CONA Art. 2 — Ámbito de protección desde concepción hasta cumplir 18 años salvo excepción legal expresa",
         "(LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.protegidoPorCONAArt2 17 false == true && LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.protegidoPorCONAArt2 18 false == false)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia"),
        ("S7_DT_07", 4, "ley-de-regimen-tributario-interno", "art-36",
         "LRTI Art. 36 — Tabla progresiva IR personas naturales (fracción exenta estatutaria USD 11.722 y progresividad hasta 37 %)",
         "(LeyesEc.Fase7D.NivelA.LRTI.calcularIRPersonasNaturalesTablaArt36 ⟨11722⟩ == ⟨0⟩ && LeyesEc.Fase7D.NivelA.LRTI.calcularIRPersonasNaturalesTablaArt36 ⟨105581⟩ == ⟨2359437⟩)",
         "true", "LeyesEc.Fase7D.NivelA.LRTI"),
        ("S7_DT_08", 4, "ley-de-companias", "art-237",
         "Ley de Compañías Arts. 147 y 237 — Suscripción integral/25 % pagado y quórum junta general S.A. (≥50 % 1.ª conv.; 2.ª ≤30 días)",
         "(LeyesEc.Fase7D.NivelA.LeyCompanias.constitucionSAValidaArt147 ⟨100000⟩ ⟨100000⟩ ⟨25000⟩ == true && LeyesEc.Fase7D.NivelA.LeyCompanias.quorumJuntaGeneralSAArt237 true ⟨10000⟩ ⟨5000⟩ ⟨0⟩ == true && LeyesEc.Fase7D.NivelA.LeyCompanias.quorumJuntaGeneralSAArt237 false ⟨10000⟩ ⟨100⟩ ⟨31⟩ == false)",
         "true", "LeyesEc.Fase7D.NivelA.LeyCompanias"),
        ("S7_DT_09", 4, "ley-de-seguridad-social", "art-185",
         "Ley de Seguridad Social Art. 185 — Elegibilidad jubilación ordinaria de vejez (60 años + 360 imposiciones o 480 sin límite de edad)",
         "(LeyesEc.Fase7D.NivelA.LeySeguridadSocial.elegibleJubilacionOrdinariaArt185 ⟨60⟩ ⟨360⟩ == true && LeyesEc.Fase7D.NivelA.LeySeguridadSocial.elegibleJubilacionOrdinariaArt185 ⟨59⟩ ⟨360⟩ == false && LeyesEc.Fase7D.NivelA.LeySeguridadSocial.elegibleJubilacionOrdinariaArt185 ⟨45⟩ ⟨480⟩ == true)",
         "true", "LeyesEc.Fase7D.NivelA.LeySeguridadSocial"),
        ("S7_DT_10", 4, "ley-de-arbitraje-y-mediacion", "art-31",
         "Ley de Arbitraje y Mediación Art. 31 — Acción de nulidad de laudo arbitral en término estricto de 10 días",
         "(LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.accionNulidadLaudoAdmisibleArt31 ⟨10⟩ true == true && LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.accionNulidadLaudoAdmisibleArt31 ⟨11⟩ true == false)",
         "true", "LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion"),
        ("S7_DT_11", 4, "ley-de-inquilinato", "art-33",
         "Ley de Inquilinato Art. 33 — Desahucio con al menos 90 días de anticipación (sino renovación 1 año) y subarrendatarios 15 días / 3 meses",
         "(LeyesEc.Fase7D.NivelA.LeyInquilinato.desahucioArrendadorOportunoArt33 ⟨89⟩ == false && LeyesEc.Fase7D.NivelA.LeyInquilinato.desahucioArrendadorOportunoArt33 ⟨90⟩ == true)",
         "true", "LeyesEc.Fase7D.NivelA.LeyInquilinato"),
        ("S7_DT_12", 4, "ley-de-mineria", "art-93",
         "Ley de Minería Art. 93 — Regalías mineras 3 %–8 % sobre ventas y 60 % inversión social GAD (45/35/20 %)",
         "(LeyesEc.Fase7D.NivelA.LeyMineria.tasaRegaliaMineraValidaArt93 ⟨300⟩ == true && LeyesEc.Fase7D.NivelA.LeyMineria.tasaRegaliaMineraValidaArt93 ⟨801⟩ == false && LeyesEc.Fase7D.NivelA.LeyMineria.repartoGADRegaliaArt93 ⟨10000⟩ == (⟨4500⟩, ⟨3500⟩, ⟨2000⟩))",
         "true", "LeyesEc.Fase7D.NivelA.LeyMineria"),
    ]
    for cid, peld, norma, art, desc, expr, exp, mod in s7_items:
        add(cid, "peldano4_nivel_a_resuelto_fase7d", peld, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    # =========================================================================
    # SUITE 8: Cobertura Granular Peldaño 3 Nivel A (Fase 7B-bis, 16 casos)
    # =========================================================================
    s8_items = [
        ("S8_NA_01", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-90",
         "LOSNCP Art. 90 — Prohibición absoluta de cesión contractual devuelve true cuando se intenta ceder",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02.prohibidaCesionContratoArt90 true", "true",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02"),
        ("S8_NA_02", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-98",
         "LOSNCP Art. 98 — Contrato integral por precio fijo está excluido del régimen de reajuste",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02.excluidoReajustePrecioFijoArt98 true", "true",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02"),
        ("S8_NA_03", "ley-organica-del-sistema-nacional-de-contratacion-publica", "art-105",
         "LOSNCP Art. 105 — Contrato integral por precio fijo está excluido de contratos complementarios",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02.excluidoComplementariosPrecioFijoArt105 true", "true",
         "LeyesEc.Fase7B.NivelA.LOSNCP.Bloque02"),
        ("S8_NA_04", "codigo-organico-integral-penal", "art-275",
         "COIP Art. 275 — Particular que ingresa equipos de comunicación a CPL: máximo base 3 años (no 5 años de servidor)",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque03.penaIngresoArticulosProhibidosArt275 false false true false",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque03.RangoPena.anios ⟨3⟩ ⟨3⟩",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque03"),
        ("S8_NA_05", "codigo-organico-integral-penal", "art-517",
         "COIP Art. 517 — Exhibido original y realizado peritaje en acción pública procede solicitar formulación de cargos",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque06.tramiteTrasPeritajeAudiovisualArt517 true true true",
         "some \"solicitar_formulacion_cargos_fiscal\"",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque06"),
        ("S8_NA_06", "codigo-organico-integral-penal", "art-545",
         "COIP Art. 545 — Fijación de caución fuera de audiencia oral es inválida",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque06.tramiteFijacionCaucionArt545 false true", "false",
         "LeyesEc.Fase7B.NivelA.COIP.Bloque06"),
        ("S8_NA_07", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-133",
         "Código Democracia Art. 133 — Delegado acreditado en sesión pública de escrutinios participa con voz y sin voto",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02.participacionSesionEscrutiniosArt133 true true false", "true",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02"),
        ("S8_NA_08", "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador", "art-133",
         "Código Democracia Art. 133 — Delegado acreditado en sesión de escrutinios no tiene voto",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02.participacionSesionEscrutiniosArt133 true true true", "false",
         "LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque02"),
        ("S8_NA_09", "codigo-organico-monetario-y-financiero", "art-148",
         "COMF Art. 148 — Congelamiento arbitrario de depósitos incumple prohibición legal",
         "LeyesEc.Fase7B.NivelA.COMF.Bloque02.cumpleProhibicionCongelamientoDepositosArt148 true", "false",
         "LeyesEc.Fase7B.NivelA.COMF.Bloque02"),
        ("S8_NA_10", "codigo-organico-monetario-y-financiero", "art-158-6",
         "COMF Art. 158.6 — Contratación de servicios no financieros en cajeros automáticos incumple prohibición",
         "LeyesEc.Fase7B.NivelA.COMF.Bloque02.cumpleProhibicionNoFinancierosEnATMArt158_6 true", "false",
         "LeyesEc.Fase7B.NivelA.COMF.Bloque02"),
        ("S8_NA_11", "ley-organica-del-servicio-publico", "art-27",
         "LOSEP Art. 27 — Licencia paternidad acumulada cesárea/múltiple + prematuro = 28 días (15+5+8)",
         "LeyesEc.Fase7B.NivelA.LOSEP.Bloque01.diasLicenciaPaternidadArt27 .cesareaOMultipleYPrematuro", "⟨28⟩",
         "LeyesEc.Fase7B.NivelA.LOSEP.Bloque01"),
        ("S8_NA_12", "ley-organica-del-servicio-publico", "art-41",
         "LOSEP Art. 41 — Responsabilidad administrativa independiente procede con debido proceso aun con acción penal",
         "LeyesEc.Fase7B.NivelA.LOSEP.Bloque01.responsabilidadAdminIndependienteArt41 true true", "true",
         "LeyesEc.Fase7B.NivelA.LOSEP.Bloque01"),
        ("S8_NA_13", "codigo-organico-administrativo", "art-138",
         "COA Art. 138 — Registro electrónico administrativo exige disponibilidad 24 horas y >= 365 días",
         "LeyesEc.Fase7B.NivelA.COA.Bloque01.registroElectronicoDisponibleArt138 24 365", "true",
         "LeyesEc.Fase7B.NivelA.COA.Bloque01"),
        ("S8_NA_14", "codigo-organico-de-planificacion-y-finanzas-publicas", "art-122",
         "COPLAFIP Art. 122 — Liquidación presupuestaria el 1 de marzo cumple plazo y fecha inválida feb-30 rechazada",
         "(LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02.liquidacionPresupuestariaEnPlazoArt122 3 1 && !LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02.liquidacionPresupuestariaEnPlazoArt122 2 30)",
         "true",
         "LeyesEc.Fase7B.NivelA.COPLAFIP.Bloque02"),
        ("S8_NA_15", "codigo-organico-administrativo", "art-328",
         "COA Art. 328 — Causal no taxativa de excepción a la coactiva resulta inadmisible",
         "LeyesEc.Fase7B.NivelA.COA.Bloque03.excepcionCoactivaAdmisibleArt328 .otraCausalNoTaxativa", "false",
         "LeyesEc.Fase7B.NivelA.COA.Bloque03"),
        ("S8_NA_16", "codigo-organico-general-de-procesos", "art-268",
         "COGEP Art. 268 — Causal no taxativa de casación resulta improcedente",
         "LeyesEc.Fase7B.NivelA.COGEP.Bloque03.causalCasacionValidaArt268 .otraCausalNoTaxativa", "false",
         "LeyesEc.Fase7B.NivelA.COGEP.Bloque03"),
    ]
    for cid, norma, art, desc, expr, exp, mod in s8_items:
        add(cid, "nivel_a_granular_fase7b_bis", 3, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    # =========================================================================
    # SUITE 9: Ordenanzas GADs (Quito/Guayaquil/Cuenca/Santo Domingo) + Normativa Secundaria + Cruces P4 (Fase 7D, 16 casos)
    # =========================================================================
    s9_items = [
        ("S9_7D_01", 7, "ordenanza-gad-quito-060-2023", "art-34",
         "GAD DMQ Quito Ord. 060-2023 — Prohibición absoluta de regresividad en infraestructura verde-azul",
         "LeyesEc.Fase7D.OrdenanzasGADs.intervencionVerdeAzulQuitoValida true true true", "false",
         "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_02", 7, "ordenanza-gad-guayaquil-ro1626", "art-6",
         "GAD Guayaquil RO 1626 Arts. 6–7 — Discontinuidad no-monótona en umbral 5 % SBU (P7D_01)",
         "(LeyesEc.Fase7D.OrdenanzasGADs.tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18808⟩ ⟨40000⟩ ⟨47000⟩).valor < (LeyesEc.Fase7D.OrdenanzasGADs.tasaDesechosGuayaquilCentavosArt6Art7 350 ⟨18800⟩ ⟨40000⟩ ⟨47000⟩).valor",
         "True", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_03", 7, "ordenanza-gad-cuenca-ro1523", "art-5",
         "GAD Cuenca RO 1523 Art. 5 — ETAM simplificado SGT ≤ 3 % y término máximo de 5 días",
         "(LeyesEc.Fase7D.OrdenanzasGADs.aplicaTramiteSimplificadoETAMCuenca 1000 1030 false false == true && LeyesEc.Fase7D.OrdenanzasGADs.aplicaTramiteSimplificadoETAMCuenca 1000 1031 false false == false && LeyesEc.Fase7D.OrdenanzasGADs.resolucionETAMCuencaEnTermino ⟨5⟩ == true)",
         "true", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_04", 7, "ordenanza-gad-santo-domingo-e113", "art-5",
         "GAD Municipal Santo Domingo E-113-WEA RO 1195 — ETAM urbano ≤ 10 % (excedente y déficit) y tasa administrativa USD 50,00",
         "(LeyesEc.Fase7D.OrdenanzasGADs.dentroETAMSantoDomingoArt5 1000 1100 true == true && LeyesEc.Fase7D.OrdenanzasGADs.dentroETAMSantoDomingoArt5 1000 1101 true == false && LeyesEc.Fase7D.OrdenanzasGADs.dentroETAMSantoDomingoArt5 1000 900 true == true && LeyesEc.Fase7D.OrdenanzasGADs.dentroETAMSantoDomingoArt5 1000 899 true == false && LeyesEc.Fase7D.OrdenanzasGADs.tasaRegularizacionSantoDomingoValidaArt7 ⟨5000⟩ == true)",
         "true", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_05", 7, "ordenanza-gad-santo-domingo-m083", "art-9",
         "GAD Municipal Santo Domingo M-083-WEA RO 1194 — Avalúo catastral bienio 2026–2027 (suelo + construcción)",
         "LeyesEc.Fase7D.OrdenanzasGADs.avaluoCatastralSantoDomingo2026 ⟨5000000⟩ ⟨3000000⟩", "⟨8000000⟩",
         "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_06", 7, "ordenanza-gad-provincial-sd-009", "art-259",
         "GAD Provincial Santo Domingo Ord. 009 — Suplemento de crédito exige aprobación del legislativo provincial (Art. 259 COOTAD)",
         "(LeyesEc.Fase7D.OrdenanzasGADs.reformaPresupuestariaProvincialValida .suplementoCredito true true == true && LeyesEc.Fase7D.OrdenanzasGADs.reformaPresupuestariaProvincialValida .suplementoCredito false true == false)",
         "true", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_07", 7, "ordenanza-gad-control-cre", "art-301",
         "CRE Arts. 263, 264 y 301 — Ningún GAD crea impuestos y GAD provincial carece de competencia en uso de suelo urbano",
         "(LeyesEc.Fase7D.OrdenanzasGADs.ordenanzaGADCompatibleCRE .municipalOMetropolitano .impuestoNuevo true == false && LeyesEc.Fase7D.OrdenanzasGADs.ordenanzaGADCompatibleCRE .provincial .usoYGestionSueloUrbano true == false)",
         "true", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_08", 7, "ordenanza-gad-peaje-cc6121", "cc-61-21",
         "Sentencia CC 61-21-IN/23 — Tarifa de peaje GAD por resolución administrativa solo conserva eficacia en ventana diferida (hasta 2024-05-31) y requiere ordenanza desde 2024-06-01 (Art. 301 CRE)",
         "(LeyesEc.Fase7D.OrdenanzasGADs.tarifaPeajeGADCompatibleCC6121 20240531 20240531 false == true && LeyesEc.Fase7D.OrdenanzasGADs.tarifaPeajeGADCompatibleCC6121 20240601 20240601 false == false && LeyesEc.Fase7D.OrdenanzasGADs.tarifaPeajeGADCompatibleCC6121 20261216 20261216 true == true)",
         "true", "LeyesEc.Fase7D.OrdenanzasGADs"),
        ("S9_7D_09", 7, "resolucion-sri-nac-dgercgc25-00000043", "art-1",
         "SRI Res. NAC-DGERCGC25-00000043 — Tabla IR 2026: fracción exenta USD 12.208 y techo marginal ≤ 37 %",
         "(LeyesEc.Fase7D.NormativaSecundaria.calcularIR2026ResolucionSRI ⟨12208⟩ == ⟨0⟩ && LeyesEc.Fase7D.NormativaSecundaria.resolucionSRIActualizacionValida ⟨12208⟩ ⟨3700⟩ true == true && LeyesEc.Fase7D.NormativaSecundaria.resolucionSRIActualizacionValida ⟨12208⟩ ⟨3701⟩ true == false)",
         "true", "LeyesEc.Fase7D.NormativaSecundaria"),
        ("S9_7D_10", 7, "resolucion-iess-cd100-cd554", "cc-16-18",
         "IESS C.D. 100 / C.D. 554 + CC 16-18-IN/21 — Fórmula regresiva C.D. 554 inválida; prevalece base 5 mejores años",
         "(LeyesEc.Fase7D.NormativaSecundaria.resolucionIESSPensionValidaPostCC1618 .promedio5MejoresAniosCD100 false == true && LeyesEc.Fase7D.NormativaSecundaria.resolucionIESSPensionValidaPostCC1618 .formulaRegresivaCD554ExpulsadaCC false == false)",
         "true", "LeyesEc.Fase7D.NormativaSecundaria"),
        ("S9_7D_11", 7, "resolucion-sercop-2023-0134", "art-50",
         "SERCOP R.E-SERCOP-2023-0134 vs. LOSNCP R.O. 140 4S — Techo ínfima USD 10.000 y complementarios 8 %/15 %",
         "(LeyesEc.Fase7D.NormativaSecundaria.resolucionSERCOPCompatibleLOSNCP ⟨1000000⟩ ⟨800⟩ ⟨1500⟩ == true && LeyesEc.Fase7D.NormativaSecundaria.resolucionSERCOPCompatibleLOSNCP ⟨1000001⟩ ⟨800⟩ ⟨1500⟩ == false)",
         "true", "LeyesEc.Fase7D.NormativaSecundaria"),
        ("S9_7D_12", 7, "acuerdo-mdt-2024-039", "dg-7",
         "MDT Acuerdo MDT-2024-039 vs. LOSEP DG Séptima — Ningún servidor distinto del Presidente puede ganar ≥ USD 5.072,00",
         "(LeyesEc.Fase7D.NormativaSecundaria.acuerdoMDTEscalaCompatibleLOSEP ⟨507199⟩ false == true && LeyesEc.Fase7D.NormativaSecundaria.acuerdoMDTEscalaCompatibleLOSEP ⟨507200⟩ false == false)",
         "true", "LeyesEc.Fase7D.NormativaSecundaria"),
        ("S9_7D_13", 4, "ley-de-seguridad-social", "art-201",
         "LSS Art. 201 (Libro II régimen solidario 50 %) vs. Art. 229 (Libro III transición 75 %) — Diferencia exacta de 2500 bps entre regímenes",
         "(LeyesEc.Fase7D.NivelA.LeySeguridadSocial.tasaPensionTransicionArt229Bps - LeyesEc.Fase7D.NivelA.LeySeguridadSocial.tasaPensionBaseArt201Bps)",
         "2500", "LeyesEc.Fase7D.NivelA.LeySeguridadSocial"),
        ("S9_7D_14", 4, "codigo-civil", "art-21",
         "Cómputo etario exacto a los 12 años en Código Civil Art. 21 (impúber) y CONA Art. 4 (adolescente)",
         "(LeyesEc.Fase7D.NivelA.CodigoCivil.clasificarEdadCivilArt21 12 == .impuber && LeyesEc.Fase7D.NivelA.CodigoNinezAdolescencia.clasificarSujetoCONAArt4 12 == .adolescente)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoCivil"),
        ("S9_7D_15", 4, "ley-de-regimen-tributario-interno", "art-65",
         "LRTI Art. 65 — Banda IVA 13 %–15 % exige dictamen favorable MEF sobre el 13 % y rechaza > 15 %",
         "(LeyesEc.Fase7D.NivelA.LRTI.tarifaIVAValidaArt65 ⟨1300⟩ false == true && LeyesEc.Fase7D.NivelA.LRTI.tarifaIVAValidaArt65 ⟨1500⟩ true == true && LeyesEc.Fase7D.NivelA.LRTI.tarifaIVAValidaArt65 ⟨1501⟩ true == false)",
         "true", "LeyesEc.Fase7D.NivelA.LRTI"),
        ("S9_7D_16", 4, "codigo-del-trabajo", "art-69",
         "Código del Trabajo Art. 69 — Vacaciones anuales 15 días + antigüedad sobre 5 años con tope 30 días",
         "(LeyesEc.Fase7D.NivelA.CodigoTrabajo.diasVacacionesAnualesArt69 ⟨5⟩ == ⟨15⟩ && LeyesEc.Fase7D.NivelA.CodigoTrabajo.diasVacacionesAnualesArt69 ⟨20⟩ == ⟨30⟩ && LeyesEc.Fase7D.NivelA.CodigoTrabajo.diasVacacionesAnualesArt69 ⟨25⟩ == ⟨30⟩)",
         "true", "LeyesEc.Fase7D.NivelA.CodigoTrabajo"),
    ]
    for cid, peld, norma, art, desc, expr, exp, mod in s9_items:
        add(cid, "peldano4_gads_secundaria_fase7d", peld, norma, art, desc, "ejecutable_lean", expr, exp, mod)

    return cases


def main() -> int:
    cases = build_cases()
    if len(cases) < 300:
        raise RuntimeError(f"Se requieren >= 300 casos, generados {len(cases)}")
    ids = [c["id"] for c in cases]
    if len(ids) != len(set(ids)):
        raise RuntimeError("IDs duplicados en benchmark_semantica_ec.json")

    by_tipo = {}
    by_suite = {}
    for c in cases:
        by_tipo[c["tipo_evaluacion"]] = by_tipo.get(c["tipo_evaluacion"], 0) + 1
        by_suite[c["suite"]] = by_suite.get(c["suite"], 0) + 1

    payload = {
        "schema_version": "0.1.0",
        "corte": "2026-12-15",
        "descripcion": "Benchmark semántico independiente de Ecuador (344 casos reales: cierre completo Peldaños 1–4 + 16 casos de Ordenanzas GADs y Normativa Secundaria Fase 7D) que evalúa separadamente exactitud en kernel Lean 4.36.0, cobertura, abstenciones justificadas (FormalisationBoundary), deuda técnica (0 en Peldaños 1–4) y errores definitivos, incluyendo el cruce exacto de escaños 128 vs. 130 / 151 (CRE Art. 118 vs. Código de la Democracia Art. 150, Censo INEC 2022).",
        "total_casos": len(cases),
        "por_tipo_evaluacion": by_tipo,
        "por_suite": by_suite,
        "casos": cases,
    }
    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    if "--verificar" in sys.argv[1:]:
        cur = json.loads(OUT_PATH.read_text(encoding="utf-8"))
        if cur != payload:
            raise RuntimeError("evaluacion/benchmark_semantica_ec.json desactualizado")
    else:
        OUT_PATH.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"OK: {len(cases)} casos en {OUT_PATH.relative_to(ROOT)} | por_tipo={by_tipo}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
