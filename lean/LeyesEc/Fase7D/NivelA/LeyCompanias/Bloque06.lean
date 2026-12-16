import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque06

Formalización granular integral de las 105 unidades del Bloque06 de la
**Ley de Compañías** (`ley-de-companias`, `art-352-innum-2` a `art-415`):
- Transformación de sucursales extranjeras, operaciones combinadas y fusiones transfronterizas (`art-352-innum-2`–`art-352-innum-9`)
- Intervención societaria: designación, causales, inspección previa, multa 12 SBU, retardo > 5 días y reserva (`art-353`–`art-358`)
- Disolución de pleno derecho (15 socios / 6 meses), voluntaria y de oficio (2 años Art. 20), términos 30d/60d (`art-359`–`art-382`)
- Régimen tributario y contribuciones en disolución, RUC en 5 días, liquidador, remoción ≥ 25 % y prohibiciones (`art-382-a`–`art-402`)
- Cancelación, reclamos 3 años, cuotas 90 días, carencia de patrimonio, plazo 9 meses y reactivación (`art-403`–`art-414-3`)
- Trámite abreviado (7 años archivo, 3 ejemplares), cesión global, cancelación expedita y liquidación simplificada (`art-414-4`–`art-414-29`)
- Domiciliación habitual de compañías extranjeras (`art-415`).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque06

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-companias"
def codigoPadre : String := "LeyCompanias"
def bloqueId : String := "Bloque06"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-352-innum-2", "art-352-innum-3", "art-352-innum-4", "art-352-innum-5"
  , "art-352-innum-6", "art-352-innum-7", "art-352-innum-8", "art-352-innum-9"
  , "art-353", "art-354", "art-355", "art-356", "art-357", "art-358", "art-359"
  , "art-360", "art-361", "art-362", "art-363", "art-364", "art-365", "art-366"
  , "art-367", "art-368", "art-369", "art-370", "art-371", "art-372", "art-373"
  , "art-374", "art-375", "art-376", "art-377", "art-378", "art-380", "art-381"
  , "art-382", "art-382-a", "art-382-b", "art-382-c", "art-382-d", "art-382-e"
  , "art-383", "art-384", "art-385", "art-386", "art-387", "art-388", "art-389"
  , "art-390", "art-391", "art-392", "art-393", "art-394", "art-395", "art-395-innum-1"
  , "art-396", "art-397", "art-398", "art-399", "art-400", "art-401", "art-402"
  , "art-403", "art-404", "art-405", "art-406", "art-407", "art-408", "art-409"
  , "art-410", "art-411", "art-412", "art-413", "art-414", "art-414-1", "art-414-2"
  , "art-414-3", "art-414-4", "art-414-5", "art-414-6", "art-414-7", "art-414-8"
  , "art-414-9", "art-414-10", "art-414-11", "art-414-12", "art-414-13", "art-414-14"
  , "art-414-15", "art-414-16", "art-414-17", "art-414-18", "art-414-19", "art-414-20"
  , "art-414-21", "art-414-22", "art-414-23", "art-414-24", "art-414-25", "art-414-26"
  , "art-414-27", "art-414-28", "art-414-29", "art-415"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EspecieFusionTransfronterizaArt352_5 where
  | anonima
  | comanditaPorAcciones
  | responsabilidadLimitada
  | otraEspecie
  deriving DecidableEq, Repr, BEq

inductive CausalIntervencionArt354 where
  | solicitudSocioConPerjuicio
  | irregularidadContableGrave
  | renuenciaInfoFinanciera
  | captacionPublicaSinGarantias
  | abusoPersonalidadArts325O432
  | actividadFinancieraPrivativa
  deriving DecidableEq, Repr, BEq

inductive ModoDisolucionArt359 where
  | dePlenoDerecho
  | voluntadSociosOAccionistas
  | decisionSuperintendencia
  | sentenciaEjecutoriada
  deriving DecidableEq, Repr, BEq

inductive CausalPlenoDerechoArt360 where
  | vencimientoPlazoSinProrroga
  | autoQuiebraEjecutoriado
  | faltaAumentoCapitalMinimo
  | excesoSociosCiaLtda
  | aprobacionPlanLiquidacionSimplificada
  deriving DecidableEq, Repr, BEq

inductive CausalDisolucionOficioArt377 where
  | imposibilidadObjetoSocial
  | contravencionNormativaOEstatuto
  | negativaPagoInterventorOFacilidades
  | obstaculizacionControlSCVS
  | intervencionNoSuperadaConInforme
  | incumplimientoArt20PorDosAnios
  deriving DecidableEq, Repr, BEq

inductive ActoAdminPreLiquidadorArt382 where
  | operacionPendiente
  | cobroCredito
  | extincionObligacionAnterior
  | representacionParaLiquidacion
  | nuevaOperacionObjetoSocial
  deriving DecidableEq, Repr, BEq

inductive CausalFinLiquidadorArt390 where
  | conclusionLiquidacion
  | renuncia
  | remocion
  | muerte
  | incapacidadSobreviniente
  deriving DecidableEq, Repr, BEq

inductive ModoVentaInmuebleArt395 where
  | remate
  | ventaDirecta
  deriving DecidableEq, Repr, BEq

inductive AutoridadRepartoSobrevenidoArt412 where
  | notarioPorAcuerdoUnanime
  | juezCivilProcedimientoSumarisimo
  deriving DecidableEq, Repr, BEq

inductive RegistroReactivacionArt414_3 where
  | registroMercantil
  | registroSociedadesSCVS
  deriving DecidableEq, Repr, BEq

inductive CausalRevocatoriaPermisoArt414_11 where
  | extincionOInactividadMatriz
  | faltaRepresentanteAcreditado
  | conclusionOImposibilidadActividades
  | resolucionMatrizYSolicitudRep
  | violacionLeyONormativa
  | obstaculizacionControlSCVS
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes y reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 352 innum. 2: transformación de sucursal extranjera con capital igual al asignado,
    acciones emitidas a la matriz y responsabilidad solidaria previa de la extranjera. -/
def transformacionSucursalValidaArt352_2
    (capitalAsignado capitalResultante : CentavosUSD)
    (cumpleRequisitosLegales emitidaAMatrizSinEnajenacion solidaridadPreviaMatriz : Bool) : Bool :=
  cumpleRequisitosLegales &&
  capitalResultante.valor > 0 &&
  decide (capitalResultante.valor == capitalAsignado.valor) &&
  emitidaAMatrizSinEnajenacion &&
  solidaridadPreviaMatriz

/-- Art. 352 innum. 4: operaciones societarias combinadas en un mismo acto. -/
def operacionCombinadaPermitidaArt352_4 (involucraTransfFusionOEscision : Bool) : Bool :=
  involucraTransfFusionOEscision

/-- Art. 352 innum. 5: fusiones transfronterizas habilitadas únicamente para S.A.,
    comandita por acciones y Cía. Ltda., con cancelación en origen. -/
def fusionTransfronterizaValidaArt352_5
    (especie : EspecieFusionTransfronterizaArt352_5)
    (absorbidasCanceladasEnOrigen operaEnCompaniaEcuatoriana : Bool) : Bool :=
  let especiePermitida :=
    match especie with
    | .anonima => true
    | .comanditaPorAcciones => true
    | .responsabilidadLimitada => true
    | .otraEspecie => false
  especiePermitida && absorbidasCanceladasEnOrigen && operaEnCompaniaEcuatoriana

/-- Art. 352 innum. 8: formalización de operaciones combinadas mediante escritura pública. -/
def formalizacionOperacionCombinadaValidaArt352_8
    (otorgadaEscrituraPublica cumpleNormasAplicables : Bool) : Bool :=
  otorgadaEscrituraPublica && cumpleNormasAplicables

/-- Art. 352 innum. 9: balance cortado al día anterior (`1` día previo) a la junta o escritura
    de transformación de sucursal, remitido a la SCVS sin ser habilitante de escritura. -/
def diasCorteBalancePrevioArt352_9 : Dias := ⟨1⟩

def balanceOperacionSocietariaValidoArt352_9
    (diasPreviosCorte : Dias) (remitidoSCVSConSolicitud : Bool) : Bool :=
  decide (diasPreviosCorte.valor == diasCorteBalancePrevioArt352_9.valor) &&
  remitidoSCVSConSolicitud

/-- Art. 353: remuneración y validez de actos en intervención (requiere firma del interventor
    cuando el oficio lo exige; interventor de planta SCVS no cobra remuneración adicional). -/
def actoYRetribucionIntervencionValidosArt353
    (esPersonalSCVS : Bool) (retribucionAdicionalCentavos : CentavosUSD)
    (requiereFirmaInterventor tieneFirmaYVistoBueno : Bool) : Bool :=
  let retribucionOk :=
    if esPersonalSCVS then retribucionAdicionalCentavos.valor == 0
    else true
  let actoOk := !requiereFirmaInterventor || tieneFirmaYVistoBueno
  retribucionOk && actoOk

/-- Art. 354: declaratoria de intervención por la SCVS en cualquiera de las 6 causales legales. -/
def procedeDeclaratoriaIntervencionArt354
    (sujetaControlSCVS : Bool) (causal : CausalIntervencionArt354)
    (compruebaCalidadYViolacionPrecisa existeIndicioORiesgoGrave : Bool) : Bool :=
  if !sujetaControlSCVS then false
  else
    match causal with
    | .solicitudSocioConPerjuicio => compruebaCalidadYViolacionPrecisa && existeIndicioORiesgoGrave
    | _ => existeIndicioORiesgoGrave

/-- Art. 355: inspección previa reservada y entrega de copia certificada de conclusiones al notificar. -/
def procedimientoNombramientoInterventorValidoArt355
    (inspeccionPreviaRealizada copiaCertificadaAlNotificar : Bool) : Bool :=
  inspeccionPreviaRealizada && copiaCertificadaAlNotificar

/-- Art. 356: multa de hasta `12` SBU (originalmente SMVG convertidos por DG 11) por denuncia
    de intervención manifiestamente infundada, con responsabilidad solidaria. -/
def maxMultaDenunciaInfundadaSBUArt356 : SBU := ⟨12⟩

def multaDenunciaInfundadaValidaArt356
    (denunciaManifiestamenteInfundada : Bool) (multaSBU : SBU)
    (responsabilidadSolidariaPeticionarios : Bool) : Bool :=
  denunciaManifiestamenteInfundada &&
  decide (multaSBU.cantidad ≥ 1 && multaSBU.cantidad ≤ maxMultaDenunciaInfundadaSBUArt356.cantidad) &&
  responsabilidadSolidariaPeticionarios

/-- Art. 357: entrega de libros bajo multa de hasta `12` SBU si hay negativa injustificada o
    retardo mayor a `5` días desde notificación escrita. -/
def maxRetardoEntregaLibrosDiasArt357 : Dias := ⟨5⟩
def maxMultaRetardoLibrosSBUArt357 : SBU := ⟨12⟩

def sancionRetardoEntregaLibrosValidaArt357
    (notificadoPorEscrito negativaInjustificada : Bool) (diasRetardo : Dias) (multaSBU : SBU) : Bool :=
  notificadoPorEscrito &&
  (negativaInjustificada || decide (diasRetardo.valor > maxRetardoEntregaLibrosDiasArt357.valor)) &&
  decide (multaSBU.cantidad ≥ 1 && multaSBU.cantidad ≤ maxMultaRetardoLibrosSBUArt357.cantidad)

/-- Art. 358: reserva del proceso de intervención y exigencia de firma del interventor en
    transacciones bancarias y transferencia o gravamen de bienes. -/
def operacionEnIntervencionPermitidaArt358
    (comunicadaReservadamente tieneFirmaInterventor : Bool) : Bool :=
  comunicadaReservadamente && tieneFirmaInterventor

/-- Art. 359: reconocimiento de los cuatro modos legales de disolución societaria. -/
def esModoDisolucionLegalArt359 (m : ModoDisolucionArt359) : Bool :=
  match m with
  | .dePlenoDerecho => true
  | .voluntadSociosOAccionistas => true
  | .decisionSuperintendencia => true
  | .sentenciaEjecutoriada => true

/-- Art. 360: causales de disolución de pleno derecho, incluyendo exceso de `15` socios en
    Cía. Ltda. sin transformación ni reducción en `6` meses. -/
def maxSociosCiaLtdaArt360 : Nat := 15
def plazoRegularizacionSociosMesesArt360 : Meses := ⟨6⟩

