import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ForestacionYReforestacionDeLaProvinciaDeLoja

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Forestación y Reforestación de la Provincia de Loja**
(R.O. 118, 04 de julio de 2003; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ForestacionYReforestacionDeLaProvinciaDeLoja

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 20030704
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActorForestalLojaArt2 where
  | consejoProvincialLoja
  | predesur
  | organismoPublicoPrivadoForestal
  | entidadAjenaNoInvolucrada
  deriving DecidableEq, Repr, BEq

inductive FuenteFinanciamientoLojaArt5 where
  | recursosPropiosOTransferenciaMAE
  | conveniosNacionalesOInternacionales
  | serviciosAmbientalesBosquesPlantados
  | donaciones
  | inversionPrivada
  | otroMecanismoLegal
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def asignadoEnProvinciaLojaArt2 (actor : ActorForestalLojaArt2) (enProvinciaLoja : Bool) : Bool :=
  enProvinciaLoja &&
  (match actor with
   | .entidadAjenaNoInvolucrada => false
   | _ => true)

def esEnteEjecutorPrincipalArt3 (actor : ActorForestalLojaArt2) : Bool :=
  match actor with
  | .consejoProvincialLoja => true
  | _ => false

def cumpleImplementacionForestalArt4
    (planOrdenamientoTerritorial aprobacionEIA criteriosSustentables
     sujecionPlanNacionalMAE asistenciaTecnica participacionCiudadana seguimiento : Bool) : Bool :=
  planOrdenamientoTerritorial && aprobacionEIA && criteriosSustentables &&
  sujecionPlanNacionalMAE && asistenciaTecnica && participacionCiudadana && seguimiento

def esFuenteFinanciamientoValidaArt5 (_f : FuenteFinanciamientoLojaArt5) (permitidoPorLey : Bool) : Bool :=
  permitidoPorLey

def planManejoIntegralValidoArt6
    (sustentabilidadProduccion mantenimientoCobertura conservacionBiodiversidad
     desarrolloComunidades corresponsabilidadComunitaria reduccionImpactosNegativos : Bool) : Bool :=
  sustentabilidadProduccion && mantenimientoCobertura && conservacionBiodiversidad &&
  desarrolloComunidades && corresponsabilidadComunitaria && reduccionImpactosNegativos

def planAprovechamientoValidoArt7
    (delimitaAreasComercialYConservacion mecanismosProduccionComercializacion
     evaluacionSeguimientoConvenios : Bool) : Bool :=
  delimitaAreasComercialYConservacion && mecanismosProduccionComercializacion &&
  evaluacionSeguimientoConvenios

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: impulsar la actividad forestal sostenible en la provincia de Loja."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Asignación territorial de competencias forestales en Loja al Consejo Provincial, PREDESUR y actores públicos y privados."
    , funcionesAsociadas := ["asignadoEnProvinciaLojaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Designación del H. Consejo Provincial de Loja como ente encargado de la ejecución en coordinación con PREDESUR."
    , funcionesAsociadas := ["esEnteEjecutorPrincipalArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Siete obligaciones de implementación: ordenamiento territorial, EIA, manejo sustentable, Plan Nacional MAE, asistencia técnica, convenios y seguimiento."
    , funcionesAsociadas := ["cumpleImplementacionForestalArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Fuentes lícitas de financiamiento de los programas de forestación y reforestación."
    , funcionesAsociadas := ["esFuenteFinanciamientoValidaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Seis elementos obligatorios de los Planes de Manejo Integral y Programas de Aprovechamiento Forestal."
    , funcionesAsociadas := ["planManejoIntegralValidoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Deberes operativos del Plan de Aprovechamiento Forestal: delimitación, comercialización y seguimiento de convenios."
    , funcionesAsociadas := ["planAprovechamientoValidoArt7"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_solo_consejo_provincial_ejecutor_principal_art3 :
    ∀ (a : ActorForestalLojaArt2),
      a ≠ .consejoProvincialLoja →
      esEnteEjecutorPrincipalArt3 a = false := by
  intro a ha
  cases a with
  | consejoProvincialLoja => exact False.elim (ha rfl)
  | predesur => rfl
  | organismoPublicoPrivadoForestal => rfl
  | entidadAjenaNoInvolucrada => rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    asignadoEnProvinciaLojaArt2 .consejoProvincialLoja true = true ∧
    asignadoEnProvinciaLojaArt2 .entidadAjenaNoInvolucrada true = false ∧
    esEnteEjecutorPrincipalArt3 .consejoProvincialLoja = true ∧
    esEnteEjecutorPrincipalArt3 .predesur = false ∧
    cumpleImplementacionForestalArt4 true true true true true true true = true ∧
    cumpleImplementacionForestalArt4 true true true false true true true = false ∧
    esFuenteFinanciamientoValidaArt5 .serviciosAmbientalesBosquesPlantados true = true ∧
    planManejoIntegralValidoArt6 true true true true true true = true ∧
    planAprovechamientoValidoArt7 true true true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ForestacionYReforestacionDeLaProvinciaDeLoja
