import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDelTransporteAcuaticoYAct

Formalización pura en Lean 4.36.0 (sin Mathlib, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Fortalecimiento y Desarrollo del Transporte Acuático y Actividades Conexas**
(R.O. No. 204, 05-11-2003; reforma Ley 2005-20, R.O. 148, 18-11-2005; 13/13 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 6: tarifa `0%` IVA para buques/naves `< 10` años de construcción (importación, construcción
    nacional y transferencia), construcción/mantenimiento/reparación y fletamento a casco desnudo;
    la importación de equipos/aparejos/motores/repuestos no toma en cuenta los años de construcción,
    con excepción de embarcaciones recreativas privadas y plataformas flotantes.
  - Art. 7: exoneración arancelaria salvo embarcaciones recreativas de uso privado y plataformas
    flotantes; Decreto Ejecutivo en plazo no mayor a `60` días.
  - Art. 9: arrendamiento a casco desnudo requiere bandera ecuatoriana y al menos `70%` (`7000` bps)
    de tripulación ecuatoriana.
  - Art. 12: plazo de `90` días para expedición del Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDelTransporteAcuaticoYAct

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (13/13 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 13
  , fechaVigenciaDesde := 20031105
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
  , "art-12"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive TipoEmbarcacionArt2 where
  | buqueONaveComercial
  | embarcacionDeporteRecreoPrivada
  | plataformaFlotante
  deriving DecidableEq, Repr, BEq

inductive OperacionIvaCeroArt6 where
  | importacionOTransferenciaNave
  | importacionEquiposYRepuestos
  | construccionMantenimientoReparacion
  | fletamentoCascoDesnudo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt10CompetitividadAstilleros : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Tarifas y tiempo de construcción competitivos con otros astilleros de la región"
  , motivoAbstencion :=
      "La comparación de competitividad de tarifas y tiempos frente a astilleros regionales exige evaluación económica comparada de mercado."
  , autoridadInterprete :=
      "Armadores, empresas navieras y Consejo Nacional de la Marina Mercante y Puertos"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

def esNaveComercialArt2 (t : TipoEmbarcacionArt2) (propulsionPropia transporteComercial : Bool) : Bool :=
  match t with
  | .buqueONaveComercial => propulsionPropia && transporteComercial
  | .embarcacionDeporteRecreoPrivada => false
  | .plataformaFlotante => false

def autorizadoCNMMPArt4 (verificacionEnSitioAprobada : Bool) : Bool :=
  verificacionEnSitioAprobada

def cumpleRequisitosReglamentoArt5 (requisitosReglamentoSatisfechos : Bool) : Bool :=
  requisitosReglamentoSatisfechos

def edadMaximaBuqueIvaCeroAniosArt6 : Anios := ⟨10⟩

def aplicaTarifaCeroIvaArt6 (op : OperacionIvaCeroArt6) (emb : TipoEmbarcacionArt2)
    (antiguedadNave : Anios) (sujetoCalificado : Bool) : Bool :=
  match emb with
  | .embarcacionDeporteRecreoPrivada => false
  | .plataformaFlotante => false
  | .buqueONaveComercial =>
    match op with
    | .importacionOTransferenciaNave =>
      decide (antiguedadNave.valor < edadMaximaBuqueIvaCeroAniosArt6.valor)
    | .importacionEquiposYRepuestos => sujetoCalificado
    | .construccionMantenimientoReparacion => true
    | .fletamentoCascoDesnudo => true

def plazoDecretoArancelDiasArt7 : Dias := ⟨60⟩

def exoneradoArancelesArt7 (emb : TipoEmbarcacionArt2) (sujetoCalificado usoExclusivoEmbarcaciones : Bool) : Bool :=
  emb == .buqueONaveComercial && sujetoCalificado && usoExclusivoEmbarcaciones

def decretoArancelEnPlazoArt7 (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoDecretoArancelDiasArt7.valor)

def derechoCombustibleInternacionalArt8 (sujetoCalificado operacionComercial : Bool) : Bool :=
  sujetoCalificado && operacionComercial

def porcentajeMinTripulacionNacionalBpsArt9 : PuntosBase := ⟨7000⟩

def fletamentoCascoDesnudoHabilitadoArt9 (banderaEcuatoriana : Bool)
    (tripulacionEcuatorianaBps : PuntosBase) : Bool :=
  banderaEcuatoriana && decide (tripulacionEcuatorianaBps.valor ≥ porcentajeMinTripulacionNacionalBpsArt9.valor)

def debeUsarAstilleroNacionalArt10 (capacidadTecnica tarifasYTiempoCompetitivos : Bool) : Bool :=
  capacidadTecnica && tarifasYTiempoCompetitivos

def sancionIncumplimientoCalificacionArt11 (incumpleObligaciones : Bool) : Bool :=
  incumpleObligaciones

def plazoReglamentoDiasArt12 : Dias := ⟨90⟩

def reglamentoEnPlazoArt12 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReglamentoDiasArt12.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (fechaPublicacion.valor ≤ fechaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 13/13
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Declaratoria programática de interés nacional prioritario del transporte acuático y actividades conexas."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Glosario legal de abanderamiento, actividades conexas, armador, astillero, buque, embarcación de recreo y plataforma flotante."
    , funcionesAsociadas := ["esNaveComercialArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Objetivos generales de modernización, reactivación y desarrollo del sector naval."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Competencia del CNMMP para calificar y autorizar construcción, importación y abanderamiento previa verificación en sitio."
    , funcionesAsociadas := ["autorizadoCNMMPArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Condición general de cumplimiento reglamentario para gozar de los beneficios legales."
    , funcionesAsociadas := ["cumpleRequisitosReglamentoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_derrotable
    , resumen := "Tarifa 0 % de IVA para naves menores de 10 años, construcción/reparación, fletamento y equipos (sin límite de edad), excluidas naves recreativas privadas y plataformas."
    , funcionesAsociadas := ["aplicaTarifaCeroIvaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Exoneración arancelaria para operación comercial y equipos (excepción recreativas y plataformas) y plazo de 60 días para Decreto Ejecutivo."
    , funcionesAsociadas := ["exoneradoArancelesArt7", "decretoArancelEnPlazoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Derecho de sujetos calificados a adquirir combustible a precios internacionales para operación comercial."
    , funcionesAsociadas := ["derechoCombustibleInternacionalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Requisitos para arrendamiento a casco desnudo: bandera ecuatoriana y al menos 70 % de tripulación ecuatoriana."
    , funcionesAsociadas := ["fletamentoCascoDesnudoHabilitadoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Preferencia por astilleros ecuatorianos sujeta a capacidad técnica y competitividad regional en tarifas y tiempos."
    , funcionesAsociadas := ["debeUsarAstilleroNacionalArt10", "fronteraArt10CompetitividadAstilleros"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Suspensión definitiva de beneficios y cobro de tributos exonerados por incumplimiento de obligaciones de calificación."
    , funcionesAsociadas := ["sancionIncumplimientoCalificacionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República dicte el Reglamento de calificación y sanciones."
    , funcionesAsociadas := ["reglamentoEnPlazoArt12"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia a partir de la publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_recreativa_y_plataforma_sin_iva_cero_art6 :
    ∀ (op : OperacionIvaCeroArt6) (e : Anios) (cal : Bool),
      aplicaTarifaCeroIvaArt6 op .embarcacionDeporteRecreoPrivada e cal = false ∧
      aplicaTarifaCeroIvaArt6 op .plataformaFlotante e cal = false := by
  intro op e cal
  constructor <;> rfl

theorem thm_equipos_no_dependen_de_edad_nave_art6 :
    ∀ (e1 e2 : Anios),
      aplicaTarifaCeroIvaArt6 .importacionEquiposYRepuestos .buqueONaveComercial e1 true =
      aplicaTarifaCeroIvaArt6 .importacionEquiposYRepuestos .buqueONaveComercial e2 true := by
  intro e1 e2
  rfl

theorem thm_tripulacion_bajo_70_impide_beneficio_casco_desnudo_art9 :
    ∀ (bandera : Bool) (bps : PuntosBase),
      bps.valor < 7000 →
      fletamentoCascoDesnudoHabilitadoArt9 bandera bps = false := by
  intro bandera bps h
  unfold fletamentoCascoDesnudoHabilitadoArt9 porcentajeMinTripulacionNacionalBpsArt9
  have hge : ¬ (bps.valor ≥ 7000) := by omega
  simp [hge, Bool.and_false]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    esNaveComercialArt2 .buqueONaveComercial true true = true ∧
    esNaveComercialArt2 .plataformaFlotante true true = false ∧
    autorizadoCNMMPArt4 true = true ∧
    cumpleRequisitosReglamentoArt5 true = true ∧
    -- Art. 6: edad nave < 10 años (9 / 10 / 11)
    aplicaTarifaCeroIvaArt6 .importacionOTransferenciaNave .buqueONaveComercial ⟨9⟩ true = true ∧
    aplicaTarifaCeroIvaArt6 .importacionOTransferenciaNave .buqueONaveComercial ⟨10⟩ true = false ∧
    aplicaTarifaCeroIvaArt6 .importacionOTransferenciaNave .buqueONaveComercial ⟨11⟩ true = false ∧
    aplicaTarifaCeroIvaArt6 .importacionEquiposYRepuestos .buqueONaveComercial ⟨25⟩ true = true ∧
    -- Art. 7: 60 días (59 / 60 / 61)
    exoneradoArancelesArt7 .buqueONaveComercial true true = true ∧
    decretoArancelEnPlazoArt7 ⟨59⟩ = true ∧
    decretoArancelEnPlazoArt7 ⟨60⟩ = true ∧
    decretoArancelEnPlazoArt7 ⟨61⟩ = false ∧
    -- Art. 8 y Art. 9: 70 % tripulación (6999 / 7000 / 7001 bps)
    derechoCombustibleInternacionalArt8 true true = true ∧
    fletamentoCascoDesnudoHabilitadoArt9 true ⟨6999⟩ = false ∧
    fletamentoCascoDesnudoHabilitadoArt9 true ⟨7000⟩ = true ∧
    fletamentoCascoDesnudoHabilitadoArt9 true ⟨7001⟩ = true ∧
    -- Art. 10 - 12 y DFU: 90 días (89 / 90 / 91)
    debeUsarAstilleroNacionalArt10 true true = true ∧
    sancionIncumplimientoCalificacionArt11 true = true ∧
    reglamentoEnPlazoArt12 ⟨89⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨90⟩ = true ∧
    reglamentoEnPlazoArt12 ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨10⟩ ⟨10⟩ = true ∧
    leyVigenteDesdeRO true ⟨9⟩ ⟨10⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FortalecimientoYDesarrolloDelTransporteAcuaticoYAct