def aplicaDisolucionPlenoDerechoArt360
    (causal : CausalPlenoDerechoArt360) (esPlazoIndefinido prorrogaInscritaAntes : Bool)
    (numSociosCiaLtda : Nat) (mesesTranscurridos : Meses) (regularizadaEnPlazo : Bool) : Bool :=
  match causal with
  | .vencimientoPlazoSinProrroga => !esPlazoIndefinido && !prorrogaInscritaAntes
  | .excesoSociosCiaLtda =>
      decide (numSociosCiaLtda > maxSociosCiaLtdaArt360) &&
      decide (mesesTranscurridos.valor ≥ plazoRegularizacionSociosMesesArt360.valor) &&
      !regularizadaEnPlazo
  | _ => true

/-- Art. 361: disolución de pleno derecho no requiere declaratoria, publicación ni inscripción. -/
def requiereDeclaratoriaDisolucionArt361 (esPlenoDerecho : Bool) : Bool :=
  !esPlenoDerecho

/-- Art. 362: resolución de liquidación tras disolución de pleno derecho y término de `60` días
    para presentación de acreedores. -/
def terminoAcreedoresPlenoDerechoDiasArt362 : Dias := ⟨60⟩

def resolucionLiquidacionPlenoDerechoValidaArt362
    (terminoAcreedores : Dias) (notificadaYPublicada agregaEnLiquidacionRUC : Bool) : Bool :=
  decide (terminoAcreedores.valor == terminoAcreedoresPlenoDerechoDiasArt362.valor) &&
  notificadaYPublicada &&
  agregaEnLiquidacionRUC

/-- Art. 363: prohibición de nuevas operaciones tras resolución de liquidación. -/
def operacionPostLiquidacionPermitidaArt363 (necesariaParaLiquidacion : Bool) : Bool :=
  necesariaParaLiquidacion

/-- Art. 364: remoción del representante legal y designación de liquidador en pleno derecho. -/
def designacionLiquidadorPlenoDerechoValidaArt364
    (resolucionSCVS aceptacionEInscripcionRM : Bool) : Bool :=
  resolucionSCVS && aceptacionEInscripcionRM

/-- Art. 365: elaboración del balance inicial de liquidación en máximo `30` días desde inscripción. -/
def plazoBalanceInicialLiquidacionDiasArt365 : Dias := ⟨30⟩

def balanceInicialEnPlazoArt365 (diasDesdeInscripcion : Dias) (remitidoSCVS : Bool) : Bool :=
  decide (diasDesdeInscripcion.valor ≤ plazoBalanceInicialLiquidacionDiasArt365.valor) &&
  remitidoSCVS

/-- Art. 366: calificación de acreencias en máximo `60` días tras vencimiento de convocatoria. -/
def plazoCalificacionAcreenciasDiasArt366 : Dias := ⟨60⟩

def calificacionAcreenciasEnPlazoArt366
    (diasDesdeFinConvocatoria : Dias) (constaEnNuevoBalance : Bool) : Bool :=
  decide (diasDesdeFinConvocatoria.valor ≤ plazoCalificacionAcreenciasDiasArt366.valor) &&
  constaEnNuevoBalance

/-- Art. 367: consideración de acreencias (en término, en contabilidad o tardías justificadas al final)
    y prelación del Código Civil. -/
def acreenciaAdmitidaEnLiquidacionArt367
    (probadaEnTermino reconocidaEnContabilidad tardiaJustificadaAlFinal respetaPrelacionCivil : Bool) : Bool :=
  respetaPrelacionCivil && (probadaEnTermino || reconocidaEnContabilidad || tardiaJustificadaAlFinal)

/-- Art. 368: balance final de liquidación en máximo `60` días tras extinguir pasivo y distribución. -/
def plazoBalanceFinalLiquidacionDiasArt368 : Dias := ⟨60⟩

def balanceFinalYDistribucionValidaArt368
    (pasivoExtinguido : Bool) (diasDesdeExtincionPasivo : Dias)
    (revisadoSCVSYAprobadoJunta protocolizado : Bool) : Bool :=
  pasivoExtinguido &&
  decide (diasDesdeExtincionPasivo.valor ≤ plazoBalanceFinalLiquidacionDiasArt368.valor) &&
  revisadoSCVSYAprobadoJunta &&
  protocolizado

/-- Art. 369: prohibición a la SCVS de solicitar documentos no estrictamente necesarios. -/
def solicitudDocumentoAdicionalPermitidaArt369 (estrictamenteNecesario : Bool) : Bool :=
  estrictamenteNecesario

/-- Art. 370: acuerdo de disolución voluntaria y anticipada por junta general. -/
def acuerdoDisolucionVoluntariaValidoArt370 (aprobadoJuntaGeneral cumpleLeyYEstatuto : Bool) : Bool :=
  aprobadoJuntaGeneral && cumpleLeyYEstatuto

/-- Art. 371: cumplimiento de solemnidades del Art. 33 para disolución voluntaria. -/
def solemnidadesDisolucionVoluntariaCumplidasArt371 (cumpleArt33 : Bool) : Bool :=
  cumpleArt33

/-- Art. 372: inscripción directa de disolución voluntaria sin resolución ni publicación previa,
    y suspensión del proceso si se abre control posterior. -/
def inscripcionYSuspensionDisolucionVoluntariaArt372
    (escrituraInscritaDirectamente sinResolucionNiPublicacionPrevia
     realizaNuevasOperaciones procesoControlPosteriorAbierto : Bool) : Bool :=
  escrituraInscritaDirectamente &&
  sinResolucionNiPublicacionPrevia &&
  !realizaNuevasOperaciones &&
  !procesoControlPosteriorAbierto

/-- Art. 373: inicio de liquidación tras inscripción por representante legal salvo designación de tercero. -/
def liquidadorVoluntarioHabilitadoArt373
    (escrituraInscrita esRepresentanteLegal designadoTerceroPorSocios : Bool) : Bool :=
  escrituraInscrita && (esRepresentanteLegal || designadoTerceroPorSocios)

/-- Art. 374: convocatoria web SCVS a acreedores por término de `60` días en disolución voluntaria. -/
def terminoAcreedoresVoluntariaDiasArt374 : Dias := ⟨60⟩

def convocatoriaAcreedoresVoluntariaValidaArt374
    (publicadaPortalWebSCVS : Bool) (terminoConferidoDias : Dias) (escrituraInscrita : Bool) : Bool :=
  publicadaPortalWebSCVS && escrituraInscrita &&
  decide (terminoConferidoDias.valor == terminoAcreedoresVoluntariaDiasArt374.valor)

/-- Art. 375: remoción del liquidador incumplidor y prohibición de volver a serlo en la misma compañía. -/
def puedeSerLiquidadorNuevamenteArt375 (fueRemovidoPorIncumplimiento : Bool) : Bool :=
  !fueRemovidoPorIncumplimiento

/-- Art. 377: causales de disolución de oficio por SCVS, incluyendo incumplimiento del Art. 20
    por `2` años seguidos. -/
def aniosIncumplimientoArt20DisolucionArt377 : Anios := ⟨2⟩

def procedeDisolucionOficioArt377
    (causal : CausalDisolucionOficioArt377) (aniosIncumplimientoArt20 : Anios)
    (informeAreaControl : Bool) : Bool :=
  match causal with
  | .intervencionNoSuperadaConInforme => informeAreaControl
  | .incumplimientoArt20PorDosAnios =>
      decide (aniosIncumplimientoArt20.valor ≥ aniosIncumplimientoArt20DisolucionArt377.valor)
  | _ => true

/-- Art. 378: imposibilidad de cumplir objeto social por retiro definitivo de permiso estatal sin recurso suspensivo. -/
def imposibilidadObjetoSocialArt378
    (permisoRetiradoDefinitivamente recursoConEfectoSuspensivo otraCausalGeneralSCVS : Bool) : Bool :=
  otraCausalGeneralSCVS || (permisoRetiradoDefinitivamente && !recursoConEfectoSuspensivo)

/-- Art. 380: resolución de disolución de oficio y término de `60` días para acreedores. -/
def terminoAcreedoresOficioDiasArt380 : Dias := ⟨60⟩

def resolucionDisolucionOficioValidaArt380
    (causalArt377Verificada : Bool) (terminoAcreedores : Dias)
    (notificadaYPublicada inscritaRM : Bool) : Bool :=
  causalArt377Verificada &&
  decide (terminoAcreedores.valor == terminoAcreedoresOficioDiasArt380.valor) &&
  notificadaYPublicada &&
  inscritaRM

/-- Art. 381: deber del registrador de verificar el estado societario en portal SCVS antes de inscribir. -/
def inscripcionActoPorRegistradorValidaArt381 (verificoPortalWebSCVS : Bool) : Bool :=
  verificoPortalWebSCVS

/-- Art. 382: facultades limitadas de administradores hasta inscripción de liquidador y frase "en liquidación". -/
def actoPermitidoPreLiquidadorArt382
    (acto : ActoAdminPreLiquidadorArt382) (agregadaFraseEnLiquidacion : Bool) : Bool :=
  let actoOk :=
    match acto with
    | .nuevaOperacionObjetoSocial => false
    | _ => true
  actoOk && agregadaFraseEnLiquidacion

/-- Art. 382-a: impedimento absoluto de nuevas operaciones del objeto social para compañías disueltas. -/
def companiaDisueltaPuedeRealizarNuevaOperacionArt382_a (disueltaPorCualquierCausal : Bool) : Bool :=
  !disueltaPorCualquierCausal

/-- Art. 382-c: extinción tributaria según Código Tributario y deber de declaraciones formales. -/
def cumpleDeberesTributariosLiquidacionArt382_c
    (extincionPorModoCodigoTributario cumpleDeclaracionesFormales : Bool) : Bool :=
  extincionPorModoCodigoTributario && cumpleDeclaracionesFormales

/-- Art. 382-d: sujeción impositiva de utilidades o ingresos generados en la liquidación. -/
def ingresoLiquidacionGravadoArt382_d (percibeUtilidadOIngresoRealizacion : Bool) : Bool :=
  percibeUtilidadOIngresoRealizacion

/-- Art. 382-e: exención de contribuciones SCVS desde resolución de disolución salvo reactivación. -/
def generaContribucionSCVSArt382_e
    (enEstadoDisolucion antesDeResolucion reactivada : Bool) : Bool :=
  !enEstadoDisolucion || antesDeResolucion || reactivada

/-- Art. 383: actualización de RUC con frase "en liquidación" en término de `5` días desde inscripción. -/
def plazoActualizacionRUCLiquidadorDiasArt383 : Dias := ⟨5⟩

def actualizacionRUCEnTerminoArt383 (diasDesdeInscripcion : Dias) (agregaFraseEnLiquidacion : Bool) : Bool :=
  decide (diasDesdeInscripcion.valor ≤ plazoActualizacionRUCLiquidadorDiasArt383.valor) &&
  agregaFraseEnLiquidacion

/-- Art. 384: bloqueo de canales electrónicos y exigencia de firma del liquidador en entidades financieras. -/
def operacionFinancieraEnLiquidacionValidaArt384
    (entidadNotificada tieneFirmaLiquidador canalesBloqueadosHastaRegistro : Bool) : Bool :=
  !entidadNotificada || (tieneFirmaLiquidador && canalesBloqueadosHastaRegistro)

/-- Art. 385: honorarios del liquidador externo fijados por SCVS; servidor SCVS sin honorarios adicionales. -/
def honorariosLiquidadorValidosArt385
    (esServidorSCVS : Bool) (honorariosAdicionalesCentavos : CentavosUSD) (fijadosPorSCVS : Bool) : Bool :=
  if esServidorSCVS then honorariosAdicionalesCentavos.valor == 0
  else fijadosPorSCVS

/-- Art. 386: exclusión de solidaridad laboral/IESS/SRI para liquidador designado por SCVS, salvo
    inobservancia de prelación civil u omisión de pago habiendo recursos. -/
def liquidadorRespondePorDeudasPublicasOLaboralesArt386
    (designadoPorSCVS esRepLegalACargo incumplioPrelacionCivil omitioPagoConRecursos : Bool) : Bool :=
  if esRepLegalACargo then true
  else if designadoPorSCVS then incumplioPrelacionCivil || omitioPagoConRecursos
  else false

