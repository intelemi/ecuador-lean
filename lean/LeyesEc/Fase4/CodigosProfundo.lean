-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.CrucesInterarea
import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Fase4.Codigos.CodigoCivilExt
import LeyesEc.Fase4.Codigos.CoipExt
import LeyesEc.Fase4.Codigos.CogepExt
import LeyesEc.Fase4.Codigos.CootadExt
import LeyesEc.Fase4.Codigos.ComfExt
import LeyesEc.Fase4.Codigos.LrtiExt
import LeyesEc.Fase4.Codigos.CodigoTrabajoExt
import LeyesEc.Fase4.Codigos.CoaExt

/-!
# LeyesEc.Fase4.CodigosProfundo — Consolidación formal de Fase 4C (8 códigos + PC01–PC02)

Consolida los 8 módulos ejecutables nuevos, certifica en kernel la fidelidad 1-a-1 de las
157 anclas literales nuevas (100 % vigentes y 0 % solapadas con A1–A6), verifica la no
duplicación contra los 122 errores previos certificados y establece el nuevo total acumulado `124`.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Catálogo único estructurado de los 2 hallazgos internos certificados en Fase 4C (`PC01`–`PC02`). -/
def catalogoFase4C : List RegistroPC := [
  { id := "PC01", codigo := .coa, familia := .contradiccionPisoRemate, norma := "codigo-organico-administrativo", articulos := ["art-302"] },
  { id := "PC02", codigo := .coa, familia := .contradiccionDeonticaFacilidadPago, norma := "codigo-organico-administrativo", articulos := ["art-276", "art-277", "art-278"] }
]

/-- Los 8 códigos troncales profundizados en Fase 4C. -/
def codigosCubiertos4C : List CodigoTroncal4C := [
  .codigoCivil, .coip, .cogep, .cootad, .comf, .lrti, .codigoTrabajo, .coa
]

/-- Identificadores derivados directamente desde `catalogoFase4C`. -/
def todosIdsFase4C : List String := catalogoFase4C.map RegistroPC.id

/-- Los 122 identificadores históricos certificados antes de Fase 4C (97 + 23 + 2). -/
def idsPrevios122 : List String := ["CC01", "CD01", "CD02", "CI01", "CI02", "CI03", "CI04", "CQ01", "CQ02", "CQ03", "CQ04", "CR01", "CR02", "CR03", "CR04", "CR05", "D01", "D02", "DD01", "DD02", "DD03", "DD04", "DD05", "DD06", "DD07", "DD08", "DD09", "DD10", "DD11", "DD12", "DD13", "DD14", "DD15", "DD16", "DD17", "DD18", "DD19", "DD20", "DD21", "DD22", "DD23", "DD24", "DD25", "DD26", "DD27", "DD28", "DD29", "DD30", "DD31", "DD32", "DD33", "DI01", "EA01", "EA02", "EA03", "EA04", "EA05", "EA06", "EA07", "EA08", "EA09", "EA10", "EA11", "EA12", "EA13", "EA14", "EA15", "EA16", "EA17", "ET01", "ET02", "ET03", "ET04", "ET05", "ET06", "ET07", "IX01", "IX02", "LC01", "R01", "R02", "R03", "R04", "R05", "R06", "R07", "R08", "R09", "R10", "R11", "R12", "R13", "R14", "R15", "R16", "RC01", "RC02", "RC03", "RM01", "RM02", "RM03", "RM04", "RM05", "RM06", "RM07", "RM08", "RM09", "RM10", "RM11", "RM12", "RM13", "RM14", "RM15", "RM16", "RM17", "RM18", "RM19", "RM20", "RM21", "RM22", "RM23", "T06"]

/-- Conteo total derivado de anclas literales nuevas verificadas en los 8 códigos. -/
def totalAnclasNuevasFase4C : Nat :=
  anclasNuevas_cc.length + anclasNuevas_coip.length + anclasNuevas_cogep.length +
  anclasNuevas_cootad.length + anclasNuevas_comf.length + anclasNuevas_lrti.length +
  anclasNuevas_ct.length + anclasNuevas_coa.length

/-- Resumen cuantitativo consolidado de Fase 4C derivado de los catálogos formales. -/
def resumenFase4C : ResumenFase4C := {
  totalPrevios         := erroresCertificadosPreviosPre4C
  totalNuevosPC        := catalogoFase4C.length
  totalAcumulado       := erroresCertificadosPreviosPre4C + catalogoFase4C.length
  codigosProfundizados := codigosCubiertos4C.length
  totalAnclasNuevas    := totalAnclasNuevasFase4C
}

/-- Certifica la fidelidad 1-a-1 de TODAS las 157 anclas literales nuevas en `LeyesEc.Corpus` (los 8 códigos). -/
theorem f4c_profundo_157_anclas_corpus_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-civil» anclasNuevas_cc = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas_coip = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas_cogep = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas_cootad = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas_comf = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas_lrti = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas_ct = true ∧
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas_coa = true :=
  ⟨f4c_cc_anclas_vigentes, f4c_coip_anclas_vigentes, f4c_cogep_anclas_vigentes, f4c_cootad_anclas_vigentes,
   f4c_comf_anclas_vigentes, f4c_lrti_anclas_vigentes, f4c_ct_anclas_vigentes, f4c_coa_anclas_vigentes⟩

/-- Certifica los totales consolidados de Fase 4C: 8 códigos, 157 anclas nuevas, 2 hallazgos nuevos y 124 acumulados. -/
theorem f4c_profundo_resumen_exacto :
    resumenFase4C.codigosProfundizados = 8 ∧
    resumenFase4C.totalAnclasNuevas = 157 ∧
    resumenFase4C.totalPrevios = 122 ∧
    resumenFase4C.totalNuevosPC = 2 ∧
    resumenFase4C.totalAcumulado = 124 := by
  decide +kernel

/-- Certifica la integridad del inventario previo de 122 IDs y la ausencia total de colisiones con `PC01`–`PC02`. -/
theorem f4c_profundo_deduplicacion_122_previos :
    idsPrevios122.length = 122 ∧
    todosUnicosStr idsPrevios122 = true ∧
    todosUnicosStr todosIdsFase4C = true ∧
    sinSolapeAnclas todosIdsFase4C idsPrevios122 = true := by
  decide +kernel

end LeyesEc.Fase4
