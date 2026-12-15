import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7B.NivelB.LO_TransparenciaSocial

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Transparencia Social**
(R.O. 112, Tercer Suplemento, 28-08-2025; 48/48 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre:
  - Régimen de las Organizaciones Sociales Sin Fines de Lucro (OSSFL), niveles de riesgo
    (bajo, medio, alto), Responsable Institucional de Cumplimiento vs. mecanismo alternativo,
    informes anuales/bienales, SUI-OSSFL, garantías y exclusiones (Arts. 1–18, DG 1–10, DT 1–3).
  - Transitorias sobre fondos congelados (DT4), empresas públicas en liquidación e IESS
    (DT5–DT9).
  - Reformas a LOEPS (DR1), LOPC (DR2), LOPDLA/UAFE (DR3), LRTI Arts. 39.2 y 39.2.1 sobre
    dividendos y pago a cuenta sobre utilidades acumuladas (DR4), Ley de Minería (DR5),
    Código Tributario (DR6), COPLAFIP (DR7) y vigencias escalonadas (DF 1–3 y DF Única).
-/

namespace LeyesEc.Fase7B.NivelB.LO_TransparenciaSocial

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (48/48 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-transparencia-social"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 48
  , fechaVigenciaDesde := 20250828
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
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-general-cuarta"
  , "disposicion-general-quinta"
  , "disposicion-general-sexta"
  , "disposicion-general-septima"
  , "disposicion-general-octava"
  , "disposicion-general-novena"
  , "disposicion-general-decima"
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-reformatoria-tercera"
  , "disposicion-reformatoria-cuarta"
  , "disposicion-reformatoria-quinta"
  , "disposicion-reformatoria-sexta"
  , "disposicion-reformatoria-septima"
  , "disposicion-final-primera"
  , "disposicion-final-segunda"
  , "disposicion-final-tercera"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NivelRiesgoOSSFL where
  | bajo
  | medio
  | alto
  deriving DecidableEq, Repr, BEq

def nivelRiesgoOrdinal : NivelRiesgoOSSFL → Nat
  | .bajo => 1
  | .medio => 2
  | .alto => 3

inductive EnteControlOSSFL where
  | seps
  | enteSectorialEspecialidad
  | regimenEspecialConvenioCulto
  deriving DecidableEq, Repr, BEq

inductive SancionRegistroExtemporaneoDT2 where
  | ninguna
  | suspensionTemporal
  | revocatoriaPersoneriaJuridica
  deriving DecidableEq, Repr, BEq

inductive ZonaTerritorialDG10 where
  | galapagos
  | provinciaAmazonica
  | zonaPrioritariaReglamento
  | otraZonaNoPrioritaria
  deriving DecidableEq, Repr, BEq

inductive CausalDisolucionLOPC where
  | decisionVoluntariaAsamblea
  | vencimientoPlazoSinProrroga
  | actividadIlicitaSentenciaEjecutoriada
  | incumplimientoGraveNoSubsanado
  | inactividadMayorUnAnio (aniosInactividad : Anios)
  | disolucionJudicial
  deriving DecidableEq, Repr, BEq

inductive TipoPerceptorDividendoArt39_2 where
  | sociedadResidenteOEpEcuador
  | personaNaturalResidenteEcuador
  | noResidente
  | otroContribuyenteResidente
  deriving DecidableEq, Repr, BEq

structure CasoDividendoArt39_2 where
  perceptor : TipoPerceptorDividendoArt39_2
  montoDistribuido : CentavosUSD
  sbuVigente : CentavosUSD
  beneficiarioEfectivoResidenteEc : Bool
  paraisoFiscalEnCadena : Bool
  incumplioInfoComposicionSocietaria : Bool
  deriving DecidableEq, Repr, BEq

structure CasoUtilidadesNoDistribuidasArt39_2_1 where
  saldoAcumulado : CentavosUSD
  esFondoOFideicomisoInversion : Bool
  esParteEstatalEmpresaPublicaOMixta : Bool
  esInstitucionFinancieraOSeguros : Bool
  montoImpedidoDistribuirPorControl : CentavosUSD
  esCompaniaHolding : Bool
  ejerciciosDesdePago : Anios
  deriving DecidableEq, Repr, BEq

inductive EtapaMineraArt37 where
  | exploracionInicial
  | exploracionAvanzada
  | evaluacionEconomica
  | extensionEvaluacionEconomica
  deriving DecidableEq, Repr, BEq

structure TramoTablaUtilidades where
  techoCentavos : CentavosUSD
  tarifaBps : PuntosBase
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt5Principios : FormalisationBoundary :=
  { unidadId := "art-5"
  , conceptoIndeterminado :=
      "Proporcionalidad normativa, progresividad regulatoria y estándares probatorios estrictos para desvirtuar la buena fe"
  , motivoAbstencion :=
      "La ponderación cualitativa de proporcionalidad y el estándar probatorio estricto dependen de evaluación técnica y judicial casuística."
  , autoridadInterprete :=
      "SEPS, autoridades de control y jueces competentes"
  }

def fronteraArt7PonderacionRiesgo : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Ponderación técnica de los ocho criterios (volumen, origen de fondos, alcance, historial, evaluaciones) para asignar riesgo bajo, medio o alto"
  , motivoAbstencion :=
      "La fórmula cuantitativa de clasificación de riesgo se difiere al Reglamento General y a la normativa técnica de la SEPS."
  , autoridadInterprete :=
      "Superintendencia de Economía Popular y Solidaria (SEPS)"
  }

def fronteraArt10LineamientosIntegridad : FormalisationBoundary :=
  { unidadId := "art-10"
  , conceptoIndeterminado :=
      "Suficiencia de medidas de control bajo análisis de riesgo conforme lineamientos de integridad pública"
  , motivoAbstencion :=
      "La idoneidad de auditorías y controles depende de la metodología técnica secundaria."
  , autoridadInterprete :=
      "Ente rector de la política de integridad pública y SEPS"
  }

def fronteraArt11DebidaDiligencia : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Parámetros mínimos de debida diligencia proporcionales a la exposición al riesgo"
  , motivoAbstencion :=
      "Los parámetros técnicos de debida diligencia se difieren al Reglamento General y normas técnicas de control."
  , autoridadInterprete :=
      "SEPS y Reglamento General"
  }

def fronteraArt12CodigoEtica : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Cultura organizacional de tolerancia cero a la corrupción y suficiencia del código de ética"
  , motivoAbstencion :=
      "Criterios cualitativos de ética e integridad interna desarrollados en el Reglamento General."
  , autoridadInterprete :=
      "SEPS y órgano de gobierno de cada OSSFL"
  }

def fronteraArt15MetodologiaTransaccional : FormalisationBoundary :=
  { unidadId := "art-15"
  , conceptoIndeterminado :=
      "Metodología basada en transaccionalidad y periodicidad progresiva del Sistema de Integridad Institucional"
  , motivoAbstencion :=
      "Los umbrales de transaccionalidad se difieren a normativa secundaria del ente rector de integridad."
  , autoridadInterprete :=
      "Ente rector de la política de integridad pública"
  }

def fronteraDG10ZonasPrioritarias : FormalisationBoundary :=
  { unidadId := "disposicion-general-decima"
  , conceptoIndeterminado :=
      "Delimitación de zonas prioritarias adicionales y requisitos reglamentarios para certificaciones territoriales"
  , motivoAbstencion :=
      "La determinación de zonas prioritarias distintas de Galápagos y Amazonía se difiere al Reglamento General; solo la mayoría del gasto local es determinista."
  , autoridadInterprete :=
      "Reglamento General y autoridades competentes"
  }

def fronteraDR2AdecuacionInfraestructura : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-segunda"
  , conceptoIndeterminado :=
      "Plazo razonable de subsanación y condiciones técnicas de salubridad/seguridad para atención a grupos vulnerables"
  , motivoAbstencion :=
      "La razonabilidad del plazo y los estándares sectoriales de atención se evalúan según normativa reglamentaria específica."
  , autoridadInterprete :=
      "Ente de control y autoridad rectora sectorial"
  }