/-- Art. 387: requisitos de capacidad e independencia para ser liquidador. -/
def liquidadorHabilArt387
    (tieneCapacidadCivil esAcreedor esDeudor esRepresentanteAcreedorODeudor : Bool) : Bool :=
  tieneCapacidadCivil && !esAcreedor && !esDeudor && !esRepresentanteAcreedorODeudor

/-- Art. 388: responsabilidad personal y solidaria y sustitución del liquidador por fraude, negligencia o dolo. -/
def liquidadorResponsableYSustituibleArt388
    (fraudeONegligencia doloOOmission disposicionArbitrariaBienes : Bool) : Bool :=
  fraudeONegligencia || doloOOmission || disposicionArbitrariaBienes

/-- Art. 389: prohibición al liquidador de repartir patrimonio sin satisfacer o depositar créditos. -/
def repartoPatrimonioASociosPermitidoArt389 (acreedoresSatisfechosODepositados : Bool) : Bool :=
  acreedoresSatisfechosODepositados

/-- Art. 390: causales taxativas de terminación de funciones del liquidador. -/
def terminaFuncionLiquidadorArt390 (c : CausalFinLiquidadorArt390) : Bool :=
  match c with
  | .conclusionLiquidacion => true
  | .renuncia => true
  | .remocion => true
  | .muerte => true
  | .incapacidadSobreviniente => true

/-- Art. 391: remoción del liquidador de oficio o a petición de socios con ≥ `25 %` (`2500` bps) del capital pagado. -/
def porcentajeMinimoRemocionLiquidadorBpsArt391 : PuntosBase := ⟨2500⟩

def solicitudRemocionLiquidadorValidaArt391
    (deOficioSCVS : Bool) (capitalPagadoTotal capitalSolicitantes : CentavosUSD)
    (hechosAmeritanRemocion : Bool) : Bool :=
  hechosAmeritanRemocion &&
  (deOficioSCVS ||
    (capitalPagadoTotal.valor > 0 &&
     decide (capitalSolicitantes.valor * 10000 ≥ capitalPagadoTotal.valor * porcentajeMinimoRemocionLiquidadorBpsArt391.valor)))

/-- Art. 392: multa por negativa injustificada o retardo > `5` días en entrega de inventario al liquidador. -/
def maxRetardoEntregaInventarioDiasArt392 : Dias := ⟨5⟩

def procedeMultaRetardoInventarioArt392
    (notificadoPorEscrito sinCausaJustificada negativaExpresa : Bool) (diasRetardo : Dias) : Bool :=
  notificadoPorEscrito && sinCausaJustificada &&
  (negativaExpresa || decide (diasRetardo.valor > maxRetardoEntregaInventarioDiasArt392.valor))

/-- Art. 393: balance inicial por liquidador en máximo `30` días desde inscripción de su nombramiento. -/
def plazoBalanceInicialLiquidadorDiasArt393 : Dias := ⟨30⟩

def balanceInicialLiquidadorEnTerminoArt393 (diasDesdeInscripcion : Dias) (puestoEnConocimientoSCVS : Bool) : Bool :=
  decide (diasDesdeInscripcion.valor ≤ plazoBalanceInicialLiquidadorDiasArt393.valor) &&
  puestoEnConocimientoSCVS

/-- Art. 394: nuevo balance de acreencias por liquidador en máximo `60` días tras término de convocatoria. -/
def plazoBalanceAcreenciasLiquidadorDiasArt394 : Dias := ⟨60⟩

def balanceAcreenciasLiquidadorEnTerminoArt394
    (diasTrasVencimientoConvocatoria : Dias) (disponibleParaSocios : Bool) : Bool :=
  decide (diasTrasVencimientoConvocatoria.valor ≤ plazoBalanceAcreenciasLiquidadorDiasArt394.valor) &&
  disponibleParaSocios

/-- Art. 395: venta de inmuebles en remate o venta directa (si estatuto o junta exoneran), pago en
    especie aprobado por junta y depósito de remanente si junta no aprueba balance final. -/
def ventaInmuebleLiquidacionValidaArt395
    (modo : ModoVentaInmuebleArt395) (facultadEstatutaria exoneracionJuntaGeneral : Bool) : Bool :=
  match modo with
  | .remate => true
  | .ventaDirecta => facultadEstatutaria || exoneracionJuntaGeneral

/-- Art. 396: exención de tasas e impuestos salvo disolución voluntaria anticipada, y multa de `1` a `12` SBU
    a notario o registrador por retardo. -/
def minMultaRetardoRegistroSBUArt396 : SBU := ⟨1⟩
def maxMultaRetardoRegistroSBUArt396 : SBU := ⟨12⟩

def exentaInscripcionLiquidacionArt396 (esDisolucionVoluntariaAnticipada : Bool) : Bool :=
  !esDisolucionVoluntariaAnticipada

def multaRetardoNotarioRegistradorValidaArt396 (multaSBU : SBU) : Bool :=
  decide (multaSBU.cantidad ≥ minMultaRetardoRegistroSBUArt396.cantidad &&
          multaSBU.cantidad ≤ maxMultaRetardoRegistroSBUArt396.cantidad)

/-- Art. 397: vencimiento anticipado de créditos tras disolución y revocatoria de permiso extranjero. -/
def creditosPlazoVencidoArt397 (disueltaORevocadoPermiso : Bool) : Bool :=
  disueltaORevocadoPermiso

/-- Art. 398: litigio sobre propiedad de acciones no suspende liquidación; requiere depósito a orden del juez. -/
def manejoLitigioAccionesEnLiquidacionValidoArt398
    (liquidacionSuspendida depositadoAOrdenJuez : Bool) : Bool :=
  !liquidacionSuspendida && depositadoAOrdenJuez

/-- Art. 399: actuación diligente de representantes legales, tutores o curadores por NNA o interdictos. -/
def representacionIncapacesLiquidacionValidaArt399
    (hayInteresNNAOInterdicto actuaRepresentanteLegalOTutor : Bool) : Bool :=
  !hayInteresNNAOInterdicto || actuaRepresentanteLegalOTutor

/-- Art. 400: convocatoria y presidencia de juntas durante liquidación por liquidador o representante legal. -/
def juntaEnLiquidacionValidaArt400
    (convocadaYPresididaPorLiquidadorORepLegal informaMarchaLiquidacion : Bool) : Bool :=
  convocadaYPresididaPorLiquidadorORepLegal && informaMarchaLiquidacion

/-- Art. 401: prohibición al liquidador/rep. legal, cónyuge y parientes hasta `4`to consanguinidad o
    `2`do afinidad de adquirir bienes sociales sin aceptación de junta general. -/
def maxGradoConsanguinidadArt401 : Nat := 4
def maxGradoAfinidadArt401 : Nat := 2

def adquisicionBienesLiquidacionPermitidaArt401
    (esLiquidadorORepLegal esConyuge : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) (aceptadoPorJuntaGeneral : Bool) : Bool :=
  let parentescoProhibido :=
    esConyuge ||
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxGradoConsanguinidadArt401) ||
    (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxGradoAfinidadArt401)
  !(esLiquidadorORepLegal || parentescoProhibido) || aceptadoPorJuntaGeneral

/-- Art. 402: prohibición de exigir entrega del haber social antes de extinguir todas las deudas. -/
def puedeExigirEntregaHaberSocialArt402 (todasDeudasExtinguidas : Bool) : Bool :=
  todasDeudasExtinguidas

/-- Art. 403: reclamo de nuevos acreedores contra socios adjudicatarios dentro de `3` años desde
    aprobación del balance final, hasta el monto recibido (sin solidaridad salvo fraude). -/
def plazoReclamoNuevosAcreedoresAniosArt403 : Anios := ⟨3⟩

def reclamoNuevoAcreedorASocioValidoArt403
    (aniosDesdeAprobacionBalanceFinal : Anios) (montoReclamado montoRecibido : CentavosUSD) : Bool :=
  decide (aniosDesdeAprobacionBalanceFinal.valor ≤ plazoReclamoNuevosAcreedoresAniosArt403.valor) &&
  decide (montoReclamado.valor ≤ montoRecibido.valor)

/-- Art. 404: depósito ante juez de lo Civil de cuotas no reclamadas tras `90` días de aprobado balance final. -/
def plazoReclamoCuotasDiasArt404 : Dias := ⟨90⟩

def debeDepositarCuotaAJuezArt404 (diasDesdeAprobacionBalanceFinal : Dias) (cuotaReclamada : Bool) : Bool :=
  !cuotaReclamada && decide (diasDesdeAprobacionBalanceFinal.valor > plazoReclamoCuotasDiasArt404.valor)

/-- Art. 405: acta de carencia de patrimonio con declaración juramentada notarial si suscribe rep. legal
    o liquidador externo. -/
def actaCarenciaPatrimonioValidaArt405
    (carecePatrimonio firmadaPorEncargado esRepLegalOLiquidadorExterno tieneDeclaracionJuramentada : Bool) : Bool :=
  carecePatrimonio && firmadaPorEncargado &&
  (!esRepLegalOLiquidadorExterno || tieneDeclaracionJuramentada)

/-- Art. 406: presunción de carencia de patrimonio y exclusión de responsabilidad personal salvo fraude o
    inobservancia de prelación civil. -/
def presumeCarenciaPatrimonioArt406
    (activosInsuficientesTrasAcreencias sinRemanenteTrasSaneamiento : Bool) : Bool :=
  activosInsuficientesTrasAcreencias || sinRemanenteTrasSaneamiento

def socioRespondeEnCarenciaPatrimonioArt406 (animoDefraudarDemostradoJudicialmente : Bool) : Bool :=
  animoDefraudarDemostradoJudicialmente

/-- Art. 407: resolución de cancelación registral dictada por Superintendente al concluir liquidación. -/
def procedeResolucionCancelacionArt407 (liquidacionConcluida pedidoPorLiquidadorORepLegal : Bool) : Bool :=
  liquidacionConcluida && pedidoPorLiquidadorORepLegal

/-- Art. 408: documentos habilitantes de solicitud de cancelación en Registro Mercantil. -/
def solicitudCancelacionDocumentadaArt408
    (protocolizacionBalanceFinalYActaOActaCarencia : Bool) : Bool :=
  protocolizacionBalanceFinalYActaOActaCarencia

/-- Art. 409: anotación al margen de la escritura de constitución tras inscripción de cancelación. -/
def anotacionMarginalCancelacionProcedeArt409 (cancelacionInscritaRM : Bool) : Bool :=
  cancelacionInscritaRM

/-- Art. 410: cancelación por transcurso de `9` meses sin prórroga justificada, o sin pasivos con
    declaración jurada notarial. -/
def plazoMaximoLiquidacionMesesArt410 : Meses := ⟨9⟩

def procedeCancelacionArt410
    (mesesDesdeInscripcion : Meses) (prorrogaJustificadaSolicitada sinPasivos tieneDeclaracionJurada : Bool) : Bool :=
  (decide (mesesDesdeInscripcion.valor ≥ plazoMaximoLiquidacionMesesArt410.valor) && !prorrogaJustificadaSolicitada) ||
  (sinPasivos && tieneDeclaracionJurada)

/-- Art. 411: responsabilidad solidaria por no concluir liquidación con ánimo de defraudar. -/
def responsabilidadSolidariaFraudeInconclusionArt411 (noConcluidaConAnimoDefraudar : Bool) : Bool :=
  noConcluidaConAnimoDefraudar

/-- Art. 412: adjudicación de activos sobrevenidos tras cancelación ante notario (acuerdo unánime)
    o juez de lo Civil en procedimiento sumarísimo (sin acuerdo unánime). -/
def autoridadRepartoActivoSobrevenidoArt412 (acuerdoUnanimeSocios : Bool) : AutoridadRepartoSobrevenidoArt412 :=
  if acuerdoUnanimeSocios then .notarioPorAcuerdoUnanime
  else .juezCivilProcedimientoSumarisimo

/-- Art. 413: prohibición de suspender liquidación por falta de información no esencial o libros incompletos
    sin perjuicio a socios o terceros. -/
def cancelacionConLibrosIncompletosPermitidaArt413
    (faltaInfoEsencial perjudicaSociosOTerceros : Bool) : Bool :=
  !faltaInfoEsencial && !perjudicaSociosOTerceros

/-- Art. 414: prohibición de exigir certificados de cumplimiento externos para emitir cancelación,
    y subsistencia de emisión en disolución ordinaria aunque existan deudas con SCVS. -/
