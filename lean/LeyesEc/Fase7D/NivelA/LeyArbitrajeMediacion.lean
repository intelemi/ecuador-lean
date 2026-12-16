import LeyesEc.Fase7B.Comun
import LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion.Bloque01

/-!
# LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion

Formalización artesanal profunda del núcleo de la Ley de Arbitraje y Mediación: convenio arbitral escrito (Art. 5), designación de árbitros en 3 días término (Art. 16), plazo máximo de 150 días (+150 prórroga = 300 días) para expedir el laudo (Art. 25), acción de nulidad de laudo arbitral en 10 días término, remisión en 3 días y resolución en 30 días (Art. 31), y mediación transigible con acta con efecto de sentencia ejecutoriada (Arts. 43 y 47).

- Norma: **Ley de Arbitraje y Mediación** (`ley-de-arbitraje-y-mediacion`, `67/67` unidades)
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `artesanal-neon` (núcleo estructural artesanal profundo en Lean 4.36.0 puro,
  0 pruebas pendientes, 0 postulados externos, 0 evaluación nativa, 0 constantes muertas, fronteras `x-1/x/x+1`).
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "ley-de-arbitraje-y-mediacion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .artesanalNeon

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 67
  , fechaVigenciaDesde := 20061214
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "disposicion-derogatoria-primera", "disposicion-derogatoria-segunda", "disposicion-final-unica" ]

/-- Art. 5 LAM: el convenio arbitral debe constar por escrito sobre controversia transigible. -/
def convenioArbitralValidoArt5 (constaPorEscrito materiaTransigible : Bool) : Bool :=
  constaPorEscrito && materiaTransigible

/-- Art. 16 LAM: término de 3 días para designar árbitros principales y alterno de común acuerdo. -/
def terminoDesignacionArbitrosDiasArt16 : Nat := 3

def designacionArbitrosEnTerminoArt16 (diasTermino : Dias) : Bool :=
  decide (diasTermino.valor ≤ terminoDesignacionArbitrosDiasArt16)

/-- Art. 25 LAM: término máximo de 150 días para expedir el laudo, prorrogable hasta por otro período igual (300 días máx.). -/
def terminoBaseLaudoDiasArt25 : Nat := 150

def laudoExpedidoEnTerminoArt25 (diasTermino : Dias) (prorrogaAutorizada : Bool) : Bool :=
  let tope := if prorrogaAutorizada then terminoBaseLaudoDiasArt25 + terminoBaseLaudoDiasArt25 else terminoBaseLaudoDiasArt25
  decide (diasTermino.valor ≤ tope)

/-- Art. 31 LAM: acción de nulidad de laudo arbitral en el término estricto de 10 días desde ejecutoria;
    remisión en 3 días y resolución judicial en 30 días. -/
def terminoAccionNulidadLaudoDiasArt31 : Nat := 10
def terminoRemisionNulidadDiasArt31 : Nat := 3
def terminoResolucionNulidadDiasArt31 : Nat := 30

def accionNulidadLaudoAdmisibleArt31 (diasDesdeEjecutoria : Dias) (invocaCausalTaxativa : Bool) : Bool :=
  invocaCausalTaxativa && decide (diasDesdeEjecutoria.valor ≤ terminoAccionNulidadLaudoDiasArt31)

def tramiteNulidadEnTerminosArt31 (diasRemision diasResolucion : Dias) : Bool :=
  decide (diasRemision.valor ≤ terminoRemisionNulidadDiasArt31 &&
          diasResolucion.valor ≤ terminoResolucionNulidadDiasArt31)

/-- Arts. 43 y 47 LAM: acta de mediación válida en materia transigible con firmas de partes y mediador. -/
def actaMediacionValidaArt47 (materiaTransigible firmaPartes firmaMediador : Bool) : Bool :=
  materiaTransigible && firmaPartes && firmaMediador

