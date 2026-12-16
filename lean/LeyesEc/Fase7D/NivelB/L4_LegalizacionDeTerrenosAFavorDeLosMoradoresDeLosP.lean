import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_LegalizacionDeTerrenosAFavorDeLosMoradoresDeLosP

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Legalización de Terrenos a Favor de los Moradores y Posesionarios de los Predios que se Encuentran Ubicados dentro de la Jurisdicción del Cantón Huaquillas**
(R.O. 541, 25 de marzo de 2002; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_LegalizacionDeTerrenosAFavorDeLosMoradoresDeLosP

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-legalizacion-de-terrenos-a-favor-de-los-moradores-de-los-p"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 20020325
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
  , "disposicion-transitoria-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EstadoTitularidadArt6 where
  | posesionSinEscritura
  | escrituraPublicaInscrita
  | escrituraEnTramiteInscripcion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt2ActosSenorYDueno : FormalisationBoundary :=
  { unidadId := "art-2"
  , conceptoIndeterminado :=
      "Valoración de actos de señor y dueño, legitimidad de posesión y capacidad socioeconómica para fijar precio por ordenanza"
  , motivoAbstencion :=
      "La calificación probatoria de actos posesorios y la fijación tarifaria según capacidad socioeconómica corresponden al municipio en cada caso."
  , autoridadInterprete :=
      "I. Municipalidad de Huaquillas"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def procedeExpropiacionHuaquillasArt1 (dentroJurisdiccionLey51 : Bool)
    (ocupadoPorAsentamientoOServicios : Bool) : Bool :=
  dentroJurisdiccionLey51 && ocupadoPorAsentamientoOServicios

def aniosMinimosPosesionArt2 : Anios := ⟨3⟩

def cumpleRequisitosPosesionarioArt2 (destinoVivienda posesionTranquilaIninterrumpida : Bool)
    (aniosPosesion : Anios) (sinOtroInmuebleEnCanton : Bool) : Bool :=
  destinoVivienda && posesionTranquilaIninterrumpida &&
  decide (aniosPosesion.valor > aniosMinimosPosesionArt2.valor) &&
  sinOtroInmuebleEnCanton

def umbralAvaluoEdificacionUSDArt3 : DolaresUSD := ⟨10000⟩
def bpsPrecioMinimoEdificacionArt3 : PuntosBase := ⟨1000⟩

def precioMinimoEdificacionArt3 (avaluoTotalUSD : DolaresUSD) : DolaresUSD :=
  if avaluoTotalUSD.valor > umbralAvaluoEdificacionUSDArt3.valor then
    ⟨aplicarPuntosBase avaluoTotalUSD.valor bpsPrecioMinimoEdificacionArt3⟩
  else
    ⟨0⟩

def bpsDescuentoMunicipalArt4 : PuntosBase := ⟨2000⟩

def descuentoMunicipalArt4 (recaudado : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase recaudado.valor bpsDescuentoMunicipalArt4⟩

def remanenteIndemnizacionNudoPropietarioArt4 (recaudado : CentavosUSD) : CentavosUSD :=
  ⟨recaudado.valor - (descuentoMunicipalArt4 recaudado).valor⟩

def expropiaServiciosYEspaciosVerdesArt5 (determinadoPorMunicipalidad : Bool) : Bool :=
  determinadoPorMunicipalidad

def excluidoDeLeyPorPropiedadArt6 (e : EstadoTitularidadArt6) : Bool :=
  match e with
  | .posesionSinEscritura => false
  | .escrituraPublicaInscrita => true
  | .escrituraEnTramiteInscripcion => true

def maximoPrediosPorNucleoFamiliarArt7 : Nat := 1

def cumpleLimiteUnicoPredioArt7 (prediosEnNucleoFamiliar : Nat) : Bool :=
  decide (prediosEnNucleoFamiliar ≤ maximoPrediosPorNucleoFamiliarArt7)

def puedeLevantarPatrimonioYProhibicionDTU
    (constituidoPorEstaLey : Bool) (obligacionesPendientesMunicipio : Bool) : Bool :=
  constituidoPorEstaLey && !obligacionesPendientesMunicipio

-- ============================================================================
-- 5. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Declaratoria de utilidad pública y expropiación a favor de la I. Municipalidad de Huaquillas de asentamientos y espacios verdes."
    , funcionesAsociadas := ["procedeExpropiacionHuaquillasArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Venta directa a posesionarios de vivienda con posesión tranquila > 3 años y sin otro inmueble cantonal."
    , funcionesAsociadas := ["aniosMinimosPosesionArt2", "cumpleRequisitosPosesionarioArt2", "fronteraArt2ActosSenorYDueno"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Precio mínimo de venta equivalente al 10 % del avalúo catastral cuando edificaciones superen USD 10.000."
    , funcionesAsociadas := ["umbralAvaluoEdificacionUSDArt3", "bpsPrecioMinimoEdificacionArt3", "precioMinimoEdificacionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Pago de indemnizaciones a nudos propietarios con descuento del 20 % para arcas municipales."
    , funcionesAsociadas := ["bpsDescuentoMunicipalArt4", "descuentoMunicipalArt4", "remanenteIndemnizacionNudoPropietarioArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Expropiación expresa de terrenos destinados a servicios básicos comunitarios y espacios verdes."
    , funcionesAsociadas := ["expropiaServiciosYEspaciosVerdesArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Inaplicabilidad de la ley respecto a predios con escritura pública inscrita o en trámite de inscripción."
    , funcionesAsociadas := ["excluidoDeLeyPorPropiedadArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Límite de un solo predio por beneficiario, extendido a cónyuges, unidos de hecho e hijos no emancipados."
    , funcionesAsociadas := ["maximoPrediosPorNucleoFamiliarArt7", "cumpleLimiteUnicoPredioArt7"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Cancelación de patrimonios familiares y levantamiento de prohibiciones constituidos por esta ley solo tras satisfacer toda obligación municipal."
    , funcionesAsociadas := ["puedeLevantarPatrimonioYProhibicionDTU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_posesion_tres_o_menos_anios_insuficiente_art2 :
    ∀ (a : Anios) (v p s : Bool),
      a.valor ≤ 3 →
      cumpleRequisitosPosesionarioArt2 v p a s = false := by
  intro a v p s ha
  unfold cumpleRequisitosPosesionarioArt2 aniosMinimosPosesionArt2
  cases v <;> cases p <;> cases s <;> simp
  omega

theorem thm_avaluo_hasta_10000_sin_minimo_10_porciento_art3 :
    ∀ (av : DolaresUSD),
      av.valor ≤ 10000 →
      precioMinimoEdificacionArt3 av = ⟨0⟩ := by
  intro av hav
  unfold precioMinimoEdificacionArt3 umbralAvaluoEdificacionUSDArt3
  have h : ¬(av.valor > 10000) := by omega
  simp [h]

theorem thm_particion_descuento_indemnizacion_art4 :
    ∀ (rec : CentavosUSD),
      (descuentoMunicipalArt4 rec).valor + (remanenteIndemnizacionNudoPropietarioArt4 rec).valor =
        rec.valor := by
  intro rec
  unfold remanenteIndemnizacionNudoPropietarioArt4 descuentoMunicipalArt4 aplicarPuntosBase bpsDescuentoMunicipalArt4
  dsimp only
  have h : rec.valor * 2000 / 10000 ≤ rec.valor :=
    Nat.div_le_of_le_mul (by omega)
  omega

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    procedeExpropiacionHuaquillasArt1 true true = true ∧
    -- Frontera estricta > 3 años posesión Art. 2: 2 / 3 / 4
    cumpleRequisitosPosesionarioArt2 true true ⟨2⟩ true = false ∧
    cumpleRequisitosPosesionarioArt2 true true ⟨3⟩ true = false ∧
    cumpleRequisitosPosesionarioArt2 true true ⟨4⟩ true = true ∧
    -- Frontera estricta > 10.000 USD avalúo Art. 3: 9999 / 10000 / 10001 (10 % = 1000)
    precioMinimoEdificacionArt3 ⟨9999⟩ = ⟨0⟩ ∧
    precioMinimoEdificacionArt3 ⟨10000⟩ = ⟨0⟩ ∧
    precioMinimoEdificacionArt3 ⟨10001⟩ = ⟨1000⟩ ∧
    -- Descuento municipal 20 % Art. 4
    descuentoMunicipalArt4 ⟨10000⟩ = ⟨2000⟩ ∧
    remanenteIndemnizacionNudoPropietarioArt4 ⟨10000⟩ = ⟨8000⟩ ∧
    expropiaServiciosYEspaciosVerdesArt5 true = true ∧
    excluidoDeLeyPorPropiedadArt6 .posesionSinEscritura = false ∧
    excluidoDeLeyPorPropiedadArt6 .escrituraPublicaInscrita = true ∧
    excluidoDeLeyPorPropiedadArt6 .escrituraEnTramiteInscripcion = true ∧
    -- Frontera exacta 1 predio Art. 7: 0 / 1 / 2
    cumpleLimiteUnicoPredioArt7 0 = true ∧
    cumpleLimiteUnicoPredioArt7 1 = true ∧
    cumpleLimiteUnicoPredioArt7 2 = false ∧
    puedeLevantarPatrimonioYProhibicionDTU true false = true ∧
    puedeLevantarPatrimonioYProhibicionDTU true true = false ∧
    puedeLevantarPatrimonioYProhibicionDTU false false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_LegalizacionDeTerrenosAFavorDeLosMoradoresDeLosP
