import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ProteccionYConservacionDelCaminoDelInca

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Protección y Conservación del Camino del Inca**
(Codificación, R.O. 153, 25-11-2005; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ProteccionYConservacionDelCaminoDelInca

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-proteccion-y-conservacion-del-camino-del-inca"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 20051125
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
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico y fronteras explícitas
-- ============================================================================

inductive BienCaminoDelInca where
  | tramoCaminoDelInca
  | vestigioArqueologicoCircundante
  | bienAjenoSinVinculacion
  deriving DecidableEq, Repr, BEq

inductive EntidadAsociadaArt4 where
  | consejoProvincial
  | municipio
  | juntaParroquial
  deriving DecidableEq, Repr, BEq

def fronteraArt6CondicionesBlandas : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Condiciones blandas de las líneas de crédito para pequeñas y medianas empresas de servicios al visitante"
  , motivoAbstencion :=
      "Las tasas de interés, plazos y garantías específicos de las líneas de crédito blandas quedan sujetos a la parametrización financiera de la banca de desarrollo."
  , autoridadInterprete :=
      "Banca nacional de desarrollo pública y privada y autoridad reguladora financiera"
  }

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Zonas especiales de protección, conservación y recuperación
def esZonaEspecialProteccionArt1 (b : BienCaminoDelInca) : Bool :=
  match b with
  | .tramoCaminoDelInca => true
  | .vestigioArqueologicoCircundante => true
  | .bienAjenoSinVinculacion => false

-- Art. 3: Coordinación con INPC para estudios/inventarios/proyectos; ejecución de obras por municipios y consejos provinciales
def proyectoCoordinadoValidoArt3 (coordinaMinisterioTurismoYGADs : Bool) (coordinaConINPC : Bool) : Bool :=
  coordinaMinisterioTurismoYGADs && coordinaConINPC

def puedeEjecutarObraProyectoArt3 (esMunicipioOConsejoProvincial : Bool) (previstoEnProyecto : Bool) : Bool :=
  esMunicipioOConsejoProvincial && previstoEnProyecto

-- Art. 4: Ordenanzas municipales de uso de suelo con visto bueno previo del INPC y prohibición de uso incompatible
def ordenanzaUsoSueloValidaArt4 (tieneVistoBuenoPrevioINPC prohibeUsoIncompatible : Bool) : Bool :=
  tieneVistoBuenoPrevioINPC && prohibeUsoIncompatible

def asociacionSeccionalPermitidaArt4 (_a _b : EntidadAsociadaArt4) (objetoObrasPatrimonio : Bool) : Bool :=
  objetoObrasPatrimonio

-- Art. 5: Inclusión en inventario de atractivos turísticos nacionales y promoción por Ministerio de Turismo
def incluidoEnInventarioTuristicoArt5 (incluyeVestigiosCaminoDelInca promocionaTurismo : Bool) : Bool :=
  incluyeVestigiosCaminoDelInca && promocionaTurismo

-- Art. 6: Líneas de crédito para PYMES de servicios al visitante en lugares aledaños a bienes recuperados
def elegibleCreditoBlandoArt6 (esPymesServiciosVisitante enLugarAledanioBienRecuperado : Bool) : Bool :=
  esPymesServiciosVisitante && enLugarAledanioBienRecuperado

-- Art. 7: Canalización de recursos para estudios conformes a Ley/Reglamento y vigencia desde R.O. (2005-11-25)
def fechaVigenciaLeyArt7 : FechaCalendario := ⟨2005, 11, 25⟩

def canalizacionRecursosProcedenteArt7 (estudiosCumplenLeyYReglamento : Bool) : Bool :=
  estudiosCumplenLeyYReglamento

def leyVigenteEnFechaArt7 (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyArt7 fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Declaración de los tramos del Camino del Inca y vestigios arqueológicos circundantes como zonas especiales de protección, conservación y recuperación."
    , funcionesAsociadas := ["esZonaEspecialProteccionArt1"] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Finalidades declarativas y programáticas de conservación, desarrollo educativo/turístico y participación ciudadana."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Coordinación obligatoria del Ministerio de Turismo y GADs con el INPC para estudios, inventarios y proyectos; ejecución de obras por municipios y consejos provinciales."
    , funcionesAsociadas := ["proyectoCoordinadoValidoArt3", "puedeEjecutarObraProyectoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Ordenanzas municipales de uso de suelo que prohíben usos incompatibles previo visto bueno del INPC; facultad de asociación entre consejos, municipios y juntas."
    , funcionesAsociadas := ["ordenanzaUsoSueloValidaArt4", "asociacionSeccionalPermitidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Deber del Ministerio de Turismo de incluir los vestigios del Camino del Inca en el inventario de atractivos turísticos nacionales y promocionarlos."
    , funcionesAsociadas := ["incluidoEnInventarioTuristicoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Líneas de crédito en condiciones blandas en la banca de desarrollo para PYMES de servicios al visitante en lugares aledaños a bienes recuperados."
    , funcionesAsociadas := ["elegibleCreditoBlandoArt6", "fronteraArt6CondicionesBlandas"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Canalización de recursos propios e internacionales para proyectos reglamentarios y vigencia de la Codificación desde su publicación en R.O. (25-11-2005)."
    , funcionesAsociadas := ["canalizacionRecursosProcedenteArt7", "fechaVigenciaLeyArt7", "leyVigenteEnFechaArt7"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_ordenanza_sin_visto_bueno_inpc_invalida_art4 :
    ∀ (prohibe : Bool),
      ordenanzaUsoSueloValidaArt4 false prohibe = false := by
  intro prohibe
  rfl

theorem thm_proyecto_sin_inpc_invalido_art3 :
    ∀ (coordMin : Bool),
      proyectoCoordinadoValidoArt3 coordMin false = false := by
  intro coordMin
  cases coordMin <;> rfl

theorem thm_pymes_no_aledania_no_elegible_art6 :
    ∀ (esPyme : Bool),
      elegibleCreditoBlandoArt6 esPyme false = false := by
  intro esPyme
  cases esPyme <;> rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esZonaEspecialProteccionArt1 .tramoCaminoDelInca = true ∧
    esZonaEspecialProteccionArt1 .vestigioArqueologicoCircundante = true ∧
    esZonaEspecialProteccionArt1 .bienAjenoSinVinculacion = false ∧
    proyectoCoordinadoValidoArt3 true true = true ∧
    puedeEjecutarObraProyectoArt3 true true = true ∧
    ordenanzaUsoSueloValidaArt4 true true = true ∧
    ordenanzaUsoSueloValidaArt4 false true = false ∧
    asociacionSeccionalPermitidaArt4 .municipio .juntaParroquial true = true ∧
    incluidoEnInventarioTuristicoArt5 true true = true ∧
    elegibleCreditoBlandoArt6 true true = true ∧
    canalizacionRecursosProcedenteArt7 true = true ∧
    leyVigenteEnFechaArt7 ⟨2005, 11, 24⟩ = false ∧
    leyVigenteEnFechaArt7 ⟨2005, 11, 25⟩ = true ∧
    leyVigenteEnFechaArt7 ⟨2005, 11, 26⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ProteccionYConservacionDelCaminoDelInca
