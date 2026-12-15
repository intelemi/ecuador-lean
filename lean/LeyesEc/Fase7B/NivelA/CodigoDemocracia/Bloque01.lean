import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque01

Formalización granular integral de las 98 unidades del Bloque01 de la
**Ley Orgánica Electoral y de Organizaciones Políticas (Código de la Democracia)**
(`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador`):
- Principios, derechos y garantías de participación, paridad y cuota juvenil del 25 %
  (Arts. 2–10, 12–17, 19, 21–23)
- Consejo Nacional Electoral, Juntas Electorales y Juntas Receptoras del Voto nacionales
  y del exterior, Delegaciones Provinciales (Arts. 24–39, 43–60)
- Tribunal Contencioso Electoral: integración, quórum de 3/5, fuero, competencias,
  Secretaría General (Arts. 61–76)
- Registro y padrones electorales, convocatoria a elecciones, segunda vuelta (40 % + 10 pp),
  posesiones, reelección, primarias, requisitos, inhabilidades, objeciones e impugnaciones
  de candidaturas (Arts. 78–85, 87–98, 100–107).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String :=
  "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador"
def codigoPadre : String := "CodigoDemocracia"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8"
  , "art-9", "art-10", "art-12", "art-13", "art-14", "art-15", "art-16"
  , "art-17", "art-19", "art-21", "art-22", "art-23", "art-24", "art-25"
  , "art-26", "art-27", "art-28", "art-29", "art-30", "art-31", "art-32"
  , "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49"
  , "art-50", "art-51", "art-52", "art-53", "art-54", "art-55", "art-56"
  , "art-57", "art-58", "art-59", "art-60", "art-61", "art-62", "art-63"
  , "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-78"
  , "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-84-1"
  , "art-85", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92"
  , "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 25 Código de la Democracia: categorías de atribuciones del CNE. -/
inductive AmbitoFuncionCNE_Art25 where
  | organizacionYEscrutinioElectoral
  | democraciaDirecta
  | resolucionAdministrativaYContravenciones
  | controlGastoYFinanciamiento
  | registroOrganizacionesPoliticas
  | registroElectoralYEstadisticas
  | prevencionViolenciaPoliticaGenero
  deriving DecidableEq, Repr, BEq

/-- Art. 32 Código de la Democracia: atribuciones de la Presidencia del CNE. -/
inductive AtribucionPresidenciaCNE_Art32 where
  | representacionLegalYNominadora
  | convocarYPresidirPleno
  | suscribirContratosYConvenios
  | sancionesAdministrativas
  | informeAnualAsamblea
  | planPrevencionViolenciaGenero
  deriving DecidableEq, Repr, BEq

/-- Art. 71 Código de la Democracia: atribuciones de la Presidencia del TCE. -/
inductive AtribucionPresidenciaTCE_Art71 where
  | representacionLegalYNominadora
  | convocarYPresidirPleno
  | sancionesAdministrativas
  | ternaSecretariaGeneral
  | informeAnualViaCNE_Asamblea
  deriving DecidableEq, Repr, BEq

/-- Art. 76 Código de la Democracia: atribuciones de la Secretaría General del TCE. -/
inductive AtribucionSecretariaTCE_Art76 where
  | actasYQuorumPleno
  | despachoYCorrespondencia
  | fePublicaYCertificaciones
  | custodiaArchivoTCE
  deriving DecidableEq, Repr, BEq

/-- Art. 14 Código de la Democracia: causales de suspensión de derechos políticos. -/
inductive CausalSuspensionDerechosArt14 where
  | interdiccionJudicialGeneral
  | insolvenciaOQuiebraNoFraudulenta
  | sentenciaPenalPrivativaLibertadEjecutoriada
  | sancionEjecutoriadaTCE
  deriving DecidableEq, Repr, BEq

/-- Art. 91 Código de la Democracia: dignidades con fecha específica de posesión. -/
inductive DignidadPosesionArt91 where
  | presidenteYVicepresidente
  | asambleistaOGobernadorRegional
  | parlamentarioAndino
  | autoridadSeccionalLocal
  deriving DecidableEq, Repr, BEq

/-- Art. 95 Código de la Democracia: nivel de dignidad para edad mínima de candidatura. -/
inductive NivelDignidadCandidatoArt95 where
  | binomioPresidencial
  | otraDignidadEleccionPopular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 2–107 Código de la Democracia)
-- ============================================================================

/-- Art. 2 Código de la Democracia: goce de derechos de participación política para
    ecuatorianos y para extranjeros únicamente en los términos previstos en la ley. -/
def gozaDerechoParticipacionArt2 (esEcuatoriano previstoParaExtranjerosEnLey : Bool) : Bool :=
  esEcuatoriano || previstoParaExtranjerosEnLey

/-- Art. 3 Código de la Democracia: paridad alternada y secuencial en binomios y listas
    pluripersonales, y cuota de jóvenes no inferior al `25 %` (`2500` bps) en listas pluripersonales. -/
def cuotaMinimaJovenesBpsArt3 : PuntosBase := ⟨2500⟩

def cumpleParidadYCuotaJovenesArt3
    (esPluripersonal alternadaYSecuencial : Bool) (jovenes totalCandidatos : Nat) : Bool :=
  alternadaYSecuencial &&
  (!esPluripersonal ||
   (totalCandidatos > 0 &&
    decide (jovenes * 10000 ≥ totalCandidatos * cuotaMinimaJovenesBpsArt3.valor)))

/-- Art. 5 Código de la Democracia: habilitación electoral para elegir y pronunciarse en
    mecanismos de democracia directa mientras se esté en goce de derechos políticos. -/
def electorHabilitadoArt5 (enGoceDerechosPoliticos : Bool) : Bool :=
  enGoceDerechosPoliticos

/-- Art. 7 Código de la Democracia: prohibición de reformas legales electorales vigentes en el
    año (`1` año) previo a la elección, y plazo de `30` días para proyecto del CNE ante
    declaratoria de inconstitucionalidad (so pena de vigencia por ministerio de la ley). -/
def plazoVedaReformaAniosArt7 : Anios := ⟨1⟩
def plazoAsambleaInconstitucionalidadDiasArt7 : Dias := ⟨30⟩

def reformaElectoralPermitidaArt7 (aniosAntesEleccion : Anios) : Bool :=
  decide (aniosAntesEleccion.valor ≥ plazoVedaReformaAniosArt7.valor)

def proyectoCNE_VigentePorMinisterioLeyArt7
    (huboDeclaratoriaInconstitucionalidad asambleaTratoEnPlazo : Bool)
    (diasTranscurridos : Dias) : Bool :=
  huboDeclaratoriaInconstitucionalidad && !asambleaTratoEnPlazo &&
  decide (diasTranscurridos.valor > plazoAsambleaInconstitucionalidadDiasArt7.valor)

/-- Art. 8 Código de la Democracia: conflictos de competencia entre CNE y TCE no resueltos
    por acuerdo se someten a conocimiento y resolución de la Corte Constitucional. -/
def resuelveCorteConstitucionalConflictoArt8 (huboAcuerdoPartes : Bool) : Bool :=
  !huboAcuerdoPartes

/-- Art. 12 Código de la Democracia: calidad de elector probada por constancia en registro
    electoral y presentación de cédula, pasaporte o documento consular, aunque no esté vigente. -/
def puedeSufragarConDocumentoArt12
    (constaEnRegistroElectoral tieneCedulaPasaporteOConsular : Bool) : Bool :=
  constaEnRegistroElectoral && tieneCedulaPasaporteOConsular

/-- Art. 13 Código de la Democracia: derechos de ecuatorianos en el exterior para dignidades
    nacionales, Parlamento Andino, CPCCS y asambleístas del exterior. -/
def puedeVotarEnExteriorArt13 (ecuatorianoEnExterior esDignidadNacionalExteriorOCPCCS : Bool) : Bool :=
  ecuatorianoEnExterior && esDignidadNacionalExteriorOCPCCS

/-- Art. 14 Código de la Democracia: suspensión de derechos políticos por interdicción (excepto
    insolvencia o quiebra no fraudulenta), sentencia ejecutoriada privativa de libertad o del TCE. -/
def derechosPoliticosSuspendidosArt14
    (causal : CausalSuspensionDerechosArt14) (subsisteEstado : Bool) : Bool :=
  match causal with
  | .insolvenciaOQuiebraNoFraudulenta => false
  | _ => subsisteEstado

/-- Art. 15 Código de la Democracia: prohibición de convocar reservas en los `30` días previos
    y `8` días posteriores al proceso electoral, salvo estado de excepción presidencial. -/
def ventanaPreviaReservasDiasArt15 : Dias := ⟨30⟩
def ventanaPosteriorReservasDiasArt15 : Dias := ⟨8⟩

def convocatoriaReservasPermitidaArt15
    (esAnteriorAEleccion : Bool) (diasDistancia : Dias) (estadoExcepcionDecretado : Bool) : Bool :=
  estadoExcepcionDecretado ||
  (if esAnteriorAEleccion then decide (diasDistancia.valor > ventanaPreviaReservasDiasArt15.valor)
   else decide (diasDistancia.valor > ventanaPosteriorReservasDiasArt15.valor))

/-- Art. 16 Código de la Democracia: no intervención de autoridades extrañas y sujeción exclusiva
    de Fuerza Pública asignada a órdenes de presidentes de organismos electorales y JRV. -/
def actuacionFuerzaPublicaElectoralValidaArt16
    (injerenciaAutoridadExtrana cumpleOrdenPresidenteElectoral : Bool) : Bool :=
  !injerenciaAutoridadExtrana && cumpleOrdenPresidenteElectoral

/-- Art. 17 Código de la Democracia: inmunidad de privación de libertad en ejercicio de
    funciones electorales, salvo delito flagrante, delitos sexuales y violencia de género o intrafamiliar. -/
def inmunidadDetencionElectoralAplicaArt17
    (enEjercicioFunciones delitoFlagrante delitoSexualOViolenciaGenero : Bool) : Bool :=
  enEjercicioFunciones && !delitoFlagrante && !delitoSexualOViolenciaGenero

/-- Art. 19 Código de la Democracia: fuero de CNJ con autorización del Pleno (salvo flagrancia,
    sexuales, género y sin fuero en violencia intrafamiliar) y prohibición de juicio político
    durante el proceso electoral ni reemplazo legislativo de destituidos. -/
def procesamientoYJuicioPoliticoValidoArt19
    (autorizadoPorPlenoOExcepcion violenciaIntrafamiliar enPeriodoElectoral designaReemplazoAsamblea : Bool) : Bool :=
  (autorizadoPorPlenoOExcepcion || violenciaIntrafamiliar) &&
  !enPeriodoElectoral && !designaReemplazoAsamblea

/-- Art. 21 Código de la Democracia: colaboración obligatoria de entidades públicas, militares,
    policiales y servicio exterior; colaboración de personas privadas previo acuerdo. -/
def colaboracionElectoralProcedeArt21 (esEntidadPublicaOExterior huboAcuerdoPrivado : Bool) : Bool :=
  esEntidadPublicaOExterior || huboAcuerdoPrivado

/-- Art. 23 Código de la Democracia: competencia privativa de órganos de la Función Electoral
    con observancia del debido proceso administrativo y jurisdiccional electoral. -/
def competenciaPrivativaElectoralValidaArt23
    (esOrganoFuncionElectoral observaDebidoProceso : Bool) : Bool :=
  esOrganoFuncionElectoral && observaDebidoProceso

/-- Art. 24 Código de la Democracia: integración del CNE (`5` principales, `5` suplentes,
    período `6` años, renovación parcial cada `3` años de `2` y `3` miembros; presidencia por `3` años
    con máximo `1` reelección). -/
def integrantesPlenoCNE_Art24 : Nat := 5
def periodoConsejeroCNE_AniosArt24 : Anios := ⟨6⟩
def periodoPresidenciaCNE_AniosArt24 : Anios := ⟨3⟩
def maxReeleccionesPresCNE_Art24 : Nat := 1
def renovacionPrimeraCNE_Art24 : Nat := 2
def renovacionSegundaCNE_Art24 : Nat := 3

def conformacionYPresidenciaCNE_ValidaArt24
    (principales suplentes : Nat) (periodoConsejero periodoPres : Anios)
    (reeleccionesPres renov1 renov2 : Nat) (paridadYAlternabilidad : Bool) : Bool :=
  decide (principales == integrantesPlenoCNE_Art24 &&
          suplentes == integrantesPlenoCNE_Art24 &&
          periodoConsejero.valor == periodoConsejeroCNE_AniosArt24.valor &&
          periodoPres.valor == periodoPresidenciaCNE_AniosArt24.valor &&
          reeleccionesPres ≤ maxReeleccionesPresCNE_Art24 &&
          renov1 == renovacionPrimeraCNE_Art24 &&
          renov2 == renovacionSegundaCNE_Art24) &&
  paridadYAlternabilidad

/-- Art. 26 Código de la Democracia: sesiones públicas del CNE dirigidas por Presidencia,
    Vicepresidencia o consejero designado; suplente actúa previa convocatoria de Secretaría. -/
def sesionCNE_InstaladaArt26 (esPublica suplenteActuaConConvocatoriaSecretaria : Bool) : Bool :=
  esPublica && suplenteActuaConConvocatoriaSecretaria

/-- Art. 27 Código de la Democracia: convocatoria pública a sesiones ordinarias del CNE con al
    menos `12` horas de antelación. -/
def antelacionConvocatoriaOrdinariaHorasArt27 : Horas := ⟨12⟩

