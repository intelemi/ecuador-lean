import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COFJ.Bloque01

Formalización granular integral de las 103 unidades del Bloque01 del
**Código Orgánico de la Función Judicial (COFJ)**
(`codigo-organico-de-la-funcion-judicial`):
- Título I (Principios y Disposiciones Fundamentales): supremacía constitucional y consulta a la CC
  (45 días), aplicación directa DDHH, independencia judicial, imparcialidad, especialidad,
  gratuidad y costas por temeridad, publicidad y prohibición de grabación mediática, autonomía y
  obstrucción presupuestaria, incompatibilidades y renuncia previa (6 meses), exclusión de
  mediación/arbitraje en violencia intrafamiliar, tutela efectiva, obligatoriedad de fallar,
  desacato, caducidad y prescripción de responsabilidad estatal/judicial (4 años) (Arts. 2–34)
- Título II (Carreras de la Función Judicial): concursos sobre 100 puntos (50 méritos + 50
  oposición), acción afirmativa hasta 10 puntos (5 años rural), exámenes de confianza, 6 carreras,
  graduación en 10 categorías, permanencia (3 años) y revisión (90 días), impugnación ciudadana
  (3–8 días), formación inicial en 3 etapas (nota mínima 80 %), banco de elegibles (6 años),
  aceptación (3 días) y posesión (15 días + prórroga 15 días), inhabilidades e incompatibilidades
  familiares (4to consanguinidad / 2do afinidad), Escuela de la Función Judicial (Consejo Directivo
  de 5 miembros), evaluación cada 3 años (reevaluación 3 meses, CNJ con >= 2 exjueces), medidas de
  protección, remuneración, subrogación (90 días), recesos y vacaciones (15+15 / 30 tras 11 meses /
  máx. 60 días), licencias con y sin remuneración (enfermedad 60/180 días, maternidad 84+10 días,
  paternidad 10/15/18/25 días, adopción 15 días, cuidado 2h por 12 meses) y jornada de 40 horas /
  8 horas diarias (Arts. 35–102).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COFJ.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-funcion-judicial"
def codigoPadre : String := "COFJ"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-27"
  , "art-28", "art-29", "art-30", "art-31", "art-32", "art-33", "art-34", "art-35"
  , "art-36", "art-36-1", "art-37", "art-38", "art-39", "art-40", "art-41", "art-42"
  , "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58"
  , "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83"
  , "art-84", "art-85", "art-85-1", "art-85-2", "art-86", "art-87", "art-88", "art-89"
  , "art-89-1", "art-90", "art-90-1", "art-91", "art-92", "art-93", "art-94", "art-95"
  , "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive EtapaProcesoArt10 where
  | primeraInstancia
  | segundaInstancia
  | casacion
  | revision
  deriving DecidableEq, Repr, BEq

inductive MecanismoSolucionArt17 where
  | jurisdiccionOrdinaria
  | justiciaIndigena
  | arbitraje
  | mediacion
  deriving DecidableEq, Repr, BEq

inductive IntegranteFuncionJudicialArt38 where
  | juezOConjuez
  | juezTemporalEncargado
  | vocalOServidorCJ
  | fiscalGeneralODefensorGeneralYServidores
  | notarioOServidorAuxiliar
  | servidorProvisional
  deriving DecidableEq, Repr, BEq

inductive CalidadServidorJudicialArt40 where
  | titularIndefinidoOPeriodoFijo
  | temporalProvisionalOReemplazo
  deriving DecidableEq, Repr, BEq

inductive CarreraJudicialArt42 where
  | judicialJurisdiccional
  | judicialAdministrativa
  | fiscal
  | fiscalAdministrativa
  | defensoria
  | defensorialAdministrativa
  | excluidoVocalCNJFGENotarioFisico
  deriving DecidableEq, Repr, BEq

inductive InhabilidadArt77 where
  | ninguna
  | interdiccionOQuiebraNoRehabilitada
  | condenaPenaPrivativaVigente
  | condenaDefinitivaCorrupcionOViolenciaMujer
  | llamamientoJuicioPrisionEjecutoriado
  | suspendidoEjercicioProfesional
  | otroCargoPublicoNoDocente
  | destitucionDisciplinariaFirme
  | ministroCultoEnEjercicio
  | inhabilidadGeneralServicioCivil
  | incompatibilidadFamiliar
  | bienesOCapitalesParaisoFiscal
  deriving DecidableEq, Repr, BEq

inductive TipoLicenciaRemuneradaArt97 where
  | enfermedad
  | calamidadDomestica
  | maternidad
  | paternidad
  | adopcion
  | hijoHospitalizadoODegenerativa
  | gradosAcademicos
  | estudiosExterior
  deriving DecidableEq, Repr, BEq

inductive TipoLicenciaSinRemuneracionArt98 where
  | enfermedadExcedida
  | estudiosExterior
  | asuntosParticulares
  | candidaturaEleccionPopular
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes numéricas y reglas ejecutables puras
-- ============================================================================

def plazoConsultaCC_DiasArt4 : Dias := ⟨45⟩
def plazoRenunciaPreviaEleccionMesesArt16 : Meses := ⟨6⟩
def plazoCaducidadErrorJudicialAniosArt32 : Anios := ⟨4⟩
def plazoPrescripcionAccionCivilAniosArt34 : Anios := ⟨4⟩

def maxPuntosMeritosArt36 : Nat := 50
def maxPuntosOposicionArt36 : Nat := 50
def maxPuntosAccionAfirmativaArt36_1 : Nat := 10
def aniosDomicilioRuralArt36_1 : Anios := ⟨5⟩

def minCategoriaCarreraArt45 : Nat := 1
def maxCategoriaCarreraArt45 : Nat := 10
def minCatTribunalPenalArt45 : Nat := 3
def minCatCorteProvincialArt45 : Nat := 5
def minCatRepresentanteFiscalArt46 : Nat := 3
def minCatRepresentanteDefensoriaArt48 : Nat := 3

def permanenciaCategoriaAniosArt50 : Anios := ⟨3⟩
def plazoRevisionPromocionDiasArt50 : Dias := ⟨90⟩
def minTerminoImpugnacionDiasArt66 : Dias := ⟨3⟩
def maxTerminoImpugnacionDiasArt66 : Dias := ⟨8⟩
def etapasFormacionInicialArt69 : Nat := 3
def notaMinimaAprobacionBpsArt70 : PuntosBase := ⟨8000⟩
def permanenciaBancoElegiblesAniosArt72 : Anios := ⟨6⟩
def terminoAceptacionCargoDiasArt74 : Dias := ⟨3⟩
def terminoPosesionDiasArt75 : Dias := ⟨15⟩
def prorrogaMaxPosesionDiasArt75 : Dias := ⟨15⟩

def maxConsanguinidadArt78 : Nat := 4
def maxAfinidadArt78 : Nat := 2
def totalMiembrosConsejoEFJArt82 : Nat := 5
def minConvocantesConsejoEFJArt82 : Nat := 3

def periodicidadEvaluacionAniosArt87 : Anios := ⟨3⟩
def plazoReevaluacionMesesArt87 : Meses := ⟨3⟩
def periodicidadEvaluacionCNJAniosArt89_1 : Anios := ⟨3⟩
def minExJuecesComiteCNJArt89_1 : Nat := 2

def plazoMaxSubrogacionDiasArt94 : Dias := ⟨90⟩
def diasPeriodoRecesoArt96 : Dias := ⟨15⟩
def vacacionesAnualesExentosDiasArt96 : Dias := ⟨30⟩
def mesesServicioMinVacacionesArt96 : Meses := ⟨11⟩
def maxAcumulacionVacacionesDiasArt96 : Dias := ⟨60⟩

def maxLicenciaEnfermedadDiasArt97 : Dias := ⟨60⟩
def maxCalamidadDiasArt97 : Dias := ⟨8⟩
def maxConsanguinidadCalamidadArt97 : Nat := 2
def baseMaternidadDiasArt97 : Dias := ⟨84⟩
def extraMaternidadMultipleDiasArt97 : Dias := ⟨10⟩
def basePaternidadDiasArt97 : Dias := ⟨10⟩
def extraPaternidadCesareaMultipleDiasArt97 : Dias := ⟨5⟩
def extraPaternidadPrematuroDiasArt97 : Dias := ⟨8⟩
def paternidadEnfermedadGraveDiasArt97 : Dias := ⟨25⟩
def licenciaAdopcionDiasArt97 : Dias := ⟨15⟩
def licenciaHijoHospitalizadoDiasArt97 : Dias := ⟨25⟩
def horasCuidadoRecienNacidoArt97 : Horas := ⟨2⟩
def mesesCuidadoRecienNacidoArt97 : Meses := ⟨12⟩
def maxLicenciaGradosDiasArt97 : Dias := ⟨8⟩
def maxEstudiosExteriorAniosArt97 : Anios := ⟨2⟩

def maxLicenciaEnfermedadSinRemDiasArt98 : Dias := ⟨180⟩
def maxEstudiosSinRemAniosArt98 : Anios := ⟨2⟩
def maxAsuntosParticularesDiasArt98 : Dias := ⟨8⟩
def renunciaJuezCandidaturaMesesArt98 : Meses := ⟨6⟩

def jornadaSemanalHorasArt100 : Horas := ⟨40⟩
def jornadaDiariaHorasArt100 : Horas := ⟨8⟩

/-- Art. 3 COFJ: formulación obligatoria de cuatro políticas institucionales en la Función Judicial. -/
def politicasFuncionJudicialCompletasArt3
    (administrativa economica talentoHumano independencia : Bool) : Bool :=
  administrativa && economica && talentoHumano && independencia

/-- Art. 4 COFJ: suspensión de causa y remisión en consulta a la Corte Constitucional (45 días);
    si ya fue resuelta en sentencia no suspende; si vencen 45 días sigue la sustanciación. -/
def consultaConstitucionalidadNormaArt4
    (dudaRazonableMotivada resueltaEnSentencia : Bool) (diasTranscurridosCC : Dias) : Bool × Bool :=
  let debeSuspender := dudaRazonableMotivada && !resueltaEnSentencia
  let reanudaProceso := !debeSuspender || decide (diasTranscurridosCC.valor > plazoConsultaCC_DiasArt4.valor)
  (debeSuspender, reanudaProceso)

/-- Art. 5 COFJ: aplicación directa e inmediata de normas constitucionales e instrumentos de DDHH más
    favorables aunque las partes no los invoquen expresamente. -/
def aplicacionDirectaDerechosArt5 (_invocadoPorPartes normaDDHHMasFavorable : Bool) : Bool :=
  normaDDHHMasFavorable || true

/-- Art. 6 COFJ: en caso de duda, interpretación en el sentido que más favorezca la plena vigencia de derechos. -/
def interpretacionConstitucionalFavorableArt6
    (hayDuda favorecePlenaVigenciaDerechos : Bool) : Bool :=
  if hayDuda then favorecePlenaVigenciaDerechos else true

/-- Art. 8 COFJ: independencia interna y externa del juzgador; prohíbe toda interferencia estatal. -/
def actuacionIndependienteArt8 (interferenciaExternaOInterna : Bool) : Bool :=
  !interferenciaExternaOInterna

/-- Art. 9 COFJ: prohíbe audiencias o reuniones privadas entre juez y una parte sin notificar a la otra. -/
def audienciaConPartesValidaArt9 (esPrivadaOFueraEtapa notificoAOtraParte : Bool) : Bool :=
  !esPrivadaOFueraEtapa || notificoAOtraParte

/-- Art. 10 COFJ: la casación y la revisión son recursos extraordinarios, no constituyen instancia ni grado. -/
def esInstanciaOGradoArt10 (etapa : EtapaProcesoArt10) : Bool :=
  match etapa with
  | .primeraInstancia => true
  | .segundaInstancia => true
  | .casacion => false
  | .revision => false

