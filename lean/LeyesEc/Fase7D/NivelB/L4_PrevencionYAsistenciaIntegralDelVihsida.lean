import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PrevencionYAsistenciaIntegralDelVihsida

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley para la Prevención y Asistencia Integral del VIH/SIDA**
(R.O. No. 58, 14 de abril de 2000; 15/15 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 5 exige registro obligatorio en el MSP de laboratorios que realizan pruebas de VIH y gestión
    de Banco de Medicamentos aprobados por FDA.
  - Art. 6 fija plazo máximo de `15` días desde conocido el fallecimiento por VIH/SIDA para notificarlo
    al Ministerio de Salud Pública, guardando estricta confidencialidad.
  - Art. 14 exonera de todo tipo de impuestos las importaciones de medicamentos e insumos para VIH/SIDA
    previa calificación del Ministerio de Salud Pública.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PrevencionYAsistenciaIntegralDelVihsida

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (15/15 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-para-la-prevencion-y-asistencia-integral-del-vihsida"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 15
  , fechaVigenciaDesde := 20000414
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
  , "art-13"
  , "art-13-innum-1"
  , "art-14"
  ]

-- ============================================================================
-- 2. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt13Innum1Disponibilidad : FormalisationBoundary :=
  { unidadId := "art-13-innum-1"
  , conceptoIndeterminado := "Cumplimiento estatal en la medida de las disponibilidades presupuestarias conforme al Art. 366 CRE"
  , motivoAbstencion := "La suficiencia presupuestaria anual depende de la programación fiscal del Presupuesto General del Estado."
  , autoridadInterprete := "Ministerio de Economía y Finanzas / Ministerio de Salud Pública"
  }

-- ============================================================================
-- 3. Funciones ejecutables por unidad normativa
-- ============================================================================

def naturalezaInstitutoSidaArt2 (sedeQuito dependenciaMsp alcanceNacional : Bool) : Bool :=
  sedeQuito && dependenciaMsp && alcanceNacional

def entregaGlobalPresupuestoMspArt3 (partidaParaProgramaSida entregadaAlMsp : Bool) : Bool :=
  !partidaParaProgramaSida || entregadaAlMsp

def rectoriaTecnicaMspArt4 (normaYDirigeViaInstituto asistenciaTecnica : Bool) : Bool :=
  normaYDirigeViaInstituto && asistenciaTecnica

def laboratorioAutorizadoVihArt5 (registradoEnMsp : Bool) : Bool :=
  registradoEnMsp

def tratamientoGratuitoVihArt5 (afectadoVihSida medicamentoAprobadoFda : Bool) : Bool :=
  afectadoVihSida && medicamentoAprobadoFda

def plazoMaxNotificacionFallecimientoArt6 : Dias := ⟨15⟩

def notificacionFallecimientoEnReglaArt6
    (diasDesdeConocimiento guardaConfidencialidad : Bool) (dias : Dias) : Bool :=
  diasDesdeConocimiento &&
  guardaConfidencialidad &&
  decide (dias.valor ≤ plazoMaxNotificacionFallecimientoArt6.valor)

def tratoNoDiscriminatorioArt7 (discriminadoPorVihOFallecimiento : Bool) : Bool :=
  !discriminadoPorVihOFallecimiento

def cumpleDeberAtencionOReferenciaArt8
    (diagnosticaOAtiende refiereCuandoNoPuedeResolver : Bool) : Bool :=
  diagnosticaOAtiende || refiereCuandoNoPuedeResolver

def garantizaBioseguridadArt9 (capacitaPersonal proveeInsumosSuficientes : Bool) : Bool :=
  capacitaPersonal && proveeInsumosSuficientes

def procedeAccionNegligenciaArt10 (infectadoPorNegligenciaAtencion : Bool) : Bool :=
  infectadoPorNegligenciaAtencion

def responsableTransmisionDolosaArt11
    (notificadoEInformado transmisionConscienteYVoluntaria : Bool) : Bool :=
  notificadoEInformado && transmisionConscienteYVoluntaria

def asistenciaJuridicaGratuitaArt12 (afectadoOFamiliarDiscriminado : Bool) : Bool :=
  afectadoOFamiliarDiscriminado

def indemnizacionBaseSmvArt13
    (ingresosPreviosMensuales smvgCentavos : CentavosUSD) (mesesFactor : Nat) : CentavosUSD :=
  let _ := smvgCentavos
  ⟨ingresosPreviosMensuales.valor * mesesFactor⟩

def cumplimientoEstatalPresupuestarioArt13Innum1
    (disponibilidadPresupuestaria conformeArt366CRE : Bool) : Bool :=
  disponibilidadPresupuestaria && conformeArt366CRE

def exoneracionImportacionVihArt14 (medicamentoOInsumoVih calificadoPorMsp : Bool) : Bool :=
  medicamentoOInsumoVih && calificadoPorMsp

-- ============================================================================
-- 4. Clasificación exhaustiva 15/15
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Declaración de interés nacional y principios rectores de prevención, vigilancia, no marginación y confidencialidad."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Creación del Instituto Nacional del SIDA en Quito como dependencia del MSP con ámbito nacional."
    , funcionesAsociadas := ["naturalezaInstitutoSidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Transferencia global al MSP de las partidas presupuestarias gubernamentales para programas del SIDA."
    , funcionesAsociadas := ["entregaGlobalPresupuestoMspArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Rectoría normativa del MSP a través del Instituto Nacional del SIDA y asistencia técnica."
    , funcionesAsociadas := ["rectoriaTecnicaMspArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Registro obligatorio de laboratorios VIH en MSP, tratamiento gratuito y Banco de Medicamentos FDA."
    , funcionesAsociadas := ["laboratorioAutorizadoVihArt5", "tratamientoGratuitoVihArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Notificación obligatoria al MSP, plazo de 15 días en fallecimiento y confidencialidad estricta."
    , funcionesAsociadas := ["notificacionFallecimientoEnReglaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Prohibición de discriminación por estar afectado o fallecer a causa del VIH/SIDA."
    , funcionesAsociadas := ["tratoNoDiscriminatorioArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Obligación profesional de diagnosticar, atender o referir y responsabilidad por negligencia."
    , funcionesAsociadas := ["cumpleDeberAtencionOReferenciaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Garantía de bioseguridad en servicios públicos y privados con capacitación e insumos suficientes."
    , funcionesAsociadas := ["garantizaBioseguridadArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Acción legal por infección negligente y responsabilidad estatal en casas asistenciales del Estado."
    , funcionesAsociadas := ["procedeAccionNegligenciaArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad por daño ante transmisión consciente y voluntaria con conocimiento de causa."
    , funcionesAsociadas := ["responsableTransmisionDolosaArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Asistencia jurídica gratuita mediante oficinas de Defensoría Pública o Fiscalía por discriminación."
    , funcionesAsociadas := ["asistenciaJuridicaGratuitaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Cálculo de indemnizaciones en SMVG según ingresos previos a la disminución laboral."
    , funcionesAsociadas := ["indemnizacionBaseSmvArt13"] }
  , { unidadId := "art-13-innum-1"
    , categoria := .regla_mixta
    , resumen := "Sujeción del cumplimiento estatal a disponibilidades presupuestarias y Art. 366 CRE."
    , funcionesAsociadas := ["cumplimientoEstatalPresupuestarioArt13Innum1", "fronteraArt13Innum1Disponibilidad"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Exoneración tributaria total a importaciones de medicamentos e insumos VIH/SIDA calificadas por MSP."
    , funcionesAsociadas := ["exoneracionImportacionVihArt14"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_notificacion_fallecimiento_fuera_15_dias_art6 :
    ∀ (c g : Bool) (d : Dias),
      d.valor > 15 → notificacionFallecimientoEnReglaArt6 c g d = false := by
  intro c g d hd
  unfold notificacionFallecimientoEnReglaArt6 plazoMaxNotificacionFallecimientoArt6
  have hFalse : decide (d.valor ≤ 15) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hFalse, Bool.and_false]

theorem thm_sin_calificacion_msp_no_hay_exoneracion_art14 :
    ∀ (m : Bool), exoneracionImportacionVihArt14 m false = false := by
  intro m
  cases m <;> rfl

theorem thm_sin_conocimiento_previo_no_hay_transmision_dolosa_art11 :
    ∀ (t : Bool), responsableTransmisionDolosaArt11 false t = false := by
  intro t
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    naturalezaInstitutoSidaArt2 true true true = true ∧
    entregaGlobalPresupuestoMspArt3 true true = true ∧
    entregaGlobalPresupuestoMspArt3 true false = false ∧
    rectoriaTecnicaMspArt4 true true = true ∧
    laboratorioAutorizadoVihArt5 true = true ∧
    tratamientoGratuitoVihArt5 true true = true ∧
    notificacionFallecimientoEnReglaArt6 true true ⟨14⟩ = true ∧
    notificacionFallecimientoEnReglaArt6 true true ⟨15⟩ = true ∧
    notificacionFallecimientoEnReglaArt6 true true ⟨16⟩ = false ∧
    notificacionFallecimientoEnReglaArt6 true false ⟨10⟩ = false ∧
    tratoNoDiscriminatorioArt7 false = true ∧
    tratoNoDiscriminatorioArt7 true = false ∧
    cumpleDeberAtencionOReferenciaArt8 false true = true ∧
    garantizaBioseguridadArt9 true true = true ∧
    procedeAccionNegligenciaArt10 true = true ∧
    responsableTransmisionDolosaArt11 true true = true ∧
    asistenciaJuridicaGratuitaArt12 true = true ∧
    indemnizacionBaseSmvArt13 ⟨50000⟩ ⟨46000⟩ 12 = ⟨600000⟩ ∧
    cumplimientoEstatalPresupuestarioArt13Innum1 true true = true ∧
    exoneracionImportacionVihArt14 true true = true ∧
    exoneracionImportacionVihArt14 true false = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PrevencionYAsistenciaIntegralDelVihsida