def requisitoCancelacionValidoArt414
    (exigeCertificadoEntidadExterna tieneDeudaSCVS esProcedimientoAbreviado : Bool) : Bool :=
  !exigeCertificadoEntidadExterna && (!esProcedimientoAbreviado || !tieneDeudaSCVS)

/-- Art. 414-1: reactivación antes de cancelación registral, requiriendo informe favorable si la
    disolución de oficio tuvo antecedente de inspección o control. -/
def puedeReactivarseCompaniaArt414_1
    (cancelacionInscrita causaDisolucionSuperada
     disolucionOficioPorInspeccion informeFavorableArea : Bool) : Bool :=
  !cancelacionInscrita && causaDisolucionSuperada &&
  (!disolucionOficioPorInspeccion || informeFavorableArea)

/-- Art. 414-2: solicitud de reactivación aprobada por junta general sin escritura pública. -/
def solicitudReactivacionValidaArt414_2
    (exigeEscrituraPublica aprobadaPorJuntaGeneral justificaSuperacion : Bool) : Bool :=
  !exigeEscrituraPublica && aprobadaPorJuntaGeneral && justificaSuperacion

/-- Art. 414-3: inscripción de resolución de reactivación en Registro Mercantil o Registro de Sociedades (SAS). -/
def registroInscripcionReactivacionArt414_3 (esSAS : Bool) : RegistroReactivacionArt414_3 :=
  if esSAS then .registroSociedadesSCVS
  else .registroMercantil

/-- Art. 414-4: acceso al trámite abreviado en un solo acto por compañías sin obligaciones con terceros. -/
def procedeTramiteAbreviadoUnActoArt414_4 (tieneObligacionesConTerceros : Bool) : Bool :=
  !tieneObligacionesConTerceros

/-- Art. 414-5: requisitos del trámite abreviado (unanimidad, balance saneado, escritura pública y
    conservación contable por `7` años). -/
def aniosConservacionContableAbreviadoArt414_5 : Anios := ⟨7⟩

def requisitosTramiteAbreviadoCumplidosArt414_5
    (sinObligacionesTerceros aprobacionUnanimeCapital balanceSaneado cuadroDistribucionAprobado : Bool)
    (aniosConservacionContable : Anios) : Bool :=
  sinObligacionesTerceros &&
  aprobacionUnanimeCapital &&
  balanceSaneado &&
  cuadroDistribucionAprobado &&
  decide (aniosConservacionContable.valor ≥ aniosConservacionContableAbreviadoArt414_5.valor)

/-- Art. 414-6: adjunción de `3` ejemplares de escritura pública para el procedimiento abreviado. -/
def ejemplaresEscrituraAbreviadoArt414_6 : Nat := 3

def solicitudAbreviadaCompletaArt414_6 (numEjemplaresEscritura : Nat) (incluyeActaYBalance : Bool) : Bool :=
  decide (numEjemplaresEscritura ≥ ejemplaresEscrituraAbreviadoArt414_6) && incluyeActaYBalance

/-- Art. 414-7: publicación en página web institucional de la resolución aprobatoria abreviada. -/
def publicacionWebAbreviadoObligatoriaArt414_7 (resolucionAprobatoriaEmitida : Bool) : Bool :=
  resolucionAprobatoriaEmitida

/-- Art. 414-8: inscripción registral y anotación marginal en matriz notarial de constitución. -/
def anotacionesAbreviadoCompletasArt414_8
    (inscritaEnRM anotadaMargenMatrizNotarial : Bool) : Bool :=
  inscritaEnRM && anotadaMargenMatrizNotarial

/-- Art. 414-9: extinción de la persona jurídica al producirse la cancelación registral. -/
def companiaExtinguidaPorCancelacionArt414_9 (cancelacionRegistralEfectuada : Bool) : Bool :=
  cancelacionRegistralEfectuada

/-- Art. 414-10: responsabilidad solidaria e ilimitada por obligaciones sobrevenidas en trámite abreviado. -/
def responsabilidadSolidariaSobrevenidaAbreviadoArt414_10
    (escrituraYResolucionInscritas ratificoSinObligaciones surgioPasivoSobrevenido : Bool) : Bool :=
  escrituraYResolucionInscritas && ratificoSinObligaciones && surgioPasivoSobrevenido

/-- Art. 414-11: causales taxativas de revocatoria de permiso de operación a sucursal extranjera. -/
def procedeRevocatoriaPermisoExtranjeraArt414_11
    (c : CausalRevocatoriaPermisoArt414_11) (representanteFacultadoExpresamente : Bool) : Bool :=
  match c with
  | .resolucionMatrizYSolicitudRep => representanteFacultadoExpresamente
  | _ => true

/-- Art. 414-12: la revocatoria del permiso surte efectos de disolución e inicia liquidación al inscribirse. -/
def sucursalEntraEnLiquidacionArt414_12 (revocatoriaInscritaRM : Bool) : Bool :=
  revocatoriaInscritaRM

/-- Art. 414-13: anotación marginal en protocolización, inscripción y publicación web de revocatoria. -/
def publicidadRevocatoriaCompletaArt414_13
    (razonMarginalProtocolizacion inscrita publicadaPortalWeb : Bool) : Bool :=
  razonMarginalProtocolizacion && inscrita && publicadaPortalWeb

/-- Art. 414-14: orden de liquidación de sucursal tras revocatoria de permiso. -/
def ordenLiquidacionSucursalValidaArt414_14 (permisoRevocado tieneRepLegalOLiquidador : Bool) : Bool :=
  permisoRevocado && tieneRepLegalOLiquidador

/-- Art. 414-15: facultad de compañías extranjeras para acogerse al trámite abreviado. -/
def extranjeraAptaTramiteAbreviadoArt414_15 (esCompaniaExtranjera cumpleRequisitosAbreviado : Bool) : Bool :=
  esCompaniaExtranjera && cumpleRequisitosAbreviado

/-- Art. 414-16: trámite abreviado con pasivos si son asumidos expresamente o renunciados en junta. -/
def abreviadoConPasivosPermitidoArt414_16
    (tienePasivos pasivosAsumidosExpresamente sociosRenuncianAcreenciasEnJunta : Bool) : Bool :=
  !tienePasivos || pasivosAsumidosExpresamente || sociosRenuncianAcreenciasEnJunta

/-- Art. 414-17: cesión global de activos y pasivos por unanimidad, sin contraprestación en acciones
    del cesionario ni aprobación previa de SCVS. -/
def cesionGlobalActivosPasivosValidaArt414_17
    (contraprestacionEnAccionesCesionario aprobacionUnanimeCapital
     escrituraConActaYBalance avisoAcreedoresYActaAdjudicacion
     enLiquidacionSinIniciarReparto : Bool) : Bool :=
  !contraprestacionEnAccionesCesionario &&
  aprobacionUnanimeCapital &&
  escrituraConActaYBalance &&
  avisoAcreedoresYActaAdjudicacion &&
  enLiquidacionSinIniciarReparto

/-- Art. 414-18: cancelación expedita sin obligaciones con SCVS ni terceros, por unanimidad del capital. -/
def cancelacionExpeditaValidaArt414_18
    (sinDeudaSCVS anuenciaUnanimeCapital actaRatificacionSinObligaciones
     balanceSaneadoUnanime cuadroDistribucionUnanime : Bool) : Bool :=
  sinDeudaSCVS && anuenciaUnanimeCapital && actaRatificacionSinObligaciones &&
  balanceSaneadoUnanime && cuadroDistribucionUnanime

/-- Art. 414-19: protocolización e inscripción en Registro de la Propiedad cuando hay inmuebles en cancelación expedita. -/
def tradicionInmuebleExpeditaValidaArt414_19
    (tieneInmuebles acuerdosProtocolizados inscritoRegistroPropiedad : Bool) : Bool :=
  !tieneInmuebles || (acuerdosProtocolizados && inscritoRegistroPropiedad)

/-- Art. 414-20: cancelación expedita sin exigencia de libros ni certificados externos, bajo declaración juramentada. -/
def cancelacionExpeditaSimplificadaValidaArt414_20
    (exigeLibrosOCertificadosExternos declaracionJuramentadaVeracidad : Bool) : Bool :=
  !exigeLibrosOCertificadosExternos && declaracionJuramentadaVeracidad

/-- Art. 414-21: plan de liquidación simplificada aprobado por unanimidad del capital con declaración juramentada. -/
def planLiquidacionSimplificadaValidoArt414_21
    (aprobacionUnanimeCapital contieneRequisitosMinimos declaracionJuramentadaVeracidad : Bool) : Bool :=
  aprobacionUnanimeCapital && contieneRequisitosMinimos && declaracionJuramentadaVeracidad

/-- Art. 414-22: publicación del plan en ≤ `10` días por `3` días consecutivos y término improrrogable
    de `10` días para oposición de acreedores. -/
def plazoPublicacionPlanDiasArt414_22 : Dias := ⟨10⟩
def diasConsecutivosPublicacionArt414_22 : Dias := ⟨3⟩
def terminoOposicionPlanDiasArt414_22 : Dias := ⟨10⟩

def aprobacionTacitaPlanSimplificadoArt414_22
    (diasHastaPublicacion diasConsecutivosPublicados diasSinObjeciones : Dias)
    (huboObjeciones : Bool) : Bool :=
  decide (diasHastaPublicacion.valor ≤ plazoPublicacionPlanDiasArt414_22.valor) &&
  decide (diasConsecutivosPublicados.valor ≥ diasConsecutivosPublicacionArt414_22.valor) &&
  decide (diasSinObjeciones.valor ≥ terminoOposicionPlanDiasArt414_22.valor) &&
  !huboObjeciones

/-- Art. 414-23: modificación del plan ante oposición fundada en término improrrogable de `10` días o clausura. -/
def terminoModificacionPlanDiasArt414_23 : Dias := ⟨10⟩

def continuacionPlanTrasOposicionArt414_23
    (oposicionFundada : Bool) (diasPresentacionModificado : Dias) (superaObjeciones : Bool) : Bool :=
  if !oposicionFundada then true
  else decide (diasPresentacionModificado.valor ≤ terminoModificacionPlanDiasArt414_23.valor) && superaObjeciones

/-- Art. 414-24: exención de balance inicial y final en liquidación simplificada y prelación de acreencias. -/
def requiereBalanceInicialOFinalSimplificadaArt414_24 (esLiquidacionSimplificada : Bool) : Bool :=
  !esLiquidacionSimplificada

/-- Art. 414-25: enajenación en subasta pública (salvo autorización de venta directa) por valor ≥ avalúo,
    excepto bienes perecederos. -/
def enajenacionBienSimplificadaValidaArt414_25
    (esSubastaPublica autorizadaVentaDirecta esBienPerecedero : Bool)
    (precioVenta avaluoBien : CentavosUSD) : Bool :=
  (esSubastaPublica || autorizadaVentaDirecta) &&
  (esBienPerecedero || decide (precioVenta.valor ≥ avaluoBien.valor))

/-- Art. 414-26: cancelación en liquidación simplificada, publicación web por `3` días consecutivos y
    apelación en término de `10` días desde notificación. -/
def diasPublicacionResumenSimplificadaArt414_26 : Dias := ⟨3⟩
def terminoApelacionSimplificadaDiasArt414_26 : Dias := ⟨10⟩

def apelacionCancelacionSimplificadaEnTerminoArt414_26
    (diasPublicados diasDesdeNotificacion : Dias) : Bool :=
  decide (diasPublicados.valor ≥ diasPublicacionResumenSimplificadaArt414_26.valor) &&
  decide (diasDesdeNotificacion.valor ≤ terminoApelacionSimplificadaDiasArt414_26.valor)

/-- Art. 414-27: prohibición de exigir certificados externos de cumplimiento en liquidación simplificada. -/
def exigeCertificadoExternoSimplificadaArt414_27 (esLiquidacionSimplificada : Bool) : Bool :=
  !esLiquidacionSimplificada

/-- Art. 415: requisitos de domiciliación habitual de compañía extranjera en el Ecuador (incl. capital
    asignado no menor al mínimo fijado por SCVS y documentos apostillados/consularizados). -/