def convocatoriaOrdinariaCNE_ValidaArt27 (horasAntelacion : Horas) (convocatoriaPublica : Bool) : Bool :=
  convocatoriaPublica &&
  decide (horasAntelacion.valor ≥ antelacionConvocatoriaOrdinariaHorasArt27.valor)

/-- Art. 28 Código de la Democracia: sesiones extraordinarias convocadas con al menos `12` horas
    de antelación (o autoconvocatoria de los `5` principales) o a solicitud de `3` consejeros;
    si sesiona con quórum mínimo de `3`, exige voto unánime de todos los presentes. -/
def antelacionConvocatoriaExtraHorasArt28 : Horas := ⟨12⟩
def solicitantesMinimosExtraCNE_Art28 : Nat := 3
def quorumMinimoExtraCNE_Art28 : Nat := 3
def totalPrincipalesAutoconvocatoriaArt28 : Nat := 5

def resolucionExtraordinariaCNE_ValidaArt28
    (horasAntelacion : Horas) (autoconvocatoriaTotalidad solicitantes presentes votosFavor : Nat) : Bool :=
  let convocatoriaOk :=
    decide (autoconvocatoriaTotalidad == totalPrincipalesAutoconvocatoriaArt28) ||
    (decide (horasAntelacion.valor ≥ antelacionConvocatoriaExtraHorasArt28.valor) &&
     (solicitantes == 0 || decide (solicitantes ≥ solicitantesMinimosExtraCNE_Art28)))
  let votacionOk :=
    if presentes == quorumMinimoExtraCNE_Art28 then decide (votosFavor == presentes)
    else decide (presentes > quorumMinimoExtraCNE_Art28 && votosFavor * 2 > presentes)
  convocatoriaOk && votacionOk

/-- Art. 29 Código de la Democracia: quórum de `3` consejeros para instalar y resolver, mayoría
    de concurrentes, votación nominal y voto dirimente presidencial tras repetir empate una vez. -/
def quorumCNE_Art29 : Nat := 3

def votacionOrdinariaCNE_ValidaArt29
    (presentes votosFavor votosContra : Nat) (empateConVotoDirimentePresidencia : Bool) : Bool :=
  decide (presentes ≥ quorumCNE_Art29) &&
  (decide (votosFavor > votosContra) ||
   (decide (votosFavor == votosContra) && empateConVotoDirimentePresidencia))

/-- Art. 30 Código de la Democracia: ejecución inmediata salvo impugnación; reconsideración
    exige `3` votos favorables en la misma sesión o siguiente; prohibida segunda reconsideración
    salvo unanimidad con los `5` consejeros presentes. -/
def votosReconsideracionCNE_Art30 : Nat := 3
def unanimidadReconsideracionCNE_Art30 : Nat := 5

def reconsideracionCNE_ProcedeArt30
    (esSegundaReconsideracion presentes votosFavor mismaOSiguienteSesion : Bool)
    (numPresentes numVotosFavor : Nat) : Bool :=
  let _ := (presentes, votosFavor)
  mismaOSiguienteSesion &&
  (if esSegundaReconsideracion then
     decide (numPresentes == unanimidadReconsideracionCNE_Art30 &&
             numVotosFavor == unanimidadReconsideracionCNE_Art30)
   else
     decide (numVotosFavor ≥ votosReconsideracionCNE_Art30))

/-- Art. 33 Código de la Democracia: consejeros principales ejercen por `6` años y requieren
    apoyo de al menos `2` consejeros para incluir temas en el orden del día. -/
def periodoConsejeroArt33 : Anios := ⟨6⟩
def apoyoMinimoOrdenDiaArt33 : Nat := 2

def solicitudOrdenDiaCNE_ValidaArt33 (periodo : Anios) (consejerosApoyo : Nat) : Bool :=
  decide (periodo.valor == periodoConsejeroArt33.valor &&
          consejerosApoyo ≥ apoyoMinimoOrdenDiaArt33)

/-- Art. 34 Código de la Democracia: suplentes reemplazan en orden de prelación, toman posesión
    al inicio de la sesión y no heredan la condición de cargo directivo del reemplazado. -/
def suplenteCNE_HabilitadoArt34
    (respetoPrelacion posesionadoInicioSesion asumeCargoDirectivoReemplazado : Bool) : Bool :=
  respetoPrelacion && posesionadoInicioSesion && !asumeCargoDirectivoReemplazado

/-- Art. 36 Código de la Democracia: Juntas Electorales de `5` vocales principales y `5` suplentes,
    paridad/alternabilidad, quórum mínimo de `3` vocales y dirimencia presidencial. -/
def vocalesPrincipalesJuntaArt36 : Nat := 5
def quorumJuntaElectoralArt36 : Nat := 3

def juntaElectoralValidaArt36
    (principales suplentes presentes : Nat) (paridadAlternabilidad : Bool) : Bool :=
  paridadAlternabilidad &&
  decide (principales == vocalesPrincipalesJuntaArt36 &&
          suplentes == vocalesPrincipalesJuntaArt36 &&
          presentes ≥ quorumJuntaElectoralArt36)

/-- Art. 37 Código de la Democracia: competencia de Juntas Electorales y remisión de expediente
    foliado al Tribunal Contencioso Electoral dentro de `2` días (numeral 8). -/
def plazoRemisionRecursoTCE_DiasArt37 : Dias := ⟨2⟩

def remisionExpedienteJuntaEnPlazoArt37 (folioCompleto : Bool) (diasDesdePresentacion : Dias) : Bool :=
  folioCompleto && decide (diasDesdePresentacion.valor ≤ plazoRemisionRecursoTCE_DiasArt37.valor)

/-- Art. 38 Código de la Democracia: fuero de CNJ o Corte Provincial para vocales de Juntas,
    autorización del Pleno del CNE (salvo flagrancia/sexuales/género) y sin fuero en violencia intrafamiliar. -/
def inmunidadVocalJuntaAplicaArt38
    (autorizacionPlenoCNE flagranciaSexualOGenero violenciaIntrafamiliar : Bool) : Bool :=
  !violenciaIntrafamiliar && !flagranciaSexualOGenero && !autorizacionPlenoCNE

/-- Art. 39 Código de la Democracia: sesiones públicas de Juntas Electorales y sede en Quito
    de la Junta Electoral Especial del Exterior. -/
def sesionYSedeJuntaExteriorValidaArt39 (sesionPublica sedeEnQuito : Bool) : Bool :=
  sesionPublica && sedeEnQuito

/-- Art. 43 Código de la Democracia: Juntas Receptoras del Voto integradas por `3` a `5` vocales
    principales (e igual número de suplentes) del registro de la zona; mismos en segunda vuelta. -/
def minVocalesJRV_Art43 : Nat := 3
def maxVocalesJRV_Art43 : Nat := 5

def integracionJRV_ValidaArt43
    (principales suplentes : Nat) (segundaVuelta mismosVocalesPrimeraVuelta : Bool) : Bool :=
  decide (principales ≥ minVocalesJRV_Art43 &&
          principales ≤ maxVocalesJRV_Art43 &&
          suplentes == principales) &&
  (!segundaVuelta || mismosVocalesPrimeraVuelta)

/-- Art. 44 Código de la Democracia: notificación de designación de vocales JRV hasta `15` días
    antes de las elecciones, con requisito de saber leer y escribir. -/
def antelacionMinNotificacionJRV_DiasArt44 : Dias := ⟨15⟩

def designacionVocalJRV_OportunaArt44
    (enRegistroElectoral sabeLeerYEscribir : Bool) (diasAntesEleccion : Dias) : Bool :=
  enRegistroElectoral && sabeLeerYEscribir &&
  decide (diasAntesEleccion.valor ≥ antelacionMinNotificacionJRV_DiasArt44.valor)

/-- Art. 45 Código de la Democracia: instalación y subrogación de Presidencia y Secretaría
    de la Junta Receptora del Voto dejando constancia en actas. -/
def subrogacionInternaJRV_ValidaArt45 (constanciaEnActas secretarioOPresidenteSuplenteDesignado : Bool) : Bool :=
  constanciaEnActas && secretarioOPresidenteSuplenteDesignado

/-- Art. 46 Código de la Democracia: reemplazo indistinto de vocales principales por suplentes
    y designación de Secretario (por Junta Provincial, vocal o ciudadano presente). -/
def reemplazoYSecretariaJRV_ValidoArt46 (tieneSecretarioDesignadoOElecto : Bool) : Bool :=
  tieneSecretarioDesignadoOElecto

/-- Art. 47 Código de la Democracia: pasados `30` minutos desde la hora fijada, `2` vocales
    pueden designar al tercero de entre electores, o el vocal concurrente constituir la JRV. -/
def esperaInstalacionTardiaJRV_MinutosArt47 : Nat := 30

def instalacionTardiaJRV_ValidaArt47
    (minutosTranscurridos vocalesPresentes : Nat) (constanciaEnActa : Bool) : Bool :=
  constanciaEnActa &&
  (decide (vocalesPresentes ≥ 3) ||
   (decide (minutosTranscurridos ≥ esperaInstalacionTardiaJRV_MinutosArt47) &&
    decide (vocalesPresentes ≥ 1)))

/-- Art. 48 Código de la Democracia: instalación de la JRV en recinto público fijado por
    la Junta Provincial sin que persona alguna pueda oponerse. -/
def recintoElectoralHabilitadoArt48 (fijadoPorJuntaProvincial esLugarPublico : Bool) : Bool :=
  fijadoPorJuntaProvincial && esLugarPublico

/-- Art. 49 Código de la Democracia: capacitación obligatoria de miembros de JRV bajo multa
    equivalente al `10 %` (`1000` bps) del Salario Básico Unificado (numeral 12). -/
def multaInasistenciaCapacitacionBpsArt49 : PuntosBase := ⟨1000⟩

def calcularMultaCapacitacionJRV_CentavosArt49 (sbuCentavos : CentavosUSD) (asistioCapacitacion : Bool) :
    CentavosUSD :=
  if asistioCapacitacion then ⟨0⟩
  else ⟨aplicarPuntosBase sbuCentavos.valor multaInasistenciaCapacitacionBpsArt49⟩

/-- Art. 50 Código de la Democracia: prohibiciones a la JRV, incluido proselitismo dentro del
    recinto o en un perímetro de `100` metros (numeral 3) y recepción fuera de horario salvo CNE. -/
def perimetroProhibicionProselitismoMetrosArt50 : Nat := 100

def actuacionJRV_LicitaArt50
    (enRegistroConDocumento distanciaProselitismoMetros : Nat)
    (fueraHorarioSinExcepcionCNE manipulaMaterialAjeno : Bool) : Bool :=
  decide (enRegistroConDocumento == 1 &&
          distanciaProselitismoMetros ≥ perimetroProhibicionProselitismoMetrosArt50) &&
  !fueraHorarioSinExcepcionCNE && !manipulaMaterialAjeno

/-- Art. 51 Código de la Democracia: JRV en el exterior operan con el mismo horario nacional
    salvo fuerza mayor aprobada por el Pleno del CNE, y sin competencias de FFAA/PN. -/
def horarioJRVExteriorValidoArt51 (mismoHorarioNacional fuerzaMayorAprobadaCNE : Bool) : Bool :=
  mismoHorarioNacional || fuerzaMayorAprobadaCNE

/-- Art. 52 Código de la Democracia: inicio de difusión electoral en el exterior en plazo máximo
    de `15` días desde la fecha de convocatoria a elecciones. -/
def plazoInicioDifusionExteriorDiasArt52 : Dias := ⟨15⟩

def difusionExteriorEnPlazoArt52 (diasDesdeConvocatoria : Dias) : Bool :=
  decide (diasDesdeConvocatoria.valor ≤ plazoInicioDifusionExteriorDiasArt52.valor)

/-- Art. 53 Código de la Democracia: comunicación inmediata a Estados extranjeros tras la
    notificación de aprobación del calendario electoral. -/
def comunicacionEstadosExtranjerosOportunaArt53 (comunicoInmediatamente : Bool) : Bool :=
  comunicoInmediatamente

/-- Art. 54 Código de la Democracia: JRV en el exterior integradas por `3` a `5` vocales
    inscritos en el registro consular y audiencia pública de escrutinio. -/
def minVocalesJRVExteriorArt54 : Nat := 3
def maxVocalesJRVExteriorArt54 : Nat := 5

def jrvExteriorValidaArt54 (vocales : Nat) (inscritosConsulado audienciaPublica : Bool) : Bool :=
  inscritosConsulado && audienciaPublica &&
  decide (vocales ≥ minVocalesJRVExteriorArt54 && vocales ≤ maxVocalesJRVExteriorArt54)

/-- Art. 55 Código de la Democracia: remisión de documentos electorales por Oficina Consular
    a la Junta Electoral Especial del Exterior en plazo máximo de `1` día, ampliable por fuerza
    mayor aprobada por el CNE. -/
def plazoRemisionConsularDiasArt55 : Dias := ⟨1⟩

def remisionConsularEnPlazoArt55 (diasDesdeJornada : Dias) (ampliacionFuerzaMayorCNE : Bool) : Bool :=
  ampliacionFuerzaMayorCNE || decide (diasDesdeJornada.valor ≤ plazoRemisionConsularDiasArt55.valor)

/-- Art. 56 Código de la Democracia: voto de miembros activos de FFAA y Policía Nacional
    sin portar armas al ingresar al recinto electoral. -/
def votoFuerzaPublicaValidoArt56 (portaArmasAlIngresar : Bool) : Bool :=
  !portaArmasAlIngresar

/-- Art. 57 Código de la Democracia: juntas especiales en Centros de Rehabilitación Social
    para personas empadronadas privadas de libertad sin sentencia condenatoria ejecutoriada. -/
