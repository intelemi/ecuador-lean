import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque05

Formalización granular integral de las 105 unidades del Bloque05 de la
**Ley de Compañías** (`ley-de-companias`, `art-317-innum-52` a `art-352-innum-1`):
- SAS (continuación): reformas estatutarias (50 % / mitad más uno), transformación (2/3),
  fusión y fusión abreviada (> 90 %, 3 días notificación), escisión, disolución (3 ejercicios Art. 20;
  Arts. 317-innum-60 y 61 derogados marcados `.no_operativa`), liquidación exenta de tributos,
  reactivación, cancelación, primer cuatrimestre (4 meses), exclusión (2 años extranjera),
  anticipos de dividendos (6 meses), asistencia financiera, arbitraje/mediación, unanimidad 100 %,
  abuso de voto, libros electrónicos, sigilo, intervención y control posterior (7 años)
  (Arts. 317-innum-52 a 317-innum-82)
- Auditoría externa: obligatoriedad, plazos (90d contratación, 30d aviso, 45d estados, 20d citación,
  8d informe y copia), llamado por 10 % capital, rotación 5 años y 1 año exclusividad, aranceles,
  inhabilidades (4to/2do, 51 %, 5 años exfuncionarios) y prohibiciones (Arts. 318–329)
- Sociedades de Beneficio e Interés Colectivo (B.I.C.): denominación, adopción y pérdida (2/3),
  incentivos tras 5 ejercicios (50 % contribuciones), áreas de impacto, informe anual (8d previo,
  15d publicación), deber fiduciario ampliado y plazo de reforma de 6 meses (Arts. 329-innum-1 a 24)
- Transformación (75 % / 2/3, 30d escritura, 3d/5d/5d/30d separación, 5d/15d/5d oferta, 2m perito,
  3m reembolso), Fusión (abreviada > 90 % / 1 % / 15d, 3m valoración, 5 años fusión inversa) y
  Escisión (total >= 2 partes, parcial, segregación, múltiple >= 2 sociedades, tope activos netos,
  exención tributaria) (Arts. 330–352-innum-1).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque05

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque05"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-317-innum-52", "art-317-innum-53", "art-317-innum-54", "art-317-innum-55"
  , "art-317-innum-56", "art-317-innum-57", "art-317-innum-58", "art-317-innum-59"
  , "art-317-innum-60", "art-317-innum-61", "art-317-innum-62", "art-317-innum-63"
  , "art-317-innum-64", "art-317-innum-65", "art-317-innum-66", "art-317-innum-67"
  , "art-317-innum-68", "art-317-innum-69", "art-317-innum-70", "art-317-innum-71"
  , "art-317-innum-72", "art-317-innum-73", "art-317-innum-74", "art-317-innum-75"
  , "art-317-innum-76", "art-317-innum-77", "art-317-innum-78", "art-317-innum-79"
  , "art-317-innum-80", "art-317-innum-81", "art-317-innum-82"
  , "art-318", "art-319", "art-320", "art-321", "art-322", "art-323", "art-324", "art-325"
  , "art-326", "art-327", "art-328", "art-329"
  , "art-329-innum-1", "art-329-innum-2", "art-329-innum-3", "art-329-innum-4"
  , "art-329-innum-5", "art-329-innum-6", "art-329-innum-7", "art-329-innum-8"
  , "art-329-innum-9", "art-329-innum-10", "art-329-innum-11", "art-329-innum-12"
  , "art-329-innum-13", "art-329-innum-14", "art-329-innum-15", "art-329-innum-16"
  , "art-329-innum-17", "art-329-innum-18", "art-329-innum-19", "art-329-innum-20"
  , "art-329-innum-21", "art-329-innum-22", "art-329-innum-23", "art-329-innum-24"
  , "art-330", "art-331", "art-332", "art-333", "art-333-1", "art-334", "art-335", "art-336"
  , "art-337", "art-338", "art-339", "art-340", "art-341", "art-342", "art-343", "art-344"
  , "art-344-1", "art-344-2", "art-344-3", "art-344-4", "art-344-5"
  , "art-345", "art-345-1", "art-345-2", "art-345-3", "art-345-4", "art-345-5"
  , "art-345-6", "art-345-7", "art-345-8", "art-346", "art-347", "art-348", "art-349"
  , "art-350", "art-351", "art-352", "art-352-innum-1"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive ModalidadAbusoVotoSASArt317Innum76 where
  | abusoMayoria
  | abusoMinoria
  | abusoParidad
  deriving DecidableEq, Repr, BEq

inductive FuenteSupletoriaSASArt317Innum80 where
  | estatutoSocial
  | normasSociedadAnonima
  | disposicionesGeneralesCompanias
  | codigoComercio
  | codigoCivil
  deriving DecidableEq, Repr, BEq

inductive ActoAprobacionPreviaSASArt317Innum82 where
  | disminucionCapital
  | transformacion
  | fusion
  | escision
  | disolucionLiquidacionCancelacionAbreviada
  | exclusionAccionistaSinSentencia
  | convalidacionActoSujetoAAprobacion
  | otrosActosPorLey
  deriving DecidableEq, Repr, BEq

inductive AreaImpactoBICArt329Innum8 where
  | gobernanza
  | capitalLaboral
  | comunidad
  | clientes
  | medioAmbiente
  deriving DecidableEq, Repr, BEq

inductive AspectoGobernanzaBICArt329Innum9 where
  | interesesCompaniaYSocios
  | consecuenciasLargoPlazo
  | reputacionYBuenNombre
  | tratoJustoYEquitativo
  | diversidadOrganica
  deriving DecidableEq, Repr, BEq

inductive AspectoCapitalLaboralBICArt329Innum10 where
  | remuneracionRazonableYBrechas
  | subsidiosCapacitacion
  | participacionTrabajadores
  | flexibilidadYTeletrabajo
  | difusionEstadosFinancieros
  deriving DecidableEq, Repr, BEq

inductive AspectoComunidadBICArt329Innum11 where
  | relacionesAcreedoresProveedoresClientes
  | impactoOperacionesComunidad
  | efectoEconomiaLocalAInternacional
  | voluntariadoYAlianzasFundaciones
  | comprasLocalesMujeresOMinorias
  deriving DecidableEq, Repr, BEq

inductive AspectoAmbientalBICArt329Innum12 where
  | respetoDerechosNaturaleza
  | impactoOperacionesAmbiente
  | supervisionEmisionesGEI
  | reciclajeYReutilizacion
  | energiaRenovableYEficiencia
  deriving DecidableEq, Repr, BEq

inductive AspectoClientesBICArt329Innum13 where
  | provisionServiciosBasicosYVivienda
  | inclusionTecnologicaYFinanciera
  | mejoraSaludPreventiva
  | educacionYCulturaLocal
  | misionComercialImpactoSocial
  deriving DecidableEq, Repr, BEq

inductive ModalidadFusionArt337 where
  | unionCompaniaNueva
  | absorcionPorExistente
  deriving DecidableEq, Repr, BEq

inductive ModalidadEscisionArt345_1 where
  | escisionTotal
  | escisionParcial
  | segregacion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables: SAS continuación (Arts. 317-innum-52 a 317-innum-82)
-- ============================================================================

/-- Art. 317-innum-52: Reformas estatutarias SAS: quórum 1ra conv ≥ mitad capital voto, 2da con presentes;
    resolución mitad más uno de presentes; escritura pública si transfiere bienes inmuebles; inscripción previa
    en Registro de Sociedades. -/
def quorumReformaEstatutariaSASArt317Innum52
    (esPrimeraConvocatoria : Bool) (capitalVotoTotal capitalPresente : Nat) : Bool :=
  if capitalVotoTotal == 0 then false
  else if esPrimeraConvocatoria then decide (capitalPresente * 2 ≥ capitalVotoTotal)
  else capitalPresente ≥ 1

def resolucionReformaEstatutariaSASArt317Innum52 (votosPresentes votosAFavor : Nat) : Bool :=
  votosPresentes ≥ 1 && decide (votosAFavor ≥ votosPresentes / 2 + 1)

def reformaEstatutariaSASValidaArt317Innum52
    (implicaTransferenciaEscrituraPublica otorgadoEscrituraPublica inscritoRegistroSociedades : Bool) : Bool :=
  inscritoRegistroSociedades && (!implicaTransferenciaEscrituraPublica || otorgadoEscrituraPublica)

/-- Art. 317-innum-54: Transformación a SAS o desde SAS requiere voto favorable de al menos `2/3` del capital social. -/
def numeradorDosTerciosTransformacionSASArt317Innum54 : Nat := 2
def denominadorDosTerciosTransformacionSASArt317Innum54 : Nat := 3

def transformacionSASValidaArt317Innum54
    (capitalTotal votosAFavor : Nat) (resolucionAprobatoriaEInscripcion : Bool) : Bool :=
  capitalTotal > 0 && resolucionAprobatoriaEInscripcion &&
  decide (votosAFavor * denominadorDosTerciosTransformacionSASArt317Innum54 ≥
    capitalTotal * numeradorDosTerciosTransformacionSASArt317Innum54)

/-- Art. 317-innum-55: Accionistas disidentes o no concurrentes a transformación SAS tienen derecho de separación. -/
def tieneDerechoSeparacionSASArt317Innum55 (votoAFavorTransformacion : Bool) : Bool :=
  !votoAFavorTransformacion

/-- Art. 317-innum-56: Fusión de SAS con otra SAS o con otra compañía regulada. -/
def fusionSASValidaArt317Innum56
    (aprobadoAsambleaSAS aprobadoJuntaOtraCompania cumpleSolemnidadesResultante : Bool) : Bool :=
  aprobadoAsambleaSAS && aprobadoJuntaOtraCompania && cumpleSolemnidadesResultante

/-- Art. 317-innum-57: Escisión de SAS o hacia SAS observando órgano competente y solemnidades resultantes. -/
def escisionSASValidaArt317Innum57
    (aprobadoOrganoEscindente cumpleSolemnidadesResultante : Bool) : Bool :=
  aprobadoOrganoEscindente && cumpleSolemnidadesResultante

/-- Art. 317-innum-58: Fusión abreviada SAS si detenta `> 90 %` (`9000` bps) de acciones de otra SAS;
    notificación por `3` días consecutivos dentro de máximo `3` días hábiles desde decisión. -/
def umbralParticipacionFusionAbreviadaSASBpsArt317Innum58 : PuntosBase := ⟨9000⟩
def diasNotificacionConsecutivosFusionAbrevSASArt317Innum58 : Dias := ⟨3⟩
def plazoMaxInicioNotifFusionAbrevSASDiasArt317Innum58 : Dias := ⟨3⟩

def fusionAbreviadaSASValidaArt317Innum58
    (ambasSonSAS : Bool) (accionesTotalesObjetiva accionesDetentadas : Nat)
    (aprobacionSuperintendencia : Bool) (diasConsecutivosNotif diasHastaInicioNotif : Dias) : Bool :=
  ambasSonSAS && aprobacionSuperintendencia && accionesTotalesObjetiva > 0 &&
  decide (accionesDetentadas * 10000 > accionesTotalesObjetiva * umbralParticipacionFusionAbreviadaSASBpsArt317Innum58.valor) &&
  decide (diasConsecutivosNotif.valor ≥ diasNotificacionConsecutivosFusionAbrevSASArt317Innum58.valor) &&
  decide (diasHastaInicioNotif.valor ≤ plazoMaxInicioNotifFusionAbrevSASDiasArt317Innum58.valor)

/-- Art. 317-innum-59: Causales de disolución de pleno derecho SAS: `3` ejercicios consecutivos incumpliendo Art. 20,
    vencimiento del plazo sin prórroga inscrita, o auto de quiebra ejecutoriado. -/
def ejerciciosIncumplimientoDisolucionSASArt317Innum59 : Anios := ⟨3⟩

def disolucionPlenoDerechoSASArt317Innum59
    (ejerciciosIncumplimientoArt20 : Anios) (plazoVencidoSinProrroga autoQuiebraEjecutoriado : Bool) : Bool :=
  decide (ejerciciosIncumplimientoArt20.valor ≥ ejerciciosIncumplimientoDisolucionSASArt317Innum59.valor) ||
  plazoVencidoSinProrroga || autoQuiebraEjecutoriado

/-- Art. 317-innum-62: Disolución voluntaria o proceso abreviado SAS; solo el proceso abreviado exige
    resolución aprobatoria previa a inscripción registral. -/
def disolucionVoluntariaOAbreviadaSASValidaArt317Innum62
    (esProcesoAbreviado tieneResolucionAprobatoriaPrevia inscritoRegistroSociedades : Bool) : Bool :=
  inscritoRegistroSociedades && (!esProcesoAbreviado || tieneResolucionAprobatoriaPrevia)

/-- Art. 317-innum-63: Adjudicaciones derivadas de liquidación societaria exentas de tributos y cargas. -/
def adjudicacionLiquidacionExentaTributosArt317Innum63 (esAdjudicacionPorLiquidacionSocietaria : Bool) : Bool :=
  esAdjudicacionPorLiquidacionSocietaria

/-- Art. 317-innum-64: Adjudicación de inmuebles por liquidación o trámite abreviado SAS sin escritura pública;
    acta protocolizada e inscrita sirve de título de propiedad. -/
def tituloPropiedadInmuebleLiquidacionSASValidoArt317Innum64
    (actaAsambleaProtocolizada inscritaRegistroPropiedad : Bool) : Bool :=
  actaAsambleaProtocolizada && inscritaRegistroPropiedad

/-- Art. 317-innum-65: Reactivación de SAS hasta antes de cancelación registral, con resolución aprobatoria previa
    e informe favorable de control cuando la disolución derivó de informe de control. -/
def reactivacionSASValidaArt317Innum65
    (cancelacionYaInscrita causalSolucionada resolucionAprobatoriaPrevia
     antecedenteInformeControl informeFavorableControl : Bool) : Bool :=
  !cancelacionYaInscrita && causalSolucionada && resolucionAprobatoriaPrevia &&
  (!antecedenteInformeControl || informeFavorableControl)

/-- Art. 317-innum-66: Cancelación registral SAS tras liquidación sin poder exigir certificados externos. -/
def cancelacionRegistralSASProcedeArt317Innum66 (liquidacionCulminada exigeCertificadosExternos : Bool) : Bool :=
  liquidacionCulminada && !exigeCertificadosExternos