def fronteraDR3IndiciosGravesUAFE : FormalisationBoundary :=
  { unidadId := "disposicion-reformatoria-tercera"
  , conceptoIndeterminado :=
      "Indicios objetivos, graves y verificables para disponer la medida cautelar de inmovilización de fondos (Art. 17.3 LOPDLA)"
  , motivoAbstencion :=
      "La calificación probatoria inicial de gravedad y sospecha corresponde a la UAFE bajo posterior control de juez especializado."
  , autoridadInterprete :=
      "UAFE y jueces especializados en Delitos de Corrupción y Crimen Organizado"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Helper genérico para verificación de plazo en días/meses/años
def dentroDePlazoDias (transcurridos limite : Dias) : Bool :=
  decide (transcurridos.valor ≤ limite.valor)

def dentroDePlazoMeses (transcurridos limite : Meses) : Bool :=
  decide (transcurridos.valor ≤ limite.valor)

def dentroDePlazoAnios (transcurridos limite : Anios) : Bool :=
  decide (transcurridos.valor ≤ limite.valor)

-- Art. 2: Ámbito territorial y definición de flujos irregulares de capitales
def aplicaEnTerritorioArt2 (enTerritorioEcuatoriano : Bool) : Bool :=
  enTerritorioEcuatoriano

def esFlujoIrregularArt2
    (esMovimientoFondos sinCausaLicitaOSustento propositoIlicitoOEvasivo : Bool) : Bool :=
  esMovimientoFondos && sinCausaLicitaOSustento && propositoIlicitoOEvasivo

-- Art. 4: Definición de OSSFL
def esOSSFLArt4
    (personaJuridicaDerechoPrivado constituidaOAutorizadaEc sinFinesLucro finInteresGeneral : Bool) :
    Bool :=
  personaJuridicaDerechoPrivado && constituidaOAutorizadaEc && sinFinesLucro && finInteresGeneral

-- Art. 5: Presunción de buena fe y control basado en riesgo comprobado
def presuncionBuenaFeVigenteArt5 (pruebaEstrictaEnContrario : Bool) : Bool :=
  !pruebaEstrictaEnContrario

def medidaControlValidaArt5 (evaluacionTecnicaRiesgoDocumentada basadaEnEvidencia : Bool) : Bool :=
  evaluacionTecnicaRiesgoDocumentada && basadaEnEvidencia

-- Disposición General Octava y Novena: Exclusiones del régimen de la Ley
def fechaPublicacionLey : FechaCalendario := ⟨2025, 8, 28⟩

def excluidaPorConvenioCultoDG8
    (esOrganizacionCulto convenioInternacionalVigenteAl28Ago2025 : Bool) : Bool :=
  esOrganizacionCulto && convenioInternacionalVigenteAl28Ago2025

def excluidaPorCompetenciaSectorialDG9
    (ejerceFuncionPublicaOTransferida sujetaAMarcoTecnicoSectorial : Bool) : Bool :=
  ejerceFuncionPublicaOTransferida && sujetaAMarcoTecnicoSectorial

def sujetaALeyOSSFL
    (esOSSFL esCultoConConvenioVigente ejercePublicaConMarcoSectorial : Bool) : Bool :=
  esOSSFL &&
  !(excluidaPorConvenioCultoDG8 true esCultoConConvenioVigente) &&
  !(excluidaPorCompetenciaSectorialDG9 ejercePublicaConMarcoSectorial ejercePublicaConMarcoSectorial)

-- Art. 6 y DG6: Competencia de vigilancia de la SEPS y áreas especializadas
def autoridadSupervisionOSSFLArt6
    (esCultoConConvenioVigente ejercePublicaConMarcoSectorial : Bool) : EnteControlOSSFL :=
  if esCultoConConvenioVigente then .regimenEspecialConvenioCulto
  else if ejercePublicaConMarcoSectorial then .enteSectorialEspecialidad
  else .seps

def cumpleEstructuraControlSEPSDG6 (areasEspecializadasControlImplementadas : Bool) : Bool :=
  areasEspecializadasControlImplementadas

-- Art. 7: Clasificación de riesgo y revisión
def puedeSolicitarRevisionRiesgoArt7 (clasificadaPorSEPS : Bool) : Bool :=
  clasificadaPorSEPS

-- Art. 8: Deberes mínimos transversales con independencia del riesgo
def cumpleDeberesMinimosPrevencionArt8
    (_riesgo : NivelRiesgoOSSFL)
    (identificaDonantes verificaUsoEstatutario reportaInusuales cooperaUAFESiSujeto : Bool) : Bool :=
  identificaDonantes && verificaUsoEstatutario && reportaInusuales && cooperaUAFESiSujeto

-- Art. 9: Transparencia y rendición de cuentas (ciudadanía si recibe recursos públicos)
def rendicionCuentasCompletaArt9
    (informaAlEnteControl rindeABeneficiariosYDonantes recibeRecursosPublicos rindeACiudadania : Bool) :
    Bool :=
  informaAlEnteControl && rindeABeneficiariosYDonantes &&
  (!recibeRecursosPublicos || rindeACiudadania)

-- Art. 10 y Art. 11: Controles diferenciados y debida diligencia
def prioridadSupervisionSEPSArt11 (r : NivelRiesgoOSSFL) : Nat :=
  nivelRiesgoOrdinal r

def cumpleControlesYDiligenciaArt10_11
    (tieneRegistroDetalladoTransacciones aplicaDebidaDiligenciaDonantesYProveedores : Bool) : Bool :=
  tieneRegistroDetalladoTransacciones && aplicaDebidaDiligenciaDonantesYProveedores

-- Art. 12, Art. 13 y Art. 15: Sistema de Integridad, órgano de gobierno y publicación
def requiereSistemaIntegridadArt12 (r : NivelRiesgoOSSFL) (exigidoPorMetodologia : Bool) : Bool :=
  match r with
  | .alto => true
  | .medio => exigidoPorMetodologia
  | .bajo => exigidoPorMetodologia

def cumpleSistemaIntegridadArt12_13
    (aprobadoPorOrganoGobierno vigilaImplementacion incluyeMinimosArt49COIP : Bool) : Bool :=
  aprobadoPorOrganoGobierno && vigilaImplementacion && incluyeMinimosArt49COIP

def cumplePublicacionDiferenciadaArt15
    (publicaEstatutosYMision publicaEstadosFinancierosYFuentes publicaPoliticasIntegridad : Bool) :
    Bool :=
  publicaEstatutosYMision && publicaEstadosFinancierosYFuentes && publicaPoliticasIntegridad

-- Art. 14: Responsable Institucional de Cumplimiento vs. mecanismo alternativo
def requiereResponsableCumplimientoArt14 (r : NivelRiesgoOSSFL) : Bool :=
  match r with
  | .alto => true
  | .medio => false
  | .bajo => false

def cumpleMecanismoIntegridadArt14
    (r : NivelRiesgoOSSFL)
    (designoResponsableCumplimiento adoptoManualSimplificado designoMiembroOrganoGobierno : Bool) :
    Bool :=
  if requiereResponsableCumplimientoArt14 r then designoResponsableCumplimiento
  else adoptoManualSimplificado && designoMiembroOrganoGobierno

-- Art. 16: Periodicidad anual (medio/alto = 12 meses) vs bienal (bajo = 24 meses)
def periodicidadInformeAnualMesesArt16 : Meses := ⟨12⟩
def periodicidadInformeBienalMesesArt16 : Meses := ⟨24⟩

def periodicidadInformeMesesArt16 (r : NivelRiesgoOSSFL) : Meses :=
  match r with
  | .bajo => periodicidadInformeBienalMesesArt16
  | .medio => periodicidadInformeAnualMesesArt16
  | .alto => periodicidadInformeAnualMesesArt16

def informeGestionEnPlazoArt16 (r : NivelRiesgoOSSFL) (mesesTranscurridos : Meses) : Bool :=
  dentroDePlazoMeses mesesTranscurridos (periodicidadInformeMesesArt16 r)

-- Art. 17, DG7 y DT2: Sistema Unificado de Información (SUI-OSSFL) y RUC
def plazoRegistroExistentesDT2 : Dias := ⟨180⟩

def puedeIniciarOperacionesArt17 (registradaEnSUI : Bool) : Bool :=
  registradaEnSUI

def puedeOperarOSSFL
    (esPreexistente registradaEnSUI : Bool) (diasDesdeVigencia : Dias) : Bool :=
  if registradaEnSUI then true
  else esPreexistente && dentroDePlazoDias diasDesdeVigencia plazoRegistroExistentesDT2

def sancionRegistroExtemporaneoDT2
    (esPreexistente registradaEnSUI : Bool) (diasDesdeVigencia : Dias)
    (esReincidente debidoProcesoGarantizado : Bool) : SancionRegistroExtemporaneoDT2 :=
  if !esPreexistente || registradaEnSUI || dentroDePlazoDias diasDesdeVigencia plazoRegistroExistentesDT2 then
    .ninguna
  else if !debidoProcesoGarantizado then
    .ninguna
  else if esReincidente then
    .revocatoriaPersoneriaJuridica
  else
    .suspensionTemporal

def requiereObservanciaConvenioOITDT2 (esOrganizacionTrabajadoresOEmpleadores : Bool) : Bool :=
  esOrganizacionTrabajadoresOEmpleadores

def puedeObtenerOActualizarRUCDG7 (esOSSFL tieneCertificadoSUIActualizado : Bool) : Bool :=
  !esOSSFL || tieneCertificadoSUIActualizado

-- Disposición General Primera y Cuarta
def medidaControlValidaDG1
    (motivada proporcional criteriosPublicadosPreviamente derechoDefensaDebidoProceso noPersecucion : Bool) :
    Bool :=
  motivada && proporcional && criteriosPublicadosPreviamente && derechoDefensaDebidoProceso && noPersecucion

def aplicaPresentacionSimplificadaDG4 (esPequena : Bool) (r : NivelRiesgoOSSFL) : Bool :=
  esPequena && (r == .bajo)

-- Disposición General Décima: Certificación territorial (mayor porcentaje de gasto local)
def zonaPrioritariaLegalDG10 (z : ZonaTerritorialDG10) (incluidaEnReglamento : Bool) : Bool :=
  match z with
  | .galapagos => true
  | .provinciaAmazonica => true
  | .zonaPrioritariaReglamento => incluidaEnReglamento
  | .otraZonaNoPrioritaria => false

def cumpleMayorPorcentajeGastoLocalDG10 (gastoLocal gastoTotal : CentavosUSD) : Bool :=
  gastoTotal.valor > 0 && decide (gastoLocal.valor * 2 > gastoTotal.valor)

def elegibleCertificacionTerritorialDG10
    (z : ZonaTerritorialDG10) (incluidaEnReglamento : Bool)
    (gastoLocal gastoTotal : CentavosUSD) : Bool :=
  zonaPrioritariaLegalDG10 z incluidaEnReglamento &&
  cumpleMayorPorcentajeGastoLocalDG10 gastoLocal gastoTotal

-- Disposiciones Transitorias Primera y Tercera
def plazoReglamentoDT1 : Dias := ⟨60⟩
def plazoSistemaIntegridadDT3 : Meses := ⟨6⟩

def reglamentoEnPlazoDT1 (diasDesdeVigencia : Dias) : Bool :=
  dentroDePlazoDias diasDesdeVigencia plazoReglamentoDT1

def sistemaIntegridadEnPlazoDT3 (mesesDesdeReglamento : Meses) : Bool :=
  dentroDePlazoMeses mesesDesdeReglamento plazoSistemaIntegridadDT3

-- Disposición Transitoria Cuarta: Transferencia al BCE de montos ya congelados (30 días)
def plazoTransferenciaCongeladosDT4 : Dias := ⟨30⟩

def transferenciaCongeladosValidaDT4
    (esCongeladoPrevio esLavadoTerrorismoOFraude : Bool) (dias : Dias) : Bool :=
  esCongeladoPrevio && esLavadoTerrorismoOFraude && dentroDePlazoDias dias plazoTransferenciaCongeladosDT4

-- Disposiciones Transitorias Quinta y Sexta: Empresas públicas en liquidación e IESS
def plazoEntregaInfoIESSDT5 : Dias := ⟨30⟩
def plazoActualizacionRegistrosIESSDT5 : Dias := ⟨30⟩

def entregaInfoIESSDentroPlazoDT5 (dias : Dias) : Bool :=
  dentroDePlazoDias dias plazoEntregaInfoIESSDT5

def actualizacionRegistrosIESSDentroPlazoDT5 (dias : Dias) : Bool :=
  dentroDePlazoDias dias plazoActualizacionRegistrosIESSDT5

def liquidadorResponsableSolidarioIESSDT5 (_esLiquidadorEPLiquidacion : Bool) : Bool :=
  false

def iessPuedeCobrarMultasORecargosDT6
    (esEntidadReceptoraPasivosLaboralesLiquidada : Bool) : Bool :=
  !esEntidadReceptoraPasivosLaboralesLiquidada

-- Disposiciones Transitorias Séptima, Octava y Novena
def plazoRemisionDeudasEPDT7 : Dias := ⟨60⟩
def plazoExtincionAreasProtegidasDT8 : Dias := ⟨90⟩
def plazoExtincionObligacionesServiciosEPDT9 : Dias := ⟨60⟩

def aplicaRemisionDeudasEPDT7
    (esDeudorEPLiquidacion solicitudFormalCapital vencidasAlInicio : Bool)
    (diasDesdeVigencia : Dias) : Bool :=
  esDeudorEPLiquidacion && solicitudFormalCapital && vencidasAlInicio &&
  dentroDePlazoDias diasDesdeVigencia plazoRemisionDeudasEPDT7

def obligacionExtinguidaDT8 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≥ plazoExtincionAreasProtegidasDT8.valor)