def domiciliacionSucursalExtranjeraValidaArt415
    (constituidaLegalmenteEnOrigen facultadEstatutariaSucursal representantePermanenteEcuador : Bool)
    (capitalAsignado capitalMinimoSCVS : CentavosUSD) (apostilladoOConsularizado : Bool) : Bool :=
  constituidaLegalmenteEnOrigen &&
  facultadEstatutariaSucursal &&
  representantePermanenteEcuador &&
  decide (capitalAsignado.valor ≥ capitalMinimoSCVS.valor) &&
  apostilladoOConsularizado

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 105 unidades del Bloque06
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-352-innum-2", categoria := .regla_determinista, resumen := "Transformación de sucursal extranjera con capital igual al asignado y solidaridad previa.", funcionesAsociadas := ["transformacionSucursalValidaArt352_2"] }
  , { unidadId := "art-352-innum-3", categoria := .no_operativa, resumen := "Remisión normativa a las reglas generales de transformación aplicables.", funcionesAsociadas := [] }
  , { unidadId := "art-352-innum-4", categoria := .regla_determinista, resumen := "Habilitación de operaciones societarias combinadas en un mismo acto.", funcionesAsociadas := ["operacionCombinadaPermitidaArt352_4"] }
  , { unidadId := "art-352-innum-5", categoria := .regla_determinista, resumen := "Fusiones transfronterizas habilitadas para S.A., comandita por acciones y Cía. Ltda.", funcionesAsociadas := ["EspecieFusionTransfronterizaArt352_5", "fusionTransfronterizaValidaArt352_5"] }
  , { unidadId := "art-352-innum-6", categoria := .no_operativa, resumen := "Remisión normativa al Capítulo y reglas supletorias de fusión.", funcionesAsociadas := [] }
  , { unidadId := "art-352-innum-7", categoria := .no_operativa, resumen := "Remisión de normas generales de fusión a fusiones transfronterizas.", funcionesAsociadas := [] }
  , { unidadId := "art-352-innum-8", categoria := .regla_determinista, resumen := "Formalización por escritura pública de operaciones combinadas.", funcionesAsociadas := ["formalizacionOperacionCombinadaValidaArt352_8"] }
  , { unidadId := "art-352-innum-9", categoria := .regla_determinista, resumen := "Balance cortado al día anterior (1 día) remitido a SCVS sin ser habilitante.", funcionesAsociadas := ["diasCorteBalancePrevioArt352_9", "balanceOperacionSocietariaValidoArt352_9"] }
  , { unidadId := "art-353", categoria := .regla_determinista, resumen := "Designación, remuneración y requisito de firma del interventor societario.", funcionesAsociadas := ["actoYRetribucionIntervencionValidosArt353"] }
  , { unidadId := "art-354", categoria := .regla_determinista, resumen := "Seis causales taxativas para declarar en estado de intervención.", funcionesAsociadas := ["CausalIntervencionArt354", "procedeDeclaratoriaIntervencionArt354"] }
  , { unidadId := "art-355", categoria := .regla_determinista, resumen := "Inspección previa reservada y entrega de conclusiones certificadas al notificar.", funcionesAsociadas := ["procedimientoNombramientoInterventorValidoArt355"] }
  , { unidadId := "art-356", categoria := .regla_determinista, resumen := "Multa solidaria hasta 12 SBU por solicitud o denuncia de intervención infundada.", funcionesAsociadas := ["maxMultaDenunciaInfundadaSBUArt356", "multaDenunciaInfundadaValidaArt356"] }
  , { unidadId := "art-357", categoria := .regla_determinista, resumen := "Alcance temporal de intervención y multa hasta 12 SBU por retardo > 5 días.", funcionesAsociadas := ["maxRetardoEntregaLibrosDiasArt357", "maxMultaRetardoLibrosSBUArt357", "sancionRetardoEntregaLibrosValidaArt357"] }
  , { unidadId := "art-358", categoria := .regla_determinista, resumen := "Reserva de intervención, firma bancaria obligatoria y control registral DINARDAP.", funcionesAsociadas := ["operacionEnIntervencionPermitidaArt358"] }
  , { unidadId := "art-359", categoria := .definicion, resumen := "Enumeración taxativa de los cuatro modos de disolución societaria.", funcionesAsociadas := ["ModoDisolucionArt359", "esModoDisolucionLegalArt359"] }
  , { unidadId := "art-360", categoria := .regla_determinista, resumen := "Causales de disolución de pleno derecho (incl. > 15 socios Cía. Ltda. en 6 meses).", funcionesAsociadas := ["CausalPlenoDerechoArt360", "maxSociosCiaLtdaArt360", "plazoRegularizacionSociosMesesArt360", "aplicaDisolucionPlenoDerechoArt360"] }
  , { unidadId := "art-361", categoria := .regla_determinista, resumen := "Disolución de pleno derecho sin necesidad de declaratoria, publicación ni inscripción.", funcionesAsociadas := ["requiereDeclaratoriaDisolucionArt361"] }
  , { unidadId := "art-362", categoria := .regla_determinista, resumen := "Resolución de liquidación en pleno derecho y término de 60 días a acreedores.", funcionesAsociadas := ["terminoAcreedoresPlenoDerechoDiasArt362", "resolucionLiquidacionPlenoDerechoValidaArt362"] }
  , { unidadId := "art-363", categoria := .regla_determinista, resumen := "Prohibición de nuevas operaciones tras resolución de liquidación.", funcionesAsociadas := ["operacionPostLiquidacionPermitidaArt363"] }
  , { unidadId := "art-364", categoria := .regla_determinista, resumen := "Remoción de representante legal y nombramiento de liquidador por SCVS.", funcionesAsociadas := ["designacionLiquidadorPlenoDerechoValidaArt364"] }
  , { unidadId := "art-365", categoria := .regla_determinista, resumen := "Balance inicial de liquidación en máximo 30 días desde inscripción.", funcionesAsociadas := ["plazoBalanceInicialLiquidacionDiasArt365", "balanceInicialEnPlazoArt365"] }
  , { unidadId := "art-366", categoria := .regla_determinista, resumen := "Calificación de acreencias en máximo 60 días tras vencimiento de convocatoria.", funcionesAsociadas := ["plazoCalificacionAcreenciasDiasArt366", "calificacionAcreenciasEnPlazoArt366"] }
  , { unidadId := "art-367", categoria := .regla_derrotable, resumen := "Extinción de acreencias según prelación del Código Civil y acreedores tardíos.", funcionesAsociadas := ["acreenciaAdmitidaEnLiquidacionArt367"] }
  , { unidadId := "art-368", categoria := .regla_determinista, resumen := "Balance final de liquidación en máximo 60 días tras extinguir el pasivo.", funcionesAsociadas := ["plazoBalanceFinalLiquidacionDiasArt368", "balanceFinalYDistribucionValidaArt368"] }
  , { unidadId := "art-369", categoria := .regla_derrotable, resumen := "Prohibición de exigir documentos adicionales innecesarios en cancelación.", funcionesAsociadas := ["solicitudDocumentoAdicionalPermitidaArt369"] }
  , { unidadId := "art-370", categoria := .regla_determinista, resumen := "Acuerdo de disolución voluntaria y anticipada en junta general.", funcionesAsociadas := ["acuerdoDisolucionVoluntariaValidoArt370"] }
  , { unidadId := "art-371", categoria := .regla_determinista, resumen := "Cumplimiento de solemnidades del Art. 33 para disolución voluntaria.", funcionesAsociadas := ["solemnidadesDisolucionVoluntariaCumplidasArt371"] }
  , { unidadId := "art-372", categoria := .regla_derrotable, resumen := "Inscripción directa de disolución voluntaria y suspensión por control posterior.", funcionesAsociadas := ["inscripcionYSuspensionDisolucionVoluntariaArt372"] }
  , { unidadId := "art-373", categoria := .regla_derrotable, resumen := "Inicio de liquidación voluntaria por representante legal o tercero designado.", funcionesAsociadas := ["liquidadorVoluntarioHabilitadoArt373"] }
  , { unidadId := "art-374", categoria := .regla_determinista, resumen := "Aviso web de SCVS y término de 60 días a acreedores en disolución voluntaria.", funcionesAsociadas := ["terminoAcreedoresVoluntariaDiasArt374", "convocatoriaAcreedoresVoluntariaValidaArt374"] }
  , { unidadId := "art-375", categoria := .regla_determinista, resumen := "Remoción de liquidador incumplidor e inhabilidad para re-designación.", funcionesAsociadas := ["puedeSerLiquidadorNuevamenteArt375"] }
  , { unidadId := "art-376", categoria := .no_operativa, resumen := "Remisión normativa a reglas de fusión para disolución voluntaria por fusión.", funcionesAsociadas := [] }
  , { unidadId := "art-377", categoria := .regla_determinista, resumen := "Causales de disolución de oficio por SCVS (incl. 2 años incumplimiento Art. 20).", funcionesAsociadas := ["CausalDisolucionOficioArt377", "aniosIncumplimientoArt20DisolucionArt377", "procedeDisolucionOficioArt377"] }
  , { unidadId := "art-378", categoria := .regla_derrotable, resumen := "Imposibilidad de objeto social por retiro definitivo de autorización estatal.", funcionesAsociadas := ["imposibilidadObjetoSocialArt378"] }
  , { unidadId := "art-380", categoria := .regla_determinista, resumen := "Resolución de disolución de oficio y término de 60 días a acreedores.", funcionesAsociadas := ["terminoAcreedoresOficioDiasArt380", "resolucionDisolucionOficioValidaArt380"] }
  , { unidadId := "art-381", categoria := .regla_determinista, resumen := "Verificación previa del estado societario en portal SCVS por registradores.", funcionesAsociadas := ["inscripcionActoPorRegistradorValidaArt381"] }
  , { unidadId := "art-382", categoria := .regla_determinista, resumen := "Facultades limitadas pre-liquidador y adición de frase en liquidación.", funcionesAsociadas := ["ActoAdminPreLiquidadorArt382", "actoPermitidoPreLiquidadorArt382"] }
  , { unidadId := "art-382-a", categoria := .regla_determinista, resumen := "Impedimento legal de nuevas operaciones del objeto social tras disolución.", funcionesAsociadas := ["companiaDisueltaPuedeRealizarNuevaOperacionArt382_a"] }
  , { unidadId := "art-382-b", categoria := .no_operativa, resumen := "Remisión normativa a LRTI para impuesto a la renta de sociedades disueltas.", funcionesAsociadas := [] }
  , { unidadId := "art-382-c", categoria := .regla_determinista, resumen := "Extinción tributaria por modos del Código Tributario y deber de declaraciones.", funcionesAsociadas := ["cumpleDeberesTributariosLiquidacionArt382_c"] }
  , { unidadId := "art-382-d", categoria := .regla_determinista, resumen := "Sujeción impositiva de utilidades o ingresos propios de la liquidación.", funcionesAsociadas := ["ingresoLiquidacionGravadoArt382_d"] }
  , { unidadId := "art-382-e", categoria := .regla_derrotable, resumen := "Exención de contribuciones SCVS en disolución salvo reactivación posterior.", funcionesAsociadas := ["generaContribucionSCVSArt382_e"] }
  , { unidadId := "art-383", categoria := .regla_determinista, resumen := "Actualización de RUC en liquidación en término de 5 días desde inscripción.", funcionesAsociadas := ["plazoActualizacionRUCLiquidadorDiasArt383", "actualizacionRUCEnTerminoArt383"] }
  , { unidadId := "art-384", categoria := .regla_determinista, resumen := "Bloqueo de canales electrónicos y exigencia bancaria de firma del liquidador.", funcionesAsociadas := ["operacionFinancieraEnLiquidacionValidaArt384"] }
  , { unidadId := "art-385", categoria := .regla_determinista, resumen := "Designación y honorarios del liquidador externo o servidor institucional SCVS.", funcionesAsociadas := ["honorariosLiquidadorValidosArt385"] }
  , { unidadId := "art-386", categoria := .regla_derrotable, resumen := "Exclusión de solidaridad laboral/IESS/SRI del liquidador SCVS salvo infracción.", funcionesAsociadas := ["liquidadorRespondePorDeudasPublicasOLaboralesArt386"] }
  , { unidadId := "art-387", categoria := .regla_determinista, resumen := "Inhabilidades por incapacidad civil, acreedor, deudor o representante.", funcionesAsociadas := ["liquidadorHabilArt387"] }
  , { unidadId := "art-388", categoria := .regla_determinista, resumen := "Responsabilidad personal y solidaria y sustitución por fraude, negligencia o dolo.", funcionesAsociadas := ["liquidadorResponsableYSustituibleArt388"] }
  , { unidadId := "art-389", categoria := .regla_determinista, resumen := "Atribuciones del liquidador y prohibición de repartir antes de cubrir créditos.", funcionesAsociadas := ["repartoPatrimonioASociosPermitidoArt389"] }
  , { unidadId := "art-390", categoria := .definicion, resumen := "Causales taxativas de terminación de funciones del liquidador.", funcionesAsociadas := ["CausalFinLiquidadorArt390", "terminaFuncionLiquidadorArt390"] }
  , { unidadId := "art-391", categoria := .regla_mixta, resumen := "Remoción del liquidador de oficio o a petición de ≥ 25 % del capital pagado.", funcionesAsociadas := ["porcentajeMinimoRemocionLiquidadorBpsArt391", "solicitudRemocionLiquidadorValidaArt391"] }
  , { unidadId := "art-392", categoria := .regla_determinista, resumen := "Entrega de inventario al liquidador y multa por retardo > 5 días.", funcionesAsociadas := ["maxRetardoEntregaInventarioDiasArt392", "procedeMultaRetardoInventarioArt392"] }
  , { unidadId := "art-393", categoria := .regla_determinista, resumen := "Balance inicial por liquidador en término máximo de 30 días.", funcionesAsociadas := ["plazoBalanceInicialLiquidadorDiasArt393", "balanceInicialLiquidadorEnTerminoArt393"] }
  , { unidadId := "art-394", categoria := .regla_determinista, resumen := "Balance de acreencias por liquidador en término máximo de 60 días.", funcionesAsociadas := ["plazoBalanceAcreenciasLiquidadorDiasArt394", "balanceAcreenciasLiquidadorEnTerminoArt394"] }
  , { unidadId := "art-395", categoria := .regla_mixta, resumen := "Realización de activos, venta de inmuebles (remate o directa exonerada) y depósito.", funcionesAsociadas := ["ModoVentaInmuebleArt395", "ventaInmuebleLiquidacionValidaArt395"] }
  , { unidadId := "art-395-innum-1", categoria := .no_operativa, resumen := "Remisión de disolución judicial al trámite por decisión de SCVS.", funcionesAsociadas := [] }
  , { unidadId := "art-396", categoria := .regla_derrotable, resumen := "Exención tributaria salvo voluntaria anticipada y multa de 1 a 12 SBU por retardo.", funcionesAsociadas := ["minMultaRetardoRegistroSBUArt396", "maxMultaRetardoRegistroSBUArt396", "exentaInscripcionLiquidacionArt396", "multaRetardoNotarioRegistradorValidaArt396"] }
  , { unidadId := "art-397", categoria := .regla_determinista, resumen := "Vencimiento anticipado de plazos crediticios por disolución o revocatoria.", funcionesAsociadas := ["creditosPlazoVencidoArt397"] }
  , { unidadId := "art-398", categoria := .regla_determinista, resumen := "Continuación de liquidación pese a litigio sobre acciones y depósito judicial.", funcionesAsociadas := ["manejoLitigioAccionesEnLiquidacionValidoArt398"] }
  , { unidadId := "art-399", categoria := .regla_determinista, resumen := "Representación legal y responsabilidad especial en interés de NNA o interdictos.", funcionesAsociadas := ["representacionIncapacesLiquidacionValidaArt399"] }
  , { unidadId := "art-400", categoria := .regla_determinista, resumen := "Convocatoria y presidencia de juntas por liquidador durante la liquidación.", funcionesAsociadas := ["juntaEnLiquidacionValidaArt400"] }
  , { unidadId := "art-401", categoria := .regla_derrotable, resumen := "Prohibición de adquirir bienes sociales a liquidador y parientes 4to/2do grado sin junta.", funcionesAsociadas := ["maxGradoConsanguinidadArt401", "maxGradoAfinidadArt401", "adquisicionBienesLiquidacionPermitidaArt401"] }
  , { unidadId := "art-402", categoria := .regla_determinista, resumen := "Prohibición de exigir entrega del haber antes de extinguir todas las deudas.", funcionesAsociadas := ["puedeExigirEntregaHaberSocialArt402"] }
  , { unidadId := "art-403", categoria := .regla_derrotable, resumen := "Cancelación tras reparto y reclamo de nuevos acreedores dentro de 3 años hasta cuota.", funcionesAsociadas := ["plazoReclamoNuevosAcreedoresAniosArt403", "reclamoNuevoAcreedorASocioValidoArt403"] }
  , { unidadId := "art-404", categoria := .regla_determinista, resumen := "Depósito ante juez civil de cuotas no reclamadas tras 90 días de aprobado balance.", funcionesAsociadas := ["plazoReclamoCuotasDiasArt404", "debeDepositarCuotaAJuezArt404"] }
  , { unidadId := "art-405", categoria := .regla_determinista, resumen := "Acta de carencia de patrimonio con declaración juramentada notarial si corresponde.", funcionesAsociadas := ["actaCarenciaPatrimonioValidaArt405"] }
  , { unidadId := "art-406", categoria := .regla_derrotable, resumen := "Presunción de carencia patrimonial y exclusión de solidaridad salvo fraude.", funcionesAsociadas := ["presumeCarenciaPatrimonioArt406", "socioRespondeEnCarenciaPatrimonioArt406"] }
  , { unidadId := "art-407", categoria := .regla_determinista, resumen := "Resolución de cancelación registral dictada por Superintendente al concluir liquidación.", funcionesAsociadas := ["procedeResolucionCancelacionArt407"] }
  , { unidadId := "art-408", categoria := .regla_determinista, resumen := "Documentos habilitantes de protocolización o acta de carencia para cancelación.", funcionesAsociadas := ["solicitudCancelacionDocumentadaArt408"] }
  , { unidadId := "art-409", categoria := .regla_determinista, resumen := "Anotación marginal en escritura de constitución tras inscripción de cancelación.", funcionesAsociadas := ["anotacionMarginalCancelacionProcedeArt409"] }
  , { unidadId := "art-410", categoria := .regla_derrotable, resumen := "Cancelación tras 9 meses sin prórroga o sin pasivos con declaración juramentada.", funcionesAsociadas := ["plazoMaximoLiquidacionMesesArt410", "procedeCancelacionArt410"] }
  , { unidadId := "art-411", categoria := .regla_determinista, resumen := "Responsabilidad solidaria por inconclusión fraudulenta y fuero civil del domicilio.", funcionesAsociadas := ["responsabilidadSolidariaFraudeInconclusionArt411"] }
  , { unidadId := "art-412", categoria := .regla_determinista, resumen := "Reparto de activos sobrevenidos ante notario o juez civil en procedimiento sumarísimo.", funcionesAsociadas := ["AutoridadRepartoSobrevenidoArt412", "autoridadRepartoActivoSobrevenidoArt412"] }
  , { unidadId := "art-413", categoria := .regla_derrotable, resumen := "No suspensión por falta de info no esencial y cancelación con libros incompletos.", funcionesAsociadas := ["cancelacionConLibrosIncompletosPermitidaArt413"] }
  , { unidadId := "art-414", categoria := .regla_derrotable, resumen := "Obtención directa de datos públicos, prelación SCVS y no exigencia de certificados externos.", funcionesAsociadas := ["requisitoCancelacionValidoArt414"] }
  , { unidadId := "art-414-1", categoria := .regla_determinista, resumen := "Reactivación antes de cancelación registral con informe favorable si hubo inspección.", funcionesAsociadas := ["puedeReactivarseCompaniaArt414_1"] }
  , { unidadId := "art-414-2", categoria := .regla_determinista, resumen := "Solicitud de reactivación aprobada por junta general sin escritura pública.", funcionesAsociadas := ["solicitudReactivacionValidaArt414_2"] }
  , { unidadId := "art-414-3", categoria := .regla_determinista, resumen := "Resolución de reactivación e inscripción en Registro Mercantil o de Sociedades (SAS).", funcionesAsociadas := ["RegistroReactivacionArt414_3", "registroInscripcionReactivacionArt414_3"] }
  , { unidadId := "art-414-4", categoria := .regla_determinista, resumen := "Acceso al trámite abreviado en un solo acto sin obligaciones con terceros.", funcionesAsociadas := ["procedeTramiteAbreviadoUnActoArt414_4"] }
  , { unidadId := "art-414-5", categoria := .regla_determinista, resumen := "Requisitos del trámite abreviado: unanimidad, balance saneado y archivo 7 años.", funcionesAsociadas := ["aniosConservacionContableAbreviadoArt414_5", "requisitosTramiteAbreviadoCumplidosArt414_5"] }
  , { unidadId := "art-414-6", categoria := .regla_determinista, resumen := "Adjunción de 3 ejemplares de escritura pública en solicitud del trámite abreviado.", funcionesAsociadas := ["ejemplaresEscrituraAbreviadoArt414_6", "solicitudAbreviadaCompletaArt414_6"] }
  , { unidadId := "art-414-7", categoria := .regla_determinista, resumen := "Publicación web institucional de resolución aprobatoria del trámite abreviado.", funcionesAsociadas := ["publicacionWebAbreviadoObligatoriaArt414_7"] }
  , { unidadId := "art-414-8", categoria := .regla_determinista, resumen := "Inscripción registral y anotación marginal notarial en trámite abreviado.", funcionesAsociadas := ["anotacionesAbreviadoCompletasArt414_8"] }
  , { unidadId := "art-414-9", categoria := .definicion, resumen := "Extinción de la persona jurídica por efecto de la cancelación registral.", funcionesAsociadas := ["companiaExtinguidaPorCancelacionArt414_9"] }
  , { unidadId := "art-414-10", categoria := .regla_determinista, resumen := "Responsabilidad solidaria e ilimitada por pasivos sobrevenidos al trámite abreviado.", funcionesAsociadas := ["responsabilidadSolidariaSobrevenidaAbreviadoArt414_10"] }
  , { unidadId := "art-414-11", categoria := .regla_determinista, resumen := "Causales taxativas de revocatoria de permiso de operación a sucursal extranjera.", funcionesAsociadas := ["CausalRevocatoriaPermisoArt414_11", "procedeRevocatoriaPermisoExtranjeraArt414_11"] }
  , { unidadId := "art-414-12", categoria := .regla_determinista, resumen := "Equivalencia de revocatoria a disolución e inicio de liquidación al inscribirse.", funcionesAsociadas := ["sucursalEntraEnLiquidacionArt414_12"] }
  , { unidadId := "art-414-13", categoria := .regla_determinista, resumen := "Anotación marginal, inscripción y publicación web de revocatoria de permiso.", funcionesAsociadas := ["publicidadRevocatoriaCompletaArt414_13"] }
  , { unidadId := "art-414-14", categoria := .regla_determinista, resumen := "Orden de liquidación de sucursal extranjera tras revocatoria de permiso.", funcionesAsociadas := ["ordenLiquidacionSucursalValidaArt414_14"] }
  , { unidadId := "art-414-15", categoria := .regla_determinista, resumen := "Habilitación de compañías extranjeras para acogerse al trámite abreviado.", funcionesAsociadas := ["extranjeraAptaTramiteAbreviadoArt414_15"] }
  , { unidadId := "art-414-16", categoria := .regla_derrotable, resumen := "Trámite abreviado con pasivos asumidos previamente o renunciados en junta.", funcionesAsociadas := ["abreviadoConPasivosPermitidoArt414_16"] }
  , { unidadId := "art-414-17", categoria := .regla_determinista, resumen := "Cesión global de activos y pasivos por unanimidad sin aprobación previa SCVS.", funcionesAsociadas := ["cesionGlobalActivosPasivosValidaArt414_17"] }
  , { unidadId := "art-414-18", categoria := .regla_determinista, resumen := "Cancelación expedita sin obligaciones con SCVS ni terceros por unanimidad.", funcionesAsociadas := ["cancelacionExpeditaValidaArt414_18"] }
  , { unidadId := "art-414-19", categoria := .regla_determinista, resumen := "Protocolización e inscripción registral de adjudicación de inmuebles en expedita.", funcionesAsociadas := ["tradicionInmuebleExpeditaValidaArt414_19"] }
  , { unidadId := "art-414-20", categoria := .regla_derrotable, resumen := "Cancelación expedita sin libros ni certificados externos bajo declaración juramentada.", funcionesAsociadas := ["cancelacionExpeditaSimplificadaValidaArt414_20"] }
  , { unidadId := "art-414-21", categoria := .regla_determinista, resumen := "Plan de liquidación simplificada aprobado por unanimidad del capital.", funcionesAsociadas := ["planLiquidacionSimplificadaValidoArt414_21"] }
  , { unidadId := "art-414-22", categoria := .regla_determinista, resumen := "Publicación del plan en 10 días por 3 días consecutivos y oposición en 10 días.", funcionesAsociadas := ["plazoPublicacionPlanDiasArt414_22", "diasConsecutivosPublicacionArt414_22", "terminoOposicionPlanDiasArt414_22", "aprobacionTacitaPlanSimplificadoArt414_22"] }
  , { unidadId := "art-414-23", categoria := .regla_determinista, resumen := "Modificación de plan ante oposición fundada en término improrrogable de 10 días.", funcionesAsociadas := ["terminoModificacionPlanDiasArt414_23", "continuacionPlanTrasOposicionArt414_23"] }
  , { unidadId := "art-414-24", categoria := .regla_derrotable, resumen := "Calificación de acreencias y exención de balance inicial y final en simplificada.", funcionesAsociadas := ["requiereBalanceInicialOFinalSimplificadaArt414_24"] }
  , { unidadId := "art-414-25", categoria := .regla_derrotable, resumen := "Enajenación en subasta salvo autorización directa a valor ≥ avalúo salvo perecederos.", funcionesAsociadas := ["enajenacionBienSimplificadaValidaArt414_25"] }
  , { unidadId := "art-414-26", categoria := .regla_determinista, resumen := "Cancelación en simplificada, publicación web 3 días y apelación en 10 días.", funcionesAsociadas := ["diasPublicacionResumenSimplificadaArt414_26", "terminoApelacionSimplificadaDiasArt414_26", "apelacionCancelacionSimplificadaEnTerminoArt414_26"] }
  , { unidadId := "art-414-27", categoria := .regla_determinista, resumen := "Prohibición de exigir certificados de cumplimiento externos en simplificada.", funcionesAsociadas := ["exigeCertificadoExternoSimplificadaArt414_27"] }
  , { unidadId := "art-414-28", categoria := .no_operativa, resumen := "Remisión normativa sobre activos y pasivos sobrevenidos en simplificada.", funcionesAsociadas := [] }
  , { unidadId := "art-414-29", categoria := .no_operativa, resumen := "Remisión supletoria a normas de liquidación de pleno derecho en lo no previsto.", funcionesAsociadas := [] }
  , { unidadId := "art-415", categoria := .regla_determinista, resumen := "Requisitos de domiciliación habitual de compañía extranjera en el Ecuador.", funcionesAsociadas := ["domiciliacionSucursalExtranjeraValidaArt415"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_lc_b6_pleno_derecho_no_requiere_declaratoria_art361 :
    requiereDeclaratoriaDisolucionArt361 true = false := by
  rfl

theorem thm_lc_b6_disuelta_impedida_nuevas_operaciones_art382_a :
    companiaDisueltaPuedeRealizarNuevaOperacionArt382_a true = false := by
  rfl

theorem thm_lc_b6_liquidador_removido_no_puede_volver_art375 :
    puedeSerLiquidadorNuevamenteArt375 true = false := by
  rfl

theorem thm_lc_b6_reclamo_nuevo_acreedor_acotado_por_cuota_y_tres_anios_art403 :
    ∀ (a : Anios) (recibido reclamado : CentavosUSD),
      reclamoNuevoAcreedorASocioValidoArt403 a reclamado recibido = true →
      a.valor ≤ 3 ∧ reclamado.valor ≤ recibido.valor := by
  intro a recibido reclamado h
  unfold reclamoNuevoAcreedorASocioValidoArt403 plazoReclamoNuevosAcreedoresAniosArt403 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

theorem thm_lc_b6_exceso_socios_cia_ltda_menor_o_igual_15_no_disuelve_art360 :
    ∀ (n : Nat) (m : Meses) (e p r : Bool),
      n ≤ 15 →
      aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda e p n m r = false := by
  intro n m e p r hn
  unfold aplicaDisolucionPlenoDerechoArt360 maxSociosCiaLtdaArt360
  have h1 : decide (n > 15) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  simp [h1]

theorem thm_lc_b6_abreviado_improcedente_con_obligaciones_terceros_art414_4 :
    procedeTramiteAbreviadoUnActoArt414_4 true = false := by
  rfl

theorem thm_lc_b6_cancelacion_no_exige_certificado_externo_art414 :
    ∀ (d a : Bool), requisitoCancelacionValidoArt414 true d a = false := by
  intro d a
  rfl

theorem thm_lc_b6_solicitud_remocion_exige_hechos_art391 :
    ∀ (oficio : Bool) (tot sol : CentavosUSD),
      solicitudRemocionLiquidadorValidaArt391 oficio tot sol false = false := by
  intro oficio tot sol
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    transformacionSucursalValidaArt352_2 ⟨10000⟩ ⟨9999⟩ true true true = false ∧
    transformacionSucursalValidaArt352_2 ⟨10000⟩ ⟨10000⟩ true true true = true ∧
    transformacionSucursalValidaArt352_2 ⟨10000⟩ ⟨10001⟩ true true true = false ∧
    operacionCombinadaPermitidaArt352_4 true = true ∧
    operacionCombinadaPermitidaArt352_4 false = false ∧
    fusionTransfronterizaValidaArt352_5 .anonima true true = true ∧
    fusionTransfronterizaValidaArt352_5 .otraEspecie true true = false ∧
    formalizacionOperacionCombinadaValidaArt352_8 true true = true ∧
    formalizacionOperacionCombinadaValidaArt352_8 false true = false ∧
    balanceOperacionSocietariaValidoArt352_9 ⟨0⟩ true = false ∧
    balanceOperacionSocietariaValidoArt352_9 ⟨1⟩ true = true ∧
    balanceOperacionSocietariaValidoArt352_9 ⟨2⟩ true = false ∧
    actoYRetribucionIntervencionValidosArt353 true ⟨0⟩ true true = true ∧
    actoYRetribucionIntervencionValidosArt353 true ⟨1⟩ true true = false ∧
    actoYRetribucionIntervencionValidosArt353 false ⟨100⟩ true false = false ∧
    actoYRetribucionIntervencionValidosArt353 false ⟨100⟩ false false = true ∧
    procedeDeclaratoriaIntervencionArt354 true .solicitudSocioConPerjuicio true true = true ∧
    procedeDeclaratoriaIntervencionArt354 true .solicitudSocioConPerjuicio false true = false ∧
    procedimientoNombramientoInterventorValidoArt355 true true = true ∧
    procedimientoNombramientoInterventorValidoArt355 false true = false ∧
    multaDenunciaInfundadaValidaArt356 true ⟨0⟩ true = false ∧
    multaDenunciaInfundadaValidaArt356 true ⟨1⟩ true = true ∧
    multaDenunciaInfundadaValidaArt356 true ⟨11⟩ true = true ∧
    multaDenunciaInfundadaValidaArt356 true ⟨12⟩ true = true ∧
    multaDenunciaInfundadaValidaArt356 true ⟨13⟩ true = false ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨4⟩ ⟨1⟩ = false ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨5⟩ ⟨1⟩ = false ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨6⟩ ⟨1⟩ = true ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨6⟩ ⟨0⟩ = false ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨6⟩ ⟨12⟩ = true ∧
    sancionRetardoEntregaLibrosValidaArt357 true false ⟨6⟩ ⟨13⟩ = false ∧
    operacionEnIntervencionPermitidaArt358 true true = true ∧
    operacionEnIntervencionPermitidaArt358 true false = false := by
  decide

example :
    esModoDisolucionLegalArt359 .dePlenoDerecho = true ∧
    aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda false false 14 ⟨6⟩ false = false ∧
    aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda false false 15 ⟨6⟩ false = false ∧
    aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda false false 16 ⟨5⟩ false = false ∧
    aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda false false 16 ⟨6⟩ false = true ∧
    aplicaDisolucionPlenoDerechoArt360 .excesoSociosCiaLtda false false 16 ⟨7⟩ false = true ∧
    requiereDeclaratoriaDisolucionArt361 false = true ∧
    resolucionLiquidacionPlenoDerechoValidaArt362 ⟨59⟩ true true = false ∧
    resolucionLiquidacionPlenoDerechoValidaArt362 ⟨60⟩ true true = true ∧
    resolucionLiquidacionPlenoDerechoValidaArt362 ⟨61⟩ true true = false ∧
    operacionPostLiquidacionPermitidaArt363 true = true ∧
    operacionPostLiquidacionPermitidaArt363 false = false ∧
    designacionLiquidadorPlenoDerechoValidaArt364 true true = true ∧
    designacionLiquidadorPlenoDerechoValidaArt364 true false = false ∧
    balanceInicialEnPlazoArt365 ⟨29⟩ true = true ∧
    balanceInicialEnPlazoArt365 ⟨30⟩ true = true ∧
    balanceInicialEnPlazoArt365 ⟨31⟩ true = false ∧
    calificacionAcreenciasEnPlazoArt366 ⟨59⟩ true = true ∧
    calificacionAcreenciasEnPlazoArt366 ⟨60⟩ true = true ∧
    calificacionAcreenciasEnPlazoArt366 ⟨61⟩ true = false ∧
    acreenciaAdmitidaEnLiquidacionArt367 true false false true = true ∧
    acreenciaAdmitidaEnLiquidacionArt367 true false false false = false ∧
    balanceFinalYDistribucionValidaArt368 true ⟨59⟩ true true = true ∧
    balanceFinalYDistribucionValidaArt368 true ⟨60⟩ true true = true ∧
    balanceFinalYDistribucionValidaArt368 true ⟨61⟩ true true = false ∧
    solicitudDocumentoAdicionalPermitidaArt369 true = true ∧
    solicitudDocumentoAdicionalPermitidaArt369 false = false ∧
    acuerdoDisolucionVoluntariaValidoArt370 true true = true ∧
    acuerdoDisolucionVoluntariaValidoArt370 false true = false ∧
    solemnidadesDisolucionVoluntariaCumplidasArt371 true = true ∧
    solemnidadesDisolucionVoluntariaCumplidasArt371 false = false := by
  decide

example :
    inscripcionYSuspensionDisolucionVoluntariaArt372 true true false false = true ∧
    inscripcionYSuspensionDisolucionVoluntariaArt372 true true false true = false ∧
    liquidadorVoluntarioHabilitadoArt373 true true false = true ∧
    liquidadorVoluntarioHabilitadoArt373 true false false = false ∧
    convocatoriaAcreedoresVoluntariaValidaArt374 true ⟨59⟩ true = false ∧
    convocatoriaAcreedoresVoluntariaValidaArt374 true ⟨60⟩ true = true ∧
    convocatoriaAcreedoresVoluntariaValidaArt374 true ⟨61⟩ true = false ∧
    puedeSerLiquidadorNuevamenteArt375 false = true ∧
    procedeDisolucionOficioArt377 .incumplimientoArt20PorDosAnios ⟨1⟩ true = false ∧
    procedeDisolucionOficioArt377 .incumplimientoArt20PorDosAnios ⟨2⟩ true = true ∧
    procedeDisolucionOficioArt377 .incumplimientoArt20PorDosAnios ⟨3⟩ true = true ∧
    imposibilidadObjetoSocialArt378 true false false = true ∧
    imposibilidadObjetoSocialArt378 true true false = false ∧
    resolucionDisolucionOficioValidaArt380 true ⟨59⟩ true true = false ∧
    resolucionDisolucionOficioValidaArt380 true ⟨60⟩ true true = true ∧
    resolucionDisolucionOficioValidaArt380 true ⟨61⟩ true true = false ∧
    inscripcionActoPorRegistradorValidaArt381 true = true ∧
    inscripcionActoPorRegistradorValidaArt381 false = false ∧
    actoPermitidoPreLiquidadorArt382 .cobroCredito true = true ∧
    actoPermitidoPreLiquidadorArt382 .nuevaOperacionObjetoSocial true = false ∧
    companiaDisueltaPuedeRealizarNuevaOperacionArt382_a false = true ∧
    cumpleDeberesTributariosLiquidacionArt382_c true true = true ∧
    cumpleDeberesTributariosLiquidacionArt382_c false true = false ∧
    ingresoLiquidacionGravadoArt382_d true = true ∧
    ingresoLiquidacionGravadoArt382_d false = false ∧
    generaContribucionSCVSArt382_e true false false = false ∧
    generaContribucionSCVSArt382_e true false true = true ∧
    actualizacionRUCEnTerminoArt383 ⟨4⟩ true = true ∧
    actualizacionRUCEnTerminoArt383 ⟨5⟩ true = true ∧
    actualizacionRUCEnTerminoArt383 ⟨6⟩ true = false := by
  decide

example :
    operacionFinancieraEnLiquidacionValidaArt384 true true true = true ∧
    operacionFinancieraEnLiquidacionValidaArt384 true false true = false ∧
    honorariosLiquidadorValidosArt385 true ⟨0⟩ false = true ∧
    honorariosLiquidadorValidosArt385 true ⟨1⟩ false = false ∧
    honorariosLiquidadorValidosArt385 false ⟨500⟩ true = true ∧
    liquidadorRespondePorDeudasPublicasOLaboralesArt386 true false false false = false ∧
    liquidadorRespondePorDeudasPublicasOLaboralesArt386 true false true false = true ∧
    liquidadorHabilArt387 true false false false = true ∧
    liquidadorHabilArt387 true true false false = false ∧
    liquidadorResponsableYSustituibleArt388 true false false = true ∧
    liquidadorResponsableYSustituibleArt388 false false false = false ∧
    repartoPatrimonioASociosPermitidoArt389 true = true ∧
    repartoPatrimonioASociosPermitidoArt389 false = false ∧
    terminaFuncionLiquidadorArt390 .renuncia = true ∧
    solicitudRemocionLiquidadorValidaArt391 false ⟨10000⟩ ⟨2499⟩ true = false ∧
    solicitudRemocionLiquidadorValidaArt391 false ⟨10000⟩ ⟨2500⟩ true = true ∧
    solicitudRemocionLiquidadorValidaArt391 false ⟨10000⟩ ⟨2501⟩ true = true ∧
    procedeMultaRetardoInventarioArt392 true true false ⟨4⟩ = false ∧
    procedeMultaRetardoInventarioArt392 true true false ⟨5⟩ = false ∧
    procedeMultaRetardoInventarioArt392 true true false ⟨6⟩ = true ∧
    balanceInicialLiquidadorEnTerminoArt393 ⟨29⟩ true = true ∧
    balanceInicialLiquidadorEnTerminoArt393 ⟨30⟩ true = true ∧
    balanceInicialLiquidadorEnTerminoArt393 ⟨31⟩ true = false ∧
    balanceAcreenciasLiquidadorEnTerminoArt394 ⟨59⟩ true = true ∧
    balanceAcreenciasLiquidadorEnTerminoArt394 ⟨60⟩ true = true ∧
    balanceAcreenciasLiquidadorEnTerminoArt394 ⟨61⟩ true = false ∧
    ventaInmuebleLiquidacionValidaArt395 .remate false false = true ∧
    ventaInmuebleLiquidacionValidaArt395 .ventaDirecta false false = false ∧
    ventaInmuebleLiquidacionValidaArt395 .ventaDirecta false true = true := by
  decide

example :
    exentaInscripcionLiquidacionArt396 false = true ∧
    exentaInscripcionLiquidacionArt396 true = false ∧
    multaRetardoNotarioRegistradorValidaArt396 ⟨0⟩ = false ∧
    multaRetardoNotarioRegistradorValidaArt396 ⟨1⟩ = true ∧
    multaRetardoNotarioRegistradorValidaArt396 ⟨11⟩ = true ∧
    multaRetardoNotarioRegistradorValidaArt396 ⟨12⟩ = true ∧
    multaRetardoNotarioRegistradorValidaArt396 ⟨13⟩ = false ∧
    creditosPlazoVencidoArt397 true = true ∧
    creditosPlazoVencidoArt397 false = false ∧
    manejoLitigioAccionesEnLiquidacionValidoArt398 false true = true ∧
    manejoLitigioAccionesEnLiquidacionValidoArt398 true true = false ∧
    representacionIncapacesLiquidacionValidaArt399 true true = true ∧
    representacionIncapacesLiquidacionValidaArt399 true false = false ∧
    juntaEnLiquidacionValidaArt400 true true = true ∧
    juntaEnLiquidacionValidaArt400 true false = false ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 0 0 false = true ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 1 0 false = false ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 4 0 false = false ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 5 0 false = true ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 0 1 false = false ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 0 2 false = false ∧
    adquisicionBienesLiquidacionPermitidaArt401 false false 0 3 false = true ∧
    adquisicionBienesLiquidacionPermitidaArt401 true false 0 0 true = true ∧
    puedeExigirEntregaHaberSocialArt402 true = true ∧
    puedeExigirEntregaHaberSocialArt402 false = false ∧
    reclamoNuevoAcreedorASocioValidoArt403 ⟨2⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reclamoNuevoAcreedorASocioValidoArt403 ⟨3⟩ ⟨100⟩ ⟨100⟩ = true ∧
    reclamoNuevoAcreedorASocioValidoArt403 ⟨4⟩ ⟨100⟩ ⟨100⟩ = false := by
  decide

example :
    debeDepositarCuotaAJuezArt404 ⟨89⟩ false = false ∧
    debeDepositarCuotaAJuezArt404 ⟨90⟩ false = false ∧
    debeDepositarCuotaAJuezArt404 ⟨91⟩ false = true ∧
    actaCarenciaPatrimonioValidaArt405 true true true true = true ∧
    actaCarenciaPatrimonioValidaArt405 true true true false = false ∧
    presumeCarenciaPatrimonioArt406 true false = true ∧
    socioRespondeEnCarenciaPatrimonioArt406 true = true ∧
    socioRespondeEnCarenciaPatrimonioArt406 false = false ∧
    procedeResolucionCancelacionArt407 true true = true ∧
    procedeResolucionCancelacionArt407 true false = false ∧
    solicitudCancelacionDocumentadaArt408 true = true ∧
    solicitudCancelacionDocumentadaArt408 false = false ∧
    anotacionMarginalCancelacionProcedeArt409 true = true ∧
    anotacionMarginalCancelacionProcedeArt409 false = false ∧
    procedeCancelacionArt410 ⟨8⟩ false false false = false ∧
    procedeCancelacionArt410 ⟨9⟩ false false false = true ∧
    procedeCancelacionArt410 ⟨10⟩ false false false = true ∧
    responsabilidadSolidariaFraudeInconclusionArt411 true = true ∧
    responsabilidadSolidariaFraudeInconclusionArt411 false = false ∧
    autoridadRepartoActivoSobrevenidoArt412 true = .notarioPorAcuerdoUnanime ∧
    autoridadRepartoActivoSobrevenidoArt412 false = .juezCivilProcedimientoSumarisimo ∧
    cancelacionConLibrosIncompletosPermitidaArt413 false false = true ∧
    cancelacionConLibrosIncompletosPermitidaArt413 true false = false ∧
    requisitoCancelacionValidoArt414 false false false = true ∧
    puedeReactivarseCompaniaArt414_1 false true true true = true ∧
    puedeReactivarseCompaniaArt414_1 false true true false = false ∧
    solicitudReactivacionValidaArt414_2 false true true = true ∧
    solicitudReactivacionValidaArt414_2 true true true = false ∧
    registroInscripcionReactivacionArt414_3 true = .registroSociedadesSCVS ∧
    registroInscripcionReactivacionArt414_3 false = .registroMercantil := by
  decide

example :
    procedeTramiteAbreviadoUnActoArt414_4 false = true ∧
    requisitosTramiteAbreviadoCumplidosArt414_5 true true true true ⟨6⟩ = false ∧
    requisitosTramiteAbreviadoCumplidosArt414_5 true true true true ⟨7⟩ = true ∧
    requisitosTramiteAbreviadoCumplidosArt414_5 true true true true ⟨8⟩ = true ∧
    solicitudAbreviadaCompletaArt414_6 2 true = false ∧
    solicitudAbreviadaCompletaArt414_6 3 true = true ∧
    solicitudAbreviadaCompletaArt414_6 4 true = true ∧
    publicacionWebAbreviadoObligatoriaArt414_7 true = true ∧
    anotacionesAbreviadoCompletasArt414_8 true true = true ∧
    anotacionesAbreviadoCompletasArt414_8 true false = false ∧
    companiaExtinguidaPorCancelacionArt414_9 true = true ∧
    responsabilidadSolidariaSobrevenidaAbreviadoArt414_10 true true true = true ∧
    responsabilidadSolidariaSobrevenidaAbreviadoArt414_10 true true false = false ∧
    procedeRevocatoriaPermisoExtranjeraArt414_11 .resolucionMatrizYSolicitudRep true = true ∧
    procedeRevocatoriaPermisoExtranjeraArt414_11 .resolucionMatrizYSolicitudRep false = false ∧
    sucursalEntraEnLiquidacionArt414_12 true = true ∧
    publicidadRevocatoriaCompletaArt414_13 true true true = true ∧
    ordenLiquidacionSucursalValidaArt414_14 true true = true ∧
    extranjeraAptaTramiteAbreviadoArt414_15 true true = true ∧
    abreviadoConPasivosPermitidoArt414_16 true true false = true ∧
    abreviadoConPasivosPermitidoArt414_16 true false false = false ∧
    cesionGlobalActivosPasivosValidaArt414_17 false true true true true = true ∧
    cesionGlobalActivosPasivosValidaArt414_17 true true true true true = false ∧
    cancelacionExpeditaValidaArt414_18 true true true true true = true ∧
    cancelacionExpeditaValidaArt414_18 false true true true true = false ∧
    tradicionInmuebleExpeditaValidaArt414_19 true true true = true ∧
    tradicionInmuebleExpeditaValidaArt414_19 true true false = false ∧
    cancelacionExpeditaSimplificadaValidaArt414_20 false true = true := by
  decide

example :
    planLiquidacionSimplificadaValidoArt414_21 true true true = true ∧
    planLiquidacionSimplificadaValidoArt414_21 false true true = false ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨9⟩ ⟨3⟩ ⟨10⟩ false = true ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨10⟩ ⟨3⟩ ⟨10⟩ false = true ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨11⟩ ⟨3⟩ ⟨10⟩ false = false ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨10⟩ ⟨2⟩ ⟨10⟩ false = false ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨10⟩ ⟨4⟩ ⟨10⟩ false = true ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨10⟩ ⟨3⟩ ⟨9⟩ false = false ∧
    aprobacionTacitaPlanSimplificadoArt414_22 ⟨10⟩ ⟨3⟩ ⟨11⟩ false = true ∧
    continuacionPlanTrasOposicionArt414_23 true ⟨9⟩ true = true ∧
    continuacionPlanTrasOposicionArt414_23 true ⟨10⟩ true = true ∧
    continuacionPlanTrasOposicionArt414_23 true ⟨11⟩ true = false ∧
    requiereBalanceInicialOFinalSimplificadaArt414_24 true = false ∧
    requiereBalanceInicialOFinalSimplificadaArt414_24 false = true ∧
    enajenacionBienSimplificadaValidaArt414_25 true false false ⟨100⟩ ⟨100⟩ = true ∧
    enajenacionBienSimplificadaValidaArt414_25 true false false ⟨99⟩ ⟨100⟩ = false ∧
    enajenacionBienSimplificadaValidaArt414_25 true false true ⟨50⟩ ⟨100⟩ = true ∧
    apelacionCancelacionSimplificadaEnTerminoArt414_26 ⟨2⟩ ⟨10⟩ = false ∧
    apelacionCancelacionSimplificadaEnTerminoArt414_26 ⟨3⟩ ⟨10⟩ = true ∧
    apelacionCancelacionSimplificadaEnTerminoArt414_26 ⟨4⟩ ⟨10⟩ = true ∧
    apelacionCancelacionSimplificadaEnTerminoArt414_26 ⟨3⟩ ⟨9⟩ = true ∧
    apelacionCancelacionSimplificadaEnTerminoArt414_26 ⟨3⟩ ⟨11⟩ = false ∧
    exigeCertificadoExternoSimplificadaArt414_27 true = false ∧
    exigeCertificadoExternoSimplificadaArt414_27 false = true ∧
    domiciliacionSucursalExtranjeraValidaArt415 true true true ⟨2000⟩ ⟨2000⟩ true = true ∧
    domiciliacionSucursalExtranjeraValidaArt415 true true true ⟨1999⟩ ⟨2000⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelA.LeyCompanias.Bloque06