/-- Art. 317-innum-67: Aprobación de cuentas y remisión documental dentro del primer cuatrimestre (`4` meses). -/
def plazoRemisionDocumentalSASMesesArt317Innum67 : Meses := ⟨4⟩

def cumplimientoEstadosFinancierosSASArt317Innum67
    (aprobadosPorAsambleaOUnico : Bool) (mesRemisionSuperintendencia : Meses) : Bool :=
  aprobadosPorAsambleaOUnico &&
  mesRemisionSuperintendencia.valor ≥ 1 &&
  decide (mesRemisionSuperintendencia.valor ≤ plazoRemisionDocumentalSASMesesArt317Innum67.valor)

/-- Art. 317-innum-68: Inaplicabilidad de la prohibición del Art. 211 a la SAS salvo pacto estatutario. -/
def aplicaProhibicionArt211EnSASArt317Innum68 (estipulacionEstatutariaContraria : Bool) : Bool :=
  estipulacionEstatutariaContraria

/-- Art. 317-innum-69: Exclusión de accionista SAS por mitad más uno (sin voto afectado) o providencia judicial;
    sociedad extranjera accionista excluible por `2` años consecutivos de incumplimiento documental. -/
def aniosIncumplimientoExclusionExtranjeraSASArt317Innum69 : Anios := ⟨2⟩

def exclusionAccionistaSASValidaArt317Innum69
    (providenciaJudicialEjecutoriada : Bool) (capitalVotoSinAfectado votosAFavor : Nat)
    (esExtranjeraIncumplida : Bool) (aniosIncumplimientoExtranjera : Anios) : Bool :=
  providenciaJudicialEjecutoriada ||
  (capitalVotoSinAfectado ≥ 1 &&
   decide (votosAFavor ≥ capitalVotoSinAfectado / 2 + 1) &&
   (!esExtranjeraIncumplida ||
    decide (aniosIncumplimientoExtranjera.valor ≥ aniosIncumplimientoExclusionExtranjeraSASArt317Innum69.valor)))

/-- Art. 317-innum-70: Reserva legal no obligatoria en SAS (facultativa si se acuerda en estatuto o asamblea). -/
def reservaLegalObligatoriaSASArt317Innum70 (acordadaComoEstatutariaOFacultativa : Bool) : Bool :=
  acordadaComoEstatutariaOFacultativa

/-- Art. 317-innum-71: Anticipos de dividendos con autorización unánime de concurrentes; liquidación de faltante
    en primer semestre (`6` meses) del siguiente ejercicio y prohibición de nuevos anticipos hasta reposición. -/
def semestreLiquidacionAnticiposMesesArt317Innum71 : Meses := ⟨6⟩

def anticipoDividendosSASPermitidoArt317Innum71
    (autorizacionUnanimeConcurrentes saldoAnticipoPendienteReposicion : Bool) : Bool :=
  autorizacionUnanimeConcurrentes && !saldoAnticipoPendienteReposicion

def liquidacionAnticipoEnPlazoSASArt317Innum71 (mesesSiguienteEjercicio : Meses) : Bool :=
  mesesSiguienteEjercicio.valor ≥ 1 &&
  decide (mesesSiguienteEjercicio.valor ≤ semestreLiquidacionAnticiposMesesArt317Innum71.valor)

/-- Art. 317-innum-72: Prohibición de asistencia financiera para compra de propias acciones salvo estatuto o 100 % asamblea. -/
def asistenciaFinancieraAccionesSASPermitidaArt317Innum72
    (autorizadaEstatuto autorizadaTotalidadCapital : Bool) : Bool :=
  autorizadaEstatuto || autorizadaTotalidadCapital

/-- Art. 317-innum-73: Mediación y arbitraje en conflictos societarios SAS. -/
def resolucionAlternativaConflictosSASValidaArt317Innum73
    (esMediacion pactadoArbitrajeEstatuto esAdministradorQueAcepto : Bool) : Bool :=
  esMediacion || (pactadoArbitrajeEstatuto && esAdministradorQueAcepto)

/-- Art. 317-innum-74: Inclusión o reforma estatutaria de restricción a negociación, autorización o arbitraje/mediación
    exige unanimidad del `100 %` (`10000` bps) del capital social. -/
def quorumUnanimidadClausulasEspecialesSASBpsArt317Innum74 : PuntosBase := ⟨10000⟩

def reformaClausulaEspecialSASValidaArt317Innum74 (capitalTotal capitalAFavor : CentavosUSD) : Bool :=
  capitalTotal.valor > 0 &&
  decide (capitalAFavor.valor * 10000 ≥ capitalTotal.valor * quorumUnanimidadClausulasEspecialesSASBpsArt317Innum74.valor)

/-- Art. 317-innum-75: Responsabilidad solidaria por uso de SAS en fraude a la ley o fines abusivos. -/
def responsabilidadSolidariaFraudeSASArt317Innum75 (usoEnFraudeOAbuso : Bool) : Bool :=
  usoEnFraudeOAbuso

/-- Art. 317-innum-76: Abuso del derecho de voto de mayoría, minoría o paridad. -/
def configuraAbusoDerechoVotoSASArt317Innum76
    (m : ModalidadAbusoVotoSASArt317Innum76) (propositoDanarOVentajaInjustificada : Bool) : Bool :=
  match m with
  | .abusoMayoria => propositoDanarOVentajaInjustificada
  | .abusoMinoria => propositoDanarOVentajaInjustificada
  | .abusoParidad => propositoDanarOVentajaInjustificada

/-- Art. 317-innum-77: Libros sociales y asientos contables electrónicos válidos con firma electrónica de responsables. -/
def librosElectronicosSASValidosArt317Innum77 (llevaFirmaElectronicaResponsables : Bool) : Bool :=
  llevaFirmaElectronicaResponsables

/-- Art. 317-innum-78: Deber de sigilo sobre información examinada; divulgación prohibida sin autorización escrita expresa. -/
def divulgacionInfoReservadaSASPermitidaArt317Innum78 (autorizacionEscritaExpresaSociedad : Bool) : Bool :=
  autorizacionEscritaExpresaSociedad

/-- Art. 317-innum-79: Intervención administrativa de la SAS por causales legales. -/
def procedeIntervencionSASArt317Innum79 (configuraCausalLegalIntervencion : Bool) : Bool :=
  configuraCausalLegalIntervencion

/-- Art. 317-innum-80: Orden de prelación normativa en SAS (1: estatuto, 2: S.A., 3: Ley Compañías, 4: CCom, 5: CC). -/
def ordenPrelacionSupletoriaSASArt317Innum80 (f : FuenteSupletoriaSASArt317Innum80) : Nat :=
  match f with
  | .estatutoSocial => 1
  | .normasSociedadAnonima => 2
  | .disposicionesGeneralesCompanias => 3
  | .codigoComercio => 4
  | .codigoCivil => 5

/-- Art. 317-innum-81: Sujeción de toda SAS a inspección, vigilancia y control de la Superintendencia. -/
def sujetaAControlSuperintendenciaSASArt317Innum81 (esSAS : Bool) : Bool :=
  esSAS

/-- Art. 317-innum-82: Los 8 actos sujetos a aprobación previa de Superintendencia y caducidad de control posterior
    en `7` años desde la inscripción registral. -/
def caducidadControlPosteriorSASAniosArt317Innum82 : Anios := ⟨7⟩

def requiereResolucionPreviaActoSASArt317Innum82 (a : ActoAprobacionPreviaSASArt317Innum82) : Bool :=
  match a with
  | .disminucionCapital => true
  | .transformacion => true
  | .fusion => true
  | .escision => true
  | .disolucionLiquidacionCancelacionAbreviada => true
  | .exclusionAccionistaSinSentencia => true
  | .convalidacionActoSujetoAAprobacion => true
  | .otrosActosPorLey => true

def controlPosteriorSASEnPlazoArt317Innum82 (aniosDesdeInscripcion : Anios) : Bool :=
  decide (aniosDesdeInscripcion.valor ≤ caducidadControlPosteriorSASAniosArt317Innum82.valor)

-- ============================================================================
-- 3. Reglas ejecutables: Auditoría externa (Arts. 318 – 329)
-- ============================================================================

/-- Art. 318: Auditoría externa anual por umbral de activos o disposición excepcional motivada; auditor calificado. -/
def requiereAuditoriaExternaArt318
    (activosSuperanUmbralResolucion dudasFundadasConInformeOSolicitudComisarios auditorCalificadoEnRegistro : Bool) : Bool :=
  auditorCalificadoEnRegistro &&
  (activosSuperanUmbralResolucion || dudasFundadasConInformeOSolicitudComisarios)

/-- Art. 319: Función esencial de auditoría externa es emitir dictamen sobre estados financieros. -/
def funcionPrincipalAuditorExternoArt319 (emiteDictamenEstadosFinancieros : Bool) : Bool :=
  emiteDictamenEstadosFinancieros

/-- Art. 320: Selección del auditor externo del Registro calificado por Junta General o Apoderado General. -/
def seleccionAuditorExternoValidaArt320
    (enRegistroCalificados designadoPorJuntaOApoderadoGeneral : Bool) : Bool :=
  enRegistroCalificados && designadoPorJuntaOApoderadoGeneral

/-- Art. 321: Contratación hasta `90` días antes del cierre del ejercicio y aviso a Superintendencia dentro de `30` días. -/
def antelacionMinContratacionAuditorDiasArt321 : Dias := ⟨90⟩
def plazoAvisoContratacionAuditorDiasArt321 : Dias := ⟨30⟩

def contratacionYAvisoAuditorEnPlazoArt321 (diasAntesCierre diasHastaAvisoSuperintendencia : Dias) : Bool :=
  decide (diasAntesCierre.valor ≥ antelacionMinContratacionAuditorDiasArt321.valor) &&
  decide (diasHastaAvisoSuperintendencia.valor ≤ plazoAvisoContratacionAuditorDiasArt321.valor)

/-- Art. 322: Acceso permanente de auditores externos a contabilidad, libros e información necesaria. -/
def accesoAuditorExternoPermitidoArt322 (paraCumplirFuncionesAuditoria : Bool) : Bool :=
  paraCumplirFuncionesAuditoria

/-- Art. 323: Plazos de auditoría: `45` días estados financieros al auditor, `20` días citación junta al auditor,
    `8` días informe de auditoría a disposición de socios/accionistas. -/
def antelacionEstadosAAuditorDiasArt323 : Dias := ⟨45⟩
def antelacionCitacionJuntaAAuditorDiasArt323 : Dias := ⟨20⟩
def antelacionInformeASociosDiasArt323 : Dias := ⟨8⟩

def plazosAuditoriaExternaCumplidosArt323 (diasEstadosAAuditor diasCitacionJunta diasInformeASocios : Dias) : Bool :=
  decide (diasEstadosAAuditor.valor ≥ antelacionEstadosAAuditorDiasArt323.valor) &&
  decide (diasCitacionJunta.valor ≥ antelacionCitacionJuntaAAuditorDiasArt323.valor) &&
  decide (diasInformeASocios.valor ≥ antelacionInformeASociosDiasArt323.valor)

/-- Art. 324: Llamamiento a Junta por Directorio o ≥ `10 %` (`1000` bps) del capital pagado; remisión de copia
    por auditores dentro de `8` días desde presentación. -/
def umbralLlamadoAuditorBpsArt324 : PuntosBase := ⟨1000⟩
def plazoRemisionCopiaAuditorDiasArt324 : Dias := ⟨8⟩

def llamadoAuditorAJuntaValidoArt324
    (solicitadoPorDirectorio : Bool) (capitalPagadoTotal capitalSolicitantes : CentavosUSD) : Bool :=
  solicitadoPorDirectorio ||
  (capitalPagadoTotal.valor > 0 &&
   decide (capitalSolicitantes.valor * 10000 ≥ capitalPagadoTotal.valor * umbralLlamadoAuditorBpsArt324.valor))

def remisionCopiaAuditorEnPlazoArt324 (diasDesdePresentacion : Dias) : Bool :=
  decide (diasDesdePresentacion.valor ≤ plazoRemisionCopiaAuditorDiasArt324.valor)

/-- Art. 325: Multa por falta injustificada de auditoría externa e intervención si persiste incumplimiento. -/
def sancionFaltaAuditoriaExternaArt325
    (contratoAuditor causaJustificadaCalificada persisteIncumplimiento : Bool) : Bool :=
  !contratoAuditor && !causaJustificadaCalificada && persisteIncumplimiento

/-- Art. 326: Exclusividad de servicios (`1` año antes y `1` año después) y rotación máxima de `5` años consecutivos. -/
def anioIncompatibilidadServiciosPreviosOPosterioresArt326 : Anios := ⟨1⟩
def maxAniosConsecutivosMismoAuditadoArt326 : Anios := ⟨5⟩

def auditorExternoElegiblePorRotacionYExclusividadArt326
    (aniosSinOtrosServiciosAntes aniosSinOtrosServiciosDespues aniosConsecutivosPrevios : Anios) : Bool :=
  decide (aniosSinOtrosServiciosAntes.valor ≥ anioIncompatibilidadServiciosPreviosOPosterioresArt326.valor) &&
  decide (aniosSinOtrosServiciosDespues.valor ≥ anioIncompatibilidadServiciosPreviosOPosterioresArt326.valor) &&
  decide (aniosConsecutivosPrevios.valor ≤ maxAniosConsecutivosMismoAuditadoArt326.valor)

/-- Art. 327: Aranceles de auditores externos fijados por resolución de la Superintendencia. -/
def arancelAuditorExternoValidoArt327 (fijadoPorResolucionSuperintendencia : Bool) : Bool :=
  fijadoPorResolucionSuperintendencia

/-- Art. 328: Inhabilidades para auditor externo (`4`to consanguinidad, `2`do afinidad, `51 %` interés relevante en firma,
    domicilio/sucursal en Ecuador, `5` años tras cese en Superintendencia). -/
def maxGradoConsangAuditorArt328 : Nat := 4
def maxGradoAfinAuditorArt328 : Nat := 2
def umbralInteresRelevanteFirmaAuditoraBpsArt328 : PuntosBase := ⟨5100⟩
def aniosInhabilidadExFuncionarioSuperArt328 : Anios := ⟨5⟩