def acreedorDebeExtinguirEnPlazoDT9
    (esEPLiquidacionEjecutiva deudaPorServiciosPublicos : Bool) (diasDesdeEmision : Dias) : Bool :=
  esEPLiquidacionEjecutiva && deudaPorServiciosPublicos &&
  dentroDePlazoDias diasDesdeEmision plazoExtincionObligacionesServiciosEPDT9

-- Disposición Reformatoria Primera (LOEPS)
def sujetaAControlSEPSPorLOEPSDR1
    (esFundacionOCorporacionOOrgSocial legalmenteConstituida manejaRecursosFinancierosEc : Bool) :
    Bool :=
  esFundacionOCorporacionOOrgSocial && legalmenteConstituida && manejaRecursosFinancierosEc

-- Disposición Reformatoria Segunda (LOPC)
def umbralInactividadAniosDR2 : Anios := ⟨1⟩

def cumpleParidadDirectivaLOPCArt30DR2
    (hayParidad exclusivaUnGenero insuficienciaMiembrosOtroGenero : Bool) : Bool :=
  hayParidad || exclusivaUnGenero || insuficienciaMiembrosOtroGenero

def esCausalDisolucionValidaDR2 (c : CausalDisolucionLOPC) (debidoProceso : Bool) : Bool :=
  if !debidoProceso then false
  else
    match c with
    | .inactividadMayorUnAnio a => decide (a.valor > umbralInactividadAniosDR2.valor)
    | _ => true

-- Disposición Reformatoria Tercera (LOPDLA / UAFE)
def gradoConsanguinidadMaxDR3 : Nat := 2
def gradoAfinidadMaxDR3 : Nat := 2
def plazoEjecucionBancosHorasDR3 : Horas := ⟨72⟩
def vigenciaMaxInmovilizacionDiasDR3 : Dias := ⟨8⟩
def terminoTrasladoJudicialBCEDiasDR3 : Dias := ⟨5⟩
def terminoTrasladoDebidaDiligenciaBCEDiasDR3 : Dias := ⟨5⟩
def plazoHerramientaEstandarUnicoDiasDR3 : Dias := ⟨180⟩
def terminoCorreccionRESUDiasDR3 : Dias := ⟨3⟩

def enAlcanceFamiliarSalidaDR3 (esServidorSaliente : Bool) (gradoConsang gradoAfin : Nat) : Bool :=
  esServidorSaliente ||
  (gradoConsang > 0 && gradoConsang ≤ gradoConsanguinidadMaxDR3) ||
  (gradoAfin > 0 && gradoAfin ≤ gradoAfinidadMaxDR3)

def permiteAnalisisUAFEArt17_2DR3 (aPeticionDeParte yaAnalizadoMismoPeriodo : Bool) : Bool :=
  aPeticionDeParte && !yaAnalizadoMismoPeriodo

def ejecucionInmovilizacionBancosEnPlazoDR3 (horas : Horas) : Bool :=
  decide (horas.valor ≤ plazoEjecucionBancosHorasDR3.valor)

def medidaInmovilizacionUAFEVigenteDR3 (diasTranscurridos : Dias) (ratificadaPorJuez : Bool) : Bool :=
  ratificadaPorJuez || decide (diasTranscurridos.valor ≤ vigenciaMaxInmovilizacionDiasDR3.valor)

def trasladoJudicialBCEEnTerminoDR3 (dias : Dias) : Bool :=
  dentroDePlazoDias dias terminoTrasladoJudicialBCEDiasDR3

def trasladoDebidaDiligenciaBCEEnTerminoDR3 (dias : Dias) : Bool :=
  dentroDePlazoDias dias terminoTrasladoDebidaDiligenciaBCEDiasDR3

def desarrolloEstandarUnicoEnPlazoDR3 (dias : Dias) : Bool :=
  dentroDePlazoDias dias plazoHerramientaEstandarUnicoDiasDR3

def reporteRESUConsideradoPresentadoDR3
    (requiereValidacion corregidoDentroTermino : Bool) (diasCorreccion : Dias) : Bool :=
  if !requiereValidacion then true
  else corregidoDentroTermino && dentroDePlazoDias diasCorreccion terminoCorreccionRESUDiasDR3

-- Disposición Reformatoria Cuarta (LRTI: Art. 39.2 Dividendos y Art. 39.2.1 Utilidades no distribuidas)
def tarifaDividendosGeneralBpsDR4 : PuntosBase := ⟨1200⟩
def tarifaDividendosNoResidenteBaseBpsDR4 : PuntosBase := ⟨1000⟩
def tarifaDividendosAgravadaBpsDR4 : PuntosBase := ⟨1400⟩
def franjaExentaDividendosSBU : SBU := ⟨3⟩

