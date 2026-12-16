import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FortalecimientoYSostenibilidadCrediticia

Formalización pura en Lean 4.36.0 (sin Mathlib) de la
**Ley de Fortalecimiento y Sostenibilidad Crediticia**
(R.O. 136, Quinto Suplemento, 01-10-2025; 9/9 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FortalecimientoYSostenibilidadCrediticia

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (9/9 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-fortalecimiento-y-sostenibilidad-crediticia"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 9
  , fechaVigenciaDesde := 20251001
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1"
  , "art-2"
  , "art-3"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AccionFideicomisoBIESSDR1 where
  | liquidarPorIncumplimientoOEquilibrio
  | reactivarConMenorPerdida
  | aporteExcepcionalDirectorio
  | mantenerOperacionNormal
  deriving DecidableEq, Repr, BEq

inductive EstadoPresupuestoElectoralDR2 where
  | aprobadoExpresamenteEnTermino
  | aprobadoPorSilencioPositivoCNE
  | pendienteEnCNE
  | ejecutadoPorConsejoIESS
  | causalDestitucionVocalesIESS
  deriving DecidableEq, Repr, BEq

inductive CargoDirectivoIESSDR2 where
  | directorGeneral
  | subdirectorGeneral
  | directorProvincial
  | directorActuarial
  | directorSeguroSalud
  | directorSeguroSocialCampesino
  | directorRiesgosTrabajo
  | directorSistemaPensiones
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraDR1FactibilidadFideicomiso : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Estudios de factibilidad favorable y casos excepcionales para reactivación o nuevos aportes fiduciarios"
  , motivoAbstencion :=
      "La evaluación financiero-actuarial de si la reactivación genera menor pérdida que la liquidación depende de informes técnicos y estudio de factibilidad."
  , autoridadInterprete :=
      "Directorio del BIESS y Superintendencia de Bancos"
  }

def fronteraDT2ExcepcionTransicionFCPC : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-segunda"
  , conceptoIndeterminado :=
      "Excepciones motivadas por la Superintendencia de Bancos para ampliar el período de transición de 4 meses"
  , motivoAbstencion :=
      "La concesión de prórroga excepcional más allá de los 4 meses requiere motivación técnica específica de la Superintendencia de Bancos."
  , autoridadInterprete :=
      "Superintendencia de Bancos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa
-- ============================================================================

def aplicaOrdenPublicoNacionalArt2 (enTerritorioEcuatoriano : Bool) : Bool :=
  enTerritorioEcuatoriano

def plazoMaximoEquilibrioFideicomisoMesesDR1 : Meses := ⟨24⟩
def plazoReactivacionDirectorioMesesDR1 : Meses := ⟨6⟩
def bpsTopeAporteExcepcionalDR1 : PuntosBase := ⟨10000⟩

def evaluarFideicomisoBIESSDR1
    (cumplioObjetoYEquilibrio informesTecnicosLiquidacion : Bool)
    (mesesSinEquilibrio mesesDesdeEstudio : Meses)
    (estudioFactibilidadMenorPerdida aprobadoDirectorio : Bool)
    (esCasoExcepcional : Bool) (bpsAporteSobrePatrimonio : PuntosBase) : AccionFideicomisoBIESSDR1 :=
  if esCasoExcepcional && estudioFactibilidadMenorPerdida && aprobadoDirectorio &&
     bpsAporteSobrePatrimonio.valor ≤ bpsTopeAporteExcepcionalDR1.valor then
    .aporteExcepcionalDirectorio
  else if estudioFactibilidadMenorPerdida && aprobadoDirectorio &&
          mesesDesdeEstudio.valor ≤ plazoReactivacionDirectorioMesesDR1.valor then
    .reactivarConMenorPerdida
  else if !cumplioObjetoYEquilibrio && informesTecnicosLiquidacion &&
          mesesSinEquilibrio.valor ≤ plazoMaximoEquilibrioFideicomisoMesesDR1.valor then
    .liquidarPorIncumplimientoOEquilibrio
  else
    .mantenerOperacionNormal

def autorizaReportoYVentaCarteraDR1 (analisisRiesgoYPlanLiquidez : Bool)
    (esSuperBancosControlPrivativo : Bool) : Bool :=
  analisisRiesgoYPlanLiquidez && esSuperBancosControlPrivativo

def terminoAprobacionCNEDiasDR2 : Dias := ⟨15⟩
def terminoEjecucionConsejoIESSDiasDR2 : Dias := ⟨5⟩
def experienciaMinimaDirectorProvincialAniosDR2 : Anios := ⟨5⟩

def evaluarPresupuestoElectoralDR2
    (diasEnCNE : Dias) (pronunciamientoCNE : Bool)
    (diasEnConsejoIESS : Dias) (ejecutadoPorConsejo : Bool)
    (usaOtrosFondosDistintosAdminGeneral : Bool) : EstadoPresupuestoElectoralDR2 :=
  if usaOtrosFondosDistintosAdminGeneral then .causalDestitucionVocalesIESS
  else if !pronunciamientoCNE then
    if diasEnCNE.valor > terminoAprobacionCNEDiasDR2.valor then
      if ejecutadoPorConsejo && diasEnConsejoIESS.valor ≤ terminoEjecucionConsejoIESSDiasDR2.valor then
        .ejecutadoPorConsejoIESS
      else if diasEnConsejoIESS.valor > terminoEjecucionConsejoIESSDiasDR2.valor then
        .causalDestitucionVocalesIESS
      else
        .aprobadoPorSilencioPositivoCNE
    else
      .pendienteEnCNE
  else if ejecutadoPorConsejo && diasEnConsejoIESS.valor ≤ terminoEjecucionConsejoIESSDiasDR2.valor then
    .ejecutadoPorConsejoIESS
  else if diasEnConsejoIESS.valor > terminoEjecucionConsejoIESSDiasDR2.valor then
    .causalDestitucionVocalesIESS
  else
    .aprobadoExpresamenteEnTermino

def cumpleRequisitosDirectorProvincialDR2
    (goceDerechosPoliticos tituloProfesional : Bool)
    (aniosExperiencia : Anios) (ejerceOtroCargoNoDocente : Bool) : Bool :=
  goceDerechosPoliticos &&
  tituloProfesional &&
  decide (aniosExperiencia.valor ≥ experienciaMinimaDirectorProvincialAniosDR2.valor) &&
  !ejerceOtroCargoNoDocente

def esLibreNombramientoYRemocionDR2 (_c : CargoDirectivoIESSDR2) (terminaPorFinPeriodoPresidencial : Bool) : Bool :=
  !terminaPorFinPeriodoPresidencial

def aplicaADirectoresEnFuncionesDT1 (enFuncionesAlEntrarVigencia : Bool) : Bool :=
  enFuncionesAlEntrarVigencia

def plazoNormativaJPRFDT2 : Dias := ⟨30⟩
def plazoTransicionFCPCMesesDT2 : Meses := ⟨4⟩

def cumplePlazosTransicionFCPCDT2
    (diasEmisionNormaJPRF : Dias) (mesesTransicion : Meses) (excepcionMotivadaSuperBancos : Bool) : Bool :=
  decide (diasEmisionNormaJPRF.valor ≤ plazoNormativaJPRFDT2.valor) &&
  (excepcionMotivadaSuperBancos || decide (mesesTransicion.valor ≤ plazoTransicionFCPCMesesDT2.valor))

def derogaNormasContrariasDDU (esMismaOMenorJerarquia : Bool) : Bool :=
  esMismaOMenorJerarquia

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 9/9
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: reformas urgentes al BIESS, retorno de FCPC, fideicomisos y gobernanza del IESS."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito de orden público en todo el territorio nacional."
    , funcionesAsociadas := ["aplicaOrdenPublicoNacionalArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidades declarativas de protección de afiliados, transparencia y sostenibilidad previsional."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas a la Ley del BIESS: reporto, venta de cartera, liquidación de fideicomisos en 24 meses, reactivación en 6 meses y aportes hasta 100 %."
    , funcionesAsociadas := ["plazoMaximoEquilibrioFideicomisoMesesDR1", "plazoReactivacionDirectorioMesesDR1", "bpsTopeAporteExcepcionalDR1", "evaluarFideicomisoBIESSDR1", "autorizaReportoYVentaCarteraDR1", "fronteraDR1FactibilidadFideicomiso"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Reformas a la Ley de Seguridad Social: aprobación CNE en 15 días con silencio positivo, ejecución IESS en 5 días bajo destitución y libre remoción de directores."
    , funcionesAsociadas := ["terminoAprobacionCNEDiasDR2", "terminoEjecucionConsejoIESSDiasDR2", "experienciaMinimaDirectorProvincialAniosDR2", "evaluarPresupuestoElectoralDR2", "cumpleRequisitosDirectorProvincialDR2", "esLibreNombramientoYRemocionDR2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Aplicación inmediata de las reformas de la Ley de Seguridad Social a todos los directores en funciones."
    , funcionesAsociadas := ["aplicaADirectoresEnFuncionesDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Transición de FCPC: normativa JPRF en 30 días y transición en 4 meses salvo excepción motivada de Superintendencia de Bancos."
    , funcionesAsociadas := ["plazoNormativaJPRFDT2", "plazoTransicionFCPCMesesDT2", "cumplePlazosTransicionFCPCDT2", "fronteraDT2ExcepcionTransicionFCPC"] }
  , { unidadId := "disposicion-derogatoria-unica"
    , categoria := .regla_determinista
    , resumen := "Derogatoria de toda norma de igual o menor jerarquía que se contraponga."
    , funcionesAsociadas := ["derogaNormasContrariasDDU"] }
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

theorem thm_uso_otros_fondos_siempre_destitucion_dr2 :
    ∀ (dc di : Dias) (p ej : Bool),
      evaluarPresupuestoElectoralDR2 dc p di ej true = .causalDestitucionVocalesIESS := by
  intro dc di p ej
  rfl

theorem thm_director_provincial_incompatibilidad_no_docente_dr2 :
    ∀ (g t : Bool) (exp : Anios),
      cumpleRequisitosDirectorProvincialDR2 g t exp true = false := by
  intro g t exp
  unfold cumpleRequisitosDirectorProvincialDR2
  simp

theorem thm_normativa_jprf_fuera_30_dias_incumple_dt2 :
    ∀ (dj : Dias) (mt : Meses) (exc : Bool),
      dj.valor > 30 →
      cumplePlazosTransicionFCPCDT2 dj mt exc = false := by
  intro dj mt exc h
  unfold cumplePlazosTransicionFCPCDT2 plazoNormativaJPRFDT2
  have h1 : decide (dj.valor ≤ 30) = false := by
    simp [decide_eq_false_iff_not]
    omega
  simp [h1]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    aplicaOrdenPublicoNacionalArt2 true = true ∧
    autorizaReportoYVentaCarteraDR1 true true = true ∧
    -- Fronteras DR1: 23/24/25 meses equilibrio, 5/6/7 meses reactivación, 9999/10000/10001 bps aporte
    evaluarFideicomisoBIESSDR1 false true ⟨23⟩ ⟨10⟩ false false false ⟨0⟩ = .liquidarPorIncumplimientoOEquilibrio ∧
    evaluarFideicomisoBIESSDR1 false true ⟨24⟩ ⟨10⟩ false false false ⟨0⟩ = .liquidarPorIncumplimientoOEquilibrio ∧
    evaluarFideicomisoBIESSDR1 false true ⟨25⟩ ⟨10⟩ false false false ⟨0⟩ = .mantenerOperacionNormal ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨5⟩ true true false ⟨0⟩ = .reactivarConMenorPerdida ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨6⟩ true true false ⟨0⟩ = .reactivarConMenorPerdida ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨7⟩ true true false ⟨0⟩ = .liquidarPorIncumplimientoOEquilibrio ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨6⟩ true true true ⟨9999⟩ = .aporteExcepcionalDirectorio ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨6⟩ true true true ⟨10000⟩ = .aporteExcepcionalDirectorio ∧
    evaluarFideicomisoBIESSDR1 false true ⟨20⟩ ⟨6⟩ true true true ⟨10001⟩ = .reactivarConMenorPerdida ∧
    -- Fronteras DR2: CNE 14/15/16 días, IESS 4/5/6 días, experiencia 4/5/6 años
    evaluarPresupuestoElectoralDR2 ⟨14⟩ false ⟨0⟩ false false = .pendienteEnCNE ∧
    evaluarPresupuestoElectoralDR2 ⟨15⟩ false ⟨0⟩ false false = .pendienteEnCNE ∧
    evaluarPresupuestoElectoralDR2 ⟨16⟩ false ⟨0⟩ false false = .aprobadoPorSilencioPositivoCNE ∧
    evaluarPresupuestoElectoralDR2 ⟨15⟩ true ⟨4⟩ true false = .ejecutadoPorConsejoIESS ∧
    evaluarPresupuestoElectoralDR2 ⟨15⟩ true ⟨5⟩ true false = .ejecutadoPorConsejoIESS ∧
    evaluarPresupuestoElectoralDR2 ⟨15⟩ true ⟨6⟩ true false = .causalDestitucionVocalesIESS ∧
    cumpleRequisitosDirectorProvincialDR2 true true ⟨4⟩ false = false ∧
    cumpleRequisitosDirectorProvincialDR2 true true ⟨5⟩ false = true ∧
    cumpleRequisitosDirectorProvincialDR2 true true ⟨6⟩ false = true ∧
    esLibreNombramientoYRemocionDR2 .directorActuarial false = true ∧
    aplicaADirectoresEnFuncionesDT1 true = true ∧
    -- Fronteras DT2: 29/30/31 días JPRF y 3/4/5 meses transición
    cumplePlazosTransicionFCPCDT2 ⟨29⟩ ⟨4⟩ false = true ∧
    cumplePlazosTransicionFCPCDT2 ⟨30⟩ ⟨4⟩ false = true ∧
    cumplePlazosTransicionFCPCDT2 ⟨31⟩ ⟨4⟩ false = false ∧
    cumplePlazosTransicionFCPCDT2 ⟨30⟩ ⟨3⟩ false = true ∧
    cumplePlazosTransicionFCPCDT2 ⟨30⟩ ⟨5⟩ false = false ∧
    cumplePlazosTransicionFCPCDT2 ⟨30⟩ ⟨5⟩ true = true ∧
    derogaNormasContrariasDDU true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FortalecimientoYSostenibilidadCrediticia