def inhabilitadoAuditorExternoArt328
    (empleadoOAsesor adminOSocio : Bool) (gradoConsang gradoAfin : Nat)
    (participacionFirmaBps : PuntosBase) (domicilioOSucursalEcuador funcionarioSuper : Bool)
    (aniosDesdeCeseSuper : Anios) : Bool :=
  let consang := gradoConsang ≥ 1 && gradoConsang ≤ maxGradoConsangAuditorArt328
  let afin := gradoAfin ≥ 1 && gradoAfin ≤ maxGradoAfinAuditorArt328
  let intFirma := decide (participacionFirmaBps.valor ≥ umbralInteresRelevanteFirmaAuditoraBpsArt328.valor)
  let exFunc := decide (aniosDesdeCeseSuper.valor < aniosInhabilidadExFuncionarioSuperArt328.valor)
  empleadoOAsesor || adminOSocio || consang || afin || intFirma ||
  !domicilioOSucursalEcuador || funcionarioSuper || exFunc

/-- Art. 329: Prohibiciones al auditor externo y administradores de firma auditora. -/
def actuacionAuditorExternoPermitidaArt329
    (enAdmin esSocioOAccionista delegaCargo representaEnJunta : Bool) : Bool :=
  !enAdmin && !esSocioOAccionista && !delegaCargo && !representaEnJunta

-- ============================================================================
-- 4. Reglas ejecutables: Sociedades B.I.C. (Arts. 329-innum-1 a 329-innum-24)
-- ============================================================================

/-- Art. 329-innum-1: Agregado obligatorio a la denominación de expresión o siglas "B.I.C.". -/
def denominacionBICValidaArt329Innum1 (incluyeExpresionOSiglasBIC : Bool) : Bool :=
  incluyeExpresionOSiglasBIC

/-- Art. 329-innum-2: Definición de sociedad B.I.C. sin implicar transformación ni nueva sociedad. -/
def calificaComoSociedadBICArt329Innum2
    (obligaImpactoSocialYAmbientalPositivo implicaTransformacion : Bool) : Bool :=
  obligaImpactoSocialYAmbientalPositivo && !implicaTransformacion

/-- Art. 329-innum-3: Adopción de categoría B.I.C. requiere aprobación de `2/3` del capital social. -/
def numeradorDosTerciosAdopcionBICArt329Innum3 : Nat := 2
def denominadorDosTerciosAdopcionBICArt329Innum3 : Nat := 3

def adopcionCalidadBICAprobadaArt329Innum3 (capitalTotal capitalAFavor : Nat) : Bool :=
  capitalTotal > 0 &&
  decide (capitalAFavor * denominadorDosTerciosAdopcionBICArt329Innum3 ≥
    capitalTotal * numeradorDosTerciosAdopcionBICArt329Innum3)

/-- Art. 329-innum-4: Incorporación estatutaria del deber de impacto positivo, inscripción registral y remisión. -/
def reformaEstatutariaBICValidaArt329Innum4
    (incorporaObligacionImpacto inscritaEnRegistro remitidaASuperintendencia : Bool) : Bool :=
  incorporaObligacionImpacto && inscritaEnRegistro && remitidaASuperintendencia

/-- Art. 329-innum-5: Incentivos tras acreditar impacto positivo por `5` ejercicios consecutivos y reducción de
    `50 %` (`5000` bps) en contribuciones societarias a Superintendencia. -/
def ejerciciosAcreditadosIncentivoBICArt329Innum5 : Anios := ⟨5⟩
def reduccionContribucionesBICBpsArt329Innum5 : PuntosBase := ⟨5000⟩

def accedeIncentivosBICArt329Innum5 (ejerciciosConsecutivosCertificados : Anios) : Bool :=
  decide (ejerciciosConsecutivosCertificados.valor ≥ ejerciciosAcreditadosIncentivoBICArt329Innum5.valor)

def contribucionSocietariaBICCentavosArt329Innum5
    (ejerciciosConsecutivosCertificados : Anios) (contribucionBase : CentavosUSD) : CentavosUSD :=
  if accedeIncentivosBICArt329Innum5 ejerciciosConsecutivosCertificados then
    ⟨contribucionBase.valor - aplicarPuntosBase contribucionBase.valor reduccionContribucionesBICBpsArt329Innum5⟩
  else contribucionBase

/-- Art. 329-innum-6: Impacto positivo por encima de estándares legales acreditado por Estado o certificadora acreditada. -/
def acreditacionImpactoBICValidaArt329Innum6
    (porEncimaEstandaresLegales esEntidadEstado certificadoraPrivadaAcreditada : Bool) : Bool :=
  porEncimaEstandaresLegales && (esEntidadEstado || certificadoraPrivadaAcreditada)

/-- Art. 329-innum-7: Derecho de separación para disidentes o no concurrentes ante adopción de régimen B.I.C. -/
def derechoSeparacionPorAdopcionBICArt329Innum7 (sociedadYaConstituida votoAFavorAdopcion : Bool) : Bool :=
  sociedadYaConstituida && !votoAFavorAdopcion

/-- Art. 329-innum-8: Cinco áreas de impacto B.I.C.; elección facultativa pero observancia obligatoria si escogida. -/
def observanciaAreaImpactoObligatoriaArt329Innum8 (a : AreaImpactoBICArt329Innum8) (areaEscogida : Bool) : Bool :=
  match a with
  | .gobernanza => areaEscogida
  | .capitalLaboral => areaEscogida
  | .comunidad => areaEscogida
  | .clientes => areaEscogida
  | .medioAmbiente => areaEscogida

/-- Art. 329-innum-9: Aspectos del área de impacto en gobernanza B.I.C. -/
def esAspectoGobernanzaBICArt329Innum9 (a : AspectoGobernanzaBICArt329Innum9) : Bool :=
  match a with
  | .interesesCompaniaYSocios => true
  | .consecuenciasLargoPlazo => true
  | .reputacionYBuenNombre => true
  | .tratoJustoYEquitativo => true
  | .diversidadOrganica => true

/-- Art. 329-innum-10: Aspectos del área de impacto en capital laboral B.I.C. -/
def esAspectoCapitalLaboralBICArt329Innum10 (a : AspectoCapitalLaboralBICArt329Innum10) : Bool :=
  match a with
  | .remuneracionRazonableYBrechas => true
  | .subsidiosCapacitacion => true
  | .participacionTrabajadores => true
  | .flexibilidadYTeletrabajo => true
  | .difusionEstadosFinancieros => true

/-- Art. 329-innum-11: Aspectos del área de impacto en comunidad B.I.C. -/
def esAspectoComunidadBICArt329Innum11 (a : AspectoComunidadBICArt329Innum11) : Bool :=
  match a with
  | .relacionesAcreedoresProveedoresClientes => true
  | .impactoOperacionesComunidad => true
  | .efectoEconomiaLocalAInternacional => true
  | .voluntariadoYAlianzasFundaciones => true
  | .comprasLocalesMujeresOMinorias => true

/-- Art. 329-innum-12: Aspectos del área de impacto medioambiental B.I.C. -/
def esAspectoAmbientalBICArt329Innum12 (a : AspectoAmbientalBICArt329Innum12) : Bool :=
  match a with
  | .respetoDerechosNaturaleza => true
  | .impactoOperacionesAmbiente => true
  | .supervisionEmisionesGEI => true
  | .reciclajeYReutilizacion => true
  | .energiaRenovableYEficiencia => true

/-- Art. 329-innum-13: Aspectos del área de impacto en clientes B.I.C. -/
def esAspectoClientesBICArt329Innum13 (a : AspectoClientesBICArt329Innum13) : Bool :=
  match a with
  | .provisionServiciosBasicosYVivienda => true
  | .inclusionTecnologicaYFinanciera => true
  | .mejoraSaludPreventiva => true
  | .educacionYCulturaLocal => true
  | .misionComercialImpactoSocial => true

/-- Art. 329-innum-14: Facultad de adoptar medidas adicionales que mejoren estándares de impacto positivo. -/
def medidaAdicionalImpactoBICPermitidaArt329Innum14 (mejoraEstandarImpactoPositivo : Bool) : Bool :=
  mejoraEstandarImpactoPositivo

/-- Art. 329-innum-15: Deber del representante legal de preparar anualmente el informe de impacto de gestión. -/
def informeAnualImpactoBICValidoArt329Innum15
    (preparadoAnualmente cubreAreasAdoptadasYObjetoEspecifico : Bool) : Bool :=
  preparadoAnualmente && cubreAreasAdoptadasYObjetoEspecifico

/-- Art. 329-innum-16: Cuatro características mínimas del estándar independiente de reporte B.I.C. -/
def estandarInformeBICValidoArt329Innum16 (comprensible independiente confiable transparente : Bool) : Bool :=
  comprensible && independiente && confiable && transparente

/-- Art. 329-innum-17: Libre elección de estándares independientes nacionales o internacionales apropiados. -/
def eleccionEstandarIndependienteBICArt329Innum17 (esEstandarIndependienteApropiado : Bool) : Bool :=
  esEstandarIndependienteApropiado

/-- Art. 329-innum-18: Informe de impacto a disposición al menos `8` días antes de la Junta, con certificación independiente. -/
def antelacionMinInformeImpactoBICDiasArt329Innum18 : Dias := ⟨8⟩

def informeImpactoBICDisponibleEnPlazoArt329Innum18
    (diasAnticipacion : Dias) (certificadoEntidadIndependiente : Bool) : Bool :=
  certificadoEntidadIndependiente &&
  decide (diasAnticipacion.valor ≥ antelacionMinInformeImpactoBICDiasArt329Innum18.valor)

/-- Art. 329-innum-19: Publicación web o entrega gratuita dentro de `15` días desde aprobación omitiendo gastos salariales. -/
def plazoPublicacionInformeImpactoBICDiasArt329Innum19 : Dias := ⟨15⟩

def publicacionInformeImpactoBICValidaArt329Innum19
    (diasDesdeAprobacion : Dias) (omiteGastosSalariales webOEntregaGratuita : Bool) : Bool :=
  omiteGastosSalariales && webOEntregaGratuita &&
  decide (diasDesdeAprobacion.valor ≤ plazoPublicacionInformeImpactoBICDiasArt329Innum19.valor)

/-- Art. 329-innum-20: Ampliación del deber fiduciario considerando a los 7 grupos de interés e impacto. -/
def deberFiduciarioAmpliadoBICCumpidoArt329Innum20
    (consideraSociosTrabajadoresClientesComunidadAmbienteDesempenoObjeto : Bool) : Bool :=
  consideraSociosTrabajadoresClientesComunidadAmbienteDesempenoObjeto

/-- Art. 329-innum-21: Exigencia judicial exclusiva por socios/accionistas y exención personal si disminuyen utilidades. -/
def legitimadoExigirDeberFiduciarioBICArt329Innum21 (esSocioOAccionista : Bool) : Bool :=
  esSocioOAccionista

def exentoResponsabilidadPorMenorUtilidadBICArt329Innum21 (derivadoDeCumplimientoBIC : Bool) : Bool :=
  derivadoDeCumplimientoBIC

/-- Art. 329-innum-22: Pérdida voluntaria de categoría B.I.C. por `2/3` del capital concurrente. -/
def numeradorDosTerciosPerdidaBICArt329Innum22 : Nat := 2
def denominadorDosTerciosPerdidaBICArt329Innum22 : Nat := 3

def perdidaVoluntariaCalidadBICValidaArt329Innum22 (capitalConcurrente votosAFavor : Nat) : Bool :=
  capitalConcurrente > 0 &&
  decide (votosAFavor * denominadorDosTerciosPerdidaBICArt329Innum22 ≥
    capitalConcurrente * numeradorDosTerciosPerdidaBICArt329Innum22)

/-- Art. 329-innum-23: Eliminación de estatus B.I.C. por Superintendencia y plazo de `6` meses para reformar estatutos. -/
def plazoReformaTrasPerdidaBICMesesArt329Innum23 : Meses := ⟨6⟩

def adecuacionTrasEliminacionBICEnPlazoArt329Innum23 (mesesDesdeEliminacion : Meses) (reformoEstatutos : Bool) : Bool :=
  reformoEstatutos && decide (mesesDesdeEliminacion.valor ≤ plazoReformaTrasPerdidaBICMesesArt329Innum23.valor)

/-- Art. 329-innum-24: La Superintendencia no puede evaluar actividades sustantivas de impacto B.I.C. -/
def superintendenciaPuedeEvaluarImpactoSustantivoBICArt329Innum24 (esSuperintendencia : Bool) : Bool :=
  !esSuperintendencia

-- ============================================================================
-- 5. Reglas ejecutables: Transformación, Fusión y Escisión (Arts. 330 – 352-innum-1)
-- ============================================================================

/-- Art. 330: La transformación conforme a la ley conserva intacta la personalidad jurídica. -/
def conservaPersonalidadJuridicaEnTransformacionArt330 (conformeALey : Bool) : Bool :=
  conformeALey

/-- Art. 331: Transformación requiere `75 %` (`7500` bps) en nombre colectivo/comandita simple/Cía. Ltda.,
    y `2/3` en otras personas jurídicas. -/
def mayoriaTransformacionCompaniaBpsArt331 : PuntosBase := ⟨7500⟩
def numeradorDosTerciosPersonaJuridicaArt331 : Nat := 2
def denominadorDosTerciosPersonaJuridicaArt331 : Nat := 3

def aprobacionTransformacionValidaArt331
    (esPersonaJuridicaNoSocietaria : Bool) (totalBase votosAFavor : Nat) : Bool :=
  if totalBase == 0 then false
  else if esPersonaJuridicaNoSocietaria then
    decide (votosAFavor * denominadorDosTerciosPersonaJuridicaArt331 ≥
      totalBase * numeradorDosTerciosPersonaJuridicaArt331)
  else
    decide (votosAFavor * 10000 ≥ totalBase * mayoriaTransformacionCompaniaBpsArt331.valor)

/-- Art. 332: Balance de transformación cortado al día anterior, escritura pública dentro de `30` días y balance de separación. -/
def plazoEscrituraTransformacionDiasArt332 : Dias := ⟨30⟩

def formalizacionTransformacionValidaArt332
    (balanceCortadoDiaAnterior : Bool) (diasDesdeJunta : Dias) (huboSeparacion tieneBalanceSeparacion : Bool) : Bool :=
  balanceCortadoDiaAnterior &&
  decide (diasDesdeJunta.valor ≤ plazoEscrituraTransformacionDiasArt332.valor) &&
  (!huboSeparacion || tieneBalanceSeparacion)

