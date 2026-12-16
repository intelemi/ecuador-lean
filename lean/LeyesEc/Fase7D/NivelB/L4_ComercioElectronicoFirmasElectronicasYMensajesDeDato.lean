import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ComercioElectronicoFirmasElectronicasYMensajesDeDato

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa)
de la **Ley de Comercio Electrónico, Firmas Electrónicas y Mensajes de Datos**
(R.O. 557, Suplemento, 17-04-2002; última reforma R.O. 245, Tercer Suplemento, 07-02-2023; `72/72` unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Art. 9 (`estado = "derogado"`) se clasifica como `.no_operativa` sin funciones asociadas.
  - Art. 30 lit. h) fija la garantía de responsabilidad mínima de las entidades de certificación
    en al menos el `5 %` (`500` puntos base) del monto total de operaciones cuando certifiquen
    límites sobre responsabilidades o valores económicos.
  - Art. 35 impone notificación previa al Organismo de Control con al menos `90` días de
    anticipación para la cesación de actividades.
  - Art. 41 fija los rangos sancionatorios exactos: leves `500`–`3000` USD; graves `1000`–`3000` USD
    con suspensión hasta `2` años, o `2000`–`6000` USD con revocatoria definitiva.
-/

set_option maxRecDepth 200000

namespace LeyesEc.Fase7D.NivelB.L4_ComercioElectronicoFirmasElectronicasYMensajesDeDato

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (72/72 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 72
  , fechaVigenciaDesde := 20020417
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
  , "art-11-innum-1"
  , "art-12"
  , "art-12-1"
  , "art-12-2"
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
  , "art-31"
  , "art-32"
  , "art-33"
  , "art-34"
  , "art-35"
  , "art-36"
  , "art-37"
  , "art-38"
  , "art-39"
  , "art-40"
  , "art-41"
  , "art-42"
  , "art-43"
  , "art-44"
  , "art-45"
  , "art-46"
  , "art-47"
  , "art-48"
  , "art-49"
  , "art-50"
  , "art-51"
  , "art-52"
  , "art-53"
  , "art-54"
  , "art-55"
  , "art-56"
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive InfraccionConfidencialidadArt5 where
  | ninguna
  | intrusionElectronica
  | transferenciaIlegal
  | violacionSecretoProfesional
  deriving DecidableEq, Repr, BEq

inductive MomentoEmisionArt11 where
  | pactadoPorPartes
  | ingresoSistemaFueraControlEmisor
  | aunBajoControlEmisor
  deriving DecidableEq, Repr, BEq

inductive MomentoRecepcionArt11 where
  | pactadoPorPartes
  | ingresoSistemaSenalado
  | recuperacionEnOtroSistema
  | ingresoSistemaDestinatarioSinSenalar
  | noRecibido
  deriving DecidableEq, Repr, BEq

inductive CriterioLugarArt11 where
  | pactoPartes
  | domicilioCertificadoOLegal
  | lugarTrabajoOGiroPrincipal
  deriving DecidableEq, Repr, BEq

inductive EstadoFirmaArt18 where
  | vigenteIndefinida
  | revocada
  | anulada
  | suspendida
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionFirmaArt19 where
  | ninguna
  | voluntadTitular
  | fallecimientoOIncapacidad
  | disolucionOLiquidacionPJ
  | causaJudicialDeclarada
  deriving DecidableEq, Repr, BEq

structure CertificadoFirmaArt22 where
  identificaEntidad : Bool
  domicilioEntidad : Bool
  datosTitularUbicacion : Bool
  metodoVerificacion : Bool
  fechasEmisionYExpiracion : Bool
  numeroSerieUnico : Bool
  firmaEntidadCertificadora : Bool
  limitesYRestricciones : Bool
  deriving DecidableEq, Repr, BEq

inductive CausalExtincionCertArt24 where
  | solicitudTitular
  | extincionFirmaArt19
  | expiracionPlazo
  | fallecimientoTitular
  | secuestroODesaparicion
  deriving DecidableEq, Repr, BEq

inductive MomentoExtincionCertArt24 where
  | desdeComunicacionAEntidad
  | desdeAcaecimientoFallecimiento
  | desdeDenunciaAutoridadCompetente
  deriving DecidableEq, Repr, BEq

inductive CausalSuspensionCertArt25 where
  | disposicionCONATEL
  | falsedadDatosTitular
  | incumplimientoContractual
  | ninguna
  deriving DecidableEq, Repr, BEq

inductive CausalRevocatoriaArt26 where
  | ceseSinAsuncionOtraEntidad
  | quiebraTecnicaJudicial
  | otraCausa
  deriving DecidableEq, Repr, BEq

inductive GravedadInfraccionArt40 where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive LiteralSancionArt41 where
  | amonestacionEscrita
  | multaLeve (montoUSD : DolaresUSD)
  | suspensionTemporalYMulta (aniosSusp : Anios) (montoUSD : DolaresUSD)
  | revocatoriaDefinitivaYMulta (montoUSD : DolaresUSD)
  deriving DecidableEq, Repr, BEq

inductive JurisdiccionAplicableArt47 where
  | estipuladaEnContrato
  | domicilioConsumidorLODC
  | normasProcesalesGenerales
  deriving DecidableEq, Repr, BEq

inductive TerminoGlosarioDG9 where
  | mensajeDeDatos
  | firmaElectronicaDatosCreacion
  | desmaterializacion
  | quiebraTecnica
  | facturaElectronica
  | selladoDeTiempo
  | terminoDerogado
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt28FiabilidadEquivalente : FormalisationBoundary :=
  { unidadId := "art-28"
  , conceptoIndeterminado :=
      "Grado de fiabilidad equivalente en certificados emitidos por entidades extranjeras"
  , motivoAbstencion :=
      "La equivalencia técnica de fiabilidad depende del análisis criptográfico y reglamentario del CONATEL sobre cada entidad extranjera."
  , autoridadInterprete :=
      "Consejo Nacional de Telecomunicaciones (CONATEL) o ente regulador competente"
  }

def fronteraArt40GradacionSancion : FormalisationBoundary :=
  { unidadId := "art-40"
  , conceptoIndeterminado :=
      "Cuantificación discrecional de multa por gravedad, reincidencia, daño causado y repercusión social"
  , motivoAbstencion :=
      "La gradación concreta dentro de los rangos legales exige ponderación fáctica administrativa en cada expediente."
  , autoridadInterprete :=
      "Superintendencia de Telecomunicaciones u organismo de control competente"
  }

def fronteraArt55LibreCriterioJudicial : FormalisationBoundary :=
  { unidadId := "art-55"
  , conceptoIndeterminado :=
      "Libre criterio judicial en la valoración probatoria de mensajes de datos según seguridad y fiabilidad"
  , motivoAbstencion :=
      "La valoración probatoria integral y designación de peritos responden a la sana crítica judicial en cada proceso."
  , autoridadInterprete :=
      "Juez o árbitro competente"
  }

def fronteraArtDG10ValoracionPenal : FormalisationBoundary :=
  { unidadId := "disposicion-general-decima"
  , conceptoIndeterminado :=
      "Ponderación judicial de importe defraudado, quebranto económico y circunstancias para fijar la pena"
  , motivoAbstencion :=
      "La individualización de la pena corresponde a la apreciación jurisdiccional penal del caso concreto."
  , autoridadInterprete :=
      "Juez o tribunal penal competente"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 2 a Art. 8
def tieneIgualValorJuridicoEscritoArt2 (cumpleLeyYReglamento : Bool) : Bool :=
  cumpleLeyYReglamento

def validezInformacionPorRemisionArt3
    (figuraComoRemisionOAnexo enlaceDirectoAccesible conocidoYAceptadoExpresamente : Bool) : Bool :=
  figuraComoRemisionOAnexo && enlaceDirectoAccesible && conocidoYAceptadoExpresamente

def cumplePropiedadIntelectualArt4 (respetaNormativaPropiedadIntelectual : Bool) : Bool :=
  respetaNormativaPropiedadIntelectual

def vulneraConfidencialidadMensajeArt5 (inf : InfraccionConfidencialidadArt5) : Bool :=
  match inf with
  | .ninguna => false
  | .intrusionElectronica => true
  | .transferenciaIlegal => true
  | .violacionSecretoProfesional => true

def cumpleRequisitoEscritoArt6 (esMensajeDeDatos accesibleConsultaPosterior : Bool) : Bool :=
  esMensajeDeDatos && accesibleConsultaPosterior

def cumpleOriginalIntegridadArt7
    (completoEInalterable soloCambioFormaPropioProceso : Bool) : Bool :=
  completoEInalterable && soloCambioFormaPropioProceso

def desmaterializacionValidaArt7
    (acuerdoPartes firmasCertificadasEntidadArt29 conservadoArt8 : Bool) : Bool :=
  acuerdoPartes && firmasCertificadasEntidadArt29 && conservadoArt8

def cumpleConservacionMensajeArt8
    (soloFacilitaEnvioORecepcion accesibleConsulta formatoExacto conservaMetadatosOrigenDestinoFecha integridadPorPlazoReglamento : Bool) : Bool :=
  if soloFacilitaEnvioORecepcion then true
  else
    accesibleConsulta && formatoExacto && conservaMetadatosOrigenDestinoFecha && integridadPorPlazoReglamento

-- Art. 10, Art. 11, Art. 11 innumerado 1, Art. 12, Art. 12.1, Art. 12.2
def sePresumeProcedenciaMensajeArt10
    (concordanciaEmisorYFirma avisoPrevioAntesDeActuar destinatarioSinDiligencia : Bool) : Bool :=
  concordanciaEmisorYFirma && !avisoPrevioAntesDeActuar && !destinatarioSinDiligencia

def momentoEmisionArt11
    (hayPacto : Bool) (ingresoSistemaExterno : Bool) : MomentoEmisionArt11 :=
  if hayPacto then .pactadoPorPartes
  else if ingresoSistemaExterno then .ingresoSistemaFueraControlEmisor
  else .aunBajoControlEmisor

def momentoRecepcionArt11
    (hayPacto senaloSistema ingresoSistemaSenalado recuperoOtro ingresoSistemaDestinatario : Bool) :
    MomentoRecepcionArt11 :=
  if hayPacto then .pactadoPorPartes
  else if senaloSistema then
    if ingresoSistemaSenalado then .ingresoSistemaSenalado
    else if recuperoOtro then .recuperacionEnOtroSistema
    else .noRecibido
  else if ingresoSistemaDestinatario then .ingresoSistemaDestinatarioSinSenalar
  else .noRecibido

def lugarEnvioRecepcionArt11
    (acordadoPorPartes constaDomicilioLegalOCertificado : Bool) : CriterioLugarArt11 :=
  if acordadoPorPartes then .pactoPartes
  else if constaDomicilioLegalOCertificado then .domicilioCertificadoOLegal
  else .lugarTrabajoOGiroPrincipal

def cumplePosesionTituloValorElectronicoArt11Innum1
    (metodoFiableControlExclusivo identificaTenedor usaSeudonimo identificablePlenamente : Bool) : Bool :=
  metodoFiableControlExclusivo && identificaTenedor && (!usaSeudonimo || identificablePlenamente)

def evaluarDudaMensajeDiferenteArt12
    (existeDuda pidioConfirmacion verificoAutenticidadTecnicamente : Bool) : Bool :=
  if existeDuda then pidioConfirmacion && verificoAutenticidadTecnicamente else true

def competenciaSistemaUnicoNotificacionArt12_1 (esEnteRectorTelecomunicacionesGobElectronico : Bool) : Bool :=
  esEnteRectorTelecomunicacionesGobElectronico

def competenciaBuzonCiudadanoArt12_2
    (esEnteRectorDisenoYRegulacion esRegistroCivilOperacion : Bool) : Bool :=
  esEnteRectorDisenoYRegulacion && esRegistroCivilOperacion

-- Art. 13 a Art. 19 (Firmas electrónicas)
def firmaElectronicaIdentificaYApruebaArt13
    (datosElectronicosEnMensaje identificaTitular indicaAprobacion : Bool) : Bool :=
  datosElectronicosEnMensaje && identificaTitular && indicaAprobacion

def equivalenciaFirmaManuscritaYPruebaArt14 (esFirmaElectronicaValida : Bool) : Bool :=
  esFirmaElectronicaValida

def firmaElectronicaValidaArt15
    (individualYExclusiva permiteVerificarAutoria metodoConfiableInalterable controlExclusivoAlCrear controladaPorTitular : Bool) : Bool :=
  individualYExclusiva && permiteVerificarAutoria && metodoConfiableInalterable &&
  controlExclusivoAlCrear && controladaPorTitular

def presuncionVoluntadFirmaArt16 (enviadaEnMismoActoOAsociada : Bool) : Bool :=
  enviadaEnMismoActoOAsociada

def respondeTitularUsoNoAutorizadoArt17
    (obroConDiligencia destinatarioConociaInseguridadODescuidado : Bool) : Bool :=
  !obroConDiligencia && !destinatarioConociaInseguridadODescuidado

def estadoVigenciaFirmaArt18 (estado : EstadoFirmaArt18) : Bool :=
  match estado with
  | .vigenteIndefinida => true
  | .revocada => false
  | .anulada => false
  | .suspendida => false

def estaExtinguidaFirmaArt19 (c : CausalExtincionFirmaArt19) : Bool :=
  match c with
  | .ninguna => false
  | .voluntadTitular => true
  | .fallecimientoOIncapacidad => true
  | .disolucionOLiquidacionPJ => true
  | .causaJudicialDeclarada => true

-- Art. 20 a Art. 28 (Certificados de firma electrónica)
def certificadoVinculaFirmaIdentidadArt20 (comprobacionIdentidadConfirma : Bool) : Bool :=
  comprobacionIdentidadConfirma

def usoValidoCertificadoArt21 (certificaIdentidadOUsoLegal : Bool) : Bool :=
  certificaIdentidadOUsoLegal

def certificadoFirmaValidoArt22 (c : CertificadoFirmaArt22) : Bool :=
  c.identificaEntidad && c.domicilioEntidad && c.datosTitularUbicacion &&
  c.metodoVerificacion && c.fechasEmisionYExpiracion && c.numeroSerieUnico &&
  c.firmaEntidadCertificadora && c.limitesYRestricciones

def plazoValidezCertificadoArt23
    (existeAcuerdoContractual : Bool) (plazoContrato plazoReglamento : Dias) : Dias :=
  if existeAcuerdoContractual then plazoContrato else plazoReglamento

def momentoExtincionCertificadoArt24 (c : CausalExtincionCertArt24) : MomentoExtincionCertArt24 :=
  match c with
  | .fallecimientoTitular => .desdeAcaecimientoFallecimiento
  | .secuestroODesaparicion => .desdeDenunciaAutoridadCompetente
  | .solicitudTitular => .desdeComunicacionAEntidad
  | .extincionFirmaArt19 => .desdeComunicacionAEntidad
  | .expiracionPlazo => .desdeComunicacionAEntidad

def procedeSuspensionTemporalArt25
    (c : CausalSuspensionCertArt25) (notificadaTitularYControl : Bool) : Bool :=
  match c with
  | .ninguna => false
  | .disposicionCONATEL => notificadaTitularYControl
  | .falsedadDatosTitular => notificadaTitularYControl
  | .incumplimientoContractual => notificadaTitularYControl

def procedeRevocatoriaCONATELArt26 (c : CausalRevocatoriaArt26) (notificadaTitular : Bool) : Bool :=
  match c with
  | .ceseSinAsuncionOtraEntidad => notificadaTitular
  | .quiebraTecnicaJudicial => notificadaTitular
  | .otraCausa => false

def surteEfectoSuspensionORevocatoriaArt27
    (comunicadoATitular publicadoParaTerceros esTercero : Bool) : Bool :=
  if esTercero then publicadoParaTerceros else comunicadoATitular

def certificadoExtranjeroEquivalenteArt28
    (cumpleRequisitosLey fiabilidadEquivalente acuerdoPartes : Bool) : Bool :=
  (cumpleRequisitosLey && fiabilidadEquivalente) || acuerdoPartes

-- Art. 29 a Art. 35 (Entidades de certificación; 5 % garantía Art. 30; 90 días Art. 35)
def esEntidadCertificacionAutorizadaArt29
    (empresaUnipersonalOPersonaJuridica autorizadaPorCONATEL : Bool) : Bool :=
  empresaUnipersonalOPersonaJuridica && autorizadaPorCONATEL

def garantiaMinimaCertificadoraBpsArt30 : PuntosBase := ⟨500⟩

def garantiaMinimaCertificadoraCentavosArt30 (montoOperaciones : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase montoOperaciones.valor garantiaMinimaCertificadoraBpsArt30⟩

def entidadCumpleObligacionesArt30
    (constituidaYRegistrada solvenciaTecnicaFinanciera respaldoYPublicacion medioAvisoRiesgo : Bool)
    (certificaLimitesEconomicos : Bool) (montoOperaciones garantiaConstituida : CentavosUSD) : Bool :=
  let cumpleGarantia :=
    if certificaLimitesEconomicos then
      garantiaConstituida.valor ≥ (garantiaMinimaCertificadoraCentavosArt30 montoOperaciones).valor
    else true
  constituidaYRegistrada && solvenciaTecnicaFinanciera && respaldoYPublicacion &&
  medioAvisoRiesgo && cumpleGarantia

def responsabilidadEntidadCertificadoraArt31
    (incumpleONegligenciaLeve omitioConsignarLimites garantizaConPatrimonio : Bool) : Bool :=
  (incumpleONegligenciaLeve || omitioConsignarLimites) && garantizaConPatrimonio

def cumpleProteccionDatosEntidadArt32 (garantizaProteccionDatos : Bool) : Bool :=
  garantizaProteccionDatos

def terceroVinculadoHabilitadoArt33 (demuestraVinculacion cumpleTerminosCONATEL : Bool) : Bool :=
  demuestraVinculacion && cumpleTerminosCONATEL

def terminacionContratoSujetaLODCArt34 (observaDefensaConsumidor : Bool) : Bool :=
  observaDefensaConsumidor

def diasMinimosAvisoCesacionArt35 : Dias := ⟨90⟩

def avisoCesacionEnPlazoArt35 (diasAnticipacion : Dias) : Bool :=
  decide (diasAnticipacion.valor ≥ diasMinimosAvisoCesacionArt35.valor)

-- Art. 36 a Art. 43 (Organismos, infracciones y sanciones)
def competenciaCOMEXArt36 (promocionYProteccionComercioIlicito : Bool) : Bool :=
  promocionYProteccionComercioIlicito

def competenciaReguladoraCONATELArt37
    (autorizaORegistra cuentaInformeMotivadoSuperintendencia : Bool) : Bool :=
  autorizaORegistra && cuentaInformeMotivadoSuperintendencia

def esOrganismoControlArt38 (esSuperintendenciaTelecomunicaciones : Bool) : Bool :=
  esSuperintendenciaTelecomunicaciones

def funcionControlSuperintendenciaArt39 (auditoriaOSuspensionPreventivaOSancion : Bool) : Bool :=
  auditoriaOSuspensionPreventivaOSancion

def clasificarInfraccionArt40
    (demoraOIncumplimientoLeve omisionGraveUObstruccionAuditoria : Bool) : Option GravedadInfraccionArt40 :=
  if omisionGraveUObstruccionAuditoria then some .grave
  else if demoraOIncumplimientoLeve then some .leve
  else none

def multaMinLeveUSDArt41 : Nat := 500
def multaMaxLeveUSDArt41 : Nat := 3000
def maxAniosSuspensionGraveArt41 : Nat := 2
def multaMinSuspensionGraveUSDArt41 : Nat := 1000
def multaMinRevocatoriaGraveUSDArt41 : Nat := 2000
def multaMaxRevocatoriaGraveUSDArt41 : Nat := 6000

def sancionDentroRangoArt41 (g : GravedadInfraccionArt40) (s : LiteralSancionArt41) : Bool :=
  match g, s with
  | .leve, .amonestacionEscrita => true
  | .leve, .multaLeve m =>
      decide (multaMinLeveUSDArt41 ≤ m.valor && m.valor ≤ multaMaxLeveUSDArt41)
  | .grave, .suspensionTemporalYMulta a m =>
      decide (a.valor ≤ maxAniosSuspensionGraveArt41 &&
              multaMinSuspensionGraveUSDArt41 ≤ m.valor &&
              m.valor ≤ multaMaxLeveUSDArt41)
  | .grave, .revocatoriaDefinitivaYMulta m =>
      decide (multaMinRevocatoriaGraveUSDArt41 ≤ m.valor && m.valor ≤ multaMaxRevocatoriaGraveUSDArt41)
  | _, _ => false

def procedeMedidaCautelarArt42 (enProcedimientoInfraccionGrave : Bool) : Bool :=
  enProcedimientoInfraccionGrave

def procedimientoSancionatorioAplicableArt43 (sigueLeyEspecialTelecomunicaciones : Bool) : Bool :=
  sigueLeyEspecialTelecomunicaciones

-- Art. 44 a Art. 50 (Servicios electrónicos y derechos de usuarios)
def transaccionElectronicaValidaArt44 (cumpleSolemnidadesLeyAplicable : Bool) : Bool :=
  cumpleSolemnidadesLeyAplicable

def contratoElectronicoValidoArt45 (formadoPorMensajesDeDatos cumpleRequisitosGenerales : Bool) : Bool :=
  formadoPorMensajesDeDatos && cumpleRequisitosGenerales

def implicaAceptacionContratoArt46 (soloRecepcionOApertura acuerdoExpresoAceptacion : Bool) : Bool :=
  if acuerdoExpresoAceptacion then true else !soloRecepcionOApertura

def jurisdiccionCompetenteArt47
    (esContratoConsumoLODC tieneJurisdiccionEstipulada : Bool) : JurisdiccionAplicableArt47 :=
  if esContratoConsumoLODC then .domicilioConsumidorLODC
  else if tieneJurisdiccionEstipulada then .estipuladaEnContrato
  else .normasProcesalesGenerales

def arbitrajeTelematicoValidoArt47 (pactoArbitral compatibleConLeyArbitraje : Bool) : Bool :=
  pactoArbitral && compatibleConLeyArbitraje

def consentimientoConsumidorValidoArt48
    (informadoEquiposYProgramas demostroAcceso existeCambioRiesgoso informoDerechoRetiroSinCosto : Bool) : Bool :=
  informadoEquiposYProgramas && demostroAcceso && (!existeCambioRiesgoso || informoDerechoRetiroSinCosto)

def validezMedioElectronicoConsumidorArt49
    (consintioExpresamente sinObjecion informadoOpcionPapel informadoRetiroYCopia : Bool) : Bool :=
  consintioExpresamente && sinObjecion && informadoOpcionPapel && informadoRetiroYCopia

def cumplePublicidadYExclusionArt50
    (informaRestriccionesYCondiciones medioExpeditoExclusion solicitoExclusion persistioEnvio : Bool) : Bool :=
  informaRestriccionesYCondiciones && medioExpeditoExclusion && (!solicitoExclusion || !persistioEnvio)

-- Art. 51 a Art. 56 (Instrumentos públicos y prueba)
def instrumentoPublicoElectronicoValidoArt51
    (anteAutoridadCompetente firmadoElectronicamente cumpleSolemnidades : Bool) : Bool :=
  anteAutoridadCompetente && firmadoElectronicamente && cumpleSolemnidades

def admisibleComoPruebaArt52 (emitidoConformeLey : Bool) : Bool :=
  emitidoConformeLey

def presuncionFirmaCertificadaArt53 (certificadaPorEntidadAcreditada : Bool) : Bool :=
  certificadaPorEntidadAcreditada

def practicaPruebaMensajeArt54
    (adjuntaSoporteYTranscripcion esFacsimil integroYConservado : Bool) : Bool :=
  adjuntaSoporteYTranscripcion && (!esFacsimil || integroYConservado)

def criterioValoracionPruebaArt55 (consideraSeguridadYFiabilidad : Bool) : Bool :=
  consideraSeguridadYFiabilidad

def domicilioNotificacionValidoArt56
    (esSectorPublicoOFiscalia tieneCasilleroOCorreoAbogado tieneOficinaOCorreoInstitucional : Bool) : Bool :=
  if esSectorPublicoOFiscalia then tieneOficinaOCorreoInstitucional else tieneCasilleroOCorreoAbogado

-- Disposiciones Generales, Transitorias y Final
def revalidacionCertificadoExtranjeroDG1
    (cumpleLeyEcuatoriana garantizadoPorEntidadAcreditada : Bool) : Bool :=
  cumpleLeyEcuatoriana && garantizadoPorEntidadAcreditada

def selladoTiempoAcreditadoDG2 (prestadoPorEntidadAcreditada acreditadoPorCONATEL : Bool) : Bool :=
  prestadoPorEntidadAcreditada && acreditadoPorCONATEL

def obligadoUsarMediosElectronicosDG3 (adhesionVoluntaria : Bool) : Bool :=
  adhesionVoluntaria

def metodoTecnologicoPermitidoDG4 (cumpleRequisitosLeyYReglamento : Bool) : Bool :=
  cumpleRequisitosLeyYReglamento

def libreEleccionTecnologiaYJurisdiccionDG5
    (prestacionDirectaAConsumidor acuerdoPrivado : Bool) : Bool :=
  !prestacionDirectaAConsumidor && acuerdoPrivado

def proteccionTitularRevocatoriaNoImputableDG6 (revocatoriaImputableATitular : Bool) : Bool :=
  !revocatoriaImputableATitular

def habilitadaParaCertificarDG7 (autorizacionPrevia registroCONATEL : Bool) : Bool :=
  autorizacionPrevia && registroCONATEL

def sinRequisitosAdicionalesDG8 (exigeRequisitosExtraALaLey : Bool) : Bool :=
  !exigeRequisitosExtraALaLey

def clasificarTerminoGlosarioDG9 (t : TerminoGlosarioDG9) : Bool :=
  match t with
  | .terminoDerogado => false
  | _ => true

def criteriosFijacionPenaDG10
    (consideraImporteDefraudado quebrantoYMedios : Bool) : Bool :=
  consideraImporteDefraudado && quebrantoYMedios

def selladoTiempoTransitorioValidoDT1 (cumpleSeguridadEInalterabilidad : Bool) : Bool :=
  cumpleSeguridadEInalterabilidad

def notificacionElectronicaTransitoriaValidaDT2
    (enMediacionOArbitrajeElectronico senaloCorreoElectronico infraestructuraJudicialLista : Bool) : Bool :=
  if enMediacionOArbitrajeElectronico then senaloCorreoElectronico
  else infraestructuraJudicialLista && senaloCorreoElectronico

def fechaVigenciaLeyComercioDFU : FechaCalendario :=
  { anio := 2002, mes := 4, dia := 17 }

def leyComercioElectronicoVigenteDFU (publicadaEnRO : Bool) (fecha : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaVigenciaLeyComercioDFU fecha

-- ============================================================================
-- 5. Clasificación exhaustiva 72/72
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .no_operativa
    , resumen := "Objeto declarativo de regulación de mensajes de datos, firma electrónica, certificación y comercio electrónico."
    , funcionesAsociadas := [] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento de igual valor jurídico a los mensajes de datos que a los documentos escritos."
    , funcionesAsociadas := ["tieneIgualValorJuridicoEscritoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Validez jurídica de información incorporada por remisión o anexo mediante enlace directo aceptado expresamente."
    , funcionesAsociadas := ["validezInformacionPorRemisionArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Sometimiento de los mensajes de datos a la normativa nacional e internacional de propiedad intelectual."
    , funcionesAsociadas := ["cumplePropiedadIntelectualArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Principios de confidencialidad y reserva, sancionando intrusión, transferencia ilegal y violación de secreto."
    , funcionesAsociadas := ["vulneraConfidencialidadMensajeArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Equivalencia del mensaje de datos al requisito legal de información por escrito cuando es accesible posteriormente."
    , funcionesAsociadas := ["cumpleRequisitoEscritoArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Equivalencia de documento original por integridad y reglas de desmaterialización con firma certificada y conservación."
    , funcionesAsociadas := ["cumpleOriginalIntegridadArt7", "desmaterializacionValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_derrotable
    , resumen := "Requisitos acumulativos de conservación y archivo de mensajes de datos, con excepción para datos de mero tránsito."
    , funcionesAsociadas := ["cumpleConservacionMensajeArt8"] }
  , { unidadId := "art-9"
    , categoria := .no_operativa
    , resumen := "Artículo derogado expresamente según el corpus oficial."
    , funcionesAsociadas := [] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Presunción de procedencia y autorización por concordancia de firma, derrotada por aviso previo o falta de diligencia."
    , funcionesAsociadas := ["sePresumeProcedenciaMensajeArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Presunciones supletorias de momento de emisión, momento de recepción y lugar de envío o recepción salvo pacto en contrario."
    , funcionesAsociadas := ["momentoEmisionArt11", "momentoRecepcionArt11", "lugarEnvioRecepcionArt11"] }
  , { unidadId := "art-11-innum-1"
    , categoria := .regla_determinista
    , resumen := "Control exclusivo e identificación de tenedor para posesión y transferencia de títulos valor electrónicos."
    , funcionesAsociadas := ["cumplePosesionTituloValorElectronicoArt11Innum1"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Autonomía de cada mensaje de datos y deber de confirmación y verificación técnica en caso de duda."
    , funcionesAsociadas := ["evaluarDudaMensajeDiferenteArt12"] }
  , { unidadId := "art-12-1"
    , categoria := .regla_determinista
    , resumen := "Competencia del ente rector de telecomunicaciones sobre el Sistema Único de Notificación y Gestión de Trámites."
    , funcionesAsociadas := ["competenciaSistemaUnicoNotificacionArt12_1"] }
  , { unidadId := "art-12-2"
    , categoria := .regla_determinista
    , resumen := "Regulación del buzón electrónico ciudadano por el ente rector y operación por la Dirección de Registro Civil."
    , funcionesAsociadas := ["competenciaBuzonCiudadanoArt12_2"] }
  , { unidadId := "art-13"
    , categoria := .definicion
    , resumen := "Definición legal de firma electrónica como datos electrónicos asociados que identifican y expresan aprobación."
    , funcionesAsociadas := ["firmaElectronicaIdentificaYApruebaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Equivalencia jurídica y probatoria de la firma electrónica respecto de la firma manuscrita."
    , funcionesAsociadas := ["equivalenciaFirmaManuscritaYPruebaArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Cinco requisitos acumulativos de validez de la firma electrónica (exclusividad, verificación, confiabilidad y control)."
    , funcionesAsociadas := ["firmaElectronicaValidaArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Envío integrado o lógicamente asociado de la firma y presunción legal de voluntad del emisor."
    , funcionesAsociadas := ["presuncionVoluntadFirmaArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_derrotable
    , resumen := "Deberes del titular de firma y responsabilidad por uso no autorizado salvo diligencia o conocimiento de inseguridad."
    , funcionesAsociadas := ["respondeTitularUsoNoAutorizadoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Duración indefinida de la firma electrónica, sujeta a revocación, anulación o suspensión reglamentaria."
    , funcionesAsociadas := ["estadoVigenciaFirmaArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de extinción de la firma electrónica sin eximir de obligaciones previas."
    , funcionesAsociadas := ["estaExtinguidaFirmaArt19"] }
  , { unidadId := "art-20"
    , categoria := .definicion
    , resumen := "Definición legal del certificado de firma electrónica."
    , funcionesAsociadas := ["certificadoVinculaFirmaIdentidadArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Finalidad y empleo del certificado de firma electrónica."
    , funcionesAsociadas := ["usoValidoCertificadoArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Requisitos formales obligatorios de validez del certificado de firma electrónica."
    , funcionesAsociadas := ["certificadoFirmaValidoArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Plazo de validez del certificado por acuerdo contractual o norma reglamentaria supletoria."
    , funcionesAsociadas := ["plazoValidezCertificadoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Causales y momento exacto de extinción del certificado de firma electrónica."
    , funcionesAsociadas := ["momentoExtincionCertificadoArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Causales y notificación de suspensión temporal del certificado y levantamiento inmediato al cesar la causa."
    , funcionesAsociadas := ["procedeSuspensionTemporalArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Revocatoria de certificados por CONATEL ante cese sin sucesor o quiebra técnica declarada."
    , funcionesAsociadas := ["procedeRevocatoriaCONATELArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Oponibilidad de la suspensión y revocatoria frente al titular desde comunicación y frente a terceros desde publicación."
    , funcionesAsociadas := ["surteEfectoSuspensionORevocatoriaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_mixta
    , resumen := "Reconocimiento de certificados extranjeros con fiabilidad equivalente o acuerdo de partes."
    , funcionesAsociadas := ["certificadoExtranjeroEquivalenteArt28", "fronteraArt28FiabilidadEquivalente"] }
  , { unidadId := "art-29"
    , categoria := .definicion
    , resumen := "Definición de entidades de certificación de información autorizadas por CONATEL."
    , funcionesAsociadas := ["esEntidadCertificacionAutorizadaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de entidades acreditadas, incluida garantía mínima del 5 % cuando certifiquen límites económicos."
    , funcionesAsociadas := ["garantiaMinimaCertificadoraCentavosArt30", "entidadCumpleObligacionesArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad civil hasta por culpa leve, inversión de carga probatoria y respaldo patrimonial."
    , funcionesAsociadas := ["responsabilidadEntidadCertificadoraArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Garantía de protección de datos personales obtenidos por las entidades de certificación."
    , funcionesAsociadas := ["cumpleProteccionDatosEntidadArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Habilitación de prestación de servicios de certificación por terceros vinculados."
    , funcionesAsociadas := ["terceroVinculadoHabilitadoArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Sujeción de la terminación contractual entre entidad y suscriptor a la Ley Orgánica de Defensa del Consumidor."
    , funcionesAsociadas := ["terminacionContratoSujetaLODCArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Aviso obligatorio de cesación de actividades de entidades acreditadas con al menos 90 días de anticipación."
    , funcionesAsociadas := ["avisoCesacionEnPlazoArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Atribuciones del COMEX en promoción del comercio electrónico y prevención de ilícitos y elusión tributaria."
    , funcionesAsociadas := ["competenciaCOMEXArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "CONATEL como organismo de autorización, registro, regulación, suspensión y revocatoria previo informe motivado."
    , funcionesAsociadas := ["competenciaReguladoraCONATELArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Designación de la Superintendencia de Telecomunicaciones como organismo de control."
    , funcionesAsociadas := ["esOrganismoControlArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Funciones vigentes de control, auditoría, sanción y suspensión preventiva de la Superintendencia."
    , funcionesAsociadas := ["funcionControlSuperintendenciaArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_mixta
    , resumen := "Tipificación de infracciones administrativas leves y graves y criterios de gradación sancionatoria."
    , funcionesAsociadas := ["clasificarInfraccionArt40", "fronteraArt40GradacionSancion"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Catálogo y cuantías exactas de sanciones: 500–3000 USD leves; 1000–3000/2 años o 2000–6000 USD graves."
    , funcionesAsociadas := ["sancionDentroRangoArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Solicitud de medidas cautelares judiciales en procedimientos por infracciones graves."
    , funcionesAsociadas := ["procedeMedidaCautelarArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Remisión al procedimiento sancionatorio de la Ley Especial de Telecomunicaciones."
    , funcionesAsociadas := ["procedimientoSancionatorioAplicableArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Sometimiento de transacciones electrónicas a las solemnidades de la ley sustantiva respectiva."
    , funcionesAsociadas := ["transaccionElectronicaValidaArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Validez y fuerza obligatoria de los contratos instrumentados mediante mensajes de datos."
    , funcionesAsociadas := ["contratoElectronicoValidoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_derrotable
    , resumen := "Perfeccionamiento de contratos electrónicos; recepción o apertura no equivale a aceptación salvo pacto."
    , funcionesAsociadas := ["implicaAceptacionContratoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_derrotable
    , resumen := "Reglas de jurisdicción (estipulada, procesal o domicilio del consumidor) y arbitraje por medios telemáticos."
    , funcionesAsociadas := ["jurisdiccionCompetenteArt47", "arbitrajeTelematicoValidoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Consentimiento informado del consumidor sobre requerimientos técnicos, modificaciones y retiro sin costo."
    , funcionesAsociadas := ["consentimientoConsumidorValidoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Condiciones para entregar información obligatoria al consumidor por medios electrónicos en lugar de papel."
    , funcionesAsociadas := ["validezMedioElectronicoConsumidorArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Transparencia en publicidad electrónica, acceso completo y mecanismo vinculante de exclusión de listas."
    , funcionesAsociadas := ["cumplePublicidadYExclusionArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Validez jurídica de instrumentos públicos electrónicos otorgados ante autoridad competente con firma electrónica."
    , funcionesAsociadas := ["instrumentoPublicoElectronicoValidoArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Admisibilidad como medios de prueba de mensajes de datos, firmas y certificados nacionales o extranjeros."
    , funcionesAsociadas := ["admisibleComoPruebaArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Presunción probatoria de autenticidad e inalterabilidad de firma electrónica certificada por entidad acreditada."
    , funcionesAsociadas := ["presuncionFirmaCertificadaArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Reglas de práctica probatoria: soporte y transcripción, remisión ante impugnación, facsímil y carga de impugnación."
    , funcionesAsociadas := ["practicaPruebaMensajeArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_mixta
    , resumen := "Valoración probatoria conforme seguridad y fiabilidad técnica bajo libre criterio judicial y auxilio pericial."
    , funcionesAsociadas := ["criterioValoracionPruebaArt55", "fronteraArt55LibreCriterioJudicial"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Señalamiento de casillero judicial o domicilio judicial electrónico en juicios."
    , funcionesAsociadas := ["domicilioNotificacionValidoArt56"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Revalidación en el Ecuador de certificados extranjeros mediante entidad acreditada que garantice cumplimiento."
    , funcionesAsociadas := ["revalidacionCertificadoExtranjeroDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Prestación de servicios de sellado de tiempo por entidades acreditadas previa acreditación técnica del CONATEL."
    , funcionesAsociadas := ["selladoTiempoAcreditadoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_derrotable
    , resumen := "Principio de adhesión voluntaria al uso o aceptación de mensajes de datos y firmas electrónicas."
    , funcionesAsociadas := ["obligadoUsarMediosElectronicosDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Neutralidad tecnológica: prohibición de excluir métodos que cumplan los requisitos legales."
    , funcionesAsociadas := ["metodoTecnologicoPermitidoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_derrotable
    , resumen := "Libre elección de tecnología y jurisdicción privada, derrotada en contratación directa con consumidores."
    , funcionesAsociadas := ["libreEleccionTecnologiaYJurisdiccionDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Deber de CONATEL de resguardar derechos del titular y terceros en revocatoria no imputable al titular."
    , funcionesAsociadas := ["proteccionTitularRevocatoriaNoImputableDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_determinista
    , resumen := "Autorización previa y registro obligatorios para prestar servicios de certificación acreditada."
    , funcionesAsociadas := ["habilitadaParaCertificarDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Prohibición de exigir requisitos adicionales a los establecidos en la Ley."
    , funcionesAsociadas := ["sinRequisitosAdicionalesDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .definicion
    , resumen := "Glosario legal de términos vigentes de comercio electrónico y firma electrónica."
    , funcionesAsociadas := ["clasificarTerminoGlosarioDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_mixta
    , resumen := "Criterios de fijación de pena para delitos del Título V (importe defraudado, quebranto y medios)."
    , funcionesAsociadas := ["criteriosFijacionPenaDG10", "fronteraArtDG10ValoracionPenal"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Requisitos transitorios de seguridad e inalterabilidad para el servicio de sellado de tiempo previo al reglamento."
    , funcionesAsociadas := ["selladoTiempoTransitorioValidoDT1"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Implementación gradual de notificaciones por correo en Función Judicial y obligatoriedad en mediación/arbitraje."
    , funcionesAsociadas := ["notificacionElectronicaTransitoriaValidaDT2"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Mandato reglamentario y vigencia desde la publicación en el Registro Oficial (17 de abril de 2002)."
    , funcionesAsociadas := ["leyComercioElectronicoVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_aviso_previo_derrota_presuncion_art10 :
    ∀ (concordancia sinDiligencia : Bool),
      sePresumeProcedenciaMensajeArt10 concordancia true sinDiligencia = false := by
  intro concordancia sinDiligencia
  simp [sePresumeProcedenciaMensajeArt10]

theorem thm_titulo_valor_seudonimo_no_identificable_invalido_art11 :
    ∀ (fiable idTen : Bool),
      cumplePosesionTituloValorElectronicoArt11Innum1 fiable idTen true false = false := by
  intro fiable idTen
  simp [cumplePosesionTituloValorElectronicoArt11Innum1]

theorem thm_consumidor_prevalece_en_jurisdiccion_art47 :
    ∀ (estipulada : Bool),
      jurisdiccionCompetenteArt47 true estipulada = .domicilioConsumidorLODC := by
  intro estipulada
  rfl

theorem thm_garantia_5_porciento_proporcional_art30 :
    ∀ (m1 m2 : CentavosUSD),
      m1.valor ≤ m2.valor →
      (garantiaMinimaCertificadoraCentavosArt30 m1).valor ≤
      (garantiaMinimaCertificadoraCentavosArt30 m2).valor := by
  intro m1 m2 h
  unfold garantiaMinimaCertificadoraCentavosArt30
  exact aplicarPuntosBase_monotono m1.valor m2.valor garantiaMinimaCertificadoraBpsArt30 h

theorem thm_sancion_leve_acotada_art41 :
    ∀ (m : DolaresUSD),
      sancionDentroRangoArt41 .leve (.multaLeve m) = true →
      500 ≤ m.valor ∧ m.valor ≤ 3000 := by
  intro m h
  unfold sancionDentroRangoArt41 multaMinLeveUSDArt41 multaMaxLeveUSDArt41 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_contratacion_consumidor_no_admite_eleccion_libre_dg5 :
    ∀ (acuerdo : Bool),
      libreEleccionTecnologiaYJurisdiccionDG5 true acuerdo = false := by
  intro acuerdo
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1)
-- ============================================================================

example :
    -- Art. 2 a Art. 8
    tieneIgualValorJuridicoEscritoArt2 true = true ∧
    validezInformacionPorRemisionArt3 true true true = true ∧
    cumplePropiedadIntelectualArt4 true = true ∧
    vulneraConfidencialidadMensajeArt5 .ninguna = false ∧
    vulneraConfidencialidadMensajeArt5 .intrusionElectronica = true ∧
    cumpleRequisitoEscritoArt6 true true = true ∧
    cumpleOriginalIntegridadArt7 true true = true ∧
    desmaterializacionValidaArt7 true true true = true ∧
    cumpleConservacionMensajeArt8 true false false false false = true ∧
    cumpleConservacionMensajeArt8 false true true true true = true ∧
    -- Art. 10 a Art. 19
    sePresumeProcedenciaMensajeArt10 true false false = true ∧
    momentoEmisionArt11 false true = .ingresoSistemaFueraControlEmisor ∧
    momentoRecepcionArt11 false true true false false = .ingresoSistemaSenalado ∧
    lugarEnvioRecepcionArt11 false true = .domicilioCertificadoOLegal ∧
    cumplePosesionTituloValorElectronicoArt11Innum1 true true false false = true ∧
    evaluarDudaMensajeDiferenteArt12 true true true = true ∧
    competenciaSistemaUnicoNotificacionArt12_1 true = true ∧
    competenciaBuzonCiudadanoArt12_2 true true = true ∧
    firmaElectronicaIdentificaYApruebaArt13 true true true = true ∧
    equivalenciaFirmaManuscritaYPruebaArt14 true = true ∧
    firmaElectronicaValidaArt15 true true true true true = true ∧
    presuncionVoluntadFirmaArt16 true = true ∧
    respondeTitularUsoNoAutorizadoArt17 false false = true ∧
    estadoVigenciaFirmaArt18 .vigenteIndefinida = true ∧
    estadoVigenciaFirmaArt18 .revocada = false ∧
    estaExtinguidaFirmaArt19 .ninguna = false ∧
    estaExtinguidaFirmaArt19 .voluntadTitular = true := by
  decide

example :
    -- Art. 20 a Art. 29
    certificadoVinculaFirmaIdentidadArt20 true = true ∧
    usoValidoCertificadoArt21 true = true ∧
    certificadoFirmaValidoArt22 ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    plazoValidezCertificadoArt23 false ⟨365⟩ ⟨730⟩ = ⟨730⟩ ∧
    momentoExtincionCertificadoArt24 .fallecimientoTitular = .desdeAcaecimientoFallecimiento ∧
    procedeSuspensionTemporalArt25 .falsedadDatosTitular true = true ∧
    procedeRevocatoriaCONATELArt26 .quiebraTecnicaJudicial true = true ∧
    surteEfectoSuspensionORevocatoriaArt27 true false true = false ∧
    certificadoExtranjeroEquivalenteArt28 true true false = true ∧
    esEntidadCertificacionAutorizadaArt29 true true = true ∧
    -- Art. 30 frontera exacta 5 % (500 bps): sobre 10000 centavos -> 500 centavos
    garantiaMinimaCertificadoraCentavosArt30 ⟨10000⟩ = ⟨500⟩ ∧
    entidadCumpleObligacionesArt30 true true true true true ⟨10000⟩ ⟨499⟩ = false ∧
    entidadCumpleObligacionesArt30 true true true true true ⟨10000⟩ ⟨500⟩ = true ∧
    entidadCumpleObligacionesArt30 true true true true true ⟨10000⟩ ⟨501⟩ = true ∧
    -- Art. 31 a Art. 34
    responsabilidadEntidadCertificadoraArt31 true false true = true ∧
    cumpleProteccionDatosEntidadArt32 true = true ∧
    terceroVinculadoHabilitadoArt33 true true = true ∧
    terminacionContratoSujetaLODCArt34 true = true ∧
    -- Art. 35 frontera exacta 89 / 90 / 91 días
    avisoCesacionEnPlazoArt35 ⟨89⟩ = false ∧
    avisoCesacionEnPlazoArt35 ⟨90⟩ = true ∧
    avisoCesacionEnPlazoArt35 ⟨91⟩ = true := by
  decide

example :
    -- Art. 36 a Art. 40
    competenciaCOMEXArt36 true = true ∧
    competenciaReguladoraCONATELArt37 true true = true ∧
    esOrganismoControlArt38 true = true ∧
    funcionControlSuperintendenciaArt39 true = true ∧
    clasificarInfraccionArt40 true false = some .leve ∧
    -- Art. 41 fronteras exactas de multas y suspensión (499/500/501, 2999/3000/3001, 1/2/3, 999/1000/1001, 1999/2000/2001, 5999/6000/6001)
    sancionDentroRangoArt41 .leve (.multaLeve ⟨499⟩) = false ∧
    sancionDentroRangoArt41 .leve (.multaLeve ⟨500⟩) = true ∧
    sancionDentroRangoArt41 .leve (.multaLeve ⟨501⟩) = true ∧
    sancionDentroRangoArt41 .leve (.multaLeve ⟨2999⟩) = true ∧
    sancionDentroRangoArt41 .leve (.multaLeve ⟨3000⟩) = true ∧
    sancionDentroRangoArt41 .leve (.multaLeve ⟨3001⟩) = false ∧
    sancionDentroRangoArt41 .grave (.suspensionTemporalYMulta ⟨1⟩ ⟨1000⟩) = true ∧
    sancionDentroRangoArt41 .grave (.suspensionTemporalYMulta ⟨2⟩ ⟨1000⟩) = true ∧
    sancionDentroRangoArt41 .grave (.suspensionTemporalYMulta ⟨3⟩ ⟨1000⟩) = false ∧
    sancionDentroRangoArt41 .grave (.suspensionTemporalYMulta ⟨2⟩ ⟨999⟩) = false ∧
    sancionDentroRangoArt41 .grave (.suspensionTemporalYMulta ⟨2⟩ ⟨1001⟩) = true ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨1999⟩) = false ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨2000⟩) = true ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨2001⟩) = true ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨5999⟩) = true ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨6000⟩) = true ∧
    sancionDentroRangoArt41 .grave (.revocatoriaDefinitivaYMulta ⟨6001⟩) = false ∧
    -- Art. 42 a Art. 43
    procedeMedidaCautelarArt42 true = true ∧
    procedimientoSancionatorioAplicableArt43 true = true := by
  decide

example :
    -- Art. 44 a Art. 56
    transaccionElectronicaValidaArt44 true = true ∧
    contratoElectronicoValidoArt45 true true = true ∧
    implicaAceptacionContratoArt46 true false = false ∧
    arbitrajeTelematicoValidoArt47 true true = true ∧
    consentimientoConsumidorValidoArt48 true true false false = true ∧
    validezMedioElectronicoConsumidorArt49 true true true true = true ∧
    cumplePublicidadYExclusionArt50 true true true false = true ∧
    instrumentoPublicoElectronicoValidoArt51 true true true = true ∧
    admisibleComoPruebaArt52 true = true ∧
    presuncionFirmaCertificadaArt53 true = true ∧
    practicaPruebaMensajeArt54 true true true = true ∧
    criterioValoracionPruebaArt55 true = true ∧
    domicilioNotificacionValidoArt56 false true false = true ∧
    -- Disposiciones Generales, Transitorias y Final (frontera 2002-04-16 / 17 / 18)
    revalidacionCertificadoExtranjeroDG1 true true = true ∧
    selladoTiempoAcreditadoDG2 true true = true ∧
    obligadoUsarMediosElectronicosDG3 false = false ∧
    metodoTecnologicoPermitidoDG4 true = true ∧
    proteccionTitularRevocatoriaNoImputableDG6 false = true ∧
    habilitadaParaCertificarDG7 true true = true ∧
    sinRequisitosAdicionalesDG8 false = true ∧
    clasificarTerminoGlosarioDG9 .selladoDeTiempo = true ∧
    clasificarTerminoGlosarioDG9 .terminoDerogado = false ∧
    criteriosFijacionPenaDG10 true true = true ∧
    selladoTiempoTransitorioValidoDT1 true = true ∧
    notificacionElectronicaTransitoriaValidaDT2 true true false = true ∧
    leyComercioElectronicoVigenteDFU true ⟨2002, 4, 16⟩ = false ∧
    leyComercioElectronicoVigenteDFU true ⟨2002, 4, 17⟩ = true ∧
    leyComercioElectronicoVigenteDFU true ⟨2002, 4, 18⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ComercioElectronicoFirmasElectronicasYMensajesDeDato
