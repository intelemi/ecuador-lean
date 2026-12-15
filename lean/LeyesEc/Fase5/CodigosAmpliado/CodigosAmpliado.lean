-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5.CodigosAmpliado.Base5D
import LeyesEc.Fase5.CodigosAmpliado.CodigoCivilAmp
import LeyesEc.Fase5.CodigosAmpliado.CoipAmp
import LeyesEc.Fase5.CodigosAmpliado.CogepAmp
import LeyesEc.Fase5.CodigosAmpliado.CootadAmp
import LeyesEc.Fase5.CodigosAmpliado.ComfAmp
import LeyesEc.Fase5.CodigosAmpliado.LrtiAmp
import LeyesEc.Fase5.CodigosAmpliado.CodigoTrabajoAmp
import LeyesEc.Fase5.CodigosAmpliado.CoaAmp

/-!
# LeyesEc.Fase5.CodigosAmpliado.CodigosAmpliado — Consolidación global Fase 5D (208 anclas + `CA01`–`CA03`)

Consolida las 208 nuevas anclas `.vigente` de los 8 códigos troncales (`1.309 + 208 = 1.517`),
verifica 0 solape universal contra A1–A6 (`145`) y Fase 4C (`157`), y certifica los 3 defectos
literales internos `CA01`–`CA03` con deduplicación en kernel frente a la lista íntegra de los
153 identificadores históricos (`idsHistoricos153`, acumulado `153 + 3 = 156`).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5.GrupoACierre