/-- Art. 333: Separación en transformación: aviso `3` días consecutivos dentro de `5` días hábiles desde junta;
    ejercicio dentro de `5` días; impugnación de balance en `30` días. -/
def diasNotificacionConsecutivosTransfArt333 : Dias := ⟨3⟩
def plazoMaxEnvioNotifTransfDiasHabilesArt333 : Dias := ⟨5⟩
def plazoEjercicioSeparacionDiasArt333 : Dias := ⟨5⟩
def plazoImpugnacionBalanceTransfDiasArt333 : Dias := ⟨30⟩

def ejercicioSeparacionTransformacionValidoArt333
    (votoAFavor : Bool)
    (diasHabilesHastaNotif diasConsecutivosNotif diasDesdeUltimaNotifHastaSeparacion : Dias) : Bool :=
  !votoAFavor &&
  decide (diasHabilesHastaNotif.valor ≤ plazoMaxEnvioNotifTransfDiasHabilesArt333.valor) &&
  decide (diasConsecutivosNotif.valor ≥ diasNotificacionConsecutivosTransfArt333.valor) &&
  decide (diasDesdeUltimaNotifHastaSeparacion.valor ≤ plazoEjercicioSeparacionDiasArt333.valor)

def impugnacionBalanceTransformacionEnPlazoArt333 (diasDesdeFechaBalance : Dias) : Bool :=
  decide (diasDesdeFechaBalance.valor ≤ plazoImpugnacionBalanceTransfDiasArt333.valor)

/-- Art. 333.1: Oferta de acciones/participaciones a socios en `5` días para compra en `15` días y readquisición
    social en `5` días; renuncia al derecho de separación solo válida tras nacer la causal. -/
def plazoOfertaASociosSeparacionDiasArt333_1 : Dias := ⟨5⟩
def plazoAdquisicionSociosSeparacionDiasArt333_1 : Dias := ⟨15⟩
def plazoReadquisicionSociedadSeparacionDiasArt333_1 : Dias := ⟨5⟩

def tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1
    (diasOferta diasAdquisicionSocios diasReadquisicionSociedad : Dias) : Bool :=
  decide (diasOferta.valor ≤ plazoOfertaASociosSeparacionDiasArt333_1.valor) &&
  decide (diasAdquisicionSocios.valor ≤ plazoAdquisicionSociosSeparacionDiasArt333_1.valor) &&
  decide (diasReadquisicionSociedad.valor ≤ plazoReadquisicionSociedadSeparacionDiasArt333_1.valor)

def renunciaDerechoSeparacionValidaArt333_1 (despuesDelNacimientoCausal : Bool) : Bool :=
  despuesDelNacimientoCausal

/-- Art. 334: Informe de perito en máximo `2` meses; reembolso de contado en máximo `3` meses salvo acuerdo/decisión judicial. -/
def plazoInformePeritoSeparacionMesesArt334 : Meses := ⟨2⟩
def plazoMaxReembolsoSeparacionMesesArt334 : Meses := ⟨3⟩

def plazosReembolsoSeparacionCumplidosArt334
    (mesesInformePerito mesesHastaReembolso : Meses) (acuerdoOPagoJudicialDistinto : Bool) : Bool :=
  decide (mesesInformePerito.valor ≤ plazoInformePeritoSeparacionMesesArt334.valor) &&
  (acuerdoOPagoJudicialDistinto || decide (mesesHastaReembolso.valor ≤ plazoMaxReembolsoSeparacionMesesArt334.valor))

/-- Art. 335: Proporcionalidad de participaciones y mantenimiento de responsabilidad previa de socios colectivos. -/
def instrumentacionYProteccionTransformacionValidaArt335
    (mantieneProporcionCapital sociosColectivosConDeudasPrevias consentimientoAcreedores : Bool) : Bool :=
  mantieneProporcionCapital && (!sociosColectivosConDeudasPrevias || consentimientoAcreedores)

/-- Art. 336: Efectos de la transformación desde inscripción en Registro Mercantil (o Registro de Sociedades en SAS). -/
def transformacionSurteEfectoArt336
    (esTransformacionASAS inscritoRegistroMercantil inscritoRegistroSociedadesSAS : Bool) : Bool :=
  if esTransformacionASAS then inscritoRegistroSociedadesSAS else inscritoRegistroMercantil

/-- Art. 337: Formas de fusión: unión en nueva compañía o absorción, con sucesión en derechos y obligaciones. -/
def sucedeEnDerechosYObligacionesArt337 (m : ModalidadFusionArt337) : Bool :=
  match m with
  | .unionCompaniaNueva => true
  | .absorcionPorExistente => true

/-- Art. 338: Traspaso en bloque de patrimonios (disolución previa en unión) y participación proporcional. -/
def traspasoPatrimonialFusionValidoArt338
    (esFusionPorUnion disolucionPreviaAcordada traspasoEnBloque asignacionProporcional : Bool) : Bool :=
  traspasoEnBloque && asignacionProporcional && (!esFusionPorUnion || disolucionPreviaAcordada)

/-- Art. 339: Traspasos de activos tangibles o intangibles en fusión pueden realizarse a valor presente o de mercado. -/
def valoracionActivosFusionPermitidaArt339 (aValorPresenteOMercado : Bool) : Bool :=
  aValorPresenteOMercado

/-- Art. 340: Aprobación en junta extraordinaria, aprobación judicial/Superintendencia, inscripción y publicación. -/
def aprobacionEficaciaFusionValidaArt340
    (aprobadaEnJuntaExtraordinaria aprobadaSuperintendenciaOJuez inscritaYPublicada : Bool) : Bool :=
  aprobadaEnJuntaExtraordinaria && aprobadaSuperintendenciaOJuez && inscritaYPublicada

/-- Art. 341: Mayoría estatutaria de disolución voluntaria para fusión y responsabilidad de liquidador de absorbente. -/
def acuerdoYResponsabilidadFusionValidosArt341
    (cumpleMayoriaDisolucionVoluntaria absorbenteAsumePasivoYResponsabilidadLiquidador : Bool) : Bool :=
  cumpleMayoriaDisolucionVoluntaria && absorbenteAsumePasivoYResponsabilidadLiquidador

/-- Art. 342: Competencia de Superintendencia si interviene o resulta Cía. Ltda., S.A., comandita por acciones o mixta. -/
def fusionRequiereAprobacionSuperintendenciaArt342 (involucraCiaLtdaSAEnComanditaOMixta : Bool) : Bool :=
  involucraCiaLtdaSAEnComanditaOMixta

/-- Art. 343: Estados financieros y consolidado aprobados, escritura en mismo ejercicio económico y subrogación automática. -/
def ejecucionFusionValidaArt343
    (estadosFinancierosYConsolidadoAprobados mismoEjercicioEconomico subrogacionAutomaticaDerechos : Bool) : Bool :=
  estadosFinancierosYConsolidadoAprobados && mismoEjercicioEconomico && subrogacionAutomaticaDerechos

/-- Art. 344.1: Fusión simplificada en titularidad total (100 %) o mismo socio, con compensación si afecta terceros. -/
def fusionSimplificadaGrupoValidaArt344_1
    (titularidadTotalOMismoSocio determinacionAdminAbsorbente afectaNoIntervinientes compensadoValorRazonable : Bool) : Bool :=
  titularidadTotalOMismoSocio && determinacionAdminAbsorbente &&
  (!afectaNoIntervinientes || compensadoValorRazonable)

/-- Art. 344.2: Fusión abreviada con `> 90 %` (`9000` bps); socios con ≥ `1 %` (`100` bps) pueden exigir junta
    dentro de `15` días desde publicación del aviso en portal. -/
def umbralParticipacionFusionAbreviadaBpsArt344_2 : PuntosBase := ⟨9000⟩
def umbralMinoritariosExigenJuntaBpsArt344_2 : PuntosBase := ⟨100⟩
def plazoSolicitudJuntaFusionAbrevDiasArt344_2 : Dias := ⟨15⟩

def procedeFusionAbreviadaArt344_2
    (capitalTotalParticipada participacionAbsorbente : CentavosUSD) (avisoPublicadoPortal : Bool) : Bool :=
  avisoPublicadoPortal && capitalTotalParticipada.valor > 0 &&
  decide (participacionAbsorbente.valor * 10000 > capitalTotalParticipada.valor * umbralParticipacionFusionAbreviadaBpsArt344_2.valor)

def solicitudJuntaEnFusionAbreviadaValidaArt344_2
    (capitalTotal solicitantes : CentavosUSD) (diasDesdeAviso : Dias) : Bool :=
  capitalTotal.valor > 0 &&
  decide (solicitantes.valor * 10000 ≥ capitalTotal.valor * umbralMinoritariosExigenJuntaBpsArt344_2.valor) &&
  decide (diasDesdeAviso.valor ≤ plazoSolicitudJuntaFusionAbrevDiasArt344_2.valor)

/-- Art. 344.3: Plazo de `3` meses para pedir perito o demandar valor razonable en oferta de adquisición por fusión. -/
def plazoImpugnacionValorAdquisicionFusionMesesArt344_3 : Meses := ⟨3⟩

def reclamoValorRazonableFusionEnPlazoArt344_3 (mesesDesdeNotificacionVoluntadEnajenar : Meses) : Bool :=
  decide (mesesDesdeNotificacionVoluntadEnajenar.valor ≤ plazoImpugnacionValorAdquisicionFusionMesesArt344_3.valor)

def fusionConAdquisicionOAumentoValidaArt344_3 (adquisicionEfectuada aumentoCapitalRealizado : Bool) : Bool :=
  adquisicionEfectuada || aumentoCapitalRealizado

/-- Art. 344.4: Fusión inversa: enajenación en máximo `5` años o amortización; improcedente si readquiere `100 %` (`10000` bps). -/
def plazoMaxEnajenacionAccionesFusionInversaAniosArt344_4 : Anios := ⟨5⟩
def topeProhibidoReadquisicionTotalBpsArt344_4 : PuntosBase := ⟨10000⟩

def fusionInversaProcedeArt344_4
    (porcentajeReadquiridoBps : PuntosBase) (aniosHastaEnajenacionOAmortizacion : Anios) : Bool :=
  decide (porcentajeReadquiridoBps.valor < topeProhibidoReadquisicionTotalBpsArt344_4.valor) &&
  decide (aniosHastaEnajenacionOAmortizacion.valor ≤ plazoMaxEnajenacionAccionesFusionInversaAniosArt344_4.valor)

/-- Art. 344.5: Extinción o eliminación de inversiones recíprocas acordada por juntas generales en fusión. -/
def tratamientoInversionesReciprocasFusionValidoArt344_5
    (existenInversionesReciprocas acuerdoExtincionOEliminacion : Bool) : Bool :=
  !existenInversionesReciprocas || acuerdoExtincionOEliminacion

/-- Art. 345: Facultad de la junta general de socios para acordar la escisión. -/
def escisionAutorizadaPorJuntaArt345 (acuerdoJuntaGeneral : Bool) : Bool :=
  acuerdoJuntaGeneral

/-- Art. 345.1: Modalidades de escisión y participación proporcional salvo unanimidad del capital social. -/
def participacionSociosEnEscisionValidaArt345_1
    (m : ModalidadEscisionArt345_1) (esProporcional aprobacionUnanimeCapitalDiferente : Bool) : Bool :=
  match m with
  | .escisionTotal => esProporcional || aprobacionUnanimeCapitalDiferente
  | .escisionParcial => esProporcional || aprobacionUnanimeCapitalDiferente
  | .segregacion => esProporcional || aprobacionUnanimeCapitalDiferente

/-- Art. 345.2: Escisión total exige extinción de escindente y división en al menos `2` partes patrimoniales. -/
def minPartesEscisionTotalArt345_2 : Nat := 2

def esEscisionTotalValidaArt345_2 (extingueEscindente : Bool) (partesBeneficiarias : Nat) : Bool :=
  extingueEscindente && decide (partesBeneficiarias ≥ minPartesEscisionTotalArt345_2)

/-- Art. 345.3: Escisión parcial exige unidad económica, asignación proporcional y reducción de capital necesaria. -/
def esEscisionParcialValidaArt345_3
    (formaUnidadEconomica reduceCapitalNecesario asignaAccionesProporcionales : Bool) : Bool :=
  formaUnidadEconomica && reduceCapitalNecesario && asignaAccionesProporcionales

/-- Art. 345.4: Segregación exige unidad económica y recepción de títulos directamente por la sociedad segregada. -/
def esSegregacionValidaArt345_4 (formaUnidadEconomica accionesRecibidasPorSociedadSegregada : Bool) : Bool :=
  formaUnidadEconomica && accionesRecibidasPorSociedadSegregada

/-- Art. 345.5: Aprobación de bases de escisión con mayoría de reforma estatutaria en escindente y beneficiarias existentes. -/
def aprobacionBasesEscisionValidaArt345_5
    (mayoriaReformaEscindente existenBeneficiariasPrevias mayoriaReformaBeneficiarias : Bool) : Bool :=
  mayoriaReformaEscindente && (!existenBeneficiariasPrevias || mayoriaReformaBeneficiarias)

/-- Art. 345.6: En escisión total, pasivos no atribuidos generan responsabilidad solidaria de todas las beneficiarias. -/
def responsabilidadSolidariaPasivoNoAtribuidoEscisionArt345_6
    (esEscisionTotal pasivoNoAtribuidoEIninterpretable : Bool) : Bool :=
  esEscisionTotal && pasivoNoAtribuidoEIninterpretable

/-- Art. 345.7: Pluralidad de beneficiarias sin atribuir participaciones de todas exige consentimiento individual de afectados. -/
def asignacionNoUniformeEscisionValidaArt345_7
    (asignaATodosEnTodasBeneficiarias consentimientoIndividualAfectados : Bool) : Bool :=
  asignaATodosEnTodasBeneficiarias || consentimientoIndividualAfectados

/-- Art. 345.8: Transferencia en bloque y registro operan desde la inscripción en el Registro Mercantil. -/
def efectosEscisionOperanArt345_8 (escrituraInscritaRegistroMercantil bienesRegistrablesEnumerados : Bool) : Bool :=
  escrituraInscritaRegistroMercantil && bienesRegistrablesEnumerados

/-- Art. 346: La escindente mantiene su naturaleza aunque las compañías creadas adopten especie distinta. -/
def especieResultanteEscisionValidaArt346 (escindenteMantieneNaturaleza beneficiariaDistintaEspecie : Bool) : Bool :=
  let _ := beneficiariaDistintaEspecie
  escindenteMantieneNaturaleza