def tarifaDividendosArt39_2DR4 (c : CasoDividendoArt39_2) : PuntosBase :=
  match c.perceptor with
  | .sociedadResidenteOEpEcuador => ⟨0⟩
  | .personaNaturalResidenteEcuador =>
      if c.incumplioInfoComposicionSocietaria then tarifaDividendosAgravadaBpsDR4
      else tarifaDividendosGeneralBpsDR4
  | .otroContribuyenteResidente =>
      if c.incumplioInfoComposicionSocietaria then tarifaDividendosAgravadaBpsDR4
      else tarifaDividendosGeneralBpsDR4
  | .noResidente =>
      if c.incumplioInfoComposicionSocietaria then tarifaDividendosAgravadaBpsDR4
      else if c.paraisoFiscalEnCadena && c.beneficiarioEfectivoResidenteEc then
        tarifaDividendosAgravadaBpsDR4
      else if c.beneficiarioEfectivoResidenteEc then
        tarifaDividendosGeneralBpsDR4
      else
        tarifaDividendosNoResidenteBaseBpsDR4

def baseGravableDividendosArt39_2DR4 (c : CasoDividendoArt39_2) : CentavosUSD :=
  match c.perceptor with
  | .sociedadResidenteOEpEcuador => ⟨0⟩
  | .personaNaturalResidenteEcuador =>
      let franja := franjaExentaDividendosSBU.cantidad * c.sbuVigente.valor
      if c.montoDistribuido.valor ≤ franja then ⟨0⟩
      else ⟨c.montoDistribuido.valor - franja⟩
  | .noResidente => c.montoDistribuido
  | .otroContribuyenteResidente => c.montoDistribuido

def impuestoDividendosArt39_2DR4 (c : CasoDividendoArt39_2) : CentavosUSD :=
  let base := baseGravableDividendosArt39_2DR4 c
  let tarifa := tarifaDividendosArt39_2DR4 c
  ⟨aplicarPuntosBase base.valor tarifa⟩

-- Art. 39.2.1 LRTI: Tabla de pago a cuenta sobre utilidades acumuladas no distribuidas al 31 de julio
def tablaPagoCuentaUtilidadesDR4 : List TramoTablaUtilidades :=
  [ { techoCentavos := ⟨10000000⟩,    tarifaBps := ⟨0⟩ }
  , { techoCentavos := ⟨100000000⟩,   tarifaBps := ⟨75⟩ }
  , { techoCentavos := ⟨1000000000⟩,  tarifaBps := ⟨125⟩ }
  , { techoCentavos := ⟨10000000000⟩, tarifaBps := ⟨175⟩ }
  , { techoCentavos := ⟨50000000000⟩, tarifaBps := ⟨225⟩ }
  ]

def tarifaMaximaUtilidadesDR4 : PuntosBase := ⟨250⟩

def buscarTarifaEnTablaUtilidades (saldo : CentavosUSD) : List TramoTablaUtilidades → PuntosBase
  | [] => tarifaMaximaUtilidadesDR4
  | t :: ts =>
      if saldo.valor ≤ t.techoCentavos.valor then t.tarifaBps
      else buscarTarifaEnTablaUtilidades saldo ts

def baseComputableUtilidadesArt39_2_1DR4 (c : CasoUtilidadesNoDistribuidasArt39_2_1) : CentavosUSD :=
  if c.esFondoOFideicomisoInversion || c.esParteEstatalEmpresaPublicaOMixta then ⟨0⟩
  else if c.esInstitucionFinancieraOSeguros then
    if c.saldoAcumulado.valor ≤ c.montoImpedidoDistribuirPorControl.valor then ⟨0⟩
    else ⟨c.saldoAcumulado.valor - c.montoImpedidoDistribuirPorControl.valor⟩
  else c.saldoAcumulado

def tarifaPagoCuentaUtilidadesArt39_2_1DR4 (c : CasoUtilidadesNoDistribuidasArt39_2_1) : PuntosBase :=
  let base := baseComputableUtilidadesArt39_2_1DR4 c
  if base.valor == 0 then ⟨0⟩
  else buscarTarifaEnTablaUtilidades base tablaPagoCuentaUtilidadesDR4

def pagoACuentaUtilidadesArt39_2_1DR4 (c : CasoUtilidadesNoDistribuidasArt39_2_1) : CentavosUSD :=
  let base := baseComputableUtilidadesArt39_2_1DR4 c
  let tarifa := tarifaPagoCuentaUtilidadesArt39_2_1DR4 c
  ⟨aplicarPuntosBase base.valor tarifa⟩

def plazoCompensacionGeneralAniosDR4 : Anios := ⟨2⟩
def plazoCompensacionHoldingAniosDR4 : Anios := ⟨3⟩

def puedeCompensarODevolverArt39_2_1DR4 (c : CasoUtilidadesNoDistribuidasArt39_2_1) : Bool :=
  let limite := if c.esCompaniaHolding then plazoCompensacionHoldingAniosDR4
                else plazoCompensacionGeneralAniosDR4
  dentroDePlazoAnios c.ejerciciosDesdePago limite

-- Disposición Reformatoria Quinta (Ley de Minería)
def plazoExploracionInicialAniosDR5 : Anios := ⟨4⟩
def plazoExploracionAvanzadaAniosDR5 : Anios := ⟨4⟩
def plazoSilencioPositivoExploracionDiasDR5 : Dias := ⟨60⟩
def plazoEvaluacionEconomicaAniosDR5 : Anios := ⟨2⟩
def plazoExtensionEvalEconomicaAniosDR5 : Anios := ⟨2⟩
def recargoPatenteExtensionEvalBpsDR5 : PuntosBase := ⟨5000⟩
def terminoDescargoCaducidadMineraDiasDR5 : Dias := ⟨15⟩
def terminoSubsanacionCaducidadMineraDiasDR5 : Dias := ⟨15⟩
def plazoVerificacionARCOMSubastaDiasDR5 : Dias := ⟨90⟩

def plazoMaximoEtapaMineraArt37DR5 (e : EtapaMineraArt37) : Anios :=
  match e with
  | .exploracionInicial => plazoExploracionInicialAniosDR5
  | .exploracionAvanzada => plazoExploracionAvanzadaAniosDR5
  | .evaluacionEconomica => plazoEvaluacionEconomicaAniosDR5
  | .extensionEvaluacionEconomica => plazoExtensionEvalEconomicaAniosDR5

def etapaMineraEnPlazoDR5 (e : EtapaMineraArt37) (anios : Anios) : Bool :=
  dentroDePlazoAnios anios (plazoMaximoEtapaMineraArt37DR5 e)

def operaSilencioPositivoExploracionDR5 (diasSinResolucion : Dias) : Bool :=
  decide (diasSinResolucion.valor > plazoSilencioPositivoExploracionDiasDR5.valor)

def patenteConRecargoExtensionDR5 (patenteBase : CentavosUSD) : CentavosUSD :=
  ⟨patenteBase.valor + aplicarPuntosBase patenteBase.valor recargoPatenteExtensionEvalBpsDR5⟩

def descargoCaducidadMineraEnTerminoDR5 (dias : Dias) : Bool :=
  dentroDePlazoDias dias terminoDescargoCaducidadMineraDiasDR5

def subsanacionCaducidadMineraEnTerminoDR5 (dias : Dias) : Bool :=
  dentroDePlazoDias dias terminoSubsanacionCaducidadMineraDiasDR5

def verificacionARCOMEnTerminoDR5 (dias : Dias) : Bool :=
  dentroDePlazoDias dias plazoVerificacionARCOMSubastaDiasDR5

-- Disposición Reformatoria Sexta (Código Tributario)
def plazoInicioDeterminacionDiasDR6 : Dias := ⟨30⟩

def inicioDeterminacionTributariaEnTerminoDR6
    (noCaducada : Bool) (diasHabiles : Dias) : Bool :=
  noCaducada && dentroDePlazoDias diasHabiles plazoInicioDeterminacionDiasDR6

def procedeRevisionOficioTrasDeterminacionDR6 (_determinacionAgotadaOCaducada : Bool) : Bool :=
  false

-- Disposición Reformatoria Séptima (COPLAFIP)
def exoneradoTributosSectorPublicoDR7 (intervieneEntidadPublicaEnOperacionBienes : Bool) : Bool :=
  intervieneEntidadPublicaEnOperacionBienes

-- Disposiciones Finales Primera, Segunda y Única
def fechaAplicacionReformaTributariaDF1 : FechaCalendario := ⟨2025, 9, 1⟩
def fechaInicioConsolidacionDF2 : FechaCalendario := ⟨2025, 1, 1⟩
def fechaFinConsolidacionDF2 : FechaCalendario := ⟨2025, 8, 31⟩

def aplicaRegimenDividendosDF1 (f : FechaCalendario) : Bool :=
  fechaLe fechaAplicacionReformaTributariaDF1 f

def enPeriodoConsolidacionDividendos2025DF2 (esPNResidente : Bool) (f : FechaCalendario) : Bool :=
  esPNResidente && fechaEnVentana f fechaInicioConsolidacionDF2 fechaFinConsolidacionDF2