def habilitadoVotoPPL_Art57 (empadronado tieneSentenciaCondenatoriaEjecutoriada : Bool) : Bool :=
  empadronado && !tieneSentenciaCondenatoriaEjecutoriada

/-- Art. 59 Código de la Democracia: dirección de Delegaciones Provinciales o Distritales
    por directora o director de libre nombramiento y remoción designado por el Pleno del CNE. -/
def directorDelegacionCNE_ValidoArt59 (designadoPorPlenoCNE libreRemocion : Bool) : Bool :=
  designadoPorPlenoCNE && libreRemocion

/-- Art. 60 Código de la Democracia: delegados del CNE en el exterior deben constar en el
    registro electoral de la respectiva circunscripción especial. -/
def delegadoExteriorHabilitadoArt60 (constaEnRegistroCircunscripcion : Bool) : Bool :=
  constaEnRegistroCircunscripcion

/-- Art. 63 Código de la Democracia: conformación del TCE por `5` jueces principales y `5` suplentes,
    período `6` años, renovación parcial cada `3` años (`2` y `3` miembros) con paridad y alternabilidad. -/
def integrantesTCE_Art63 : Nat := 5
def periodoJuezTCE_AniosArt63 : Anios := ⟨6⟩
def renovacionPrimeraTCE_Art63 : Nat := 2
def renovacionSegundaTCE_Art63 : Nat := 3

def conformacionTCE_ValidaArt63
    (principales suplentes : Nat) (periodo : Anios) (renov1 renov2 : Nat) (paridadAlternabilidad : Bool) : Bool :=
  paridadAlternabilidad &&
  decide (principales == integrantesTCE_Art63 &&
          suplentes == integrantesTCE_Art63 &&
          periodo.valor == periodoJuezTCE_AniosArt63.valor &&
          renov1 == renovacionPrimeraTCE_Art63 &&
          renov2 == renovacionSegundaTCE_Art63)

/-- Art. 64 Código de la Democracia: designación excepcional de conjueces ocasionales del TCE
    por congestión de causas, respetando puntuación del concurso CPCCS y paridad. -/
def conjuezTCE_HabilitadoArt64
    (congestionCausas resolucionPleno cumpleRequisitosPrincipal ordenPuntuacion : Bool) : Bool :=
  congestionCausas && resolucionPleno && cumpleRequisitosPrincipal && ordenPuntuacion

/-- Art. 65 Código de la Democracia: Presidencia y Vicepresidencia del TCE por `3` años,
    reelegibles, bajo principios de paridad y alternabilidad. -/
def periodoPresidenciaTCE_AniosArt65 : Anios := ⟨3⟩

def eleccionPresidenciaTCE_ValidaArt65 (periodo : Anios) (paridadAlternabilidad : Bool) : Bool :=
  paridadAlternabilidad && decide (periodo.valor == periodoPresidenciaTCE_AniosArt65.valor)

/-- Art. 66 Código de la Democracia: quórum de gestión TCE de `3` jueces (mínimo `3` votos
    positivos, dirimente en empate) y quórum jurisdiccional obligatorio de `5` jueces con voto
    obligatorio y al menos `3` votos positivos. -/
def quorumGestionTCE_Art66 : Nat := 3
def votosGestionTCE_Art66 : Nat := 3
def quorumJurisdiccionalTCE_Art66 : Nat := 5
def mayoriaJurisdiccionalTCE_Art66 : Nat := 3

def decisionTCE_ValidaArt66
    (esDecisionJurisdiccional presentes votosPositivos todosConsignaronVoto : Bool)
    (numPresentes numVotosPositivos : Nat) : Bool :=
  let _ := (presentes, votosPositivos)
  if esDecisionJurisdiccional then
    todosConsignaronVoto &&
    decide (numPresentes == quorumJurisdiccionalTCE_Art66 &&
            numVotosPositivos ≥ mayoriaJurisdiccionalTCE_Art66)
  else
    decide (numPresentes ≥ quorumGestionTCE_Art66 &&
            numVotosPositivos ≥ votosGestionTCE_Art66)

/-- Art. 67 Código de la Democracia: requisitos para juez del TCE idénticos a los exigidos
    para jueza o juez de la Corte Nacional de Justicia y la Constitución. -/
def cumpleRequisitosJuezTCE_Art67 (cumpleRequisitosCNJ_Y_CRE : Bool) : Bool :=
  cumpleRequisitosCNJ_Y_CRE

/-- Art. 68 Código de la Democracia: impedimento para integrar el TCE de candidatos a elección
    popular y personal en servicio activo de FFAA y Policía Nacional. -/
def impedidoIntegrarTCE_Art68 (esCandidatoEleccionPopular esMilitarOPoliciaActivo : Bool) : Bool :=
  esCandidatoEleccionPopular || esMilitarOPoliciaActivo

/-- Art. 69 Código de la Democracia: dedicación exclusiva del juez del TCE, incompatible con
    cualquier otra función excepto docencia universitaria fuera del horario del Tribunal. -/
def compatibilidadCargoJuezTCE_Art69
    (otraFuncionPublicaOPrivada esDocenciaFueraHorarioTCE : Bool) : Bool :=
  !otraFuncionPublicaOPrivada || esDocenciaFueraHorarioTCE

/-- Art. 70 Código de la Democracia: fallos del TCE constituyen jurisprudencia electoral, son
    de última instancia, cumplimiento inmediato y no susceptibles de revisión. -/
def falloTCE_IrrecurribleArt70 (dictadoPorTCE enUltimaInstancia : Bool) : Bool :=
  dictadoPorTCE && enUltimaInstancia

/-- Art. 72 Código de la Democracia: única instancia ante el Pleno en recurso subjetivo,
    excepto numerales 12, 13 y 15 del Art. 269 y recurso excepcional de revisión (doble instancia). -/
def tieneDobleInstanciaTCE_Art72 (esNumeral12_13_o_15Art269 esRecursoExcepcionalRevision : Bool) : Bool :=
  esNumeral12_13_o_15Art269 || esRecursoExcepcionalRevision

/-- Art. 73 Código de la Democracia: deber obligatorio de juezas y jueces del TCE de consignar
    su voto en todos los actos y resoluciones. -/
def deberVotoJuezTCE_CumplidoArt73 (consignoVoto : Bool) : Bool :=
  consignoVoto

/-- Art. 74 Código de la Democracia: existencia de `5` juezas o jueces suplentes en el TCE. -/
def suplentesTCE_Art74 : Nat := 5

def nominaSuplentesTCE_ValidaArt74 (numSuplentes : Nat) : Bool :=
  decide (numSuplentes == suplentesTCE_Art74)

/-- Art. 75 Código de la Democracia: Secretaría General del TCE requiere título de tercer nivel
    en Derecho y mínimo `5` años de ejercicio profesional, judicatura o docencia universitaria. -/
def minExperienciaSecGenTCE_AniosArt75 : Anios := ⟨5⟩

def cumpleRequisitosSecGenTCE_Art75
    (ecuatorianoEnGoceDerechos tituloTercerNivelDerecho : Bool) (aniosExperiencia : Anios) : Bool :=
  ecuatorianoEnGoceDerechos && tituloTercerNivelDerecho &&
  decide (aniosExperiencia.valor ≥ minExperienciaSecGenTCE_AniosArt75.valor)

/-- Art. 78 Código de la Democracia: registro electoral de mayores de `16` años; entrega a
    organizaciones políticas `90` días antes de convocatoria, observaciones en `15` días,
    absolución en `10` días y publicación máxima `30` días previos a convocatoria; inalterabilidad
    en segunda vuelta. -/
def edadMinRegistroElectoralAniosArt78 : Anios := ⟨16⟩
def antelacionEntregaRegistroDiasArt78 : Dias := ⟨90⟩
def plazoObservacionesRegistroDiasArt78 : Dias := ⟨15⟩
def plazoAbsolucionRegistroDiasArt78 : Dias := ⟨10⟩
def antelacionPublicacionRegistroDiasArt78 : Dias := ⟨30⟩

def cicloRegistroElectoralValidoArt78
    (edad : Anios) (diasEntregaPrevios diasObs diasAbsolucion diasPubPrevios : Dias)
    (segundaVuelta alteroPadronSegundaVuelta : Bool) : Bool :=
  decide (edad.valor ≥ edadMinRegistroElectoralAniosArt78.valor &&
          diasEntregaPrevios.valor ≥ antelacionEntregaRegistroDiasArt78.valor &&
          diasObs.valor ≤ plazoObservacionesRegistroDiasArt78.valor &&
          diasAbsolucion.valor ≤ plazoAbsolucionRegistroDiasArt78.valor &&
          diasPubPrevios.valor ≥ antelacionPublicacionRegistroDiasArt78.valor) &&
  (!segundaVuelta || !alteroPadronSegundaVuelta)

/-- Art. 80 Código de la Democracia: inclusión en padrón electoral según obtención de cédula
    hasta la fecha de cierre del registro determinada por el CNE. -/
def incluidoEnPadronActualArt80 (ceduladoHastaCierreRegistro : Bool) : Bool :=
  ceduladoHastaCierreRegistro

/-- Art. 81 Código de la Democracia: obligación judicial de comunicar al CNE las sentencias
    ejecutoriadas que suspendan derechos políticos. -/
def comunicacionSuspensionDerechosArt81 (sentenciaEjecutoriada comunicoAlCNE : Bool) : Bool :=
  !sentenciaEjecutoriada || comunicoAlCNE

/-- Art. 82 Código de la Democracia: actualización del padrón con cambios de domicilio electoral
    realizados hasta `90` días antes de la convocatoria al proceso electoral. -/
def antelacionCambioDomicilioDiasArt82 : Dias := ⟨90⟩

def cambioDomicilioAplicaEleccionActualArt82 (diasAntesConvocatoria : Dias) : Bool :=
  decide (diasAntesConvocatoria.valor ≥ antelacionCambioDomicilioDiasArt82.valor)

/-- Art. 84 Código de la Democracia: coordinación previa obligatoria entre CNE y TCE sobre
    calendario electoral garantizando tiempos prudenciales mínimos. -/
def coordinacionCalendarioValidaArt84 (coordinoPreviamenteConTCE : Bool) : Bool :=
  coordinoPreviamenteConTCE

/-- Art. 84-1 Código de la Democracia: publicación de convocatoria en Registro Oficial y
    difusión nacional y consular conforme al Art. 52. -/
def difusionConvocatoriaCompletaArt84_1
    (publicadaEnRO difundidaNacionalYExterior : Bool) : Bool :=
  publicadaEnRO && difundidaNacionalYExterior

/-- Art. 85 Código de la Democracia: convocatoria ordinaria con al menos `120` días de
    anticipación al día de votaciones, salvo plazos constitucionales o legales distintos. -/
def antelacionMinConvocatoriaDiasArt85 : Dias := ⟨120⟩

def convocatoriaEnPlazoArt85 (diasAntesVotacion : Dias) (regimenEspecialPlazoDistinto : Bool) : Bool :=
  regimenEspecialPlazoDistinto ||
  decide (diasAntesVotacion.valor ≥ antelacionMinConvocatoriaDiasArt85.valor)

/-- Art. 87 Código de la Democracia: ante destitución presidencial o disolución de Asamblea,
    convocatoria en término de `7` días y facultad de elecciones en plazo menor a `120` días. -/
def plazoConvocatoriaAnticipadaDiasArt87 : Dias := ⟨7⟩
def topeReferencialEleccionAnticipadaDiasArt87 : Dias := ⟨120⟩

def convocatoriaMuerteCruzadaValidaArt87
    (diasParaConvocar diasEleccionDesdeConvocatoria : Dias) : Bool :=
  decide (diasParaConvocar.valor ≤ plazoConvocatoriaAnticipadaDiasArt87.valor &&
          diasEleccionDesdeConvocatoria.valor ≤ topeReferencialEleccionAnticipadaDiasArt87.valor)

/-- Art. 88 Código de la Democracia: ante omisión de convocatoria, requerimiento CC de `48` horas
    y concurso del CPCCS para nuevos vocales dentro del plazo de `30` días. -/
def plazoRequerimientoCC_HorasArt88 : Horas := ⟨48⟩
def plazoConcursoCPCCS_DiasArt88 : Dias := ⟨30⟩

def intervencionCC_PorOmisionConvocatoriaArt88
    (horasSinConvocar : Horas) (diasConcursoCPCCS : Dias) : Bool :=
  decide (horasSinConvocar.valor > plazoRequerimientoCC_HorasArt88.valor &&
          diasConcursoCPCCS.valor ≤ plazoConcursoCPCCS_DiasArt88.valor)

/-- Art. 89 Código de la Democracia: elecciones nacionales cada `4` años; victoria en primera
    vuelta con mayoría absoluta (`> 50 %`) o al menos `40 %` (`4000` bps) de votos válidos con
    diferencia mayor a `10` puntos porcentuales (`1000` bps) sobre el segundo lugar. -/
def periodoEleccionesNacionalesAniosArt89 : Anios := ⟨4⟩
def umbralPrimeraVueltaBpsArt89 : PuntosBase := ⟨4000⟩
def diferenciaMinPrimeraVueltaBpsArt89 : PuntosBase := ⟨1000⟩