/-- Art. 347: Obligación de aumento previo de capital si el de la escindente es insuficiente para dividirse. -/
def capitalSuficienteParaEscisionArt347 (capitalSuficienteParaDivision aumentoPrevioRealizado : Bool) : Bool :=
  capitalSuficienteParaDivision || aumentoPrevioRealizado

/-- Art. 348: Requisitos del acuerdo de escisión (división patrimonial, estatuto nuevo, 3 estados remitidos). -/
def acuerdoEscisionCompletoArt348
    (apruebaDivisionPatrimonial apruebaEstatutoNuevas apruebaTresEstadosFinancieros remiteASuperintendencia : Bool) : Bool :=
  apruebaDivisionPatrimonial && apruebaEstatutoNuevas && apruebaTresEstadosFinancieros && remiteASuperintendencia

/-- Art. 349: Cancelación registral de la escindida en la misma resolución aprobatoria cuando deba desaparecer. -/
def cancelacionEscindidaEnResolucionArt349
    (escindidaDesaparece cancelacionDispuestaEnMismaResolucion : Bool) : Bool :=
  !escindidaDesaparece || cancelacionDispuestaEnMismaResolucion

/-- Art. 350: Procedencia de la escisión aún dentro del proceso de liquidación de la compañía. -/
def escisionEnLiquidacionPermitidaArt350 (enProcesoLiquidacion : Bool) : Bool :=
  let _ := enProcesoLiquidacion
  true

/-- Art. 351: Responsabilidad solidaria limitada a los activos netos recibidos por cada beneficiaria. -/
def topeResponsabilidadSolidariaBeneficiariaCentavosArt351
    (incumplimientoObligacionAsumidaOPrevia : Bool) (activosNetosAdjudicados montoReclamado : CentavosUSD) : Bool :=
  !incumplimientoObligacionAsumidaOPrevia || decide (montoReclamado.valor ≤ activosNetosAdjudicados.valor)

/-- Art. 352: Exención total de impuestos fiscales, provinciales y municipales en traspasos por fusión o escisión. -/
def traspasoFusionOEscisionExentoImpuestosArt352 (esTraspasoPorFusionOEscision : Bool) : Bool :=
  esTraspasoPorFusionOEscision

/-- Art. 352-innum-1: Escisiones múltiples requieren intervención de al menos `2` sociedades creando compañía nueva. -/
def minSociedadesEscisionMultipleArt352Innum1 : Nat := 2

def escisionMultipleValidaArt352Innum1
    (numSociedadesIntervinientes : Nat) (traspasoParaObjetoSocial participacionAProrrataOAcuerdoDistinto : Bool) : Bool :=
  decide (numSociedadesIntervinientes ≥ minSociedadesEscisionMultipleArt352Innum1) &&
  traspasoParaObjetoSocial && participacionAProrrataOAcuerdoDistinto

