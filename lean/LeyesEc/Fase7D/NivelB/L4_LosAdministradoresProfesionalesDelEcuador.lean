import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_LosAdministradoresProfesionalesDelEcuador

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de los Administradores Profesionales del Ecuador**
(R.O. Suplemento 231, 08-01-1998; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 1: ampara títulos terminales de Doctor en Administración Pública, Ingeniero Comercial,
    Ingeniero de Empresas o equivalentes nacionales o extranjeros revalidados.
  - Art. 4: contratación pública de consultoría extranjera requiere concurso de afiliados para
    transferencia de conocimientos y tecnología.
  - Art. 9: seis órganos internos de la FEDAP.
  - Art. 11: derogatoria expresa del Decreto Supremo No. 916 (R.O. 674, 05-11-1974).
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_LosAdministradoresProfesionalesDelEcuador

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-los-administradores-profesionales-del-ecuador"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 19980108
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
  , "art-11"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ActividadAdministrativaArt2 where
  | direccion
  | gestion
  | asesoria
  | auditoria
  | consultoriaEspecializada
  deriving DecidableEq, Repr, BEq

inductive OrganoFedapArt9 where
  | asambleaNacional
  | comiteEjecutivoNacional
  | secretariaEjecutivaPermanente
  | tribunalHonorNacional
  | comisionFiscalizadora
  | colegiosProvinciales
  deriving DecidableEq, Repr, BEq

inductive SectorContratacionArt7 where
  | privado
  | publico
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def tituloAmparadoArt1 (tituloTerminalNacional tituloExtranjeroRevalidado : Bool) : Bool :=
  tituloTerminalNacional || tituloExtranjeroRevalidado

def esActividadProfesionalArt2 (a : ActividadAdministrativaArt2) : Bool :=
  match a with
  | .direccion => true
  | .gestion => true
  | .asesoria => true
  | .auditoria => true
  | .consultoriaEspecializada => true

def cumpleDeberesEticaYLicenciaArt3
    (actuaConEtica constaNumeroRegistro presentaLicenciaActualizada : Bool) : Bool :=
  actuaConEtica && constaNumeroRegistro && presentaLicenciaActualizada

def contratacionExtranjeraValidaArt4
    (institucionPublica cuentaConAfiliadosParaTransferencia : Bool) : Bool :=
  !institucionPublica || cuentaConAfiliadosParaTransferencia

def habilitadoColegiacionArt5 (esExtranjero tituloRevalidado afiliadoColegioProvincial : Bool) : Bool :=
  if esExtranjero then tituloRevalidado && afiliadoColegioProvincial
  else afiliadoColegioProvincial

def procedeAccionEjercicioIlegalArt6 (ejercicioIlegalComprobado : Bool) : Bool :=
  ejercicioIlegalComprobado

def remuneracionValidaSectorArt7 (s : SectorContratacionArt7)
    (libreContratacion constaEnPresupuestoPublico : Bool) : Bool :=
  match s with
  | .privado => libreContratacion
  | .publico => constaEnPresupuestoPublico

def fedapEsMaximoOrganismoArt8 (derechoPrivado rigePorLeyYEstatuto : Bool) : Bool :=
  derechoPrivado && rigePorLeyYEstatuto

def esOrganoInternoFedapArt9 (o : OrganoFedapArt9) : Bool :=
  match o with
  | .asambleaNacional => true
  | .comiteEjecutivoNacional => true
  | .secretariaEjecutivaPermanente => true
  | .tribunalHonorNacional => true
  | .comisionFiscalizadora => true
  | .colegiosProvinciales => true

def puedeImpartirCapacitacionArt10 (esFedap : Bool) : Bool :=
  esFedap

def decretoSupremo916DerogadoArt11 (esNormaDecreto916 : Bool) : Bool :=
  esNormaDecreto916

def reglamentoEnPlazoConstitucionalDTU (expedidoEnPlazoConstitucional : Bool) : Bool :=
  expedidoEnPlazoConstitucional

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo de títulos terminales nacionales y extranjeros revalidados."
    , funcionesAsociadas := ["tituloAmparadoArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición del campo de las Ciencias Administrativas (dirección, gestión, asesoría, auditoría y consultoría)."
    , funcionesAsociadas := ["esActividadProfesionalArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Obligación de ética profesional, constancia de número de registro y licencia profesional actualizada."
    , funcionesAsociadas := ["cumpleDeberesEticaYLicenciaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Concurso obligatorio de administradores afiliados para transferencia tecnológica en contrataciones públicas extranjeras."
    , funcionesAsociadas := ["contratacionExtranjeraValidaArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Afiliación a Colegio Provincial para nacionales y revalidación previa más registro para extranjeros."
    , funcionesAsociadas := ["habilitadoColegiacionArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Facultad del Colegio o FEDAP para demandar sanciones por ejercicio ilegal sin perjuicio penal."
    , funcionesAsociadas := ["procedeAccionEjercicioIlegalArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Libre contratación de honorarios en el sector privado y sujeción presupuestaria en el sector público."
    , funcionesAsociadas := ["remuneracionValidaSectorArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Naturaleza de derecho privado de la FEDAP como máximo organismo gremial."
    , funcionesAsociadas := ["fedapEsMaximoOrganismoArt8"] }
  , { unidadId := "art-9"
    , categoria := .definicion
    , resumen := "Enumeración de los seis órganos internos de la FEDAP."
    , funcionesAsociadas := ["esOrganoInternoFedapArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Potestad de la FEDAP para impartir cursos de capacitación y actividades de investigación."
    , funcionesAsociadas := ["puedeImpartirCapacitacionArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Derogación expresa del Decreto Supremo No. 916 (R.O. 674, 05-11-1974)."
    , funcionesAsociadas := ["decretoSupremo916DerogadoArt11"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Mandato presidencial para dictar el Reglamento General dentro del plazo constitucional."
    , funcionesAsociadas := ["reglamentoEnPlazoConstitucionalDTU"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_extranjero_sin_revalidacion_no_habilitado_art5 :
    ∀ (af : Bool), habilitadoColegiacionArt5 true false af = false := by
  intro af
  rfl

theorem thm_institucion_publica_sin_transferencia_invalida_art4 :
    contratacionExtranjeraValidaArt4 true false = false := by
  rfl

theorem thm_sin_licencia_no_cumple_deber_art3 :
    ∀ (e r : Bool), cumpleDeberesEticaYLicenciaArt3 e r false = false := by
  intro e r
  unfold cumpleDeberesEticaYLicenciaArt3
  simp

-- ============================================================================
-- 6. Pruebas de fronteras exactas
-- ============================================================================

example :
    tituloAmparadoArt1 true false = true ∧
    esActividadProfesionalArt2 .consultoriaEspecializada = true ∧
    cumpleDeberesEticaYLicenciaArt3 true true true = true ∧
    contratacionExtranjeraValidaArt4 true true = true ∧
    contratacionExtranjeraValidaArt4 true false = false ∧
    habilitadoColegiacionArt5 true true true = true ∧
    habilitadoColegiacionArt5 true false true = false ∧
    procedeAccionEjercicioIlegalArt6 true = true ∧
    remuneracionValidaSectorArt7 .privado true false = true ∧
    remuneracionValidaSectorArt7 .publico false true = true ∧
    fedapEsMaximoOrganismoArt8 true true = true ∧
    esOrganoInternoFedapArt9 .tribunalHonorNacional = true ∧
    puedeImpartirCapacitacionArt10 true = true ∧
    decretoSupremo916DerogadoArt11 true = true ∧
    reglamentoEnPlazoConstitucionalDTU true = true ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_LosAdministradoresProfesionalesDelEcuador