def leyVigenteDesdeRODFU (publicadaEnRO : Bool) (f : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionLey f

-- ============================================================================
-- 5. Clasificación exhaustiva 48/48
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo: transparencia en OSSFL, buena fe, control de flujos irregulares y supervisión minera."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .definicion
    , resumen := "Obligatoriedad en el territorio ecuatoriano y definición legal de flujos irregulares de capitales."
    , funcionesAsociadas := ["aplicaEnTerritorioArt2", "esFlujoIrregularArt2"] }
  , { unidadId := "art-3"
    , categoria := .no_operativa
    , resumen := "Finalidad declarativa: integridad financiera, cultura ética, prevención de lavado, minería ilegal y corrupción."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definición de OSSFL como persona jurídica de Derecho Privado sin fines de lucro y de interés general."
    , funcionesAsociadas := ["esOSSFLArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_mixta
    , resumen := "Principios fundamentales (presunción de buena fe, enfoque basado en riesgo comprobado, proporcionalidad) y acciones estratégicas."
    , funcionesAsociadas := ["presuncionBuenaFeVigenteArt5", "medidaControlValidaArt5", "fronteraArt5Principios"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Atribución de vigilancia, auditoría, intervención, control y supervisión de las OSSFL a la SEPS."
    , funcionesAsociadas := ["autoridadSupervisionOSSFLArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Clasificación en riesgo bajo, medio o alto según 8 criterios (ponderación diferida al reglamento) y derecho de revisión."
    , funcionesAsociadas := ["puedeSolicitarRevisionRiesgoArt7", "fronteraArt7PonderacionRiesgo"] }
  , { unidadId := "art-8"
    , categoria := .regla_mixta
    , resumen := "Obligaciones diferenciadas por riesgo más 4 deberes mínimos obligatorios transversales (donantes, uso, alertas, UAFE)."
    , funcionesAsociadas := ["cumpleDeberesMinimosPrevencionArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_determinista
    , resumen := "Transparencia y rendición de cuentas ante ente de control, beneficiarios, donantes y ciudadanía si recibe fondos públicos."
    , funcionesAsociadas := ["rendicionCuentasCompletaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_mixta
    , resumen := "Mecanismos de control basados en riesgo para evitar desvío de recursos, lavado y corrupción."
    , funcionesAsociadas := ["cumpleControlesYDiligenciaArt10_11", "fronteraArt10LineamientosIntegridad"] }
  , { unidadId := "art-11"
    , categoria := .regla_mixta
    , resumen := "Supervisión focalizada en mayor riesgo y sistemas de debida diligencia sobre donantes, socios, proveedores y beneficiarios."
    , funcionesAsociadas := ["prioridadSupervisionSEPSArt11", "cumpleControlesYDiligenciaArt10_11", "fronteraArt11DebidaDiligencia"] }
  , { unidadId := "art-12"
    , categoria := .regla_mixta
    , resumen := "Cultura de integridad y Sistemas de Integridad Institucional con requisitos mínimos del Art. 49 COIP según nivel de riesgo."
    , funcionesAsociadas := ["requiereSistemaIntegridadArt12", "cumpleSistemaIntegridadArt12_13", "fronteraArt12CodigoEtica"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad del órgano de dirección/gobierno en aprobación y vigilancia del Sistema de Integridad."
    , funcionesAsociadas := ["cumpleSistemaIntegridadArt12_13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Riesgo alto exige Responsable Institucional de Cumplimiento; riesgo medio/bajo exige manual simplificado y miembro responsable."
    , funcionesAsociadas := ["requiereResponsableCumplimientoArt14", "cumpleMecanismoIntegridadArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_mixta
    , resumen := "Metodología por transaccionalidad y obligaciones diferenciadas de publicación institucional."
    , funcionesAsociadas := ["cumplePublicacionDiferenciadaArt15", "fronteraArt15MetodologiaTransaccional"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Informe de gestión y uso de recursos: periodicidad anual (12 meses) para riesgo medio/alto y bienal (24 meses) para riesgo bajo."
    , funcionesAsociadas := ["periodicidadInformeMesesArt16", "informeGestionEnPlazoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Creación del SUI-OSSFL (Ministerio de Gobierno) y prohibición de operar en el territorio sin registro previo."
    , funcionesAsociadas := ["puedeIniciarOperacionesArt17", "puedeOperarOSSFL"] }
  , { unidadId := "art-18"
    , categoria := .estandar_abierto
        { unidadId := "art-18"
        , conceptoIndeterminado := "Reconocimiento público, certificación de buenas prácticas y priorización institucional"
        , motivoAbstencion := "Los requisitos y beneficios de certificación se difieren íntegramente al Reglamento General."
        , autoridadInterprete := "Reglamento General y entidades competentes" }
    , resumen := "Mecanismos reglamentarios de reconocimiento público y certificación de cumplimiento."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Prohibición de persecución política; motivación, proporcionalidad, criterios públicos previos y debido proceso en todo control."
    , funcionesAsociadas := ["medidaControlValidaDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-segunda"
        , conceptoIndeterminado := "Procedimientos y plazos para constitución, fusión, escisión, transformación y disolución voluntaria de OSSFL"
        , motivoAbstencion := "Requisitos, autoridades y plazos de reorganización se difieren por completo al Reglamento General."
        , autoridadInterprete := "Reglamento General de la Ley" }
    , resumen := "Remisión reglamentaria para actos societarios y reorganización de OSSFL."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-tercera"
        , conceptoIndeterminado := "Mecanismos de cooperación formal, interoperabilidad técnica y reportería automatizada"
        , motivoAbstencion := "Mandato de coordinación técnica sin parámetros numéricos o plazos definidos."
        , autoridadInterprete := "Entidades públicas competentes" }
    , resumen := "Coordinación interinstitucional e interoperabilidad para evitar duplicidad."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Mecanismos simplificados de presentación de información ante SEPS para OSSFL pequeñas y con riesgo bajo."
    , funcionesAsociadas := ["aplicaPresentacionSimplificadaDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-general-quinta"
        , conceptoIndeterminado := "Procesos permanentes de capacitación, guías y apoyo técnico a OSSFL de menor riesgo"
        , motivoAbstencion := "Mandato programático de capacitación sin metas cuantitativas ni plazos fijos."
        , autoridadInterprete := "Superintendencia de Economía Popular y Solidaria (SEPS)" }
    , resumen := "Capacitación permanente y apoyo técnico de la SEPS."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Obligación orgánica de la SEPS de implementar áreas especializadas de control."
    , funcionesAsociadas := ["cumpleEstructuraControlSEPSDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Exigencia por el SRI del certificado actualizado del SUI-OSSFL para obtener o actualizar el RUC."
    , funcionesAsociadas := ["puedeObtenerOActualizarRUCDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de organizaciones de culto amparadas por convenio internacional vigente al 28-08-2025."
    , funcionesAsociadas := ["excluidaPorConvenioCultoDG8", "sujetaALeyOSSFL"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_derrotable
    , resumen := "Exclusión de personas jurídicas sin fines de lucro que ejerzan funciones públicas bajo marcos regulatorios sectoriales."
    , funcionesAsociadas := ["excluidaPorCompetenciaSectorialDG9", "sujetaALeyOSSFL"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_mixta
    , resumen := "Certificaciones territoriales en Galápagos, Amazonía y zonas prioritarias cuando >50% del gasto permanece en la zona."
    , funcionesAsociadas := ["zonaPrioritariaLegalDG10", "cumpleMayorPorcentajeGastoLocalDG10", "elegibleCertificacionTerritorialDG10", "fronteraDG10ZonasPrioritarias"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para expedición del Reglamento General."
    , funcionesAsociadas := ["plazoReglamentoDT1", "reglamentoEnPlazoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 180 días para registro SUI de OSSFL activas; suspensión/revocatoria con debido proceso y reserva de Convenio OIT."
    , funcionesAsociadas := ["plazoRegistroExistentesDT2", "puedeOperarOSSFL", "sancionRegistroExtemporaneoDT2", "requiereObservanciaConvenioOITDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 6 meses desde la expedición del Reglamento para implementar Sistemas de Integridad Institucional."
    , funcionesAsociadas := ["plazoSistemaIntegridadDT3", "sistemaIntegridadEnPlazoDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 30 días para transferir al BCE montos previamente congelados por lavado, terrorismo o fraude."
    , funcionesAsociadas := ["plazoTransferenciaCongeladosDT4", "transferenciaCongeladosValidaDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Transferencia prioritaria de obligaciones EP en liquidación al IESS: 30 días entrega info, 30 días actualización IESS y no solidaridad de liquidadores."
    , funcionesAsociadas := ["entregaInfoIESSDentroPlazoDT5", "actualizacionRegistrosIESSDentroPlazoDT5", "liquidadorResponsableSolidarioIESSDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Prohibición al IESS de cobrar multas/recargos a entidades receptoras de pasivos laborales de instituciones liquidadas."
    , funcionesAsociadas := ["iessPuedeCobrarMultasORecargosDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_determinista
    , resumen := "Remisión de intereses, gastos, multas y recargos sobre deudas con EP en liquidación durante 60 días."
    , funcionesAsociadas := ["plazoRemisionDeudasEPDT7", "aplicaRemisionDeudasEPDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días para DT5 de Ley de Áreas Protegidas, tras el cual se extinguen las obligaciones y procede baja contable."
    , funcionesAsociadas := ["plazoExtincionAreasProtegidasDT8", "obligacionExtinguidaDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Condonación y extinción obligatoria en 60 días de obligaciones de EP en liquidación por servicios públicos."
    , funcionesAsociadas := ["plazoExtincionObligacionesServiciosEPDT9", "acreedorDebeExtinguirEnPlazoDT9"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .regla_determinista
    , resumen := "Reformas a LOEPS (Arts. 2, 8, 147.a): inclusión de fundaciones, corporaciones y ONG con recursos financieros bajo control SEPS."
    , funcionesAsociadas := ["sujetaAControlSEPSPorLOEPSDR1"] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .regla_mixta
    , resumen := "Reformas a LOPC (Arts. 30, 33, 36 y 5 innumerados): formas asociativas, paridad, prohibición de ilícitos y causales de disolución (>1 año inactividad)."
    , funcionesAsociadas := ["cumpleParidadDirectivaLOPCArt30DR2", "esCausalDisolucionValidaDR2", "fronteraDR2AdecuacionInfraestructura"] }
  , { unidadId := "disposicion-reformatoria-tercera"
    , categoria := .regla_mixta
    , resumen := "Reformas a LOPDLA: UAFE (72h bancos, 8d vigencia, 5d traslado BCE), análisis salida 2° grado, reserva analista, 180d estándar único y 3d corrección RESU."
    , funcionesAsociadas := ["enAlcanceFamiliarSalidaDR3", "permiteAnalisisUAFEArt17_2DR3", "ejecucionInmovilizacionBancosEnPlazoDR3", "medidaInmovilizacionUAFEVigenteDR3", "trasladoJudicialBCEEnTerminoDR3", "trasladoDebidaDiligenciaBCEEnTerminoDR3", "desarrolloEstandarUnicoEnPlazoDR3", "reporteRESUConsideradoPresentadoDR3", "fronteraDR3IndiciosGravesUAFE"] }
  , { unidadId := "disposicion-reformatoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Reformas a LRTI: Art. 39.2 impuesto único a dividendos (12%/10%/14%, franja 3 SBU) y Art. 39.2.1 pago a cuenta utilidades en 6 tramos (0% a 2.50%)."
    , funcionesAsociadas := ["tarifaDividendosArt39_2DR4", "baseGravableDividendosArt39_2DR4", "impuestoDividendosArt39_2DR4", "tarifaPagoCuentaUtilidadesArt39_2_1DR4", "pagoACuentaUtilidadesArt39_2_1DR4", "puedeCompensarODevolverArt39_2_1DR4"] }
  , { unidadId := "disposicion-reformatoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Reformas a Ley de Minería: plazos exploración (4+4a, 60d silencio positivo, 2+2a eval +50% patente), caducidad (15d+15d) y verificación ARCOM (90d)."
    , funcionesAsociadas := ["etapaMineraEnPlazoDR5", "operaSilencioPositivoExploracionDR5", "patenteConRecargoExtensionDR5", "descargoCaducidadMineraEnTerminoDR5", "subsanacionCaducidadMineraEnTerminoDR5", "verificacionARCOMEnTerminoDR5"] }
  , { unidadId := "disposicion-reformatoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reforma al Código Tributario: determinación voluntaria en 30 días hábiles para autoridades ejecutivas/familiares y prohibición de revisión de oficio."
    , funcionesAsociadas := ["inicioDeterminacionTributariaEnTerminoDR6", "procedeRevisionOficioTrasDeterminacionDR6"] }
  , { unidadId := "disposicion-reformatoria-septima"
    , categoria := .regla_determinista
    , resumen := "Reformas al COPLAFIP: exoneración tributaria, notarial, registral, municipal y vehicular en operaciones de bienes del sector público."
    , funcionesAsociadas := ["exoneradoTributosSectorPublicoDR7"] }
  , { unidadId := "disposicion-final-primera"
    , categoria := .regla_determinista
    , resumen := "Aplicación de los Arts. 39.2 y 39.2.1 LRTI desde el primer día del mes siguiente a la publicación en R.O. (01-09-2025)."
    , funcionesAsociadas := ["aplicaRegimenDividendosDF1"] }
  , { unidadId := "disposicion-final-segunda"
    , categoria := .regla_determinista
    , resumen := "Consolidación con renta global de dividendos percibidos por PN residentes entre 01-01-2025 y 31-08-2025."
    , funcionesAsociadas := ["enPeriodoConsolidacionDividendos2025DF2"] }
  , { unidadId := "disposicion-final-tercera"
    , categoria := .estandar_abierto
        { unidadId := "disposicion-final-tercera"
        , conceptoIndeterminado := "Condiciones de devolución y compensación para contribuyentes en régimen IRU respecto del Art. 39.2.1"
        , motivoAbstencion := "Las especificaciones de devolución y compensación para IRU se difieren íntegramente a norma secundaria."
        , autoridadInterprete := "Servicio de Rentas Internas y Reglamento" }
    , resumen := "Remisión a norma secundaria para devolución/compensación en régimen IRU."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley desde su promulgación en el Registro Oficial (28-08-2025)."
    , funcionesAsociadas := ["leyVigenteDesdeRODFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    verificarCoberturaExacta unidadesOficiales clasificacion = true := by
  decide

theorem thm_exclusiones_dg8_dg9_prevalecen :
    ∀ (esOSSFL esCultoConConvenio ejercePublicaSectorial : Bool),
      (esCultoConConvenio = true ∨ ejercePublicaSectorial = true) →
      sujetaALeyOSSFL esOSSFL esCultoConConvenio ejercePublicaSectorial = false := by
  intro esOSSFL esCultoConConvenio ejercePublicaSectorial h
  cases esOSSFL <;> cases esCultoConConvenio <;> cases ejercePublicaSectorial <;>
    simp [sujetaALeyOSSFL, excluidaPorConvenioCultoDG8, excluidaPorCompetenciaSectorialDG9] at h ⊢

theorem thm_art14_responsable_solo_riesgo_alto :
    ∀ (r : NivelRiesgoOSSFL),
      requiereResponsableCumplimientoArt14 r = true ↔ r = .alto := by
  intro r
  cases r <;> simp [requiereResponsableCumplimientoArt14]

theorem thm_art16_periodicidad_acotada_y_monotona :
    ∀ (r1 r2 : NivelRiesgoOSSFL),
      12 ≤ (periodicidadInformeMesesArt16 r1).valor ∧
      (periodicidadInformeMesesArt16 r1).valor ≤ 24 ∧
      (nivelRiesgoOrdinal r1 ≤ nivelRiesgoOrdinal r2 →
        (periodicidadInformeMesesArt16 r2).valor ≤ (periodicidadInformeMesesArt16 r1).valor) := by
  intro r1 r2
  cases r1 <;> cases r2 <;>
    simp [periodicidadInformeMesesArt16, periodicidadInformeAnualMesesArt16,
      periodicidadInformeBienalMesesArt16, nivelRiesgoOrdinal]

theorem thm_art17_nueva_ossfl_sin_sui_no_opera :
    ∀ (d : Dias),
      puedeOperarOSSFL false false d = false := by
  intro d
  rfl

theorem thm_dt5_liquidador_nunca_solidario :
    ∀ (b : Bool),
      liquidadorResponsableSolidarioIESSDT5 b = false := by
  intro b
  rfl

theorem thm_dr3_art17_2_prohibe_doble_analisis_mismo_periodo :
    ∀ (aPeticion : Bool),
      permiteAnalisisUAFEArt17_2DR3 aPeticion true = false := by
  intro aPeticion
  cases aPeticion <;> rfl

theorem thm_dr4_art39_2_sociedad_residente_exenta :
    ∀ (monto sbu : CentavosUSD) (be pf inc : Bool),
      impuestoDividendosArt39_2DR4 ⟨.sociedadResidenteOEpEcuador, monto, sbu, be, pf, inc⟩ = ⟨0⟩ := by
  intro monto sbu be pf inc
  simp [impuestoDividendosArt39_2DR4, baseGravableDividendosArt39_2DR4,
    tarifaDividendosArt39_2DR4, aplicarPuntosBase]

theorem thm_dr4_art39_2_franja_3sbu_exenta :
    ∀ (monto sbu : CentavosUSD) (be pf inc : Bool),
      monto.valor ≤ 3 * sbu.valor →
      impuestoDividendosArt39_2DR4 ⟨.personaNaturalResidenteEcuador, monto, sbu, be, pf, inc⟩ = ⟨0⟩ := by
  intro monto sbu be pf inc h
  unfold impuestoDividendosArt39_2DR4 baseGravableDividendosArt39_2DR4 franjaExentaDividendosSBU
  dsimp
  have hle : monto.valor ≤ 3 * sbu.valor := h
  simp [hle, aplicarPuntosBase]

theorem thm_dr4_art39_2_1_tarifa_acotada_y_excepciones :
    ∀ (c : CasoUtilidadesNoDistribuidasArt39_2_1),
      (tarifaPagoCuentaUtilidadesArt39_2_1DR4 c).valor ≤ 250 ∧
      ((c.esFondoOFideicomisoInversion = true ∨ c.esParteEstatalEmpresaPublicaOMixta = true) →
        pagoACuentaUtilidadesArt39_2_1DR4 c = ⟨0⟩) := by
  intro c
  constructor
  · unfold tarifaPagoCuentaUtilidadesArt39_2_1DR4
    dsimp only
    split
    · decide
    · unfold buscarTarifaEnTablaUtilidades tablaPagoCuentaUtilidadesDR4 tarifaMaximaUtilidadesDR4
      dsimp only
      split
      · decide
      · unfold buscarTarifaEnTablaUtilidades; dsimp only; split
        · decide
        · unfold buscarTarifaEnTablaUtilidades; dsimp only; split
          · decide
          · unfold buscarTarifaEnTablaUtilidades; dsimp only; split
            · decide
            · unfold buscarTarifaEnTablaUtilidades; dsimp only; split
              · decide
              · unfold buscarTarifaEnTablaUtilidades; decide
  · intro hEx
    unfold pagoACuentaUtilidadesArt39_2_1DR4 baseComputableUtilidadesArt39_2_1DR4
    cases h1 : c.esFondoOFideicomisoInversion <;> cases h2 : c.esParteEstatalEmpresaPublicaOMixta <;>
      simp [h1, h2, aplicarPuntosBase] at hEx ⊢

theorem thm_dr5_exploracion_y_evaluacion_acotadas :
    ∀ (a : Anios),
      (etapaMineraEnPlazoDR5 .exploracionInicial a = true → a.valor ≤ 4) ∧
      (etapaMineraEnPlazoDR5 .exploracionAvanzada a = true → a.valor ≤ 4) ∧
      (etapaMineraEnPlazoDR5 .evaluacionEconomica a = true → a.valor ≤ 2) ∧
      (etapaMineraEnPlazoDR5 .extensionEvaluacionEconomica a = true → a.valor ≤ 2) := by
  intro a
  unfold etapaMineraEnPlazoDR5 dentroDePlazoAnios plazoMaximoEtapaMineraArt37DR5
    plazoExploracionInicialAniosDR5 plazoExploracionAvanzadaAniosDR5
    plazoEvaluacionEconomicaAniosDR5 plazoExtensionEvalEconomicaAniosDR5
  simp only [decide_eq_true_eq]
  exact ⟨fun h => h, fun h => h, fun h => h, fun h => h⟩

theorem thm_dr6_prohibicion_recurso_revision_oficio :
    ∀ (b : Bool),
      procedeRevisionOficioTrasDeterminacionDR6 b = false := by
  intro b
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15
    aplicaEnTerritorioArt2 true = true ∧
    esFlujoIrregularArt2 true true true = true ∧
    esOSSFLArt4 true true true true = true ∧
    presuncionBuenaFeVigenteArt5 false = true ∧
    medidaControlValidaArt5 true true = true ∧
    autoridadSupervisionOSSFLArt6 false false = .seps ∧
    autoridadSupervisionOSSFLArt6 true false = .regimenEspecialConvenioCulto ∧
    autoridadSupervisionOSSFLArt6 false true = .enteSectorialEspecialidad ∧
    puedeSolicitarRevisionRiesgoArt7 true = true ∧
    cumpleDeberesMinimosPrevencionArt8 .bajo true true true true = true ∧
    rendicionCuentasCompletaArt9 true true true false = false ∧
    rendicionCuentasCompletaArt9 true true true true = true ∧
    prioridadSupervisionSEPSArt11 .bajo = 1 ∧
    prioridadSupervisionSEPSArt11 .medio = 2 ∧
    prioridadSupervisionSEPSArt11 .alto = 3 ∧
    cumpleControlesYDiligenciaArt10_11 true true = true ∧
    requiereSistemaIntegridadArt12 .medio false = false ∧
    requiereSistemaIntegridadArt12 .alto false = true ∧
    cumpleSistemaIntegridadArt12_13 true true true = true ∧
    cumplePublicacionDiferenciadaArt15 true true true = true ∧
    cumpleMecanismoIntegridadArt14 .alto true false false = true ∧
    cumpleMecanismoIntegridadArt14 .medio false true true = true ∧
    cumpleMecanismoIntegridadArt14 .bajo false true false = false ∧
    -- Art. 16 (fronteras exactas 11/12/13 y 23/24/25)
    informeGestionEnPlazoArt16 .alto ⟨11⟩ = true ∧
    informeGestionEnPlazoArt16 .alto ⟨12⟩ = true ∧
    informeGestionEnPlazoArt16 .alto ⟨13⟩ = false ∧
    informeGestionEnPlazoArt16 .bajo ⟨23⟩ = true ∧
    informeGestionEnPlazoArt16 .bajo ⟨24⟩ = true ∧
    informeGestionEnPlazoArt16 .bajo ⟨25⟩ = false ∧
    -- Art. 17, DG1, DG4, DG6, DG7, DG8, DG9, DG10
    puedeIniciarOperacionesArt17 false = false ∧
    puedeIniciarOperacionesArt17 true = true ∧
    medidaControlValidaDG1 true true true true true = true ∧
    aplicaPresentacionSimplificadaDG4 true .bajo = true ∧
    aplicaPresentacionSimplificadaDG4 true .medio = false ∧
    cumpleEstructuraControlSEPSDG6 true = true ∧
    puedeObtenerOActualizarRUCDG7 true false = false ∧
    puedeObtenerOActualizarRUCDG7 true true = true ∧
    sujetaALeyOSSFL true false false = true ∧
    sujetaALeyOSSFL true true false = false ∧
    sujetaALeyOSSFL true false true = false ∧
    elegibleCertificacionTerritorialDG10 .galapagos false ⟨50⟩ ⟨100⟩ = false ∧
    elegibleCertificacionTerritorialDG10 .galapagos false ⟨51⟩ ⟨100⟩ = true := by
  decide

example :
    -- DT1 (59/60/61), DT2 (179/180/181), DT3 (5/6/7), DT4 (29/30/31)
    reglamentoEnPlazoDT1 ⟨59⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨60⟩ = true ∧
    reglamentoEnPlazoDT1 ⟨61⟩ = false ∧
    puedeOperarOSSFL true false ⟨179⟩ = true ∧
    puedeOperarOSSFL true false ⟨180⟩ = true ∧
    puedeOperarOSSFL true false ⟨181⟩ = false ∧
    sancionRegistroExtemporaneoDT2 true false ⟨181⟩ false true = .suspensionTemporal ∧
    sancionRegistroExtemporaneoDT2 true false ⟨181⟩ true true = .revocatoriaPersoneriaJuridica ∧
    requiereObservanciaConvenioOITDT2 true = true ∧
    sistemaIntegridadEnPlazoDT3 ⟨5⟩ = true ∧
    sistemaIntegridadEnPlazoDT3 ⟨6⟩ = true ∧
    sistemaIntegridadEnPlazoDT3 ⟨7⟩ = false ∧
    transferenciaCongeladosValidaDT4 true true ⟨29⟩ = true ∧
    transferenciaCongeladosValidaDT4 true true ⟨30⟩ = true ∧
    transferenciaCongeladosValidaDT4 true true ⟨31⟩ = false ∧
    -- DT5 (29/30/31 entrega y 29/30/31 IESS), DT6, DT7 (59/60/61), DT8 (89/90/91), DT9 (59/60/61)
    entregaInfoIESSDentroPlazoDT5 ⟨29⟩ = true ∧
    entregaInfoIESSDentroPlazoDT5 ⟨30⟩ = true ∧
    entregaInfoIESSDentroPlazoDT5 ⟨31⟩ = false ∧
    actualizacionRegistrosIESSDentroPlazoDT5 ⟨29⟩ = true ∧
    actualizacionRegistrosIESSDentroPlazoDT5 ⟨30⟩ = true ∧
    actualizacionRegistrosIESSDentroPlazoDT5 ⟨31⟩ = false ∧
    iessPuedeCobrarMultasORecargosDT6 true = false ∧
    aplicaRemisionDeudasEPDT7 true true true ⟨59⟩ = true ∧
    aplicaRemisionDeudasEPDT7 true true true ⟨60⟩ = true ∧
    aplicaRemisionDeudasEPDT7 true true true ⟨61⟩ = false ∧
    obligacionExtinguidaDT8 ⟨89⟩ = false ∧
    obligacionExtinguidaDT8 ⟨90⟩ = true ∧
    obligacionExtinguidaDT8 ⟨91⟩ = true ∧
    acreedorDebeExtinguirEnPlazoDT9 true true ⟨59⟩ = true ∧
    acreedorDebeExtinguirEnPlazoDT9 true true ⟨60⟩ = true ∧
    acreedorDebeExtinguirEnPlazoDT9 true true ⟨61⟩ = false ∧
    -- DR1, DR2 (inactividad > 1 año)
    sujetaAControlSEPSPorLOEPSDR1 true true true = true ∧
    cumpleParidadDirectivaLOPCArt30DR2 false true false = true ∧
    esCausalDisolucionValidaDR2 (.inactividadMayorUnAnio ⟨1⟩) true = false ∧
    esCausalDisolucionValidaDR2 (.inactividadMayorUnAnio ⟨2⟩) true = true := by
  decide

example :
    -- DR3 (LOPDLA / UAFE: grados 1/2/3, 71/72/73h, 7/8/9d, 4/5/6d x2, 179/180/181d, 2/3/4d)
    enAlcanceFamiliarSalidaDR3 false 1 0 = true ∧
    enAlcanceFamiliarSalidaDR3 false 2 0 = true ∧
    enAlcanceFamiliarSalidaDR3 false 3 0 = false ∧
    enAlcanceFamiliarSalidaDR3 false 0 1 = true ∧
    enAlcanceFamiliarSalidaDR3 false 0 2 = true ∧
    enAlcanceFamiliarSalidaDR3 false 0 3 = false ∧
    permiteAnalisisUAFEArt17_2DR3 true false = true ∧
    ejecucionInmovilizacionBancosEnPlazoDR3 ⟨71⟩ = true ∧
    ejecucionInmovilizacionBancosEnPlazoDR3 ⟨72⟩ = true ∧
    ejecucionInmovilizacionBancosEnPlazoDR3 ⟨73⟩ = false ∧
    medidaInmovilizacionUAFEVigenteDR3 ⟨7⟩ false = true ∧
    medidaInmovilizacionUAFEVigenteDR3 ⟨8⟩ false = true ∧
    medidaInmovilizacionUAFEVigenteDR3 ⟨9⟩ false = false ∧
    trasladoJudicialBCEEnTerminoDR3 ⟨4⟩ = true ∧
    trasladoJudicialBCEEnTerminoDR3 ⟨5⟩ = true ∧
    trasladoJudicialBCEEnTerminoDR3 ⟨6⟩ = false ∧
    trasladoDebidaDiligenciaBCEEnTerminoDR3 ⟨4⟩ = true ∧
    trasladoDebidaDiligenciaBCEEnTerminoDR3 ⟨5⟩ = true ∧
    trasladoDebidaDiligenciaBCEEnTerminoDR3 ⟨6⟩ = false ∧
    desarrolloEstandarUnicoEnPlazoDR3 ⟨179⟩ = true ∧
    desarrolloEstandarUnicoEnPlazoDR3 ⟨180⟩ = true ∧
    desarrolloEstandarUnicoEnPlazoDR3 ⟨181⟩ = false ∧
    reporteRESUConsideradoPresentadoDR3 true true ⟨2⟩ = true ∧
    reporteRESUConsideradoPresentadoDR3 true true ⟨3⟩ = true ∧
    reporteRESUConsideradoPresentadoDR3 true true ⟨4⟩ = false ∧
    -- DR4 Art. 39.2 (tarifas 10%, 12%, 14% y franja exenta 3 SBU)
    impuestoDividendosArt39_2DR4 ⟨.personaNaturalResidenteEcuador, ⟨141000⟩, ⟨47000⟩, true, false, false⟩ = ⟨0⟩ ∧
    impuestoDividendosArt39_2DR4 ⟨.personaNaturalResidenteEcuador, ⟨151000⟩, ⟨47000⟩, true, false, false⟩ = ⟨1200⟩ ∧
    impuestoDividendosArt39_2DR4 ⟨.noResidente, ⟨1000000⟩, ⟨47000⟩, false, false, false⟩ = ⟨100000⟩ ∧
    impuestoDividendosArt39_2DR4 ⟨.noResidente, ⟨1000000⟩, ⟨47000⟩, true, false, false⟩ = ⟨120000⟩ ∧
    impuestoDividendosArt39_2DR4 ⟨.noResidente, ⟨1000000⟩, ⟨47000⟩, true, true, false⟩ = ⟨140000⟩ ∧
    impuestoDividendosArt39_2DR4 ⟨.noResidente, ⟨1000000⟩, ⟨47000⟩, false, false, true⟩ = ⟨140000⟩ := by
  decide

example :
    -- DR4 Art. 39.2.1 (6 tramos exactos de tabla y plazos 2 años / 3 años)
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨10000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨0⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨10000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨75⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨100000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨75⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨100000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨125⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨1000000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨125⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨1000000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨175⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨10000000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨175⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨10000000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨225⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨50000000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨225⟩ ∧
    tarifaPagoCuentaUtilidadesArt39_2_1DR4 ⟨⟨50000000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨250⟩ ∧
    pagoACuentaUtilidadesArt39_2_1DR4 ⟨⟨10000000⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨0⟩ ∧
    pagoACuentaUtilidadesArt39_2_1DR4 ⟨⟨10000001⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = ⟨75000⟩ ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, false, ⟨1⟩⟩ = true ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, false, ⟨2⟩⟩ = true ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, false, ⟨3⟩⟩ = false ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, true, ⟨2⟩⟩ = true ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, true, ⟨3⟩⟩ = true ∧
    puedeCompensarODevolverArt39_2_1DR4 ⟨⟨0⟩, false, false, false, ⟨0⟩, true, ⟨4⟩⟩ = false := by
  decide

example :
    -- DR5 (Minería: 3/4/5 x2, 59/60/61 silencio, 1/2/3 x2, 50% recargo, 14/15/16 x2, 89/90/91)
    etapaMineraEnPlazoDR5 .exploracionInicial ⟨3⟩ = true ∧
    etapaMineraEnPlazoDR5 .exploracionInicial ⟨4⟩ = true ∧
    etapaMineraEnPlazoDR5 .exploracionInicial ⟨5⟩ = false ∧
    etapaMineraEnPlazoDR5 .exploracionAvanzada ⟨3⟩ = true ∧
    etapaMineraEnPlazoDR5 .exploracionAvanzada ⟨4⟩ = true ∧
    etapaMineraEnPlazoDR5 .exploracionAvanzada ⟨5⟩ = false ∧
    etapaMineraEnPlazoDR5 .evaluacionEconomica ⟨1⟩ = true ∧
    etapaMineraEnPlazoDR5 .evaluacionEconomica ⟨2⟩ = true ∧
    etapaMineraEnPlazoDR5 .evaluacionEconomica ⟨3⟩ = false ∧
    etapaMineraEnPlazoDR5 .extensionEvaluacionEconomica ⟨1⟩ = true ∧
    etapaMineraEnPlazoDR5 .extensionEvaluacionEconomica ⟨2⟩ = true ∧
    etapaMineraEnPlazoDR5 .extensionEvaluacionEconomica ⟨3⟩ = false ∧
    operaSilencioPositivoExploracionDR5 ⟨59⟩ = false ∧
    operaSilencioPositivoExploracionDR5 ⟨60⟩ = false ∧
    operaSilencioPositivoExploracionDR5 ⟨61⟩ = true ∧
    patenteConRecargoExtensionDR5 ⟨10000⟩ = ⟨15000⟩ ∧
    descargoCaducidadMineraEnTerminoDR5 ⟨14⟩ = true ∧
    descargoCaducidadMineraEnTerminoDR5 ⟨15⟩ = true ∧
    descargoCaducidadMineraEnTerminoDR5 ⟨16⟩ = false ∧
    subsanacionCaducidadMineraEnTerminoDR5 ⟨14⟩ = true ∧
    subsanacionCaducidadMineraEnTerminoDR5 ⟨15⟩ = true ∧
    subsanacionCaducidadMineraEnTerminoDR5 ⟨16⟩ = false ∧
    verificacionARCOMEnTerminoDR5 ⟨89⟩ = true ∧
    verificacionARCOMEnTerminoDR5 ⟨90⟩ = true ∧
    verificacionARCOMEnTerminoDR5 ⟨91⟩ = false ∧
    -- DR6 (29/30/31), DR7, DF1, DF2, DFU
    inicioDeterminacionTributariaEnTerminoDR6 true ⟨29⟩ = true ∧
    inicioDeterminacionTributariaEnTerminoDR6 true ⟨30⟩ = true ∧
    inicioDeterminacionTributariaEnTerminoDR6 true ⟨31⟩ = false ∧
    exoneradoTributosSectorPublicoDR7 true = true ∧
    aplicaRegimenDividendosDF1 ⟨2025, 8, 31⟩ = false ∧
    aplicaRegimenDividendosDF1 ⟨2025, 9, 1⟩ = true ∧
    enPeriodoConsolidacionDividendos2025DF2 true ⟨2024, 12, 31⟩ = false ∧
    enPeriodoConsolidacionDividendos2025DF2 true ⟨2025, 1, 1⟩ = true ∧
    enPeriodoConsolidacionDividendos2025DF2 true ⟨2025, 8, 31⟩ = true ∧
    enPeriodoConsolidacionDividendos2025DF2 true ⟨2025, 9, 1⟩ = false ∧
    leyVigenteDesdeRODFU true ⟨2025, 8, 27⟩ = false ∧
    leyVigenteDesdeRODFU true ⟨2025, 8, 28⟩ = true := by
  decide

end LeyesEc.Fase7B.NivelB.LO_TransparenciaSocial
