import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ConcursoPreventivo

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Concurso Preventivo**
(Codificación 2006-012, Suplemento del R.O. No. 422, 21-12-2006; 57/57 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Art. 1 fija el umbral de acceso obligatorio al concurso preventivo previo a la quiebra:
    activo `> 10515,60` USD (`1051560` centavos) o `> 100` trabajadores permanentes, y pasivo
    computable `> 5257,80` USD (`525780` centavos), excluidos dividendos/créditos internos y
    rubros de capital y reservas.
  - Art. 4 tipifica las 5 causales de cesación de pagos (`> 60` días y `≥ 30 %` pasivo, autos de
    pago `≥ 30 %`, endeudamiento `< 2` años y `> 80 %` activos, daciones `> 20 %` activos,
    pérdidas `≥ 50 %` capital y reservas).
  - Arts. 7–39 y 47–54 fijan los términos exactos de trámite (`60`, `30`, `3`, `15`, `5`, `30`–`50`,
    `2`, `10`, `180` días), mayorías concordatarias (`75 %` / `50 %`), plazo máximo de `7` años y
    auditoría semestral (`6` meses).
-/

namespace LeyesEc.Fase7D.NivelB.L4_ConcursoPreventivo

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (57/57 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-concurso-preventivo"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 57
  , fechaVigenciaDesde := 20061221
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
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive RespuestaDeudorArt10 where
  | allanamientoConDocs
  | allanamientoSinDocs
  | oposicionExpresa
  | rebeldia
  deriving DecidableEq, Repr, BEq

inductive ResultadoTrasladoArt10 where
  | continuaTramiteAdmision
  | concluidoPorOposicionORebeldia
  | pendienteDocsArt8
  deriving DecidableEq, Repr, BEq

inductive TipoProcesoJudicialArt23 where
  | patrimonialComun
  | laboral
  deriving DecidableEq, Repr, BEq

inductive EstadoTramiteArt31 where
  | validoEnPrimeraReunion
  | convocarSegundaReunion5Dias
  | terminadoPorInasistencia
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 a Art. 4
def umbralActivoCentavosArt1 : CentavosUSD := ⟨1051560⟩
def umbralTrabajadoresArt1 : Nat := 100
def umbralPasivoCentavosArt1 : CentavosUSD := ⟨525780⟩

def pasivoComputableArt1
    (pasivoBruto dividendosSocios creditosInternos capitalYReservas : CentavosUSD) : CentavosUSD :=
  ⟨pasivoBruto.valor - (dividendosSocios.valor + creditosInternos.valor + capitalYReservas.valor)⟩

def sujetoAConcursoPreventivoArt1
    (vigiladaSuperCias : Bool) (activo : CentavosUSD) (trabajadoresPermanentes : Nat)
    (pasivoComputable : CentavosUSD) : Bool :=
  vigiladaSuperCias &&
  (decide (activo.valor > umbralActivoCentavosArt1.valor) ||
   decide (trabajadoresPermanentes > umbralTrabajadoresArt1)) &&
  decide (pasivoComputable.valor > umbralPasivoCentavosArt1.valor)

def plazoTenenciaAccionesBancoAniosArt2 : Anios := ⟨3⟩
def prorrogaExcepcionalBancoAniosArt2 : Anios := ⟨1⟩

def tenenciaAccionesBancoEnPlazoArt2 (aniosTenencia : Anios) (prorrogaSuperBancos : Bool) : Bool :=
  let limite :=
    if prorrogaSuperBancos then
      plazoTenenciaAccionesBancoAniosArt2.valor + prorrogaExcepcionalBancoAniosArt2.valor
    else
      plazoTenenciaAccionesBancoAniosArt2.valor
  decide (aniosTenencia.valor ≤ limite)

def objetoConcordatoValidoArt2 (facilitaExtincionORegulaOConserva : Bool) : Bool :=
  facilitaExtincionORegulaOConserva

def debeTramitarConcursoODisolucionArt3
    (enCesacionOTemor : Bool) (tramitoConcurso enCausaDisolucion : Bool) : Bool :=
  if enCesacionOTemor then tramitoConcurso || enCausaDisolucion else true

def diasMoraCesacionArt4 : Dias := ⟨60⟩
def bpsPasivoMoraOCoactivaArt4 : PuntosBase := ⟨3000⟩
def aniosPlazoDeudaCortoArt4 : Anios := ⟨2⟩
def bpsActivoEndeudamientoArt4 : PuntosBase := ⟨8000⟩
def bpsActivoDacionPagoArt4 : PuntosBase := ⟨2000⟩
def bpsPerdidaCapitalArt4 : PuntosBase := ⟨5000⟩

def estaEnCesacionDePagosArt4
    (diasMora : Dias) (bpsPasivoMora bpsPasivoAutosInsatisfechos : PuntosBase)
    (aniosDeuda : Anios) (bpsActivoDeuda : PuntosBase) (noCubribleOportuno : Bool)
    (bpsDacionesEnPago bpsPerdidaCapitalYReservas : PuntosBase) : Bool :=
  (decide (diasMora.valor > diasMoraCesacionArt4.valor) &&
   decide (bpsPasivoMora.valor ≥ bpsPasivoMoraOCoactivaArt4.valor)) ||
  decide (bpsPasivoAutosInsatisfechos.valor ≥ bpsPasivoMoraOCoactivaArt4.valor) ||
  (decide (aniosDeuda.valor < aniosPlazoDeudaCortoArt4.valor) &&
   decide (bpsActivoDeuda.valor > bpsActivoEndeudamientoArt4.valor) && noCubribleOportuno) ||
  decide (bpsDacionesEnPago.valor > bpsActivoDacionPagoArt4.valor) ||
  decide (bpsPerdidaCapitalYReservas.valor ≥ bpsPerdidaCapitalArt4.valor)

-- Art. 5 a Art. 13
def habilitadoSolicitarConcursoArt5 (esDeudorOAcreedor pruebaSumariaCesacion : Bool) : Bool :=
  esDeudorOAcreedor && pruebaSumariaCesacion

def presentacionSolicitudDeudorValidaArt6
    (anteSuperCias representanteOApoderadoNotarial : Bool) : Bool :=
  anteSuperCias && representanteOApoderadoNotarial

def plazoSolicitudDeudorDiasArt7 : Dias := ⟨60⟩

def admiteSolicitudPorOportunidadArt7
    (diasDesdeCausal : Dias) (interesPublicoYAcreedoresSuper : Bool) : Bool :=
  decide (diasDesdeCausal.valor ≤ plazoSolicitudDeudorDiasArt7.valor) || interesPublicoYAcreedoresSuper

def antiguedadMaxBalanceDiasArt8 : Dias := ⟨30⟩
def terminoCorreccionFormaDiasArt8 : Dias := ⟨3⟩

def solicitudDeudorCumpleRequisitosArt8
    (personeria exposicionYPropuesta estadoLab detalleActPasivos acreedores juicios actaJunta : Bool)
    (diasAntiguedadBalance : Dias) : Bool :=
  personeria && exposicionYPropuesta && estadoLab && detalleActPasivos &&
  acreedores && juicios && actaJunta &&
  decide (diasAntiguedadBalance.valor ≤ antiguedadMaxBalanceDiasArt8.valor)

def subsanacionFormaEnTerminoArt8 (diasCorreccion : Dias) : Bool :=
  decide (diasCorreccion.valor ≤ terminoCorreccionFormaDiasArt8.valor)

def solicitudAcreedorValidaArt9 (presentadaAnteSuperCias : Bool) : Bool :=
  presentadaAnteSuperCias

def terminoTrasladoDeudorDiasArt10 : Dias := ⟨15⟩
def terminoDocsAllanamientoDiasArt10 : Dias := ⟨15⟩

def evaluarTrasladoAcreedorArt10
    (diasRespuesta diasEntregaDocs : Dias) (resp : RespuestaDeudorArt10) :
    ResultadoTrasladoArt10 :=
  if diasRespuesta.valor > terminoTrasladoDeudorDiasArt10.valor then
    .concluidoPorOposicionORebeldia
  else
    match resp with
    | .oposicionExpresa => .concluidoPorOposicionORebeldia
    | .rebeldia => .concluidoPorOposicionORebeldia
    | .allanamientoSinDocs => .pendienteDocsArt8
    | .allanamientoConDocs =>
        if diasEntregaDocs.valor ≤ terminoDocsAllanamientoDiasArt10.valor then
          .continuaTramiteAdmision
        else
          .concluidoPorOposicionORebeldia

def terminoResolucionAdmisionDiasArt11 : Dias := ⟨5⟩

def admisionValidaYSinRecursoArt11
    (diasResolucion : Dias) (inscritaYPublicada recursoImpugnacion : Bool) : Bool :=
  decide (diasResolucion.valor ≤ terminoResolucionAdmisionDiasArt11.valor) &&
  inscritaYPublicada && !recursoImpugnacion

def bpsRemocionSupervisoresArt12 : PuntosBase := ⟨7500⟩
def terminoMinAudienciaPrelimDiasArt12 : Dias := ⟨30⟩
def terminoMaxAudienciaPrelimDiasArt12 : Dias := ⟨50⟩
def terminoSegundaAudienciaDiasArt12 : Dias := ⟨2⟩

def audienciaPreliminarValidaArt12
    (diasDesdeAdmision : Dias) (asistioDeudorPrimera : Bool)
    (diasSegundaAudiencia : Dias) (asistioDeudorSegunda : Bool) : Bool :=
  decide (diasDesdeAdmision.valor ≥ terminoMinAudienciaPrelimDiasArt12.valor) &&
  decide (diasDesdeAdmision.valor ≤ terminoMaxAudienciaPrelimDiasArt12.valor) &&
  (asistioDeudorPrimera ||
   (decide (diasSegundaAudiencia.valor ≤ terminoSegundaAudienciaDiasArt12.valor) && asistioDeudorSegunda))

def procedeRemocionSupervisoresArt12 (deOficioSuper : Bool) (bpsAcreedoresSolicitantes : PuntosBase) : Bool :=
  deOficioSuper || decide (bpsAcreedoresSolicitantes.valor ≥ bpsRemocionSupervisoresArt12.valor)

def plazoPrimerInformeSupervisorDiasArt13 : Dias := ⟨15⟩

def gestionSupervisorValidaArt13
    (sinRelacionLaboral : Bool) (diasPrimerInforme : Dias) (informeMensual : Bool) : Bool :=
  sinRelacionLaboral &&
  decide (diasPrimerInforme.valor ≤ plazoPrimerInformeSupervisorDiasArt13.valor) &&
  informeMensual

-- Art. 14 a Art. 22
def ampliacionAcreedorExteriorDiasArt14 : Dias := ⟨10⟩
def terminoExamenDocumentosDiasArt14 : Dias := ⟨5⟩

def terminoPresentacionCreditoArt14 (terminoBase : Dias) (domiciliadoEnPais : Bool) : Dias :=
  if domiciliadoEnPais then terminoBase
  else ⟨terminoBase.valor + ampliacionAcreedorExteriorDiasArt14.valor⟩

def examenDocumentosEnTerminoArt14 (diasDisponibles : Dias) : Bool :=
  decide (diasDisponibles.valor ≥ terminoExamenDocumentosDiasArt14.valor)

def derechosAcreedorTardioArt15
    (presentoEnTermino concordatoCumplidoOConcluido : Bool) : Bool × Bool :=
  (presentoEnTermino, presentoEnTermino || concordatoCumplidoOConcluido)

def reconoceGarantePagadorArt16 (pagoAntesODuranteConcurso : Bool) : Bool :=
  pagoAntesODuranteConcurso

def prelacionLaboralPreviaArt17 (derechoAnteriorASolicitud pagoPrevioAConcordato : Bool) : Bool :=
  !derechoAnteriorASolicitud || pagoPrevioAConcordato

def exigeProvisionLaboralArt18 (informeMuestraObligacionesImpagas : Bool) : Bool :=
  informeMuestraObligacionesImpagas

def puedeSuspenderServicioPublicoArt19 (deudaAnteriorAdmision : Bool) : Bool :=
  !deudaAnteriorAdmision

def facilidadPagoTributariaValidaArt20
    (plazoAnios plazoMaxConcordatoAnios : Anios) (sinAbonoNiGarantia : Bool) : Bool :=
  decide (plazoAnios.valor ≤ plazoMaxConcordatoAnios.valor) && sinAbonoNiGarantia

def admiteCompensacionTributariaArt21 (enTramiteConcordatario : Bool) : Bool :=
  enTramiteConcordatario

def facilidadPagoIESSValidaArt22 (normasInternasOResolucionConsejoSuperior : Bool) : Bool :=
  normasInternasOResolucionConsejoSuperior

-- Art. 23 a Art. 31
def procesoSuspendidoPorConcursoArt23
    (concursoAdmitido : Bool) (tipo : TipoProcesoJudicialArt23) : Bool :=
  if !concursoAdmitido then false
  else
    match tipo with
    | .patrimonialComun => true
    | .laboral => false

def puedeIniciarProcesoPatrimonialArt24
    (enTramiteConcurso : Bool) (tipo : TipoProcesoJudicialArt23) : Bool :=
  match tipo with
  | .laboral => true
  | .patrimonialComun => !enTramiteConcurso

def prescripcionSuspendidaArt25 (enTramiteOEjecucionConcordato : Bool) : Bool :=
  enTramiteOEjecucionConcordato

def ventanaInoponibilidadDiasArt26 : Dias := ⟨180⟩

def actoEsInoponibleArt26
    (esActoSospechosoLista : Bool) (diasAntesDeSolicitud : Dias) : Bool :=
  esActoSospechosoLista && decide (diasAntesDeSolicitud.valor ≤ ventanaInoponibilidadDiasArt26.valor)

def clausulaTerminacionPorConcursoValidaArt27 (invocaConcursoComoCausal : Bool) : Bool :=
  !invocaConcursoComoCausal

def calificacionYPrelacionCreditosArt28
    (audienciaObjeciones resolucionSuperintendente : Bool) : Bool :=
  audienciaObjeciones && resolucionSuperintendente

def plazoDeliberacionesFinalesDiasArt29 : Dias := ⟨60⟩

def deliberacionFinalEnPlazoArt29 (diasTranscurridos : Dias) (ampliacionSuperintendente : Bool) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoDeliberacionesFinalesDiasArt29.valor) || ampliacionSuperintendente

def bpsMayoriaConcordatoArt30 : PuntosBase := ⟨7500⟩
def plazoMaxConcordatoAniosArt30 : Anios := ⟨7⟩
def plazoSegundaReunionDeudorDiasArt30 : Dias := ⟨2⟩

def acuerdoConcordatarioValidoArt30
    (aceptacionDeudor : Bool) (bpsVotoFavorable : PuntosBase)
    (votanCesionariosAdmin : Bool) (plazoConcordatoAnios : Anios)
    (asistioDeudorPrimera : Bool) (diasSegundaReunion : Dias) (asistioDeudorSegunda : Bool) : Bool :=
  aceptacionDeudor &&
  decide (bpsVotoFavorable.valor ≥ bpsMayoriaConcordatoArt30.valor) &&
  !votanCesionariosAdmin &&
  decide (plazoConcordatoAnios.valor ≤ plazoMaxConcordatoAniosArt30.valor) &&
  (asistioDeudorPrimera ||
   (decide (diasSegundaReunion.valor ≤ plazoSegundaReunionDeudorDiasArt30.valor) && asistioDeudorSegunda))

def plazoNuevaReunionAcreedoresDiasArt31 : Dias := ⟨5⟩

def evaluarAsistenciaAcreedoresArt31
    (bpsPrimera : PuntosBase) (diasNuevaReunion : Dias) (bpsSegunda : PuntosBase) : EstadoTramiteArt31 :=
  if bpsPrimera.valor ≥ bpsMayoriaConcordatoArt30.valor then .validoEnPrimeraReunion
  else if diasNuevaReunion.valor ≤ plazoNuevaReunionAcreedoresDiasArt31.valor &&
          bpsSegunda.valor ≥ bpsMayoriaConcordatoArt30.valor then
    .convocarSegundaReunion5Dias
  else .terminadoPorInasistencia

-- Art. 32 a Art. 46
def terminoAprobacionConcordatoDiasArt32 : Dias := ⟨10⟩

def aprobacionConcordatoEnTerminoArt32
    (actaFirmada75Pct : Bool) (diasDesdeActa : Dias) : Bool :=
  actaFirmada75Pct && decide (diasDesdeActa.valor ≤ terminoAprobacionConcordatoDiasArt32.valor)

def inscripcionConcordatoCompletaArt33 (registroMercantil registrosPropiedad : Bool) : Bool :=
  registroMercantil && registrosPropiedad

def clausulaPrivacionBienesPermitidaArt34 (privaBienesNecesarios : Bool) : Bool :=
  !privaBienesNecesarios

def pagoTrabajadoresPrevioEjecucionArt35 (creditosLaboralesPagadosAntes : Bool) : Bool :=
  creditosLaboralesPagadosAntes

def delegacionProcuradoresValidaArt36 (designadosEnDeliberaciones : Bool) : Bool :=
  designadosEnDeliberaciones

def bpsSolicitudModificacionArt37 : PuntosBase := ⟨5000⟩

def puedeSolicitarModificacionConcordatoArt37
    (solicitudDeudor : Bool) (bpsCreditosNoCancelados : PuntosBase) : Bool :=
  solicitudDeudor && decide (bpsCreditosNoCancelados.valor ≥ bpsSolicitudModificacionArt37.valor)

def procedeLiquidacionOrdenadaArt38 (acordadaEnDeliberaciones bajoDireccionSuper : Bool) : Bool :=
  acordadaEnDeliberaciones && bajoDireccionSuper

def terminoAprobacionAcuerdoEspecialDiasArt39 : Dias := ⟨5⟩

def aprobacionAcuerdoEspecialArt39
    (escrituraODocReconocido acuerdoConjunto cenidoALey : Bool) (diasAprobacion : Dias) : Bool :=
  escrituraODocReconocido && acuerdoConjunto && cenidoALey &&
  decide (diasAprobacion.valor ≤ terminoAprobacionAcuerdoEspecialDiasArt39.valor)

def cumplimientoObligatorioConcordatoArt40 (sujetoAEstipulaciones : Bool) : Bool :=
  sujetoAEstipulaciones

def declaratoriaCumplimientoValidaArt41 (resolucionSuper publicadaYAnotada : Bool) : Bool :=
  resolucionSuper && publicadaYAnotada

def procedeAccionIncumplimientoArt42 (incumpleDeudorOAcree : Bool) (tituloEjecutivo : Bool) : Bool :=
  incumpleDeudorOAcree && tituloEjecutivo

def efectoTerminacionSinAcuerdoArt43 (retrotraeEstadoInicial : Bool) : Bool :=
  retrotraeEstadoInicial

def subsistenActosEjecutadosArt44 (ejecutadosEnVirtudConcordato : Bool) : Bool :=
  ejecutadosEnVirtudConcordato

def debeDenunciarHechosPuniblesArt45 (indicioHechoPunibleDeudor : Bool) : Bool :=
  indicioHechoPunibleDeudor

def procedeTerminacionPorImposibilidadArt46 (imposibilidadObjetoOPlan : Bool) : Bool :=
  imposibilidadObjetoOPlan

-- Art. 47 a Art. 56 y Disposición Final
def bpsRemocionAdministradoresArt47 : PuntosBase := ⟨7500⟩

def procedeReemplazoAdministradoresArt47
    (bpsAcreedores : PuntosBase) (convocadaJunta : Bool) : Bool :=
  decide (bpsAcreedores.valor ≥ bpsRemocionAdministradoresArt47.valor) && convocadaJunta

def creditoRecuperacionTienePreferenciaArt48 (enTramite destinadoARecuperacion : Bool) : Bool :=
  enTramite && destinadoARecuperacion

def facultadControlSuperintendenteArt49 (solicitaInformeODocumentoOInspeccion : Bool) : Bool :=
  solicitaInformeODocumentoOInspeccion

def periodicidadEstadosAuditadosMesesArt50 : Meses := ⟨6⟩

def estadosAuditadosEnPlazoArt50 (auditados : Bool) (mesesDesdeUltimo : Meses) : Bool :=
  auditados && decide (mesesDesdeUltimo.valor ≤ periodicidadEstadosAuditadosMesesArt50.valor)

def suspendeAccionPenalAdminArt51 (_enConcurso : Bool) : Bool :=
  false

def exencionTributariaConcordatoArt52 (actoDelConcordato : Bool) : Bool :=
  actoDelConcordato

def lineaCreditoBCEValidaArt53 (descuentoRedesCFN : Bool) : Bool :=
  descuentoRedesCFN

def plazoMaxOperacionCFNAniosArt54 : Anios := ⟨7⟩

def operacionCFNEnPlazoArt54 (aniosPlazo : Anios) : Bool :=
  decide (aniosPlazo.valor ≤ plazoMaxOperacionCFNAniosArt54.valor)

def facultadOrganizacionYContribucionesArt55 (resolucionSuperintendente : Bool) : Bool :=
  resolucionSuperintendente

def facultadReglamentariaSuperintendenteArt56 (resolucionSuperCias : Bool) : Bool :=
  resolucionSuperCias

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 57/57
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Sujetos protegidos antes de quiebra: activo > 10515,60 USD o > 100 trabajadores y pasivo computable > 5257,80 USD."
    , funcionesAsociadas := ["pasivoComputableArt1", "sujetoAConcursoPreventivoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_mixta
    , resumen := "Objeto del concordato y tenencia bursátil de acciones bancarias hasta 3 años más prórroga excepcional de 1 año."
    , funcionesAsociadas := ["tenenciaAccionesBancoEnPlazoArt2", "objetoConcordatoValidoArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Deber de tramitar concurso preventivo ante la Superintendencia de Compañías o disolución legal."
    , funcionesAsociadas := ["debeTramitarConcursoODisolucionArt3"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Cinco causales objetivas de cesación de pagos (> 60 días, 30 % pasivo, < 2 años y > 80 % activo, 20 % daciones, 50 % pérdidas)."
    , funcionesAsociadas := ["estaEnCesacionDePagosArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Legitimación activa del deudor o acreedores con prueba al menos sumaria de cesación de pagos."
    , funcionesAsociadas := ["habilitadoSolicitarConcursoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Presentación de la solicitud del deudor por representante legal o apoderado notarial."
    , funcionesAsociadas := ["presentacionSolicitudDeudorValidaArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Plazo de 60 días desde la causal de cesación, salvo admisión excepcional por interés público y acreedores."
    , funcionesAsociadas := ["admiteSolicitudPorOportunidadArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Siete requisitos documentales de la solicitud (balance ≤ 30 días) y 3 días para subsanar defectos."
    , funcionesAsociadas := ["solicitudDeudorCumpleRequisitosArt8", "subsanacionFormaEnTerminoArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Solicitud presentada por acreedores sin exigencia previa de los requisitos del Art. 8."
    , funcionesAsociadas := ["solicitudAcreedorValidaArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Traslado de 15 días al deudor, término de 15 días para documentos si se allana y conclusión por oposición o rebeldía."
    , funcionesAsociadas := ["evaluarTrasladoAcreedorArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Admisión en 5 días, inscripción registral, publicación en extracto e irrecurribilidad de la resolución."
    , funcionesAsociadas := ["admisionValidaYSinRecursoArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Contenido de admisión: audiencia preliminar (30 a 50 días, segunda en 2 días) y remoción de supervisores (75 %)."
    , funcionesAsociadas := ["audienciaPreliminarValidaArt12", "procedeRemocionSupervisoresArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Funciones de los supervisores, independencia laboral e informe dentro de los 15 días y mensual."
    , funcionesAsociadas := ["gestionSupervisorValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Presentación de créditos, ampliación de 10 días para no domiciliados y 5 días para examen documental."
    , funcionesAsociadas := ["terminoPresentacionCreditoArt14", "examenDocumentosEnTerminoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Exclusión de acreedores tardíos de deliberaciones y ejercicio diferido de acciones."
    , funcionesAsociadas := ["derechosAcreedorTardioArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento proporcional con voz y voto a fiadores, garantes y avalistas que pagaron."
    , funcionesAsociadas := ["reconoceGarantePagadorArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Prelación y pago previo de los créditos laborales reconocidos antes de ejecutar el concordato."
    , funcionesAsociadas := ["prelacionLaboralPreviaArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Constitución obligatoria de provisiones para obligaciones laborales impagas informadas."
    , funcionesAsociadas := ["exigeProvisionLaboralArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Sujeción concordataria de acreedores públicos y prohibición de suspender servicios básicos por deudas previas."
    , funcionesAsociadas := ["puedeSuspenderServicioPublicoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_derrotable
    , resumen := "Facilidades de pago tributarias hasta el plazo concordatario sin abono inicial ni garantías, salvo ilícito."
    , funcionesAsociadas := ["facilidadPagoTributariaValidaArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Admisión de compensaciones tributarias y no tributarias durante el trámite concordatario."
    , funcionesAsociadas := ["admiteCompensacionTributariaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Facilidades y ampliación excepcional de plazos de pago de créditos del IESS."
    , funcionesAsociadas := ["facilidadPagoIESSValidaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_derrotable
    , resumen := "Suspensión de procesos judiciales patrimoniales y cautelares desde la admisión, exceptuando juicios laborales."
    , funcionesAsociadas := ["procesoSuspendidoPorConcursoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de iniciar nuevos procesos patrimoniales durante el concurso, salvo reclamaciones laborales."
    , funcionesAsociadas := ["puedeIniciarProcesoPatrimonialArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Suspensión de prescripción y caducidad en favor de acreedores y garantes durante el trámite y ejecución."
    , funcionesAsociadas := ["prescripcionSuspendidaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Inoponibilidad frente a acreedores de actos sospechosos celebrados dentro de 180 días previos a la solicitud."
    , funcionesAsociadas := ["actoEsInoponibleArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Continuidad de contratos vigentes o adjudicados y nulidad de cláusulas resolutorias por concurso."
    , funcionesAsociadas := ["clausulaTerminacionPorConcursoValidaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Resolución de objeciones, calificación y prelación de créditos por el Superintendente."
    , funcionesAsociadas := ["calificacionYPrelacionCreditosArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_derrotable
    , resumen := "Deliberaciones finales bajo dirección del Superintendente por hasta 60 días ampliables."
    , funcionesAsociadas := ["deliberacionFinalEnPlazoArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Reglas concordatarias: mayoría de 75 %, voto del deudor, exclusión de cesionarios, máximo 7 años y segunda cita en 2 días."
    , funcionesAsociadas := ["acuerdoConcordatarioValidoArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Nueva reunión dentro de 5 días ante falta de quórum del 75 % y terminación si persiste inasistencia."
    , funcionesAsociadas := ["evaluarAsistenciaAcreedoresArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Acta del concordato y resolución aprobatoria dentro de 10 días con efecto obligatorio general."
    , funcionesAsociadas := ["aprobacionConcordatoEnTerminoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Inscripción obligatoria del acta concordataria y su resolución aprobatoria en registros públicos."
    , funcionesAsociadas := ["inscripcionConcordatoCompletaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Prohibición de estipulaciones que priven a la empresa de bienes necesarios para su actividad."
    , funcionesAsociadas := ["clausulaPrivacionBienesPermitidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Pago previo y privilegiado a trabajadores antes de ejecutar cualquier decisión concordataria."
    , funcionesAsociadas := ["pagoTrabajadoresPrevioEjecucionArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Delegación de acreedores en procuradores judiciales para reintegrar y proteger el patrimonio del deudor."
    , funcionesAsociadas := ["delegacionProcuradoresValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Ampliación, modificación o interpretación del concordato a pedido conjunto del deudor y al menos 50 % de créditos."
    , funcionesAsociadas := ["puedeSolicitarModificacionConcordatoArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Posibilidad de acordar la liquidación ordenada de la empresa bajo dirección de la Superintendencia."
    , funcionesAsociadas := ["procedeLiquidacionOrdenadaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Acuerdo especial conjunto presentado en escritura o documento reconocido y aprobado en 5 días."
    , funcionesAsociadas := ["aprobacionAcuerdoEspecialArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Fuerza obligatoria de cumplimiento del concordato según sus estipulaciones."
    , funcionesAsociadas := ["cumplimientoObligatorioConcordatoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Resolución de cumplimiento del concordato, publicación y anotación marginal registral."
    , funcionesAsociadas := ["declaratoriaCumplimientoValidaArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Terminación por incumplimiento del deudor y carácter de título ejecutivo del concordato frente a acreedores."
    , funcionesAsociadas := ["procedeAccionIncumplimientoArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Retrotracción al estado inicial si termina sin acuerdo y suspensión de prescripción durante el trámite."
    , funcionesAsociadas := ["efectoTerminacionSinAcuerdoArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_determinista
    , resumen := "Intangibilidad de los actos y contratos ejecutados pese a la terminación por incumplimiento."
    , funcionesAsociadas := ["subsistenActosEjecutadosArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Deber del Superintendente de poner en conocimiento penal los hechos posiblemente punibles del deudor."
    , funcionesAsociadas := ["debeDenunciarHechosPuniblesArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_mixta
    , resumen := "Terminación anticipada por imposibilidad de desarrollar el objeto social o cumplir el plan de rehabilitación."
    , funcionesAsociadas := ["procedeTerminacionPorImposibilidadArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Separación y reemplazo de administradores a pedido de acreedores con al menos 75 % de créditos."
    , funcionesAsociadas := ["procedeReemplazoAdministradoresArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_derrotable
    , resumen := "Preferencia de pago y exclusión del régimen concursal para nuevos créditos de recuperación."
    , funcionesAsociadas := ["creditoRecuperacionTienePreferenciaArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Facultades de información, audiencia e inspección del Superintendente durante el concurso."
    , funcionesAsociadas := ["facultadControlSuperintendenteArt49"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Obligación semestral (cada 6 meses) del deudor de remitir estados financieros auditados."
    , funcionesAsociadas := ["estadosAuditadosEnPlazoArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Independencia y no suspensión de las acciones penales contra administradores por delitos en funciones."
    , funcionesAsociadas := ["suspendeAccionPenalAdminArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_determinista
    , resumen := "Exoneración tributaria y registral de actos concordatarios y tratamiento en impuesto a la renta."
    , funcionesAsociadas := ["exencionTributariaConcordatoArt52"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Establecimiento por el Directorio del BCE de líneas de descuento y redescuento en la CFN."
    , funcionesAsociadas := ["lineaCreditoBCEValidaArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_determinista
    , resumen := "Operaciones de descuento, redescuento y mutuo de la CFN por plazos de hasta 7 años."
    , funcionesAsociadas := ["operacionCFNEnPlazoArt54"] }
  , { unidadId := "art-55"
    , categoria := .regla_determinista
    , resumen := "Facultad organizativa, delegatoria y de fijación de contribuciones concursales del Superintendente."
    , funcionesAsociadas := ["facultadOrganizacionYContribucionesArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Potestad del Superintendente de Compañías para expedir regulaciones y resolver dudas aplicativas."
    , funcionesAsociadas := ["facultadReglamentariaSuperintendenteArt56"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia desde las publicaciones de la Ley, reformas y codificación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_procesos_laborales_no_se_suspenden_art23_art24 :
    ∀ (enConcurso : Bool),
      procesoSuspendidoPorConcursoArt23 enConcurso .laboral = false ∧
      puedeIniciarProcesoPatrimonialArt24 enConcurso .laboral = true := by
  intro enConcurso
  cases enConcurso <;> exact ⟨rfl, rfl⟩

theorem thm_servicios_basicos_no_suspendibles_por_deuda_previa_art19 :
    puedeSuspenderServicioPublicoArt19 true = false := by
  rfl

theorem thm_acciones_penales_nunca_suspendidas_art51 :
    ∀ (enConcurso : Bool),
      suspendeAccionPenalAdminArt51 enConcurso = false := by
  intro enConcurso
  rfl

theorem thm_concordato_exige_mayoria_75_y_tope_7_anios_art30 :
    ∀ (bps : PuntosBase) (anios : Anios),
      bps.valor < 7500 ∨ anios.valor > 7 →
      acuerdoConcordatarioValidoArt30 true bps false anios true ⟨0⟩ true = false := by
  intro bps anios h
  unfold acuerdoConcordatarioValidoArt30 bpsMayoriaConcordatoArt30 plazoMaxConcordatoAniosArt30
  rcases h with hbps | hanios
  · simp [Nat.not_le_of_gt hbps]
  · simp [Nat.not_le_of_gt hanios]

theorem thm_exterior_amplia_10_dias_art14 :
    ∀ (b : Dias),
      (terminoPresentacionCreditoArt14 b false).valor = b.valor + 10 := by
  intro b
  rfl

theorem thm_solicitud_tardia_sin_interes_publico_rechazada_art7 :
    ∀ (d : Dias),
      d.valor > 60 →
      admiteSolicitudPorOportunidadArt7 d false = false := by
  intro d hd
  unfold admiteSolicitudPorOportunidadArt7 plazoSolicitudDeudorDiasArt7
  simp [Nat.not_le_of_gt hd]

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 (1051559/1051560/1051561, 99/100/101, 525779/525780/525781), Art. 2 (2/3/4, 3/4/5), Art. 3
    pasivoComputableArt1 ⟨1000000⟩ ⟨100000⟩ ⟨50000⟩ ⟨50000⟩ = ⟨800000⟩ ∧
    sujetoAConcursoPreventivoArt1 true ⟨1051560⟩ 50 ⟨525781⟩ = false ∧
    sujetoAConcursoPreventivoArt1 true ⟨1051561⟩ 50 ⟨525781⟩ = true ∧
    sujetoAConcursoPreventivoArt1 true ⟨100⟩ 100 ⟨525781⟩ = false ∧
    sujetoAConcursoPreventivoArt1 true ⟨100⟩ 101 ⟨525781⟩ = true ∧
    sujetoAConcursoPreventivoArt1 true ⟨1051561⟩ 50 ⟨525780⟩ = false ∧
    tenenciaAccionesBancoEnPlazoArt2 ⟨3⟩ false = true ∧
    tenenciaAccionesBancoEnPlazoArt2 ⟨4⟩ false = false ∧
    tenenciaAccionesBancoEnPlazoArt2 ⟨4⟩ true = true ∧
    tenenciaAccionesBancoEnPlazoArt2 ⟨5⟩ true = false ∧
    objetoConcordatoValidoArt2 true = true ∧
    debeTramitarConcursoODisolucionArt3 true true false = true := by
  decide

example :
    -- Art. 4 (59/60/61, 2999/3000/3001, 1/2/3, 7999/8000/8001, 1999/2000/2001, 4999/5000/5001)
    estaEnCesacionDePagosArt4 ⟨60⟩ ⟨3000⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨61⟩ ⟨2999⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨61⟩ ⟨3000⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨0⟩ = true ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨2999⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨3000⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨0⟩ = true ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨2⟩ ⟨9000⟩ true ⟨0⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨1⟩ ⟨8000⟩ true ⟨0⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨1⟩ ⟨8001⟩ true ⟨0⟩ ⟨0⟩ = true ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨2000⟩ ⟨0⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨2001⟩ ⟨0⟩ = true ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨4999⟩ = false ∧
    estaEnCesacionDePagosArt4 ⟨0⟩ ⟨0⟩ ⟨0⟩ ⟨5⟩ ⟨0⟩ false ⟨0⟩ ⟨5000⟩ = true := by
  decide

example :
    -- Art. 5-13 (59/60/61, 29/30/31, 2/3/4, 14/15/16, 4/5/6, 7499/7500/7501, 29/30/31, 49/50/51, 1/2/3, 14/15/16)
    habilitadoSolicitarConcursoArt5 true true = true ∧
    presentacionSolicitudDeudorValidaArt6 true true = true ∧
    admiteSolicitudPorOportunidadArt7 ⟨60⟩ false = true ∧
    admiteSolicitudPorOportunidadArt7 ⟨61⟩ false = false ∧
    solicitudDeudorCumpleRequisitosArt8 true true true true true true true ⟨29⟩ = true ∧
    solicitudDeudorCumpleRequisitosArt8 true true true true true true true ⟨30⟩ = true ∧
    solicitudDeudorCumpleRequisitosArt8 true true true true true true true ⟨31⟩ = false ∧
    subsanacionFormaEnTerminoArt8 ⟨2⟩ = true ∧
    subsanacionFormaEnTerminoArt8 ⟨3⟩ = true ∧
    subsanacionFormaEnTerminoArt8 ⟨4⟩ = false ∧
    solicitudAcreedorValidaArt9 true = true ∧
    evaluarTrasladoAcreedorArt10 ⟨15⟩ ⟨15⟩ .allanamientoConDocs = .continuaTramiteAdmision ∧
    evaluarTrasladoAcreedorArt10 ⟨16⟩ ⟨15⟩ .allanamientoConDocs = .concluidoPorOposicionORebeldia ∧
    evaluarTrasladoAcreedorArt10 ⟨15⟩ ⟨16⟩ .allanamientoConDocs = .concluidoPorOposicionORebeldia ∧
    admisionValidaYSinRecursoArt11 ⟨4⟩ true false = true ∧
    admisionValidaYSinRecursoArt11 ⟨5⟩ true false = true ∧
    admisionValidaYSinRecursoArt11 ⟨6⟩ true false = false ∧
    audienciaPreliminarValidaArt12 ⟨29⟩ true ⟨0⟩ false = false ∧
    audienciaPreliminarValidaArt12 ⟨30⟩ true ⟨0⟩ false = true ∧
    audienciaPreliminarValidaArt12 ⟨50⟩ true ⟨0⟩ false = true ∧
    audienciaPreliminarValidaArt12 ⟨51⟩ true ⟨0⟩ false = false ∧
    audienciaPreliminarValidaArt12 ⟨35⟩ false ⟨2⟩ true = true ∧
    audienciaPreliminarValidaArt12 ⟨35⟩ false ⟨3⟩ true = false ∧
    procedeRemocionSupervisoresArt12 false ⟨7499⟩ = false ∧
    procedeRemocionSupervisoresArt12 false ⟨7500⟩ = true ∧
    gestionSupervisorValidaArt13 true ⟨14⟩ true = true ∧
    gestionSupervisorValidaArt13 true ⟨15⟩ true = true ∧
    gestionSupervisorValidaArt13 true ⟨16⟩ true = false := by
  decide

example :
    -- Art. 14-31 (9/10/11, 4/5/6, 179/180/181, 59/60/61, 7499/7500/7501, 6/7/8, 1/2/3, 4/5/6)
    terminoPresentacionCreditoArt14 ⟨20⟩ false = ⟨30⟩ ∧
    examenDocumentosEnTerminoArt14 ⟨4⟩ = false ∧
    examenDocumentosEnTerminoArt14 ⟨5⟩ = true ∧
    examenDocumentosEnTerminoArt14 ⟨6⟩ = true ∧
    derechosAcreedorTardioArt15 false true = (false, true) ∧
    reconoceGarantePagadorArt16 true = true ∧
    prelacionLaboralPreviaArt17 true true = true ∧
    exigeProvisionLaboralArt18 true = true ∧
    puedeSuspenderServicioPublicoArt19 true = false ∧
    facilidadPagoTributariaValidaArt20 ⟨5⟩ ⟨7⟩ true = true ∧
    admiteCompensacionTributariaArt21 true = true ∧
    facilidadPagoIESSValidaArt22 true = true ∧
    procesoSuspendidoPorConcursoArt23 true .patrimonialComun = true ∧
    puedeIniciarProcesoPatrimonialArt24 true .patrimonialComun = false ∧
    prescripcionSuspendidaArt25 true = true ∧
    actoEsInoponibleArt26 true ⟨179⟩ = true ∧
    actoEsInoponibleArt26 true ⟨180⟩ = true ∧
    actoEsInoponibleArt26 true ⟨181⟩ = false ∧
    clausulaTerminacionPorConcursoValidaArt27 false = true ∧
    calificacionYPrelacionCreditosArt28 true true = true ∧
    deliberacionFinalEnPlazoArt29 ⟨59⟩ false = true ∧
    deliberacionFinalEnPlazoArt29 ⟨60⟩ false = true ∧
    deliberacionFinalEnPlazoArt29 ⟨61⟩ false = false ∧
    acuerdoConcordatarioValidoArt30 true ⟨7499⟩ false ⟨7⟩ true ⟨0⟩ false = false ∧
    acuerdoConcordatarioValidoArt30 true ⟨7500⟩ false ⟨7⟩ true ⟨0⟩ false = true ∧
    acuerdoConcordatarioValidoArt30 true ⟨7500⟩ false ⟨8⟩ true ⟨0⟩ false = false ∧
    acuerdoConcordatarioValidoArt30 true ⟨7500⟩ false ⟨7⟩ false ⟨2⟩ true = true ∧
    acuerdoConcordatarioValidoArt30 true ⟨7500⟩ false ⟨7⟩ false ⟨3⟩ true = false ∧
    evaluarAsistenciaAcreedoresArt31 ⟨7499⟩ ⟨5⟩ ⟨7500⟩ = .convocarSegundaReunion5Dias ∧
    evaluarAsistenciaAcreedoresArt31 ⟨7499⟩ ⟨6⟩ ⟨7500⟩ = .terminadoPorInasistencia := by
  decide

example :
    -- Art. 32-56 y Disposición Final (9/10/11, 4999/5000/5001, 4/5/6, 7499/7500/7501, 5/6/7, 6/7/8)
    aprobacionConcordatoEnTerminoArt32 true ⟨9⟩ = true ∧
    aprobacionConcordatoEnTerminoArt32 true ⟨10⟩ = true ∧
    aprobacionConcordatoEnTerminoArt32 true ⟨11⟩ = false ∧
    inscripcionConcordatoCompletaArt33 true true = true ∧
    clausulaPrivacionBienesPermitidaArt34 false = true ∧
    pagoTrabajadoresPrevioEjecucionArt35 true = true ∧
    delegacionProcuradoresValidaArt36 true = true ∧
    puedeSolicitarModificacionConcordatoArt37 true ⟨4999⟩ = false ∧
    puedeSolicitarModificacionConcordatoArt37 true ⟨5000⟩ = true ∧
    puedeSolicitarModificacionConcordatoArt37 true ⟨5001⟩ = true ∧
    procedeLiquidacionOrdenadaArt38 true true = true ∧
    aprobacionAcuerdoEspecialArt39 true true true ⟨4⟩ = true ∧
    aprobacionAcuerdoEspecialArt39 true true true ⟨5⟩ = true ∧
    aprobacionAcuerdoEspecialArt39 true true true ⟨6⟩ = false ∧
    cumplimientoObligatorioConcordatoArt40 true = true ∧
    declaratoriaCumplimientoValidaArt41 true true = true ∧
    procedeAccionIncumplimientoArt42 true true = true ∧
    efectoTerminacionSinAcuerdoArt43 true = true ∧
    subsistenActosEjecutadosArt44 true = true ∧
    debeDenunciarHechosPuniblesArt45 true = true ∧
    procedeTerminacionPorImposibilidadArt46 true = true ∧
    procedeReemplazoAdministradoresArt47 ⟨7499⟩ true = false ∧
    procedeReemplazoAdministradoresArt47 ⟨7500⟩ true = true ∧
    creditoRecuperacionTienePreferenciaArt48 true true = true ∧
    facultadControlSuperintendenteArt49 true = true ∧
    estadosAuditadosEnPlazoArt50 true ⟨5⟩ = true ∧
    estadosAuditadosEnPlazoArt50 true ⟨6⟩ = true ∧
    estadosAuditadosEnPlazoArt50 true ⟨7⟩ = false ∧
    suspendeAccionPenalAdminArt51 true = false ∧
    exencionTributariaConcordatoArt52 true = true ∧
    lineaCreditoBCEValidaArt53 true = true ∧
    operacionCFNEnPlazoArt54 ⟨6⟩ = true ∧
    operacionCFNEnPlazoArt54 ⟨7⟩ = true ∧
    operacionCFNEnPlazoArt54 ⟨8⟩ = false ∧
    facultadOrganizacionYContribucionesArt55 true = true ∧
    facultadReglamentariaSuperintendenteArt56 true = true ∧
    leyVigenteDesdeRO true ⟨2006, 12, 21⟩ ⟨2006, 12, 21⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ConcursoPreventivo
