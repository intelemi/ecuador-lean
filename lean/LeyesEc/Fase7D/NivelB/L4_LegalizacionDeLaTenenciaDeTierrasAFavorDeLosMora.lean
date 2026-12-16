import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_LegalizacionDeLaTenenciaDeTierrasAFavorDeLosMora

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Legalización de la Tenencia de Tierras a Favor de los Moradores y Posesionarios de Predios que se Encuentran dentro de la Circunscripción Territorial de los Cantones Guayaquil, Samborondón y El Triunfo**
(R.O. 183, 03 de octubre de 2007; 10/10 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_LegalizacionDeLaTenenciaDeTierrasAFavorDeLosMora

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (10/10 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-legalizacion-de-la-tenencia-de-tierras-a-favor-de-los-mora"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 10
  , fechaVigenciaDesde := 20071003
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CantonBeneficiarioArt1 where
  | guayaquil
  | samborondon
  | elTriunfo
  | otroCanton
  deriving DecidableEq, Repr, BEq

inductive DestinoPredioArt1 where
  | asentamientoPoblacionalVivienda
  | serviciosBasicosYEspaciosVerdes
  | otroDestinoIlicito
  deriving DecidableEq, Repr, BEq

structure SolicitudAdjudicacionArt2 where
  poseeUnSoloPredioEnCanton : Bool
  declaracionResponsableFirmada : Bool
  verificacionNegativaRegistrador : Bool
  dentroExtensionMaxima : Bool
  enZonaRiesgo : Bool
  plazoPagoAnios : Anios
  falsedadDeclaracion : Bool
  deriving DecidableEq, Repr, BEq

inductive ResultadoAdjudicacionArt2 where
  | adjudicableDirectamente
  | revocadoPorFalsedad
  | rechazadoNoElegible
  | reubicacionPorZonaRiesgo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt2CapacidadPago : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Capacidad de pago y condición socioeconómica para fijar precio por metro cuadrado y condiciones en normativa secundaria"
  , motivoAbstencion :=
      "La determinación tarifaria municipal y los parámetros de extensión máxima corresponden a ordenanzas de cada GAD y normativa secundaria del ente rector."
  , autoridadInterprete :=
      "Concejos Municipales de Guayaquil, Samborondón y El Triunfo y ente rector de hábitat y vivienda"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def procedeExpropiacionCantonalArt1 (c : CantonBeneficiarioArt1) (d : DestinoPredioArt1)
    (enSectorComprendido : Bool) : Bool :=
  enSectorComprendido &&
  (match c with
   | .otroCanton => false
   | _ => true) &&
  (match d with
   | .otroDestinoIlicito => false
   | _ => true)

def plazoMaximoPagoAniosArt2 : Anios := ⟨10⟩
def plazoCatastroVISDiasArt2 : Dias := ⟨90⟩
def plazoProhibicionEnajenarAniosArt2 : Anios := ⟨10⟩

def evaluarAdjudicacionArt2 (s : SolicitudAdjudicacionArt2) : ResultadoAdjudicacionArt2 :=
  if s.falsedadDeclaracion then .revocadoPorFalsedad
  else if s.enZonaRiesgo then .reubicacionPorZonaRiesgo
  else if s.poseeUnSoloPredioEnCanton &&
          s.declaracionResponsableFirmada &&
          s.verificacionNegativaRegistrador &&
          s.dentroExtensionMaxima &&
          s.plazoPagoAnios.valor ≤ plazoMaximoPagoAniosArt2.valor then
    .adjudicableDirectamente
  else
    .rechazadoNoElegible

def catastroVISDentroPlazoArt2 (diasDesdePresentacion : Dias) : Bool :=
  decide (diasDesdePresentacion.valor ≤ plazoCatastroVISDiasArt2.valor)

def puedeEnajenarInmuebleArt2 (aniosDesdeInscripcion : Anios) (saldoPendienteCero : Bool) : Bool :=
  saldoPendienteCero && decide (aniosDesdeInscripcion.valor ≥ plazoProhibicionEnajenarAniosArt2.valor)

def bpsDescuentoMunicipalArt3 : PuntosBase := ⟨2000⟩

def descuentoMunicipalRecaudadoArt3 (totalRecaudado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase totalRecaudado.valor bpsDescuentoMunicipalArt3⟩

def remanenteParaIndemnizacionArt3 (totalRecaudado : CentavosUSD) : CentavosUSD :=
  ⟨totalRecaudado.valor - (descuentoMunicipalRecaudadoArt3 totalRecaudado).valor⟩

def demandaReivindicacionSuspendeExpropiacionDG2 : Bool := false

def plazoNormativaSecundariaDG4 : Dias := ⟨60⟩

def normativaEmitidaEnPlazoDG4 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoNormativaSecundariaDG4.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 10/10
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de utilidad pública y expropiación a favor de Guayaquil, Samborondón y El Triunfo de asentamientos y espacios verdes."
    , funcionesAsociadas := ["procedeExpropiacionCantonalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Adjudicación o venta directa a posesionarios de un único inmueble, plazo máximo 10 años, catastro en 90 días y patrimonio familiar por 10 años."
    , funcionesAsociadas := ["plazoMaximoPagoAniosArt2", "plazoCatastroVISDiasArt2", "plazoProhibicionEnajenarAniosArt2", "evaluarAdjudicacionArt2", "catastroVISDentroPlazoArt2", "puedeEnajenarInmuebleArt2", "fronteraArt2CapacidadPago"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Indemnización a nudos propietarios con descuento del 20 % para inversión municipal en servicios comunitarios y mejoras."
    , funcionesAsociadas := ["bpsDescuentoMunicipalArt3", "descuentoMunicipalRecaudadoArt3", "remanenteParaIndemnizacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente en el texto vigente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Disposición General Primera derogada expresamente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Las demandas de reivindicación no suspenden ni afectan el proceso de expropiación."
    , funcionesAsociadas := ["demandaReivindicacionSuspendeExpropiacionDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .no_operativa
    , resumen := "Disposición General Tercera derogada expresamente."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 60 días para que el ente rector de hábitat y vivienda expida normativa secundaria."
    , funcionesAsociadas := ["plazoNormativaSecundariaDG4", "normativaEmitidaEnPlazoDG4"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_falsedad_revoca_adjudicacion_art2 :
    ∀ (u d v ext r : Bool) (p : Anios),
      evaluarAdjudicacionArt2 ⟨u, d, v, ext, r, p, true⟩ = .revocadoPorFalsedad := by
  intro u d v ext r p
  rfl

theorem thm_saldo_pendiente_impide_enajenacion_art2 :
    ∀ (a : Anios),
      puedeEnajenarInmuebleArt2 a false = false := by
  intro a
  rfl

theorem thm_particion_recaudacion_exacta_art3 :
    ∀ (total : CentavosUSD),
      (descuentoMunicipalRecaudadoArt3 total).valor + (remanenteParaIndemnizacionArt3 total).valor =
        total.valor := by
  intro total
  unfold remanenteParaIndemnizacionArt3 descuentoMunicipalRecaudadoArt3 aplicarPuntosBase bpsDescuentoMunicipalArt3
  dsimp only
  have h : total.valor * 2000 / 10000 ≤ total.valor := by
    exact Nat.div_le_of_le_mul (by omega)
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    procedeExpropiacionCantonalArt1 .guayaquil .asentamientoPoblacionalVivienda true = true ∧
    procedeExpropiacionCantonalArt1 .otroCanton .asentamientoPoblacionalVivienda true = false ∧
    -- Frontera plazo máximo de pago 10 años: 9 / 10 / 11
    evaluarAdjudicacionArt2 ⟨true, true, true, true, false, ⟨9⟩, false⟩ = .adjudicableDirectamente ∧
    evaluarAdjudicacionArt2 ⟨true, true, true, true, false, ⟨10⟩, false⟩ = .adjudicableDirectamente ∧
    evaluarAdjudicacionArt2 ⟨true, true, true, true, false, ⟨11⟩, false⟩ = .rechazadoNoElegible ∧
    evaluarAdjudicacionArt2 ⟨true, true, true, true, true, ⟨5⟩, false⟩ = .reubicacionPorZonaRiesgo ∧
    -- Frontera catastro VIS 90 días: 89 / 90 / 91
    catastroVISDentroPlazoArt2 ⟨89⟩ = true ∧
    catastroVISDentroPlazoArt2 ⟨90⟩ = true ∧
    catastroVISDentroPlazoArt2 ⟨91⟩ = false ∧
    -- Frontera prohibición de enajenar 10 años: 9 / 10 / 11
    puedeEnajenarInmuebleArt2 ⟨9⟩ true = false ∧
    puedeEnajenarInmuebleArt2 ⟨10⟩ true = true ∧
    puedeEnajenarInmuebleArt2 ⟨11⟩ true = true ∧
    -- Descuento municipal 20 % exacto (2000 bps sobre 10000 -> 2000)
    descuentoMunicipalRecaudadoArt3 ⟨10000⟩ = ⟨2000⟩ ∧
    remanenteParaIndemnizacionArt3 ⟨10000⟩ = ⟨8000⟩ ∧
    demandaReivindicacionSuspendeExpropiacionDG2 = false ∧
    -- Frontera normativa secundaria 60 días: 59 / 60 / 61
    normativaEmitidaEnPlazoDG4 ⟨59⟩ = true ∧
    normativaEmitidaEnPlazoDG4 ⟨60⟩ = true ∧
    normativaEmitidaEnPlazoDG4 ⟨61⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_LegalizacionDeLaTenenciaDeTierrasAFavorDeLosMora