-- ============================================================================
-- 6. Clasificación exhaustiva 100 % de las 105 unidades de Bloque05
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-317-innum-52", categoria := .regla_mixta, resumen := "Reformas estatutarias SAS (quórum 50 %, mitad más uno, escritura si inmuebles).", funcionesAsociadas := ["quorumReformaEstatutariaSASArt317Innum52", "resolucionReformaEstatutariaSASArt317Innum52", "reformaEstatutariaSASValidaArt317Innum52"] }
  , { unidadId := "art-317-innum-53", categoria := .no_operativa, resumen := "Remisión normativa supletoria a reglas de transformación, fusión, escisión y separación.", funcionesAsociadas := [] }
  , { unidadId := "art-317-innum-54", categoria := .regla_determinista, resumen := "Transformación a SAS y desde SAS con voto favorable de 2/3 del capital social.", funcionesAsociadas := ["numeradorDosTerciosTransformacionSASArt317Innum54", "denominadorDosTerciosTransformacionSASArt317Innum54", "transformacionSASValidaArt317Innum54"] }
  , { unidadId := "art-317-innum-55", categoria := .regla_determinista, resumen := "Derecho de separación de disidentes y no concurrentes ante transformación de SAS.", funcionesAsociadas := ["tieneDerechoSeparacionSASArt317Innum55"] }
  , { unidadId := "art-317-innum-56", categoria := .regla_determinista, resumen := "Fusión de SAS entre sí o con otras compañías reguladas por la Ley.", funcionesAsociadas := ["fusionSASValidaArt317Innum56"] }
  , { unidadId := "art-317-innum-57", categoria := .regla_determinista, resumen := "Escisión de SAS o hacia SAS observando órgano competente y solemnidades.", funcionesAsociadas := ["escisionSASValidaArt317Innum57"] }
  , { unidadId := "art-317-innum-58", categoria := .regla_mixta, resumen := "Fusión abreviada entre SAS (> 90 %, notificación 3 días dentro de 3 días hábiles).", funcionesAsociadas := ["umbralParticipacionFusionAbreviadaSASBpsArt317Innum58", "diasNotificacionConsecutivosFusionAbrevSASArt317Innum58", "plazoMaxInicioNotifFusionAbrevSASDiasArt317Innum58", "fusionAbreviadaSASValidaArt317Innum58"] }
  , { unidadId := "art-317-innum-59", categoria := .regla_determinista, resumen := "Disolución de pleno derecho SAS (3 ejercicios Art. 20, plazo vencido, quiebra).", funcionesAsociadas := ["ejerciciosIncumplimientoDisolucionSASArt317Innum59", "disolucionPlenoDerechoSASArt317Innum59"] }
  , { unidadId := "art-317-innum-60", categoria := .no_operativa, resumen := "Artículo derogado en el corpus oficial vigente sin efecto operativo.", funcionesAsociadas := [] }
  , { unidadId := "art-317-innum-61", categoria := .no_operativa, resumen := "Artículo derogado sin texto ni efecto operativo vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-317-innum-62", categoria := .regla_determinista, resumen := "Disolución voluntaria y proceso abreviado SAS (resolución previa solo en abreviado).", funcionesAsociadas := ["disolucionVoluntariaOAbreviadaSASValidaArt317Innum62"] }
  , { unidadId := "art-317-innum-63", categoria := .regla_determinista, resumen := "Exención tributaria total para adjudicaciones derivadas de liquidación societaria.", funcionesAsociadas := ["adjudicacionLiquidacionExentaTributosArt317Innum63"] }
  , { unidadId := "art-317-innum-64", categoria := .regla_determinista, resumen := "Adjudicación de inmuebles por liquidación SAS mediante acta protocolizada e inscrita.", funcionesAsociadas := ["tituloPropiedadInmuebleLiquidacionSASValidoArt317Innum64"] }
  , { unidadId := "art-317-innum-65", categoria := .regla_derrotable, resumen := "Reactivación de SAS hasta antes de cancelación registral e informe de control si aplica.", funcionesAsociadas := ["reactivacionSASValidaArt317Innum65"] }
  , { unidadId := "art-317-innum-66", categoria := .regla_determinista, resumen := "Cancelación registral SAS prohibiendo exigir certificados de cumplimiento externos.", funcionesAsociadas := ["cancelacionRegistralSASProcedeArt317Innum66"] }
  , { unidadId := "art-317-innum-67", categoria := .regla_determinista, resumen := "Aprobación de cuentas y remisión documental SAS en el primer cuatrimestre (4 meses).", funcionesAsociadas := ["plazoRemisionDocumentalSASMesesArt317Innum67", "cumplimientoEstadosFinancierosSASArt317Innum67"] }
  , { unidadId := "art-317-innum-68", categoria := .regla_derrotable, resumen := "Inaplicabilidad del Art. 211 en SAS salvo estipulación estatutaria contraria.", funcionesAsociadas := ["aplicaProhibicionArt211EnSASArt317Innum68"] }
  , { unidadId := "art-317-innum-69", categoria := .regla_mixta, resumen := "Exclusión de accionistas SAS por mitad más uno y causal de 2 años en extranjeras.", funcionesAsociadas := ["aniosIncumplimientoExclusionExtranjeraSASArt317Innum69", "exclusionAccionistaSASValidaArt317Innum69"] }
  , { unidadId := "art-317-innum-70", categoria := .regla_derrotable, resumen := "Carácter facultativo de la reserva legal en SAS frente a su obligatoriedad en S.A.", funcionesAsociadas := ["reservaLegalObligatoriaSASArt317Innum70"] }
  , { unidadId := "art-317-innum-71", categoria := .regla_mixta, resumen := "Anticipos de dividendos en SAS y liquidación dentro del primer semestre (6 meses).", funcionesAsociadas := ["semestreLiquidacionAnticiposMesesArt317Innum71", "anticipoDividendosSASPermitidoArt317Innum71", "liquidacionAnticipoEnPlazoSASArt317Innum71"] }
  , { unidadId := "art-317-innum-72", categoria := .regla_derrotable, resumen := "Prohibición de asistencia financiera para adquirir acciones SAS salvo estatuto o 100 %.", funcionesAsociadas := ["asistenciaFinancieraAccionesSASPermitidaArt317Innum72"] }
  , { unidadId := "art-317-innum-73", categoria := .regla_derrotable, resumen := "Mediación y arbitraje en conflictos societarios SAS y sujeción de cesionarios/admins.", funcionesAsociadas := ["resolucionAlternativaConflictosSASValidaArt317Innum73"] }
  , { unidadId := "art-317-innum-74", categoria := .regla_determinista, resumen := "Unanimidad del 100 % del capital para cláusulas de restricción, autorización o arbitraje.", funcionesAsociadas := ["quorumUnanimidadClausulasEspecialesSASBpsArt317Innum74", "reformaClausulaEspecialSASValidaArt317Innum74"] }
  , { unidadId := "art-317-innum-75", categoria := .regla_determinista, resumen := "Responsabilidad solidaria por fraude a la ley o abuso en SAS y levantamiento de velo.", funcionesAsociadas := ["responsabilidadSolidariaFraudeSASArt317Innum75"] }
  , { unidadId := "art-317-innum-76", categoria := .regla_determinista, resumen := "Abuso del derecho de voto (mayoría, minoría o paridad), indemnización y nulidad.", funcionesAsociadas := ["ModalidadAbusoVotoSASArt317Innum76", "configuraAbusoDerechoVotoSASArt317Innum76"] }
  , { unidadId := "art-317-innum-77", categoria := .regla_determinista, resumen := "Validez de libros sociales y contables electrónicos SAS con firma electrónica.", funcionesAsociadas := ["librosElectronicosSASValidosArt317Innum77"] }
  , { unidadId := "art-317-innum-78", categoria := .regla_derrotable, resumen := "Acceso a libros SAS, deber de sigilo y prohibición de divulgación sin autorización.", funcionesAsociadas := ["divulgacionInfoReservadaSASPermitidaArt317Innum78"] }
  , { unidadId := "art-317-innum-79", categoria := .regla_determinista, resumen := "Intervención administrativa de la SAS por la Superintendencia según causales legales.", funcionesAsociadas := ["procedeIntervencionSASArt317Innum79"] }
  , { unidadId := "art-317-innum-80", categoria := .regla_derrotable, resumen := "Orden jerárquico de fuentes supletorias aplicables a la SAS.", funcionesAsociadas := ["FuenteSupletoriaSASArt317Innum80", "ordenPrelacionSupletoriaSASArt317Innum80"] }
  , { unidadId := "art-317-innum-81", categoria := .regla_determinista, resumen := "Sujeción de la SAS a inspección, vigilancia y control de la Superintendencia.", funcionesAsociadas := ["sujetaAControlSuperintendenciaSASArt317Innum81"] }
  , { unidadId := "art-317-innum-82", categoria := .regla_mixta, resumen := "Actos con aprobación previa de Superintendencia y caducidad de control posterior en 7 años.", funcionesAsociadas := ["ActoAprobacionPreviaSASArt317Innum82", "caducidadControlPosteriorSASAniosArt317Innum82", "requiereResolucionPreviaActoSASArt317Innum82", "controlPosteriorSASEnPlazoArt317Innum82"] }
  , { unidadId := "art-318", categoria := .regla_mixta, resumen := "Obligatoriedad de auditoría externa anual por umbral de activos o disposición motivada.", funcionesAsociadas := ["requiereAuditoriaExternaArt318"] }
  , { unidadId := "art-319", categoria := .definicion, resumen := "Función de la auditoría externa: dictamen sobre estados financieros sin perjuicio de control.", funcionesAsociadas := ["funcionPrincipalAuditorExternoArt319"] }
  , { unidadId := "art-320", categoria := .regla_determinista, resumen := "Selección de auditores externos calificados por junta general o apoderado general.", funcionesAsociadas := ["seleccionAuditorExternoValidaArt320"] }
  , { unidadId := "art-321", categoria := .regla_determinista, resumen := "Contratación de auditores hasta 90 días antes del cierre y aviso dentro de 30 días.", funcionesAsociadas := ["antelacionMinContratacionAuditorDiasArt321", "plazoAvisoContratacionAuditorDiasArt321", "contratacionYAvisoAuditorEnPlazoArt321"] }
  , { unidadId := "art-322", categoria := .regla_determinista, resumen := "Acceso irrestricto en todo tiempo del auditor externo a contabilidad y respaldos.", funcionesAsociadas := ["accesoAuditorExternoPermitidoArt322"] }
  , { unidadId := "art-323", categoria := .regla_determinista, resumen := "Plazos previos de auditoría: 45 días estados financieros, 20 días citación y 8 días informe.", funcionesAsociadas := ["antelacionEstadosAAuditorDiasArt323", "antelacionCitacionJuntaAAuditorDiasArt323", "antelacionInformeASociosDiasArt323", "plazosAuditoriaExternaCumplidosArt323"] }
  , { unidadId := "art-324", categoria := .regla_determinista, resumen := "Llamado a junta por Directorio o >= 10 % capital y remisión de copia en 8 días.", funcionesAsociadas := ["umbralLlamadoAuditorBpsArt324", "plazoRemisionCopiaAuditorDiasArt324", "llamadoAuditorAJuntaValidoArt324", "remisionCopiaAuditorEnPlazoArt324"] }
  , { unidadId := "art-325", categoria := .regla_derrotable, resumen := "Multa e intervención por falta de contratación de auditoría externa sin causa justificada.", funcionesAsociadas := ["sancionFaltaAuditoriaExternaArt325"] }
  , { unidadId := "art-326", categoria := .regla_mixta, resumen := "Exclusividad de auditoría (1 año antes/después) y rotación máxima de 5 años consecutivos.", funcionesAsociadas := ["anioIncompatibilidadServiciosPreviosOPosterioresArt326", "maxAniosConsecutivosMismoAuditadoArt326", "auditorExternoElegiblePorRotacionYExclusividadArt326"] }
  , { unidadId := "art-327", categoria := .regla_determinista, resumen := "Fijación de aranceles de auditores externos mediante resolución de Superintendencia.", funcionesAsociadas := ["arancelAuditorExternoValidoArt327"] }
  , { unidadId := "art-328", categoria := .regla_determinista, resumen := "Inhabilidades para auditor externo (4to/2do grado, 51 % firma, domicilio, 5 años exfuncionarios).", funcionesAsociadas := ["maxGradoConsangAuditorArt328", "maxGradoAfinAuditorArt328", "umbralInteresRelevanteFirmaAuditoraBpsArt328", "aniosInhabilidadExFuncionarioSuperArt328", "inhabilitadoAuditorExternoArt328"] }
  , { unidadId := "art-329", categoria := .regla_determinista, resumen := "Prohibiciones al auditor externo y administradores de firmas auditoras.", funcionesAsociadas := ["actuacionAuditorExternoPermitidaArt329"] }
  , { unidadId := "art-329-innum-1", categoria := .regla_determinista, resumen := "Agregado obligatorio de expresión Sociedad de Beneficio e Interés Colectivo o B.I.C.", funcionesAsociadas := ["denominacionBICValidaArt329Innum1"] }
  , { unidadId := "art-329-innum-2", categoria := .definicion, resumen := "Definición de sociedad B.I.C. sin transformación societaria ni creación de nueva sociedad.", funcionesAsociadas := ["calificaComoSociedadBICArt329Innum2"] }
  , { unidadId := "art-329-innum-3", categoria := .regla_determinista, resumen := "Adopción de categoría B.I.C. mediante junta general con 2/3 del capital social.", funcionesAsociadas := ["numeradorDosTerciosAdopcionBICArt329Innum3", "denominadorDosTerciosAdopcionBICArt329Innum3", "adopcionCalidadBICAprobadaArt329Innum3"] }
  , { unidadId := "art-329-innum-4", categoria := .regla_determinista, resumen := "Obligación estatutaria de impacto positivo, inscripción registral y remisión a Superintendencia.", funcionesAsociadas := ["reformaEstatutariaBICValidaArt329Innum4"] }
  , { unidadId := "art-329-innum-5", categoria := .regla_determinista, resumen := "Incentivos B.I.C. tras 5 ejercicios acreditados: prioridad pública y reducción 50 % contribuciones.", funcionesAsociadas := ["ejerciciosAcreditadosIncentivoBICArt329Innum5", "reduccionContribucionesBICBpsArt329Innum5", "accedeIncentivosBICArt329Innum5", "contribucionSocietariaBICCentavosArt329Innum5"] }
  , { unidadId := "art-329-innum-6", categoria := .regla_derrotable, resumen := "Impacto sobre estándares legales y acreditación estatal o por certificadoras acreditadas.", funcionesAsociadas := ["acreditacionImpactoBICValidaArt329Innum6"] }
  , { unidadId := "art-329-innum-7", categoria := .regla_determinista, resumen := "Derecho de separación para socios disidentes y no concurrentes por adopción B.I.C.", funcionesAsociadas := ["derechoSeparacionPorAdopcionBICArt329Innum7"] }
  , { unidadId := "art-329-innum-8", categoria := .definicion, resumen := "Cinco áreas de impacto B.I.C. de adopción facultativa y observancia obligatoria tras elección.", funcionesAsociadas := ["AreaImpactoBICArt329Innum8", "observanciaAreaImpactoObligatoriaArt329Innum8"] }
  , { unidadId := "art-329-innum-9", categoria := .definicion, resumen := "Aspectos del área de impacto en gobernanza corporativa de sociedades B.I.C.", funcionesAsociadas := ["AspectoGobernanzaBICArt329Innum9", "esAspectoGobernanzaBICArt329Innum9"] }
  , { unidadId := "art-329-innum-10", categoria := .definicion, resumen := "Aspectos del área de impacto en capital laboral de sociedades B.I.C.", funcionesAsociadas := ["AspectoCapitalLaboralBICArt329Innum10", "esAspectoCapitalLaboralBICArt329Innum10"] }
  , { unidadId := "art-329-innum-11", categoria := .definicion, resumen := "Aspectos del área de impacto en la comunidad de sociedades B.I.C.", funcionesAsociadas := ["AspectoComunidadBICArt329Innum11", "esAspectoComunidadBICArt329Innum11"] }
  , { unidadId := "art-329-innum-12", categoria := .definicion, resumen := "Aspectos del área de impacto medioambiental de sociedades B.I.C.", funcionesAsociadas := ["AspectoAmbientalBICArt329Innum12", "esAspectoAmbientalBICArt329Innum12"] }
  , { unidadId := "art-329-innum-13", categoria := .definicion, resumen := "Aspectos del área de impacto en clientes de sociedades B.I.C.", funcionesAsociadas := ["AspectoClientesBICArt329Innum13", "esAspectoClientesBICArt329Innum13"] }
  , { unidadId := "art-329-innum-14", categoria := .regla_derrotable, resumen := "Carácter enunciativo de rubros y facultad de adoptar medidas adicionales de impacto positivo.", funcionesAsociadas := ["medidaAdicionalImpactoBICPermitidaArt329Innum14"] }
  , { unidadId := "art-329-innum-15", categoria := .regla_determinista, resumen := "Deber anual de preparar informe de impacto de gestión B.I.C. por representante legal.", funcionesAsociadas := ["informeAnualImpactoBICValidoArt329Innum15"] }
  , { unidadId := "art-329-innum-16", categoria := .regla_determinista, resumen := "Requisitos del estándar independiente de reporte B.I.C. (comprensibilidad, independencia, confiabilidad, transparencia).", funcionesAsociadas := ["estandarInformeBICValidoArt329Innum16"] }
  , { unidadId := "art-329-innum-17", categoria := .regla_determinista, resumen := "Facultad de elegir estándares independientes nacionales o internacionales apropiados.", funcionesAsociadas := ["eleccionEstandarIndependienteBICArt329Innum17"] }
  , { unidadId := "art-329-innum-18", categoria := .regla_determinista, resumen := "Disponibilidad de informe de impacto certificado al menos 8 días antes de junta general.", funcionesAsociadas := ["antelacionMinInformeImpactoBICDiasArt329Innum18", "informeImpactoBICDisponibleEnPlazoArt329Innum18"] }
  , { unidadId := "art-329-innum-19", categoria := .regla_determinista, resumen := "Publicación web o entrega gratuita del informe en 15 días omitiendo gastos salariales.", funcionesAsociadas := ["plazoPublicacionInformeImpactoBICDiasArt329Innum19", "publicacionInformeImpactoBICValidaArt329Innum19"] }
  , { unidadId := "art-329-innum-20", categoria := .regla_determinista, resumen := "Ampliación del deber fiduciario de administradores B.I.C. a siete grupos de interés.", funcionesAsociadas := ["deberFiduciarioAmpliadoBICCumpidoArt329Innum20"] }
  , { unidadId := "art-329-innum-21", categoria := .regla_mixta, resumen := "Legitimación judicial exclusiva de socios y exención personal por reducción de utilidades.", funcionesAsociadas := ["legitimadoExigirDeberFiduciarioBICArt329Innum21", "exentoResponsabilidadPorMenorUtilidadBICArt329Innum21"] }
  , { unidadId := "art-329-innum-22", categoria := .regla_determinista, resumen := "Pérdida voluntaria de categoría B.I.C. por 2/3 del capital concurrente y separación.", funcionesAsociadas := ["numeradorDosTerciosPerdidaBICArt329Innum22", "denominadorDosTerciosPerdidaBICArt329Innum22", "perdidaVoluntariaCalidadBICValidaArt329Innum22"] }
  , { unidadId := "art-329-innum-23", categoria := .regla_determinista, resumen := "Eliminación de estatus B.I.C. por Superintendencia y plazo de 6 meses para reformar estatutos.", funcionesAsociadas := ["plazoReformaTrasPerdidaBICMesesArt329Innum23", "adecuacionTrasEliminacionBICEnPlazoArt329Innum23"] }
  , { unidadId := "art-329-innum-24", categoria := .regla_determinista, resumen := "Incompetencia de la Superintendencia para evaluar el fondo de las actividades de impacto B.I.C.", funcionesAsociadas := ["superintendenciaPuedeEvaluarImpactoSustantivoBICArt329Innum24"] }
  , { unidadId := "art-330", categoria := .definicion, resumen := "Definición de transformación societaria sin disolución ni pérdida de personalidad jurídica.", funcionesAsociadas := ["conservaPersonalidadJuridicaEnTransformacionArt330"] }
  , { unidadId := "art-331", categoria := .regla_determinista, resumen := "Mayorías de transformación societaria (75 % en colectivas/comandita simple/Ltda.; 2/3 otras).", funcionesAsociadas := ["mayoriaTransformacionCompaniaBpsArt331", "numeradorDosTerciosPersonaJuridicaArt331", "denominadorDosTerciosPersonaJuridicaArt331", "aprobacionTransformacionValidaArt331"] }
  , { unidadId := "art-332", categoria := .regla_determinista, resumen := "Balance de transformación al día anterior, escritura en 30 días y balance de separación.", funcionesAsociadas := ["plazoEscrituraTransformacionDiasArt332", "formalizacionTransformacionValidaArt332"] }
  , { unidadId := "art-333", categoria := .regla_mixta, resumen := "Separación en transformación (5d envío, 3d aviso, 5d retiro) e impugnación de balance en 30d.", funcionesAsociadas := ["diasNotificacionConsecutivosTransfArt333", "plazoMaxEnvioNotifTransfDiasHabilesArt333", "plazoEjercicioSeparacionDiasArt333", "plazoImpugnacionBalanceTransfDiasArt333", "ejercicioSeparacionTransformacionValidoArt333", "impugnacionBalanceTransformacionEnPlazoArt333"] }
  , { unidadId := "art-333-1", categoria := .regla_mixta, resumen := "Oferta de separación a socios (5d), compra (15d), readquisición (5d) e irrenunciabilidad anticipada.", funcionesAsociadas := ["plazoOfertaASociosSeparacionDiasArt333_1", "plazoAdquisicionSociosSeparacionDiasArt333_1", "plazoReadquisicionSociedadSeparacionDiasArt333_1", "tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1", "renunciaDerechoSeparacionValidaArt333_1"] }
  , { unidadId := "art-334", categoria := .regla_derrotable, resumen := "Reembolso en separación: perito en 2 meses y pago de contado dentro de 3 meses.", funcionesAsociadas := ["plazoInformePeritoSeparacionMesesArt334", "plazoMaxReembolsoSeparacionMesesArt334", "plazosReembolsoSeparacionCumplidosArt334"] }
  , { unidadId := "art-335", categoria := .regla_derrotable, resumen := "Proporcionalidad de participaciones y subsistencia de responsabilidad previa de socios colectivos.", funcionesAsociadas := ["instrumentacionYProteccionTransformacionValidaArt335"] }
  , { unidadId := "art-336", categoria := .regla_determinista, resumen := "Eficacia de transformación desde inscripción en Registro Mercantil (o Registro SAS).", funcionesAsociadas := ["transformacionSurteEfectoArt336"] }
  , { unidadId := "art-337", categoria := .definicion, resumen := "Formas de fusión societaria por unión en nueva sociedad o por absorción.", funcionesAsociadas := ["ModalidadFusionArt337", "sucedeEnDerechosYObligacionesArt337"] }
  , { unidadId := "art-338", categoria := .regla_determinista, resumen := "Traspaso en bloque patrimonial, disolución en fusión por unión y proporción accionaria.", funcionesAsociadas := ["traspasoPatrimonialFusionValidoArt338"] }
  , { unidadId := "art-339", categoria := .regla_determinista, resumen := "Valoración de traspasos de activos tangibles o intangibles en fusión a valor presente o mercado.", funcionesAsociadas := ["valoracionActivosFusionPermitidaArt339"] }
  , { unidadId := "art-340", categoria := .regla_determinista, resumen := "Aprobación en junta extraordinaria, aprobación estatal, inscripción y publicación de fusión.", funcionesAsociadas := ["aprobacionEficaciaFusionValidaArt340"] }
  , { unidadId := "art-341", categoria := .regla_determinista, resumen := "Mayoría de disolución voluntaria para fusión y responsabilidad de liquidador de absorbente.", funcionesAsociadas := ["acuerdoYResponsabilidadFusionValidosArt341"] }
  , { unidadId := "art-342", categoria := .regla_determinista, resumen := "Aprobación por Superintendencia en fusiones con Cía. Ltda., S.A., comandita o mixta.", funcionesAsociadas := ["fusionRequiereAprobacionSuperintendenciaArt342"] }
  , { unidadId := "art-343", categoria := .regla_determinista, resumen := "Estados consolidados, escritura en mismo ejercicio y subrogación automática de licencias/sucursales.", funcionesAsociadas := ["ejecucionFusionValidaArt343"] }
  , { unidadId := "art-344", categoria := .no_operativa, resumen := "Remisión normativa pura a las disposiciones de transformación para lo no previsto en fusión.", funcionesAsociadas := [] }
  , { unidadId := "art-344-1", categoria := .regla_derrotable, resumen := "Fusión simplificada por titularidad total (100 %) o mismo socio y compensación.", funcionesAsociadas := ["fusionSimplificadaGrupoValidaArt344_1"] }
  , { unidadId := "art-344-2", categoria := .regla_determinista, resumen := "Fusión abreviada (> 90 %) y facultad del 1 % del capital de exigir junta en 15 días.", funcionesAsociadas := ["umbralParticipacionFusionAbreviadaBpsArt344_2", "umbralMinoritariosExigenJuntaBpsArt344_2", "plazoSolicitudJuntaFusionAbrevDiasArt344_2", "procedeFusionAbreviadaArt344_2", "solicitudJuntaEnFusionAbreviadaValidaArt344_2"] }
  , { unidadId := "art-344-3", categoria := .regla_mixta, resumen := "Oferta de adquisición en fusión y plazo de 3 meses para peritaje o acción judicial de valor.", funcionesAsociadas := ["plazoImpugnacionValorAdquisicionFusionMesesArt344_3", "reclamoValorRazonableFusionEnPlazoArt344_3", "fusionConAdquisicionOAumentoValidaArt344_3"] }
  , { unidadId := "art-344-4", categoria := .regla_mixta, resumen := "Fusión inversa: enajenación en 5 años o amortización; improcedente si readquiere 100 %.", funcionesAsociadas := ["plazoMaxEnajenacionAccionesFusionInversaAniosArt344_4", "topeProhibidoReadquisicionTotalBpsArt344_4", "fusionInversaProcedeArt344_4"] }
  , { unidadId := "art-344-5", categoria := .regla_determinista, resumen := "Extinción o eliminación de inversiones recíprocas por juntas en fusión.", funcionesAsociadas := ["tratamientoInversionesReciprocasFusionValidoArt344_5"] }
  , { unidadId := "art-345", categoria := .regla_determinista, resumen := "Competencia de la junta general para acordar la escisión societaria.", funcionesAsociadas := ["escisionAutorizadaPorJuntaArt345"] }
  , { unidadId := "art-345-1", categoria := .regla_derrotable, resumen := "Modalidades de escisión y regla de proporcionalidad salvo unanimidad del capital social.", funcionesAsociadas := ["ModalidadEscisionArt345_1", "participacionSociosEnEscisionValidaArt345_1"] }
  , { unidadId := "art-345-2", categoria := .definicion, resumen := "Definición de escisión total (extinción y transmisión en >= 2 partes por sucesión universal).", funcionesAsociadas := ["minPartesEscisionTotalArt345_2", "esEscisionTotalValidaArt345_2"] }
  , { unidadId := "art-345-3", categoria := .definicion, resumen := "Definición de escisión parcial (unidad económica, proporción y reducción de capital).", funcionesAsociadas := ["esEscisionParcialValidaArt345_3"] }
  , { unidadId := "art-345-4", categoria := .definicion, resumen := "Definición de segregación (unidad económica recibiendo títulos la sociedad segregada).", funcionesAsociadas := ["esSegregacionValidaArt345_4"] }
  , { unidadId := "art-345-5", categoria := .regla_determinista, resumen := "Aprobación de bases de escisión con mayoría de reforma estatutaria en intervinientes.", funcionesAsociadas := ["aprobacionBasesEscisionValidaArt345_5"] }
  , { unidadId := "art-345-6", categoria := .regla_determinista, resumen := "Distribución proporcional de activos y solidaridad por pasivos no atribuidos en escisión total.", funcionesAsociadas := ["responsabilidadSolidariaPasivoNoAtribuidoEscisionArt345_6"] }
  , { unidadId := "art-345-7", categoria := .regla_determinista, resumen := "Exigencia de consentimiento individual si no se atribuyen títulos de todas las beneficiarias.", funcionesAsociadas := ["asignacionNoUniformeEscisionValidaArt345_7"] }
  , { unidadId := "art-345-8", categoria := .regla_determinista, resumen := "Transferencia en bloque, asunción de obligaciones e inscripción desde Registro Mercantil.", funcionesAsociadas := ["efectosEscisionOperanArt345_8"] }
  , { unidadId := "art-346", categoria := .regla_determinista, resumen := "Mantenimiento de naturaleza de escindente y libertad de especie de compañías creadas.", funcionesAsociadas := ["especieResultanteEscisionValidaArt346"] }
  , { unidadId := "art-347", categoria := .regla_determinista, resumen := "Aumento previo de capital obligatorio si el de escindente es insuficiente para escisión.", funcionesAsociadas := ["capitalSuficienteParaEscisionArt347"] }
  , { unidadId := "art-348", categoria := .regla_determinista, resumen := "Contenido de acuerdo de escisión: división patrimonial, estatuto y tres estados financieros.", funcionesAsociadas := ["acuerdoEscisionCompletoArt348"] }
  , { unidadId := "art-349", categoria := .regla_determinista, resumen := "Cancelación de inscripción de escindida desaparecida en la misma resolución aprobatoria.", funcionesAsociadas := ["cancelacionEscindidaEnResolucionArt349"] }
  , { unidadId := "art-350", categoria := .regla_determinista, resumen := "Permisibilidad de escisión dentro del proceso de liquidación de una compañía.", funcionesAsociadas := ["escisionEnLiquidacionPermitidaArt350"] }
  , { unidadId := "art-351", categoria := .regla_determinista, resumen := "Responsabilidad solidaria en escisión limitada a los activos netos adjudicados.", funcionesAsociadas := ["topeResponsabilidadSolidariaBeneficiariaCentavosArt351"] }
  , { unidadId := "art-352", categoria := .regla_determinista, resumen := "Exención de impuestos fiscales, provinciales y municipales en fusión y escisión.", funcionesAsociadas := ["traspasoFusionOEscisionExentoImpuestosArt352"] }
  , { unidadId := "art-352-innum-1", categoria := .regla_derrotable, resumen := "Escisiones múltiples con intervención de >= 2 sociedades creando nueva compañía a prorrata.", funcionesAsociadas := ["minSociedadesEscisionMultipleArt352Innum1", "escisionMultipleValidaArt352Innum1"] }
  ]