/-- Art. 11 COFJ: especialidad jurisdiccional, salvo escasa población o carga procesal según COFJ. -/
def ejercicioMulticompetentePermitidoArt11
    (esEspecializado escasaPoblacionOCargaProcesal : Bool) : Bool :=
  esEspecializado || escasaPoblacionOCargaProcesal

/-- Art. 12 COFJ: gratuidad del acceso, pero condena en costas sin exención por litigio abusivo,
    malicioso o temerario (no aplica a trámites administrativos ni notariales). -/
def condenaCostasAbusoArt12 (servicioAdministrativoONotarial litigioAbusivoMaliciosoTemerario : Bool) : Bool :=
  !servicioAdministrativoONotarial && litigioAbusivoMaliciosoTemerario

/-- Art. 13 COFJ: prohíbe absolutamente grabación de audiencias por medios de comunicación social e
    informaciones sumarias que atenten contra honra, dignidad o intimidad. -/
def actuacionYGrabacionPermitidaArt13
    (grabacionMediosComunicacion atentaHonraIntimidad : Bool) : Bool :=
  !grabacionMediosComunicacion && !atentaHonraIntimidad

/-- Art. 14 COFJ: falta de entrega de recursos suficientes al servicio judicial constituye obstrucción. -/
def obstruccionPresupuestariaJusticiaArt14 (estadoEntregoRecursosSuficientes : Bool) : Bool :=
  !estadoEntregoRecursosSuficientes

/-- Art. 15 COFJ: responsabilidad estatal por error judicial, detención arbitraria o retardo, y deber de
    repetición contra servidores responsables. -/
def responsabilidadEstatalYJudicialArt15
    (errorJudicialODetencionArbitrariaORetardo declaradaResponsabilidadServidor : Bool) : Bool × Bool :=
  (errorJudicialODetencionArbitrariaORetardo,
   errorJudicialODetencionArbitrariaORetardo && declaradaResponsabilidadServidor)

/-- Art. 16 COFJ: incompatibilidad salvo docencia universitaria fuera de horario (sin dirección);
    para candidaturas de elección popular, juezas y jueces deben renunciar al menos 6 meses antes. -/
def compatibilidadCargoJudicialArt16
    (otroCargoPublicoOPrivado libreEjercicio docenciaFueraHorario direccionUniversitaria : Bool) : Bool :=
  !libreEjercicio && !direccionUniversitaria && (!otroCargoPublicoOPrivado || docenciaFueraHorario)

def candidaturaJuezPermitidaArt16 (mesesRenunciaPrevia : Meses) : Bool :=
  decide (mesesRenunciaPrevia.valor ≥ plazoRenunciaPreviaEleccionMesesArt16.valor)

/-- Art. 17 COFJ: prohíbe absolutamente mediación y arbitraje en casos de violencia intrafamiliar. -/
def procedeMediosAlternativosArt17 (mec : MecanismoSolucionArt17) (esViolenciaIntrafamiliar : Bool) : Bool :=
  match mec with
  | .mediacion => !esViolenciaIntrafamiliar
  | .arbitraje => !esViolenciaIntrafamiliar
  | _ => true

/-- Art. 18 COFJ: no se sacrificará la justicia por la sola omisión de formalidades. -/
def procedimientoRespetaPrincipiosArt18 (sacrificaJusticiaPorSolaFormalidad : Bool) : Bool :=
  !sacrificaJusticiaPorSolaFormalidad

/-- Art. 19 COFJ: congruencia procesal, con excepción en garantías jurisdiccionales por derechos vulnerados. -/
def pronunciamientoExtraPetitaValidoArt19
    (esGarantiaJurisdiccional vulneracionDerechosConstatada : Bool) : Bool :=
  esGarantiaJurisdiccional && vulneracionDerechosConstatada

/-- Art. 20 COFJ: impulso de oficio obligatorio salvo disposición legal en contrario. -/
def impulsoOficioObligatorioArt20 (leyExigePeticionParte : Bool) : Bool :=
  !leyExigePeticionParte

/-- Art. 23 COFJ: desestimación por vicios de forma solo por nulidad insanable o indefensión. -/
def desestimacionFormaValidaArt23 (nulidadInsanable provocoIndefension : Bool) : Bool :=
  nulidadInsanable || provocoIndefension

/-- Art. 27 COFJ: hechos públicos y notorios no requieren prueba pero deben declararse al resolver. -/
def requierePruebaHechoArt27 (esHechoPublicoYNotorio : Bool) : Bool :=
  !esHechoPublicoYNotorio

/-- Art. 28 COFJ: juezas y jueces nunca pueden excusarse de fallar por falta u oscuridad de norma. -/
def obligacionFallarPeseOscuridadArt28 (_faltaOscuridadNorma : Bool) : Bool :=
  true

/-- Art. 29 COFJ: integración de vacíos procesales mediante analogía y principios constitucionales/generales. -/
def integracionVacioProcesalArt29 (aplicaAnalogiaOPrincipiosProcesales respetaDebidoProceso : Bool) : Bool :=
  aplicaAnalogiaOPrincipiosProcesales && respetaDebidoProceso

/-- Art. 30 COFJ: negativa sin justa causa a colaborar con la Función Judicial configura delito de desacato. -/
def configuraDesacatoColaboracionArt30 (obligadoAColaborar colaboro tieneJustaCausa : Bool) : Bool :=
  obligadoAColaborar && !colaboro && !tieneJustaCausa

/-- Art. 31 COFJ: resoluciones de otras autoridades que afecten derechos son actos impugnables en sede judicial. -/
def actoImpugnableSedeJudicialArt31 (afectaDerechos esDecisionJurisdiccional : Bool) : Bool :=
  afectaDerechos && !esDecisionJurisdiccional

/-- Art. 32 COFJ: caducidad de 4 años desde último acto violatorio para acción de responsabilidad estatal. -/
def accionResponsabilidadEstadoEnPlazoArt32
    (aniosDesdeUltimoActo : Anios) (declaracionJudicialPreviaSiAplica : Bool) : Bool :=
  declaracionJudicialPreviaSiAplica &&
    decide (aniosDesdeUltimoActo.valor ≤ plazoCaducidadErrorJudicialAniosArt32.valor)

/-- Art. 33 COFJ: en repetición contra servidores no se admite error inexcusable ni orden superior. -/
def justificacionServidorRepeticionValidaArt33
    (casoFortuitoOFuerzaMayor alegaErrorInexcusable alegaOrdenSuperior : Bool) : Bool :=
  casoFortuitoOFuerzaMayor && !alegaErrorInexcusable && !alegaOrdenSuperior

/-- Art. 34 COFJ: prescripción de 4 años para acción civil de daños contra jueces/fiscales/defensores. -/
def accionCivilContraJuezEnPlazoArt34 (aniosDesdeConsumacionDano : Anios) : Bool :=
  decide (aniosDesdeConsumacionDano.valor ≤ plazoPrescripcionAccionCivilAniosArt34.valor)

/-- Art. 36 COFJ: concurso sobre 100 puntos (máximo 50 méritos y 50 oposición); entrevistas prohibidas. -/
def puntajeConcursoValidoArt36
    (meritos oposicion : Nat) (huboEntrevista : Bool) : Bool :=
  !huboEntrevista && meritos ≤ maxPuntosMeritosArt36 && oposicion ≤ maxPuntosOposicionArt36

/-- Art. 36.1 COFJ: acción afirmativa en fase de méritos hasta 10 puntos acumulados (5 años rural). -/
def puntajeAccionAfirmativaArt36_1
    (puntosSolicitados : Nat) (condicionAcreditada : Bool) (aniosDomicilioRural : Anios) : Nat :=
  let cumpleRural := decide (aniosDomicilioRural.valor ≥ aniosDomicilioRuralArt36_1.valor)
  if condicionAcreditada || cumpleRural then Nat.min puntosSolicitados maxPuntosAccionAfirmativaArt36_1
  else 0

/-- Art. 37 COFJ: ingreso y permanencia exigen aprobación de exámenes de confianza. -/
def cumplePerfilYExamenConfianzaArt37 (tituloDerecho aproboExamenConfianza : Bool) : Bool :=
  tituloDerecho && aproboExamenConfianza

/-- Art. 41 COFJ: verificación obligatoria de inhabilidades al ingreso, periódica o con pruebas. -/
def verificacionInhabilidadesProcedenteArt41 (alIngreso periodicaOAlatoria peticionConPruebas : Bool) : Bool :=
  alIngreso || periodicaOAlatoria || peticionConPruebas

/-- Art. 42 COFJ: pertenencia a carreras y cómputo de tiempo de carrera administrativa. -/
def perteneceACarreraJudicialArt42 (c : CarreraJudicialArt42) : Bool :=
  match c with
  | .excluidoVocalCNJFGENotarioFisico => false
  | _ => true

/-- Art. 43 COFJ: prohibición absoluta a la carrera administrativa de ejercer funciones jurisdiccionales
    o exclusivas de fiscales y defensores, aun por delegación. -/
def delegacionJurisdiccionalAAdminPermitidaArt43 (c : CarreraJudicialArt42) : Bool :=
  match c with
  | .judicialJurisdiccional => true
  | _ => false

/-- Art. 44 COFJ: trabajadores de notarías son trabajadores privados sujetos al Código del Trabajo. -/
def trabajadorNotariaRegidoCodigoTrabajoArt44 (prestasServiciosEnNotaria : Bool) : Bool :=
  prestasServiciosEnNotaria

/-- Art. 45 COFJ: categorías 1..10 en carrera judicial; ingreso en 1; tribunal penal >= 3; corte
    provincial >= 5 (exención de pruebas/curso para quienes provienen de carrera judicial). -/
def requisitosAccesoCarreraJudicialArt45
    (categoriaActual : Nat) (paraTribunalPenal paraCorteProvincial provieneCarreraJudicial aproboPruebasYCurso : Bool) : Bool :=
  let catValida := categoriaActual ≥ minCategoriaCarreraArt45 && categoriaActual ≤ maxCategoriaCarreraArt45
  if !catValida then false
  else if paraCorteProvincial then
    categoriaActual ≥ minCatCorteProvincialArt45 && (provieneCarreraJudicial || aproboPruebasYCurso)
  else if paraTribunalPenal then
    categoriaActual ≥ minCatTribunalPenalArt45
  else true

/-- Art. 46 COFJ: carrera fiscal categorías 1..10; representante territorial >= categoría 3. -/
def requisitosCarreraFiscalArt46 (categoriaFiscal : Nat) (paraRepresentanteTerritorial : Bool) : Bool :=
  categoriaFiscal ≥ minCategoriaCarreraArt45 && categoriaFiscal ≤ maxCategoriaCarreraArt45 &&
    (!paraRepresentanteTerritorial || categoriaFiscal ≥ minCatRepresentanteFiscalArt46)

/-- Art. 47 COFJ: Fiscal Subrogante debe ostentar el más alto puntaje y categoría de carrera fiscal. -/
def subrogacionFiscalGeneralValidaArt47 (esMayorPuntajeYCategoriaCarreraFiscal : Bool) : Bool :=
  esMayorPuntajeYCategoriaCarreraFiscal

/-- Art. 48 COFJ: carrera de defensoría pública categorías 1..10; representante territorial >= categoría 3. -/
def requisitosCarreraDefensoriaArt48 (categoriaDefensor : Nat) (paraRepresentanteTerritorial : Bool) : Bool :=
  categoriaDefensor ≥ minCategoriaCarreraArt45 && categoriaDefensor ≤ maxCategoriaCarreraArt45 &&
    (!paraRepresentanteTerritorial || categoriaDefensor ≥ minCatRepresentanteDefensoriaArt48)

