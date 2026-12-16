import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_AprovisionamientoYUtilizacionDeSangreYSusDerivados

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Aprovisionamiento y Utilización de Sangre y sus Derivados**
(R.O. 559, 07-11-1986; 3/3 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 atribuye vigilancia y control a la autoridad sanitaria nacional, organización del sistema
    nacional de bancos y depósitos de sangre en coordinación con Cruz Roja Ecuatoriana bajo condiciones
    técnicas, y reconoce administración adscrita a Cruz Roja Ecuatoriana, MSP, IESS, FF.AA. y
    Junta de Beneficencia de Guayaquil.
  - Art. 2 prohíbe la exportación de sangre y sus derivados, salvo la excepción del Art. 79 de la
    Ley Orgánica de Salud.
  - Disposición Final Única fija la vigencia a partir de su publicación en el Registro Oficial.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_AprovisionamientoYUtilizacionDeSangreYSusDerivados

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (3/3 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 3
  , fechaVigenciaDesde := 19861107
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive EntidadAdministradoraBancoSangreArt1 where
  | cruzRojaEcuatoriana
  | ministerioSaludPublica
  | iess
  | fuerzasArmadas
  | juntaBeneficenciaGuayaquil
  | otraEntidadNoAutorizada
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt1CondicionesTecnicas : FormalisationBoundary :=
  { unidadId := "art-1"
  , conceptoIndeterminado := "Condiciones técnicas para habilitar bancos y depósitos de sangre"
  , motivoAbstencion :=
      "Los requisitos técnico-sanitarios de infraestructura, bioseguridad y conservación dependen de la normativa técnica de la autoridad sanitaria nacional."
  , autoridadInterprete := "Autoridad Sanitaria Nacional en coordinación con la Cruz Roja Ecuatoriana"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def puedeAdministrarBancoSangreArt1 (e : EntidadAdministradoraBancoSangreArt1) : Bool :=
  match e with
  | .cruzRojaEcuatoriana => true
  | .ministerioSaludPublica => true
  | .iess => true
  | .fuerzasArmadas => true
  | .juntaBeneficenciaGuayaquil => true
  | .otraEntidadNoAutorizada => false

def habilitaBancoSangreEnServicioArt1
    (e : EntidadAdministradoraBancoSangreArt1) (coordinaAutoridadSanitariaYCruzRoja condicionesTecnicas : Bool) : Bool :=
  puedeAdministrarBancoSangreArt1 e && coordinaAutoridadSanitariaYCruzRoja && condicionesTecnicas

def permitidaExportacionSangreArt2 (esExcepcionArt79LOS : Bool) : Bool :=
  esExcepcionArt79LOS

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 3/3
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_mixta
    , resumen := "Vigilancia y control de la autoridad sanitaria nacional, coordinación con Cruz Roja Ecuatoriana bajo condiciones técnicas y entidades administradoras autorizadas."
    , funcionesAsociadas := ["puedeAdministrarBancoSangreArt1", "habilitaBancoSangreEnServicioArt1", "fronteraArt1CondicionesTecnicas"] }
  , { unidadId := "art-2"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de exportación de sangre y sus derivados, derrotada únicamente por el Art. 79 de la Ley Orgánica de Salud."
    , funcionesAsociadas := ["permitidaExportacionSangreArt2"] }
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

theorem thm_exportacion_sin_excepcion_art79_prohibida_art2 :
    permitidaExportacionSangreArt2 false = false := by
  rfl

theorem thm_entidad_no_autorizada_no_administra_banco_art1 :
    ∀ (coord cond : Bool),
      habilitaBancoSangreEnServicioArt1 .otraEntidadNoAutorizada coord cond = false := by
  intro coord cond
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas
-- ============================================================================

example :
    puedeAdministrarBancoSangreArt1 .cruzRojaEcuatoriana = true ∧
    puedeAdministrarBancoSangreArt1 .ministerioSaludPublica = true ∧
    puedeAdministrarBancoSangreArt1 .iess = true ∧
    puedeAdministrarBancoSangreArt1 .fuerzasArmadas = true ∧
    puedeAdministrarBancoSangreArt1 .juntaBeneficenciaGuayaquil = true ∧
    puedeAdministrarBancoSangreArt1 .otraEntidadNoAutorizada = false ∧
    habilitaBancoSangreEnServicioArt1 .ministerioSaludPublica true true = true ∧
    habilitaBancoSangreEnServicioArt1 .ministerioSaludPublica true false = false ∧
    permitidaExportacionSangreArt2 true = true ∧
    permitidaExportacionSangreArt2 false = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_AprovisionamientoYUtilizacionDeSangreYSusDerivados