-- ============================================================================
-- 7. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b5_control_posterior_sas_caduca_a_los_7_anios_art317_innum82 :
    ∀ (a : Anios),
      a.valor > 7 →
      controlPosteriorSASEnPlazoArt317Innum82 a = false := by
  intro a ha
  unfold controlPosteriorSASEnPlazoArt317Innum82 caducidadControlPosteriorSASAniosArt317Innum82
  simp only [decide_eq_false_iff_not]
  omega

theorem thm_lc_b5_superintendencia_no_evalua_fondo_impacto_bic_art329_innum24 :
    superintendenciaPuedeEvaluarImpactoSustantivoBICArt329Innum24 true = false := by
  rfl

theorem thm_lc_b5_contribucion_bic_reducida_mitad_tras_5_ejercicios_art329_innum5 :
    ∀ (e : Anios) (c : CentavosUSD),
      e.valor ≥ 5 →
      (contribucionSocietariaBICCentavosArt329Innum5 e c).valor =
        c.valor - (c.valor * 5000) / 10000 := by
  intro e c he
  unfold contribucionSocietariaBICCentavosArt329Innum5 accedeIncentivosBICArt329Innum5
    ejerciciosAcreditadosIncentivoBICArt329Innum5 reduccionContribucionesBICBpsArt329Innum5 aplicarPuntosBase
  have ht : decide (e.valor ≥ 5) = true := by
    simp only [decide_eq_true_eq]
    exact he
  simp [ht]

theorem thm_lc_b5_fusion_inversa_improcedente_con_100_porciento_art344_4 :
    ∀ (a : Anios),
      fusionInversaProcedeArt344_4 ⟨10000⟩ a = false := by
  intro a
  unfold fusionInversaProcedeArt344_4 topeProhibidoReadquisicionTotalBpsArt344_4
  simp

theorem thm_lc_b5_cancelacion_sas_prohibe_exigir_certificados_externos_art317_innum66 :
    ∀ (liq : Bool),
      cancelacionRegistralSASProcedeArt317Innum66 liq true = false := by
  intro liq
  unfold cancelacionRegistralSASProcedeArt317Innum66
  simp