/-- Art. 49 COFJ: Defensor Público General Subrogante ostenta más alto puntaje y categoría de carrera. -/
def subrogacionDefensorGeneralValidaArt49 (esMayorPuntajeYCategoriaDefensoria : Bool) : Bool :=
  esMayorPuntajeYCategoriaDefensoria

/-- Art. 50 COFJ: permanencia de 3 años por categoría y revisión en plazo no mayor a 90 días. -/
def habilitadoPromocionCategoriaArt50
    (aniosEnCategoria : Anios) (diasRevision : Dias) (evaluacionFavorable : Bool) : Bool :=
  evaluacionFavorable &&
    decide (aniosEnCategoria.valor ≥ permanenciaCategoriaAniosArt50.valor) &&
    decide (diasRevision.valor ≤ plazoRevisionPromocionDiasArt50.valor)

/-- Art. 51 COFJ: inicio del proceso de selección requiere resolución motivada del Pleno del CJ. -/
def inicioProcesoSeleccionValidoArt51 (resolucionMotivadaPlenoCJ : Bool) : Bool :=
  resolucionMotivadaPlenoCJ

/-- Art. 52 COFJ: ingreso mediante concurso a categoría 1 salvo excepción constitucional o legal. -/
def ingresoConcursoValidoArt52
    (concursoPublicoOposicionMeritos categoriaIngreso : Nat) (excepcionConstitucionalOLegal : Bool) : Bool :=
  concursoPublicoOposicionMeritos ≥ 1 &&
    (categoriaIngreso == minCategoriaCarreraArt45 || excepcionConstitucionalOLegal)

/-- Art. 53 COFJ: anomalía importante con nulidad insanable obliga a rehacer total o parcialmente. -/
def rehacerConcursoPorNulidadArt53 (existeAnomaliaNulidadInsanable : Bool) : Bool :=
  existeAnomaliaNulidadInsanable

/-- Art. 54 COFJ: si ninguno aprueba, se declara desierto; participantes anteriores excluidos del nuevo. -/
def habilitadoNuevoConcursoTrasDesiertoArt54 (participoEnConcursoDeclaradoDesierto : Bool) : Bool :=
  !participoEnConcursoDeclaradoDesierto

/-- Art. 55 COFJ: requisitos generales de ciudadanía ecuatoriana, derechos políticos y probidad. -/
def cumpleRequisitosGeneralesIngresoArt55 (ecuatoriano goceDerechosPoliticos acreditaProbidad : Bool) : Bool :=
  ecuatoriano && goceDerechosPoliticos && acreditaProbidad

/-- Art. 57 COFJ: requisitos específicos para carreras jurisdiccional, fiscal y defensoría. -/
def cumpleRequisitosEspecificosAbogadoArt57
    (tituloAbogadoTercerNivel certificadosYMotivaciones declaracionNoCondenaCorrupcionPrevaricato : Bool) : Bool :=
  tituloAbogadoTercerNivel && certificadosYMotivaciones && declaracionNoCondenaCorrupcionPrevaricato

/-- Art. 58 COFJ: publicación obligatoria en Registro Oficial, prensa nacional y página web. -/
def convocatoriaPublicadaValidaArt58 (enRegistroOficial prensaNacional paginaWeb : Bool) : Bool :=
  enRegistroOficial && prensaNacional && paginaWeb

/-- Art. 59 COFJ: contenido mínimo de la convocatoria y disponibilidad de instructivo en web. -/
def contenidoConvocatoriaCompletoArt59
    (requisitosFormales lugaresYFechaMaxima instructivoDisponibleWeb : Bool) : Bool :=
  requisitosFormales && lugaresYFechaMaxima && instructivoDisponibleWeb

/-- Art. 60 COFJ: calificación de requisitos/inhabilidades e informe motivado de preseleccionados. -/
def calificacionPreseleccionValidaArt60 (informeMotivadoCARH notificadoDomicilio : Bool) : Bool :=
  informeMotivadoCARH && notificadoDomicilio

/-- Art. 61 COFJ: rendición de pruebas teóricas, prácticas y psicológicas escritas y orales. -/
def pruebasSeleccionCompletasArt61 (teorica practica psicologica : Bool) : Bool :=
  teorica && practica && psicologica

/-- Art. 62 COFJ: acceso a bancos de preguntas desde el día de notificación de habilitación. -/
def accesoBancoPreguntasValidoArt62 (accesoDesdeDiaNotificacion : Bool) : Bool :=
  accesoDesdeDiaNotificacion

/-- Art. 65 COFJ: orden de puntajes de elegibles vinculante y publicación con plazos de impugnación. -/
def ordenElegiblesVinculanteArt65 (respetaOrdenPuntaje publicadoEnDiario : Bool) : Bool :=
  respetaOrdenPuntaje && publicadoEnDiario

/-- Art. 66 COFJ: término para impugnación ciudadana no menor a 3 ni mayor a 8 días, escrita y con prueba. -/
def impugnacionCandidatoValidaArt66
    (terminoFijadoDias : Dias) (porEscritoConFirma acompanaPruebas comparecenciaConjunta : Bool) : Bool :=
  decide (terminoFijadoDias.valor ≥ minTerminoImpugnacionDiasArt66.valor &&
          terminoFijadoDias.valor ≤ maxTerminoImpugnacionDiasArt66.valor) &&
    porEscritoConFirma && acompanaPruebas && !comparecenciaConjunta

/-- Art. 67 COFJ: habilitación a formación inicial según cupos disponibles y orden de puntaje. -/
def habilitacionFormacionInicialArt67 (posicionOrdenPuntaje cuposDisponibles : Nat) : Bool :=
  posicionOrdenPuntaje ≥ 1 && posicionOrdenPuntaje ≤ cuposDisponibles

/-- Art. 68 COFJ: obligación de reembolso de beca por reprobación negligente, abandono injustificado o desistimiento. -/
def debeReembolsarBecaArt68 (reproboPorNegligencia abandonoSinJustaCausa desistioCurso : Bool) : Bool :=
  reproboPorNegligencia || abandonoSinJustaCausa || desistioCurso

/-- Art. 69 COFJ: 3 etapas de formación inicial; cambio de perfil tras etapa 2 suspende beca. -/
def becaFormacionVigenteArt69 (etapaActual : Nat) (aceptoPerfilAsignado cambioPerfilTrasEtapa2 : Bool) : Bool :=
  etapaActual ≥ 1 && etapaActual ≤ etapasFormacionInicialArt69 &&
    aceptoPerfilAsignado && !cambioPerfilTrasEtapa2

/-- Art. 70 COFJ: nota mínima para aprobar las etapas del curso de formación inicial: 80 %. -/
def apruebaEtapaFormacionInicialArt70 (calificacionBps : PuntosBase) : Bool :=
  decide (calificacionBps.valor ≥ notaMinimaAprobacionBpsArt70.valor)

/-- Art. 71 COFJ: el diploma de culminación de la Escuela no tiene valor académico. -/
def diplomaTieneValorAcademicoArt71 (_diplomaOtorgado : Bool) : Bool :=
  false

/-- Art. 72 COFJ: permanencia en el banco de elegibles es de 6 años. -/
def vigenciaBancoElegiblesArt72 (aniosEnBanco : Anios) : Bool :=
  decide (aniosEnBanco.valor ≤ permanenciaBancoElegiblesAniosArt72.valor)

/-- Art. 73 COFJ: resultados vinculantes obligan a nombrar al concursante con mejor puntaje en orden. -/
def nombramientoRespetaOrdenPuntajeArt73 (esMejorPuntajeDisponible : Bool) : Bool :=
  esMejorPuntajeDisponible

/-- Art. 74 COFJ: aceptación o rechazo expreso en el término de 3 días (silencio equivale a rechazo). -/
def aceptacionCargoEnTerminoArt74 (diasTranscurridos : Dias) (aceptacionExpresa : Bool) : Bool :=
  aceptacionExpresa && decide (diasTranscurridos.valor ≤ terminoAceptacionCargoDiasArt74.valor)

/-- Art. 75 COFJ: posesión en término máximo de 15 días, prorrogable una vez hasta 15 días por motivos justificados. -/
def posesionCargoValidaArt75
    (diasHastaPosesion prorrogaConcedidaDias : Dias) (motivoJustificadoParaProrroga : Bool) : Bool :=
  let prorrogaValida :=
    prorrogaConcedidaDias.valor == 0 ||
      (motivoJustificadoParaProrroga &&
       decide (prorrogaConcedidaDias.valor ≤ prorrogaMaxPosesionDiasArt75.valor))
  prorrogaValida &&
    decide (diasHastaPosesion.valor ≤ terminoPosesionDiasArt75.valor + prorrogaConcedidaDias.valor)

/-- Art. 77 COFJ: diez causales de inhabilidad (incluye paraísos fiscales y delitos definitivos). -/
def habilitadoParaNombramientoArt77 (inh : InhabilidadArt77) (esDocenciaFueraHorario : Bool) : Bool :=
  match inh with
  | .ninguna => true
  | .otroCargoPublicoNoDocente => esDocenciaFueraHorario
  | _ => false

/-- Art. 78 COFJ: incompatibilidad por cónyuge, unión de hecho o parentesco hasta 4to grado de
    consanguinidad o 2do de afinidad. -/
