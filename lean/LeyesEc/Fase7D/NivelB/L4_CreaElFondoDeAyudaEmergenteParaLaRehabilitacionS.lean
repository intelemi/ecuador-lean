import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeAyudaEmergenteParaLaRehabilitacionS

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley que Crea el Fondo de Ayuda Emergente para la Rehabilitación Socio-Económica y Reconstrucción de la Provincia de Cotopaxi**
(R.O. 966, 13-06-1996; 10/10 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeAyudaEmergenteParaLaRehabilitacionS

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (10/10 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 10
  , fechaVigenciaDesde := 19960613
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
  , "art-9"
  , "art-10"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive DestinoRecursoFondoArt4 where
  | viviendasBEVRemanentePujili
  | caminosServiciosEscuelasConsejoProvincial
  | patrimonioCulturalReligioso
  deriving DecidableEq, Repr, BEq

inductive TipoCreditoArt8 where
  | cortoPlazoVencimiento1996
  | cuota1996MedianoLargoPlazo
  | viviendaIESSDestruidaSismo28Marzo1996
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt8CriterioTecnicoBNF : FormalisationBoundary :=
  { unidadId := "art-8"
  , conceptoIndeterminado :=
      "Criterio técnico del Banco Nacional de Fomento respecto a pérdidas por el terremoto"
  , motivoAbstencion :=
      "La evaluación técnica de las pérdidas agropecuarias o productivas causadas por el sismo del 28 de marzo de 1996 requiere peritaje técnico del BNF caso a caso."
  , autoridadInterprete :=
      "Banco Nacional de Fomento"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aportePresupuestoCentralSucresArt2 : Nat := 20000000000
def aporteTSESucresArt2 : Nat := 15000000000

def aporteEstatalTotalSucresArt2 : Nat :=
  aportePresupuestoCentralSucresArt2 + aporteTSESucresArt2

def contribucionCivicaUnDiaMayoArt2 (remuneracionMensualMayoSucres : Nat) (diasMes : Nat) : Nat :=
  if diasMes == 0 then 0 else remuneracionMensualMayoSucres / diasMes

def depositadoEnCuentaEspecialBCEArt3 (transferenciaAutomaticaBCE : Bool) : Bool :=
  transferenciaAutomaticaBCE

def bpsViviendaBEVArt4 : PuntosBase := ⟨7000⟩
def bpsInfraestructuraConsejoArt4 : PuntosBase := ⟨2000⟩
def bpsPatrimonioCulturalArt4 : PuntosBase := ⟨1000⟩

def bpsPorDestinoArt4 (d : DestinoRecursoFondoArt4) : PuntosBase :=
  match d with
  | .viviendasBEVRemanentePujili => bpsViviendaBEVArt4
  | .caminosServiciosEscuelasConsejoProvincial => bpsInfraestructuraConsejoArt4
  | .patrimonioCulturalReligioso => bpsPatrimonioCulturalArt4

def montoAsignadoDestinoArt4 (totalFondoSucres : Nat) (d : DestinoRecursoFondoArt4) : Nat :=
  aplicarPuntosBase totalFondoSucres (bpsPorDestinoArt4 d)

def imputableAImpuestosArt5 (esServidorPublicoOPrivado respaldadoMinisterioFinanzas : Bool) : Bool :=
  esServidorPublicoOPrivado && respaldadoMinisterioFinanzas

def plazoCensoDamnificadosDiasArt6 : Dias := ⟨15⟩
def plazoPlanEmergenteDiasArt6 : Dias := ⟨60⟩

def ejecucionPlanEnPlazoArt6 (diasCenso diasPlan : Dias) (recursosLocalesPreferentes : Bool) : Bool :=
  recursosLocalesPreferentes &&
  decide (diasCenso.valor ≤ plazoCensoDamnificadosDiasArt6.valor) &&
  decide (diasPlan.valor ≤ plazoPlanEmergenteDiasArt6.valor)

def topeNoReembolsableViviendaSucresArt7 : Nat := 12000000

def montoCreditoNoReembolsableArt7 (montoCreditoSucres : Nat) (esPersonaNaturalAfectada : Bool) : Nat :=
  if !esPersonaNaturalAfectada then 0
  else Nat.min montoCreditoSucres topeNoReembolsableViviendaSucresArt7

def procedeCondonacionArt8 (tipo : TipoCreditoArt8) (criterioTecnicoBNF : Bool) : Bool :=
  match tipo with
  | .cortoPlazoVencimiento1996 => criterioTecnicoBNF
  | .cuota1996MedianoLargoPlazo => criterioTecnicoBNF
  | .viviendaIESSDestruidaSismo28Marzo1996 => true

def sujetaControlContraloriaArt9 (esContraloriaGeneralEstado : Bool) : Bool :=
  esContraloriaGeneralEstado

def leyVigenteEspecialPrevalenteArt10 (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 10/10
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Creación declarativa del Fondo de Ayuda Emergente para Rehabilitación Socio-Económica y Reconstrucción de Cotopaxi."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento: contribución cívica de 1 día de remuneración de mayo, S/. 20.000 millones del Presupuesto y S/. 15.000 millones del TSE."
    , funcionesAsociadas := ["aportePresupuestoCentralSucresArt2", "aporteTSESucresArt2", "aporteEstatalTotalSucresArt2", "contribucionCivicaUnDiaMayoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Depósito mediante transferencia automática en cuenta especial del Banco Central del Ecuador."
    , funcionesAsociadas := ["depositadoEnCuentaEspecialBCEArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Distribución porcentual del Fondo: 70 % viviendas (BEV / Palacio Municipal Pujilí), 20 % caminos/escuelas y 10 % patrimonio cultural y religioso."
    , funcionesAsociadas := ["bpsViviendaBEVArt4", "bpsInfraestructuraConsejoArt4", "bpsPatrimonioCulturalArt4", "bpsPorDestinoArt4", "montoAsignadoDestinoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Imputabilidad tributaria de donaciones de servidores públicos y privados respaldadas según requisitos del Ministerio de Finanzas."
    , funcionesAsociadas := ["imputableAImpuestosArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Censo previo en plazo perentorio de 15 días y puesta en marcha del Plan Emergente MIDUVI en plazo máximo de 60 días."
    , funcionesAsociadas := ["plazoCensoDamnificadosDiasArt6", "plazoPlanEmergenteDiasArt6", "ejecucionPlanEnPlazoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Créditos de vivienda para personas naturales afectadas no reembolsables hasta un máximo de S/. 12.000.000."
    , funcionesAsociadas := ["topeNoReembolsableViviendaSucresArt7", "montoCreditoNoReembolsableArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Condonación de créditos BNF de 1996 previo criterio técnico de pérdidas y condonación automática de créditos hipotecarios IESS por sismo de 28-03-1996."
    , funcionesAsociadas := ["procedeCondonacionArt8", "fronteraArt8CriterioTecnicoBNF"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Exámenes especiales de la Contraloría General del Estado sobre el manejo de los recursos."
    , funcionesAsociadas := ["sujetaControlContraloriaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde publicación en el R.O. y prevalencia como ley especial."
    , funcionesAsociadas := ["leyVigenteEspecialPrevalenteArt10"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_suma_distribucion_art4_es_100_porciento :
    bpsViviendaBEVArt4.valor + bpsInfraestructuraConsejoArt4.valor + bpsPatrimonioCulturalArt4.valor = 10000 := by
  rfl

theorem thm_credito_no_reembolsable_acotado_art7 :
    ∀ (m : Nat) (af : Bool),
      montoCreditoNoReembolsableArt7 m af ≤ 12000000 := by
  intro m af
  unfold montoCreditoNoReembolsableArt7 topeNoReembolsableViviendaSucresArt7
  cases af
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

theorem thm_iess_sismo_condonacion_automatica_art8 :
    ∀ (crit : Bool),
      procedeCondonacionArt8 .viviendaIESSDestruidaSismo28Marzo1996 crit = true := by
  intro crit
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aporteEstatalTotalSucresArt2 = 35000000000 ∧
    contribucionCivicaUnDiaMayoArt2 3000000 30 = 100000 ∧
    depositadoEnCuentaEspecialBCEArt3 true = true ∧
    montoAsignadoDestinoArt4 10000 .viviendasBEVRemanentePujili = 7000 ∧
    montoAsignadoDestinoArt4 10000 .caminosServiciosEscuelasConsejoProvincial = 2000 ∧
    montoAsignadoDestinoArt4 10000 .patrimonioCulturalReligioso = 1000 ∧
    imputableAImpuestosArt5 true true = true ∧
    -- Fronteras Art. 6: censo 14/15/16 días y plan 59/60/61 días
    ejecucionPlanEnPlazoArt6 ⟨14⟩ ⟨60⟩ true = true ∧
    ejecucionPlanEnPlazoArt6 ⟨15⟩ ⟨60⟩ true = true ∧
    ejecucionPlanEnPlazoArt6 ⟨16⟩ ⟨60⟩ true = false ∧
    ejecucionPlanEnPlazoArt6 ⟨15⟩ ⟨59⟩ true = true ∧
    ejecucionPlanEnPlazoArt6 ⟨15⟩ ⟨61⟩ true = false ∧
    -- Frontera Art. 7: 11.999.999 / 12.000.000 / 12.000.001 sucres
    montoCreditoNoReembolsableArt7 11999999 true = 11999999 ∧
    montoCreditoNoReembolsableArt7 12000000 true = 12000000 ∧
    montoCreditoNoReembolsableArt7 12000001 true = 12000000 ∧
    montoCreditoNoReembolsableArt7 5000000 false = 0 ∧
    procedeCondonacionArt8 .cortoPlazoVencimiento1996 true = true ∧
    procedeCondonacionArt8 .cortoPlazoVencimiento1996 false = false ∧
    sujetaControlContraloriaArt9 true = true ∧
    leyVigenteEspecialPrevalenteArt10 true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteEspecialPrevalenteArt10 true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreaElFondoDeAyudaEmergenteParaLaRehabilitacionS
