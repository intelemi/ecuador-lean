import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COGEP.Bloque02

Formalización granular integral de las 113 unidades del Bloque02 del
**Código Orgánico General de Procesos (COGEP)**
(`codigo-organico-general-de-procesos`):
- Libro II (Actividad Procesal, Títulos II–IV): actuaciones electrónicas (1 día para documentos
  físicos inviables), registro telemático, diligencias preparatorias (apelación diferida/suspensiva),
  providencias preventivas (audiencia 48h, impugnación retención 3d, caducidad 15d, propiedad
  intelectual), apremios (alimentos: 2 pensiones, audiencia 10d, apremio total 30d + 60d hasta
  180d, parcial 22h–06h / 8h por 30d; vigencia orden 30d) (Arts. 116–140).
- Libro III (Disposiciones Comunes a los Procesos, Título I Demanda y Contestación, Título II
  Prueba): requisitos y documentos de la demanda, cuantía (12 meses), contestación y reforma de
  excepciones (1d/3d/5d/10d), excepciones previas taxativas (10 causales), aclaración 3d,
  suspensión prueba de oficio 15d, abstención por parentesco (4to consanguinidad, 2do afinidad),
  testigos (notificación 3d), documentos (retiro 30d, gran volumen 15d/10d/5d), peritos
  (notificación 10d) e inspección judicial (Arts. 141–230, excl. 146 y 203).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COGEP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-general-de-procesos"
def codigoPadre : String := "COGEP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-116", "art-117", "art-118", "art-119", "art-120", "art-121", "art-122", "art-123"
  , "art-124", "art-125", "art-126", "art-127", "art-128", "art-129", "art-130", "art-131"
  , "art-132", "art-133", "art-134", "art-135", "art-136", "art-137", "art-138", "art-139"
  , "art-140", "art-141", "art-142", "art-143", "art-144", "art-145", "art-147", "art-148"
  , "art-149", "art-150", "art-151", "art-152", "art-153", "art-154", "art-155", "art-156"
  , "art-157", "art-158", "art-159", "art-160", "art-161", "art-162", "art-163", "art-164"
  , "art-165", "art-166", "art-167", "art-168", "art-169", "art-170", "art-171", "art-172"
  , "art-173", "art-174", "art-175", "art-176", "art-177", "art-178", "art-179", "art-180"
  , "art-181", "art-182", "art-183", "art-184", "art-185", "art-186", "art-187", "art-188"
  , "art-189", "art-190", "art-191", "art-192", "art-193", "art-194", "art-195", "art-196"
  , "art-197", "art-198", "art-199", "art-200", "art-201", "art-202", "art-204", "art-205"
  , "art-206", "art-207", "art-208", "art-209", "art-210", "art-211", "art-212", "art-213"
  , "art-214", "art-215", "art-216", "art-217", "art-218", "art-219", "art-220", "art-221"
  , "art-222", "art-223", "art-224", "art-225", "art-226", "art-227", "art-228", "art-229"
  , "art-230"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EfectoApelacionArt121 where
  | suspensivo
  | noSuspensivo
  | diferido
  deriving DecidableEq, Repr, BEq

inductive TipoDiligenciaPreparatoriaArt122 where
  | exhibicionCosaOTestamentoOLibros
  | exhibicionTitulosEviccion
  | reconocimientoDocumentoPrivado
  | nombramientoTutorOCurador
  | aperturaCajaSeguridadFinanciera
  | inspeccionPreparatoria
  | declaracionTestimonialUrgente
  | otraNaturalezaAnaloga
  deriving DecidableEq, Repr, BEq

inductive TipoApremioArt134 where
  | personal
  | real
  deriving DecidableEq, Repr, BEq

inductive ExcepcionPreviaArt153 where
  | incompetencia
  | incapacidadOFaltaPersoneria
  | faltaLegitimacionOLitisconsorcio
  | errorFormaInadecuacionOAcumulacion
  | litispendencia
  | prescripcion
  | caducidad
  | cosaJuzgada
  | transaccion
  | convenioArbitralOMediacion
  | otraNoPrevista
  deriving DecidableEq, Repr, BEq

inductive TipoHechoExentoArt163 where
  | controvertidoNoAdmitido
  | afirmadoYAdmitidoContraparte
  | imposible
  | notorioOPublicamenteEvidente
  | presuncionDeDerecho
  deriving DecidableEq, Repr, BEq

inductive ViaPruebaExtranjeroArt167 where
  | consularTelematica
  | exhortoOCartaRogatoria
  deriving DecidableEq, Repr, BEq

inductive MateriaCargaPruebaArt169 where
  | general
  | familiaAlimentosIngresos
  | ambientalInexistenciaDano
  | contenciosoAdministrativoOTributario
  deriving DecidableEq, Repr, BEq

inductive ModalidadDeclaracionArt177 where
  | oralConJuramentoYDefensor
  | nnaSinJuramentoConRepresentante
  | informeConJuramentoAltoFuncionario
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y reglas ejecutables puras
-- ============================================================================

def plazoPresentacionFisicaInviableDiasArt117 : Dias := ⟨1⟩
def plazoAudienciaProvidenciaPreventivaHorasArt127 : Horas := ⟨48⟩
def plazoImpugnacionRetencionDiasArt130 : Dias := ⟨3⟩
def plazoCaducidadProvidenciaPreventivaDiasArt133 : Dias := ⟨15⟩

def minPensionesIncumplidasApremioArt137 : Nat := 2
def plazoAudienciaApremioAlimentosDiasArt137 : Dias := ⟨10⟩
def apremioTotalInicialDiasArt137 : Dias := ⟨30⟩
def incrementoReincidenciaApremioDiasArt137 : Dias := ⟨60⟩
def apremioTotalMaximoDiasArt137 : Dias := ⟨180⟩
def apremioParcialDuracionDiasArt137 : Dias := ⟨30⟩
def horasDiariasApremioParcialArt137 : Horas := ⟨8⟩
def vigenciaOrdenApremioDiasArt139 : Dias := ⟨30⟩

def mesesAnioCuantiaArt144 : Nat := 12

def plazoNotifContestacionGeneralDiasArt151 : Dias := ⟨3⟩
def plazoNotifContestacionNinezDiasArt151 : Dias := ⟨1⟩
def plazoPruebaNuevaContestacionGeneralDiasArt151 : Dias := ⟨10⟩
def plazoPruebaNuevaContestacionNinezDiasArt151 : Dias := ⟨3⟩
def plazoPruebaNuevaReformaGeneralDiasArt151 : Dias := ⟨10⟩
def plazoPruebaNuevaReformaNinezDiasArt151 : Dias := ⟨5⟩
def plazoAclararContestacionDiasArt156 : Dias := ⟨3⟩

def plazoMaxSuspensionPruebaOficioDiasArt168 : Dias := ⟨15⟩
def maxGradoConsanguinidadAbstencionArt175 : Nat := 4
def maxGradoAfinidadAbstencionArt175 : Nat := 2
def anticipacionNotificacionTestigoDiasArt191 : Dias := ⟨3⟩
def plazoRetiroDocumentosFisicosDiasArt196 : Dias := ⟨30⟩

def anticipacionGranVolumenOrdinarioDiasArt204 : Dias := ⟨15⟩
def anticipacionGranVolumenUnicaDiasArt204 : Dias := ⟨10⟩
def anticipacionGranVolumenNinezDiasArt204 : Dias := ⟨5⟩
def anticipacionInformePericialDiasArt225 : Dias := ⟨10⟩

-- Libro II: Actos procesales electrónicos, diligencias preparatorias, preventivas y apremios

def actuacionPorMedioTecnologicoPermitidaArt116 (usaMedioTecnologicoValido : Bool) : Bool :=
  usaMedioTecnologicoValido

def presentacionDocumentosElectronicosArt117 (digitalizacionInviable : Bool)
    (diasDesdeEnvioElectronico : Dias) : Bool :=
  if digitalizacionInviable then
    decide (diasDesdeEnvioElectronico.valor ≤ plazoPresentacionFisicaInviableDiasArt117.valor)
  else true

def accesoCopiaRegistroOGrabacionArt118 (esReservado esGrabacionAudiencia esParte
    solicitaFisica acreditaNecesidadFisica : Bool) : Bool :=
  !esReservado &&
  (!esGrabacionAudiencia || esParte) &&
  (!solicitaFisica || acreditaNecesidadFisica)

def registroElectronicoValidoArt119 (razonElectronica mediosIdoneosFidedignos
    razonFinalAudienciaCompleta : Bool) : Bool :=
  razonElectronica && mediosIdoneosFidedignos && razonFinalAudienciaCompleta

def diligenciaPreparatoriaProcedenteArt120 (determinaLegitimacion anticipaPruebaUrgente
    conoceMismoJuzgador : Bool) : Bool :=
  (determinaLegitimacion || anticipaPruebaUrgente) && conoceMismoJuzgador

def efectoApelacionDiligenciaPreparatoriaArt121 (niegaDiligencia existeAgravio : Bool) :
    Option EfectoApelacionArt121 :=
  if niegaDiligencia then some .suspensivo
  else if existeAgravio then some .diferido
  else none

def diligenciaPreparatoriaTipificadaArt122 (_ : TipoDiligenciaPreparatoriaArt122)
    (solicitudFundamentada : Bool) : Bool :=
  solicitudFundamentada

def comparecenciaDiligenciaPreparatoriaArt123 (radicadoPorSorteo comparecePeticionario : Bool) : Bool :=
  radicadoPorSorteo && comparecePeticionario

def competenciaSecuestroORetencionArt124 (anteJuzgadorPrimeraInstancia : Bool) : Bool :=
  anteJuzgadorPrimeraInstancia

def procedeSecuestroORetencionArt125 (creditoProbado bienesInsuficientesORiesgo : Bool) : Bool :=
  creditoProbado && bienesInsuficientesORiesgo