/-- Catálogo cerrado de los 3 defectos literales internos certificados en Fase 5D (`CA01`–`CA03`). -/
def catalogoFase5D : List RegistroCA := [
  { id := "CA01"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-47", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] },
  { id := "CA02"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-101", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] },
  { id := "CA03"
    codigo := .comf
    familia := .remisionInternaDerogadaLibroII
    norma := "codigo-organico-monetario-y-financiero"
    articulos := ["libro-ii-ley-de-mercado-de-valores-codif--art-190", "libro-ii-ley-de-mercado-de-valores-codif--art-7", "disposicion-reformatoria-decima-septima"] }
]

/-- Inventario íntegro en kernel de los 153 identificadores históricos previos (`idsPrevios152 ++ idsHallazgos5C`). -/
def idsHistoricos153 : List String :=
  idsPrevios152 ++ idsHallazgos5C

/-- Desglose por área de las 792 anclas profundas de A1–A6 (`ejecutable-a1..a6.json`). -/
def anclasProfundasA1A6Desglose : List (String × Nat) :=
  [("A1", 172), ("A2", 104), ("A3", 137), ("A4", 133), ("A5", 114), ("A6", 132)]

/-- Suma derivada de las 792 anclas profundas de A1–A6. -/
def totalAnclasProfundasA1A6 : Nat :=
  (anclasProfundasA1A6Desglose.map Prod.snd).foldl (· + ·) 0

/-- Suma derivada en kernel de las 208 anclas nuevas en los 8 códigos de Fase 5D. -/
def totalAnclasNuevas5D : Nat :=
  anclasNuevas5D_cc.length + anclasNuevas5D_coip.length + anclasNuevas5D_cogep.length +
  anclasNuevas5D_cootad.length + anclasNuevas5D_comf.length + anclasNuevas5D_lrti.length +
  anclasNuevas5D_ct.length + anclasNuevas5D_coa.length

/-- Suma derivada en kernel de las 145 anclas previas A1–A6 de los 8 códigos. -/
def totalAnclasPrevias8A1A6 : Nat :=
  anclasPreviasA1A6_cc.length + anclasPreviasA1A6_coip.length + anclasPreviasA1A6_cogep.length +
  anclasPreviasA1A6_cootad.length + anclasPreviasA1A6_comf.length + anclasPreviasA1A6_lrti.length +
  anclasPreviasA1A6_ct.length + anclasPreviasA1A6_coa.length

/-- Suma derivada en kernel de las 157 anclas previas Fase 4C de los 8 códigos. -/
def totalAnclasPrevias8F4C : Nat :=
  anclasNuevas_cc.length + anclasNuevas_coip.length + anclasNuevas_cogep.length +
  anclasNuevas_cootad.length + anclasNuevas_comf.length + anclasNuevas_lrti.length +
  anclasNuevas_ct.length + anclasNuevas_coa.length

/-- Resumen cuantitativo consolidado del Bloque 5D derivado desde definiciones de A1–A6, 4C, 4D y 5C. -/
def resumenFase5D : ResumenFase5D :=
  let anclasPreviasProfundas :=
    totalAnclasProfundasA1A6 + totalAnclasPrevias8F4C + totalAnclasNuevasFase4D + totalAnclasNuevas5C
  { codigosAmpliados          := 8
    anclasPrevias8A1A6        := totalAnclasPrevias8A1A6
    anclasPrevias8F4C         := totalAnclasPrevias8F4C
    anclasNuevas5D            := totalAnclasNuevas5D
    anclasProfundasPrevias    := anclasPreviasProfundas
    anclasProfundasAcumuladas := anclasPreviasProfundas + totalAnclasNuevas5D
    totalPrevios              := erroresCertificadosPreviosPre5D
    totalNuevosCA             := catalogoFase5D.length
    totalAcumulado            := erroresCertificadosPreviosPre5D + catalogoFase5D.length }

/-- Certifica en kernel los totales consolidados de Fase 5D (`208` nuevas anclas → `1.517`, `153 + 3 = 156` errores). -/
theorem f5d_resumen_consolidado_exacto :
    resumenFase5D.codigosAmpliados = 8 ∧
    resumenFase5D.anclasPrevias8A1A6 = 145 ∧
    resumenFase5D.anclasPrevias8F4C = 157 ∧
    resumenFase5D.anclasNuevas5D = 208 ∧
    resumenFase5D.anclasProfundasPrevias = 1309 ∧
    resumenFase5D.anclasProfundasAcumuladas = 1517 ∧
    resumenFase5D.totalPrevios = 153 ∧
    resumenFase5D.totalNuevosCA = 3 ∧
    resumenFase5D.totalAcumulado = 156 ∧
    sinDuplicadosStr5D (catalogoFase5D.map (fun r => r.id)) = true := by
  decide +kernel

/-- Certifica en kernel que los 8 módulos amplían 208 anclas `.vigente` con 0 solape universal frente a A1–A6 y 4C. -/
theorem f5d_todas_208_anclas_vigentes_y_cero_solape_global :
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-civil» anclasNuevas5D_cc = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-integral-penal» anclasNuevas5D_coip = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-general-de-procesos» anclasNuevas5D_cogep = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion» anclasNuevas5D_cootad = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-monetario-y-financiero» anclasNuevas5D_comf = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«ley-de-regimen-tributario-interno» anclasNuevas5D_lrti = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-del-trabajo» anclasNuevas5D_ct = true ∧
    todasAnclasVigentesEn5D LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas5D_coa = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cc.map Prod.fst) (anclasPreviasA1A6_cc ++ anclasNuevas_cc.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coip.map Prod.fst) (anclasPreviasA1A6_coip ++ anclasNuevas_coip.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cogep.map Prod.fst) (anclasPreviasA1A6_cogep ++ anclasNuevas_cogep.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_cootad.map Prod.fst) (anclasPreviasA1A6_cootad ++ anclasNuevas_cootad.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_comf.map Prod.fst) (anclasPreviasA1A6_comf ++ anclasNuevas_comf.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_lrti.map Prod.fst) (anclasPreviasA1A6_lrti ++ anclasNuevas_lrti.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_ct.map Prod.fst) (anclasPreviasA1A6_ct ++ anclasNuevas_ct.map Prod.fst) = true ∧
    sinSolapeAnclas5D (anclasNuevas5D_coa.map Prod.fst) (anclasPreviasA1A6_coa ++ anclasNuevas_coa.map Prod.fst) = true := by
  decide +kernel

/-- Certifica en kernel la integridad completa de los 153 IDs históricos y su disjunción total frente a `CA01`–`CA03` (`153 + 3 = 156`). -/
theorem f5d_dedup_ids_ca_disjuntos_153_previos :
    idsHistoricos153.length = 153 ∧
    sinDuplicadosStr5D idsHistoricos153 = true ∧
    sinSolapeAnclas5D (catalogoFase5D.map (fun r => r.id)) idsHistoricos153 = true ∧
    sinDuplicadosStr5D (idsHistoricos153 ++ catalogoFase5D.map (fun r => r.id)) = true ∧
    (idsHistoricos153 ++ catalogoFase5D.map (fun r => r.id)).length = 156 := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