def clasificacion : List EntradaClasificacion :=
  [
  { unidadId := "art-1", categoria := .no_operativa, resumen := "Definición programática del sistema arbitral.", funcionesAsociadas := [] },
  { unidadId := "art-2", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Definición de arbitraje administrado e independiente.", funcionesAsociadas := ["Bloque01.ModalidadArbitrajeArt2", "Bloque01.esArbitrajeAdministradoArt2"] },
  { unidadId := "art-3", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Arbitraje en equidad (por defecto) o en derecho (árbitros abogados).", funcionesAsociadas := ["Bloque01.TipoLaudoArt3", "Bloque01.decisionArbitralPorDefectoArt3", "Bloque01.arbitroCumpleRequisitoProfesionArt3"] },
  { unidadId := "art-4", categoria := .regla_mixta, resumen := "[autoformalizado-hydrogen-auditado] Capacidad para transigir y 4 requisitos adicionales de validez para el sector público.", funcionesAsociadas := ["Bloque01.capacidadArbitrajeValidaArt4"] },
  { unidadId := "art-5", categoria := .regla_determinista, resumen := "Requisitos de validez del convenio arbitral (escrito y materia transigible).", funcionesAsociadas := ["convenioArbitralValidoArt5"] },
  { unidadId := "art-6", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Constancia documental del convenio arbitral en documento único o comunicaciones escritas.", funcionesAsociadas := ["Bloque01.existeConvenioArbitralEscritoArt6"] },
  { unidadId := "art-7", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Inhibición judicial obligatoria por convenio arbitral, principio pro-arbitraje y notificación en 2 días.", funcionesAsociadas := ["Bloque01.terminoNotificacionInhibicionDiasArt7", "Bloque01.juezDebeInhibirseArt7", "Bloque01.notificacionInhibicionEnTerminoArt7"] },
  { unidadId := "art-8", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Renuncia expresa o tácita al convenio arbitral y prueba de excepción en 3 días.", funcionesAsociadas := ["Bloque01.terminoPruebaExcepcionConvenioDiasArt8", "Bloque01.existeRenunciaConvenioArt8", "Bloque01.pruebaExcepcionEnTerminoArt8"] },
  { unidadId := "art-9", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Medidas cautelares arbitrales, suspensión por caución suficiente y ejecución sin renuncia.", funcionesAsociadas := ["Bloque01.medidaCautelarArbitralValidaArt9", "Bloque01.ejecucionCautelarSinRenunciaArt9"] },
  { unidadId := "art-10", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos formales y documentales de la demanda arbitral.", funcionesAsociadas := ["Bloque01.RequisitosDemandaArbitralArt10", "Bloque01.demandaArbitralCompletaArt10"] },
  { unidadId := "art-11", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Citación en 5 días, contestación en 10 días y citación por prensa (2 publicaciones y 10 días).", funcionesAsociadas := ["Bloque01.plazoCitacionDiasArt11", "Bloque01.terminoContestacionDiasArt11", "Bloque01.numPublicacionesPrensaArt11", "Bloque01.terminoComparecenciaPublicacionDiasArt11", "Bloque01.citacionYContestacionEnTerminoArt11"] },
  { unidadId := "art-12", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Término extraordinario hasta el doble del ordinario y reconvención con 10 días para contestar.", funcionesAsociadas := ["Bloque01.multiplicadorTerminoExtraordinarioArt12", "Bloque01.terminoContestacionReconvencionDiasArt12", "Bloque01.terminoExtraordinarioValidoArt12", "Bloque01.reconvencionYContestacionValidaArt12"] },
  { unidadId := "art-13", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Modificación de demanda/contestación por 1 sola vez en 5 días y contestación en 3 días.", funcionesAsociadas := ["Bloque01.maxModificacionesArt13", "Bloque01.terminoModificacionDiasArt13", "Bloque01.terminoContestacionModificacionDiasArt13", "Bloque01.modificacionDemandaValidaArt13"] },
  { unidadId := "art-14", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Continuación del arbitraje ante no comparecencia del demandado citado.", funcionesAsociadas := ["Bloque01.arbitrajeContinuaSinDemandadoArt14"] },
  { unidadId := "art-15", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Audiencia de mediación arbitral, acta con fuerza de sentencia ejecutoriada y rebeldía.", funcionesAsociadas := ["Bloque01.efectoActaMediacionEnArbitrajeArt15"] },
  { unidadId := "art-16", categoria := .regla_determinista, resumen := "Término de 3 días para designación de árbitros tras falta de acuerdo en mediación.", funcionesAsociadas := ["terminoDesignacionArbitrosDiasArt16", "designacionArbitrosEnTerminoArt16"] },
  { unidadId := "art-17", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Constitución del tribunal con 3 principales y 1 alterno y aceptación en 3 días.", funcionesAsociadas := ["Bloque01.numArbitrosPrincipalesArt17", "Bloque01.numArbitrosAlternosArt17", "Bloque01.terminoAceptacionArbitroDiasArt17", "Bloque01.conformacionYAceptacionTribunalValidaArt17"] },
  { unidadId := "art-18", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Obligación irrestricta y responsabilidad por daños tras aceptar salvo impedimento justificado.", funcionesAsociadas := ["Bloque01.arbitroResponsablePorIncumplimientoArt18"] },
  { unidadId := "art-19", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Capacidad para actuar como árbitro, causales de excusa e informe de inhabilidad.", funcionesAsociadas := ["Bloque01.puedeActuarComoArbitroArt19"] },
  { unidadId := "art-20", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sustitución de árbitros inhabilitados y principalización del alterno.", funcionesAsociadas := ["Bloque01.reemplazoArbitroProcedeArt20"] },
  { unidadId := "art-21", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Causales, límites y órganos competentes para resolver la recusación de árbitros.", funcionesAsociadas := ["Bloque01.OrganoResuelveRecusacionArt21", "Bloque01.recusacionArbitroAdmisibleArt21", "Bloque01.organoResolutorRecusacionArt21"] },
  { unidadId := "art-22", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Audiencia de sustanciación, competencia arbitral propia y práctica de pruebas.", funcionesAsociadas := ["Bloque01.audienciaSustanciacionValidaArt22"] },
  { unidadId := "art-23", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Práctica de pruebas adicionales antes de expedir el laudo.", funcionesAsociadas := ["Bloque01.diligenciaProbatoriaAdicionalValidaArt23"] },
  { unidadId := "art-24", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Audiencia en estrados para alegatos a solicitud de parte.", funcionesAsociadas := ["Bloque01.audienciaEstradosProcedeArt24"] },
  { unidadId := "art-25", categoria := .regla_determinista, resumen := "Término máximo de 150 días para expedir laudo arbitral, prorrogable hasta 300 días.", funcionesAsociadas := ["terminoBaseLaudoDiasArt25", "laudoExpedidoEnTerminoArt25"] },
  { unidadId := "art-26", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Adopción del laudo por mayoría de votos y voto salvado fundamentado.", funcionesAsociadas := ["Bloque01.laudoAdoptadoPorMayoriaArt26"] },
  { unidadId := "art-27", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Validez del laudo cuando un árbitro se rehúsa o está inhabilitado para firmar.", funcionesAsociadas := ["Bloque01.laudoValidoSinFirmaDisidenteArt27"] },
  { unidadId := "art-28", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Efectos de laudo arbitral de la transacción escrita celebrada en el proceso.", funcionesAsociadas := ["Bloque01.transaccionTieneEfectoLaudoArt28"] },
  { unidadId := "art-29", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Lectura del laudo en audiencia y entrega de copia a las partes.", funcionesAsociadas := ["Bloque01.notificacionLaudoEnAudienciaValidaArt29"] },
  { unidadId := "art-30", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inapelabilidad del laudo; aclaración o ampliación en 3 días y resolución en 10 días.", funcionesAsociadas := ["Bloque01.terminoAclaracionLaudoDiasArt30", "Bloque01.terminoResolucionAclaracionDiasArt30", "Bloque01.aclaracionLaudoEnTerminosArt30"] },
  { unidadId := "art-31", categoria := .regla_determinista, resumen := "Acción de nulidad de laudo arbitral: 5 causales taxativas, término de 10 días, remisión 3 días y fallo 30 días.", funcionesAsociadas := ["terminoAccionNulidadLaudoDiasArt31", "terminoRemisionNulidadDiasArt31", "terminoResolucionNulidadDiasArt31", "accionNulidadLaudoAdmisibleArt31", "tramiteNulidadEnTerminosArt31"] },
  { unidadId := "art-32", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Ejecución del laudo por apremio sin más excepciones que las posteriores a su expedición.", funcionesAsociadas := ["Bloque01.excepcionEjecucionLaudoAdmisibleArt32"] },
  { unidadId := "art-33", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Rechazo de incidentes dilatorios con multa de 10 a 100 salarios mínimos vitales generales.", funcionesAsociadas := ["Bloque01.multaMinIncidentesSMVGArt33", "Bloque01.multaMaxIncidentesSMVGArt33", "Bloque01.multaIncidenteDilatorioValidaArt33"] },
  { unidadId := "art-34", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Pacto de confidencialidad arbitral y reserva de copias.", funcionesAsociadas := ["Bloque01.entregaCopiaConfidencialPermitidaArt34"] },
  { unidadId := "art-35", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Reglas subsidiarias para determinar el lugar del arbitraje y sede de diligencias.", funcionesAsociadas := ["Bloque01.CriterioLugarArbitrajeArt35", "Bloque01.lugarArbitrajeValidoArt35"] },
  { unidadId := "art-36", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Idioma castellano del procedimiento y traducción de documentos.", funcionesAsociadas := ["Bloque01.documentoIdiomaValidoArt36"] },
  { unidadId := "art-37", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Supletoriedad de Códigos Civil, de Procedimiento Civil y de Comercio en arbitraje en derecho.", funcionesAsociadas := ["Bloque01.aplicaNormaSupletoriaArt37"] },
  { unidadId := "art-38", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sujeción del arbitraje a la ley, reglamento del centro, convenio o elección de partes.", funcionesAsociadas := ["Bloque01.sujecionProcedimientoArbitralArt38"] },
  { unidadId := "art-39", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Creación de centros de arbitraje, registro en Consejo de la Judicatura y cancelación.", funcionesAsociadas := ["Bloque01.centroArbitrajeHabilitadoArt39"] },
  { unidadId := "art-40", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contenido mínimo reglamentario de centros y vigencia máxima de 2 años de listas.", funcionesAsociadas := ["Bloque01.vigenciaMaxListasArbitrosAniosArt40", "Bloque01.reglamentoCentroArbitrajeValidoArt40"] },
  { unidadId := "art-41", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Presupuestos alternativos del arbitraje internacional pactado.", funcionesAsociadas := ["Bloque01.arbitrajeInternacionalAdmisibleArt41"] },
  { unidadId := "art-42", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Régimen del arbitraje internacional y autorización más informe PGE en sector público.", funcionesAsociadas := ["Bloque01.arbitrajeInternacionalSectorPublicoValidoArt42"] },
  { unidadId := "art-43", categoria := .no_operativa, resumen := "Definición general del procedimiento de mediación.", funcionesAsociadas := [] },
  { unidadId := "art-44", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Capacidad para acudir a mediación y representación delegable del sector público.", funcionesAsociadas := ["Bloque01.legitimadoMediacionArt44"] },
  { unidadId := "art-45", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Requisitos escritos de la solicitud de mediación.", funcionesAsociadas := ["Bloque01.solicitudMediacionValidaArt45"] },
  { unidadId := "art-46", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Procedencia de mediación, prueba de excepción en 3 días y mediación intraprocesal en 15 días.", funcionesAsociadas := ["Bloque01.ModalidadProcedenciaMediacionArt46", "Bloque01.terminoPruebaExcepcionMediacionDiasArt46", "Bloque01.terminoMediacionIntraprocesalDiasArt46", "Bloque01.mediacionProcedeYEnTerminoArt46"] },
  { unidadId := "art-47", categoria := .regla_determinista, resumen := "Validez formal del acta de mediación (materia transigible y firmas de partes y mediador).", funcionesAsociadas := ["actaMediacionValidaArt47"] },
  { unidadId := "art-48", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Habilitación de mediadores de centro o independientes con autorización escrita.", funcionesAsociadas := ["Bloque01.mediadorHabilitadoArt48"] },
  { unidadId := "art-49", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inhabilidad posterior del mediador y prohibición de comparecer como testigo.", funcionesAsociadas := ["Bloque01.mediadorInhabilitadoPosteriorArt49"] },
  { unidadId := "art-50", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Confidencialidad de la mediación salvo renuncia de común acuerdo.", funcionesAsociadas := ["Bloque01.confidencialidadMediacionAplicaArt50"] },
  { unidadId := "art-51", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Segunda convocatoria y constancia de imposibilidad de mediación.", funcionesAsociadas := ["Bloque01.imposibilidadMediacionProcedeArt51"] },
  { unidadId := "art-52", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Organización de centros de mediación y registro en el Consejo de la Judicatura.", funcionesAsociadas := ["Bloque01.centroMediacionRegistradoValidoArt52"] },
  { unidadId := "art-53", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Sede de centros de mediación y aval universitario para capacitación.", funcionesAsociadas := ["Bloque01.centroMediacionCumpleInfraestructuraYAvalArt53"] },
  { unidadId := "art-54", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Contenido mínimo del reglamento de los centros de mediación.", funcionesAsociadas := ["Bloque01.reglamentoCentroMediacionValidoArt54"] },
  { unidadId := "art-55", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Sinonimia legal entre mediación y conciliación extrajudicial.", funcionesAsociadas := ["Bloque01.MecanismoAlternativoArt55", "Bloque01.esSinonimoMediacionArt55"] },
  { unidadId := "art-56", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Inmunidad de jueces por proponer fórmulas de arreglo en conciliación.", funcionesAsociadas := ["Bloque01.juezInmunePorPropuestaArregloArt56"] },
  { unidadId := "art-57", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Libertad del centro de mediación de no prestar servicios ante impago de honorarios.", funcionesAsociadas := ["Bloque01.centroPuedeRehusarPorImpagoArt57"] },
  { unidadId := "art-58", categoria := .definicion, resumen := "[autoformalizado-hydrogen-auditado] Reconocimiento legal de la mediación comunitaria.", funcionesAsociadas := ["Bloque01.esMediacionComunitariaReconocidaArt58"] },
  { unidadId := "art-59", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Centros comunitarios y equivalencia jurídica de sus acuerdos.", funcionesAsociadas := ["Bloque01.acuerdoMediacionComunitariaValidoArt59"] },
  { unidadId := "art-60", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Prevalencia de la Ley por su carácter de especial.", funcionesAsociadas := ["Bloque01.prevaleceLeyArbitrajeArt60"] },
  { unidadId := "art-61", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Plazo presidencial de 90 días para expedir el reglamento de aplicación.", funcionesAsociadas := ["Bloque01.plazoReglamentoLAM_DiasArt61", "Bloque01.reglamentoExpedidoEnPlazoArt61"] },
  { unidadId := "art-62", categoria := .regla_derrotable, resumen := "[autoformalizado-hydrogen-auditado] Aplicación a convenios arbitrales anteriores si no inició el procedimiento.", funcionesAsociadas := ["Bloque01.aplicaLeyAConvenioAnteriorArt62"] },
  { unidadId := "art-63", categoria := .regla_determinista, resumen := "[autoformalizado-hydrogen-auditado] Obligación de registro de centros de mediación preexistentes.", funcionesAsociadas := ["Bloque01.centroPreexistenteHabilitadoArt63"] },
  { unidadId := "art-64", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Disposición transitoria histórica de suplencia por cortes superiores.", funcionesAsociadas := [] },
  { unidadId := "disposicion-derogatoria-primera", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derogatoria expresa de la Ley de Arbitraje Comercial 735 de 1963.", funcionesAsociadas := [] },
  { unidadId := "disposicion-derogatoria-segunda", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Derogatoria expresa de la Sección XV del Título I de la Ley Orgánica de la Función Judicial.", funcionesAsociadas := [] },
  { unidadId := "disposicion-final-unica", categoria := .no_operativa, resumen := "[autoformalizado-hydrogen-auditado] Vigencia desde su publicación en el Registro Oficial y fuentes de codificación.", funcionesAsociadas := [] }
  ]

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_lam_nulidad_fuera_10_dias_inadmisible :
    ∀ (d : Nat) (c : Bool), d > 10 → accionNulidadLaudoAdmisibleArt31 ⟨d⟩ c = false := by
  intro d c h
  unfold accionNulidadLaudoAdmisibleArt31 terminoAccionNulidadLaudoDiasArt31
  cases c
  · rfl
  · simp only [Bool.true_and, decide_eq_false_iff_not]; omega

theorem thm_lam_laudo_prorrogado_tope_300 :
    ∀ (d : Nat), d > 300 → laudoExpedidoEnTerminoArt25 ⟨d⟩ true = false := by
  intro d h
  unfold laudoExpedidoEnTerminoArt25 terminoBaseLaudoDiasArt25
  simp only [↓reduceIte, decide_eq_false_iff_not]
  omega

example :
    convenioArbitralValidoArt5 true true = true ∧
    convenioArbitralValidoArt5 false true = false ∧
    designacionArbitrosEnTerminoArt16 ⟨2⟩ = true ∧
    designacionArbitrosEnTerminoArt16 ⟨3⟩ = true ∧
    designacionArbitrosEnTerminoArt16 ⟨4⟩ = false ∧
    laudoExpedidoEnTerminoArt25 ⟨149⟩ false = true ∧
    laudoExpedidoEnTerminoArt25 ⟨150⟩ false = true ∧
    laudoExpedidoEnTerminoArt25 ⟨151⟩ false = false ∧
    laudoExpedidoEnTerminoArt25 ⟨300⟩ true = true ∧
    laudoExpedidoEnTerminoArt25 ⟨301⟩ true = false ∧
    accionNulidadLaudoAdmisibleArt31 ⟨9⟩ true = true ∧
    accionNulidadLaudoAdmisibleArt31 ⟨10⟩ true = true ∧
    accionNulidadLaudoAdmisibleArt31 ⟨11⟩ true = false ∧
    tramiteNulidadEnTerminosArt31 ⟨3⟩ ⟨30⟩ = true ∧
    tramiteNulidadEnTerminosArt31 ⟨4⟩ ⟨30⟩ = false ∧
    tramiteNulidadEnTerminosArt31 ⟨3⟩ ⟨31⟩ = false ∧
    actaMediacionValidaArt47 true true true = true ∧
    actaMediacionValidaArt47 true true false = false := by
  decide

theorem thm_cero_pendiente_granular :
    clasificacion.all (fun e => match e.categoria with | .pendiente_granular => false | _ => true) = true := by
  decide

theorem thm_bloques_granulares_tier_auditado :
    Bloque01.tierFormalizacion = .autoformalizadoHydrogenAuditado := by
  decide

end LeyesEc.Fase7D.NivelA.LeyArbitrajeMediacion