theorem thm_lc_b5_responsabilidad_beneficiaria_acotada_a_activos_netos_art351 :
    ∀ (an rec : CentavosUSD),
      rec.valor > an.valor →
      topeResponsabilidadSolidariaBeneficiariaCentavosArt351 true an rec = false := by
  intro an rec hrec
  unfold topeResponsabilidadSolidariaBeneficiariaCentavosArt351
  simp only [Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
  omega

theorem thm_lc_b5_escision_en_liquidacion_siempre_permitida_art350 :
    ∀ (liq : Bool), escisionEnLiquidacionPermitidaArt350 liq = true := by
  intro liq
  rfl

-- ============================================================================
-- 8. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    quorumReformaEstatutariaSASArt317Innum52 true 10 4 = false ∧
    quorumReformaEstatutariaSASArt317Innum52 true 10 5 = true ∧
    quorumReformaEstatutariaSASArt317Innum52 false 10 0 = false ∧
    quorumReformaEstatutariaSASArt317Innum52 false 10 1 = true ∧
    resolucionReformaEstatutariaSASArt317Innum52 0 0 = false ∧
    resolucionReformaEstatutariaSASArt317Innum52 1 1 = true ∧
    resolucionReformaEstatutariaSASArt317Innum52 2 1 = false ∧
    resolucionReformaEstatutariaSASArt317Innum52 2 2 = true ∧
    reformaEstatutariaSASValidaArt317Innum52 true true true = true ∧
    transformacionSASValidaArt317Innum54 300 199 true = false ∧
    transformacionSASValidaArt317Innum54 300 200 true = true ∧
    transformacionSASValidaArt317Innum54 300 201 true = true ∧
    tieneDerechoSeparacionSASArt317Innum55 false = true ∧
    fusionSASValidaArt317Innum56 true true true = true ∧
    escisionSASValidaArt317Innum57 true true = true ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 8999 true ⟨3⟩ ⟨3⟩ = false ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9000 true ⟨3⟩ ⟨3⟩ = false ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9001 true ⟨3⟩ ⟨3⟩ = true ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9500 true ⟨2⟩ ⟨3⟩ = false ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9500 true ⟨4⟩ ⟨3⟩ = true ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9500 true ⟨3⟩ ⟨2⟩ = true ∧
    fusionAbreviadaSASValidaArt317Innum58 true 10000 9500 true ⟨3⟩ ⟨4⟩ = false ∧
    disolucionPlenoDerechoSASArt317Innum59 ⟨2⟩ false false = false ∧
    disolucionPlenoDerechoSASArt317Innum59 ⟨3⟩ false false = true ∧
    disolucionPlenoDerechoSASArt317Innum59 ⟨4⟩ false false = true ∧
    disolucionVoluntariaOAbreviadaSASValidaArt317Innum62 true true true = true ∧
    adjudicacionLiquidacionExentaTributosArt317Innum63 true = true ∧
    tituloPropiedadInmuebleLiquidacionSASValidoArt317Innum64 true true = true ∧
    reactivacionSASValidaArt317Innum65 false true true false false = true ∧
    cancelacionRegistralSASProcedeArt317Innum66 true false = true := by
  decide

example :
    cumplimientoEstadosFinancierosSASArt317Innum67 true ⟨0⟩ = false ∧
    cumplimientoEstadosFinancierosSASArt317Innum67 true ⟨1⟩ = true ∧
    cumplimientoEstadosFinancierosSASArt317Innum67 true ⟨3⟩ = true ∧
    cumplimientoEstadosFinancierosSASArt317Innum67 true ⟨4⟩ = true ∧
    cumplimientoEstadosFinancierosSASArt317Innum67 true ⟨5⟩ = false ∧
    aplicaProhibicionArt211EnSASArt317Innum68 false = false ∧
    exclusionAccionistaSASValidaArt317Innum69 false 1 1 false ⟨0⟩ = true ∧
    exclusionAccionistaSASValidaArt317Innum69 false 2 1 false ⟨0⟩ = false ∧
    exclusionAccionistaSASValidaArt317Innum69 false 2 2 true ⟨1⟩ = false ∧
    exclusionAccionistaSASValidaArt317Innum69 false 2 2 true ⟨2⟩ = true ∧
    exclusionAccionistaSASValidaArt317Innum69 false 2 2 true ⟨3⟩ = true ∧
    reservaLegalObligatoriaSASArt317Innum70 false = false ∧
    anticipoDividendosSASPermitidoArt317Innum71 true false = true ∧
    liquidacionAnticipoEnPlazoSASArt317Innum71 ⟨0⟩ = false ∧
    liquidacionAnticipoEnPlazoSASArt317Innum71 ⟨1⟩ = true ∧
    liquidacionAnticipoEnPlazoSASArt317Innum71 ⟨5⟩ = true ∧
    liquidacionAnticipoEnPlazoSASArt317Innum71 ⟨6⟩ = true ∧
    liquidacionAnticipoEnPlazoSASArt317Innum71 ⟨7⟩ = false ∧
    asistenciaFinancieraAccionesSASPermitidaArt317Innum72 false true = true ∧
    resolucionAlternativaConflictosSASValidaArt317Innum73 true false false = true ∧
    reformaClausulaEspecialSASValidaArt317Innum74 ⟨10000⟩ ⟨9999⟩ = false ∧
    reformaClausulaEspecialSASValidaArt317Innum74 ⟨10000⟩ ⟨10000⟩ = true ∧
    reformaClausulaEspecialSASValidaArt317Innum74 ⟨10000⟩ ⟨10001⟩ = true ∧
    responsabilidadSolidariaFraudeSASArt317Innum75 true = true ∧
    configuraAbusoDerechoVotoSASArt317Innum76 .abusoParidad true = true ∧
    librosElectronicosSASValidosArt317Innum77 true = true ∧
    divulgacionInfoReservadaSASPermitidaArt317Innum78 false = false ∧
    procedeIntervencionSASArt317Innum79 true = true ∧
    ordenPrelacionSupletoriaSASArt317Innum80 .estatutoSocial = 1 ∧
    ordenPrelacionSupletoriaSASArt317Innum80 .normasSociedadAnonima = 2 ∧
    ordenPrelacionSupletoriaSASArt317Innum80 .disposicionesGeneralesCompanias = 3 ∧
    ordenPrelacionSupletoriaSASArt317Innum80 .codigoComercio = 4 ∧
    ordenPrelacionSupletoriaSASArt317Innum80 .codigoCivil = 5 ∧
    sujetaAControlSuperintendenciaSASArt317Innum81 true = true ∧
    requiereResolucionPreviaActoSASArt317Innum82 .fusion = true ∧
    controlPosteriorSASEnPlazoArt317Innum82 ⟨6⟩ = true ∧
    controlPosteriorSASEnPlazoArt317Innum82 ⟨7⟩ = true ∧
    controlPosteriorSASEnPlazoArt317Innum82 ⟨8⟩ = false := by
  decide

example :
    requiereAuditoriaExternaArt318 true false true = true ∧
    funcionPrincipalAuditorExternoArt319 true = true ∧
    seleccionAuditorExternoValidaArt320 true true = true ∧
    contratacionYAvisoAuditorEnPlazoArt321 ⟨89⟩ ⟨30⟩ = false ∧
    contratacionYAvisoAuditorEnPlazoArt321 ⟨90⟩ ⟨30⟩ = true ∧
    contratacionYAvisoAuditorEnPlazoArt321 ⟨91⟩ ⟨30⟩ = true ∧
    contratacionYAvisoAuditorEnPlazoArt321 ⟨90⟩ ⟨29⟩ = true ∧
    contratacionYAvisoAuditorEnPlazoArt321 ⟨90⟩ ⟨31⟩ = false ∧
    accesoAuditorExternoPermitidoArt322 true = true ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨44⟩ ⟨20⟩ ⟨8⟩ = false ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨45⟩ ⟨20⟩ ⟨8⟩ = true ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨46⟩ ⟨20⟩ ⟨8⟩ = true ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨45⟩ ⟨19⟩ ⟨8⟩ = false ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨45⟩ ⟨21⟩ ⟨8⟩ = true ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨45⟩ ⟨20⟩ ⟨7⟩ = false ∧
    plazosAuditoriaExternaCumplidosArt323 ⟨45⟩ ⟨20⟩ ⟨9⟩ = true ∧
    llamadoAuditorAJuntaValidoArt324 false ⟨10000⟩ ⟨999⟩ = false ∧
    llamadoAuditorAJuntaValidoArt324 false ⟨10000⟩ ⟨1000⟩ = true ∧
    llamadoAuditorAJuntaValidoArt324 false ⟨10000⟩ ⟨1001⟩ = true ∧
    remisionCopiaAuditorEnPlazoArt324 ⟨7⟩ = true ∧
    remisionCopiaAuditorEnPlazoArt324 ⟨8⟩ = true ∧
    remisionCopiaAuditorEnPlazoArt324 ⟨9⟩ = false ∧
    sancionFaltaAuditoriaExternaArt325 false false true = true ∧
    auditorExternoElegiblePorRotacionYExclusividadArt326 ⟨0⟩ ⟨1⟩ ⟨5⟩ = false ∧
    auditorExternoElegiblePorRotacionYExclusividadArt326 ⟨1⟩ ⟨0⟩ ⟨5⟩ = false ∧
    auditorExternoElegiblePorRotacionYExclusividadArt326 ⟨1⟩ ⟨2⟩ ⟨4⟩ = true ∧
    auditorExternoElegiblePorRotacionYExclusividadArt326 ⟨2⟩ ⟨1⟩ ⟨5⟩ = true ∧
    auditorExternoElegiblePorRotacionYExclusividadArt326 ⟨1⟩ ⟨1⟩ ⟨6⟩ = false ∧
    arancelAuditorExternoValidoArt327 true = true := by
  decide

example :
    inhabilitadoAuditorExternoArt328 false false 0 0 ⟨5099⟩ true false ⟨5⟩ = false ∧
    inhabilitadoAuditorExternoArt328 false false 1 0 ⟨0⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 4 0 ⟨0⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 5 0 ⟨0⟩ true false ⟨5⟩ = false ∧
    inhabilitadoAuditorExternoArt328 false false 0 1 ⟨0⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 0 2 ⟨0⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 0 3 ⟨0⟩ true false ⟨5⟩ = false ∧
    inhabilitadoAuditorExternoArt328 false false 0 0 ⟨5100⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 0 0 ⟨5101⟩ true false ⟨5⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 0 0 ⟨0⟩ true false ⟨4⟩ = true ∧
    inhabilitadoAuditorExternoArt328 false false 0 0 ⟨0⟩ true false ⟨6⟩ = false ∧
    actuacionAuditorExternoPermitidaArt329 false false false false = true ∧
    denominacionBICValidaArt329Innum1 true = true ∧
    calificaComoSociedadBICArt329Innum2 true false = true ∧
    adopcionCalidadBICAprobadaArt329Innum3 300 199 = false ∧
    adopcionCalidadBICAprobadaArt329Innum3 300 200 = true ∧
    adopcionCalidadBICAprobadaArt329Innum3 300 201 = true ∧
    reformaEstatutariaBICValidaArt329Innum4 true true true = true ∧
    accedeIncentivosBICArt329Innum5 ⟨4⟩ = false ∧
    accedeIncentivosBICArt329Innum5 ⟨5⟩ = true ∧
    accedeIncentivosBICArt329Innum5 ⟨6⟩ = true ∧
    contribucionSocietariaBICCentavosArt329Innum5 ⟨5⟩ ⟨10000⟩ = ⟨5000⟩ ∧
    acreditacionImpactoBICValidaArt329Innum6 true true false = true ∧
    derechoSeparacionPorAdopcionBICArt329Innum7 true false = true ∧
    observanciaAreaImpactoObligatoriaArt329Innum8 .gobernanza true = true ∧
    esAspectoGobernanzaBICArt329Innum9 .tratoJustoYEquitativo = true ∧
    esAspectoCapitalLaboralBICArt329Innum10 .participacionTrabajadores = true ∧
    esAspectoComunidadBICArt329Innum11 .comprasLocalesMujeresOMinorias = true ∧
    esAspectoAmbientalBICArt329Innum12 .respetoDerechosNaturaleza = true ∧
    esAspectoClientesBICArt329Innum13 .misionComercialImpactoSocial = true := by
  decide

example :
    medidaAdicionalImpactoBICPermitidaArt329Innum14 true = true ∧
    informeAnualImpactoBICValidoArt329Innum15 true true = true ∧
    estandarInformeBICValidoArt329Innum16 true true true true = true ∧
    eleccionEstandarIndependienteBICArt329Innum17 true = true ∧
    informeImpactoBICDisponibleEnPlazoArt329Innum18 ⟨7⟩ true = false ∧
    informeImpactoBICDisponibleEnPlazoArt329Innum18 ⟨8⟩ true = true ∧
    informeImpactoBICDisponibleEnPlazoArt329Innum18 ⟨9⟩ true = true ∧
    publicacionInformeImpactoBICValidaArt329Innum19 ⟨14⟩ true true = true ∧
    publicacionInformeImpactoBICValidaArt329Innum19 ⟨15⟩ true true = true ∧
    publicacionInformeImpactoBICValidaArt329Innum19 ⟨16⟩ true true = false ∧
    deberFiduciarioAmpliadoBICCumpidoArt329Innum20 true = true ∧
    legitimadoExigirDeberFiduciarioBICArt329Innum21 true = true ∧
    exentoResponsabilidadPorMenorUtilidadBICArt329Innum21 true = true ∧
    perdidaVoluntariaCalidadBICValidaArt329Innum22 300 199 = false ∧
    perdidaVoluntariaCalidadBICValidaArt329Innum22 300 200 = true ∧
    perdidaVoluntariaCalidadBICValidaArt329Innum22 300 201 = true ∧
    adecuacionTrasEliminacionBICEnPlazoArt329Innum23 ⟨5⟩ true = true ∧
    adecuacionTrasEliminacionBICEnPlazoArt329Innum23 ⟨6⟩ true = true ∧
    adecuacionTrasEliminacionBICEnPlazoArt329Innum23 ⟨7⟩ true = false ∧
    superintendenciaPuedeEvaluarImpactoSustantivoBICArt329Innum24 true = false := by
  decide

example :
    conservaPersonalidadJuridicaEnTransformacionArt330 true = true ∧
    aprobacionTransformacionValidaArt331 false 10000 7499 = false ∧
    aprobacionTransformacionValidaArt331 false 10000 7500 = true ∧
    aprobacionTransformacionValidaArt331 false 10000 7501 = true ∧
    aprobacionTransformacionValidaArt331 true 300 199 = false ∧
    aprobacionTransformacionValidaArt331 true 300 200 = true ∧
    aprobacionTransformacionValidaArt331 true 300 201 = true ∧
    formalizacionTransformacionValidaArt332 true ⟨29⟩ false false = true ∧
    formalizacionTransformacionValidaArt332 true ⟨30⟩ false false = true ∧
    formalizacionTransformacionValidaArt332 true ⟨31⟩ false false = false ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨4⟩ ⟨3⟩ ⟨5⟩ = true ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨5⟩ ⟨3⟩ ⟨5⟩ = true ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨6⟩ ⟨3⟩ ⟨5⟩ = false ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨5⟩ ⟨2⟩ ⟨5⟩ = false ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨5⟩ ⟨4⟩ ⟨5⟩ = true ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨5⟩ ⟨3⟩ ⟨4⟩ = true ∧
    ejercicioSeparacionTransformacionValidoArt333 false ⟨5⟩ ⟨3⟩ ⟨6⟩ = false ∧
    impugnacionBalanceTransformacionEnPlazoArt333 ⟨29⟩ = true ∧
    impugnacionBalanceTransformacionEnPlazoArt333 ⟨30⟩ = true ∧
    impugnacionBalanceTransformacionEnPlazoArt333 ⟨31⟩ = false ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨4⟩ ⟨15⟩ ⟨5⟩ = true ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨5⟩ ⟨15⟩ ⟨5⟩ = true ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨6⟩ ⟨15⟩ ⟨5⟩ = false ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨5⟩ ⟨14⟩ ⟨5⟩ = true ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨5⟩ ⟨16⟩ ⟨5⟩ = false ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨5⟩ ⟨15⟩ ⟨4⟩ = true ∧
    tramiteOfertaYReadquisicionSeparacionEnPlazoArt333_1 ⟨5⟩ ⟨15⟩ ⟨6⟩ = false ∧
    renunciaDerechoSeparacionValidaArt333_1 true = true := by
  decide

example :
    plazosReembolsoSeparacionCumplidosArt334 ⟨1⟩ ⟨3⟩ false = true ∧
    plazosReembolsoSeparacionCumplidosArt334 ⟨2⟩ ⟨3⟩ false = true ∧
    plazosReembolsoSeparacionCumplidosArt334 ⟨3⟩ ⟨3⟩ false = false ∧
    plazosReembolsoSeparacionCumplidosArt334 ⟨2⟩ ⟨2⟩ false = true ∧
    plazosReembolsoSeparacionCumplidosArt334 ⟨2⟩ ⟨4⟩ false = false ∧
    instrumentacionYProteccionTransformacionValidaArt335 true false false = true ∧
    transformacionSurteEfectoArt336 true false true = true ∧
    sucedeEnDerechosYObligacionesArt337 .absorcionPorExistente = true ∧
    traspasoPatrimonialFusionValidoArt338 true true true true = true ∧
    valoracionActivosFusionPermitidaArt339 true = true ∧
    aprobacionEficaciaFusionValidaArt340 true true true = true ∧
    acuerdoYResponsabilidadFusionValidosArt341 true true = true ∧
    fusionRequiereAprobacionSuperintendenciaArt342 true = true ∧
    ejecucionFusionValidaArt343 true true true = true ∧
    fusionSimplificadaGrupoValidaArt344_1 true true false false = true ∧
    procedeFusionAbreviadaArt344_2 ⟨10000⟩ ⟨8999⟩ true = false ∧
    procedeFusionAbreviadaArt344_2 ⟨10000⟩ ⟨9000⟩ true = false ∧
    procedeFusionAbreviadaArt344_2 ⟨10000⟩ ⟨9001⟩ true = true ∧
    solicitudJuntaEnFusionAbreviadaValidaArt344_2 ⟨10000⟩ ⟨99⟩ ⟨15⟩ = false ∧
    solicitudJuntaEnFusionAbreviadaValidaArt344_2 ⟨10000⟩ ⟨100⟩ ⟨15⟩ = true ∧
    solicitudJuntaEnFusionAbreviadaValidaArt344_2 ⟨10000⟩ ⟨101⟩ ⟨15⟩ = true ∧
    solicitudJuntaEnFusionAbreviadaValidaArt344_2 ⟨10000⟩ ⟨100⟩ ⟨14⟩ = true ∧
    solicitudJuntaEnFusionAbreviadaValidaArt344_2 ⟨10000⟩ ⟨100⟩ ⟨16⟩ = false ∧
    reclamoValorRazonableFusionEnPlazoArt344_3 ⟨2⟩ = true ∧
    reclamoValorRazonableFusionEnPlazoArt344_3 ⟨3⟩ = true ∧
    reclamoValorRazonableFusionEnPlazoArt344_3 ⟨4⟩ = false ∧
    fusionConAdquisicionOAumentoValidaArt344_3 true false = true ∧
    fusionInversaProcedeArt344_4 ⟨9999⟩ ⟨4⟩ = true ∧
    fusionInversaProcedeArt344_4 ⟨9999⟩ ⟨5⟩ = true ∧
    fusionInversaProcedeArt344_4 ⟨9999⟩ ⟨6⟩ = false ∧
    fusionInversaProcedeArt344_4 ⟨10000⟩ ⟨5⟩ = false ∧
    fusionInversaProcedeArt344_4 ⟨10001⟩ ⟨5⟩ = false := by
  decide

example :
    tratamientoInversionesReciprocasFusionValidoArt344_5 true true = true ∧
    escisionAutorizadaPorJuntaArt345 true = true ∧
    participacionSociosEnEscisionValidaArt345_1 .escisionTotal true false = true ∧
    esEscisionTotalValidaArt345_2 true 1 = false ∧
    esEscisionTotalValidaArt345_2 true 2 = true ∧
    esEscisionTotalValidaArt345_2 true 3 = true ∧
    esEscisionParcialValidaArt345_3 true true true = true ∧
    esSegregacionValidaArt345_4 true true = true ∧
    aprobacionBasesEscisionValidaArt345_5 true false false = true ∧
    responsabilidadSolidariaPasivoNoAtribuidoEscisionArt345_6 true true = true ∧
    asignacionNoUniformeEscisionValidaArt345_7 false true = true ∧
    efectosEscisionOperanArt345_8 true true = true ∧
    especieResultanteEscisionValidaArt346 true true = true ∧
    capitalSuficienteParaEscisionArt347 false true = true ∧
    acuerdoEscisionCompletoArt348 true true true true = true ∧
    cancelacionEscindidaEnResolucionArt349 true true = true ∧
    escisionEnLiquidacionPermitidaArt350 true = true ∧
    topeResponsabilidadSolidariaBeneficiariaCentavosArt351 true ⟨5000⟩ ⟨5000⟩ = true ∧
    traspasoFusionOEscisionExentoImpuestosArt352 true = true ∧
    escisionMultipleValidaArt352Innum1 1 true true = false ∧
    escisionMultipleValidaArt352Innum1 2 true true = true ∧
    escisionMultipleValidaArt352Innum1 3 true true = true := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque05