def ganaEnPrimeraVueltaArt89 (votosPrimero votosSegundo totalValidos : Nat) : Bool :=
  if totalValidos == 0 then false
  else
    let mayoriaAbsoluta := votosPrimero * 2 > totalValidos
    let supera40 := votosPrimero * 10000 ≥ totalValidos * umbralPrimeraVueltaBpsArt89.valor
    let diffMayor10pp :=
      votosPrimero > votosSegundo &&
      (votosPrimero - votosSegundo) * 10000 > totalValidos * diferenciaMinPrimeraVueltaBpsArt89.valor
    mayoriaAbsoluta || (supera40 && diffMayor10pp)

def periodicidadEleccionNacionalValidaArt89 (periodo : Anios) : Bool :=
  decide (periodo.valor == periodoEleccionesNacionalesAniosArt89.valor)

/-- Art. 90 Código de la Democracia: elecciones seccionales cada `4` años y no concurrentes
    con las elecciones nacionales. -/
def periodoEleccionesSeccionalesAniosArt90 : Anios := ⟨4⟩

def eleccionSeccionalValidaArt90 (periodo : Anios) (concurrenteConNacionales : Bool) : Bool :=
  !concurrenteConNacionales &&
  decide (periodo.valor == periodoEleccionesSeccionalesAniosArt90.valor)

/-- Art. 91 Código de la Democracia: fechas y plazos de posesión (`24` de mayo presidencial,
    `14` de mayo seccional, `10` días antes Asamblea, `5` días antes Parlamento Andino, `15` días
    en elecciones anticipadas/revocatoria y `45` días para cambio de domicilio en nueva circunscripción). -/
def mesPosesionMayoArt91 : Nat := 5
def diaPosesionPresidencialArt91 : Nat := 24
def diaPosesionSeccionalArt91 : Nat := 14
def diasPreviosAsambleaArt91 : Dias := ⟨10⟩
def diasPreviosParlamentoAndinoArt91 : Dias := ⟨5⟩
def plazoPosesionAnticipadaDiasArt91 : Dias := ⟨15⟩
def plazoDomicilioNuevaCircDiasArt91 : Dias := ⟨45⟩

def posesionOrdinariaEnFechaArt91 (dignidad : DignidadPosesionArt91) (mes dia : Nat) : Bool :=
  if mes != mesPosesionMayoArt91 then false
  else match dignidad with
    | .presidenteYVicepresidente => decide (dia == diaPosesionPresidencialArt91)
    | .asambleistaOGobernadorRegional =>
        decide (dia == diaPosesionPresidencialArt91 - diasPreviosAsambleaArt91.valor)
    | .parlamentarioAndino =>
        decide (dia == diaPosesionPresidencialArt91 - diasPreviosParlamentoAndinoArt91.valor)
    | .autoridadSeccionalLocal => decide (dia == diaPosesionSeccionalArt91)

def plazosPosesionEspecialEnReglaArt91
    (diasPosesionAnticipada diasConvocatoriaDomicilio : Dias) : Bool :=
  decide (diasPosesionAnticipada.valor ≤ plazoPosesionAnticipadaDiasArt91.valor &&
          diasConvocatoriaDomicilio.valor ≤ plazoDomicilioNuevaCircDiasArt91.valor)

/-- Art. 92 Código de la Democracia: primera reunión de Consejos Provinciales al `15`to día
    posterior a la posesión de alcaldes, concejales y vocales de juntas parroquiales. -/
def diaReunionConsejoProvincialArt92 : Dias := ⟨15⟩

def primeraReunionConsejoProvincialValidaArt92 (diaPosteriorAPosesion : Dias) : Bool :=
  decide (diaPosteriorAPosesion.valor == diaReunionConsejoProvincialArt92.valor)

/-- Art. 93 Código de la Democracia: reelección por `1` sola vez para el mismo cargo; renuncia
    previa para cargo distinto; licencia sin sueldo desde inicio de campaña; subrogación
    definitiva cuenta como reelección si ocurrió con al menos `2` años de anticipación. -/
def maxReeleccionesArt93 : Nat := 1
def antelacionSubrogacionReeleccionAniosArt93 : Anios := ⟨2⟩

def reeleccionOPostulacionPermitidaArt93
    (mismoCargo reeleccionesPrevias : Nat)
    (esSuplenteNoPrincipalizado renuncioACargoDistinto tieneLicenciaCampana : Bool)
    (subrogoDefinitivamente : Bool) (aniosSubrogacion : Anios) : Bool :=
  if esSuplenteNoPrincipalizado then true
  else if mismoCargo == 1 then
    let cuentaSubrogacion :=
      subrogoDefinitivamente && decide (aniosSubrogacion.valor ≥ antelacionSubrogacionReeleccionAniosArt93.valor)
    let totalReelecciones := reeleccionesPrevias + (if cuentaSubrogacion then 1 else 0)
    decide (totalReelecciones ≤ maxReeleccionesArt93) && tieneLicenciaCampana
  else
    renuncioACargoDistinto

/-- Art. 94 Código de la Democracia: procesos democráticos internos/primarias y acción afirmativa
    de al menos `50 %` (`5000` bps) de todas las listas encabezadas por mujeres. -/
def cuotaMinimaEncabezamientoMujeresBpsArt94 : PuntosBase := ⟨5000⟩

def primariasYEncabezamientoValidoArt94
    (huboPrimariasOInternas : Bool) (listasEncabezadasMujeres totalListas : Nat) : Bool :=
  huboPrimariasOInternas && totalListas > 0 &&
  decide (listasEncabezadasMujeres * 10000 ≥ totalListas * cuotaMinimaEncabezamientoMujeresBpsArt94.valor)

/-- Art. 95 Código de la Democracia: edad mínima `35` años para Presidencia/VP y `18` años para
    demás dignidades; residencia ininterrumpida de `2` años si no nació en la jurisdicción y
    declaración juramentada ante notario. -/
def edadMinPresidenteAniosArt95 : Anios := ⟨35⟩
def edadMinOtrasDignidadesAniosArt95 : Anios := ⟨18⟩
def minResidenciaJurisdiccionAniosArt95 : Anios := ⟨2⟩

def cumpleRequisitosCandidaturaArt95
    (nivel : NivelDignidadCandidatoArt95) (edad : Anios)
    (ecuatorianoNacimiento enGoceDerechos nacidoEnJurisdiccion : Bool)
    (aniosResidencia : Anios) (enUltimoRegistro declaracionNotarial : Bool) : Bool :=
  let edadOk := match nivel with
    | .binomioPresidencial =>
        ecuatorianoNacimiento && decide (edad.valor ≥ edadMinPresidenteAniosArt95.valor)
    | .otraDignidadEleccionPopular =>
        decide (edad.valor ≥ edadMinOtrasDignidadesAniosArt95.valor)
  let arraigoOk :=
    nacidoEnJurisdiccion ||
    (enUltimoRegistro && decide (aniosResidencia.valor ≥ minResidenciaJurisdiccionAniosArt95.valor))
  edadOk && enGoceDerechos && arraigoOk && declaracionNotarial

/-- Art. 96 Código de la Democracia: inhabilidades para candidaturas, incluyendo renuncia con
    `6` meses de antelación para jueces/TCE/CC/CNE y servicio exterior en el extranjero. -/
def antelacionRenunciaFuncionariosMesesArt96 : Meses := ⟨6⟩

def candidatoInhabilitadoArt96
    (contratoEstadoObraOServicio sentenciaCorrupcion deudaPensionesAlimenticias : Bool)
    (esJuezElectoralConstitucionalOServicioExterior : Bool) (mesesDesdeRenuncia : Meses)
    (bienesParaisosFiscales faltaDeclaracionJuramentada : Bool) : Bool :=
  contratoEstadoObraOServicio || sentenciaCorrupcion || deudaPensionesAlimenticias ||
  bienesParaisosFiscales || faltaDeclaracionJuramentada ||
  (esJuezElectoralConstitucionalOServicioExterior &&
   decide (mesesDesdeRenuncia.valor < antelacionRenunciaFuncionariosMesesArt96.valor))

/-- Art. 97 Código de la Democracia: obligatoriedad de plan de trabajo con sus cuatro elementos,
    responsable económico con firma de aceptación y hoja de vida. -/
def expedienteInscripcionCompletoArt97
    (planTrabajoCon4Componentes responsableEconomicoFirmado hojaDeVida : Bool) : Bool :=
  planTrabajoCon4Componentes && responsableEconomicoFirmado && hojaDeVida

/-- Art. 98 Código de la Democracia: presentación de candidaturas cuando menos `100` días antes
    del día de las elecciones. -/
def antelacionMinPresentacionCandDiasArt98 : Dias := ⟨100⟩

def presentacionCandidaturasEnPlazoArt98 (diasAntesElecciones : Dias) : Bool :=
  decide (diasAntesElecciones.valor ≥ antelacionMinPresentacionCandDiasArt98.valor)

/-- Art. 100 Código de la Democracia: presentación ante órgano electoral competente (CNE,
    Consulados o Junta Provincial) por dirección partidaria, representante legal o procurador común. -/
def presentacionAnteOrganoLegitimadoArt100
    (organoCompetenteSegunDignidad suscritoPorLegitimadoOProcuradorComun : Bool) : Bool :=
  organoCompetenteSegunDignidad && suscritoPorLegitimadoOProcuradorComun

/-- Art. 101 Código de la Democracia: plazos del trámite de objeción de candidaturas:
    `1` día notificación nómina, `2` días objeción, `1` día traslado, `2` días contestación,
    `2` días resolución y `1` día notificación. -/
def plazoNotifNominaDiasArt101 : Dias := ⟨1⟩
def plazoObjecionCandDiasArt101 : Dias := ⟨2⟩
def plazoTrasladoObjecionDiasArt101 : Dias := ⟨1⟩
def plazoContestacionObjecionDiasArt101 : Dias := ⟨2⟩
def plazoResolucionObjecionDiasArt101 : Dias := ⟨2⟩
def plazoNotifResolObjecionDiasArt101 : Dias := ⟨1⟩

def tramiteObjecionEnPlazosArt101
    (dNotifNom dObj dTraslado dContest dResol dNotifResol : Dias) : Bool :=
  decide (dNotifNom.valor ≤ plazoNotifNominaDiasArt101.valor &&
          dObj.valor ≤ plazoObjecionCandDiasArt101.valor &&
          dTraslado.valor ≤ plazoTrasladoObjecionDiasArt101.valor &&
          dContest.valor ≤ plazoContestacionObjecionDiasArt101.valor &&
          dResol.valor ≤ plazoResolucionObjecionDiasArt101.valor &&
          dNotifResol.valor ≤ plazoNotifResolObjecionDiasArt101.valor)

/-- Art. 102 Código de la Democracia: impugnación ante CNE en `2` días, envío expediente en `2` días,
    resolución CNE en `3` días, comunicación a junta en `1` día y notificación en `1` día. -/
def plazoImpugnacionCNE_DiasArt102 : Dias := ⟨2⟩
def plazoEnvioExpCNE_DiasArt102 : Dias := ⟨2⟩
def plazoResolucionCNE_DiasArt102 : Dias := ⟨3⟩
def plazoComunicacionJuntaDiasArt102 : Dias := ⟨1⟩
def plazoNotifPartesCNE_DiasArt102 : Dias := ⟨1⟩

def tramiteImpugnacionCNE_EnPlazosArt102
    (dImpug dEnvio dResol dCom dNotif : Dias) : Bool :=
  decide (dImpug.valor ≤ plazoImpugnacionCNE_DiasArt102.valor &&
          dEnvio.valor ≤ plazoEnvioExpCNE_DiasArt102.valor &&
          dResol.valor ≤ plazoResolucionCNE_DiasArt102.valor &&
          dCom.valor ≤ plazoComunicacionJuntaDiasArt102.valor &&
          dNotif.valor ≤ plazoNotifPartesCNE_DiasArt102.valor)

/-- Art. 103 Código de la Democracia: apelación ante TCE en `3` días, envío expediente por CNE
    en `3` días y resolución máxima del TCE en `15` días. -/
def plazoApelacionTCE_DiasArt103 : Dias := ⟨3⟩
def plazoEnvioExpTCE_DiasArt103 : Dias := ⟨3⟩
def plazoResolucionTCE_DiasArt103 : Dias := ⟨15⟩

def tramiteApelacionTCE_EnPlazosArt103 (dApel dEnvio dResol : Dias) : Bool :=
  decide (dApel.valor ≤ plazoApelacionTCE_DiasArt103.valor &&
          dEnvio.valor ≤ plazoEnvioExpTCE_DiasArt103.valor &&
          dResol.valor ≤ plazoResolucionTCE_DiasArt103.valor)

/-- Art. 104 Código de la Democracia: reemplazo únicamente de candidatos rechazados en `2` días;
    recurso subjetivo ante TCE en `3` días, admisión en `2` días y resolución en `15` días;
    rechazo definitivo si nuevos candidatos tienen inhabilidad comprobada. -/
def plazoNuevaListaDiasArt104 : Dias := ⟨2⟩
def plazoRecursoSubjetivoRechazoDiasArt104 : Dias := ⟨3⟩
def plazoAdmisionRechazoDiasArt104 : Dias := ⟨2⟩
def plazoResolucionRechazoDiasArt104 : Dias := ⟨15⟩

def subsanacionORecursoRechazoEnPlazoArt104
    (dNuevaLista dRecurso dAdmision dResol : Dias)
    (soloCambioRechazados nuevosTienenInhabilidad : Bool) : Bool :=
  soloCambioRechazados && !nuevosTienenInhabilidad &&
  decide (dNuevaLista.valor ≤ plazoNuevaListaDiasArt104.valor &&
          dRecurso.valor ≤ plazoRecursoSubjetivoRechazoDiasArt104.valor &&
          dAdmision.valor ≤ plazoAdmisionRechazoDiasArt104.valor &&
          dResol.valor ≤ plazoResolucionRechazoDiasArt104.valor)