def incompatibilidadFamiliarArt78
    (conyugeOUnionHecho : Bool) (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  conyugeOUnionHecho ||
    (gradoConsanguinidad ≥ 1 && gradoConsanguinidad ≤ maxConsanguinidadArt78) ||
    (gradoAfinidad ≥ 1 && gradoAfinidad ≤ maxAfinidadArt78)

/-- Art. 79 COFJ: traslado a otra unidad sin incompatibilidad cuando ésta sobreviene en desempeño idóneo. -/
def procedeTrasladoPorIncompatibilidadArt79 (desempenoIdoneo destinoSinIncompatibilidad : Bool) : Bool :=
  desempenoIdoneo && destinoSinIncompatibilidad

/-- Art. 82 COFJ: Consejo Directivo EFJ (5 integrantes): convocatoria por Presidente o >= 3 miembros;
    quórum de instalación mitad más uno; Director EFJ excluido de integrar el Consejo. -/
def sesionConsejoEFJValidaArt82
    (convocoPresidente : Bool) (miembrosConvocantes asistentesSinDirectorEFJ : Nat)
    (incluyeDirectorEFJ : Bool) : Bool :=
  let convocatoriaOk := convocoPresidente || miembrosConvocantes ≥ minConvocantesConsejoEFJArt82
  let quorumMin := totalMiembrosConsejoEFJArt82 / 2 + 1
  !incluyeDirectorEFJ && convocatoriaOk &&
    asistentesSinDirectorEFJ ≥ quorumMin && asistentesSinDirectorEFJ ≤ totalMiembrosConsejoEFJArt82

/-- Art. 85.1 COFJ: consideración de cursos aprobados en EFJ, FGE y DP para ingreso, evaluación y promoción. -/
def cursoAprobadoConsiderableArt85_1 (aprobadoEnEFJ_FGE_DP : Bool) : Bool :=
  aprobadoEnEFJ_FGE_DP

/-- Art. 85.2 COFJ: formación inicial privativa de la Escuela de la Función Judicial. -/
def entidadCompetenteFormacionArt85_2 (esFormacionInicial ejecutadoPorEFJ : Bool) : Bool :=
  if esFormacionInicial then ejecutadoPorEFJ else true

/-- Art. 86 COFJ: formación continua obligatoria con puntaje y temáticas de grupos prioritarios/riesgos. -/
def programaFormacionContinuaValidoArt86
    (incluyeGruposPrioritariosYPluralismo otorgaPuntajeEvaluacion : Bool) : Bool :=
  incluyeGruposPrioritariosYPluralismo && otorgaPuntajeEvaluacion

/-- Art. 87 COFJ: evaluación cada 3 años (excepto CNJ); reevaluación en 3 meses; prohibido puntuar el fallo. -/
def evaluacionPeriodicaValidaArt87
    (esCNJ evaluoOPuntuoFallo : Bool) (aniosDesdeAnterior : Anios)
    (reprobadoPrimera mesesHastaReevaluacion : Meses) (superoReevaluacion : Bool) : Bool × Bool :=
  let plazoPeriodicoOk := !esCNJ && decide (aniosDesdeAnterior.valor ≥ periodicidadEvaluacionAniosArt87.valor)
  let evaluacionValida := plazoPeriodicoOk && !evaluoOPuntuoFallo
  let remocionProcede :=
    reprobadoPrimera.valor > 0 &&
      decide (mesesHastaReevaluacion.valor ≤ plazoReevaluacionMesesArt87.valor) &&
      !superoReevaluacion
  (evaluacionValida, remocionProcede)

/-- Art. 88 COFJ: evaluación extraordinaria por muestreo o ante irregularidades/denuncias reiteradas. -/
def procedeEvaluacionExtraordinariaArt88 (muestreo irregularidadesODenunciasReiteradas : Bool) : Bool :=
  muestreo || irregularidadesODenunciasReiteradas

/-- Art. 89 COFJ: normas técnicas e indicadores cuantitativos/cualitativos con especialidad por materia. -/
def disenoIndicadoresEvaluacionValidoArt89
    (parametrosTecnicosCuantCual valoraJusticiaEspecializada : Bool) : Bool :=
  parametrosTecnicosCuantCual && valoraJusticiaEspecializada

/-- Art. 89.1 COFJ: evaluación a CNJ cada 3 años, Comité con >= 2 exjueces CNJ y veeduría; sin puntuar fallo. -/
def evaluacionCNJValidaArt89_1
    (aniosDesdeAnterior : Anios) (exJuecesCNJEnComite : Nat)
    (veeduriaCiudadana evaluoFallo : Bool) : Bool :=
  decide (aniosDesdeAnterior.valor ≥ periodicidadEvaluacionCNJAniosArt89_1.valor) &&
    exJuecesCNJEnComite ≥ minExJuecesComiteCNJArt89_1 &&
    veeduriaCiudadana && !evaluoFallo

/-- Art. 90 COFJ: estabilidad laboral; solo procede remoción, suspensión o destitución con arreglo a ley. -/
def cesacionServidorValidaArt90 (conArregloALey : Bool) : Bool :=
  conArregloALey

/-- Art. 90.1 COFJ: restricción de acceso público a datos de localización/biométricos por delincuencia
    organizada sin impedir que partes procesales conozcan identidad, cargo y competencia del juez. -/
def medidaProteccionDatosJuezValidaArt90_1
    (riesgoDelincuenciaOrganizada decisionMotivada ocultaIdentidadAPartes : Bool) : Bool :=
  riesgoDelincuenciaOrganizada && decisionMotivada && !ocultaIdentidadAPartes

/-- Art. 92 COFJ: remuneración inicia día 1 del mes si posesión fue el día 1; caso contrario honorarios
    proporcionales hasta fin de mes. -/
def modalidadPagoMesPosesionArt92 (diaPosesion : Nat) : Bool :=
  diaPosesion == 1

/-- Art. 93 COFJ: horas suplementarias o extraordinarias requieren disposición escrita y recargos de ley. -/
def pagoHorasSuplementariasValidoArt93 (disposicionEscritaAutoridad conRecargosLey : Bool) : Bool :=
  disposicionEscritaAutoridad && conRecargosLey

/-- Art. 94 COFJ: subrogación a superior jerárquico da derecho a diferencia remunerativa hasta por 90 días. -/
def subrogacionConDiferenciaValidaArt94 (diasSubrogacion : Dias) : Bool :=
  diasSubrogacion.valor > 0 && decide (diasSubrogacion.valor ≤ plazoMaxSubrogacionDiasArt94.valor)

/-- Art. 96 COFJ: recesos en 2 períodos de 15 días; exentos (penal/familia) gozan 30 días tras 11 meses
    continuos, acumulables hasta 60 días; compensación en dinero únicamente por cesación. -/
def regimenVacacionesJudicialesArt96
    (esUnidadExentaReceso : Bool) (diasReceso : Dias) (mesesContinuos : Meses)
    (diasAcumulados : Dias) (compensacionDinero ceseEnFunciones : Bool) : Bool :=
  let dineroOk := !compensacionDinero || ceseEnFunciones
  if !esUnidadExentaReceso then
    dineroOk && decide (diasReceso.valor ≤ diasPeriodoRecesoArt96.valor)
  else
    dineroOk &&
      decide (mesesContinuos.valor ≥ mesesServicioMinVacacionesArt96.valor) &&
      decide (diasAcumulados.valor ≤ maxAcumulacionVacacionesDiasArt96.valor) &&
      decide (diasReceso.valor ≤ vacacionesAnualesExentosDiasArt96.valor)

/-- Art. 97 COFJ: licencias con remuneración (enfermedad 60d, calamidad 8d/2do grado, maternidad 84+10d,
    paternidad 10/15/18/25d, adopción 15d, hospitalización 25d, cuidado 2h x 12m, grados 8d, exterior 2a). -/
def licenciaMaternidadPaternidadDiasArt97
    (esMaternidad partoMultipleOCesarea prematuroOCuidadoEspecial enfermedadGraveSevera : Bool) : Dias :=
  if esMaternidad then
    ⟨baseMaternidadDiasArt97.valor + (if partoMultipleOCesarea then extraMaternidadMultipleDiasArt97.valor else 0)⟩
  else if enfermedadGraveSevera then
    paternidadEnfermedadGraveDiasArt97
  else
    ⟨basePaternidadDiasArt97.valor +
      (if partoMultipleOCesarea then extraPaternidadCesareaMultipleDiasArt97.valor else 0) +
      (if prematuroOCuidadoEspecial then extraPaternidadPrematuroDiasArt97.valor else 0)⟩

def licenciaConRemuneracionPermitidaArt97
    (tipo : TipoLicenciaRemuneradaArt97) (diasSolicitados : Dias) (gradoConsanguinidadCalamidad : Nat)
    (esConyugeCalamidad : Bool) (aniosEstudiosExterior : Anios) : Bool :=
  match tipo with
  | .enfermedad => decide (diasSolicitados.valor ≤ maxLicenciaEnfermedadDiasArt97.valor)
  | .calamidadDomestica =>
      decide (diasSolicitados.valor ≤ maxCalamidadDiasArt97.valor) &&
      (esConyugeCalamidad || (gradoConsanguinidadCalamidad ≥ 1 && gradoConsanguinidadCalamidad ≤ maxConsanguinidadCalamidadArt97))
  | .adopcion => decide (diasSolicitados.valor ≤ licenciaAdopcionDiasArt97.valor)
  | .hijoHospitalizadoODegenerativa => decide (diasSolicitados.valor ≤ licenciaHijoHospitalizadoDiasArt97.valor)
  | .gradosAcademicos => decide (diasSolicitados.valor ≤ maxLicenciaGradosDiasArt97.valor)
  | .estudiosExterior => decide (aniosEstudiosExterior.valor ≤ maxEstudiosExteriorAniosArt97.valor)
  | _ => true

def cuidadoRecienNacidoYRetornoEstudiosArt97
    (horasDiariasCuidado : Horas) (mesesCuidado : Meses) (aniosEstudios : Anios) : Bool × Anios :=
  let cuidadoOk :=
    decide (horasDiariasCuidado.valor ≤ horasCuidadoRecienNacidoArt97.valor) &&
    decide (mesesCuidado.valor ≤ mesesCuidadoRecienNacidoArt97.valor)
  let permanenciaExigida : Anios := ⟨aniosEstudios.valor * 2⟩
  (cuidadoOk, permanenciaExigida)

/-- Art. 98 COFJ: licencias sin remuneración (enfermedad 180d, estudios 2a, particulares 8d;
    juezas y jueces no pueden pedir licencia para candidatura y deben renunciar 6 meses antes). -/
def licenciaSinRemuneracionPermitidaArt98
    (tipo : TipoLicenciaSinRemuneracionArt98) (esJuez afectaNecesidadServicio : Bool)
    (diasSolicitados : Dias) (aniosEstudios : Anios) (mesesRenunciaJuez : Meses) : Bool :=
  match tipo with
  | .enfermedadExcedida => decide (diasSolicitados.valor ≤ maxLicenciaEnfermedadSinRemDiasArt98.valor)
  | .estudiosExterior => !afectaNecesidadServicio && decide (aniosEstudios.valor ≤ maxEstudiosSinRemAniosArt98.valor)
  | .asuntosParticulares => !afectaNecesidadServicio && decide (diasSolicitados.valor ≤ maxAsuntosParticularesDiasArt98.valor)
  | .candidaturaEleccionPopular =>
      if esJuez then decide (mesesRenunciaJuez.valor ≥ renunciaJuezCandidaturaMesesArt98.valor) else true

/-- Art. 99 COFJ: comisión de servicios obligatoria fuera de sede, salvo diligencias específicas de ley. -/
def requiereDeclaratoriaComisionArt99 (fueraSedeTrabajo esDiligenciaEspecificaLey : Bool) : Bool :=
  fueraSedeTrabajo && !esDiligenciaEspecificaLey

/-- Art. 100 COFJ: semana laboral de 40 horas en jornadas de 8 horas diarias (salvo turnos), residencia y
    exámenes de confianza. -/
def cumpleJornadaYDeberesArt100
    (horasSemana horasDia : Horas) (regimenTurnos aproboExamenConfianza : Bool) : Bool :=
  aproboExamenConfianza &&
    (regimenTurnos ||
      (horasSemana.valor == jornadaSemanalHorasArt100.valor &&
       horasDia.valor == jornadaDiariaHorasArt100.valor))

/-- Art. 101 COFJ: traslado a otra localidad requiere aceptación previa y compensación de gastos. -/
def trasladoServidorValidoArt101
    (mismaCategoriaYRemuneracion otraLocalidad aceptoServidor compensadoGastos : Bool) : Bool :=
  mismaCategoriaYRemuneracion && (!otraLocalidad || (aceptoServidor && compensadoGastos))

/-- Art. 102 COFJ: régimen disciplinario aplicable a todas las carreras; LOSEP supletoria en administrativas. -/
def aplicaRegimenDisciplinarioCOFJArt102 (_c : CarreraJudicialArt42) : Bool :=
  true

-- ============================================================================
-- 3. Clasificación exhaustiva de las 103 unidades del Bloque01
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .no_operativa, resumen := "Ámbito general de la estructura, atribuciones y jurisdicción reguladas en el COFJ.", funcionesAsociadas := [] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Obligación de formular cuatro políticas institucionales en la Función Judicial.", funcionesAsociadas := ["politicasFuncionJudicialCompletasArt3"] }
  , { unidadId := "art-4", categoria := .regla_mixta, resumen := "Supremacía constitucional, suspensión por consulta de norma y plazo de 45 días ante la Corte Constitucional.", funcionesAsociadas := ["plazoConsultaCC_DiasArt4", "consultaConstitucionalidadNormaArt4"] }
  , { unidadId := "art-5", categoria := .regla_determinista, resumen := "Aplicación directa e inmediata de la Constitución e instrumentos internacionales de derechos humanos.", funcionesAsociadas := ["aplicacionDirectaDerechosArt5"] }
  , { unidadId := "art-6", categoria := .regla_derrotable, resumen := "Interpretación integral de la norma constitucional y principio pro homine en caso de duda.", funcionesAsociadas := ["interpretacionConstitucionalFavorableArt6"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Independencia interna y externa en el ejercicio de la potestad jurisdiccional.", funcionesAsociadas := ["actuacionIndependienteArt8"] }
  , { unidadId := "art-9", categoria := .regla_derrotable, resumen := "Imparcialidad e igualdad; prohibición de audiencias privadas salvo notificación a la contraparte.", funcionesAsociadas := ["audienciaConPartesValidaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Unidad jurisdiccional y exclusión de casación y revisión como instancias o grados.", funcionesAsociadas := ["EtapaProcesoArt10", "esInstanciaOGradoArt10"] }
  , { unidadId := "art-11", categoria := .regla_derrotable, resumen := "Principio de especialidad jurisdiccional con excepción por escasa población o carga procesal.", funcionesAsociadas := ["ejercicioMulticompetentePermitidoArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Gratuidad de la justicia y condena obligatoria en costas por litigio abusivo, malicioso o temerario.", funcionesAsociadas := ["condenaCostasAbusoArt12"] }
  , { unidadId := "art-13", categoria := .regla_derrotable, resumen := "Publicidad procesal, prohibición de grabación por medios de comunicación e informaciones contra la honra.", funcionesAsociadas := ["actuacionYGrabacionPermitidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Autonomía económica de la Función Judicial y calificación de obstrucción por falta de recursos.", funcionesAsociadas := ["obstruccionPresupuestariaJusticiaArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Responsabilidad estatal por error judicial, detención arbitraria o retardo y derecho de repetición.", funcionesAsociadas := ["responsabilidadEstatalYJudicialArt15"] }
  , { unidadId := "art-16", categoria := .regla_derrotable, resumen := "Incompatibilidades judiciales, excepción docente fuera de horario y renuncia 6 meses antes de elecciones.", funcionesAsociadas := ["plazoRenunciaPreviaEleccionMesesArt16", "compatibilidadCargoJudicialArt16", "candidaturaJuezPermitidaArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Medios alternativos como servicio público y prohibición de mediación y arbitraje en violencia intrafamiliar.", funcionesAsociadas := ["MecanismoSolucionArt17", "procedeMediosAlternativosArt17"] }
  , { unidadId := "art-18", categoria := .regla_mixta, resumen := "Sistema procesal como medio de justicia y prohibición de sacrificarla por sola omisión de formalidades.", funcionesAsociadas := ["procedimientoRespetaPrincipiosArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Principio dispositivo y congruencia con excepción en garantías jurisdiccionales.", funcionesAsociadas := ["pronunciamientoExtraPetitaValidoArt19"] }
  , { unidadId := "art-20", categoria := .regla_derrotable, resumen := "Principio de celeridad e impulso procesal de oficio.", funcionesAsociadas := ["impulsoOficioObligatorioArt20"] }
  , { unidadId := "art-21", categoria := .estandar_abierto { unidadId := "art-21", conceptoIndeterminado := "Conducta diligente, recta, honrada e imparcial y ética laica", motivoAbstencion := "Estándar deontológico cualitativo sin regla determinista ni umbral numérico en el texto vigente.", autoridadInterprete := "Consejo de la Judicatura y Corte Nacional de Justicia" }, resumen := "Principio de probidad y ética laica en el desempeño judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .no_operativa, resumen := "Mandato programático de superación de barreras estructurales de acceso a la justicia.", funcionesAsociadas := [] }
  , { unidadId := "art-23", categoria := .regla_derrotable, resumen := "Tutela judicial efectiva y desestimación formal restringida a nulidad insanable o indefensión.", funcionesAsociadas := ["desestimacionFormaValidaArt23"] }
  , { unidadId := "art-24", categoria := .estandar_abierto { unidadId := "art-24", conceptoIndeterminado := "Interpretación conforme a la diversidad cultural propia del participante", motivoAbstencion := "Valoración intercultural cualitativa que depende de costumbres y prácticas concretas de cada caso.", autoridadInterprete := "Juezas y jueces de la Función Judicial y Corte Constitucional" }, resumen := "Principio de interculturalidad en la actividad judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-25", categoria := .no_operativa, resumen := "Principio declarativo de seguridad jurídica y fiel aplicación normativa.", funcionesAsociadas := [] }
  , { unidadId := "art-27", categoria := .regla_derrotable, resumen := "Verdad procesal sobre elementos aportados y exención probatoria de hechos públicos y notorios declarados.", funcionesAsociadas := ["requierePruebaHechoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Obligatoriedad de administrar justicia pese a falta u oscuridad de norma.", funcionesAsociadas := ["obligacionFallarPeseOscuridadArt28"] }
  , { unidadId := "art-29", categoria := .regla_mixta, resumen := "Interpretación teleológica de la ley procesal e integración de vacíos por analogía y principios.", funcionesAsociadas := ["integracionVacioProcesalArt29"] }
  , { unidadId := "art-30", categoria := .regla_derrotable, resumen := "Deber de colaboración con la Función Judicial y configuración de desacato sin justa causa.", funcionesAsociadas := ["configuraDesacatoColaboracionArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Carácter administrativo e impugnabilidad jurisdiccional de resoluciones no judiciales que afecten derechos.", funcionesAsociadas := ["actoImpugnableSedeJudicialArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Responsabilidad estatal por error judicial o mal funcionamiento y caducidad de la acción en 4 años.", funcionesAsociadas := ["plazoCaducidadErrorJudicialAniosArt32", "accionResponsabilidadEstadoEnPlazoArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable, resumen := "Repetición estatal contra servidores responsables con exclusión de error inexcusable y orden superior.", funcionesAsociadas := ["justificacionServidorRepeticionValidaArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Acción civil directa contra jueces, fiscales y defensores con prescripción de 4 años.", funcionesAsociadas := ["plazoPrescripcionAccionCivilAniosArt34", "accionCivilContraJuezEnPlazoArt34"] }
  , { unidadId := "art-35", categoria := .definicion, resumen := "Definición estructural de las carreras de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Concurso de oposición y méritos sobre 100 puntos (50 méritos + 50 oposición) sin entrevistas.", funcionesAsociadas := ["maxPuntosMeritosArt36", "maxPuntosOposicionArt36", "puntajeConcursoValidoArt36"] }
  , { unidadId := "art-36-1", categoria := .regla_determinista, resumen := "Medidas de acción afirmativa hasta 10 puntos acumulados, incluyendo 5 años de domicilio rural.", funcionesAsociadas := ["maxPuntosAccionAfirmativaArt36_1", "aniosDomicilioRuralArt36_1", "puntajeAccionAfirmativaArt36_1"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Perfil de profesional del Derecho y obligatoriedad de aprobar exámenes de confianza.", funcionesAsociadas := ["cumplePerfilYExamenConfianzaArt37"] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Enumera quiénes integran y se denominan servidores de la Función Judicial.", funcionesAsociadas := ["IntegranteFuncionJudicialArt38"] }
  , { unidadId := "art-39", categoria := .no_operativa, resumen := "Remisión al régimen constitucional de designación y fiscalización de vocales y autoridades autónomas.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .definicion, resumen := "Clasificación de servidores de la Función Judicial en titulares y temporales.", funcionesAsociadas := ["CalidadServidorJudicialArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Verificación de inhabilidades al inicio del proceso, periódica, aleatoria o a petición con pruebas.", funcionesAsociadas := ["verificacionInhabilidadesProcedenteArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Seis carreras de la Función Judicial, cómputo de años administrativos y exclusiones orgánicas.", funcionesAsociadas := ["CarreraJudicialArt42", "perteneceACarreraJudicialArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Régimen de carreras y prohibición a la carrera administrativa de ejercer funciones jurisdiccionales.", funcionesAsociadas := ["delegacionJurisdiccionalAAdminPermitidaArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Sujeción de trabajadores de notarías al Código del Trabajo como trabajadores privados.", funcionesAsociadas := ["trabajadorNotariaRegidoCodigoTrabajoArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Diez categorías de carrera judicial, ingreso en 1, tribunal penal desde 3 y corte provincial desde 5.", funcionesAsociadas := ["minCategoriaCarreraArt45", "maxCategoriaCarreraArt45", "minCatTribunalPenalArt45", "minCatCorteProvincialArt45", "requisitosAccesoCarreraJudicialArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Diez categorías de carrera fiscal e ingreso en 1; representante territorial desde categoría 3.", funcionesAsociadas := ["minCatRepresentanteFiscalArt46", "requisitosCarreraFiscalArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Designación de Fiscal Subrogante recaída en el mayor puntaje y categoría de la carrera fiscal.", funcionesAsociadas := ["subrogacionFiscalGeneralValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Diez categorías de carrera de defensoría pública e ingreso en 1; representante territorial desde categoría 3.", funcionesAsociadas := ["minCatRepresentanteDefensoriaArt48", "requisitosCarreraDefensoriaArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Designación de Defensor Público General Subrogante por mayor puntaje y categoría.", funcionesAsociadas := ["subrogacionDefensorGeneralValidaArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Permanencia de 3 años por categoría y revisión en máximo 90 días bajo quince parámetros.", funcionesAsociadas := ["permanenciaCategoriaAniosArt50", "plazoRevisionPromocionDiasArt50", "habilitadoPromocionCategoriaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Inicio del proceso de selección mediante resolución motivada del Pleno del Consejo de la Judicatura.", funcionesAsociadas := ["inicioProcesoSeleccionValidoArt51"] }
  , { unidadId := "art-52", categoria := .regla_derrotable, resumen := "Concurso público de oposición y méritos e ingreso en categoría 1 salvo excepción legal.", funcionesAsociadas := ["ingresoConcursoValidoArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Reposición total o parcial del concurso ante anomalía que cause nulidad insanable.", funcionesAsociadas := ["rehacerConcursoPorNulidadArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Declaratoria de concurso desierto y prohibición de participar nuevamente a postulantes previos.", funcionesAsociadas := ["habilitadoNuevoConcursoTrasDesiertoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Requisitos generales de ciudadanía ecuatoriana, derechos políticos y probidad para ingresar.", funcionesAsociadas := ["cumpleRequisitosGeneralesIngresoArt55"] }
  , { unidadId := "art-56", categoria := .no_operativa, resumen := "Regla orgánica de coordinación FGE y Defensoría Pública con CJ para perfiles de ingreso.", funcionesAsociadas := [] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Requisitos específicos de abogado de tercer nivel, certificados, motivaciones y declaración no condena.", funcionesAsociadas := ["cumpleRequisitosEspecificosAbogadoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Publicación de convocatoria en Registro Oficial, medios escritos nacionales y página web.", funcionesAsociadas := ["convocatoriaPublicadaValidaArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Contenido mínimo de convocatoria e instructivo en línea.", funcionesAsociadas := ["contenidoConvocatoriaCompletoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Calificación de requisitos e informe motivado de preseleccionados con notificación.", funcionesAsociadas := ["calificacionPreseleccionValidaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Rendición obligatoria de pruebas teóricas, prácticas y psicológicas escritas y orales.", funcionesAsociadas := ["pruebasSeleccionCompletasArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Acceso a bancos de preguntas desde la notificación de habilitación.", funcionesAsociadas := ["accesoBancoPreguntasValidoArt62"] }
  , { unidadId := "art-63", categoria := .definicion, resumen := "Definición de finalidad de pruebas prácticas mediante simulacros de audiencias o diligencias.", funcionesAsociadas := [] }
  , { unidadId := "art-64", categoria := .definicion, resumen := "Definición de finalidad de pruebas psicológicas de aptitud.", funcionesAsociadas := [] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Carácter vinculante del orden de puntajes de elegibles y publicación de listado.", funcionesAsociadas := ["ordenElegiblesVinculanteArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Impugnación ciudadana en término de 3 a 8 días, escrita, probada y sin comparecencia conjunta.", funcionesAsociadas := ["minTerminoImpugnacionDiasArt66", "maxTerminoImpugnacionDiasArt66", "impugnacionCandidatoValidaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Habilitación a formación inicial acorde con cupos disponibles y orden de puntaje.", funcionesAsociadas := ["habilitacionFormacionInicialArt67"] }
  , { unidadId := "art-68", categoria := .regla_derrotable, resumen := "Beca de formación inicial y reembolso por reprobación negligente, abandono injustificado o desistimiento.", funcionesAsociadas := ["debeReembolsarBecaArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Tres etapas del curso de formación inicial y suspensión de beca por cambio de perfil.", funcionesAsociadas := ["etapasFormacionInicialArt69", "becaFormacionVigenteArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Nota mínima aprobatoria de 80 % en las tres etapas del curso de formación inicial.", funcionesAsociadas := ["notaMinimaAprobacionBpsArt70", "apruebaEtapaFormacionInicialArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Diploma de culminación de la Escuela sin valor académico.", funcionesAsociadas := ["diplomaTieneValorAcademicoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Banco de elegibles con permanencia de 6 años y prelación estricta por calificación.", funcionesAsociadas := ["permanenciaBancoElegiblesAniosArt72", "vigenciaBancoElegiblesArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Nombramiento obligatorio del concursante con mejor puntaje dentro de la escala.", funcionesAsociadas := ["nombramientoRespetaOrdenPuntajeArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Término de 3 días para aceptar o rechazar el cargo con rechazo tácito por silencio.", funcionesAsociadas := ["terminoAceptacionCargoDiasArt74", "aceptacionCargoEnTerminoArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Posesión en término de 15 días prorrogable por una vez hasta 15 días bajo caducidad.", funcionesAsociadas := ["terminoPosesionDiasArt75", "prorrogaMaxPosesionDiasArt75", "posesionCargoValidaArt75"] }
  , { unidadId := "art-77", categoria := .regla_derrotable, resumen := "Diez causales de inhabilidad para nombramiento y desempeño, incluyendo paraísos fiscales.", funcionesAsociadas := ["InhabilidadArt77", "habilitadoParaNombramientoArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Incompatibilidad familiar hasta cuarto grado de consanguinidad o segundo de afinidad.", funcionesAsociadas := ["maxConsanguinidadArt78", "maxAfinidadArt78", "incompatibilidadFamiliarArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Traslado a otra unidad si sobreviene incompatibilidad familiar durante desempeño idóneo.", funcionesAsociadas := ["procedeTrasladoPorIncompatibilidadArt79"] }
  , { unidadId := "art-80", categoria := .no_operativa, resumen := "Finalidad institucional y coordinación de la Escuela de la Función Judicial.", funcionesAsociadas := [] }
  , { unidadId := "art-81", categoria := .no_operativa, resumen := "Potestad del Pleno del Consejo de la Judicatura para definir la sede de la Escuela.", funcionesAsociadas := [] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Integración de cinco miembros del Consejo Directivo EFJ, convocatoria por 3 y quórum mitad más uno.", funcionesAsociadas := ["totalMiembrosConsejoEFJArt82", "minConvocantesConsejoEFJArt82", "sesionConsejoEFJValidaArt82"] }
  , { unidadId := "art-83", categoria := .no_operativa, resumen := "Catálogo orgánico de atribuciones y deberes del Consejo Directivo de la Escuela.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .no_operativa, resumen := "Catálogo orgánico de funciones de la Directora o Director de la Escuela.", funcionesAsociadas := [] }
  , { unidadId := "art-85", categoria := .no_operativa, resumen := "Organismos propios de capacitación de la Fiscalía General del Estado y Defensoría Pública.", funcionesAsociadas := [] }
  , { unidadId := "art-85-1", categoria := .regla_determinista, resumen := "Consideración de cursos aprobados en EFJ, FGE y DP en ingreso, evaluación y promoción.", funcionesAsociadas := ["cursoAprobadoConsiderableArt85_1"] }
  , { unidadId := "art-85-2", categoria := .regla_determinista, resumen := "Exclusividad de la EFJ en formación inicial y coordinación en formación continua.", funcionesAsociadas := ["entidadCompetenteFormacionArt85_2"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Formación continua obligatoria con puntaje y enfoque en grupos prioritarios y pluralismo.", funcionesAsociadas := ["programaFormacionContinuaValidoArt86"] }
  , { unidadId := "art-87", categoria := .regla_derrotable, resumen := "Evaluación periódica cada 3 años, reevaluación a 3 meses bajo remoción y prohibición de puntuar el fallo.", funcionesAsociadas := ["periodicidadEvaluacionAniosArt87", "plazoReevaluacionMesesArt87", "evaluacionPeriodicaValidaArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Evaluación extraordinaria por muestreo o ante irregularidades y denuncias reiteradas.", funcionesAsociadas := ["procedeEvaluacionExtraordinariaArt88"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Normas técnicas e indicadores especializados para evaluación de desempeño.", funcionesAsociadas := ["disenoIndicadoresEvaluacionValidoArt89"] }
  , { unidadId := "art-89-1", categoria := .regla_determinista, resumen := "Evaluación trienal a la CNJ con Comité de al menos 2 exjueces, veeduría y sin puntuar fallo.", funcionesAsociadas := ["periodicidadEvaluacionCNJAniosArt89_1", "minExJuecesComiteCNJArt89_1", "evaluacionCNJValidaArt89_1"] }
  , { unidadId := "art-90", categoria := .regla_derrotable, resumen := "Estabilidad laboral de servidores judiciales salvo remoción, suspensión o destitución legal.", funcionesAsociadas := ["cesacionServidorValidaArt90"] }
  , { unidadId := "art-90-1", categoria := .regla_determinista, resumen := "Protección y reserva de datos de localización y biométricos en delincuencia organizada sin ocultar identidad a partes.", funcionesAsociadas := ["medidaProteccionDatosJuezValidaArt90_1"] }
  , { unidadId := "art-91", categoria := .estandar_abierto { unidadId := "art-91", conceptoIndeterminado := "Remuneración justa y equitativa acorde con escalas administrativas", motivoAbstencion := "Remite la cuantía salarial a escalas clasificatorias reglamentarias sin fijar monto en el Código.", autoridadInterprete := "Consejo de la Judicatura y ente rector de remuneraciones públicas" }, resumen := "Criterio general de remuneración justa y equitativa con remisión a escalas reglamentarias.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Inicio de remuneración el día 1 del mes u honorarios proporcionales hasta fin de mes.", funcionesAsociadas := ["modalidadPagoMesPosesionArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Horas suplementarias por disposición escrita con pago de recargos de ley.", funcionesAsociadas := ["pagoHorasSuplementariasValidoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Subrogación temporal a superior jerárquico con pago diferencial hasta por 90 días.", funcionesAsociadas := ["plazoMaxSubrogacionDiasArt94", "subrogacionConDiferenciaValidaArt94"] }
  , { unidadId := "art-95", categoria := .no_operativa, resumen := "Facultad discrecional de otorgar estímulos por colaboración docente o normativa.", funcionesAsociadas := [] }
  , { unidadId := "art-96", categoria := .regla_derrotable, resumen := "Recesos de 15+15 días y vacaciones de 30 días tras 11 meses acumulables hasta 60 días.", funcionesAsociadas := ["diasPeriodoRecesoArt96", "vacacionesAnualesExentosDiasArt96", "mesesServicioMinVacacionesArt96", "maxAcumulacionVacacionesDiasArt96", "regimenVacacionesJudicialesArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Doce causales tasadas de licencia con remuneración y cuidado de recién nacido.", funcionesAsociadas := ["TipoLicenciaRemuneradaArt97", "licenciaMaternidadPaternidadDiasArt97", "licenciaConRemuneracionPermitidaArt97", "cuidadoRecienNacidoYRetornoEstudiosArt97"] }
  , { unidadId := "art-98", categoria := .regla_derrotable, resumen := "Licencias sin remuneración (180d, 2a, 8d) y prohibición a jueces para candidaturas sin renuncia 6 meses antes.", funcionesAsociadas := ["TipoLicenciaSinRemuneracionArt98", "licenciaSinRemuneracionPermitidaArt98"] }
  , { unidadId := "art-99", categoria := .regla_derrotable, resumen := "Comisión de servicios con remuneración fuera de sede salvo diligencias específicas legales.", funcionesAsociadas := ["requiereDeclaratoriaComisionArt99"] }
  , { unidadId := "art-100", categoria := .regla_derrotable, resumen := "Deberes del servidor judicial, jornada semanal de 40 horas en jornadas de 8 horas y exámenes de confianza.", funcionesAsociadas := ["jornadaSemanalHorasArt100", "jornadaDiariaHorasArt100", "cumpleJornadaYDeberesArt100"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Traslado administrativo en igual categoría/remuneración y aceptación previa para otra localidad.", funcionesAsociadas := ["trasladoServidorValidoArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Aplicación del régimen disciplinario a todas las carreras con supletoriedad de LOSEP en administrativas.", funcionesAsociadas := ["aplicaRegimenDisciplinarioCOFJArt102"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cofj_b1_casacion_y_revision_no_son_instancia_art10 :
    esInstanciaOGradoArt10 .casacion = false ∧
    esInstanciaOGradoArt10 .revision = false := by
  decide

theorem thm_cofj_b1_mediacion_arbitraje_prohibidos_violencia_intrafamiliar_art17 :
    procedeMediosAlternativosArt17 .mediacion true = false ∧
    procedeMediosAlternativosArt17 .arbitraje true = false := by
  decide

theorem thm_cofj_b1_carrera_admin_nunca_ejerce_jurisdiccion_art43 :
    ∀ (c : CarreraJudicialArt42),
      c ≠ .judicialJurisdiccional →
      delegacionJurisdiccionalAAdminPermitidaArt43 c = false := by
  intro c hc
  cases c with
  | judicialJurisdiccional => contradiction
  | judicialAdministrativa => rfl
  | fiscal => rfl
  | fiscalAdministrativa => rfl
  | defensoria => rfl
  | defensorialAdministrativa => rfl
  | excluidoVocalCNJFGENotarioFisico => rfl

theorem thm_cofj_b1_diploma_escuela_sin_valor_academico_art71 :
    ∀ (b : Bool), diplomaTieneValorAcademicoArt71 b = false := by
  intro b
  rfl

theorem thm_cofj_b1_juez_candidato_sin_6_meses_renuncia_impedido_art16_art98 :
    ∀ (m : Meses),
      m.valor < 6 →
      candidaturaJuezPermitidaArt16 m = false ∧
      licenciaSinRemuneracionPermitidaArt98 .candidaturaEleccionPopular true false ⟨0⟩ ⟨0⟩ m = false := by
  intro m hm
  unfold candidaturaJuezPermitidaArt16 plazoRenunciaPreviaEleccionMesesArt16
    licenciaSinRemuneracionPermitidaArt98 renunciaJuezCandidaturaMesesArt98
  simp only [↓reduceIte, decide_eq_false_iff_not]
  constructor <;> omega

theorem thm_cofj_b1_permanencia_estudios_exterior_es_doble_art97 :
    ∀ (h : Horas) (m : Meses) (a : Anios),
      (cuidadoRecienNacidoYRetornoEstudiosArt97 h m a).2.valor = 2 * a.valor := by
  intro h m a
  unfold cuidadoRecienNacidoYRetornoEstudiosArt97
  simp only
  omega

theorem thm_cofj_b1_repeticion_excluye_error_inexcusable_y_orden_superior_art33 :
    ∀ (cf : Bool),
      justificacionServidorRepeticionValidaArt33 cf true false = false ∧
      justificacionServidorRepeticionValidaArt33 cf false true = false := by
  intro cf
  unfold justificacionServidorRepeticionValidaArt33
  simp

theorem thm_cofj_b1_aprobacion_formacion_exige_80_por_ciento_art70 :
    ∀ (bps : PuntosBase),
      bps.valor < 8000 →
      apruebaEtapaFormacionInicialArt70 bps = false := by
  intro bps hbps
  unfold apruebaEtapaFormacionInicialArt70 notaMinimaAprobacionBpsArt70
  simp only [decide_eq_false_iff_not]
  omega

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    politicasFuncionJudicialCompletasArt3 true true true true = true ∧
    politicasFuncionJudicialCompletasArt3 true false true true = false ∧
    consultaConstitucionalidadNormaArt4 true false ⟨44⟩ = (true, false) ∧
    consultaConstitucionalidadNormaArt4 true false ⟨45⟩ = (true, false) ∧
    consultaConstitucionalidadNormaArt4 true false ⟨46⟩ = (true, true) ∧
    consultaConstitucionalidadNormaArt4 true true ⟨10⟩ = (false, true) ∧
    aplicacionDirectaDerechosArt5 false true = true ∧
    interpretacionConstitucionalFavorableArt6 true true = true ∧
    interpretacionConstitucionalFavorableArt6 true false = false ∧
    actuacionIndependienteArt8 false = true ∧
    actuacionIndependienteArt8 true = false ∧
    audienciaConPartesValidaArt9 true true = true ∧
    audienciaConPartesValidaArt9 true false = false ∧
    esInstanciaOGradoArt10 .primeraInstancia = true ∧
    esInstanciaOGradoArt10 .casacion = false ∧
    ejercicioMulticompetentePermitidoArt11 false true = true ∧
    ejercicioMulticompetentePermitidoArt11 false false = false ∧
    condenaCostasAbusoArt12 false true = true ∧
    condenaCostasAbusoArt12 true true = false ∧
    actuacionYGrabacionPermitidaArt13 false false = true ∧
    actuacionYGrabacionPermitidaArt13 true false = false ∧
    obstruccionPresupuestariaJusticiaArt14 false = true ∧
    obstruccionPresupuestariaJusticiaArt14 true = false ∧
    responsabilidadEstatalYJudicialArt15 true true = (true, true) ∧
    responsabilidadEstatalYJudicialArt15 false true = (false, false) ∧
    compatibilidadCargoJudicialArt16 true false true false = true ∧
    compatibilidadCargoJudicialArt16 true false true true = false ∧
    candidaturaJuezPermitidaArt16 ⟨5⟩ = false ∧
    candidaturaJuezPermitidaArt16 ⟨6⟩ = true ∧
    candidaturaJuezPermitidaArt16 ⟨7⟩ = true ∧
    procedeMediosAlternativosArt17 .mediacion false = true ∧
    procedeMediosAlternativosArt17 .mediacion true = false ∧
    procedimientoRespetaPrincipiosArt18 false = true ∧
    procedimientoRespetaPrincipiosArt18 true = false ∧
    pronunciamientoExtraPetitaValidoArt19 true true = true ∧
    pronunciamientoExtraPetitaValidoArt19 false true = false ∧
    impulsoOficioObligatorioArt20 false = true ∧
    impulsoOficioObligatorioArt20 true = false ∧
    desestimacionFormaValidaArt23 true false = true ∧
    desestimacionFormaValidaArt23 false false = false ∧
    requierePruebaHechoArt27 true = false ∧
    requierePruebaHechoArt27 false = true ∧
    obligacionFallarPeseOscuridadArt28 true = true ∧
    integracionVacioProcesalArt29 true true = true ∧
    integracionVacioProcesalArt29 true false = false ∧
    configuraDesacatoColaboracionArt30 true false false = true ∧
    configuraDesacatoColaboracionArt30 true false true = false ∧
    actoImpugnableSedeJudicialArt31 true false = true ∧
    actoImpugnableSedeJudicialArt31 true true = false ∧
    accionResponsabilidadEstadoEnPlazoArt32 ⟨3⟩ true = true ∧
    accionResponsabilidadEstadoEnPlazoArt32 ⟨4⟩ true = true ∧
    accionResponsabilidadEstadoEnPlazoArt32 ⟨5⟩ true = false ∧
    justificacionServidorRepeticionValidaArt33 true false false = true ∧
    justificacionServidorRepeticionValidaArt33 true true false = false ∧
    accionCivilContraJuezEnPlazoArt34 ⟨3⟩ = true ∧
    accionCivilContraJuezEnPlazoArt34 ⟨4⟩ = true ∧
    accionCivilContraJuezEnPlazoArt34 ⟨5⟩ = false := by
  decide

example :
    puntajeConcursoValidoArt36 49 49 false = true ∧
    puntajeConcursoValidoArt36 50 50 false = true ∧
    puntajeConcursoValidoArt36 51 50 false = false ∧
    puntajeConcursoValidoArt36 50 51 false = false ∧
    puntajeConcursoValidoArt36 40 40 true = false ∧
    puntajeAccionAfirmativaArt36_1 9 true ⟨0⟩ = 9 ∧
    puntajeAccionAfirmativaArt36_1 10 true ⟨0⟩ = 10 ∧
    puntajeAccionAfirmativaArt36_1 11 true ⟨0⟩ = 10 ∧
    puntajeAccionAfirmativaArt36_1 8 false ⟨4⟩ = 0 ∧
    puntajeAccionAfirmativaArt36_1 8 false ⟨5⟩ = 8 ∧
    puntajeAccionAfirmativaArt36_1 8 false ⟨6⟩ = 8 ∧
    cumplePerfilYExamenConfianzaArt37 true true = true ∧
    cumplePerfilYExamenConfianzaArt37 true false = false ∧
    verificacionInhabilidadesProcedenteArt41 false false true = true ∧
    verificacionInhabilidadesProcedenteArt41 false false false = false ∧
    perteneceACarreraJudicialArt42 .judicialJurisdiccional = true ∧
    perteneceACarreraJudicialArt42 .excluidoVocalCNJFGENotarioFisico = false ∧
    delegacionJurisdiccionalAAdminPermitidaArt43 .judicialJurisdiccional = true ∧
    delegacionJurisdiccionalAAdminPermitidaArt43 .judicialAdministrativa = false ∧
    trabajadorNotariaRegidoCodigoTrabajoArt44 true = true ∧
    requisitosAccesoCarreraJudicialArt45 0 false false false false = false ∧
    requisitosAccesoCarreraJudicialArt45 1 false false false false = true ∧
    requisitosAccesoCarreraJudicialArt45 2 true false false false = false ∧
    requisitosAccesoCarreraJudicialArt45 3 true false false false = true ∧
    requisitosAccesoCarreraJudicialArt45 4 false true true false = false ∧
    requisitosAccesoCarreraJudicialArt45 5 false true true false = true ∧
    requisitosAccesoCarreraJudicialArt45 10 false false false false = true ∧
    requisitosAccesoCarreraJudicialArt45 11 false false false false = false ∧
    requisitosCarreraFiscalArt46 0 false = false ∧
    requisitosCarreraFiscalArt46 1 false = true ∧
    requisitosCarreraFiscalArt46 2 true = false ∧
    requisitosCarreraFiscalArt46 3 true = true ∧
    requisitosCarreraFiscalArt46 10 true = true ∧
    requisitosCarreraFiscalArt46 11 true = false ∧
    subrogacionFiscalGeneralValidaArt47 true = true ∧
    subrogacionFiscalGeneralValidaArt47 false = false ∧
    requisitosCarreraDefensoriaArt48 0 false = false ∧
    requisitosCarreraDefensoriaArt48 1 false = true ∧
    requisitosCarreraDefensoriaArt48 2 true = false ∧
    requisitosCarreraDefensoriaArt48 3 true = true ∧
    requisitosCarreraDefensoriaArt48 10 true = true ∧
    requisitosCarreraDefensoriaArt48 11 true = false ∧
    subrogacionDefensorGeneralValidaArt49 true = true ∧
    subrogacionDefensorGeneralValidaArt49 false = false ∧
    habilitadoPromocionCategoriaArt50 ⟨2⟩ ⟨90⟩ true = false ∧
    habilitadoPromocionCategoriaArt50 ⟨3⟩ ⟨89⟩ true = true ∧
    habilitadoPromocionCategoriaArt50 ⟨3⟩ ⟨90⟩ true = true ∧
    habilitadoPromocionCategoriaArt50 ⟨3⟩ ⟨91⟩ true = false ∧
    habilitadoPromocionCategoriaArt50 ⟨4⟩ ⟨90⟩ true = true := by
  decide

example :
    inicioProcesoSeleccionValidoArt51 true = true ∧
    inicioProcesoSeleccionValidoArt51 false = false ∧
    ingresoConcursoValidoArt52 1 1 false = true ∧
    ingresoConcursoValidoArt52 0 1 false = false ∧
    ingresoConcursoValidoArt52 1 2 false = false ∧
    ingresoConcursoValidoArt52 1 2 true = true ∧
    rehacerConcursoPorNulidadArt53 true = true ∧
    rehacerConcursoPorNulidadArt53 false = false ∧
    habilitadoNuevoConcursoTrasDesiertoArt54 false = true ∧
    habilitadoNuevoConcursoTrasDesiertoArt54 true = false ∧
    cumpleRequisitosGeneralesIngresoArt55 true true true = true ∧
    cumpleRequisitosGeneralesIngresoArt55 false true true = false ∧
    cumpleRequisitosEspecificosAbogadoArt57 true true true = true ∧
    cumpleRequisitosEspecificosAbogadoArt57 true false true = false ∧
    convocatoriaPublicadaValidaArt58 true true true = true ∧
    convocatoriaPublicadaValidaArt58 true false true = false ∧
    contenidoConvocatoriaCompletoArt59 true true true = true ∧
    contenidoConvocatoriaCompletoArt59 true true false = false ∧
    calificacionPreseleccionValidaArt60 true true = true ∧
    calificacionPreseleccionValidaArt60 false true = false ∧
    pruebasSeleccionCompletasArt61 true true true = true ∧
    pruebasSeleccionCompletasArt61 true true false = false ∧
    accesoBancoPreguntasValidoArt62 true = true ∧
    accesoBancoPreguntasValidoArt62 false = false ∧
    ordenElegiblesVinculanteArt65 true true = true ∧
    ordenElegiblesVinculanteArt65 false true = false ∧
    impugnacionCandidatoValidaArt66 ⟨2⟩ true true false = false ∧
    impugnacionCandidatoValidaArt66 ⟨3⟩ true true false = true ∧
    impugnacionCandidatoValidaArt66 ⟨4⟩ true true false = true ∧
    impugnacionCandidatoValidaArt66 ⟨7⟩ true true false = true ∧
    impugnacionCandidatoValidaArt66 ⟨8⟩ true true false = true ∧
    impugnacionCandidatoValidaArt66 ⟨9⟩ true true false = false ∧
    habilitacionFormacionInicialArt67 0 5 = false ∧
    habilitacionFormacionInicialArt67 1 5 = true ∧
    habilitacionFormacionInicialArt67 5 5 = true ∧
    habilitacionFormacionInicialArt67 6 5 = false ∧
    debeReembolsarBecaArt68 true false false = true ∧
    debeReembolsarBecaArt68 false false false = false ∧
    becaFormacionVigenteArt69 1 true false = true ∧
    becaFormacionVigenteArt69 2 true false = true ∧
    becaFormacionVigenteArt69 3 true false = true ∧
    becaFormacionVigenteArt69 4 true false = false ∧
    apruebaEtapaFormacionInicialArt70 ⟨7999⟩ = false ∧
    apruebaEtapaFormacionInicialArt70 ⟨8000⟩ = true ∧
    apruebaEtapaFormacionInicialArt70 ⟨8001⟩ = true ∧
    diplomaTieneValorAcademicoArt71 true = false ∧
    vigenciaBancoElegiblesArt72 ⟨5⟩ = true ∧
    vigenciaBancoElegiblesArt72 ⟨6⟩ = true ∧
    vigenciaBancoElegiblesArt72 ⟨7⟩ = false ∧
    nombramientoRespetaOrdenPuntajeArt73 true = true ∧
    nombramientoRespetaOrdenPuntajeArt73 false = false := by
  decide

example :
    aceptacionCargoEnTerminoArt74 ⟨2⟩ true = true ∧
    aceptacionCargoEnTerminoArt74 ⟨3⟩ true = true ∧
    aceptacionCargoEnTerminoArt74 ⟨4⟩ true = false ∧
    aceptacionCargoEnTerminoArt74 ⟨1⟩ false = false ∧
    posesionCargoValidaArt75 ⟨14⟩ ⟨0⟩ false = true ∧
    posesionCargoValidaArt75 ⟨15⟩ ⟨0⟩ false = true ∧
    posesionCargoValidaArt75 ⟨16⟩ ⟨0⟩ false = false ∧
    posesionCargoValidaArt75 ⟨29⟩ ⟨14⟩ true = true ∧
    posesionCargoValidaArt75 ⟨30⟩ ⟨15⟩ true = true ∧
    posesionCargoValidaArt75 ⟨31⟩ ⟨15⟩ true = false ∧
    posesionCargoValidaArt75 ⟨20⟩ ⟨16⟩ true = false ∧
    habilitadoParaNombramientoArt77 .ninguna false = true ∧
    habilitadoParaNombramientoArt77 .otroCargoPublicoNoDocente true = true ∧
    habilitadoParaNombramientoArt77 .bienesOCapitalesParaisoFiscal false = false ∧
    incompatibilidadFamiliarArt78 false 0 0 = false ∧
    incompatibilidadFamiliarArt78 false 1 0 = true ∧
    incompatibilidadFamiliarArt78 false 4 0 = true ∧
    incompatibilidadFamiliarArt78 false 5 0 = false ∧
    incompatibilidadFamiliarArt78 false 0 1 = true ∧
    incompatibilidadFamiliarArt78 false 0 2 = true ∧
    incompatibilidadFamiliarArt78 false 0 3 = false ∧
    procedeTrasladoPorIncompatibilidadArt79 true true = true ∧
    procedeTrasladoPorIncompatibilidadArt79 false true = false ∧
    sesionConsejoEFJValidaArt82 false 2 3 false = false ∧
    sesionConsejoEFJValidaArt82 false 3 3 false = true ∧
    sesionConsejoEFJValidaArt82 false 4 3 false = true ∧
    sesionConsejoEFJValidaArt82 true 0 2 false = false ∧
    sesionConsejoEFJValidaArt82 true 0 4 false = true ∧
    sesionConsejoEFJValidaArt82 true 0 5 false = true ∧
    sesionConsejoEFJValidaArt82 true 0 6 false = false ∧
    cursoAprobadoConsiderableArt85_1 true = true ∧
    cursoAprobadoConsiderableArt85_1 false = false ∧
    entidadCompetenteFormacionArt85_2 true true = true ∧
    entidadCompetenteFormacionArt85_2 true false = false ∧
    programaFormacionContinuaValidoArt86 true true = true ∧
    programaFormacionContinuaValidoArt86 true false = false ∧
    evaluacionPeriodicaValidaArt87 false false ⟨2⟩ ⟨0⟩ ⟨0⟩ true = (false, false) ∧
    evaluacionPeriodicaValidaArt87 false false ⟨3⟩ ⟨0⟩ ⟨0⟩ true = (true, false) ∧
    evaluacionPeriodicaValidaArt87 false false ⟨4⟩ ⟨0⟩ ⟨0⟩ true = (true, false) ∧
    evaluacionPeriodicaValidaArt87 false false ⟨3⟩ ⟨1⟩ ⟨2⟩ false = (true, true) ∧
    evaluacionPeriodicaValidaArt87 false false ⟨3⟩ ⟨1⟩ ⟨3⟩ false = (true, true) ∧
    evaluacionPeriodicaValidaArt87 false false ⟨3⟩ ⟨1⟩ ⟨4⟩ false = (true, false) ∧
    procedeEvaluacionExtraordinariaArt88 false true = true ∧
    procedeEvaluacionExtraordinariaArt88 false false = false ∧
    disenoIndicadoresEvaluacionValidoArt89 true true = true ∧
    disenoIndicadoresEvaluacionValidoArt89 true false = false ∧
    evaluacionCNJValidaArt89_1 ⟨2⟩ 2 true false = false ∧
    evaluacionCNJValidaArt89_1 ⟨3⟩ 2 true false = true ∧
    evaluacionCNJValidaArt89_1 ⟨4⟩ 2 true false = true ∧
    evaluacionCNJValidaArt89_1 ⟨3⟩ 1 true false = false ∧
    evaluacionCNJValidaArt89_1 ⟨3⟩ 3 true false = true := by
  decide

example :
    cesacionServidorValidaArt90 true = true ∧
    cesacionServidorValidaArt90 false = false ∧
    medidaProteccionDatosJuezValidaArt90_1 true true false = true ∧
    medidaProteccionDatosJuezValidaArt90_1 true true true = false ∧
    modalidadPagoMesPosesionArt92 0 = false ∧
    modalidadPagoMesPosesionArt92 1 = true ∧
    modalidadPagoMesPosesionArt92 2 = false ∧
    pagoHorasSuplementariasValidoArt93 true true = true ∧
    pagoHorasSuplementariasValidoArt93 false true = false ∧
    subrogacionConDiferenciaValidaArt94 ⟨0⟩ = false ∧
    subrogacionConDiferenciaValidaArt94 ⟨89⟩ = true ∧
    subrogacionConDiferenciaValidaArt94 ⟨90⟩ = true ∧
    subrogacionConDiferenciaValidaArt94 ⟨91⟩ = false ∧
    regimenVacacionesJudicialesArt96 false ⟨14⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    regimenVacacionesJudicialesArt96 false ⟨15⟩ ⟨0⟩ ⟨0⟩ false false = true ∧
    regimenVacacionesJudicialesArt96 false ⟨16⟩ ⟨0⟩ ⟨0⟩ false false = false ∧
    regimenVacacionesJudicialesArt96 true ⟨29⟩ ⟨11⟩ ⟨60⟩ false false = true ∧
    regimenVacacionesJudicialesArt96 true ⟨30⟩ ⟨11⟩ ⟨60⟩ false false = true ∧
    regimenVacacionesJudicialesArt96 true ⟨31⟩ ⟨11⟩ ⟨60⟩ false false = false ∧
    regimenVacacionesJudicialesArt96 true ⟨30⟩ ⟨10⟩ ⟨60⟩ false false = false ∧
    regimenVacacionesJudicialesArt96 true ⟨30⟩ ⟨12⟩ ⟨59⟩ false false = true ∧
    regimenVacacionesJudicialesArt96 true ⟨30⟩ ⟨12⟩ ⟨61⟩ false false = false ∧
    licenciaMaternidadPaternidadDiasArt97 true false false false = ⟨84⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 true true false false = ⟨94⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 false false false false = ⟨10⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 false true false false = ⟨15⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 false false true false = ⟨18⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 false true true false = ⟨23⟩ ∧
    licenciaMaternidadPaternidadDiasArt97 false false false true = ⟨25⟩ := by
  decide

example :
    licenciaConRemuneracionPermitidaArt97 .enfermedad ⟨59⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .enfermedad ⟨60⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .enfermedad ⟨61⟩ 0 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .calamidadDomestica ⟨7⟩ 1 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .calamidadDomestica ⟨8⟩ 2 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .calamidadDomestica ⟨9⟩ 2 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .calamidadDomestica ⟨5⟩ 3 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .adopcion ⟨14⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .adopcion ⟨15⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .adopcion ⟨16⟩ 0 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .hijoHospitalizadoODegenerativa ⟨24⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .hijoHospitalizadoODegenerativa ⟨25⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .hijoHospitalizadoODegenerativa ⟨26⟩ 0 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .gradosAcademicos ⟨7⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .gradosAcademicos ⟨8⟩ 0 false ⟨0⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .gradosAcademicos ⟨9⟩ 0 false ⟨0⟩ = false ∧
    licenciaConRemuneracionPermitidaArt97 .estudiosExterior ⟨0⟩ 0 false ⟨1⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .estudiosExterior ⟨0⟩ 0 false ⟨2⟩ = true ∧
    licenciaConRemuneracionPermitidaArt97 .estudiosExterior ⟨0⟩ 0 false ⟨3⟩ = false ∧
    cuidadoRecienNacidoYRetornoEstudiosArt97 ⟨1⟩ ⟨11⟩ ⟨1⟩ = (true, ⟨2⟩) ∧
    cuidadoRecienNacidoYRetornoEstudiosArt97 ⟨2⟩ ⟨12⟩ ⟨2⟩ = (true, ⟨4⟩) ∧
    cuidadoRecienNacidoYRetornoEstudiosArt97 ⟨3⟩ ⟨12⟩ ⟨2⟩ = (false, ⟨4⟩) ∧
    cuidadoRecienNacidoYRetornoEstudiosArt97 ⟨2⟩ ⟨13⟩ ⟨2⟩ = (false, ⟨4⟩) ∧
    licenciaSinRemuneracionPermitidaArt98 .enfermedadExcedida false false ⟨179⟩ ⟨0⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .enfermedadExcedida false false ⟨180⟩ ⟨0⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .enfermedadExcedida false false ⟨181⟩ ⟨0⟩ ⟨0⟩ = false ∧
    licenciaSinRemuneracionPermitidaArt98 .estudiosExterior false false ⟨0⟩ ⟨1⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .estudiosExterior false false ⟨0⟩ ⟨2⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .estudiosExterior false false ⟨0⟩ ⟨3⟩ ⟨0⟩ = false ∧
    licenciaSinRemuneracionPermitidaArt98 .asuntosParticulares false false ⟨7⟩ ⟨0⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .asuntosParticulares false false ⟨8⟩ ⟨0⟩ ⟨0⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .asuntosParticulares false false ⟨9⟩ ⟨0⟩ ⟨0⟩ = false ∧
    licenciaSinRemuneracionPermitidaArt98 .candidaturaEleccionPopular true false ⟨0⟩ ⟨0⟩ ⟨5⟩ = false ∧
    licenciaSinRemuneracionPermitidaArt98 .candidaturaEleccionPopular true false ⟨0⟩ ⟨0⟩ ⟨6⟩ = true ∧
    licenciaSinRemuneracionPermitidaArt98 .candidaturaEleccionPopular true false ⟨0⟩ ⟨0⟩ ⟨7⟩ = true ∧
    requiereDeclaratoriaComisionArt99 true false = true ∧
    requiereDeclaratoriaComisionArt99 true true = false ∧
    cumpleJornadaYDeberesArt100 ⟨39⟩ ⟨8⟩ false true = false ∧
    cumpleJornadaYDeberesArt100 ⟨40⟩ ⟨8⟩ false true = true ∧
    cumpleJornadaYDeberesArt100 ⟨41⟩ ⟨8⟩ false true = false ∧
    cumpleJornadaYDeberesArt100 ⟨40⟩ ⟨7⟩ false true = false ∧
    cumpleJornadaYDeberesArt100 ⟨40⟩ ⟨9⟩ false true = false ∧
    trasladoServidorValidoArt101 true true true true = true ∧
    trasladoServidorValidoArt101 true true false true = false ∧
    aplicaRegimenDisciplinarioCOFJArt102 .fiscal = true := by
  decide

end LeyesEc.Fase7B.NivelA.COFJ.Bloque01
