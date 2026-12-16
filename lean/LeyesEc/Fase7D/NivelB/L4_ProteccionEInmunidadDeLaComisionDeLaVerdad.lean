import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ProteccionEInmunidadDeLaComisionDeLaVerdad

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Protección e Inmunidad de la Comisión de la Verdad**
(R.O. Suplemento 128, 11-02-2010; 8/8 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ProteccionEInmunidadDeLaComisionDeLaVerdad

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (8/8 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-proteccion-e-inmunidad-de-la-comision-de-la-verdad"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 8
  , fechaVigenciaDesde := 20100211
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

inductive RolComisionVerdadArt2 where
  | comisionado
  | miembroComiteSoporte
  | secretarioEjecutivo
  | consultorInvestigacion
  | personalInvestigacionEInformacion
  | personaAjenaSinInvolucramiento
  deriving DecidableEq, Repr, BEq

inductive EstadoProteccionArt5 where
  | otorgadaInmediataYVigente
  | cesadaConPronunciamientoFavorableComision
  | cesacionIlegalSinPronunciamiento
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt4RiesgoSeguridad : FormalisationBoundary :=
  { unidadId := "art-4"
  , conceptoIndeterminado :=
      "Consideración de que la seguridad de miembros o colaboradores pueda estar en riesgo"
  , motivoAbstencion :=
      "La valoración del riesgo concreto sobre la seguridad personal corresponde a la apreciación discrecional de la Comisión de la Verdad."
  , autoridadInterprete :=
      "Comisión de la Verdad y Fiscalía General del Estado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def gozaInmunidadCivilYPenalArt1
    (esMiembroComision enEjercicioFuncionesInvestigacion porInformeODocumentosPublicos : Bool) : Bool :=
  esMiembroComision && enEjercicioFuncionesInvestigacion && porInformeODocumentosPublicos

def esMiembroProtegidoComisionArt2 (rol : RolComisionVerdadArt2) : Bool :=
  match rol with
  | .personaAjenaSinInvolucramiento => false
  | _ => true

def debeMantenerReservaArt3 (puestoAConsideracionJudicial : Bool) : Bool :=
  !puestoAConsideracionJudicial

def puedeRequerirProteccionFiscaliaArt4
    (esMiembroOColaborador seguridadEnRiesgo : Bool) : Bool :=
  esMiembroOColaborador && seguridadEnRiesgo

def evaluarMedidaProteccionFiscaliaArt5
    (requerimientoComision factoresMotivantesVigentes pronunciamientoFavorableCesacion : Bool) :
    EstadoProteccionArt5 :=
  if !requerimientoComision then .cesadaConPronunciamientoFavorableComision
  else if factoresMotivantesVigentes then .otorgadaInmediataYVigente
  else if pronunciamientoFavorableCesacion then .cesadaConPronunciamientoFavorableComision
  else .cesacionIlegalSinPronunciamiento

def obligadoAConfidencialidadArt6 (institucionInvolucradaEnProteccion : Bool) : Bool :=
  institucionInvolucradaEnProteccion

def coordinaCasoJaimeHurtadoArt7 (esComisionVerdadOComisionEspecial : Bool) : Bool :=
  esComisionVerdadOComisionEspecial

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 8/8
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Inmunidad civil y penal exclusiva de los miembros de la Comisión de la Verdad por informe final y documentos públicos de investigación."
    , funcionesAsociadas := ["gozaInmunidadCivilYPenalArt1"] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Definición de miembros protegidos: comisionados, Comité de Soporte, Secretario Ejecutivo, consultores y personal investigativo."
    , funcionesAsociadas := ["esMiembroProtegidoComisionArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Facultad de reserva absoluta de información, testigos y colaboradores hasta su puesta a disposición judicial."
    , funcionesAsociadas := ["debeMantenerReservaArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_mixta
    , resumen := "Requerimiento a la Fiscalía General del Estado para ingreso al programa de víctimas y testigos ante riesgo de seguridad."
    , funcionesAsociadas := ["puedeRequerirProteccionFiscaliaArt4", "fronteraArt4RiesgoSeguridad"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Atención inmediata y favorable obligatoria de Fiscalía y cesación condicionada a pronunciamiento favorable de la Comisión."
    , funcionesAsociadas := ["evaluarMedidaProteccionFiscaliaArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Confidencialidad y reserva estricta del procedimiento de protección para todas las instituciones intervinientes."
    , funcionesAsociadas := ["obligadoAConfidencialidadArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Coordinación entre la Comisión de la Verdad y la Comisión Especial del caso Jaime Hurtado González."
    , funcionesAsociadas := ["coordinaCasoJaimeHurtadoArt7"] }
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

theorem thm_todos_roles_investigativos_protegidos_art2 :
    ∀ (r : RolComisionVerdadArt2),
      r ≠ .personaAjenaSinInvolucramiento →
      esMiembroProtegidoComisionArt2 r = true := by
  intro r hr
  cases r with
  | comisionado => rfl
  | miembroComiteSoporte => rfl
  | secretarioEjecutivo => rfl
  | consultorInvestigacion => rfl
  | personalInvestigacionEInformacion => rfl
  | personaAjenaSinInvolucramiento => exact False.elim (hr rfl)

theorem thm_proteccion_no_cesa_sin_pronunciamiento_comision_art5 :
    evaluarMedidaProteccionFiscaliaArt5 true false false = .cesacionIlegalSinPronunciamiento := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas
-- ============================================================================

example :
    gozaInmunidadCivilYPenalArt1 true true true = true ∧
    gozaInmunidadCivilYPenalArt1 true false true = false ∧
    esMiembroProtegidoComisionArt2 .consultorInvestigacion = true ∧
    esMiembroProtegidoComisionArt2 .personaAjenaSinInvolucramiento = false ∧
    debeMantenerReservaArt3 false = true ∧
    debeMantenerReservaArt3 true = false ∧
    puedeRequerirProteccionFiscaliaArt4 true true = true ∧
    evaluarMedidaProteccionFiscaliaArt5 true true false = .otorgadaInmediataYVigente ∧
    evaluarMedidaProteccionFiscaliaArt5 true false true = .cesadaConPronunciamientoFavorableComision ∧
    evaluarMedidaProteccionFiscaliaArt5 true false false = .cesacionIlegalSinPronunciamiento ∧
    obligadoAConfidencialidadArt6 true = true ∧
    coordinaCasoJaimeHurtadoArt7 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ProteccionEInmunidadDeLaComisionDeLaVerdad
