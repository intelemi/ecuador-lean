import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionComiteDeDesarrolloIntegralDeLaProvincia

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación del Comité de Desarrollo Integral de la Provincia de Bolívar**
(R.O. 41, 10-04-1997; 7/7 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionComiteDeDesarrolloIntegralDeLaProvincia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (7/7 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-del-comite-de-desarrollo-integral-de-la-provincia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 7
  , fechaVigenciaDesde := 19970410
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "art-5"
  , "art-6"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AutoridadProvincialBolivar where
  | prefectoProvincial
  | alcaldeMunicipalBolivar
  | otraAutoridadExterna
  deriving DecidableEq, Repr, BEq

inductive CiudadSedeBolivar where
  | guaranda
  | otroCanton
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Naturaleza consultiva y de coordinación entre Consejo Provincial y Concejos Municipales
def esOrganoConsultivoCoordinacionArt1 (coordinaConsejoYConcejos : Bool) : Bool :=
  coordinaConsejoYConcejos

-- Art. 2: Políticas de desarrollo económico y social; sujeción obligatoria a planificación y priorización
def ejecucionObraValidaArt2 (acordePoliticasEconomicoSociales incluidaEnPlanificacionPriorizada : Bool) : Bool :=
  acordePoliticasEconomicoSociales && incluidaEnPlanificacionPriorizada

-- Art. 3: Conformación (Prefecto Provincial y Alcaldes de la provincia) y presidencia del Prefecto
def esMiembroComiteArt3 (a : AutoridadProvincialBolivar) : Bool :=
  match a with
  | .prefectoProvincial => true
  | .alcaldeMunicipalBolivar => true
  | .otraAutoridadExterna => false

def presideComiteArt3 (a : AutoridadProvincialBolivar) : Bool :=
  match a with
  | .prefectoProvincial => true
  | .alcaldeMunicipalBolivar => false
  | .otraAutoridadExterna => false

-- Art. 4: Programación y ejecución conjunta de obras por Gobiernos Seccionales Autónomos de Bolívar
def procedeObraConjuntaArt4 (sonGobiernosSeccionalesBolivar hayAcuerdoConjunto : Bool) : Bool :=
  sonGobiernosSeccionalesBolivar && hayAcuerdoConjunto

-- Art. 5: Expedición del Orgánico-Funcional
def funcionamientoRegularArt5 (dictoOrganicoFuncional : Bool) : Bool :=
  dictoOrganicoFuncional

-- Art. 6: Sede en Guaranda y apoyo administrativo y financiero de gobiernos seccionales
def sedeYApoyoValidosArt6 (sede : CiudadSedeBolivar) (apoyoAdmin apoyoFinanciero : Bool) : Bool :=
  match sede with
  | .guaranda => apoyoAdmin && apoyoFinanciero
  | .otroCanton => false

-- Disposición Final Única: vigencia desde promulgación en R.O. (1997-04-10)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨1997, 4, 10⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 7/7
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación del Comité de Desarrollo Integral de la provincia de Bolívar como organismo consultivo y de coordinación entre Consejo Provincial y Concejos Municipales."
    , funcionesAsociadas := ["esOrganoConsultivoCoordinacionArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fijación de políticas de desarrollo económico y social; obligatoriedad de ceñir las obras a la planificación y priorización del Comité."
    , funcionesAsociadas := ["ejecucionObraValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Conformación del Comité por el Prefecto Provincial (quien lo preside) y los Alcaldes de los Municipios de la provincia."
    , funcionesAsociadas := ["esMiembroComiteArt3", "presideComiteArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Facultad de los Gobiernos Seccionales Autónomos de Bolívar para programar y ejecutar obras conjuntas."
    , funcionesAsociadas := ["procedeObraConjuntaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Atribución del Comité de Desarrollo para dictar su Orgánico-Funcional."
    , funcionesAsociadas := ["funcionamientoRegularArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Fijación de sede en Guaranda y deber de apoyo administrativo y financiero de los gobiernos seccionales."
    , funcionesAsociadas := ["sedeYApoyoValidosArt6"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su promulgación en el Registro Oficial (10 de abril de 1997)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_presidencia_implica_membresia_art3 :
    ∀ (a : AutoridadProvincialBolivar),
      presideComiteArt3 a = true → esMiembroComiteArt3 a = true := by
  intro a h
  cases a with
  | prefectoProvincial => rfl
  | alcaldeMunicipalBolivar => contradiction
  | otraAutoridadExterna => contradiction

theorem thm_obra_sin_planificacion_invalida_art2 :
    ∀ (pol : Bool),
      ejecucionObraValidaArt2 pol false = false := by
  intro pol
  cases pol <;> rfl

theorem thm_sede_fuera_guaranda_invalida_art6 :
    ∀ (admin fin : Bool),
      sedeYApoyoValidosArt6 .otroCanton admin fin = false := by
  intro admin fin
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    esOrganoConsultivoCoordinacionArt1 true = true ∧
    ejecucionObraValidaArt2 true true = true ∧
    ejecucionObraValidaArt2 true false = false ∧
    esMiembroComiteArt3 .prefectoProvincial = true ∧
    esMiembroComiteArt3 .alcaldeMunicipalBolivar = true ∧
    esMiembroComiteArt3 .otraAutoridadExterna = false ∧
    presideComiteArt3 .prefectoProvincial = true ∧
    presideComiteArt3 .alcaldeMunicipalBolivar = false ∧
    procedeObraConjuntaArt4 true true = true ∧
    funcionamientoRegularArt5 true = true ∧
    sedeYApoyoValidosArt6 .guaranda true true = true ∧
    sedeYApoyoValidosArt6 .otroCanton true true = false ∧
    leyVigenteEnFechaDFU ⟨1997, 4, 9⟩ = false ∧
    leyVigenteEnFechaDFU ⟨1997, 4, 10⟩ = true ∧
    leyVigenteEnFechaDFU ⟨1997, 4, 11⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionComiteDeDesarrolloIntegralDeLaProvincia
