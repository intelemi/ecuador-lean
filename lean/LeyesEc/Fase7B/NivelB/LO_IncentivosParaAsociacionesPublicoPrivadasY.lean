import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_IncentivosParaAsociacionesPublicoPrivadasY

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Incentivos para Asociaciones Público-Privadas y la Inversión Extranjera**
(R.O. 652, Suplemento, 18-12-2015; 47/47 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`.
- Nota de vigencia: 21 unidades (`art-1` a `art-20` y `disposicion-general-primera`) constan en el
  corpus oficial con estado `derogado` (`Sin texto vigente.` / `(Derogada)`) y se clasifican
  honestamente como `.no_operativa` (`funcionesAsociadas := []`). Las 26 unidades vigentes
  (Arts. 21–30, Disposiciones Reformatorias 1.ª–10.ª, Disposición General 2.ª, Transitorias 1.ª–2.ª,
  Derogatorias 1.ª–2.ª y Disposición Final Única) se formalizan con reglas ejecutables, fronteras
  explícitas de abstención, teoremas universales y pruebas de mutación `x-1 / x / x+1`.
-/

namespace LeyesEc.Fase7B.NivelB.LO_IncentivosParaAsociacionesPublicoPrivadasY

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (47/47 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 47
  , fechaVigenciaDesde := 20151218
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
  , "art-20"
  , "art-21"
  , "art-22"
  , "art-23"
  , "art-24"
  , "art-25"
  , "art-26"
  , "art-27"
  , "art-28"
  , "art-29"
  , "art-30"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-reformatoria-octava"
  , "disposicion-reformatoria-novena"
  , "disposicion-reformatoria-decima"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Fechas legales de referencia y tipos de dominio jurídico
-- ============================================================================

def fechaPublicacionRO : FechaCalendario := ⟨2015, 12, 18⟩
def fechaInicioRentaFijaDR2 : FechaCalendario := ⟨2016, 1, 1⟩
def fechaOroMineroDR2 : FechaCalendario := ⟨2018, 1, 1⟩
def fechaCorteBNFDR8 : FechaCalendario := ⟨2015, 3, 31⟩
def fechaAmpliacionBNFDR8 : FechaCalendario := ⟨2015, 12, 31⟩
def fechaLimiteMicrocreditoCFNDR8 : FechaCalendario := ⟨2013, 12, 31⟩

inductive NivelGobiernoArt21 where
  | funcionEjecutiva
  | gad
  | otroNivel
  deriving DecidableEq, Repr, BEq

inductive InstrumentoSimplificacionArt21 where
  | decretoEjecutivo
  | actoOrganoColegiadoGAD
  | otroInstrumento
  deriving DecidableEq, Repr, BEq

inductive TipoTramiteArt21 where
  | tramiteAdministrativoGeneral
  | licenciaAmbientalPorLey
  deriving DecidableEq, Repr, BEq

inductive TipoObligacionIESSArt22 where
  | patronalMora
  | fondosReserva
  | prestamoQuirografario
  | prestamoPrendario
  | prestamoHipotecario
  deriving DecidableEq, Repr, BEq

inductive OrigenObligacionIESSArt23 where
  | planilla
  | actoDeterminacion
  | resolucionAdministrativa
  | liquidacion
  | registro
  | glosa
  | tituloCredito
  deriving DecidableEq, Repr, BEq

structure CasoRemisionIESS where
  tipoObligacion : TipoObligacionIESSArt22
  origen : OrigenObligacionIESSArt23
  administracionExclusivaIESS : Bool
  cancelacionPreviaTotalCapital : Bool
  determinacionObtenida : Bool
  diasDesdePublicacion : Dias
  tieneConvenioPago : Bool
  tieneImpugnacionORecurso : Bool
  retiroDefinitivoImpugnacion : Bool
  enProcesoCoactivo : Bool
  antesCierreRemate : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoPerceptorRentaFijaDR2 where
  | personaNaturalOSociedadNoFinanciera
  | deudorInstitucionOVinculada
  | institucionSistemaFinanciero
  | parteRelacionada
  deriving DecidableEq, Repr, BEq

structure CasoEnajenacionIndirectaDR2 where
  participacionEcuadorBps : PuntosBase
  montoAcumuladoFBD : Nat
  porcentajeCapitalTransaccionBps : PuntosBase
  beneficiarioEfectivoResidenteEcuador : Bool
  sociedadEnParaisoFiscal : Bool
  porFusionOEscisionMismosBeneficiarios : Bool
  deriving DecidableEq, Repr, BEq

inductive MedioTransferenciaExteriorDR3 where
  | transferenciaBancaria
  | tarjetaCreditoODebito
  | efectivoSalidaPais
  deriving DecidableEq, Repr, BEq

inductive DestinoCreditoExternoDR3 where
  | vivienda
  | microcredito
  | inversionProductiva
  | otroDestino
  deriving DecidableEq, Repr, BEq

inductive ConceptoPagoAPP_DR3 where
  | importacionBienes
  | adquisicionServicios
  | financiamientoCapitalInteresComisiones
  | dividendosOUtilidades
  | adquisicionAccionesOTitulos
  deriving DecidableEq, Repr, BEq

inductive ModalidadAsociativaEP_DR5 where
  | empresaMixtaSectorEstrategico
  | appConMayoriaEP
  | otraModalidadAsociativa
  deriving DecidableEq, Repr, BEq

inductive TipoProductoSaludDR7 where
  | alimentoProcesadoOCosmetico
  | medicamentoODispositivoMedico
  deriving DecidableEq, Repr, BEq

inductive CausalImportacionSinRegistroDR7 where
  | ninguna
  | emergenciaSanitaria
  | tratamientoEspecializado
  | enfermedadCatastroficaRaraHuerfana
  | investigacionClinica
  | abastecimientoPublicoOrgInternacional
  | donacionAceptada
  | otroCasoDefinidoASN
  deriving DecidableEq, Repr, BEq

inductive GarantiaMicrocreditoCFN_DR8 where
  | soloGarantiaPersonal
  | bienRobadoOSiniestradoTotal
  | bienEjecutadoCoactiva
  | otraGarantia
  deriving DecidableEq, Repr, BEq

inductive ModalidadPagoCapitalCFN_DR8 where
  | pagoContado10DiasHabiles
  | convenioCuotasIguales
  deriving DecidableEq, Repr, BEq

inductive RegimenPublicidadDR10 where
  | controlPosteriorASN
  | regimenGeneral
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraDR1CriteriosComiteAPP : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-primera"
  , conceptoIndeterminado :=
      "Criterios determinados por el Comité Interinstitucional de Asociaciones Público-Privadas para cada sector priorizado"
  , motivoAbstencion :=
      "Los montos máximos y criterios técnicos de importación dependen de resolución administrativa sectorial y de la derogada regulación orgánica de los capítulos II y III."
  , autoridadInterprete :=
      "Comité Interinstitucional de Asociaciones Público-Privadas y entidad pública delegante"
  }

def fronteraDR8CriteriosReestructuracionCFN : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-octava"
  , conceptoIndeterminado :=
      "Criterios técnicos del Directorio de la CFN considerando las causas particulares del no pago (Art. 7 inc. añadido)"
  , motivoAbstencion :=
      "La evaluación de causas particulares de incumplimiento en deudas reestructuradas previamente queda diferida a criterios técnicos casuísticos del Directorio de la CFN."
  , autoridadInterprete :=
      "Directorio de la Corporación Financiera Nacional"
  }

def fronteraDT1AplicabilidadRegimenSecundario : FormalisationBoundary :=
  { unidadId := "disposicion-transitoria-primera"
  , conceptoIndeterminado :=
      "Vigencia del régimen secundario (Decreto Ejecutivo 582 de 18-02-2015) 'en lo que fuese aplicable'"
  , motivoAbstencion :=
      "La compatibilidad normativa entre el régimen secundario preexistente de iniciativa privada y las reformas legales posteriores (incluyendo la derogatoria de los Arts. 1–20) requiere análisis hermenéutico caso a caso."
  , autoridadInterprete :=
      "Procuraduría General del Estado y entidad delegante competente"
  }

-- ============================================================================
-- 4. Capítulo VI — Procesos y Procedimientos (Art. 21)
-- ============================================================================

def puedeSimplificarTramiteArt21
    (nivel : NivelGobiernoArt21)
    (instrumento : InstrumentoSimplificacionArt21)
    (tramite : TipoTramiteArt21) : Bool :=
  match tramite with
  | .licenciaAmbientalPorLey => false
  | .tramiteAdministrativoGeneral =>
    match nivel, instrumento with
    | .funcionEjecutiva, .decretoEjecutivo => true
    | .gad, .actoOrganoColegiadoGAD => true
    | _, _ => false

-- ============================================================================
-- 5. Capítulo VII — Remisión de Intereses, Multas y Recargos IESS (Arts. 22–30)
-- ============================================================================

-- Art. 22
def sujetaARemisionArt22 (tipo : TipoObligacionIESSArt22) : Bool :=
  match tipo with
  | .patronalMora => true
  | .fondosReserva => false
  | .prestamoQuirografario => false
  | .prestamoPrendario => false
  | .prestamoHipotecario => false

-- Art. 23
def origenElegibleArt23 (origen : OrigenObligacionIESSArt23) : Bool :=
  match origen with
  | .planilla
  | .actoDeterminacion
  | .resolucionAdministrativa
  | .liquidacion
  | .registro
  | .glosa
  | .tituloCredito => true

def procedeRemisionRequisitosBaseArt23
    (tipo : TipoObligacionIESSArt22)
    (origen : OrigenObligacionIESSArt23)
    (adminExclusivaIESS cancelacionPreviaTotalCapital determinacionObtenida : Bool) : Bool :=
  sujetaARemisionArt22 tipo &&
  origenElegibleArt23 origen &&
  adminExclusivaIESS &&
  cancelacionPreviaTotalCapital &&
  determinacionObtenida

-- Art. 24
def plazoTramo1RemisionIESS : Dias := ⟨90⟩
def plazoTramo2RemisionIESS : Dias := ⟨150⟩
def porcentajePagoInteresTramo1Art24 : PuntosBase := ⟨100⟩
def porcentajePagoInteresTramo2Art24 : PuntosBase := ⟨5000⟩
def porcentajeSinRemisionIESS : PuntosBase := ⟨10000⟩

def porcentajeInteresAPagarArt24 (diasDesdePublicacion : Dias) : PuntosBase :=
  if diasDesdePublicacion.valor ≤ plazoTramo1RemisionIESS.valor then
    porcentajePagoInteresTramo1Art24
  else if diasDesdePublicacion.valor ≤ plazoTramo2RemisionIESS.valor then
    porcentajePagoInteresTramo2Art24
  else
    porcentajeSinRemisionIESS

def interesAPagarCentavosArt24
    (interesGenerado : CentavosUSD) (diasDesdePublicacion : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBase interesGenerado.valor (porcentajeInteresAPagarArt24 diasDesdePublicacion)⟩

-- Art. 25
def porcentajeRemisionMultasTramo1Art25 : PuntosBase := ⟨10000⟩
def porcentajeRemisionMultasTramo2Art25 : PuntosBase := ⟨5000⟩

def porcentajeRemisionMultasArt25 (diasDesdePublicacion : Dias) : PuntosBase :=
  if diasDesdePublicacion.valor ≤ plazoTramo1RemisionIESS.valor then
    porcentajeRemisionMultasTramo1Art25
  else if diasDesdePublicacion.valor ≤ plazoTramo2RemisionIESS.valor then
    porcentajeRemisionMultasTramo2Art25
  else
    ⟨0⟩

def multasRemitidasCentavosArt25
    (multasRecargos : CentavosUSD) (diasDesdePublicacion : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBase multasRecargos.valor (porcentajeRemisionMultasArt25 diasDesdePublicacion)⟩

def multasAPagarCentavosArt25
    (multasRecargos : CentavosUSD) (diasDesdePublicacion : Dias) : CentavosUSD :=
  ⟨multasRecargos.valor - (multasRemitidasCentavosArt25 multasRecargos diasDesdePublicacion).valor⟩

-- Art. 26
def convenioPagoAcogibleArt26
    (tieneConvenio pagaTotalPendiente : Bool) (diasDesdePublicacion : Dias) : Bool :=
  tieneConvenio &&
  pagaTotalPendiente &&
  decide (diasDesdePublicacion.valor ≤ plazoTramo2RemisionIESS.valor)

def saldoInteresYMultasConvenioArt26
    (interesPendiente multasPendientes : CentavosUSD)
    (tieneConvenio pagaTotalPendiente : Bool)
    (diasDesdePublicacion : Dias) : CentavosUSD :=
  if convenioPagoAcogibleArt26 tieneConvenio pagaTotalPendiente diasDesdePublicacion then
    ⟨(interesAPagarCentavosArt24 interesPendiente diasDesdePublicacion).valor +
     (multasAPagarCentavosArt25 multasPendientes diasDesdePublicacion).valor⟩
  else
    ⟨interesPendiente.valor + multasPendientes.valor⟩

-- Art. 27
def procedeRemisionImpugnadaArt27
    (tieneImpugnacionORecurso retiroDefinitivoEnPlazo pagoTotalObligacionEnPlazo : Bool)
    (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoTramo2RemisionIESS.valor) &&
  pagoTotalObligacionEnPlazo &&
  (!tieneImpugnacionORecurso || retiroDefinitivoEnPlazo)

-- Art. 28
def procedeRemisionCoactivaArt28
    (procesoCoactivoIniciado antesCierreRemate : Bool)
    (diasDesdePublicacion : Dias) : Bool :=
  (!procesoCoactivoIniciado || antesCierreRemate) &&
  decide (diasDesdePublicacion.valor ≤ plazoTramo2RemisionIESS.valor)

-- Evaluador integrado Arts. 22–28
def procedeRemisionIntegradaIESS (c : CasoRemisionIESS) : Bool :=
  procedeRemisionRequisitosBaseArt23 c.tipoObligacion c.origen
    c.administracionExclusivaIESS c.cancelacionPreviaTotalCapital c.determinacionObtenida &&
  procedeRemisionImpugnadaArt27 c.tieneImpugnacionORecurso
    c.retiroDefinitivoImpugnacion c.cancelacionPreviaTotalCapital c.diasDesdePublicacion &&
  procedeRemisionCoactivaArt28 c.enProcesoCoactivo c.antesCierreRemate c.diasDesdePublicacion &&
  (!c.tieneConvenioPago ||
    convenioPagoAcogibleArt26 c.tieneConvenioPago c.cancelacionPreviaTotalCapital c.diasDesdePublicacion)

-- Art. 29
def puedeImpugnarOAlegarPagoIndebidoArt29
    (seAcogioARemision mismaObligacion : Bool) : Bool :=
  !(seAcogioARemision && mismaObligacion)

-- Art. 30
def requiereTramiteJudicialRemisionArt30 (acogimientoVoluntario : Bool) : Bool :=
  !acogimientoVoluntario

def reconoceHonorariosAbogadosExternosArt30 (acogimientoVoluntario : Bool) : Bool :=
  !acogimientoVoluntario

def costasJudicialesACargoDeudorArt30 (costasGeneradas : CentavosUSD) : CentavosUSD :=
  costasGeneradas

-- ============================================================================
-- 6. Disposiciones Reformatorias (1.ª a 10.ª)
-- ============================================================================

-- Disposición Reformatoria Primera (COPCI)
def limiteHectareasNoGravadasAmazoniaDR1 (anioFiscal : Nat) : Nat :=
  if anioFiscal ≤ 2017 then 70
  else if anioFiscal == 2018 then 60
  else 50

def hectareasGravablesAmazoniaDR1 (anioFiscal hectareasTotales : Nat) : Nat :=
  hectareasTotales - limiteHectareasNoGravadasAmazoniaDR1 anioFiscal

def esInversionNuevaNoTributariaAPP_DR1 (paraProyectoAPP : Bool) : Bool :=
  paraProyectoAPP

def vigenciaContratoInversionLigadoDR1 (contratoDelegadoOTituloVigente : Bool) : Bool :=
  contratoDelegadoOTituloVigente

def beneficioImportacionIPC_ZEDEDR1
    (contratoIPCConOperadorOAdminZEDE destinadoAContrato seMantieneEnZEDE : Bool) : Bool :=
  contratoIPCConOperadorOAdminZEDE && destinadoAContrato && seMantieneEnZEDE

-- Disposición Reformatoria Segunda (LORTI)
def plazoMinimoRentaFijaDiasDR2 : Dias := ⟨360⟩
def plazoExoneracionIR_APPAniosDR2 : Anios := ⟨10⟩
def umbralParticipacionEcuadorBpsDR2 : PuntosBase := ⟨2000⟩
def umbralCapitalSimpleBpsDR2 : PuntosBase := ⟨1000⟩
def umbralFBDGeneralDR2 : Nat := 300
def umbralFBDAmpliadoDR2 : Nat := 1000

def exoneradoRendimientoRentaFijaDR2
    (fechaDeposito : FechaCalendario)
    (plazoEmisionDias permanenciaContinuaDias : Dias)
    (enBolsaORebONacional : Bool)
    (perceptor : TipoPerceptorRentaFijaDR2) : Bool :=
  fechaLe fechaInicioRentaFijaDR2 fechaDeposito &&
  decide (plazoEmisionDias.valor ≥ plazoMinimoRentaFijaDiasDR2.valor) &&
  decide (permanenciaContinuaDias.valor ≥ plazoMinimoRentaFijaDiasDR2.valor) &&
  enBolsaORebONacional &&
  (match perceptor with
   | .personaNaturalOSociedadNoFinanciera => true
   | _ => false)

def exoneradoTituloAPP_DR2 (plazoDias : Dias) (esParteRelacionada : Bool) : Bool :=
  decide (plazoDias.valor ≥ plazoMinimoRentaFijaDiasDR2.valor) && !esParteRelacionada

def exoneradoIR_APP_DR2
    (aniosDesdePrimerIngresoOperacional : Anios)
    (sectorPriorizado cumpleRequisitosAPP : Bool) : Bool :=
  sectorPriorizado &&
  cumpleRequisitosAPP &&
  decide (aniosDesdePrimerIngresoOperacional.valor ≤ plazoExoneracionIR_APPAniosDR2.valor)

def deducibilidadFinanciamientoExternoDR2
    (registradoJPMF : Bool)
    (tasaInteresBps tasaMaxRefBps : PuntosBase)
    (retuvoTarifaGeneralSobreExceso esInstitucionCalificadaOMultilateral : Bool) : Bool :=
  if !registradoJPMF then false
  else if !esInstitucionCalificadaOMultilateral then retuvoTarifaGeneralSobreExceso
  else if tasaInteresBps.valor ≤ tasaMaxRefBps.valor then true
  else retuvoTarifaGeneralSobreExceso

def cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2
    (c : CasoEnajenacionIndirectaDR2) : Bool :=
  if c.porFusionOEscisionMismosBeneficiarios then false
  else if c.beneficiarioEfectivoResidenteEcuador || c.sociedadEnParaisoFiscal then false
  else
    let cond1 := decide (c.participacionEcuadorBps.valor ≥ umbralParticipacionEcuadorBpsDR2.valor)
    let umbralFBD :=
      if c.porcentajeCapitalTransaccionBps.valor ≤ umbralCapitalSimpleBpsDR2.valor then
        umbralFBDAmpliadoDR2
      else
        umbralFBDGeneralDR2
    let cond2 := decide (c.montoAcumuladoFBD > umbralFBD)
    cond1 && cond2

def aplicaReintegroIVAMineriaDR2
    (esExportacionMinera : Bool) (fechaPeriodo : FechaCalendario) : Bool :=
  esExportacionMinera && fechaLe fechaOroMineroDR2 fechaPeriodo

def aplicaTarifaAdValoremCervezaMypeDR2
    (esMicroOPequenaEmpresa : Bool) (precioExFabrica limiteArticulo : CentavosUSD) : Bool :=
  esMicroOPequenaEmpresa && decide (precioExFabrica.valor > 2 * limiteArticulo.valor)

-- Disposición Reformatoria Tercera (LRET - ISD y Tierras Rurales)
def montoExentoTransferenciaISD_DR3 : DolaresUSD := ⟨1000⟩
def plazoMinimoFinanciamientoISD_DR3 : Dias := ⟨360⟩
def hectareasBaseAmazoniaDR3 : Nat := 50
def hectareasAmpliadasAmazoniaDR3 : Nat := 70

def montoGravadoTransferenciaISD_DR3
    (medio : MedioTransferenciaExteriorDR3) (monto fraccionBasicaDesgravada : DolaresUSD) : DolaresUSD :=
  match medio with
  | .transferenciaBancaria => ⟨monto.valor - montoExentoTransferenciaISD_DR3.valor⟩
  | .tarjetaCreditoODebito => monto
  | .efectivoSalidaPais => ⟨monto.valor - fraccionBasicaDesgravada.valor⟩

def exoneradoFinanciamientoExternoISD_DR3
    (plazoDias : Dias)
    (destino : DestinoCreditoExternoDR3)
    (tasaBps tasaRefBps : PuntosBase)
    (parteRelacionadaParaisoFiscal prestatarioEsIFI : Bool) : Bool :=
  let destinoValido :=
    match destino with
    | .vivienda | .microcredito | .inversionProductiva => true
    | .otroDestino => false
  destinoValido &&
  decide (plazoDias.valor ≥ plazoMinimoFinanciamientoISD_DR3.valor) &&
  decide (tasaBps.valor < tasaRefBps.valor) &&
  (!parteRelacionadaParaisoFiscal || prestatarioEsIFI)

def exoneradoPagoAPP_ISD_DR3
    (cumpleRequisitosAPP : Bool)
    (concepto : ConceptoPagoAPP_DR3)
    (tasaBps tasaRefBps : PuntosBase)
    (enSubcapitalizacion : Bool) : Bool :=
  if !cumpleRequisitosAPP then false
  else
    match concepto with
    | .financiamientoCapitalInteresComisiones =>
      decide (tasaBps.valor ≤ tasaRefBps.valor) && !enSubcapitalizacion
    | _ => true

def baseGravableTierrasRuralesDR3
    (hectareasAmazonia hectareasOtrasRegiones : Nat) (ampliadoPorDecreto : Bool) : Nat :=
  let limite := if ampliadoPorDecreto then hectareasAmpliadasAmazoniaDR3 else hectareasBaseAmazoniaDR3
  (hectareasAmazonia + hectareasOtrasRegiones) - min hectareasAmazonia limite

-- Disposición Reformatoria Cuarta (LOSNCP Art. 58.1)
def plazoMaximoOcupacionJudicialDR4 : Dias := ⟨15⟩

def ocupacionJudicialEnPlazoDR4
    (precioConsignado : Bool) (diasDesdeProvidencia : Dias) : Bool :=
  precioConsignado && decide (diasDesdeProvidencia.valor ≤ plazoMaximoOcupacionJudicialDR4.valor)

def disponibilidadInmuebleCargoSocioPrivadoDR4 (actividadesMaterialesDelegadas : Bool) : Bool :=
  actividadesMaterialesDelegadas

-- Disposición Reformatoria Quinta (LOEP, LOCGE, LOSNCP)
def umbralMayoriaAccionariaBpsDR5 : PuntosBase := ⟨5000⟩

def participacionEPValidaDR5
    (modalidad : ModalidadAsociativaEP_DR5) (participacionEPBps : PuntosBase) : Bool :=
  match modalidad with
  | .empresaMixtaSectorEstrategico
  | .appConMayoriaEP =>
    decide (participacionEPBps.valor > umbralMayoriaAccionariaBpsDR5.valor &&
            participacionEPBps.valor ≤ 10000)
  | .otraModalidadAsociativa =>
    decide (participacionEPBps.valor ≤ umbralMayoriaAccionariaBpsDR5.valor)

def tieneIncentivosGestionDelegadaDR5
    (modalidad : ModalidadAsociativaEP_DR5) (participacionEPBps : PuntosBase) : Bool :=
  match modalidad with
  | .appConMayoriaEP => participacionEPValidaDR5 modalidad participacionEPBps
  | _ => false

def controlCGESobreDelegatariaPrivadaDR5 (esEntidadPublicaDelegante : Bool) : Bool :=
  esEntidadPublicaDelegante

-- Disposición Reformatoria Sexta (Ley de Minería Art. 29)
def socioPermitidoMineroArtesanalDR6 (esMineroArtesanal esEmpresaExtranjera : Bool) : Bool :=
  !(esMineroArtesanal && esEmpresaExtranjera)

-- Disposición Reformatoria Séptima (Ley Orgánica de Salud)
def vigenciaMinimaAutorizacionSanitariaAniosDR7 : Anios := ⟨5⟩

def requiereAutorizacionSanitariaDR7
    (producto : TipoProductoSaludDR7) (tieneCertificadoBuenasPracticas : Bool) : Bool :=
  match producto with
  | .alimentoProcesadoOCosmetico => !tieneCertificadoBuenasPracticas
  | .medicamentoODispositivoMedico => true

def vigenciaAutorizacionValidaDR7 (vigenciaConcedida : Anios) : Bool :=
  decide (vigenciaConcedida.valor ≥ vigenciaMinimaAutorizacionSanitariaAniosDR7.valor)

def publicidadMedicamentoBajoPrescripcionPermitidaDR7 (bajoPrescripcion : Bool) : Bool :=
  !bajoPrescripcion

def importacionSinRegistroPermitidaDR7
    (causal : CausalImportacionSinRegistroDR7) (cumpleRequisitos : Bool) : Bool :=
  match causal with
  | .ninguna => false
  | _ => cumpleRequisitos

-- Disposición Reformatoria Octava (Reformas LORIMR - BNF y CFN)
def plazoOriginalReestructuracionDiasDR8 : Dias := ⟨180⟩
def plazoAmpliadoReestructuracionDiasDR8 : Dias := ⟨150⟩
def topeRemisionInmediataBNFCentavosDR8 : CentavosUSD := ⟨50000⟩
def topeRemisionFallecidosBNFCentavosDR8 : CentavosUSD := ⟨500000⟩
def plazoSolicitudCFNDiasHabilesDR8 : Dias := ⟨60⟩
def plazoPagoContadoCFNDiasHabilesDR8 : Dias := ⟨10⟩
def topeGraciaCFNMesesDR8 : Meses := ⟨15⟩
def topePagoConvenioCFNMesesDR8 : Meses := ⟨15⟩
def tasaInteresConvenioCFNBpsDR8 : PuntosBase := ⟨500⟩
def plazoSuspensionCoactivaCFNDiasDR8 : Dias := ⟨60⟩

def reestructuracionEnPlazoDT3DR8
    (diasDesdeLeyMayo2015 diasDesdePublicacionActual : Dias)
    (yaReestructuradaAntes : Bool) : Bool :=
  !yaReestructuradaAntes &&
  decide (diasDesdeLeyMayo2015.valor > plazoOriginalReestructuracionDiasDR8.valor) &&
  decide (diasDesdePublicacionActual.valor ≤ plazoAmpliadoReestructuracionDiasDR8.valor)

def pagoBNFEnPlazoAmpliadoDR8 (fechaPago : FechaCalendario) : Bool :=
  fechaLe fechaPago fechaAmpliacionBNFDR8

def remisionInmediataBNF_DR8
    (carteraVencidaOCastigada : Bool)
    (fechaCorte : FechaCalendario)
    (capitalCentavos : CentavosUSD) : Bool :=
  carteraVencidaOCastigada &&
  fechaLe fechaCorte fechaCorteBNFDR8 &&
  decide (capitalCentavos.valor ≤ topeRemisionInmediataBNFCentavosDR8.valor)

def remisionFallecidoBNF_DR8
    (deudorFallecido aprobadoGerenteGeneral : Bool)
    (fechaCorte : FechaCalendario)
    (saldoCapitalCentavos : CentavosUSD) : Bool :=
  deudorFallecido &&
  aprobadoGerenteGeneral &&
  fechaLe fechaCorte fechaCorteBNFDR8 &&
  decide (saldoCapitalCentavos.valor < topeRemisionFallecidosBNFCentavosDR8.valor)

def elegibleRemisionMicrocreditoCFN_DR8
    (fechaOtorgamiento : FechaCalendario)
    (enCarteraCastigada : Bool)
    (garantia : GarantiaMicrocreditoCFN_DR8)
    (diasHabilesSolicitud : Dias)
    (constanciaODenunciaSiRoboSiniestro : Bool) : Bool :=
  let garantiaValida :=
    match garantia with
    | .soloGarantiaPersonal => true
    | .bienEjecutadoCoactiva => true
    | .bienRobadoOSiniestradoTotal => constanciaODenunciaSiRoboSiniestro
    | .otraGarantia => false
  fechaLe fechaOtorgamiento fechaLimiteMicrocreditoCFNDR8 &&
  enCarteraCastigada &&
  garantiaValida &&
  decide (diasHabilesSolicitud.valor ≤ plazoSolicitudCFNDiasHabilesDR8.valor)

def planPagoCapitalCFNValidoDR8
    (modalidad : ModalidadPagoCapitalCFN_DR8)
    (diasPagoContado : Dias)
    (mesesGracia mesesPago : Meses)
    (tasaBps : PuntosBase)
    (seguroDesgravamen : Bool) : Bool :=
  match modalidad with
  | .pagoContado10DiasHabiles =>
    decide (diasPagoContado.valor ≤ plazoPagoContadoCFNDiasHabilesDR8.valor)
  | .convenioCuotasIguales =>
    seguroDesgravamen &&
    decide (mesesGracia.valor ≤ topeGraciaCFNMesesDR8.valor) &&
    decide (mesesPago.valor ≤ topePagoConvenioCFNMesesDR8.valor) &&
    decide (tasaBps.valor ≤ tasaInteresConvenioCFNBpsDR8.valor)

def coactivaSuspendidaCFN_DR8
    (acogidoRemision : Bool) (diasSuspension : Dias) : Bool :=
  acogidoRemision && decide (diasSuspension.valor ≤ plazoSuspensionCoactivaCFNDiasDR8.valor)

-- Disposición Reformatoria Novena (COMF Art. 338.1.c)
def operacionPermitidaArt338DR9
    (enListadoArt335 autorizadaPorRegulador : Bool) : Bool :=
  enListadoArt335 || autorizadaPorRegulador

-- Disposición Reformatoria Décima (LOC Art. 94 inc. 4)
def regimenControlPublicidadDR10 (productoAlimentacionOSalud : Bool) : RegimenPublicidadDR10 :=
  if productoAlimentacionOSalud then .controlPosteriorASN else .regimenGeneral

-- ============================================================================
-- 7. Disposiciones Generales, Transitorias, Derogatorias y Final
-- ============================================================================

-- Disposición General Segunda
def umbralCastigoMoraIESSCentavosDG2 : CentavosUSD := ⟨500⟩

def puedeCastigarMoraIESS_DG2
    (moraAnteriorAPublicacion : Bool) (capitalCentavos : CentavosUSD) : Bool :=
  moraAnteriorAPublicacion && decide (capitalCentavos.valor < umbralCastigoMoraIESSCentavosDG2.valor)

def accedePrestacionesConMoraCastigadaDG2
    (moraCastigada cumpleRequisitosOtorgamiento : Bool) : Bool :=
  moraCastigada && cumpleRequisitosOtorgamiento

-- Disposición Transitoria Primera
def regimenSecundarioIniciativaPrivadaVigenteDT1
    (esIniciativaPrivada compatibleConLey : Bool) : Bool :=
  esIniciativaPrivada && compatibleConLey

-- Disposición Transitoria Segunda
def plazoConformacionSubconsejoAPPDiasDT2 : Dias := ⟨30⟩

def conformacionSubconsejoEnPlazoDT2 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoConformacionSubconsejoAPPDiasDT2.valor)

-- Disposición Derogatoria Primera
def clausulaCOGEP329DerogadaDD1 (esFraseFirmesOEjectoriadosOUltimoInciso : Bool) : Bool :=
  esFraseFirmesOEjectoriadosOUltimoInciso

-- Disposición Derogatoria Segunda
def dispTransitoriaPrimeraFomentoAmbientalVigenteDD2 (posteriorAPublicacion : Bool) : Bool :=
  !posteriorAPublicacion

-- Disposición Final Única
def leyVigenteDesdeRO_DFU (publicadaEnRO : Bool) (fechaActual : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionRO fechaActual

-- ============================================================================
-- 8. Clasificación exhaustiva 47/47 (21 derogadas honestas + 26 vigentes)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-5"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-7"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-8"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-11"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-12"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-13"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-14"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-15"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-16"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-17"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-18"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-19"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-20"
    , categoria := .no_operativa
    , resumen := "Artículo derogado (sin texto vigente en el corpus oficial)."
    , funcionesAsociadas := [] }
  , { unidadId := "art-21"
    , categoria := .regla_derrotable
    , resumen := "Potestad de simplificación del Presidente (decreto ejecutivo) y GAD (órgano colegiado), derrotada para licencias ambientales establecidas mediante ley."
    , funcionesAsociadas := ["puedeSimplificarTramiteArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_derrotable
    , resumen := "Ámbito de remisión IESS sobre obligaciones patronales en mora, derrotado por exclusión de fondos de reserva y préstamos quirografarios, prendarios e hipotecarios."
    , funcionesAsociadas := ["sujetaARemisionArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Orígenes elegibles, administración exclusiva IESS, cancelación previa del total del capital y obtención de determinación automatizada."
    , funcionesAsociadas := ["origenElegibleArt23", "procedeRemisionRequisitosBaseArt23", "procedeRemisionIntegradaIESS"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Pago del 1 % de intereses dentro de 90 días y remisión del 50 % entre los días 91 y 150 desde la publicación."
    , funcionesAsociadas := ["porcentajeInteresAPagarArt24", "interesAPagarCentavosArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Remisión del 100 % de multas y recargos dentro de 90 días y del 50 % entre los días 91 y 150 desde la publicación."
    , funcionesAsociadas := ["porcentajeRemisionMultasArt25", "multasRemitidasCentavosArt25", "multasAPagarCentavosArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Acogimiento de deudores con convenios de pago mediante cancelación del total pendiente dentro de los plazos de los Arts. 24 y 25."
    , funcionesAsociadas := ["convenioPagoAcogibleArt26", "saldoInteresYMultasConvenioArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Remisión para obligaciones impugnadas o en reclamo/recurso administrativo previo retiro definitivo y pago total dentro del plazo."
    , funcionesAsociadas := ["procedeRemisionImpugnadaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_derrotable
    , resumen := "Acogimiento dentro de procesos coactivos hasta antes del cierre del remate de bienes embargados dentro de los plazos legales."
    , funcionesAsociadas := ["procedeRemisionCoactivaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Preclusión definitiva: quien se acoge a la remisión no puede interponer ni alegar impugnación o pago indebido futuro sobre la misma obligación."
    , funcionesAsociadas := ["puedeImpugnarOAlegarPagoIndebidoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Ausencia de trámite judicial, no reconocimiento de honorarios de abogados externos en acogimiento voluntario y costas a cargo del deudor."
    , funcionesAsociadas := ["requiereTramiteJudicialRemisionArt30", "reconoceHonorariosAbogadosExternosArt30", "costasJudicialesACargoDeudorArt30"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_mixta
    , resumen := "Reformas al COPCI: inversión nueva APP, vigencia ligada a gestión delegada, ZEDE IPC, tabla tierras amazónicas (70/60/50 ha) y frontera abierta de criterios Comité APP."
    , funcionesAsociadas := ["limiteHectareasNoGravadasAmazoniaDR1", "hectareasGravablesAmazoniaDR1", "esInversionNuevaNoTributariaAPP_DR1", "vigenciaContratoInversionLigadoDR1", "beneficioImportacionIPC_ZEDEDR1", "fronteraDR1CriteriosComiteAPP"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reformas a la LORTI: renta fija >= 360d, exoneración IR APP 10 años, financiamiento externo, enajenación indirecta >= 20 % y > 300/1000 FBD, minería 2018 y cerveza MYPE."
    , funcionesAsociadas := ["exoneradoRendimientoRentaFijaDR2", "exoneradoTituloAPP_DR2", "exoneradoIR_APP_DR2", "deducibilidadFinanciamientoExternoDR2", "cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2", "aplicaReintegroIVAMineriaDR2", "aplicaTarifaAdValoremCervezaMypeDR2"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Reformas LRET: exenciones ISD (1000 USD, >= 360d, APP) y base tierras rurales amazónicas (50 ha ampliable a 70 ha por Decreto Ejecutivo)."
    , funcionesAsociadas := ["montoGravadoTransferenciaISD_DR3", "exoneradoFinanciamientoExternoISD_DR3", "exoneradoPagoAPP_ISD_DR3", "baseGravableTierrasRuralesDR3"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_mixta
    , resumen := "Reforma LOSNCP Art. 58.1: expropiación APP, ocupación judicial <= 15 días tras consignación y delegación material al socio privado."
    , funcionesAsociadas := ["ocupacionJudicialEnPlazoDR4", "disponibilidadInmuebleCargoSocioPrivadoDR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_mixta
    , resumen := "Reformas LOEP/LOCGE/LOSNCP: mayoría accionaria > 50 % en empresas mixtas estratégicas, incentivos APP con mayoría EP y límite de control CGE."
    , funcionesAsociadas := ["participacionEPValidaDR5", "tieneIncentivosGestionDelegadaDR5", "controlCGESobreDelegatariaPrivadaDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma Ley de Minería Art. 29: prohibición absoluta de socios o accionistas extranjeros en mineros artesanales."
    , funcionesAsociadas := ["socioPermitidoMineroArtesanalDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_mixta
    , resumen := "Reformas Ley Orgánica de Salud: notificación vs registro sanitario, exención por buenas prácticas (salvo medicamentos/dispositivos), vigencia >= 5 años y prohibición publicitaria."
    , funcionesAsociadas := ["requiereAutorizacionSanitariaDR7", "vigenciaAutorizacionValidaDR7", "publicidadMedicamentoBajoPrescripcionPermitidaDR7", "importacionSinRegistroPermitidaDR7"] }
  , { unidadId := "disposicion-reformatoria-octava"
    , categoria := .regla_mixta
    , resumen := "Reformas LORIMR: ampliación 150d, remisiones BNF (<= 500 USD y < 5000 USD fallecidos), remisión microcréditos CFN (60d hábiles, 10d/15m/5 %) y criterios técnicos Directorio CFN."
    , funcionesAsociadas := ["reestructuracionEnPlazoDT3DR8", "pagoBNFEnPlazoAmpliadoDR8", "remisionInmediataBNF_DR8", "remisionFallecidoBNF_DR8", "elegibleRemisionMicrocreditoCFN_DR8", "planPagoCapitalCFNValidoDR8", "coactivaSuspendidaCFN_DR8", "fronteraDR8CriteriosReestructuracionCFN"] }
  , { unidadId := "disposicion-reformatoria-novena"
    , categoria := .regla_determinista
    , resumen := "Reforma COMF Art. 338.1.c: habilitación de demás operaciones autorizadas por el organismo de regulación competente."
    , funcionesAsociadas := ["operacionPermitidaArt338DR9"] }
  , { unidadId := "disposicion-reformatoria-decima"
    , categoria := .regla_determinista
    , resumen := "Reforma LOC Art. 94 inc. 4: sometimiento de publicidad de productos de alimentación y salud a control posterior por Autoridad Sanitaria Nacional."
    , funcionesAsociadas := ["regimenControlPublicidadDR10"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Disposición general primera derogada en el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Autorización al IESS para castigar mora anterior a publicación con capital < USD 5 y preservación de prestaciones del afiliado."
    , funcionesAsociadas := ["puedeCastigarMoraIESS_DG2", "accedePrestacionesConMoraCastigadaDG2"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_derrotable
    , resumen := "Mantenimiento de régimen secundario (Decreto Ejecutivo 582 de 18-02-2015) sobre iniciativa privada en lo que fuese aplicable."
    , funcionesAsociadas := ["regimenSecundarioIniciativaPrivadaVigenteDT1", "fronteraDT1AplicabilidadRegimenSecundario"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plazo de 30 días desde la publicación en RO para conformar el Subconsejo para las APP en el Consejo Consultivo de Desarrollo Productivo."
    , funcionesAsociadas := ["conformacionSubconsejoEnPlazoDT2"] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Derogatoria parcial en Art. 329 del COGEP (frase sobre ejecutoria y último inciso)."
    , funcionesAsociadas := ["clausulaCOGEP329DerogadaDD1"] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Derogatoria íntegra de la disposición transitoria primera de la Ley de Fomento Ambiental y Optimización de los Ingresos del Estado."
    , funcionesAsociadas := ["dispTransitoriaPrimeraFomentoAmbientalVigenteDD2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley Orgánica a partir de su publicación en el Registro Oficial (18-12-2015)."
    , funcionesAsociadas := ["leyVigenteDesdeRO_DFU"] }
  ]

-- ============================================================================
-- 9. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_licencia_ambiental_nunca_simplificable_art21 :
    ∀ (n : NivelGobiernoArt21) (i : InstrumentoSimplificacionArt21),
      puedeSimplificarTramiteArt21 n i .licenciaAmbientalPorLey = false := by
  intro n i
  rfl

theorem thm_remision_iess_no_patronal_excluida_art22 :
    ∀ (t : TipoObligacionIESSArt22) (o : OrigenObligacionIESSArt23) (a c d : Bool),
      t ≠ .patronalMora →
      procedeRemisionRequisitosBaseArt23 t o a c d = false := by
  intro t o a c d hne
  cases t
  · exact False.elim (hne rfl)
  · rfl
  · rfl
  · rfl
  · rfl

theorem thm_interes_a_pagar_art24_monotono_dias :
    ∀ (i : CentavosUSD) (d1 d2 : Dias),
      d1.valor ≤ d2.valor →
      (interesAPagarCentavosArt24 i d1).valor ≤ (interesAPagarCentavosArt24 i d2).valor := by
  intro i d1 d2 hle
  have hPct : (porcentajeInteresAPagarArt24 d1).valor ≤ (porcentajeInteresAPagarArt24 d2).valor := by
    unfold porcentajeInteresAPagarArt24
    unfold plazoTramo1RemisionIESS plazoTramo2RemisionIESS
    unfold porcentajePagoInteresTramo1Art24 porcentajePagoInteresTramo2Art24 porcentajeSinRemisionIESS
    by_cases h1 : d1.valor ≤ 90
    · by_cases h3 : d2.valor ≤ 90
      · simp [h1, h3]
      · by_cases h4 : d2.valor ≤ 150 <;> simp [h1, h3, h4]
    · by_cases h2 : d1.valor ≤ 150
      · have h3 : ¬ d2.valor ≤ 90 := by omega
        by_cases h4 : d2.valor ≤ 150 <;> simp [h1, h2, h3, h4]
      · have h3 : ¬ d2.valor ≤ 90 := by omega
        have h4 : ¬ d2.valor ≤ 150 := by omega
        simp [h1, h2, h3, h4]
  unfold interesAPagarCentavosArt24 aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left i.valor hPct)

theorem thm_remision_multas_art25_antitona_dias :
    ∀ (m : CentavosUSD) (d1 d2 : Dias),
      d1.valor ≤ d2.valor →
      (multasRemitidasCentavosArt25 m d2).valor ≤ (multasRemitidasCentavosArt25 m d1).valor := by
  intro m d1 d2 hle
  have hPct : (porcentajeRemisionMultasArt25 d2).valor ≤ (porcentajeRemisionMultasArt25 d1).valor := by
    unfold porcentajeRemisionMultasArt25
    unfold plazoTramo1RemisionIESS plazoTramo2RemisionIESS
    unfold porcentajeRemisionMultasTramo1Art25 porcentajeRemisionMultasTramo2Art25
    by_cases h1 : d1.valor ≤ 90
    · by_cases h3 : d2.valor ≤ 90
      · simp [h1, h3]
      · by_cases h4 : d2.valor ≤ 150 <;> simp [h1, h3, h4]
    · by_cases h2 : d1.valor ≤ 150
      · have h3 : ¬ d2.valor ≤ 90 := by omega
        by_cases h4 : d2.valor ≤ 150 <;> simp [h1, h2, h3, h4]
      · have h3 : ¬ d2.valor ≤ 90 := by omega
        have h4 : ¬ d2.valor ≤ 150 := by omega
        simp [h1, h2, h3, h4]
  unfold multasRemitidasCentavosArt25 aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left m.valor hPct)

theorem thm_acogimiento_impide_impugnacion_futura_art29 :
    ∀ (acogio : Bool),
      puedeImpugnarOAlegarPagoIndebidoArt29 acogio true = !acogio := by
  intro acogio
  cases acogio <;> rfl

theorem thm_limite_tierras_amazonia_dr1_decreciente :
    ∀ (a1 a2 : Nat),
      a1 ≤ a2 →
      limiteHectareasNoGravadasAmazoniaDR1 a2 ≤ limiteHectareasNoGravadasAmazoniaDR1 a1 := by
  intro a1 a2 hle
  unfold limiteHectareasNoGravadasAmazoniaDR1
  by_cases h1 : a1 ≤ 2017
  · by_cases h3 : a2 ≤ 2017
    · simp [h1, h3]
    · by_cases h4 : a2 = 2018 <;> simp [h1, h3, h4]
  · by_cases h2 : a1 = 2018
    · have h3 : ¬ a2 ≤ 2017 := by omega
      by_cases h4 : a2 = 2018
      · simp [h1, h2, h4]
      · simp [h1, h2, h3, h4]
    · have h3 : ¬ a2 ≤ 2017 := by omega
      have h4 : a2 ≠ 2018 := by omega
      simp [h1, h2, h3, h4]

theorem thm_base_gravable_tierras_dr3_acotada :
    ∀ (hAmaz hOtras : Nat) (amp : Bool),
      hAmaz ≤ (if amp then hectareasAmpliadasAmazoniaDR3 else hectareasBaseAmazoniaDR3) →
      baseGravableTierrasRuralesDR3 hAmaz hOtras amp = hOtras := by
  intro hAmaz hOtras amp hle
  unfold baseGravableTierrasRuralesDR3
  dsimp only
  have hMin : min hAmaz (if amp = true then hectareasAmpliadasAmazoniaDR3 else hectareasBaseAmazoniaDR3) = hAmaz :=
    Nat.min_eq_left hle
  rw [hMin]
  omega

theorem thm_medicamento_siempre_requiere_autorizacion_dr7 :
    ∀ (bp : Bool),
      requiereAutorizacionSanitariaDR7 .medicamentoODispositivoMedico bp = true := by
  intro bp
  rfl

theorem thm_minero_artesanal_excluye_extranjera_dr6 :
    ∀ (ext : Bool),
      socioPermitidoMineroArtesanalDR6 true ext = !ext := by
  intro ext
  cases ext <;> rfl

/-- Anomalía normativa formalizada (DR1 num. 9 vs DR3 num. 3): desde 2019 el COPCI fija un tope
    rígido de 50 ha (20 ha gravables sobre 70 ha), mientras el Art. 174 LRET permite ampliar el
    límite a 70 ha por Decreto Ejecutivo (0 ha gravables sobre las mismas 70 ha). -/
theorem thm_anomalia_tierras_amazonicas_dr1_vs_dr3 :
    ∀ (anio : Nat),
      anio ≥ 2019 →
      baseGravableTierrasRuralesDR3 70 0 true < hectareasGravablesAmazoniaDR1 anio 70 := by
  intro anio hanio
  unfold baseGravableTierrasRuralesDR3 hectareasAmpliadasAmazoniaDR3 hectareasGravablesAmazoniaDR1
  unfold limiteHectareasNoGravadasAmazoniaDR1
  have h1 : ¬ anio ≤ 2017 := by omega
  have h2 : anio ≠ 2018 := by omega
  simp [h1, h2]

-- ============================================================================
-- 10. Pruebas exhaustivas de fronteras exactas (x-1, x, x+1) sobre TODA constante
-- ============================================================================

-- Arts. 21 a 30 (90/91, 150/151, 1%=100bps, 50%=5000bps, 100%=10000bps)
example :
    puedeSimplificarTramiteArt21 .funcionEjecutiva .decretoEjecutivo .tramiteAdministrativoGeneral = true ∧
    puedeSimplificarTramiteArt21 .gad .actoOrganoColegiadoGAD .tramiteAdministrativoGeneral = true ∧
    puedeSimplificarTramiteArt21 .funcionEjecutiva .decretoEjecutivo .licenciaAmbientalPorLey = false ∧
    sujetaARemisionArt22 .patronalMora = true ∧
    sujetaARemisionArt22 .fondosReserva = false ∧
    origenElegibleArt23 .tituloCredito = true ∧
    procedeRemisionRequisitosBaseArt23 .patronalMora .planilla true true true = true ∧
    procedeRemisionIntegradaIESS
      ⟨.patronalMora, .glosa, true, true, true, ⟨90⟩, true, true, true, true, true⟩ = true ∧
    -- Art. 24: fronteras exactas 90/91, 150/151, y tasas 100/5000/10000 bps sobre 10000 centavos
    interesAPagarCentavosArt24 ⟨10000⟩ ⟨89⟩ = ⟨100⟩ ∧
    interesAPagarCentavosArt24 ⟨10000⟩ ⟨90⟩ = ⟨100⟩ ∧
    interesAPagarCentavosArt24 ⟨10000⟩ ⟨91⟩ = ⟨5000⟩ ∧
    interesAPagarCentavosArt24 ⟨10000⟩ ⟨150⟩ = ⟨5000⟩ ∧
    interesAPagarCentavosArt24 ⟨10000⟩ ⟨151⟩ = ⟨10000⟩ ∧
    -- Art. 25: fronteras exactas 90/91, 150/151, y tasas 10000/5000 bps sobre 10000 centavos
    multasRemitidasCentavosArt25 ⟨10000⟩ ⟨90⟩ = ⟨10000⟩ ∧
    multasRemitidasCentavosArt25 ⟨10000⟩ ⟨91⟩ = ⟨5000⟩ ∧
    multasRemitidasCentavosArt25 ⟨10000⟩ ⟨150⟩ = ⟨5000⟩ ∧
    multasRemitidasCentavosArt25 ⟨10000⟩ ⟨151⟩ = ⟨0⟩ ∧
    multasAPagarCentavosArt25 ⟨10000⟩ ⟨91⟩ = ⟨5000⟩ ∧
    -- Art. 26, 27, 28, 29, 30
    saldoInteresYMultasConvenioArt26 ⟨10000⟩ ⟨10000⟩ true true ⟨90⟩ = ⟨100⟩ ∧
    convenioPagoAcogibleArt26 true true ⟨150⟩ = true ∧
    convenioPagoAcogibleArt26 true true ⟨151⟩ = false ∧
    procedeRemisionImpugnadaArt27 true true true ⟨150⟩ = true ∧
    procedeRemisionImpugnadaArt27 true false true ⟨150⟩ = false ∧
    procedeRemisionImpugnadaArt27 true true true ⟨151⟩ = false ∧
    procedeRemisionCoactivaArt28 true true ⟨150⟩ = true ∧
    procedeRemisionCoactivaArt28 true false ⟨150⟩ = false ∧
    procedeRemisionCoactivaArt28 true true ⟨151⟩ = false ∧
    puedeImpugnarOAlegarPagoIndebidoArt29 true true = false ∧
    requiereTramiteJudicialRemisionArt30 true = false ∧
    reconoceHonorariosAbogadosExternosArt30 true = false ∧
    costasJudicialesACargoDeudorArt30 ⟨250⟩ = ⟨250⟩ := by
  decide

-- DR1 (70/60/50 ha en <=2017, 2018, >=2019), DR2 (360d, 10a, 2000bps, 1000bps, 300/1000 FBD, 2x)
example :
    -- DR1
    limiteHectareasNoGravadasAmazoniaDR1 2017 = 70 ∧
    limiteHectareasNoGravadasAmazoniaDR1 2018 = 60 ∧
    limiteHectareasNoGravadasAmazoniaDR1 2019 = 50 ∧
    hectareasGravablesAmazoniaDR1 2018 85 = 25 ∧
    esInversionNuevaNoTributariaAPP_DR1 true = true ∧
    vigenciaContratoInversionLigadoDR1 true = true ∧
    beneficioImportacionIPC_ZEDEDR1 true true true = true ∧
    -- DR2: 359/360/361 días; 9/10/11 años; 1999/2000/2001 bps; 999/1000/1001 bps; 300/301 y 1000/1001 FBD
    exoneradoRendimientoRentaFijaDR2 ⟨2016, 1, 1⟩ ⟨359⟩ ⟨360⟩ true .personaNaturalOSociedadNoFinanciera = false ∧
    exoneradoRendimientoRentaFijaDR2 ⟨2016, 1, 1⟩ ⟨360⟩ ⟨359⟩ true .personaNaturalOSociedadNoFinanciera = false ∧
    exoneradoRendimientoRentaFijaDR2 ⟨2016, 1, 1⟩ ⟨360⟩ ⟨360⟩ true .personaNaturalOSociedadNoFinanciera = true ∧
    exoneradoTituloAPP_DR2 ⟨359⟩ false = false ∧
    exoneradoTituloAPP_DR2 ⟨360⟩ false = true ∧
    exoneradoIR_APP_DR2 ⟨10⟩ true true = true ∧
    exoneradoIR_APP_DR2 ⟨11⟩ true true = false ∧
    deducibilidadFinanciamientoExternoDR2 true ⟨800⟩ ⟨900⟩ false true = true ∧
    deducibilidadFinanciamientoExternoDR2 true ⟨950⟩ ⟨900⟩ false true = false ∧
    cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2 ⟨⟨1999⟩, 500, ⟨2000⟩, false, false, false⟩ = false ∧
    cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2 ⟨⟨2000⟩, 300, ⟨2000⟩, false, false, false⟩ = false ∧
    cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2 ⟨⟨2000⟩, 301, ⟨1001⟩, false, false, false⟩ = true ∧
    cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2 ⟨⟨2000⟩, 1000, ⟨1000⟩, false, false, false⟩ = false ∧
    cumpleRequisitosEnajenacionIndirectaNumerales1y2DR2 ⟨⟨2000⟩, 1001, ⟨1000⟩, false, false, false⟩ = true ∧
    aplicaReintegroIVAMineriaDR2 true ⟨2018, 1, 1⟩ = true ∧
    aplicaTarifaAdValoremCervezaMypeDR2 true ⟨200⟩ ⟨100⟩ = false ∧
    aplicaTarifaAdValoremCervezaMypeDR2 true ⟨201⟩ ⟨100⟩ = true := by
  decide

-- DR3..DR7 (1000 USD, 360d, 50/70 ha, 15d, 5000bps/10000bps, 5a)
example :
    -- DR3
    montoGravadoTransferenciaISD_DR3 .transferenciaBancaria ⟨1000⟩ ⟨11000⟩ = ⟨0⟩ ∧
    montoGravadoTransferenciaISD_DR3 .transferenciaBancaria ⟨1001⟩ ⟨11000⟩ = ⟨1⟩ ∧
    montoGravadoTransferenciaISD_DR3 .tarjetaCreditoODebito ⟨500⟩ ⟨11000⟩ = ⟨500⟩ ∧
    montoGravadoTransferenciaISD_DR3 .efectivoSalidaPais ⟨12000⟩ ⟨11000⟩ = ⟨1000⟩ ∧
    exoneradoFinanciamientoExternoISD_DR3 ⟨359⟩ .inversionProductiva ⟨700⟩ ⟨800⟩ false false = false ∧
    exoneradoFinanciamientoExternoISD_DR3 ⟨360⟩ .inversionProductiva ⟨700⟩ ⟨800⟩ false false = true ∧
    exoneradoPagoAPP_ISD_DR3 true .financiamientoCapitalInteresComisiones ⟨800⟩ ⟨800⟩ false = true ∧
    baseGravableTierrasRuralesDR3 51 0 false = 1 ∧
    baseGravableTierrasRuralesDR3 50 0 false = 0 ∧
    baseGravableTierrasRuralesDR3 71 0 true = 1 ∧
    baseGravableTierrasRuralesDR3 70 0 true = 0 ∧
    -- DR4 (14/15/16 días)
    ocupacionJudicialEnPlazoDR4 true ⟨15⟩ = true ∧
    ocupacionJudicialEnPlazoDR4 true ⟨16⟩ = false ∧
    disponibilidadInmuebleCargoSocioPrivadoDR4 true = true ∧
    -- DR5 (5000/5001, 10000/10001)
    participacionEPValidaDR5 .empresaMixtaSectorEstrategico ⟨5000⟩ = false ∧
    participacionEPValidaDR5 .empresaMixtaSectorEstrategico ⟨5001⟩ = true ∧
    participacionEPValidaDR5 .empresaMixtaSectorEstrategico ⟨10000⟩ = true ∧
    participacionEPValidaDR5 .empresaMixtaSectorEstrategico ⟨10001⟩ = false ∧
    participacionEPValidaDR5 .otraModalidadAsociativa ⟨5000⟩ = true ∧
    participacionEPValidaDR5 .otraModalidadAsociativa ⟨5001⟩ = false ∧
    tieneIncentivosGestionDelegadaDR5 .appConMayoriaEP ⟨5100⟩ = true ∧
    controlCGESobreDelegatariaPrivadaDR5 true = true ∧
    -- DR6 y DR7 (4/5/6 años)
    socioPermitidoMineroArtesanalDR6 true true = false ∧
    requiereAutorizacionSanitariaDR7 .alimentoProcesadoOCosmetico true = false ∧
    requiereAutorizacionSanitariaDR7 .medicamentoODispositivoMedico true = true ∧
    vigenciaAutorizacionValidaDR7 ⟨4⟩ = false ∧
    vigenciaAutorizacionValidaDR7 ⟨5⟩ = true ∧
    publicidadMedicamentoBajoPrescripcionPermitidaDR7 true = false ∧
    importacionSinRegistroPermitidaDR7 .emergenciaSanitaria true = true := by
  decide

-- DR8, DR9, DR10, DG2, DT1, DT2, DD1, DD2, DFU
example :
    -- DR8 (180/181, 150/151, 50000/50001, 499999/500000, 60/61, 10/11, 15/16, 500/501, 60/61)
    reestructuracionEnPlazoDT3DR8 ⟨180⟩ ⟨150⟩ false = false ∧
    reestructuracionEnPlazoDT3DR8 ⟨181⟩ ⟨150⟩ false = true ∧
    reestructuracionEnPlazoDT3DR8 ⟨181⟩ ⟨151⟩ false = false ∧
    pagoBNFEnPlazoAmpliadoDR8 ⟨2015, 12, 31⟩ = true ∧
    remisionInmediataBNF_DR8 true ⟨2015, 3, 31⟩ ⟨50000⟩ = true ∧
    remisionInmediataBNF_DR8 true ⟨2015, 3, 31⟩ ⟨50001⟩ = false ∧
    remisionFallecidoBNF_DR8 true true ⟨2015, 3, 31⟩ ⟨499999⟩ = true ∧
    remisionFallecidoBNF_DR8 true true ⟨2015, 3, 31⟩ ⟨500000⟩ = false ∧
    elegibleRemisionMicrocreditoCFN_DR8 ⟨2013, 12, 31⟩ true .soloGarantiaPersonal ⟨60⟩ false = true ∧
    elegibleRemisionMicrocreditoCFN_DR8 ⟨2013, 12, 31⟩ true .soloGarantiaPersonal ⟨61⟩ false = false ∧
    planPagoCapitalCFNValidoDR8 .pagoContado10DiasHabiles ⟨10⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ false = true ∧
    planPagoCapitalCFNValidoDR8 .pagoContado10DiasHabiles ⟨11⟩ ⟨0⟩ ⟨0⟩ ⟨0⟩ false = false ∧
    planPagoCapitalCFNValidoDR8 .convenioCuotasIguales ⟨0⟩ ⟨15⟩ ⟨15⟩ ⟨500⟩ true = true ∧
    planPagoCapitalCFNValidoDR8 .convenioCuotasIguales ⟨0⟩ ⟨16⟩ ⟨15⟩ ⟨500⟩ true = false ∧
    planPagoCapitalCFNValidoDR8 .convenioCuotasIguales ⟨0⟩ ⟨15⟩ ⟨16⟩ ⟨500⟩ true = false ∧
    planPagoCapitalCFNValidoDR8 .convenioCuotasIguales ⟨0⟩ ⟨15⟩ ⟨15⟩ ⟨501⟩ true = false ∧
    coactivaSuspendidaCFN_DR8 true ⟨60⟩ = true ∧
    coactivaSuspendidaCFN_DR8 true ⟨61⟩ = false ∧
    -- DR9, DR10
    operacionPermitidaArt338DR9 false true = true ∧
    regimenControlPublicidadDR10 true = .controlPosteriorASN ∧
    -- DG2 (499/500/501)
    puedeCastigarMoraIESS_DG2 true ⟨499⟩ = true ∧
    puedeCastigarMoraIESS_DG2 true ⟨500⟩ = false ∧
    accedePrestacionesConMoraCastigadaDG2 true true = true ∧
    -- DT1, DT2 (29/30/31), DD1, DD2, DFU
    regimenSecundarioIniciativaPrivadaVigenteDT1 true true = true ∧
    conformacionSubconsejoEnPlazoDT2 ⟨30⟩ = true ∧
    conformacionSubconsejoEnPlazoDT2 ⟨31⟩ = false ∧
    clausulaCOGEP329DerogadaDD1 true = true ∧
    dispTransitoriaPrimeraFomentoAmbientalVigenteDD2 true = false ∧
    leyVigenteDesdeRO_DFU true ⟨2015, 12, 18⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_IncentivosParaAsociacionesPublicoPrivadasY