def procedeProhibicionEnajenarInmuebleArt126 (esInmueble creditoProbado
    sinOtrosBienesSaneados : Bool) : Bool :=
  esInmueble && creditoProbado && sinOtrosBienesSaneados

def audienciaProvidenciaPreventivaEnTerminoArt127 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ plazoAudienciaProvidenciaPreventivaHorasArt127.valor)

def inscripcionSobreInmuebleSecuestradoArt129 (subsisteGravamenSecuestro
    esVentaRemateForzoso : Bool) : Bool :=
  !subsisteGravamenSecuestro || esVentaRemateForzoso

def impugnacionRetencionEnTerminoArt130 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoImpugnacionRetencionDiasArt130.valor)

def procedeArraigoArt131 (existeCredito esExtranjero tieneBienesRaicesSuficientes : Bool) : Bool :=
  existeCredito && esExtranjero && !tieneBienesRaicesSuficientes

def apelacionProvidenciaPreventivaEfectoArt132 (efecto : EfectoApelacionArt121) : Bool :=
  match efecto with
  | .noSuspensivo => true
  | .suspensivo => false
  | .diferido => false

def apremioPersonalAutorizadoArt135 (prevencionLegalPrevia autorizacionExpresaLey : Bool) : Bool :=
  prevencionLegalPrevia && autorizacionExpresaLey

def apremioEjecutableConPoliciaArt136 (constaIncumplimientoEnTermino
    providenciaCompletaNotificadaPolicia : Bool) : Bool :=
  constaIncumplimientoEnTermino && providenciaCompletaNotificadaPolicia

def diasMaximosApremioTotalArt137 (numReincidencias : Nat) : Dias :=
  ⟨min (apremioTotalInicialDiasArt137.valor + numReincidencias * incrementoReincidenciaApremioDiasArt137.valor)
       apremioTotalMaximoDiasArt137.valor⟩

def apremioAlimentosProcedenteArt137 (pensionesIncumplidas : Nat)
    (esSubsidiarioOGarante esDiscapacitadoOEnfermedadCatastrofica : Bool)
    (diasAudiencia diasParcial : Dias) (horasDiariasParcial : Horas) : Bool :=
  decide (pensionesIncumplidas ≥ minPensionesIncumplidasApremioArt137) &&
  !esSubsidiarioOGarante &&
  !esDiscapacitadoOEnfermedadCatastrofica &&
  decide (diasAudiencia.valor ≤ plazoAudienciaApremioAlimentosDiasArt137.valor) &&
  decide (diasParcial.valor ≤ apremioParcialDuracionDiasArt137.valor) &&
  decide (horasDiariasParcial.valor == horasDiariasApremioParcialArt137.valor)

def cesacionApremioArt138 (esPersonalOProhibicionSalida rindeGarantiaSuficiente
    pagoTotalConIntereses : Bool) : Bool :=
  if esPersonalOProhibicionSalida then rindeGarantiaSuficiente || pagoTotalConIntereses
  else pagoTotalConIntereses

def ordenApremioPersonalVigenteArt139 (conducidoAnteJuzgador obligacionCumplida : Bool)
    (diasDesdeEmision : Dias) : Bool :=
  !conducidoAnteJuzgador &&
  !obligacionCumplida &&
  decide (diasDesdeEmision.valor ≤ vigenciaOrdenApremioDiasArt139.valor)

def procedeApremioProvidenciaUrgenteArt140 (ordenPreviaJuzgador
    esDevolucionOProvidenciaUrgente : Bool) : Bool :=
  ordenPreviaJuzgador && esDevolucionOProvidenciaUrgente

-- Libro III Título I: Demanda y Contestación

def demandaCumpleRequisitosArt142 (designacionYDatosPartes hechosYFundamentos
    anuncioPrueba pretensionYCuantia procedimientoYFirmas : Bool) : Bool :=
  designacionYDatosPartes && hechosYFundamentos && anuncioPrueba &&
  pretensionYCuantia && procedimientoYFirmas

def valorProbatorioDocumentosDemandaArt143 (cumpleDocumentosExigidos : Bool) : Bool :=
  cumpleDocumentosExigidos

def cuantiaArrendamientoOAlimentosArt144 (esArrendamiento : Bool) (mesesEstipulados : Nat)
    (pensionMensual : CentavosUSD) : CentavosUSD :=
  let mesesComputo :=
    if esArrendamiento then min mesesEstipulados mesesAnioCuantiaArt144
    else mesesAnioCuantiaArt144
  ⟨mesesComputo * pensionMensual.valor⟩

def acumulacionPretensionesValidaArt145 (juzgadorCompetenteTodas noContrariasNiIncompatibles
    mismoProcedimiento : Bool) : Bool :=
  juzgadorCompetenteTodas && noContrariasNiIncompatibles && mismoProcedimiento

def demandaInadmisibleArt147 (esIncompetente indebidaAcumulacion : Bool) : Bool :=
  esIncompetente || indebidaAcumulacion

def reformaDemandaAdmisibleArt148 (antesContestacion sobrevinoHechoNuevo
    antesAudienciaPreliminarOUnica : Bool) : Bool :=
  antesContestacion || (sobrevinoHechoNuevo && antesAudienciaPreliminarOUnica)

def efectosCalificacionDemandaArt149 (demandaCalificada : Bool) : Bool × Bool :=
  (demandaCalificada, demandaCalificada)

def cuantiaDemandaLaboralConjuntaArt150 (designoProcuradorComun reconvencionEsConexa : Bool)
    (reclamaciones : List CentavosUSD) : Option CentavosUSD :=
  if designoProcuradorComun && reconvencionEsConexa then
    some ⟨reclamaciones.foldl (fun acc r => max acc r.valor) 0⟩
  else none

def plazosContestacionYPruebaArt151 (esNinez esReformaExcepciones : Bool)
    (diasNotificacion diasAnuncioPruebaNueva : Dias) : Bool :=
  let limNotif :=
    if esNinez then plazoNotifContestacionNinezDiasArt151
    else plazoNotifContestacionGeneralDiasArt151
  let limPrueba :=
    if esReformaExcepciones then
      if esNinez then plazoPruebaNuevaReformaNinezDiasArt151
      else plazoPruebaNuevaReformaGeneralDiasArt151
    else
      if esNinez then plazoPruebaNuevaContestacionNinezDiasArt151
      else plazoPruebaNuevaContestacionGeneralDiasArt151
  decide (diasNotificacion.valor ≤ limNotif.valor) &&
  decide (diasAnuncioPruebaNueva.valor ≤ limPrueba.valor)

def anuncioPruebaContestacionValidoArt152 (anuncioTodosMedios nominaTestigosYObjetos
    descripcionSiSinAcceso : Bool) : Bool :=
  anuncioTodosMedios && nominaTestigosYObjetos && descripcionSiSinAcceso

def excepcionPreviaAdmisibleArt153 (exc : ExcepcionPreviaArt153) : Bool :=
  match exc with
  | .otraNoPrevista => false
  | _ => true

def reconvencionProcedenteArt154 (esMateriaAlimentos otraProhibicionLegal : Bool) : Bool :=
  !esMateriaAlimentos && !otraProhibicionLegal

def contestacionReconvencionValidaArt155 (cumpleTiempoYFormaDemanda : Bool) : Bool :=
  cumpleTiempoYFormaDemanda

def aclaracionContestacionYNoArchivoArt156 (diasAclaracion : Dias)
    (fueAclaradaOCompletada : Bool) : Bool × Bool :=
  (decide (diasAclaracion.valor ≤ plazoAclararContestacionDiasArt156.valor),
   fueAclaradaOCompletada)

def apreciacionFaltaContestacionArt157 (pronunciamientoExpreso leyAtribuyeOtroEfecto : Bool) : Bool :=
  !pronunciamientoExpreso && !leyAtribuyeOtroEfecto

-- Libro III Título II: Prueba

def pruebaDocumentalAdmisibleArt159 (adjuntadaOAnunciada excepcionLegal
    violentaDebidoProceso : Bool) : Bool :=
  (adjuntadaOAnunciada || excepcionLegal) && !violentaDebidoProceso

def admisibilidadPruebaArt160 (pertinente util conducente violacionConstitucionOLey
    vicioSimulacionDoloFuerzaSoborno sinContradiccion : Bool) : Bool :=
  pertinente && util && conducente &&
  !violacionConstitucionOLey && !vicioSimulacionDoloFuerzaSoborno && !sinContradiccion

def pruebaDerechoExtranjeroValidaArt162 (certificacionDiplomatica
    aplicaConocimientoPropioJuez : Bool) : Bool :=
  certificacionDiplomatica && !aplicaConocimientoPropioJuez

def requierePruebaHechoArt163 (h : TipoHechoExentoArt163) : Bool :=
  match h with
  | .controvertidoNoAdmitido => true
  | _ => false

def garantizadoDerechoContradiccionArt165 (conocimientoOportuno
    oportunidadOposicionYContradiccion : Bool) : Bool :=
  conocimientoOportuno && oportunidadOposicionYContradiccion

def solicitudPruebaNuevaEnOportunidadArt166 (antesConvocatoriaAudiencia
    desconocidaONoDisponible : Bool) : Bool :=
  antesConvocatoriaAudiencia && desconocidaONoDisponible

def viaPruebaExtranjeroArt167 (esDeclaracionParteOTestigo existeConsulEcuador : Bool) :
    ViaPruebaExtranjeroArt167 :=
  if esDeclaracionParteOTestigo && existeConsulEcuador then .consularTelematica
  else .exhortoOCartaRogatoria

def suspensionPruebaOficioValidaArt168 (constanciaExpresaRazones : Bool)
    (diasSuspension : Dias) : Bool :=
  constanciaExpresaRazones &&
  decide (diasSuspension.valor ≤ plazoMaxSuspensionPruebaOficioDiasArt168.valor)