/-- Art. 105 Código de la Democracia: prohibición de negar inscripción salvo ausencia de primarias,
    incumplimiento de paridad/alternabilidad/cuota juvenil, o falta de requisitos no subsanada en
    `48` horas tras notificación. -/
def plazoSubsanacionRequisitosHorasArt105 : Horas := ⟨48⟩

def debeNegarseInscripcionArt105
    (provienePrimarias cumpleParidadYJovenes requisitosCompletos : Bool)
    (subsanadoEnHoras : Horas) (subsano : Bool) : Bool :=
  !provienePrimarias || !cumpleParidadYJovenes ||
  (!requisitosCompletos &&
   !(subsano && decide (subsanadoEnHoras.valor ≤ plazoSubsanacionRequisitosHorasArt105.valor)))

/-- Art. 106 Código de la Democracia: recurso ante TCE por negativa de inscripción en `2` días,
    admisión en `2` días y resolución en `15` días. -/
def plazoRecursoNegativaDiasArt106 : Dias := ⟨2⟩
def plazoAdmisionNegativaDiasArt106 : Dias := ⟨2⟩
def plazoResolucionNegativaDiasArt106 : Dias := ⟨15⟩

def recursoNegativaInscripcionEnPlazosArt106 (dRecurso dAdmision dResol : Dias) : Bool :=
  decide (dRecurso.valor ≤ plazoRecursoNegativaDiasArt106.valor &&
          dAdmision.valor ≤ plazoAdmisionNegativaDiasArt106.valor &&
          dResol.valor ≤ plazoResolucionNegativaDiasArt106.valor)

/-- Art. 107 Código de la Democracia: comunicación de listas calificadas por juntas provinciales
    al Consejo Nacional Electoral dentro de las `24` horas posteriores. -/
def plazoComunicacionListasHorasArt107 : Horas := ⟨24⟩

