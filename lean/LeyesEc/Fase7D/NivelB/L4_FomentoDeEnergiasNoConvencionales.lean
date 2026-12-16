import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FomentoDeEnergiasNoConvencionales

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Fomento de Energías No Convencionales**
(Registro Oficial No. 223 de 16 de abril de 1982; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FomentoDeEnergiasNoConvencionales

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-fomento-de-energias-no-convencionales"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 19820416
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "art-7"
  , "art-8"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive FuenteEnergiaNoConvencionalArt2 where
  | solar
  | geotermica
  | eolica
  | biomasa
  | miniHidroelectrica
  | otraNoConvencional
  deriving DecidableEq, Repr, BEq

inductive RegimenIncentivoIndustrialArt4 where
  | leyFomentoIndustrial
  | leyFomentoPequenaIndustriaYArtesania
  | listaInversionesDirigidasLID
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def fomentoCoordinadoPorINEArt1 (bajoCoordinacionINE : Bool) : Bool :=
  bajoCoordinacionINE

def potenciaMaxMiniHidroKWArt2 : Nat := 5000
def bpsGravamenUnicoCIFArt2 : PuntosBase := ⟨100⟩

def procedeExoneracionImportacionArt2
    (fuente : FuenteEnergiaNoConvencionalArt2) (potenciaKW : Nat)
    (noProducidoEnPais informeFinanzas informeINE informeINECEL : Bool) : Bool :=
  noProducidoEnPais && informeFinanzas && informeINE &&
  (match fuente with
   | .miniHidroelectrica => informeINECEL && decide (potenciaKW ≤ potenciaMaxMiniHidroKWArt2)
   | _ => true)

def gravamenUnicoImportacionArt2 (valorCIF : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase valorCIF.valor bpsGravamenUnicoCIFArt2⟩

def habilitaComercializacionEquiposArt2
    (certificadoCalidadINE preciosFijadosMICIP : Bool) : Bool :=
  certificadoCalidadINE && preciosFijadosMICIP

def puedeAcogerseIncentivoIndustrialArt4 (esEmpresaNacionalFabricante cumpleRequisitos : Bool)
    (_r : RegimenIncentivoIndustrialArt4) : Bool :=
  esEmpresaNacionalFabricante && cumpleRequisitos

def elegibleLineaCreditoArt5 (conformeLeyRegimenMonetario : Bool) : Bool :=
  conformeLeyRegimenMonetario

def tasasServicioPublicoValidasArt6 (conformeConstitucionYLeyes : Bool) : Bool :=
  conformeConstitucionYLeyes

def plazoReglamentoDiasArt7 : Dias := ⟨90⟩

def reglamentoExpedidoEnPlazoArt7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoReglamentoDiasArt7.valor)

def leyVigenteDesdeROArt8 (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Fomento estatal de recursos energéticos no convencionales bajo coordinación del Instituto Nacional de Energía."
    , funcionesAsociadas := ["fomentoCoordinadoPorINEArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Exoneración arancelaria sustituida por gravamen único de 1 % CIF (mini-hidro hasta 5.000 kW) y requisitos de comercialización."
    , funcionesAsociadas := ["potenciaMaxMiniHidroKWArt2", "bpsGravamenUnicoCIFArt2", "procedeExoneracionImportacionArt2", "gravamenUnicoImportacionArt2", "habilitaComercializacionEquiposArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Acceso de empresas fabricantes nacionales a beneficios de Fomento Industrial, Pequeña Industria/Artesanía o LID."
    , funcionesAsociadas := ["puedeAcogerseIncentivoIndustrialArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Líneas de crédito de BNF, BDE, BEV y otras IFI conforme a la Ley de Régimen Monetario."
    , funcionesAsociadas := ["elegibleLineaCreditoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Regulación de tasas para servicio público con energías no convencionales conforme a la Constitución y leyes."
    , funcionesAsociadas := ["tasasServicioPublicoValidasArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Plazo impostergable de 90 días para expedición del Reglamento."
    , funcionesAsociadas := ["plazoReglamentoDiasArt7", "reglamentoExpedidoEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeROArt8"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_minihidro_sobre_5000kw_no_exonerada_art2 :
    ∀ (kw : Nat) (np fin ine inecel : Bool),
      kw > 5000 →
      procedeExoneracionImportacionArt2 .miniHidroelectrica kw np fin ine inecel = false := by
  intro kw np fin ine inecel hkw
  unfold procedeExoneracionImportacionArt2 potenciaMaxMiniHidroKWArt2
  cases np <;> cases fin <;> cases ine <;> cases inecel <;> simp
  omega

theorem thm_reglamento_fuera_90_dias_incumple_art7 :
    ∀ (d : Dias),
      d.valor > 90 →
      reglamentoExpedidoEnPlazoArt7 d = false := by
  intro d hd
  unfold reglamentoExpedidoEnPlazoArt7 plazoReglamentoDiasArt7
  simp [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    fomentoCoordinadoPorINEArt1 true = true ∧
    -- Frontera exacta 5000 kW mini-hidro Art. 2: 4999 / 5000 / 5001
    procedeExoneracionImportacionArt2 .miniHidroelectrica 4999 true true true true = true ∧
    procedeExoneracionImportacionArt2 .miniHidroelectrica 5000 true true true true = true ∧
    procedeExoneracionImportacionArt2 .miniHidroelectrica 5001 true true true true = false ∧
    procedeExoneracionImportacionArt2 .solar 10000 true true true false = true ∧
    -- Gravamen único 1 % CIF (100 bps sobre 10000 -> 100)
    gravamenUnicoImportacionArt2 ⟨10000⟩ = ⟨100⟩ ∧
    habilitaComercializacionEquiposArt2 true true = true ∧
    habilitaComercializacionEquiposArt2 true false = false ∧
    puedeAcogerseIncentivoIndustrialArt4 true true .leyFomentoIndustrial = true ∧
    elegibleLineaCreditoArt5 true = true ∧
    tasasServicioPublicoValidasArt6 true = true ∧
    -- Frontera exacta 90 días Art. 7: 89 / 90 / 91
    reglamentoExpedidoEnPlazoArt7 ⟨89⟩ = true ∧
    reglamentoExpedidoEnPlazoArt7 ⟨90⟩ = true ∧
    reglamentoExpedidoEnPlazoArt7 ⟨91⟩ = false ∧
    leyVigenteDesdeROArt8 true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeROArt8 true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FomentoDeEnergiasNoConvencionales
