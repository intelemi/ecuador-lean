import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadEstatalAmazonica

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Creación de la Universidad Estatal Amazónica**
(R.O. 686, 18 de octubre de 2002; 6/6 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadEstatalAmazonica

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (6/6 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-creacion-de-la-universidad-estatal-amazonica"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 6
  , fechaVigenciaDesde := 20021018
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "art-4"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CiudadDomicilioUEA where
  | puyoPastaza
  | otraCiudad
  deriving DecidableEq, Repr, BEq

inductive FuentePatrimonioUEAArt4 where
  | rentasLeyEducacionSuperior
  | recursosActividadesPropias
  | conveniosNacionalesEInternacionales
  | asignacionesPGE
  | legadosHerenciasDonaciones
  | aporteGratuitoLegitimo
  | contratosServiciosAcademicosYProyectos
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1: Persona jurídica autónoma de derecho público regida por Constitución y Ley de Educación Superior
def esPersonaJuridicaAutonomaPublicaArt1 (sujetaAConstYLOES : Bool) : Bool :=
  sujetaAConstYLOES

-- Art. 2: Domicilio en Puyo (Pastaza); unidades iniciales autorizadas por CONESUP; extensiones pre/posgrado
def domicilioYUnidadesValidasArt2 (dom : CiudadDomicilioUEA) (autorizadaPorCONESUP : Bool) : Bool :=
  match dom with
  | .puyoPastaza => autorizadaPorCONESUP
  | .otraCiudad => false

-- Art. 4: Patrimonio de la Universidad Estatal Amazónica (7 fuentes legales)
def integraPatrimonioUEAArt4 (f : FuentePatrimonioUEAArt4) (deOrigenLicito : Bool) : Bool :=
  match f with
  | .aporteGratuitoLegitimo => deOrigenLicito
  | _ => true

-- Disposición Transitoria Única: Comisión Especial de 3 miembros con plazo de 90 días para organizar UEA y elaborar Estatuto
def totalMiembrosComisionEspecialDTU : Nat := 3
def plazoOrganizacionEstatutoDiasDTU : Dias := ⟨90⟩

def comisionEspecialValidaDTU (nMiembros : Nat) (diasElaboracion : Dias) (aprobadoPorCONESUP : Bool) : Bool :=
  decide (nMiembros == totalMiembrosComisionEspecialDTU) &&
  decide (diasElaboracion.valor ≤ plazoOrganizacionEstatutoDiasDTU.valor) &&
  aprobadoPorCONESUP

-- Disposición Final Única: vigencia desde publicación en R.O. (2002-10-18)
def fechaVigenciaLeyDFU : FechaCalendario := ⟨2002, 10, 18⟩

def leyVigenteEnFechaDFU (fechaConsulta : FechaCalendario) : Bool :=
  fechaLe fechaVigenciaLeyDFU fechaConsulta

-- ============================================================================
-- 4. Clasificación exhaustiva 6/6
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Creación de la Universidad Estatal Amazónica como persona jurídica autónoma de derecho público regida por la Constitución y la Ley de Educación Superior."
    , funcionesAsociadas := ["esPersonaJuridicaAutonomaPublicaArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Fijación de domicilio en Puyo (Pastaza), funcionamiento inicial con unidades autorizadas por CONESUP y facultad de crear extensiones de pregrado y posgrado."
    , funcionesAsociadas := ["domicilioYUnidadesValidasArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Cláusula misional y programática sobre investigación científica, tecnológica y recolección de información ambiental, humana y ancestral."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Determinación de las siete fuentes integrantes del patrimonio de la Universidad Estatal Amazónica."
    , funcionesAsociadas := ["integraPatrimonioUEAArt4"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Comisión Especial de 3 miembros con plazo de 90 días para organizar la Universidad y elaborar el Estatuto Universitario sujeto a aprobación del CONESUP."
    , funcionesAsociadas := ["totalMiembrosComisionEspecialDTU", "plazoOrganizacionEstatutoDiasDTU", "comisionEspecialValidaDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de su publicación en el Registro Oficial (18 de octubre de 2002)."
    , funcionesAsociadas := ["fechaVigenciaLeyDFU", "leyVigenteEnFechaDFU"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_domicilio_fuera_puyo_invalido_art2 :
    ∀ (aut : Bool),
      domicilioYUnidadesValidasArt2 .otraCiudad aut = false := by
  intro aut
  rfl

theorem thm_comision_fuera_de_90_dias_invalida_dtu :
    ∀ (n : Nat) (d : Dias) (aprob : Bool),
      d.valor > 90 →
      comisionEspecialValidaDTU n d aprob = false := by
  intro n d aprob hd
  unfold comisionEspecialValidaDTU plazoOrganizacionEstatutoDiasDTU
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esPersonaJuridicaAutonomaPublicaArt1 true = true ∧
    domicilioYUnidadesValidasArt2 .puyoPastaza true = true ∧
    domicilioYUnidadesValidasArt2 .otraCiudad true = false ∧
    integraPatrimonioUEAArt4 .asignacionesPGE true = true ∧
    integraPatrimonioUEAArt4 .aporteGratuitoLegitimo false = false ∧
    -- DTU (2/3/4 miembros; 89/90/91 días)
    comisionEspecialValidaDTU 2 ⟨90⟩ true = false ∧
    comisionEspecialValidaDTU 3 ⟨90⟩ true = true ∧
    comisionEspecialValidaDTU 4 ⟨90⟩ true = false ∧
    comisionEspecialValidaDTU 3 ⟨89⟩ true = true ∧
    comisionEspecialValidaDTU 3 ⟨91⟩ true = false ∧
    -- DFU
    leyVigenteEnFechaDFU ⟨2002, 10, 17⟩ = false ∧
    leyVigenteEnFechaDFU ⟨2002, 10, 18⟩ = true ∧
    leyVigenteEnFechaDFU ⟨2002, 10, 19⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_CreacionUniversidadEstatalAmazonica