def comunicacionListasCalificadasEnPlazoArt107 (horasDesdeCalificacion : Horas) : Bool :=
  decide (horasDesdeCalificacion.valor ≤ plazoComunicacionListasHorasArt107.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque01 (98/98 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_derrotable, resumen := "Derechos políticos de ecuatorianos y alcance restringido para extranjeros según esta ley.", funcionesAsociadas := ["gozaDerechoParticipacionArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Paridad alternada y secuencial y cuota de jóvenes mínima del 25 % en candidaturas pluripersonales.", funcionesAsociadas := ["cuotaMinimaJovenesBpsArt3", "cumpleParidadYCuotaJovenesArt3"] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Disposición programática de objeto y ámbito material del Código de la Democracia.", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Habilitación electoral para elegir y participar en democracia directa en goce de derechos políticos.", funcionesAsociadas := ["electorHabilitadoArt5"] }
  , { unidadId := "art-6", categoria := .no_operativa, resumen := "Disposición teleológica sobre la finalidad de la Función Electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Veda de reformas electorales en el año previo y plazo de 30 días tras declaratoria de inconstitucionalidad.", funcionesAsociadas := ["plazoVedaReformaAniosArt7", "plazoAsambleaInconstitucionalidadDiasArt7", "reformaElectoralPermitidaArt7", "proyectoCNE_VigentePorMinisterioLeyArt7"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Sometimiento a la Corte Constitucional de conflictos de competencia CNE-TCE sin acuerdo.", funcionesAsociadas := ["resuelveCorteConstitucionalConflictoArt8"] }
  , { unidadId := "art-9", categoria := .estandar_abierto { unidadId := "art-9", conceptoIndeterminado := "Interpretación más favorable a derechos de participación, voluntad popular y validez de votaciones en caso de duda", motivoAbstencion := "Estándar hermenéutico pro elector y conservación electoral en casos de duda aplicativa sin umbral determinista.", autoridadInterprete := "Consejo Nacional Electoral y Tribunal Contencioso Electoral" }, resumen := "Principio interpretativo abierto pro participación, voluntad popular y validez de votaciones.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .no_operativa, resumen := "Principios constitucionales declarativos del sufragio universal, igual, periódico, directo y secreto.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Prueba de calidad de elector mediante registro electoral y cédula, pasaporte o documento consular vigente o no.", funcionesAsociadas := ["puedeSufragarConDocumentoArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Derechos electorales de ecuatorianos domiciliados en el exterior.", funcionesAsociadas := ["puedeVotarEnExteriorArt13"] }
  , { unidadId := "art-14", categoria := .regla_derrotable, resumen := "Suspensión de derechos políticos por interdicción (salvo quiebra no fraudulenta), condena PPL o fallo TCE.", funcionesAsociadas := ["CausalSuspensionDerechosArt14", "derechosPoliticosSuspendidosArt14"] }
  , { unidadId := "art-15", categoria := .regla_derrotable, resumen := "Prohibición de convocar reservas 30 días antes y 8 días después de elecciones, salvo estado de excepción.", funcionesAsociadas := ["ventanaPreviaReservasDiasArt15", "ventanaPosteriorReservasDiasArt15", "convocatoriaReservasPermitidaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "No injerencia de autoridades extrañas y subordinación operativa de Fuerza Pública a presidentes electorales.", funcionesAsociadas := ["actuacionFuerzaPublicaElectoralValidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Inmunidad de detención en ejercicio de funciones electorales, salvo flagrancia, delitos sexuales y violencia.", funcionesAsociadas := ["inmunidadDetencionElectoralAplicaArt17"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Fuero de CNJ, autorización del Pleno, excepción en violencia intrafamiliar y veda de juicio político electoral.", funcionesAsociadas := ["procesamientoYJuicioPoliticoValidoArt19"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Deber de colaboración de autoridades públicas/exteriores y acuerdo previo para entidades privadas.", funcionesAsociadas := ["colaboracionElectoralProcedeArt21"] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Mandato orgánico de coordinación permanente y mecanismos de enlace entre CNE y TCE.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Competencia privativa de órganos electorales en reclamos, impugnaciones y sanciones con debido proceso.", funcionesAsociadas := ["competenciaPrivativaElectoralValidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Integración del CNE (5 principales/suplentes, 6 años, renovación cada 3 años 2 y 3, presidencia 3 años).", funcionesAsociadas := ["integrantesPlenoCNE_Art24", "periodoConsejeroCNE_AniosArt24", "periodoPresidenciaCNE_AniosArt24", "maxReeleccionesPresCNE_Art24", "conformacionYPresidenciaCNE_ValidaArt24"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Catálogo competencial de treinta funciones del Consejo Nacional Electoral.", funcionesAsociadas := ["AmbitoFuncionCNE_Art25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Sesiones públicas del CNE, dirección de sesiones y convocatoria de suplentes por Secretaría.", funcionesAsociadas := ["sesionCNE_InstaladaArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Convocatoria pública a sesiones ordinarias del CNE con al menos 12 horas de antelación.", funcionesAsociadas := ["antelacionConvocatoriaOrdinariaHorasArt27", "convocatoriaOrdinariaCNE_ValidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Sesiones extraordinarias del CNE (12h, 3 solicitantes, autoconvocatoria de 5 y unanimidad con quórum de 3).", funcionesAsociadas := ["antelacionConvocatoriaExtraHorasArt28", "solicitantesMinimosExtraCNE_Art28", "quorumMinimoExtraCNE_Art28", "resolucionExtraordinariaCNE_ValidaArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Quórum de 3 consejeros en el CNE, mayoría de concurrentes, votación nominal y voto dirimente en empate.", funcionesAsociadas := ["quorumCNE_Art29", "votacionOrdinariaCNE_ValidaArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable, resumen := "Ejecución inmediata, reconsideración con 3 votos y segunda reconsideración solo por unanimidad de 5.", funcionesAsociadas := ["votosReconsideracionCNE_Art30", "unanimidadReconsideracionCNE_Art30", "reconsideracionCNE_ProcedeArt30"] }
  , { unidadId := "art-31", categoria := .no_operativa, resumen := "Facultad del Pleno del CNE para constituirse en comisión general y fijar duración de intervenciones.", funcionesAsociadas := [] }
  , { unidadId := "art-32", categoria := .definicion, resumen := "Catálogo de catorce atribuciones de la Presidenta o Presidente del CNE.", funcionesAsociadas := ["AtribucionPresidenciaCNE_Art32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Período de 6 años de consejeros principales y apoyo mínimo de 2 consejeros para incluir temas en orden del día.", funcionesAsociadas := ["periodoConsejeroArt33", "apoyoMinimoOrdenDiaArt33", "solicitudOrdenDiaCNE_ValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Régimen de prelación, posesión y exclusión de cargo directivo para consejeros suplentes del CNE.", funcionesAsociadas := ["suplenteCNE_HabilitadoArt34"] }
  , { unidadId := "art-35", categoria := .no_operativa, resumen := "Definición organizativa de organismos electorales desconcentrados de carácter temporal.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Juntas Electorales de 5 vocales principales/suplentes con paridad y quórum mínimo de 3 vocales.", funcionesAsociadas := ["vocalesPrincipalesJuntaArt36", "quorumJuntaElectoralArt36", "juntaElectoralValidaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Competencias de Juntas Electorales y remisión de expediente foliado al TCE en plazo de 2 días.", funcionesAsociadas := ["plazoRemisionRecursoTCE_DiasArt37", "remisionExpedienteJuntaEnPlazoArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Fuero y autorización de procesamiento de vocales de Juntas Electorales (excluida violencia intrafamiliar).", funcionesAsociadas := ["inmunidadVocalJuntaAplicaArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Publicidad de sesiones de Juntas Electorales y sede en Quito de la Junta Especial del Exterior.", funcionesAsociadas := ["sesionYSedeJuntaExteriorValidaArt39"] }
  , { unidadId := "art-43", categoria := .regla_derrotable, resumen := "Juntas Receptoras del Voto de 3 a 5 vocales principales/suplentes y permanencia en segunda vuelta.", funcionesAsociadas := ["minVocalesJRV_Art43", "maxVocalesJRV_Art43", "integracionJRV_ValidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Requisitos de vocales de JRV (registro, alfabetismo) y notificación hasta 15 días antes de elecciones.", funcionesAsociadas := ["antelacionMinNotificacionJRV_DiasArt44", "designacionVocalJRV_OportunaArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Orden de subrogación de Presidencia y Secretaría en la instalación y funcionamiento de JRV.", funcionesAsociadas := ["subrogacionInternaJRV_ValidaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Reemplazo indistinto por suplentes y designación subsidiaria de Secretario de la JRV.", funcionesAsociadas := ["reemplazoYSecretariaJRV_ValidoArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Regla de espera de 30 minutos para instalación tardía de JRV y prohibición de abandono antes de escrutinio.", funcionesAsociadas := ["esperaInstalacionTardiaJRV_MinutosArt47", "instalacionTardiaJRV_ValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Instalación de JRV en recinto público fijado por Junta Provincial sin posibilidad de oposición.", funcionesAsociadas := ["recintoElectoralHabilitadoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Deberes de JRV y multa del 10 % del SBU por inasistencia a capacitación obligatoria (numeral 12).", funcionesAsociadas := ["multaInasistenciaCapacitacionBpsArt49", "calcularMultaCapacitacionJRV_CentavosArt49"] }
  , { unidadId := "art-50", categoria := .regla_derrotable, resumen := "Prohibiciones a JRV, incluyendo proselitismo dentro de 100 metros y restricción de horario electoral.", funcionesAsociadas := ["perimetroProhibicionProselitismoMetrosArt50", "actuacionJRV_LicitaArt50"] }
  , { unidadId := "art-51", categoria := .regla_derrotable, resumen := "Régimen de horario de JRV en el exterior igual al nacional salvo fuerza mayor aprobada por el CNE.", funcionesAsociadas := ["horarioJRVExteriorValidoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Inicio de difusión electoral en el exterior en plazo máximo de 15 días desde la convocatoria.", funcionesAsociadas := ["plazoInicioDifusionExteriorDiasArt52", "difusionExteriorEnPlazoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Comunicación inmediata a Estados extranjeros sobre procesos y calendario electoral en el exterior.", funcionesAsociadas := ["comunicacionEstadosExtranjerosOportunaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "JRV en el exterior integradas por 3 a 5 vocales del registro consular y escrutinio público.", funcionesAsociadas := ["minVocalesJRVExteriorArt54", "maxVocalesJRVExteriorArt54", "jrvExteriorValidaArt54"] }
  , { unidadId := "art-55", categoria := .regla_derrotable, resumen := "Remisión consular de documentos electorales en 1 día, ampliable por fuerza mayor aprobada por el CNE.", funcionesAsociadas := ["plazoRemisionConsularDiasArt55", "remisionConsularEnPlazoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Sufragio de miembros activos de FFAA y Policía Nacional con prohibición absoluta de ingresar armados.", funcionesAsociadas := ["votoFuerzaPublicaValidoArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Juntas especiales en Centros de Rehabilitación Social para personas empadronadas sin condena ejecutoriada.", funcionesAsociadas := ["habilitadoVotoPPL_Art57"] }
  , { unidadId := "art-58", categoria := .no_operativa, resumen := "Definición orgánica de Delegaciones Provinciales y Distritales como unidades permanentes.", funcionesAsociadas := [] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Dirección de Delegaciones Provinciales por titular de libre nombramiento y remoción designado por el Pleno.", funcionesAsociadas := ["directorDelegacionCNE_ValidoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Atribuciones de direcciones provinciales y requisito de empadronamiento para delegados del exterior.", funcionesAsociadas := ["delegadoExteriorHabilitadoArt60"] }
  , { unidadId := "art-61", categoria := .no_operativa, resumen := "Definición institucional de misión y ámbito competencial del Tribunal Contencioso Electoral.", funcionesAsociadas := [] }
  , { unidadId := "art-62", categoria := .no_operativa, resumen := "Definición orgánica del Pleno como máxima autoridad jurisdiccional colegiada del TCE.", funcionesAsociadas := [] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Conformación del TCE por 5 jueces principales/suplentes por 6 años, renovación parcial cada 3 años (2 y 3).", funcionesAsociadas := ["integrantesTCE_Art63", "periodoJuezTCE_AniosArt63", "conformacionTCE_ValidaArt63"] }
  , { unidadId := "art-64", categoria := .regla_derrotable, resumen := "Designación excepcional de conjueces ocasionales del TCE por congestión de causas y orden CPCCS.", funcionesAsociadas := ["conjuezTCE_HabilitadoArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Elección de Presidencia y Vicepresidencia del TCE por 3 años con reelección, paridad y alternabilidad.", funcionesAsociadas := ["periodoPresidenciaTCE_AniosArt65", "eleccionPresidenciaTCE_ValidaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Quórum de gestión TCE (3 jueces, 3 votos) y quórum jurisdiccional obligatorio (5 jueces, voto obligatorio, 3 positivos).", funcionesAsociadas := ["quorumGestionTCE_Art66", "quorumJurisdiccionalTCE_Art66", "mayoriaJurisdiccionalTCE_Art66", "decisionTCE_ValidaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Equiparación de requisitos para juez del TCE con los de juez de la Corte Nacional de Justicia.", funcionesAsociadas := ["cumpleRequisitosJuezTCE_Art67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Impedimento para integrar el TCE de candidatos de elección popular y militares o policías activos.", funcionesAsociadas := ["impedidoIntegrarTCE_Art68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Dedicación exclusiva del juez del TCE incompatible con otro cargo, salvo docencia universitaria fuera de horario.", funcionesAsociadas := ["compatibilidadCargoJuezTCE_Art69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Funciones del TCE y carácter de jurisprudencia obligatoria, última instancia e irrecurribilidad de fallos.", funcionesAsociadas := ["falloTCE_IrrecurribleArt70"] }
  , { unidadId := "art-71", categoria := .definicion, resumen := "Catálogo de once atribuciones de la Presidencia del Tribunal Contencioso Electoral.", funcionesAsociadas := ["AtribucionPresidenciaTCE_Art71"] }
  , { unidadId := "art-72", categoria := .regla_derrotable, resumen := "Principios procesales electorales y única instancia ante el Pleno salvo Art. 269 num. 12, 13, 15 y revisión.", funcionesAsociadas := ["tieneDobleInstanciaTCE_Art72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Deberes de jueces del TCE y obligación de consignar su voto en todos los actos y resoluciones.", funcionesAsociadas := ["deberVotoJuezTCE_CumplidoArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Existencia de 5 juezas o jueces suplentes en el Tribunal Contencioso Electoral.", funcionesAsociadas := ["suplentesTCE_Art74", "nominaSuplentesTCE_ValidaArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Requisitos de Secretaría General del TCE, incluyendo 5 años de ejercicio, judicatura o docencia jurídica.", funcionesAsociadas := ["minExperienciaSecGenTCE_AniosArt75", "cumpleRequisitosSecGenTCE_Art75"] }
  , { unidadId := "art-76", categoria := .definicion, resumen := "Catálogo de nueve atribuciones de la Secretaría General del Tribunal Contencioso Electoral.", funcionesAsociadas := ["AtribucionSecretariaTCE_Art76"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Registro electoral (>16 años), entrega 90d antes, observaciones 15d, absolución 10d, publicación 30d e inalterabilidad 2da vuelta.", funcionesAsociadas := ["edadMinRegistroElectoralAniosArt78", "antelacionEntregaRegistroDiasArt78", "plazoObservacionesRegistroDiasArt78", "plazoAbsolucionRegistroDiasArt78", "antelacionPublicacionRegistroDiasArt78", "cicloRegistroElectoralValidoArt78"] }
  , { unidadId := "art-79", categoria := .no_operativa, resumen := "Facultad organizativa del CNE para determinar el número de urnas en cada Junta Receptora del Voto.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Corte de inclusión en padrón electoral según cedulación hasta el cierre fijado por el CNE.", funcionesAsociadas := ["incluidoEnPadronActualArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Deber judicial de comunicar al CNE las sentencias ejecutoriadas que suspendan derechos políticos.", funcionesAsociadas := ["comunicacionSuspensionDerechosArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Actualización del padrón con cambios de domicilio realizados hasta 90 días antes de la convocatoria.", funcionesAsociadas := ["antelacionCambioDomicilioDiasArt82", "cambioDomicilioAplicaEleccionActualArt82"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Potestad reglamentaria del CNE sobre registro electoral, domicilio y certificados de votación.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_mixta, resumen := "Coordinación previa obligatoria entre CNE y TCE sobre calendario electoral y tiempos prudenciales mínimos.", funcionesAsociadas := ["coordinacionCalendarioValidaArt84"] }
  , { unidadId := "art-84-1", categoria := .regla_determinista, resumen := "Publicación obligatoria de la convocatoria electoral en el Registro Oficial y difusión nacional y consular.", funcionesAsociadas := ["difusionConvocatoriaCompletaArt84_1"] }
  , { unidadId := "art-85", categoria := .regla_derrotable, resumen := "Convocatoria a elecciones con al menos 120 días de anticipación, salvo plazos constitucionales/legales distintos.", funcionesAsociadas := ["antelacionMinConvocatoriaDiasArt85", "convocatoriaEnPlazoArt85"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Convocatoria en 7 días ante destitución presidencial o disolución de Asamblea y elecciones en menos de 120 días.", funcionesAsociadas := ["plazoConvocatoriaAnticipadaDiasArt87", "topeReferencialEleccionAnticipadaDiasArt87", "convocatoriaMuerteCruzadaValidaArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Requerimiento de 48h de Corte Constitucional por omisión de convocatoria y concurso CPCCS en 30 días.", funcionesAsociadas := ["plazoRequerimientoCC_HorasArt88", "plazoConcursoCPCCS_DiasArt88", "intervencionCC_PorOmisionConvocatoriaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Elecciones nacionales cada 4 años y umbral de primera vuelta (mayoría absoluta o 40 % con >10 pp de ventaja).", funcionesAsociadas := ["periodoEleccionesNacionalesAniosArt89", "umbralPrimeraVueltaBpsArt89", "diferenciaMinPrimeraVueltaBpsArt89", "ganaEnPrimeraVueltaArt89", "periodicidadEleccionNacionalValidaArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Elecciones seccionales cada 4 años y prohibición de concurrencia con elecciones nacionales.", funcionesAsociadas := ["periodoEleccionesSeccionalesAniosArt90", "eleccionSeccionalValidaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Fechas exactas de posesión (24 mayo, 14 mayo, 10d y 5d antes), 15d en anticipadas y 45d nuevas circunscripciones.", funcionesAsociadas := ["DignidadPosesionArt91", "posesionOrdinariaEnFechaArt91", "plazosPosesionEspecialEnReglaArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Primera reunión de Consejos Provinciales en el décimo quinto día (15d) posterior a posesión local.", funcionesAsociadas := ["diaReunionConsejoProvincialArt92", "primeraReunionConsejoProvincialValidaArt92"] }
  , { unidadId := "art-93", categoria := .regla_derrotable, resumen := "Reelección única (1 vez), renuncia para cargo distinto, licencia en campaña y cómputo de subrogación de 2 años.", funcionesAsociadas := ["maxReeleccionesArt93", "antelacionSubrogacionReeleccionAniosArt93", "reeleccionOPostulacionPermitidaArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Primarias o procesos internos democráticos y cuota mínima de 50 % de listas encabezadas por mujeres.", funcionesAsociadas := ["cuotaMinimaEncabezamientoMujeresBpsArt94", "primariasYEncabezamientoValidoArt94"] }
  , { unidadId := "art-95", categoria := .regla_derrotable, resumen := "Requisitos de candidaturas: 35 años Presidencia, 18 años otras dignidades, 2 años residencia y declaración notarial.", funcionesAsociadas := ["NivelDignidadCandidatoArt95", "edadMinPresidenteAniosArt95", "edadMinOtrasDignidadesAniosArt95", "minResidenciaJurisdiccionAniosArt95", "cumpleRequisitosCandidaturaArt95"] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Inhabilidades electorales, incluida renuncia con 6 meses de antelación para jueces, función electoral y exterior.", funcionesAsociadas := ["antelacionRenunciaFuncionariosMesesArt96", "candidatoInhabilitadoArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Obligatoriedad de plan de trabajo con cuatro contenidos mínimos, responsable económico y hoja de vida.", funcionesAsociadas := ["expedienteInscripcionCompletoArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Presentación de candidaturas al menos 100 días antes de las elecciones e instalación en sesión permanente.", funcionesAsociadas := ["antelacionMinPresentacionCandDiasArt98", "presentacionCandidaturasEnPlazoArt98"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Legitimación y órgano competente para presentar candidaturas nacionales, del exterior, locales y en alianza.", funcionesAsociadas := ["presentacionAnteOrganoLegitimadoArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Trámite de objeciones: 1d nómina, 2d objeción, 1d traslado, 2d contestación, 2d resolución y 1d notificación.", funcionesAsociadas := ["plazoNotifNominaDiasArt101", "plazoObjecionCandDiasArt101", "plazoTrasladoObjecionDiasArt101", "plazoContestacionObjecionDiasArt101", "plazoResolucionObjecionDiasArt101", "plazoNotifResolObjecionDiasArt101", "tramiteObjecionEnPlazosArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Impugnación ante CNE: 2d interposición, 2d envío expediente, 3d resolución, 1d comunicación y 1d notificación.", funcionesAsociadas := ["plazoImpugnacionCNE_DiasArt102", "plazoEnvioExpCNE_DiasArt102", "plazoResolucionCNE_DiasArt102", "plazoComunicacionJuntaDiasArt102", "plazoNotifPartesCNE_DiasArt102", "tramiteImpugnacionCNE_EnPlazosArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Apelación ante TCE: 3d interposición, 3d envío expediente por CNE y 15d máximo para resolución.", funcionesAsociadas := ["plazoApelacionTCE_DiasArt103", "plazoEnvioExpTCE_DiasArt103", "plazoResolucionTCE_DiasArt103", "tramiteApelacionTCE_EnPlazosArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Reemplazo de candidatos rechazados en 2d y recurso subjetivo ante TCE (3d, admisión 2d, resolución 15d).", funcionesAsociadas := ["plazoNuevaListaDiasArt104", "plazoRecursoSubjetivoRechazoDiasArt104", "plazoAdmisionRechazoDiasArt104", "plazoResolucionRechazoDiasArt104", "subsanacionORecursoRechazoEnPlazoArt104"] }
  , { unidadId := "art-105", categoria := .regla_derrotable, resumen := "Causales taxativas de negativa de inscripción y subsanación de requisitos en 48 horas tras notificación.", funcionesAsociadas := ["plazoSubsanacionRequisitosHorasArt105", "debeNegarseInscripcionArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Recurso por negativa de inscripción ante TCE: 2d interposición, 2d admisión y 15d resolución.", funcionesAsociadas := ["plazoRecursoNegativaDiasArt106", "plazoAdmisionNegativaDiasArt106", "plazoResolucionNegativaDiasArt106", "recursoNegativaInscripcionEnPlazosArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Comunicación de listas calificadas por juntas provinciales al CNE en las 24 horas posteriores.", funcionesAsociadas := ["plazoComunicacionListasHorasArt107", "comunicacionListasCalificadasEnPlazoArt107"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cd_b1_quorum_cne_menor_3_invalido_art29 :
    ∀ (p f c : Nat) (dir : Bool),
      p < 3 → votacionOrdinariaCNE_ValidaArt29 p f c dir = false := by
  intro p f c dir hp
  unfold votacionOrdinariaCNE_ValidaArt29 quorumCNE_Art29
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

theorem thm_cd_b1_decision_jurisdiccional_tce_exige_5_jueces_art66 :
    ∀ (p v : Bool) (todos : Bool) (np nv : Nat),
      np < 5 → decisionTCE_ValidaArt66 true p v todos np nv = false := by
  intro p v todos np nv hnp
  unfold decisionTCE_ValidaArt66 quorumJurisdiccionalTCE_Art66 mayoriaJurisdiccionalTCE_Art66
  simp only [↓reduceIte, Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true,
    beq_iff_eq, decide_eq_true_eq]
  right
  omega

theorem thm_cd_b1_fuerza_publica_armada_prohibida_art56 :
    votoFuerzaPublicaValidoArt56 true = false := by
  rfl

theorem thm_cd_b1_primera_vuelta_monotona_votos_art89 :
    ∀ (v1 v2 seg tot : Nat),
      v1 ≤ v2 →
      ganaEnPrimeraVueltaArt89 v1 seg tot = true →
      ganaEnPrimeraVueltaArt89 v2 seg tot = true := by
  intro v1 v2 seg tot hle h1
  unfold ganaEnPrimeraVueltaArt89 umbralPrimeraVueltaBpsArt89 diferenciaMinPrimeraVueltaBpsArt89 at *
  cases h0 : (tot == 0)
  · simp only [h0, Bool.false_eq_true, ↓reduceIte, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq] at h1 ⊢
    rcases h1 with hmaj | ⟨h40, hgt, hdiff⟩
    · left
      omega
    · right
      refine ⟨?_, ?_, ?_⟩
      · exact Nat.le_trans h40 (Nat.mul_le_mul_right 10000 hle)
      · omega
      · have hsub : v1 - seg ≤ v2 - seg := Nat.sub_le_sub_right hle seg
        exact Nat.lt_of_lt_of_le hdiff (Nat.mul_le_mul_right 10000 hsub)
  · simp [h0] at h1

theorem thm_cd_b1_candidato_presidencial_menor_35_invalido_art95 :
    ∀ (edad : Anios) (nac goce juris : Bool) (res : Anios) (reg decl : Bool),
      edad.valor < 35 →
      cumpleRequisitosCandidaturaArt95 .binomioPresidencial edad nac goce juris res reg decl = false := by
  intro edad nac goce juris res reg decl he
  unfold cumpleRequisitosCandidaturaArt95 edadMinPresidenteAniosArt95
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left; left; left
  omega

theorem thm_cd_b1_cuota_jovenes_bajo_25_porciento_invalida_art3 :
    ∀ (alt : Bool) (jov tot : Nat),
      jov * 10000 < tot * 2500 →
      cumpleParidadYCuotaJovenesArt3 true alt jov tot = false := by
  intro alt jov tot hj
  unfold cumpleParidadYCuotaJovenesArt3 cuotaMinimaJovenesBpsArt3
  simp only [Bool.and_eq_false_iff, Bool.or_eq_false_iff, Bool.not_true]
  right
  exact ⟨trivial, Or.inr (by simp only [decide_eq_false_iff_not]; omega)⟩

theorem thm_cd_b1_voto_ppl_con_sentencia_ejecutoriada_impedido_art57 :
    ∀ (emp : Bool), habilitadoVotoPPL_Art57 emp true = false := by
  intro emp
  cases emp <;> rfl

theorem thm_cd_b1_convocatoria_menor_120_sin_regimen_especial_invalida_art85 :
    ∀ (d : Dias), d.valor < 120 → convocatoriaEnPlazoArt85 d false = false := by
  intro d hd
  unfold convocatoriaEnPlazoArt85 antelacionMinConvocatoriaDiasArt85
  simp only [Bool.false_or, decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    gozaDerechoParticipacionArt2 false true = true ∧
    gozaDerechoParticipacionArt2 false false = false ∧
    cumpleParidadYCuotaJovenesArt3 true true 1 4 = true ∧
    cumpleParidadYCuotaJovenesArt3 true true 2499 10000 = false ∧
    cumpleParidadYCuotaJovenesArt3 true true 2500 10000 = true ∧
    cumpleParidadYCuotaJovenesArt3 true true 2501 10000 = true ∧
    electorHabilitadoArt5 true = true ∧
    reformaElectoralPermitidaArt7 ⟨0⟩ = false ∧
    reformaElectoralPermitidaArt7 ⟨1⟩ = true ∧
    reformaElectoralPermitidaArt7 ⟨2⟩ = true ∧
    proyectoCNE_VigentePorMinisterioLeyArt7 true false ⟨29⟩ = false ∧
    proyectoCNE_VigentePorMinisterioLeyArt7 true false ⟨30⟩ = false ∧
    proyectoCNE_VigentePorMinisterioLeyArt7 true false ⟨31⟩ = true ∧
    resuelveCorteConstitucionalConflictoArt8 false = true ∧
    puedeSufragarConDocumentoArt12 true true = true ∧
    puedeVotarEnExteriorArt13 true true = true ∧
    derechosPoliticosSuspendidosArt14 .insolvenciaOQuiebraNoFraudulenta true = false ∧
    derechosPoliticosSuspendidosArt14 .sancionEjecutoriadaTCE true = true ∧
    convocatoriaReservasPermitidaArt15 true ⟨29⟩ false = false ∧
    convocatoriaReservasPermitidaArt15 true ⟨30⟩ false = false ∧
    convocatoriaReservasPermitidaArt15 true ⟨31⟩ false = true ∧
    convocatoriaReservasPermitidaArt15 false ⟨7⟩ false = false ∧
    convocatoriaReservasPermitidaArt15 false ⟨8⟩ false = false ∧
    convocatoriaReservasPermitidaArt15 false ⟨9⟩ false = true := by
  decide

example :
    actuacionFuerzaPublicaElectoralValidaArt16 false true = true ∧
    inmunidadDetencionElectoralAplicaArt17 true false false = true ∧
    procesamientoYJuicioPoliticoValidoArt19 true false false false = true ∧
    colaboracionElectoralProcedeArt21 true false = true ∧
    competenciaPrivativaElectoralValidaArt23 true true = true ∧
    conformacionYPresidenciaCNE_ValidaArt24 4 5 ⟨6⟩ ⟨3⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 1 2 3 true = true ∧
    conformacionYPresidenciaCNE_ValidaArt24 6 5 ⟨6⟩ ⟨3⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨5⟩ ⟨3⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨7⟩ ⟨3⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨2⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨4⟩ 1 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 0 2 3 true = true ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 2 2 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 1 1 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 1 3 3 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 1 2 2 true = false ∧
    conformacionYPresidenciaCNE_ValidaArt24 5 5 ⟨6⟩ ⟨3⟩ 1 2 4 true = false ∧
    sesionCNE_InstaladaArt26 true true = true ∧
    convocatoriaOrdinariaCNE_ValidaArt27 ⟨11⟩ true = false ∧
    convocatoriaOrdinariaCNE_ValidaArt27 ⟨12⟩ true = true ∧
    convocatoriaOrdinariaCNE_ValidaArt27 ⟨13⟩ true = true := by
  decide

example :
    resolucionExtraordinariaCNE_ValidaArt28 ⟨11⟩ 0 3 3 3 = false ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨12⟩ 0 2 3 3 = false ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨12⟩ 0 3 3 3 = true ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨12⟩ 0 3 3 2 = false ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨12⟩ 0 4 4 3 = true ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨0⟩ 4 0 4 3 = false ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨0⟩ 5 0 4 3 = true ∧
    resolucionExtraordinariaCNE_ValidaArt28 ⟨0⟩ 6 0 4 3 = false ∧
    votacionOrdinariaCNE_ValidaArt29 2 2 0 false = false ∧
    votacionOrdinariaCNE_ValidaArt29 3 2 1 false = true ∧
    votacionOrdinariaCNE_ValidaArt29 4 2 2 true = true ∧
    reconsideracionCNE_ProcedeArt30 false true true true 3 2 = false ∧
    reconsideracionCNE_ProcedeArt30 false true true true 3 3 = true ∧
    reconsideracionCNE_ProcedeArt30 false true true true 4 4 = true ∧
    reconsideracionCNE_ProcedeArt30 true true true true 4 4 = false ∧
    reconsideracionCNE_ProcedeArt30 true true true true 5 5 = true ∧
    reconsideracionCNE_ProcedeArt30 true true true true 6 6 = false ∧
    solicitudOrdenDiaCNE_ValidaArt33 ⟨5⟩ 2 = false ∧
    solicitudOrdenDiaCNE_ValidaArt33 ⟨6⟩ 2 = true ∧
    solicitudOrdenDiaCNE_ValidaArt33 ⟨7⟩ 2 = false ∧
    solicitudOrdenDiaCNE_ValidaArt33 ⟨6⟩ 1 = false ∧
    solicitudOrdenDiaCNE_ValidaArt33 ⟨6⟩ 3 = true ∧
    suplenteCNE_HabilitadoArt34 true true false = true := by
  decide

example :
    juntaElectoralValidaArt36 4 5 3 true = false ∧
    juntaElectoralValidaArt36 5 5 3 true = true ∧
    juntaElectoralValidaArt36 6 5 3 true = false ∧
    juntaElectoralValidaArt36 5 5 2 true = false ∧
    juntaElectoralValidaArt36 5 5 4 true = true ∧
    remisionExpedienteJuntaEnPlazoArt37 true ⟨1⟩ = true ∧
    remisionExpedienteJuntaEnPlazoArt37 true ⟨2⟩ = true ∧
    remisionExpedienteJuntaEnPlazoArt37 true ⟨3⟩ = false ∧
    inmunidadVocalJuntaAplicaArt38 false false false = true ∧
    sesionYSedeJuntaExteriorValidaArt39 true true = true ∧
    integracionJRV_ValidaArt43 2 2 false false = false ∧
    integracionJRV_ValidaArt43 3 3 false false = true ∧
    integracionJRV_ValidaArt43 4 4 false false = true ∧
    integracionJRV_ValidaArt43 5 5 false false = true ∧
    integracionJRV_ValidaArt43 6 6 false false = false ∧
    designacionVocalJRV_OportunaArt44 true true ⟨14⟩ = false ∧
    designacionVocalJRV_OportunaArt44 true true ⟨15⟩ = true ∧
    designacionVocalJRV_OportunaArt44 true true ⟨16⟩ = true ∧
    subrogacionInternaJRV_ValidaArt45 true true = true ∧
    reemplazoYSecretariaJRV_ValidoArt46 true = true ∧
    instalacionTardiaJRV_ValidaArt47 29 1 true = false ∧
    instalacionTardiaJRV_ValidaArt47 30 1 true = true ∧
    instalacionTardiaJRV_ValidaArt47 31 1 true = true ∧
    instalacionTardiaJRV_ValidaArt47 10 2 true = false ∧
    instalacionTardiaJRV_ValidaArt47 10 3 true = true ∧
    instalacionTardiaJRV_ValidaArt47 10 4 true = true ∧
    recintoElectoralHabilitadoArt48 true true = true := by
  decide

example :
    calcularMultaCapacitacionJRV_CentavosArt49 ⟨47000⟩ true = ⟨0⟩ ∧
    calcularMultaCapacitacionJRV_CentavosArt49 ⟨10000⟩ false = ⟨1000⟩ ∧
    calcularMultaCapacitacionJRV_CentavosArt49 ⟨10000⟩ false ≠ ⟨999⟩ ∧
    calcularMultaCapacitacionJRV_CentavosArt49 ⟨10000⟩ false ≠ ⟨1001⟩ ∧
    actuacionJRV_LicitaArt50 0 100 false false = false ∧
    actuacionJRV_LicitaArt50 1 99 false false = false ∧
    actuacionJRV_LicitaArt50 1 100 false false = true ∧
    actuacionJRV_LicitaArt50 1 101 false false = true ∧
    actuacionJRV_LicitaArt50 2 100 false false = false ∧
    horarioJRVExteriorValidoArt51 true false = true ∧
    difusionExteriorEnPlazoArt52 ⟨14⟩ = true ∧
    difusionExteriorEnPlazoArt52 ⟨15⟩ = true ∧
    difusionExteriorEnPlazoArt52 ⟨16⟩ = false ∧
    comunicacionEstadosExtranjerosOportunaArt53 true = true ∧
    jrvExteriorValidaArt54 2 true true = false ∧
    jrvExteriorValidaArt54 3 true true = true ∧
    jrvExteriorValidaArt54 4 true true = true ∧
    jrvExteriorValidaArt54 5 true true = true ∧
    jrvExteriorValidaArt54 6 true true = false ∧
    remisionConsularEnPlazoArt55 ⟨0⟩ false = true ∧
    remisionConsularEnPlazoArt55 ⟨1⟩ false = true ∧
    remisionConsularEnPlazoArt55 ⟨2⟩ false = false ∧
    votoFuerzaPublicaValidoArt56 false = true ∧
    habilitadoVotoPPL_Art57 true false = true ∧
    directorDelegacionCNE_ValidoArt59 true true = true ∧
    delegadoExteriorHabilitadoArt60 true = true := by
  decide

example :
    conformacionTCE_ValidaArt63 4 5 ⟨6⟩ 2 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨6⟩ 2 3 true = true ∧
    conformacionTCE_ValidaArt63 6 5 ⟨6⟩ 2 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨5⟩ 2 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨7⟩ 2 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨6⟩ 1 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨6⟩ 3 3 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨6⟩ 2 2 true = false ∧
    conformacionTCE_ValidaArt63 5 5 ⟨6⟩ 2 4 true = false ∧
    conjuezTCE_HabilitadoArt64 true true true true = true ∧
    eleccionPresidenciaTCE_ValidaArt65 ⟨2⟩ true = false ∧
    eleccionPresidenciaTCE_ValidaArt65 ⟨3⟩ true = true ∧
    eleccionPresidenciaTCE_ValidaArt65 ⟨4⟩ true = false ∧
    decisionTCE_ValidaArt66 false true true true 2 3 = false ∧
    decisionTCE_ValidaArt66 false true true true 3 3 = true ∧
    decisionTCE_ValidaArt66 false true true true 4 3 = true ∧
    decisionTCE_ValidaArt66 false true true true 3 2 = false ∧
    decisionTCE_ValidaArt66 true true true true 4 3 = false ∧
    decisionTCE_ValidaArt66 true true true true 5 3 = true ∧
    decisionTCE_ValidaArt66 true true true true 6 3 = false ∧
    decisionTCE_ValidaArt66 true true true true 5 2 = false ∧
    decisionTCE_ValidaArt66 true true true true 5 4 = true := by
  decide

example :
    cumpleRequisitosJuezTCE_Art67 true = true ∧
    impedidoIntegrarTCE_Art68 true false = true ∧
    compatibilidadCargoJuezTCE_Art69 true true = true ∧
    falloTCE_IrrecurribleArt70 true true = true ∧
    tieneDobleInstanciaTCE_Art72 true false = true ∧
    deberVotoJuezTCE_CumplidoArt73 true = true ∧
    nominaSuplentesTCE_ValidaArt74 4 = false ∧
    nominaSuplentesTCE_ValidaArt74 5 = true ∧
    nominaSuplentesTCE_ValidaArt74 6 = false ∧
    cumpleRequisitosSecGenTCE_Art75 true true ⟨4⟩ = false ∧
    cumpleRequisitosSecGenTCE_Art75 true true ⟨5⟩ = true ∧
    cumpleRequisitosSecGenTCE_Art75 true true ⟨6⟩ = true ∧
    cicloRegistroElectoralValidoArt78 ⟨15⟩ ⟨90⟩ ⟨15⟩ ⟨10⟩ ⟨30⟩ false false = false ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨15⟩ ⟨10⟩ ⟨30⟩ false false = true ∧
    cicloRegistroElectoralValidoArt78 ⟨17⟩ ⟨90⟩ ⟨15⟩ ⟨10⟩ ⟨30⟩ false false = true ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨89⟩ ⟨15⟩ ⟨10⟩ ⟨30⟩ false false = false ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨91⟩ ⟨15⟩ ⟨10⟩ ⟨30⟩ false false = true ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨16⟩ ⟨10⟩ ⟨30⟩ false false = false ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨14⟩ ⟨10⟩ ⟨30⟩ false false = true ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨15⟩ ⟨11⟩ ⟨30⟩ false false = false ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨15⟩ ⟨9⟩ ⟨30⟩ false false = true ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨15⟩ ⟨10⟩ ⟨29⟩ false false = false ∧
    cicloRegistroElectoralValidoArt78 ⟨16⟩ ⟨90⟩ ⟨15⟩ ⟨10⟩ ⟨31⟩ false false = true := by
  decide

example :
    incluidoEnPadronActualArt80 true = true ∧
    comunicacionSuspensionDerechosArt81 true true = true ∧
    cambioDomicilioAplicaEleccionActualArt82 ⟨89⟩ = false ∧
    cambioDomicilioAplicaEleccionActualArt82 ⟨90⟩ = true ∧
    cambioDomicilioAplicaEleccionActualArt82 ⟨91⟩ = true ∧
    coordinacionCalendarioValidaArt84 true = true ∧
    difusionConvocatoriaCompletaArt84_1 true true = true ∧
    convocatoriaEnPlazoArt85 ⟨119⟩ false = false ∧
    convocatoriaEnPlazoArt85 ⟨120⟩ false = true ∧
    convocatoriaEnPlazoArt85 ⟨121⟩ false = true ∧
    convocatoriaMuerteCruzadaValidaArt87 ⟨6⟩ ⟨119⟩ = true ∧
    convocatoriaMuerteCruzadaValidaArt87 ⟨7⟩ ⟨120⟩ = true ∧
    convocatoriaMuerteCruzadaValidaArt87 ⟨8⟩ ⟨120⟩ = false ∧
    convocatoriaMuerteCruzadaValidaArt87 ⟨7⟩ ⟨121⟩ = false ∧
    intervencionCC_PorOmisionConvocatoriaArt88 ⟨47⟩ ⟨30⟩ = false ∧
    intervencionCC_PorOmisionConvocatoriaArt88 ⟨48⟩ ⟨30⟩ = false ∧
    intervencionCC_PorOmisionConvocatoriaArt88 ⟨49⟩ ⟨30⟩ = true ∧
    intervencionCC_PorOmisionConvocatoriaArt88 ⟨49⟩ ⟨29⟩ = true ∧
    intervencionCC_PorOmisionConvocatoriaArt88 ⟨49⟩ ⟨31⟩ = false := by
  decide

example :
    ganaEnPrimeraVueltaArt89 5001 4999 10000 = true ∧
    ganaEnPrimeraVueltaArt89 5000 5000 10000 = false ∧
    ganaEnPrimeraVueltaArt89 4000 2999 10000 = true ∧
    ganaEnPrimeraVueltaArt89 3999 2998 10000 = false ∧
    ganaEnPrimeraVueltaArt89 4000 3000 10000 = false ∧
    ganaEnPrimeraVueltaArt89 4001 3000 10000 = true ∧
    periodicidadEleccionNacionalValidaArt89 ⟨3⟩ = false ∧
    periodicidadEleccionNacionalValidaArt89 ⟨4⟩ = true ∧
    periodicidadEleccionNacionalValidaArt89 ⟨5⟩ = false ∧
    eleccionSeccionalValidaArt90 ⟨3⟩ false = false ∧
    eleccionSeccionalValidaArt90 ⟨4⟩ false = true ∧
    eleccionSeccionalValidaArt90 ⟨5⟩ false = false ∧
    posesionOrdinariaEnFechaArt91 .presidenteYVicepresidente 4 24 = false ∧
    posesionOrdinariaEnFechaArt91 .presidenteYVicepresidente 5 23 = false ∧
    posesionOrdinariaEnFechaArt91 .presidenteYVicepresidente 5 24 = true ∧
    posesionOrdinariaEnFechaArt91 .presidenteYVicepresidente 5 25 = false ∧
    posesionOrdinariaEnFechaArt91 .presidenteYVicepresidente 6 24 = false ∧
    posesionOrdinariaEnFechaArt91 .asambleistaOGobernadorRegional 5 13 = false ∧
    posesionOrdinariaEnFechaArt91 .asambleistaOGobernadorRegional 5 14 = true ∧
    posesionOrdinariaEnFechaArt91 .asambleistaOGobernadorRegional 5 15 = false ∧
    posesionOrdinariaEnFechaArt91 .parlamentarioAndino 5 18 = false ∧
    posesionOrdinariaEnFechaArt91 .parlamentarioAndino 5 19 = true ∧
    posesionOrdinariaEnFechaArt91 .parlamentarioAndino 5 20 = false ∧
    posesionOrdinariaEnFechaArt91 .autoridadSeccionalLocal 5 13 = false ∧
    posesionOrdinariaEnFechaArt91 .autoridadSeccionalLocal 5 14 = true ∧
    posesionOrdinariaEnFechaArt91 .autoridadSeccionalLocal 5 15 = false ∧
    plazosPosesionEspecialEnReglaArt91 ⟨14⟩ ⟨44⟩ = true ∧
    plazosPosesionEspecialEnReglaArt91 ⟨15⟩ ⟨45⟩ = true ∧
    plazosPosesionEspecialEnReglaArt91 ⟨16⟩ ⟨45⟩ = false ∧
    plazosPosesionEspecialEnReglaArt91 ⟨15⟩ ⟨46⟩ = false ∧
    primeraReunionConsejoProvincialValidaArt92 ⟨14⟩ = false ∧
    primeraReunionConsejoProvincialValidaArt92 ⟨15⟩ = true ∧
    primeraReunionConsejoProvincialValidaArt92 ⟨16⟩ = false := by
  decide

example :
    reeleccionOPostulacionPermitidaArt93 0 0 false true true false ⟨0⟩ = true ∧
    reeleccionOPostulacionPermitidaArt93 1 0 false false true false ⟨0⟩ = true ∧
    reeleccionOPostulacionPermitidaArt93 1 1 false false true false ⟨0⟩ = true ∧
    reeleccionOPostulacionPermitidaArt93 1 2 false false true false ⟨0⟩ = false ∧
    reeleccionOPostulacionPermitidaArt93 1 1 false false true true ⟨1⟩ = true ∧
    reeleccionOPostulacionPermitidaArt93 1 1 false false true true ⟨2⟩ = false ∧
    reeleccionOPostulacionPermitidaArt93 1 1 false false true true ⟨3⟩ = false ∧
    reeleccionOPostulacionPermitidaArt93 2 0 false true false false ⟨0⟩ = true ∧
    primariasYEncabezamientoValidoArt94 true 4999 10000 = false ∧
    primariasYEncabezamientoValidoArt94 true 5000 10000 = true ∧
    primariasYEncabezamientoValidoArt94 true 5001 10000 = true ∧
    cumpleRequisitosCandidaturaArt95 .binomioPresidencial ⟨34⟩ true true true ⟨0⟩ true true = false ∧
    cumpleRequisitosCandidaturaArt95 .binomioPresidencial ⟨35⟩ true true true ⟨0⟩ true true = true ∧
    cumpleRequisitosCandidaturaArt95 .binomioPresidencial ⟨36⟩ true true true ⟨0⟩ true true = true ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨17⟩ false true true ⟨0⟩ true true = false ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨18⟩ false true true ⟨0⟩ true true = true ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨19⟩ false true true ⟨0⟩ true true = true ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨20⟩ false true false ⟨1⟩ true true = false ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨20⟩ false true false ⟨2⟩ true true = true ∧
    cumpleRequisitosCandidaturaArt95 .otraDignidadEleccionPopular ⟨20⟩ false true false ⟨3⟩ true true = true ∧
    candidatoInhabilitadoArt96 false false false true ⟨5⟩ false false = true ∧
    candidatoInhabilitadoArt96 false false false true ⟨6⟩ false false = false ∧
    candidatoInhabilitadoArt96 false false false true ⟨7⟩ false false = false ∧
    expedienteInscripcionCompletoArt97 true true true = true ∧
    presentacionCandidaturasEnPlazoArt98 ⟨99⟩ = false ∧
    presentacionCandidaturasEnPlazoArt98 ⟨100⟩ = true ∧
    presentacionCandidaturasEnPlazoArt98 ⟨101⟩ = true ∧
    presentacionAnteOrganoLegitimadoArt100 true true = true := by
  decide

example :
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨2⟩ ⟨1⟩ ⟨2⟩ ⟨2⟩ ⟨1⟩ = true ∧
    tramiteObjecionEnPlazosArt101 ⟨2⟩ ⟨2⟩ ⟨1⟩ ⟨2⟩ ⟨2⟩ ⟨1⟩ = false ∧
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨3⟩ ⟨1⟩ ⟨2⟩ ⟨2⟩ ⟨1⟩ = false ∧
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨2⟩ ⟨2⟩ ⟨2⟩ ⟨2⟩ ⟨1⟩ = false ∧
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨2⟩ ⟨1⟩ ⟨3⟩ ⟨2⟩ ⟨1⟩ = false ∧
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨2⟩ ⟨1⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ = false ∧
    tramiteObjecionEnPlazosArt101 ⟨1⟩ ⟨2⟩ ⟨1⟩ ⟨2⟩ ⟨2⟩ ⟨2⟩ = false ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ ⟨1⟩ = true ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨3⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ ⟨1⟩ = false ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨3⟩ ⟨3⟩ ⟨1⟩ ⟨1⟩ = false ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨2⟩ ⟨2⟩ ⟨1⟩ ⟨1⟩ = true ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨2⟩ ⟨4⟩ ⟨1⟩ ⟨1⟩ = false ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨2⟩ ⟨3⟩ ⟨2⟩ ⟨1⟩ = false ∧
    tramiteImpugnacionCNE_EnPlazosArt102 ⟨2⟩ ⟨2⟩ ⟨3⟩ ⟨1⟩ ⟨2⟩ = false ∧
    tramiteApelacionTCE_EnPlazosArt103 ⟨2⟩ ⟨3⟩ ⟨14⟩ = true ∧
    tramiteApelacionTCE_EnPlazosArt103 ⟨3⟩ ⟨3⟩ ⟨15⟩ = true ∧
    tramiteApelacionTCE_EnPlazosArt103 ⟨4⟩ ⟨3⟩ ⟨15⟩ = false ∧
    tramiteApelacionTCE_EnPlazosArt103 ⟨3⟩ ⟨4⟩ ⟨15⟩ = false ∧
    tramiteApelacionTCE_EnPlazosArt103 ⟨3⟩ ⟨3⟩ ⟨16⟩ = false := by
  decide

example :
    subsanacionORecursoRechazoEnPlazoArt104 ⟨2⟩ ⟨3⟩ ⟨2⟩ ⟨15⟩ true false = true ∧
    subsanacionORecursoRechazoEnPlazoArt104 ⟨3⟩ ⟨3⟩ ⟨2⟩ ⟨15⟩ true false = false ∧
    subsanacionORecursoRechazoEnPlazoArt104 ⟨2⟩ ⟨4⟩ ⟨2⟩ ⟨15⟩ true false = false ∧
    subsanacionORecursoRechazoEnPlazoArt104 ⟨2⟩ ⟨3⟩ ⟨3⟩ ⟨15⟩ true false = false ∧
    subsanacionORecursoRechazoEnPlazoArt104 ⟨2⟩ ⟨3⟩ ⟨2⟩ ⟨16⟩ true false = false ∧
    debeNegarseInscripcionArt105 true true false ⟨47⟩ true = false ∧
    debeNegarseInscripcionArt105 true true false ⟨48⟩ true = false ∧
    debeNegarseInscripcionArt105 true true false ⟨49⟩ true = true ∧
    recursoNegativaInscripcionEnPlazosArt106 ⟨2⟩ ⟨2⟩ ⟨15⟩ = true ∧
    recursoNegativaInscripcionEnPlazosArt106 ⟨3⟩ ⟨2⟩ ⟨15⟩ = false ∧
    recursoNegativaInscripcionEnPlazosArt106 ⟨2⟩ ⟨3⟩ ⟨15⟩ = false ∧
    recursoNegativaInscripcionEnPlazosArt106 ⟨2⟩ ⟨2⟩ ⟨16⟩ = false ∧
    comunicacionListasCalificadasEnPlazoArt107 ⟨23⟩ = true ∧
    comunicacionListasCalificadasEnPlazoArt107 ⟨24⟩ = true ∧
    comunicacionListasCalificadasEnPlazoArt107 ⟨25⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.CodigoDemocracia.Bloque01