def cargaPruebaDemandadoArt169 (materia : MateriaCargaPruebaArt169)
    (contestacionConAfirmaciones : Bool) : Bool :=
  match materia with
  | .general => contestacionConAfirmaciones
  | .familiaAlimentosIngresos => true
  | .ambientalInexistenciaDano => true
  | .contenciosoAdministrativoOTributario => contestacionConAfirmaciones

def actuacionObjetableArt170 (contrariaDebidoProcesoOLealtad impertinenteInutilInconducente
    intimidatoriaOIrrespetuosa : Bool) : Bool :=
  contrariaDebidoProcesoOLealtad || impertinenteInutilInconducente || intimidatoriaOIrrespetuosa

def pruebaTrasladadaAdmisibleArt171 (copiaCertificada aPedidoOPudoContradecir
    prohibicionExpresaLey : Bool) : Bool :=
  copiaCertificada && aPedidoOPudoContradecir && !prohibicionExpresaLey

def procedeSancionFalsedadArt173 (alegacionFalsedadRechazada
    falsedadJustificadaContraPresentante : Bool) : Bool :=
  alegacionFalsedadRechazada || falsedadJustificadaContraPresentante

def puedeAbstenerseDeclararArt175 (riesgoPenalPropioOConyuge esCuestionEstadoCivilOFamilia
    violacionSecretoLegal : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  let parienteProtegido :=
    (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadAbstencionArt175) ||
    (gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadAbstencionArt175)
  violacionSecretoLegal ||
  ((riesgoPenalPropioOConyuge || parienteProtegido) && !esCuestionEstadoCivilOFamilia)

def preguntaObjetableArt176 (esHipotetica esPeritoEnExperticia otroVicioPregunta : Bool) : Bool :=
  otroVicioPregunta || (esHipotetica && !esPeritoEnExperticia)

def modalidadDeclaracionArt177 (asistidoPorDefensor esNNA esAltoFuncionario : Bool) :
    Option ModalidadDeclaracionArt177 :=
  if !asistidoPorDefensor then none
  else if esNNA then some .nnaSinJuramentoConRepresentante
  else if esAltoFuncionario then some .informeConJuramentoAltoFuncionario
  else some .oralConJuramentoYDefensor

def lecturaNotasPermitidaArt178 (trataValoresOCifras : Bool) : Bool :=
  trataValoresOCifras

def incomunicacionTestigosCumplidaArt179 (incomunicadosEntreSi sinAccesoAudiencia : Bool) : Bool :=
  incomunicadosEntreSi && sinAccesoAudiencia

def declaracionDiscapacidadAuditivaValidaArt180 (posiblePorEscrito
    tieneInterpreteOSignosJuramentado : Bool) : Bool :=
  posiblePorEscrito || tieneInterpreteOSignosJuramentado

def procedeTestimonioAnticipadoArt181 (imposibilidadComparecerAcreditada
    garantizadaContradiccion : Bool) : Bool :=
  imposibilidadComparecerAcreditada && garantizadaContradiccion

def remisionFiscaliaFalsoTestimonioArt182 (declaracionEvidentementeFalsa : Bool) : Bool :=
  declaracionEvidentementeFalsa

def terminaProcesoPorVerdadDemandaArt183 (declaracionLegitimaVerdadDemanda : Bool) : Bool :=
  declaracionLegitimaVerdadDemanda

def juramentoDecisorioValidoArt184 (esIncapaz derechoDisponible hechoPersonalOComun : Bool) : Bool :=
  !esIncapaz && derechoDisponible && hechoPersonalOComun

def juramentoDeferidoAdmisibleArt185 (esUsuraOLaboral faltaOtraPrueba
    comoUnicaPruebaSentencia : Bool) : Bool :=
  esUsuraOLaboral && faltaOtraPrueba && !comoUnicaPruebaSentencia

def declaracionParteIndivisibleArt187 (existePruebaContraParteFavorable : Bool) : Bool :=
  !existePruebaContraParteFavorable

def oportunidadDeclaracionParteValidaArt188 (enAudienciaJuicioOSegundaFase
    esDeclaracionUrgente : Bool) : Bool :=
  enAudienciaJuicioOSegundaFase || esDeclaracionUrgente

def habilitadoComoTestigoArt189 (absolutamenteIncapaz enfermedadMentalPrivativa
    ebrioODrogadoAlOcurrirHechos : Bool) : Bool :=
  !absolutamenteIncapaz && !enfermedadMentalPrivativa && !ebrioODrogadoAlOcurrirHechos

def anuncioTestigoValidoArt190 (indicaNombreYDomicilio indicaHechosInterrogatorio : Bool) : Bool :=
  indicaNombreYDomicilio && indicaHechosInterrogatorio

def notificacionTestigoValidaArt191 (medianteBoleta : Bool) (diasAnticipacion : Dias) : Bool :=
  medianteBoleta && decide (diasAnticipacion.valor ≥ anticipacionNotificacionTestigoDiasArt191.valor)

def costoTrasladoTestigoCargoSolicitanteArt192 (solicitoTraslado : Bool) : Bool :=
  solicitoTraslado

def documentoAdmisibleEnFormaArt194 (esOriginal copiaCertificada
    electronicoDesmaterializado : Bool) : Bool :=
  esOriginal || copiaCertificada || electronicoDesmaterializado

def documentoAutenticoHacePruebaArt195 (defectuosoODiminuto alteracionEsencial
    recursoPendienteSobrePunto : Bool) : Bool :=
  !defectuosoODiminuto && !alteracionEsencial && !recursoPendienteSobrePunto

def documentoFisicoDestruibleArt196 (sentenciaEjecutadaYDigitalizado retiradoPorParte : Bool)
    (diasDesdeComunicacion : Dias) : Bool :=
  sentenciaEjecutadaYDigitalizado &&
  !retiradoPorParte &&
  decide (diasDesdeComunicacion.valor > plazoRetiroDocumentosFisicosDiasArt196.valor)

def documentoParcialmenteDestruidoAdmisibleArt197 (contieneDeclaracionClara : Bool) : Bool :=
  contieneDeclaracionClara

def incidenteFalsedadValidoArt198 (alegadoEnOportunidadLegal resueltoEnAudiencia : Bool) : Bool :=
  alegadoEnOportunidadLegal && resueltoEnAudiencia

def apreciacionDocumentoIndivisibleArt199 (relacionDirectaConLoDispositivo : Bool) : Bool :=
  relacionDirectaConLoDispositivo

def documentoIdiomaExtranjeroApreciableArt200 (enCastellano traducidoYValidado : Bool) : Bool :=
  enCastellano || traducidoYValidado

def documentoExtranjeroAutenticadoArt201 (consulEcuadorOApostilla consulOtroEstadoYMRE
    autoridadJudicialLocal instrumentoInternacional : Bool) : Bool :=
  consulEcuadorOApostilla || consulOtroEstadoYMRE || autoridadJudicialLocal || instrumentoInternacional

def documentoElectronicoEsOriginalArt202 (producidoElectronicamente
    reproduccionDigitalizada : Bool) : Bool :=
  producidoElectronicamente || reproduccionDigitalizada

def plazoDisposicionGranVolumenArt204 (esOrdinario esNinez : Bool) : Dias :=
  if esNinez then anticipacionGranVolumenNinezDiasArt204
  else if esOrdinario then anticipacionGranVolumenOrdinarioDiasArt204
  else anticipacionGranVolumenUnicaDiasArt204

def pruebaGranVolumenEnTerminoArt204 (esOrdinario esNinez : Bool) (diasAnticipacion : Dias) : Bool :=
  decide (diasAnticipacion.valor ≥ (plazoDisposicionGranVolumenArt204 esOrdinario esNinez).valor)

def documentoPublicoPartesEsencialesArt206 (nombres cosaOMateria clausulasPrincipales
    lugarYFecha suscripcion : Bool) : Bool :=
  nombres && cosaOMateria && clausulasPrincipales && lugarYFecha && suscripcion

def documentoPublicoLegalmenteActuadoArt207 (ordenJudicial notificacionContraparte : Bool) : Bool :=
  ordenJudicial && notificacionContraparte

def alcanceFeInstrumentoPublicoArt208 (sobreOtorgamientoFechaYServidor
    esOtorganteOHeredero : Bool) : Bool :=
  sobreOtorgamientoFechaYServidor || esOtorganteOHeredero

def procedeReposicionDocumentoPublicoArt209 (tieneCopiaAutentica
    legibleSinBorraduras : Bool) : Bool :=
  tieneCopiaAutentica && legibleSinBorraduras

def procedeRenovacionProtocoloArt210 (copiaClara citacionInteresados : Bool) : Bool :=
  copiaClara && citacionInteresados

def compulsaHaceFeArt211 (esPoder ordenJudicialYNotificacion : Bool) : Bool :=
  esPoder || ordenJudicialYNotificacion

def prevaleceMatrizOCopiaArt213 (coincideConEscrituraMatriz : Bool) : Bool :=
  coincideConEscrituraMatriz

def puedePromoverAccionPenalFalsedadArt214 (inicioEnjuiciamientoCivil
    obtuvoDeclaracionCivilFalsedad : Bool) : Bool :=
  !inicioEnjuiciamientoCivil || obtuvoDeclaracionCivilFalsedad

def documentoPublicoEsNuloArt215 (observoSolemnidadesLegales : Bool) : Bool :=
  !observoSolemnidadesLegales

def reconocimientoFirmaValidoArt217 (esOriginal previoJuramento : Bool) : Bool :=
  esOriginal && previoJuramento

def mantieneNaturalezaPrivadaArt218 (reconocidoCertificadoOProtocolizado : Bool) : Bool :=
  reconocidoCertificadoOProtocolizado || !reconocidoCertificadoOProtocolizado

def sancionTerceroExhibicionArt219 (ordenNotificada incumplimientoInjustificado : Bool) : Bool :=
  ordenNotificada && incumplimientoInjustificado

def sancionContraparteExhibicionArt220 (confiesaTenerlo demuestraNoExiste
    cumpleOrdenPresentacion : Bool) : Bool :=
  confiesaTenerlo && !demuestraNoExiste && !cumpleOrdenPresentacion

def informePericialConEficaciaArt222 (comparecioAudiencia casoFortuitoUnicaVez : Bool) : Bool :=
  comparecioAudiencia || casoFortuitoUnicaVez

def admisiblePruebaImparcialidadPeritoArt223 (orientadaImparcialidadIdoneidadORigor : Bool) : Bool :=
  orientadaImparcialidadIdoneidadORigor

def informePericialCompletoArt224 (identificacionYCedula profesion acreditacionVigente
    hechosYObjetos metodosYExamenes conclusionesClaras : Bool) : Bool :=
  identificacionYCedula && profesion && acreditacionVigente &&
  hechosYObjetos && metodosYExamenes && conclusionesClaras

def notificacionInformePericialEnTerminoArt225 (diasAntesAudiencia : Dias) : Bool :=
  decide (diasAntesAudiencia.valor ≥ anticipacionInformePericialDiasArt225.valor)

def procedeNuevoPeritajeYGratuitoArt226 (persistenDudasTrasDebate
    defensorPublicoOEscasosRecursos : Bool) : Bool × Bool :=
  (persistenDudasTrasDebate, defensorPublicoOEscasosRecursos)

def peritoEnInspeccionJudicialAdmisibleArt229 (percepcionSensorialSuficiente : Bool) : Bool :=
  !percepcionSensorialSuficiente

def diligenciaInspeccionJudicialValidaArt230 (exposicionPartes examenDirecto
    razonConVideo : Bool) : Bool :=
  exposicionPartes && examenDirecto && razonConVideo

def providenciaPreventivaCaducadaArt133 (demandaPrincipalPropuesta : Bool)
    (diasDesdeOrdenOExigibilidad : Dias) : Bool :=
  !demandaPrincipalPropuesta &&
  decide (diasDesdeOrdenOExigibilidad.valor > plazoCaducidadProvidenciaPreventivaDiasArt133.valor)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque02 (0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-116", categoria := .regla_determinista, resumen := "Actos procesales por medios electrónicos, informáticos, magnéticos o telemáticos.", funcionesAsociadas := ["actuacionPorMedioTecnologicoPermitidaArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Documentos digitalizados adjuntos y entrega física hasta 1 día después si su digitalización es inviable.", funcionesAsociadas := ["presentacionDocumentosElectronicosArt117"] }
  , { unidadId := "art-118", categoria := .regla_derrotable, resumen := "Registro telemático, copias electrónicas/físicas justificadas y grabaciones de audiencias solo para partes.", funcionesAsociadas := ["accesoCopiaRegistroOGrabacionArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Reglas del registro electrónico: razón electrónica, medios idóneos y razón final de audiencia.", funcionesAsociadas := ["registroElectronicoValidoArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Finalidad de diligencias preparatorias y radicación de competencia principal.", funcionesAsociadas := ["diligenciaPreparatoriaProcedenteArt120"] }
  , { unidadId := "art-121", categoria := .regla_mixta, resumen := "Calificación, oposición y apelación diferida o suspensiva en diligencias preparatorias.", funcionesAsociadas := ["efectoApelacionDiligenciaPreparatoriaArt121"] }
  , { unidadId := "art-122", categoria := .regla_derrotable, resumen := "Enumeración no taxativa de diligencias preparatorias (exhibición, reconocimiento, inspección, etc.).", funcionesAsociadas := ["diligenciaPreparatoriaTipificadaArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Competencia por sorteo y efectos de incomparecencia del peticionario a la diligencia.", funcionesAsociadas := ["comparecenciaDiligenciaPreparatoriaArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Competencia de primera instancia para secuestro o retención de bienes.", funcionesAsociadas := ["competenciaSecuestroORetencionArt124"] }
  , { unidadId := "art-125", categoria := .regla_derrotable, resumen := "Requisitos de secuestro o retención: prueba del crédito e insuficiencia o riesgo de bienes.", funcionesAsociadas := ["procedeSecuestroORetencionArt125"] }
  , { unidadId := "art-126", categoria := .regla_derrotable, resumen := "Prohibición de enajenar inmuebles ante insuficiencia de otros bienes saneados.", funcionesAsociadas := ["procedeProhibicionEnajenarInmuebleArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Convocatoria a audiencia de providencias preventivas en el término de 48 horas.", funcionesAsociadas := ["audienciaProvidenciaPreventivaEnTerminoArt127"] }
  , { unidadId := "art-128", categoria := .estandar_abierto { unidadId := "art-128", conceptoIndeterminado := "caución suficiente para interrumpir providencias preventivas", motivoAbstencion := "La ley no fija un porcentaje o monto aritmético único de caución, sino su suficiencia apreciada por el juzgador.", autoridadInterprete := "Juzgador competente de instancia" }, resumen := "Interrupción de providencias preventivas asegurando con caución suficiente.", funcionesAsociadas := [] }
  , { unidadId := "art-129", categoria := .regla_derrotable, resumen := "Secuestro por temor de deterioro, oposición con caución e inscripción salvo remate forzoso.", funcionesAsociadas := ["inscripcionSobreInmuebleSecuestradoArt129"] }
  , { unidadId := "art-130", categoria := .regla_determinista, resumen := "Retención en poder de terceros y término de 3 días para impugnarla.", funcionesAsociadas := ["impugnacionRetencionEnTerminoArt130"] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Arraigo por crédito contra deudor extranjero sin bienes raíces suficientes en el país.", funcionesAsociadas := ["procedeArraigoArt131"] }
  , { unidadId := "art-132", categoria := .regla_determinista, resumen := "Apelación de providencias preventivas únicamente en efecto no suspensivo.", funcionesAsociadas := ["apelacionProvidenciaPreventivaEfectoArt132"] }
  , { unidadId := "art-133", categoria := .regla_determinista, resumen := "Caducidad de providencias preventivas en 15 días sin demanda principal y medidas de propiedad intelectual.", funcionesAsociadas := ["providenciaPreventivaCaducadaArt133"] }
  , { unidadId := "art-134", categoria := .definicion, resumen := "Definición de medidas de apremio personal y real, y principios de idoneidad, necesidad y proporcionalidad.", funcionesAsociadas := [] }
  , { unidadId := "art-135", categoria := .regla_derrotable, resumen := "Apremio personal solo con prevención previa y autorización expresa de ley.", funcionesAsociadas := ["apremioPersonalAutorizadoArt135"] }
  , { unidadId := "art-136", categoria := .regla_determinista, resumen := "Ejecución de apremio personal con intervención de la Policía Nacional tras incumplimiento.", funcionesAsociadas := ["apremioEjecutableConPoliciaArt136"] }
  , { unidadId := "art-137", categoria := .regla_mixta, resumen := "Apremio en alimentos: 2 pensiones, audiencia 10d, apremio total 30d/60d/180d, parcial 8h por 30d y prohibiciones.", funcionesAsociadas := ["apremioAlimentosProcedenteArt137", "diasMaximosApremioTotalArt137"] }
  , { unidadId := "art-138", categoria := .regla_derrotable, resumen := "Cesación de apremio personal y prohibición de salida con garantía suficiente; otros solo con pago total.", funcionesAsociadas := ["cesacionApremioArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Cesación de la orden de apremio personal a los 30 días de emitida o por cumplimiento.", funcionesAsociadas := ["ordenApremioPersonalVigenteArt139"] }
  , { unidadId := "art-140", categoria := .regla_determinista, resumen := "Apremio personal para devolución de procesos/documentos y providencias urgentes.", funcionesAsociadas := ["procedeApremioProvidenciaUrgenteArt140"] }
  , { unidadId := "art-141", categoria := .no_operativa, resumen := "Norma declarativa de inicio de todo proceso mediante presentación de demanda.", funcionesAsociadas := [] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Requisitos formales obligatorios de la demanda.", funcionesAsociadas := ["demandaCumpleRequisitosArt142"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Documentos habilitantes de la demanda e ineficacia probatoria de su contravención.", funcionesAsociadas := ["valorProbatorioDocumentosDemandaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Reglas de fijación de cuantía (intereses, cosas, arrendamiento y alimentos hasta 1 año = 12 meses).", funcionesAsociadas := ["cuantiaArrendamientoOAlimentosArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Acumulación de pretensiones: competencia, no contradicción y mismo procedimiento.", funcionesAsociadas := ["acumulacionPretensionesValidaArt145"] }
  , { unidadId := "art-147", categoria := .regla_determinista, resumen := "Inadmisión manifiesta de la demanda por incompetencia o indebida acumulación.", funcionesAsociadas := ["demandaInadmisibleArt147"] }
  , { unidadId := "art-148", categoria := .regla_derrotable, resumen := "Oportunidad de reforma de la demanda antes de contestación o por hecho nuevo hasta audiencia.", funcionesAsociadas := ["reformaDemandaAdmisibleArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Efectos de calificación de la demanda sobre competencia y legitimación.", funcionesAsociadas := ["efectosCalificacionDemandaArt149"] }
  , { unidadId := "art-150", categoria := .regla_determinista, resumen := "Demanda conjunta laboral con procurador común, cuantía por mayor pretensión y reconvención conexa.", funcionesAsociadas := ["cuantiaDemandaLaboralConjuntaArt150"] }
  , { unidadId := "art-151", categoria := .regla_determinista, resumen := "Contestación, reforma de excepciones y términos diferenciados de notificación y prueba nueva (1d/3d/5d/10d).", funcionesAsociadas := ["plazosContestacionYPruebaArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Anuncio de todos los medios probatorios en la contestación a la demanda.", funcionesAsociadas := ["anuncioPruebaContestacionValidoArt152"] }
  , { unidadId := "art-153", categoria := .regla_determinista, resumen := "Lista taxativa de 10 excepciones previas admisibles.", funcionesAsociadas := ["excepcionPreviaAdmisibleArt153"] }
  , { unidadId := "art-154", categoria := .regla_derrotable, resumen := "Procedencia general de reconvención y exclusión expresa en materia de alimentos.", funcionesAsociadas := ["reconvencionProcedenteArt154"] }
  , { unidadId := "art-155", categoria := .regla_determinista, resumen := "Contestación a la reconvención en el tiempo y forma de la demanda.", funcionesAsociadas := ["contestacionReconvencionValidaArt155"] }
  , { unidadId := "art-156", categoria := .regla_determinista, resumen := "Calificación de contestación y reconvención; término de 3 días para aclarar y prohibición de archivo.", funcionesAsociadas := ["aclaracionContestacionYNoArchivoArt156"] }
  , { unidadId := "art-157", categoria := .regla_derrotable, resumen := "Falta de pronunciamiento expreso o de contestación apreciada como negativa.", funcionesAsociadas := ["apreciacionFaltaContestacionArt157"] }
  , { unidadId := "art-158", categoria := .no_operativa, resumen := "Disposición teleológica sobre la finalidad de la prueba.", funcionesAsociadas := [] }
  , { unidadId := "art-159", categoria := .regla_derrotable, resumen := "Oportunidad de adjunción y anuncio documental y práctica oral en audiencia.", funcionesAsociadas := ["pruebaDocumentalAdmisibleArt159"] }
  , { unidadId := "art-160", categoria := .regla_mixta, resumen := "Admisibilidad probatoria (pertinencia, utilidad, conducencia) y exclusión de prueba ilícita o viciada.", funcionesAsociadas := ["admisibilidadPruebaArt160"] }
  , { unidadId := "art-161", categoria := .definicion, resumen := "Definición jurídica de conducencia de la prueba.", funcionesAsociadas := [] }
  , { unidadId := "art-162", categoria := .regla_derrotable, resumen := "Carga de probar hechos y derecho extranjero; prohibición de conocimiento privado del juez.", funcionesAsociadas := ["pruebaDerechoExtranjeroValidaArt162"] }
  , { unidadId := "art-163", categoria := .regla_determinista, resumen := "Hechos exentos de prueba: admitidos, imposibles, notorios y presunciones de derecho.", funcionesAsociadas := ["requierePruebaHechoArt163"] }
  , { unidadId := "art-164", categoria := .estandar_abierto { unidadId := "art-164", conceptoIndeterminado := "reglas de la sana crítica en la valoración probatoria", motivoAbstencion := "La apreciación conjunta según la sana crítica es una operación epistemológica judicial no reducible a fórmula aritmética cerrada.", autoridadInterprete := "Juzgador en sentencia o resolución motivada" }, resumen := "Oportunidad probatoria, apreciación conjunta según sana crítica y motivación integral.", funcionesAsociadas := [] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Derecho de contradicción y conocimiento oportuno de las pruebas.", funcionesAsociadas := ["garantizadoDerechoContradiccionArt165"] }
  , { unidadId := "art-166", categoria := .regla_mixta, resumen := "Prueba nueva hasta antes de convocatoria a audiencia por desconocimiento o indisponibilidad.", funcionesAsociadas := ["solicitudPruebaNuevaEnOportunidadArt166"] }
  , { unidadId := "art-167", categoria := .regla_determinista, resumen := "Práctica de pruebas en el extranjero vía consular telemática o exhorto.", funcionesAsociadas := ["viaPruebaExtranjeroArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Prueba de oficio excepcional con motivación y suspensión máxima de 15 días.", funcionesAsociadas := ["suspensionPruebaOficioValidaArt168"] }
  , { unidadId := "art-169", categoria := .regla_derrotable, resumen := "Regla general de carga de la prueba e inversiones en familia, ambiental y contencioso.", funcionesAsociadas := ["cargaPruebaDemandadoArt169"] }
  , { unidadId := "art-170", categoria := .regla_determinista, resumen := "Objeciones a actuaciones contrarias al debido proceso, lealtad o impertinentes.", funcionesAsociadas := ["actuacionObjetableArt170"] }
  , { unidadId := "art-171", categoria := .regla_derrotable, resumen := "Incorporación de prueba practicada en otro proceso con copia certificada y contradicción.", funcionesAsociadas := ["pruebaTrasladadaAdmisibleArt171"] }
  , { unidadId := "art-172", categoria := .estandar_abierto { unidadId := "art-172", conceptoIndeterminado := "indicios graves, precisos y concordantes de la presunción judicial", motivoAbstencion := "La gravedad, precisión y concordancia unívoca de los indicios exige inferencia contextual del juzgador.", autoridadInterprete := "Juzgador de la causa" }, resumen := "Presunción judicial basada en indicios graves, precisos y concordantes.", funcionesAsociadas := [] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Sanción por mala fe y deslealtad procesal en incidentes de falsedad.", funcionesAsociadas := ["procedeSancionFalsedadArt173"] }
  , { unidadId := "art-174", categoria := .definicion, resumen := "Definición de declaración testimonial y reglas generales de interrogatorio e intérprete.", funcionesAsociadas := [] }
  , { unidadId := "art-175", categoria := .regla_derrotable, resumen := "Deber de responder y abstención por riesgo penal hasta 4to consanguinidad, 2do afinidad o secreto.", funcionesAsociadas := ["puedeAbstenerseDeclararArt175"] }
  , { unidadId := "art-176", categoria := .regla_derrotable, resumen := "Objeción de preguntas capciosas, sugestivas, compuestas, impertinentes o hipotéticas salvo perito.", funcionesAsociadas := ["preguntaObjetableArt176"] }
  , { unidadId := "art-177", categoria := .regla_derrotable, resumen := "Reglas del testimonio: defensor bajo nulidad, NNA sin juramento y altos funcionarios por informe.", funcionesAsociadas := ["modalidadDeclaracionArt177"] }
  , { unidadId := "art-178", categoria := .regla_derrotable, resumen := "Desarrollo del testimonio y prohibición de leer notas salvo cifras o valores.", funcionesAsociadas := ["lecturaNotasPermitidaArt178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Incomunicación entre declarantes y aislamiento de lo ocurrido en audiencia.", funcionesAsociadas := ["incomunicacionTestigosCumplidaArt179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Declaración de personas con discapacidad auditiva por escrito o mediante intérprete juramentado.", funcionesAsociadas := ["declaracionDiscapacidadAuditivaValidaArt180"] }
  , { unidadId := "art-181", categoria := .regla_derrotable, resumen := "Recepción anticipada de testimonios en audiencia especial con contradicción.", funcionesAsociadas := ["procedeTestimonioAnticipadoArt181"] }
  , { unidadId := "art-182", categoria := .regla_determinista, resumen := "Suspensión y remisión a Fiscalía ante declaración evidentemente falsa.", funcionesAsociadas := ["remisionFiscaliaFalsoTestimonioArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Terminación del proceso por declaración legítima sobre la verdad de la demanda.", funcionesAsociadas := ["terminaProcesoPorVerdadDemandaArt183"] }
  , { unidadId := "art-184", categoria := .regla_derrotable, resumen := "Juramento decisorio sobre hecho personal/común y derecho disponible; exclusión de incapaces.", funcionesAsociadas := ["juramentoDecisorioValidoArt184"] }
  , { unidadId := "art-185", categoria := .regla_derrotable, resumen := "Juramento deferido exclusivo en usura y materia laboral; prohibido como única prueba.", funcionesAsociadas := ["juramentoDeferidoAdmisibleArt185"] }
  , { unidadId := "art-186", categoria := .estandar_abierto { unidadId := "art-186", conceptoIndeterminado := "valoración del contexto integral de la declaración testimonial", motivoAbstencion := "La ponderación contextual y consistencia inter-probatoria del testimonio depende de la sana crítica judicial.", autoridadInterprete := "Juzgador en valoración probatoria" }, resumen := "Valoración contextual de la prueba testimonial en relación con otras pruebas.", funcionesAsociadas := [] }
  , { unidadId := "art-187", categoria := .regla_derrotable, resumen := "Definición e indivisibilidad de la declaración de parte salvo prueba contraria.", funcionesAsociadas := ["declaracionParteIndivisibleArt187"] }
  , { unidadId := "art-188", categoria := .regla_derrotable, resumen := "Práctica de declaración de parte en audiencia de juicio o segunda fase, salvo urgente.", funcionesAsociadas := ["oportunidadDeclaracionParteValidaArt188"] }
  , { unidadId := "art-189", categoria := .regla_derrotable, resumen := "Definición de testigo e incapacidad para declarar (incapacidad absoluta, mental o embriaguez).", funcionesAsociadas := ["habilitadoComoTestigoArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Requisitos del anuncio testimonial: nombre, domicilio y hechos del interrogatorio.", funcionesAsociadas := ["anuncioTestigoValidoArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Notificación al testigo mediante boleta con al menos 3 días de anticipación.", funcionesAsociadas := ["notificacionTestigoValidaArt191"] }
  , { unidadId := "art-192", categoria := .regla_determinista, resumen := "Testigos en otro lugar, videoconferencia y costos de traslado a cargo del solicitante.", funcionesAsociadas := ["costoTrasladoTestigoCargoSolicitanteArt192"] }
  , { unidadId := "art-193", categoria := .definicion, resumen := "Definición de documento público o privado y no materialización de electrónicos.", funcionesAsociadas := [] }
  , { unidadId := "art-194", categoria := .regla_determinista, resumen := "Presentación en originales, copias certificadas o documentos electrónicos sin materializar.", funcionesAsociadas := ["documentoAdmisibleEnFormaArt194"] }
  , { unidadId := "art-195", categoria := .regla_derrotable, resumen := "Requisitos de documentos auténticos para hacer prueba (no defectuosos, alterados ni pendientes).", funcionesAsociadas := ["documentoAutenticoHacePruebaArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Producción de prueba documental y destrucción de físicos no retirados en 30 días tras ejecución.", funcionesAsociadas := ["documentoFisicoDestruibleArt196"] }
  , { unidadId := "art-197", categoria := .regla_derrotable, resumen := "Admisibilidad de documentos parcialmente destruidos con declaración clara.", funcionesAsociadas := ["documentoParcialmenteDestruidoAdmisibleArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Alegación de falsedad o nulidad documental en oportunidad legal y resolución en audiencia.", funcionesAsociadas := ["incidenteFalsedadValidoArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Indivisibilidad de la prueba de documentos públicos y privados.", funcionesAsociadas := ["apreciacionDocumentoIndivisibleArt199"] }
  , { unidadId := "art-200", categoria := .regla_determinista, resumen := "Traducción y validación legal de documentos en idioma distinto del castellano.", funcionesAsociadas := ["documentoIdiomaExtranjeroApreciableArt200"] }
  , { unidadId := "art-201", categoria := .regla_derrotable, resumen := "Autenticación de documentos otorgados en el extranjero por vía consular o Apostilla.", funcionesAsociadas := ["documentoExtranjeroAutenticadoArt201"] }
  , { unidadId := "art-202", categoria := .regla_determinista, resumen := "Calidad de originales de documentos electrónicos y fuerza probatoria de digitalizaciones.", funcionesAsociadas := ["documentoElectronicoEsOriginalArt202"] }
  , { unidadId := "art-204", categoria := .regla_determinista, resumen := "Prueba de gran volumen/formato puesta a disposición con 15d (ordinario), 10d (única) o 5d (niñez).", funcionesAsociadas := ["pruebaGranVolumenEnTerminoArt204", "plazoDisposicionGranVolumenArt204"] }
  , { unidadId := "art-205", categoria := .definicion, resumen := "Definición de documento público, escritura pública y mensajes de datos firmados electrónicamente.", funcionesAsociadas := [] }
  , { unidadId := "art-206", categoria := .regla_determinista, resumen := "Cinco partes esenciales del documento público.", funcionesAsociadas := ["documentoPublicoPartesEsencialesArt206"] }
  , { unidadId := "art-207", categoria := .regla_determinista, resumen := "Documento público agregado con orden judicial y notificación constituye prueba actuada.", funcionesAsociadas := ["documentoPublicoLegalmenteActuadoArt207"] }
  , { unidadId := "art-208", categoria := .regla_determinista, resumen := "Fe probatoria del instrumento público frente a terceros y entre otorgantes.", funcionesAsociadas := ["alcanceFeInstrumentoPublicoArt208"] }
  , { unidadId := "art-209", categoria := .regla_derrotable, resumen := "Reposición de documento público perdido mediante copia auténtica legible.", funcionesAsociadas := ["procedeReposicionDocumentoPublicoArt209"] }
  , { unidadId := "art-210", categoria := .regla_derrotable, resumen := "Renovación de protocolo o registro perdido con citación de interesados.", funcionesAsociadas := ["procedeRenovacionProtocoloArt210"] }
  , { unidadId := "art-211", categoria := .regla_derrotable, resumen := "Valor probatorio de compulsas con orden judicial y citación, salvo poderes.", funcionesAsociadas := ["compulsaHaceFeArt211"] }
  , { unidadId := "art-212", categoria := .no_operativa, resumen := "Facultad procedimental del interesado para pedir copias o compulsas e inserción en autos.", funcionesAsociadas := [] }
  , { unidadId := "art-213", categoria := .regla_determinista, resumen := "Prevalencia de la escritura matriz sobre la copia y de la copia sobre la compulsa.", funcionesAsociadas := ["prevaleceMatrizOCopiaArt213"] }
  , { unidadId := "art-214", categoria := .regla_mixta, resumen := "Definición de documento falso y prejudicialidad civil previa al proceso penal.", funcionesAsociadas := ["puedePromoverAccionPenalFalsedadArt214"] }
  , { unidadId := "art-215", categoria := .regla_determinista, resumen := "Nulidad de documentos públicos por inobservancia de solemnidades prescritas.", funcionesAsociadas := ["documentoPublicoEsNuloArt215"] }
  , { unidadId := "art-216", categoria := .definicion, resumen := "Definición legal de documento privado.", funcionesAsociadas := [] }
  , { unidadId := "art-217", categoria := .regla_determinista, resumen := "Reconocimiento de firma y rúbrica de instrumento privado original bajo juramento.", funcionesAsociadas := ["reconocimientoFirmaValidoArt217"] }
  , { unidadId := "art-218", categoria := .regla_determinista, resumen := "El reconocimiento, certificación o protocolización no convierte documento privado en público.", funcionesAsociadas := ["mantieneNaturalezaPrivadaArt218"] }
  , { unidadId := "art-219", categoria := .regla_derrotable, resumen := "Exhibición de documento privado en poder de tercero y sanción por incumplimiento injustificado.", funcionesAsociadas := ["sancionTerceroExhibicionArt219"] }
  , { unidadId := "art-220", categoria := .regla_derrotable, resumen := "Exhibición de documento privado en poder de contraparte y sanción por deslealtad.", funcionesAsociadas := ["sancionContraparteExhibicionArt220"] }
  , { unidadId := "art-221", categoria := .definicion, resumen := "Definición de perito, acreditación del Consejo de la Judicatura y terna excepcional.", funcionesAsociadas := [] }
  , { unidadId := "art-222", categoria := .regla_derrotable, resumen := "Comparecencia obligatoria del perito, suspensión única por fuerza mayor y pérdida de eficacia.", funcionesAsociadas := ["informePericialConEficaciaArt222"] }
  , { unidadId := "art-223", categoria := .regla_determinista, resumen := "Objetividad e imparcialidad del perito y prueba de impugnación en audiencia.", funcionesAsociadas := ["admisiblePruebaImparcialidadPeritoArt223"] }
  , { unidadId := "art-224", categoria := .regla_determinista, resumen := "Seis elementos obligatorios del informe pericial y conclusiones claras.", funcionesAsociadas := ["informePericialCompletoArt224"] }
  , { unidadId := "art-225", categoria := .regla_determinista, resumen := "Peritaje ordenado judicialmente y notificación con al menos 10 días antes de audiencia.", funcionesAsociadas := ["notificacionInformePericialEnTerminoArt225"] }
  , { unidadId := "art-226", categoria := .regla_derrotable, resumen := "Debate de peritajes contradictorios, nuevo peritaje sorteado y cobertura CJ por escasos recursos.", funcionesAsociadas := ["procedeNuevoPeritajeYGratuitoArt226"] }
  , { unidadId := "art-227", categoria := .definicion, resumen := "Propósito de la prueba pericial y presentación de informe acreditado por parte.", funcionesAsociadas := [] }
  , { unidadId := "art-228", categoria := .estandar_abierto { unidadId := "art-228", conceptoIndeterminado := "conveniencia o necesidad de inspección judicial directa", motivoAbstencion := "La decisión de examinar directamente lugares, cosas o documentos depende de la apreciación discrecional del juzgador.", autoridadInterprete := "Juzgador de la causa" }, resumen := "Facultad discrecional de examen directo de lugares, cosas o documentos.", funcionesAsociadas := [] }
  , { unidadId := "art-229", categoria := .regla_derrotable, resumen := "Solicitud de inspección judicial y designación excepcional de perito si no basta percepción.", funcionesAsociadas := ["peritoEnInspeccionJudicialAdmisibleArt229"] }
  , { unidadId := "art-230", categoria := .regla_determinista, resumen := "Práctica de la inspección judicial, intervención de partes y razón con grabación en vídeo.", funcionesAsociadas := ["diligenciaInspeccionJudicialValidaArt230"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cogep_b2_apremio_total_acotado_180_dias_art137 :
    ∀ (r : Nat), (diasMaximosApremioTotalArt137 r).valor ≤ 180 := by
  intro r
  unfold diasMaximosApremioTotalArt137 apremioTotalMaximoDiasArt137
  exact Nat.min_le_right _ 180

theorem thm_cogep_b2_subsidiarios_y_discapacitados_exentos_apremio_art137 :
    ∀ (p : Nat) (da dp : Dias) (h : Horas) (b1 b2 : Bool),
      (b1 = true ∨ b2 = true) →
      apremioAlimentosProcedenteArt137 p b1 b2 da dp h = false := by
  intro p da dp h b1 b2 hb
  unfold apremioAlimentosProcedenteArt137
  rcases hb with rfl | rfl <;> simp

theorem thm_cogep_b2_reconvencion_prohibida_en_alimentos_art154 :
    ∀ (otraProhibicion : Bool),
      reconvencionProcedenteArt154 true otraProhibicion = false := by
  intro otraProhibicion
  rfl

theorem thm_cogep_b2_prueba_ilicta_inadmisible_art160 :
    ∀ (p u c v2 v3 : Bool),
      admisibilidadPruebaArt160 p u c true v2 v3 = false := by
  intro p u c v2 v3
  unfold admisibilidadPruebaArt160
  simp

theorem thm_cogep_b2_juramento_deferido_nunca_unica_prueba_art185 :
    ∀ (b1 b2 : Bool),
      juramentoDeferidoAdmisibleArt185 b1 b2 true = false := by
  intro b1 b2
  unfold juramentoDeferidoAdmisibleArt185
  simp

theorem thm_cogep_b2_incapaz_no_puede_prestar_juramento_decisorio_art184 :
    ∀ (disp pers : Bool),
      juramentoDecisorioValidoArt184 true disp pers = false := by
  intro disp pers
  rfl

theorem thm_cogep_b2_instrumento_privado_conserva_naturaleza_art218 :
    ∀ (b : Bool),
      mantieneNaturalezaPrivadaArt218 b = true := by
  intro b
  cases b <;> rfl

theorem thm_cogep_b2_providencia_preventiva_solo_no_suspensiva_art132 :
    ∀ (e : EfectoApelacionArt121),
      e ≠ .noSuspensivo →
      apelacionProvidenciaPreventivaEfectoArt132 e = false := by
  intro e he
  cases e with
  | suspensivo => rfl
  | noSuspensivo => contradiction
  | diferido => rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    actuacionPorMedioTecnologicoPermitidaArt116 true = true ∧
    actuacionPorMedioTecnologicoPermitidaArt116 false = false ∧
    presentacionDocumentosElectronicosArt117 false ⟨5⟩ = true ∧
    presentacionDocumentosElectronicosArt117 true ⟨0⟩ = true ∧
    presentacionDocumentosElectronicosArt117 true ⟨1⟩ = true ∧
    presentacionDocumentosElectronicosArt117 true ⟨2⟩ = false ∧
    accesoCopiaRegistroOGrabacionArt118 false true true false false = true ∧
    accesoCopiaRegistroOGrabacionArt118 false true false false false = false ∧
    accesoCopiaRegistroOGrabacionArt118 false false false true false = false ∧
    registroElectronicoValidoArt119 true true true = true ∧
    registroElectronicoValidoArt119 true false true = false ∧
    diligenciaPreparatoriaProcedenteArt120 true false true = true ∧
    diligenciaPreparatoriaProcedenteArt120 false false true = false ∧
    efectoApelacionDiligenciaPreparatoriaArt121 true true = some .suspensivo ∧
    efectoApelacionDiligenciaPreparatoriaArt121 false true = some .diferido ∧
    efectoApelacionDiligenciaPreparatoriaArt121 false false = none ∧
    diligenciaPreparatoriaTipificadaArt122 .exhibicionCosaOTestamentoOLibros true = true ∧
    diligenciaPreparatoriaTipificadaArt122 .declaracionTestimonialUrgente false = false ∧
    comparecenciaDiligenciaPreparatoriaArt123 true true = true ∧
    comparecenciaDiligenciaPreparatoriaArt123 true false = false ∧
    competenciaSecuestroORetencionArt124 true = true ∧
    competenciaSecuestroORetencionArt124 false = false ∧
    procedeSecuestroORetencionArt125 true true = true ∧
    procedeSecuestroORetencionArt125 true false = false ∧
    procedeProhibicionEnajenarInmuebleArt126 true true true = true ∧
    procedeProhibicionEnajenarInmuebleArt126 true true false = false ∧
    audienciaProvidenciaPreventivaEnTerminoArt127 ⟨47⟩ = true ∧
    audienciaProvidenciaPreventivaEnTerminoArt127 ⟨48⟩ = true ∧
    audienciaProvidenciaPreventivaEnTerminoArt127 ⟨49⟩ = false ∧
    inscripcionSobreInmuebleSecuestradoArt129 true true = true ∧
    inscripcionSobreInmuebleSecuestradoArt129 true false = false ∧
    impugnacionRetencionEnTerminoArt130 ⟨2⟩ = true ∧
    impugnacionRetencionEnTerminoArt130 ⟨3⟩ = true ∧
    impugnacionRetencionEnTerminoArt130 ⟨4⟩ = false ∧
    procedeArraigoArt131 true true false = true ∧
    procedeArraigoArt131 true true true = false ∧
    apelacionProvidenciaPreventivaEfectoArt132 .noSuspensivo = true ∧
    apelacionProvidenciaPreventivaEfectoArt132 .suspensivo = false ∧
    apelacionProvidenciaPreventivaEfectoArt132 .diferido = false ∧
    providenciaPreventivaCaducadaArt133 false ⟨14⟩ = false ∧
    providenciaPreventivaCaducadaArt133 false ⟨15⟩ = false ∧
    providenciaPreventivaCaducadaArt133 false ⟨16⟩ = true ∧
    providenciaPreventivaCaducadaArt133 true ⟨20⟩ = false := by
  decide

example :
    apremioPersonalAutorizadoArt135 true true = true ∧
    apremioPersonalAutorizadoArt135 true false = false ∧
    apremioEjecutableConPoliciaArt136 true true = true ∧
    apremioEjecutableConPoliciaArt136 false true = false ∧
    diasMaximosApremioTotalArt137 0 = ⟨30⟩ ∧
    diasMaximosApremioTotalArt137 1 = ⟨90⟩ ∧
    diasMaximosApremioTotalArt137 2 = ⟨150⟩ ∧
    diasMaximosApremioTotalArt137 3 = ⟨180⟩ ∧
    apremioAlimentosProcedenteArt137 1 false false ⟨10⟩ ⟨30⟩ ⟨8⟩ = false ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨9⟩ ⟨29⟩ ⟨8⟩ = true ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨10⟩ ⟨30⟩ ⟨8⟩ = true ∧
    apremioAlimentosProcedenteArt137 3 false false ⟨10⟩ ⟨30⟩ ⟨8⟩ = true ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨11⟩ ⟨30⟩ ⟨8⟩ = false ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨10⟩ ⟨31⟩ ⟨8⟩ = false ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨10⟩ ⟨30⟩ ⟨7⟩ = false ∧
    apremioAlimentosProcedenteArt137 2 false false ⟨10⟩ ⟨30⟩ ⟨9⟩ = false ∧
    cesacionApremioArt138 true true false = true ∧
    cesacionApremioArt138 false true false = false ∧
    cesacionApremioArt138 false false true = true ∧
    ordenApremioPersonalVigenteArt139 false false ⟨29⟩ = true ∧
    ordenApremioPersonalVigenteArt139 false false ⟨30⟩ = true ∧
    ordenApremioPersonalVigenteArt139 false false ⟨31⟩ = false ∧
    ordenApremioPersonalVigenteArt139 false true ⟨10⟩ = false ∧
    procedeApremioProvidenciaUrgenteArt140 true true = true ∧
    procedeApremioProvidenciaUrgenteArt140 false true = false := by
  decide

example :
    demandaCumpleRequisitosArt142 true true true true true = true ∧
    demandaCumpleRequisitosArt142 true true false true true = false ∧
    valorProbatorioDocumentosDemandaArt143 true = true ∧
    valorProbatorioDocumentosDemandaArt143 false = false ∧
    cuantiaArrendamientoOAlimentosArt144 true 11 ⟨100⟩ = ⟨1100⟩ ∧
    cuantiaArrendamientoOAlimentosArt144 true 12 ⟨100⟩ = ⟨1200⟩ ∧
    cuantiaArrendamientoOAlimentosArt144 true 13 ⟨100⟩ = ⟨1200⟩ ∧
    cuantiaArrendamientoOAlimentosArt144 false 6 ⟨100⟩ = ⟨1200⟩ ∧
    acumulacionPretensionesValidaArt145 true true true = true ∧
    acumulacionPretensionesValidaArt145 true false true = false ∧
    demandaInadmisibleArt147 true false = true ∧
    demandaInadmisibleArt147 false false = false ∧
    reformaDemandaAdmisibleArt148 true false false = true ∧
    reformaDemandaAdmisibleArt148 false true true = true ∧
    reformaDemandaAdmisibleArt148 false true false = false ∧
    efectosCalificacionDemandaArt149 true = (true, true) ∧
    cuantiaDemandaLaboralConjuntaArt150 true true [⟨500⟩, ⟨1200⟩] = some ⟨1200⟩ ∧
    cuantiaDemandaLaboralConjuntaArt150 false true [⟨500⟩] = none ∧
    plazosContestacionYPruebaArt151 false false ⟨2⟩ ⟨9⟩ = true ∧
    plazosContestacionYPruebaArt151 false false ⟨3⟩ ⟨10⟩ = true ∧
    plazosContestacionYPruebaArt151 false false ⟨4⟩ ⟨10⟩ = false ∧
    plazosContestacionYPruebaArt151 false false ⟨3⟩ ⟨11⟩ = false ∧
    plazosContestacionYPruebaArt151 true false ⟨1⟩ ⟨2⟩ = true ∧
    plazosContestacionYPruebaArt151 true false ⟨1⟩ ⟨3⟩ = true ∧
    plazosContestacionYPruebaArt151 true false ⟨2⟩ ⟨3⟩ = false ∧
    plazosContestacionYPruebaArt151 true false ⟨1⟩ ⟨4⟩ = false ∧
    plazosContestacionYPruebaArt151 true true ⟨1⟩ ⟨4⟩ = true ∧
    plazosContestacionYPruebaArt151 true true ⟨1⟩ ⟨5⟩ = true ∧
    plazosContestacionYPruebaArt151 true true ⟨1⟩ ⟨6⟩ = false ∧
    plazosContestacionYPruebaArt151 false true ⟨3⟩ ⟨9⟩ = true ∧
    plazosContestacionYPruebaArt151 false true ⟨3⟩ ⟨10⟩ = true ∧
    plazosContestacionYPruebaArt151 false true ⟨3⟩ ⟨11⟩ = false := by
  decide

example :
    anuncioPruebaContestacionValidoArt152 true true true = true ∧
    anuncioPruebaContestacionValidoArt152 true false true = false ∧
    excepcionPreviaAdmisibleArt153 .incompetencia = true ∧
    excepcionPreviaAdmisibleArt153 .otraNoPrevista = false ∧
    reconvencionProcedenteArt154 false false = true ∧
    reconvencionProcedenteArt154 true false = false ∧
    contestacionReconvencionValidaArt155 true = true ∧
    contestacionReconvencionValidaArt155 false = false ∧
    aclaracionContestacionYNoArchivoArt156 ⟨2⟩ true = (true, true) ∧
    aclaracionContestacionYNoArchivoArt156 ⟨3⟩ true = (true, true) ∧
    aclaracionContestacionYNoArchivoArt156 ⟨4⟩ true = (false, true) ∧
    apreciacionFaltaContestacionArt157 false false = true ∧
    apreciacionFaltaContestacionArt157 true false = false ∧
    pruebaDocumentalAdmisibleArt159 true false false = true ∧
    pruebaDocumentalAdmisibleArt159 true false true = false ∧
    admisibilidadPruebaArt160 true true true false false false = true ∧
    admisibilidadPruebaArt160 true true true false true false = false ∧
    pruebaDerechoExtranjeroValidaArt162 true false = true ∧
    pruebaDerechoExtranjeroValidaArt162 true true = false ∧
    requierePruebaHechoArt163 .controvertidoNoAdmitido = true ∧
    requierePruebaHechoArt163 .notorioOPublicamenteEvidente = false ∧
    garantizadoDerechoContradiccionArt165 true true = true ∧
    garantizadoDerechoContradiccionArt165 false true = false ∧
    solicitudPruebaNuevaEnOportunidadArt166 true true = true ∧
    solicitudPruebaNuevaEnOportunidadArt166 false true = false ∧
    viaPruebaExtranjeroArt167 true true = .consularTelematica ∧
    viaPruebaExtranjeroArt167 false true = .exhortoOCartaRogatoria ∧
    suspensionPruebaOficioValidaArt168 true ⟨14⟩ = true ∧
    suspensionPruebaOficioValidaArt168 true ⟨15⟩ = true ∧
    suspensionPruebaOficioValidaArt168 true ⟨16⟩ = false ∧
    cargaPruebaDemandadoArt169 .familiaAlimentosIngresos false = true ∧
    cargaPruebaDemandadoArt169 .general false = false ∧
    actuacionObjetableArt170 false false true = true ∧
    actuacionObjetableArt170 false false false = false ∧
    pruebaTrasladadaAdmisibleArt171 true true false = true ∧
    pruebaTrasladadaAdmisibleArt171 true true true = false ∧
    procedeSancionFalsedadArt173 true false = true ∧
    procedeSancionFalsedadArt173 false false = false := by
  decide

example :
    puedeAbstenerseDeclararArt175 false false false 1 0 = true ∧
    puedeAbstenerseDeclararArt175 false false false 4 0 = true ∧
    puedeAbstenerseDeclararArt175 false false false 5 0 = false ∧
    puedeAbstenerseDeclararArt175 false false false 0 1 = true ∧
    puedeAbstenerseDeclararArt175 false false false 0 2 = true ∧
    puedeAbstenerseDeclararArt175 false false false 0 3 = false ∧
    puedeAbstenerseDeclararArt175 true true false 0 0 = false ∧
    puedeAbstenerseDeclararArt175 false true true 0 0 = true ∧
    preguntaObjetableArt176 true false false = true ∧
    preguntaObjetableArt176 true true false = false ∧
    modalidadDeclaracionArt177 true false false = some .oralConJuramentoYDefensor ∧
    modalidadDeclaracionArt177 true true false = some .nnaSinJuramentoConRepresentante ∧
    modalidadDeclaracionArt177 true false true = some .informeConJuramentoAltoFuncionario ∧
    modalidadDeclaracionArt177 false false false = none ∧
    lecturaNotasPermitidaArt178 true = true ∧
    lecturaNotasPermitidaArt178 false = false ∧
    incomunicacionTestigosCumplidaArt179 true true = true ∧
    incomunicacionTestigosCumplidaArt179 true false = false ∧
    declaracionDiscapacidadAuditivaValidaArt180 false true = true ∧
    declaracionDiscapacidadAuditivaValidaArt180 false false = false ∧
    procedeTestimonioAnticipadoArt181 true true = true ∧
    procedeTestimonioAnticipadoArt181 true false = false ∧
    remisionFiscaliaFalsoTestimonioArt182 true = true ∧
    remisionFiscaliaFalsoTestimonioArt182 false = false ∧
    terminaProcesoPorVerdadDemandaArt183 true = true ∧
    terminaProcesoPorVerdadDemandaArt183 false = false ∧
    juramentoDecisorioValidoArt184 false true true = true ∧
    juramentoDecisorioValidoArt184 true true true = false ∧
    juramentoDeferidoAdmisibleArt185 true true false = true ∧
    juramentoDeferidoAdmisibleArt185 true true true = false ∧
    declaracionParteIndivisibleArt187 false = true ∧
    declaracionParteIndivisibleArt187 true = false ∧
    oportunidadDeclaracionParteValidaArt188 false true = true ∧
    oportunidadDeclaracionParteValidaArt188 false false = false ∧
    habilitadoComoTestigoArt189 false false false = true ∧
    habilitadoComoTestigoArt189 false false true = false ∧
    anuncioTestigoValidoArt190 true true = true ∧
    anuncioTestigoValidoArt190 true false = false ∧
    notificacionTestigoValidaArt191 true ⟨2⟩ = false ∧
    notificacionTestigoValidaArt191 true ⟨3⟩ = true ∧
    notificacionTestigoValidaArt191 true ⟨4⟩ = true ∧
    costoTrasladoTestigoCargoSolicitanteArt192 true = true := by
  decide

example :
    documentoAdmisibleEnFormaArt194 false false true = true ∧
    documentoAdmisibleEnFormaArt194 false false false = false ∧
    documentoAutenticoHacePruebaArt195 false false false = true ∧
    documentoAutenticoHacePruebaArt195 true false false = false ∧
    documentoFisicoDestruibleArt196 true false ⟨29⟩ = false ∧
    documentoFisicoDestruibleArt196 true false ⟨30⟩ = false ∧
    documentoFisicoDestruibleArt196 true false ⟨31⟩ = true ∧
    documentoParcialmenteDestruidoAdmisibleArt197 true = true ∧
    documentoParcialmenteDestruidoAdmisibleArt197 false = false ∧
    incidenteFalsedadValidoArt198 true true = true ∧
    incidenteFalsedadValidoArt198 false true = false ∧
    apreciacionDocumentoIndivisibleArt199 true = true ∧
    apreciacionDocumentoIndivisibleArt199 false = false ∧
    documentoIdiomaExtranjeroApreciableArt200 false true = true ∧
    documentoIdiomaExtranjeroApreciableArt200 false false = false ∧
    documentoExtranjeroAutenticadoArt201 true false false false = true ∧
    documentoExtranjeroAutenticadoArt201 false false false false = false ∧
    documentoElectronicoEsOriginalArt202 true false = true ∧
    documentoElectronicoEsOriginalArt202 false false = false ∧
    pruebaGranVolumenEnTerminoArt204 true false ⟨14⟩ = false ∧
    pruebaGranVolumenEnTerminoArt204 true false ⟨15⟩ = true ∧
    pruebaGranVolumenEnTerminoArt204 true false ⟨16⟩ = true ∧
    pruebaGranVolumenEnTerminoArt204 false false ⟨9⟩ = false ∧
    pruebaGranVolumenEnTerminoArt204 false false ⟨10⟩ = true ∧
    pruebaGranVolumenEnTerminoArt204 false false ⟨11⟩ = true ∧
    pruebaGranVolumenEnTerminoArt204 false true ⟨4⟩ = false ∧
    pruebaGranVolumenEnTerminoArt204 false true ⟨5⟩ = true ∧
    pruebaGranVolumenEnTerminoArt204 false true ⟨6⟩ = true := by
  decide

example :
    documentoPublicoPartesEsencialesArt206 true true true true true = true ∧
    documentoPublicoPartesEsencialesArt206 true true true false true = false ∧
    documentoPublicoLegalmenteActuadoArt207 true true = true ∧
    documentoPublicoLegalmenteActuadoArt207 true false = false ∧
    alcanceFeInstrumentoPublicoArt208 true false = true ∧
    alcanceFeInstrumentoPublicoArt208 false false = false ∧
    procedeReposicionDocumentoPublicoArt209 true true = true ∧
    procedeReposicionDocumentoPublicoArt209 true false = false ∧
    procedeRenovacionProtocoloArt210 true true = true ∧
    procedeRenovacionProtocoloArt210 true false = false ∧
    compulsaHaceFeArt211 true false = true ∧
    compulsaHaceFeArt211 false false = false ∧
    prevaleceMatrizOCopiaArt213 true = true ∧
    prevaleceMatrizOCopiaArt213 false = false ∧
    puedePromoverAccionPenalFalsedadArt214 true false = false ∧
    puedePromoverAccionPenalFalsedadArt214 true true = true ∧
    documentoPublicoEsNuloArt215 false = true ∧
    documentoPublicoEsNuloArt215 true = false ∧
    reconocimientoFirmaValidoArt217 true true = true ∧
    reconocimientoFirmaValidoArt217 false true = false ∧
    mantieneNaturalezaPrivadaArt218 true = true ∧
    sancionTerceroExhibicionArt219 true true = true ∧
    sancionTerceroExhibicionArt219 true false = false ∧
    sancionContraparteExhibicionArt220 true false false = true ∧
    sancionContraparteExhibicionArt220 true false true = false ∧
    informePericialConEficaciaArt222 false false = false ∧
    informePericialConEficaciaArt222 false true = true ∧
    admisiblePruebaImparcialidadPeritoArt223 true = true ∧
    informePericialCompletoArt224 true true true true true true = true ∧
    informePericialCompletoArt224 true true false true true true = false ∧
    notificacionInformePericialEnTerminoArt225 ⟨9⟩ = false ∧
    notificacionInformePericialEnTerminoArt225 ⟨10⟩ = true ∧
    notificacionInformePericialEnTerminoArt225 ⟨11⟩ = true ∧
    procedeNuevoPeritajeYGratuitoArt226 true true = (true, true) ∧
    peritoEnInspeccionJudicialAdmisibleArt229 false = true ∧
    peritoEnInspeccionJudicialAdmisibleArt229 true = false ∧
    diligenciaInspeccionJudicialValidaArt230 true true true = true ∧
    diligenciaInspeccionJudicialValidaArt230 true false true = false := by
  decide

end LeyesEc.Fase7B.NivelA.COGEP.Bloque02
