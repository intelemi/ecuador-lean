import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_PrevencionProteccionYAtencionIntegralDeLasPersonas

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos,
sin evaluación nativa) de la **Ley de Prevención, Protección y Atención Integral de las Personas que Padecen Diabetes**
(R.O. 290, 11-03-2004; 23/23 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 garantiza protección a ecuatorianos y a extranjeros con al menos `5` años de permanencia legal.
  - Art. 4 lit. e) ordena Censo y Carnetización de personas con Diabetes cada `3` años.
  - Art. 5 conforma el Directorio del INAD con `5` miembros (incluyendo alternancia anual de `1` año
    entre Sociedad Ecuatoriana de Endocrinología y Federación Ecuatoriana de Diabetes).
  - Art. 10 exige carné del INAD para beneficios ordinarios, exceptuando atención médica de emergencia.
  - Art. 12 protege el ausentismo justificado con certificado médico del IESS, tipificando el incumplimiento
    patronal como despido intempestivo.
  - Art. 19 fija rebaja del `50 %` (`5000` bps) en medicación para tercera edad, niños, adolescentes y
    personas con discapacidad, y exoneración del `100 %` (`10000` bps) para indigentes de tercera edad.
  - Disposición Transitoria Única fija `90` días para expedir el Reglamento.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_PrevencionProteccionYAtencionIntegralDeLasPersonas

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (23/23 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 23
  , fechaVigenciaDesde := 20040311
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
  , "art-14"
  , "art-15"
  , "art-16"
  , "art-17"
  , "art-18"
  , "art-19"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-unica"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive GrupoBeneficiarioArt19 where
  | adultoGeneral
  | terceraEdad
  | ninoOAdolescente
  | personaConDiscapacidad
  | terceraEdadIndigente
  deriving DecidableEq, Repr, BEq

inductive ResultadoAusentismoDiabeticoArt12 where
  | licenciaProtegidaSinTerminacion
  | sancionDespidoIntempestivo
  | sinCertificadoIESS
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt11IncapacidadPericial : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado := "Grado de incapacidad parcial o total, transitoria o definitiva por Diabetes"
  , motivoAbstencion :=
      "La determinación médica de incapacidad laboral exige informe médico pericial individualizado por organismo estatal competente."
  , autoridadInterprete := "Organismos estatales competentes mediante informe médico pericial"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 (extranjeros ≥ 5 años permanencia legal)
def permanenciaMinimaExtranjeroAniosArt1 : Anios := ⟨5⟩

def esBeneficiarioLeyArt1 (esEcuatoriano : Bool) (aniosPermanenciaLegal : Anios) : Bool :=
  esEcuatoriano || decide (aniosPermanenciaLegal.valor ≥ permanenciaMinimaExtranjeroAniosArt1.valor)

def inadEstructuraDescentralizadaArt2 (adscritoMSP personeriaJuridica : Bool) : Bool :=
  adscritoMSP && personeriaJuridica

def recursosINADValidosArt3 (pgeDesde2005OCooperacionInternacional : Bool) : Bool :=
  pgeDesde2005OCooperacionInternacional

-- Art. 4 (censo cada 3 años)
def periodicidadCensoAniosArt4 : Anios := ⟨3⟩

def censoEnPeriodoArt4 (aniosDesdeUltimoCenso : Anios) : Bool :=
  decide (aniosDesdeUltimoCenso.valor ≤ periodicidadCensoAniosArt4.valor)

-- Art. 5 (5 miembros directorio; alternancia 1 año)
def numeroMiembrosDirectorioINADArt5 : Nat := 5
def periodoAlternanciaAniosArt5 : Anios := ⟨1⟩

def directorioINADValidoArt5 (miembros : Nat) (aniosAlternancia : Anios) : Bool :=
  decide (miembros = numeroMiembrosDirectorioINADArt5) &&
  decide (aniosAlternancia.valor = periodoAlternanciaAniosArt5.valor)

def atencionIntegralGratuitaArt6 (esGratuitaParaEscasosRecursos diagnosticoGratuito : Bool) : Bool :=
  esGratuitaParaEscasosRecursos && diagnosticoGratuito

def autorizaInstitucionPrivadaONGArt7 (informeTecnicoINAD autorizacionMSP : Bool) : Bool :=
  informeTecnicoINAD && autorizacionMSP

def promuevePostgradoDiabetologiaArt8 (coordinaConesupConasa : Bool) : Bool :=
  coordinaConesupConasa

def prohibidaDiscriminacionDiabeticoArt9 (discriminadoEnLaboralEducativoDeportivo : Bool) : Bool :=
  !discriminadoEnLaboralEducativoDeportivo

def requiereCarneINADArt10 (esEmergenciaMedica tieneCarneINAD : Bool) : Bool :=
  esEmergenciaMedica || tieneCarneINAD

def protegeIngresoLaboralArt11 (diabetesSolaCausalInhabilidad : Bool) : Bool :=
  !diabetesSolaCausalInhabilidad

def evaluarAusentismoDiabeticoArt12
    (informoEmpleador certificadoIESS empleadorCumplio : Bool) : ResultadoAusentismoDiabeticoArt12 :=
  if !(informoEmpleador && certificadoIESS) then .sinCertificadoIESS
  else if empleadorCumplio then .licenciaProtegidaSinTerminacion
  else .sancionDespidoIntempestivo

def comercializacionEspecialInsumosArt13 (coordinadoPorINAD : Bool) : Bool :=
  coordinadoPorINAD

def atencionGestanteAltoRiesgoArt14 (esGestanteConDiabetes atencionPreferenteOportuna : Bool) : Bool :=
  !esGestanteConDiabetes || atencionPreferenteOportuna

def proteccionNinosAdolescentesArt15 (gratuitaPrioritariaEspecializada : Bool) : Bool :=
  gratuitaPrioritariaEspecializada

def ejecutaPlanNacionalDiabetesArt16 (unidadDiabetesConRecursos : Bool) : Bool :=
  unidadDiabetesConRecursos

def atencionEmergenciaSinPagoPrevioArt17 (esEmergencia exigePagoOGarantiaPrevia : Bool) : Bool :=
  !esEmergencia || !exigePagoOGarantiaPrevia

def aceptacionSinRecargoSegurosArt18 (aceptaCualquierEstadoClinico incrementaArancel : Bool) : Bool :=
  aceptaCualquierEstadoClinico && !incrementaArancel

-- Art. 19 (50 % = 5000 bps; 100 % = 10000 bps)
def bpsRebajaGeneralArt19 : PuntosBase := ⟨5000⟩
def bpsExoneracionIndigenteArt19 : PuntosBase := ⟨10000⟩

def descuentoMedicacionCentavosArt19
    (costoCentavos : CentavosUSD) (g : GrupoBeneficiarioArt19) : CentavosUSD :=
  match g with
  | .adultoGeneral => ⟨0⟩
  | .terceraEdad | .ninoOAdolescente | .personaConDiscapacidad =>
      ⟨aplicarPuntosBase costoCentavos.valor bpsRebajaGeneralArt19⟩
  | .terceraEdadIndigente =>
      ⟨aplicarPuntosBase costoCentavos.valor bpsExoneracionIndigenteArt19⟩

-- Disposiciones
def coordinaExoneracionInsumosDG1 (esINAD : Bool) : Bool :=
  esINAD

def asignaPartidaPresupuestariaINADDG2 (desdeEjercicio2005 : Bool) : Bool :=
  desdeEjercicio2005

def plazoReglamentoDTU : Dias := ⟨90⟩

def reglamentoEnPlazoDTU (diasDesdePromulgacion : Dias) : Bool :=
  decide (diasDesdePromulgacion.valor ≤ plazoReglamentoDTU.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaRO : Dias) : Bool :=
  publicadaEnRO && decide (diaRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 23/23
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Garantía estatal de prevención y tratamiento; cobertura a ecuatorianos y extranjeros con ≥ 5 años de permanencia legal."
    , funcionesAsociadas := ["esBeneficiarioLeyArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Creación del Instituto Nacional de Diabetología (INAD) adscrito al MSP con personería jurídica y gestión descentralizada."
    , funcionesAsociadas := ["inadEstructuraDescentralizadaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Fuentes de financiamiento del INAD: Presupuesto General del Estado desde 2005 y cooperación internacional."
    , funcionesAsociadas := ["recursosINADValidosArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Catálogo de funciones del INAD en coordinación con el MSP, incluyendo Censo y Carnetización cada 3 años."
    , funcionesAsociadas := ["censoEnPeriodoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Conformación del Directorio del INAD por 5 miembros con alternancia anual en el representante científico/pacientes."
    , funcionesAsociadas := ["directorioINADValidoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Gratuidad en diagnóstico, insulina y antidiabéticos orales y atención integral sin costo para personas de escasos recursos."
    , funcionesAsociadas := ["atencionIntegralGratuitaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Autorización del MSP previo informe técnico del INAD para instituciones privadas y ONGs dedicadas a Diabetes."
    , funcionesAsociadas := ["autorizaInstitucionPrivadaONGArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Coordinación entre Consejo Nacional de Salud y CONESUP para crear postgrado de Diabetología."
    , funcionesAsociadas := ["promuevePostgradoDiabetologiaArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Prohibición de discriminación o exclusión de personas con Diabetes en ámbitos laboral, educativo o deportivo."
    , funcionesAsociadas := ["prohibidaDiscriminacionDiabeticoArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Registro y carné del INAD para acceder a beneficios, derrotado por atención médica en casos de emergencia."
    , funcionesAsociadas := ["requiereCarneINADArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Prohibición de considerar la Diabetes como causal de inhabilidad laboral salvo dictamen médico pericial estatal."
    , funcionesAsociadas := ["protegeIngresoLaboralArt11", "fronteraArt11IncapacidadPericial"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Licencia justificada con certificado médico del IESS ante complicación diabética; negativa constituye despido intempestivo."
    , funcionesAsociadas := ["evaluarAusentismoDiabeticoArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Mecanismos de comercialización especial de fármacos e insumos diabéticos establecidos por el INAD."
    , funcionesAsociadas := ["comercializacionEspecialInsumosArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Atención integral preferente y clasificación como paciente de alto riesgo para madres diabéticas en gestación."
    , funcionesAsociadas := ["atencionGestanteAltoRiesgoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Protección gratuita, prioritaria y especializada para niños y adolescentes con Diabetes."
    , funcionesAsociadas := ["proteccionNinosAdolescentesArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Ejecución del Plan Nacional de Prevención, Diagnóstico y Tratamiento de la Diabetes con recursos especializados."
    , funcionesAsociadas := ["ejecutaPlanNacionalDiabetesArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Admisión y medicación inmediata en emergencias en casas de salud públicas o privadas sin pago o garantía previa."
    , funcionesAsociadas := ["atencionEmergenciaSinPagoPrevioArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Aceptación obligatoria sin rechazo ni incremento arancelario en servicios públicos, medicina prepagada y seguros."
    , funcionesAsociadas := ["aceptacionSinRecargoSegurosArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Rebaja del 50 % en medicación para tercera edad, niños, adolescentes y discapacidad; 100 % para indigentes de tercera edad."
    , funcionesAsociadas := ["descuentoMedicacionCentavosArt19"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Coordinación del INAD para exonerar tributos de importación y comercialización de insulina e insumos de autocontrol."
    , funcionesAsociadas := ["coordinaExoneracionInsumosDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Asignación anual de partidas presupuestarias para el funcionamiento del INAD desde el ejercicio 2005."
    , funcionesAsociadas := ["asignaPartidaPresupuestariaINADDG2"] }
  , { unidadId := "disposicion-transitoria-unica"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para que el Presidente de la República dicte el Reglamento de la Ley."
    , funcionesAsociadas := ["reglamentoEnPlazoDTU"] }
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

theorem thm_emergencia_nunca_exige_carne_art10 :
    ∀ (tieneCarne : Bool), requiereCarneINADArt10 true tieneCarne = true := by
  intro tieneCarne
  rfl

theorem thm_indigente_tercera_edad_exoneracion_total_art19 :
    ∀ (c : CentavosUSD),
      descuentoMedicacionCentavosArt19 c .terceraEdadIndigente = c := by
  intro c
  unfold descuentoMedicacionCentavosArt19 bpsExoneracionIndigenteArt19 aplicarPuntosBase
  simp

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 1: frontera 4/5/6 años
    esBeneficiarioLeyArt1 true ⟨0⟩ = true ∧
    esBeneficiarioLeyArt1 false ⟨4⟩ = false ∧
    esBeneficiarioLeyArt1 false ⟨5⟩ = true ∧
    esBeneficiarioLeyArt1 false ⟨6⟩ = true ∧
    -- Art. 2 - 5: fronteras 2/3/4 años, 4/5/6 miembros, 1/2 años
    inadEstructuraDescentralizadaArt2 true true = true ∧
    recursosINADValidosArt3 true = true ∧
    censoEnPeriodoArt4 ⟨2⟩ = true ∧
    censoEnPeriodoArt4 ⟨3⟩ = true ∧
    censoEnPeriodoArt4 ⟨4⟩ = false ∧
    directorioINADValidoArt5 4 ⟨1⟩ = false ∧
    directorioINADValidoArt5 5 ⟨1⟩ = true ∧
    directorioINADValidoArt5 6 ⟨1⟩ = false ∧
    directorioINADValidoArt5 5 ⟨2⟩ = false ∧
    -- Art. 6 - 18
    atencionIntegralGratuitaArt6 true true = true ∧
    autorizaInstitucionPrivadaONGArt7 true true = true ∧
    promuevePostgradoDiabetologiaArt8 true = true ∧
    prohibidaDiscriminacionDiabeticoArt9 false = true ∧
    requiereCarneINADArt10 false false = false ∧
    requiereCarneINADArt10 false true = true ∧
    protegeIngresoLaboralArt11 false = true ∧
    evaluarAusentismoDiabeticoArt12 true true true = .licenciaProtegidaSinTerminacion ∧
    evaluarAusentismoDiabeticoArt12 true true false = .sancionDespidoIntempestivo ∧
    comercializacionEspecialInsumosArt13 true = true ∧
    atencionGestanteAltoRiesgoArt14 true true = true ∧
    proteccionNinosAdolescentesArt15 true = true ∧
    ejecutaPlanNacionalDiabetesArt16 true = true ∧
    atencionEmergenciaSinPagoPrevioArt17 true false = true ∧
    aceptacionSinRecargoSegurosArt18 true false = true ∧
    -- Art. 19: 50 % y 100 %
    descuentoMedicacionCentavosArt19 ⟨10000⟩ .adultoGeneral = ⟨0⟩ ∧
    descuentoMedicacionCentavosArt19 ⟨10000⟩ .terceraEdad = ⟨5000⟩ ∧
    descuentoMedicacionCentavosArt19 ⟨10000⟩ .terceraEdadIndigente = ⟨10000⟩ ∧
    -- Disposiciones: frontera 89/90/91 días
    coordinaExoneracionInsumosDG1 true = true ∧
    asignaPartidaPresupuestariaINADDG2 true = true ∧
    reglamentoEnPlazoDTU ⟨89⟩ = true ∧
    reglamentoEnPlazoDTU ⟨90⟩ = true ∧
    reglamentoEnPlazoDTU ⟨91⟩ = false ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_PrevencionProteccionYAtencionIntegralDeLasPersonas
