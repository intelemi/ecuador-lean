import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COFJ.Bloque02

Formalización granular integral de las 103 unidades del Bloque02 del
**Código Orgánico de la Función Judicial (COFJ)**
(`codigo-organico-de-la-funcion-judicial`):
- Prohibiciones, clases de sanciones, prescripción y procedimiento disciplinario
  reforzado por dolo, manifiesta negligencia o error inexcusable (Arts. 103–106, 109.1–119)
- Cesación de funciones y remoción (Arts. 120–122)
- Independencia judicial, facultades correctivas y coercitivas, requisitos, estabilidad,
  despacho de causas, plazos de resolución y ejecución (Arts. 123–149)
- Jurisdicción, competencia, prevención, prórroga, suspensión, pérdida y fueros
  (Arts. 150–169)
- Organización jurisdiccional y Corte Nacional de Justicia: Pleno, salas especializadas,
  juzgamiento de altas autoridades, triple reiteración y Presidencia (Arts. 170–186, 189–199).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COFJ.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-la-funcion-judicial"
def codigoPadre : String := "COFJ"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-103", "art-104", "art-105", "art-106", "art-109-1", "art-109-2", "art-109-3"
  , "art-109-4", "art-110", "art-111", "art-112", "art-112-1", "art-113", "art-114"
  , "art-114-1", "art-115", "art-116", "art-117", "art-118", "art-119", "art-120"
  , "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127"
  , "art-128", "art-129", "art-130", "art-131", "art-132", "art-133", "art-134"
  , "art-135", "art-136", "art-137", "art-138", "art-139", "art-140", "art-141"
  , "art-142", "art-142-1", "art-143", "art-144", "art-145", "art-146", "art-147"
  , "art-147-1", "art-148", "art-149", "art-150", "art-151", "art-152", "art-153"
  , "art-154", "art-155", "art-156", "art-157", "art-158", "art-159", "art-160"
  , "art-160-1", "art-161", "art-162", "art-163", "art-164", "art-165", "art-166"
  , "art-167", "art-168", "art-169", "art-170", "art-171", "art-172", "art-173"
  , "art-173-1", "art-173-2", "art-174", "art-175", "art-176", "art-177", "art-178"
  , "art-179", "art-180", "art-181", "art-182", "art-183", "art-184", "art-185"
  , "art-186", "art-189", "art-190", "art-191", "art-192", "art-193", "art-194"
  , "art-195", "art-196", "art-197", "art-198", "art-199"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 103 COFJ: conductas prohibidas a las servidoras y servidores de la Función Judicial. -/
inductive ConductaServidorArt103 where
  | dobleCargoPublico
  | docenciaUniversitariaFueraHorario
  | discriminacionORetardoInjustificado
  | abandonoOInasistenciaInjustificada
  | interesEnRematesOContratosLitigantes
  | ejercicioLibreAbogaciaOAutorizacionIlegal
  | reunionUnilateralSinNotificacionPrevia
  | conflictoDeIntereses
  | desempenoNormalConformeLey
  deriving DecidableEq, Repr, BEq

/-- Art. 105 COFJ: clases taxativas de sanciones disciplinarias. -/
inductive ClaseSancionArt105 where
  | amonestacionEscrita
  | sancionPecuniaria
  | suspensionSinGoce
  | destitucion
  deriving DecidableEq, Repr, BEq

/-- Art. 106 COFJ: gravedad máxima aplicable a una infracción para determinar prescripción. -/
inductive GravedadPrescripcionArt106 where
  | leveAmonestacionOPecuniaria
  | suspensionFunciones
  | destitucionSimple
  | destitucionVinculadaADelito
  deriving DecidableEq, Repr, BEq

/-- Art. 109-2 COFJ: supuesto procesal para determinar órgano de declaratoria jurisdiccional previa. -/
inductive SupuestoDeclaratoriaArt109_2 where
  | recursoOrdinarioOExtraordinario
  | unicaInstancia
  | juezOConjuezCNJ
  | garantiaJurisdiccionalApelacion
  | garantiaJurisdiccionalUltimaInstancia
  | juicioEstadoArt32
  | fiscalODefensorPublico
  deriving DecidableEq, Repr, BEq

/-- Art. 109-2 COFJ: órgano competente para emitir la declaratoria jurisdiccional previa. -/
inductive OrganoDeclaratoriaArt109_2 where
  | juezOTribunalDelRecurso
  | juezNivelOrganicamenteSuperior
  | plenoCNJ
  | tribunalSuperiorApelacionConstitucional
  | corteConstitucional
  | juezJuicioContraEstado
  | tribunalSuperiorDelJuezDeLaCausa
  deriving DecidableEq, Repr, BEq

/-- Art. 114 COFJ: autoridad competente para sustanciar sumarios disciplinarios. -/
inductive SujetoSumariadoArt114 where
  | servidorGeneralOProvincia
  | juezOConjuezCNJ
  | directorGeneralORegionalOProvincial
  | directorComisionOUnidad
  deriving DecidableEq, Repr, BEq

inductive AutoridadSumarioArt114 where
  | directorProvincialOUnidadDesignada
  | plenoConsejoJudicatura
  deriving DecidableEq, Repr, BEq

/-- Art. 120 COFJ: causales taxativas de cesación definitiva en la Función Judicial. -/
inductive CausalCesacionArt120 where
  | fallecimiento
  | cumplimientoPeriodoOTitularizacion
  | renunciaAceptada
  | posesionOtroCargoPublico
  | cargoEleccionPopular
  | remocion
  | destitucion
  | retiroVoluntarioConIndemnizacion
  deriving DecidableEq, Repr, BEq

/-- Art. 129 num. 9 COFJ: tipo de incompetencia advertida en la causa. -/
inductive TipoIncompetenciaArt129 where
  | fueroPersonalTerritorioOGrado
  | materia
  deriving DecidableEq, Repr, BEq

/-- Art. 134 COFJ: categoría de judicatura para verificación de requisitos. -/
inductive CategoriaJudicaturaArt134 where
  | juezCNJ
  | juezCorteProvincial
  | juezEspecializadoPrimerNivelOTribunal
  | conjuez
  | juezDePaz
  deriving DecidableEq, Repr, BEq

/-- Art. 136 COFJ: régimen de estabilidad vs período fijo. -/
inductive RegimenPuestoJudicialArt136 where
  | carreraJudicialConConcurso
  | vocalCJ_OJuezCNJ
  | conjuezOJuezTemporal
  | notario
  | contratoServiciosOcasionales
  deriving DecidableEq, Repr, BEq

/-- Art. 153 COFJ: causales de suspensión de la jurisdicción. -/
inductive CausalSuspensionJurisdiccionArt153 where
  | llamamientoJuicioPenalPenaPrivativa
  | licenciaActiva
  | suspensionDerechosPoliticos
  | ejercicioRegular
  deriving DecidableEq, Repr, BEq

/-- Art. 154 COFJ: causales de pérdida definitiva de la jurisdicción. -/
inductive CausalPerdidaJurisdiccionArt154 where
  | muerte
  | renunciaAceptada
  | vencimientoPeriodoConSucesorEnEjercicio
  | posesionOtroCargoPublico
  | remocionODestitucionFirme
  deriving DecidableEq, Repr, BEq

/-- Art. 155 COFJ: ámbitos territoriales de organización jurisdiccional. -/
inductive NivelTerritorialOrganoArt155 where
  | corteNacionalTodoTerritorio
  | corteProvincialDistrito
  | tribunalOJuzgadoDistritalOSeccional
  | juzgadoDePazBarrioRecintoOParroquia
  deriving DecidableEq, Repr, BEq

/-- Art. 170 COFJ: órganos que integran la función jurisdiccional ordinaria y de paz. -/
inductive OrganoJurisdiccionalArt170 where
  | juezDePaz
  | tribunalOJuzgado
  | corteProvincial
  | corteNacional
  deriving DecidableEq, Repr, BEq

/-- Art. 178 COFJ: órganos internos de la Corte Nacional de Justicia. -/
inductive OrganoInternoCNJ_Art178 where
  | pleno
  | salasEspecializadas
  | presidenteCNJ
  | presidenteDeSala
  | conjuezasYConjueces
  deriving DecidableEq, Repr, BEq

/-- Art. 179 COFJ: resultado de votación en el Pleno de la CNJ. -/
inductive ResultadoVotacionPlenoArt179 where
  | aprobada
  | nuevaVotacionSiguienteSesion
  | denegada
  deriving DecidableEq, Repr, BEq

/-- Art. 183 COFJ: salas especializadas de la Corte Nacional de Justicia. -/
inductive SalaEspecializadaCNJ_Art183 where
  | contenciosoAdministrativo
  | contenciosoTributario
  | penalMilitarPolicialTransitoCorrupcionCrimenOrganizado
  | civilYMercantil
  | laboral
  | familiaNinezAdolescenciaInfractores
  deriving DecidableEq, Repr, BEq

/-- Art. 185 COFJ: materias de competencia contencioso administrativa o tributaria. -/
inductive AsuntoContenciosoCNJ_Art185 where
  | casacionAdministrativa
  | casacionContratosPublicos
  | casacionInaccionODeficienciaServicioPublico
  | casacionPropiedadIntelectual
  | casacionExcepcionesCoactivaNoTributaria
  | casacionDanosEstadoYResponsabilidadServidores
  | conflictoCompetenciaServiciosPublicos
  | casacionTributariaOAduanera
  | impugnacionReglamentoOOrdenanzaTributaria
  deriving DecidableEq, Repr, BEq

/-- Art. 192 COFJ: etapas procesales en causas penales de acción pública con fuero de CNJ. -/
inductive EtapaPenalFueroCNJ_Art192 where
  | indagacionInstruccionEIntermedia
  | apelacionYNulidad
  | juicio
  | casacion
  | revision
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales (Arts. 103–199 COFJ)
-- ============================================================================

/-- Art. 103 COFJ: prohibiciones generales y regla de `48` horas para notificación
    previa antes de reunirse con una de las partes o su abogado. -/
def antelacionNotifReunionParteHorasArt103 : Horas := ⟨48⟩

def conductaProhibidaServidorArt103 (c : ConductaServidorArt103) : Bool :=
  match c with
  | .docenciaUniversitariaFueraHorario => false
  | .desempenoNormalConformeLey => false
  | _ => true

def reunionConParteValidaArt103 (notificadaOtraPorSecretaria : Bool) (antelacion : Horas) : Bool :=
  notificadaOtraPorSecretaria && decide (antelacion.valor ≥ antelacionNotifReunionParteHorasArt103.valor)

/-- Art. 104 COFJ: independencia de la responsabilidad disciplinaria respecto de la civil/penal
    y obligación de remitir antecedentes a Fiscalía si se presume motivadamente delito público. -/
def tramiteConcurrenciaResponsabilidadesArt104
    (presumeDelitoPublicoMotivado remitioAFiscalia independienteDeCivilYPenal : Bool) : Bool :=
  independienteDeCivilYPenal && (!presumeDelitoPublicoMotivado || remitioAFiscalia)

/-- Art. 105 COFJ: límites máximos de multa pecuniaria (`10%` = `1000` bps de remuneración mensual)
    y de suspensión sin goce de remuneración (`30` días). -/
def topeMultaPecuniariaBpsArt105 : PuntosBase := ⟨1000⟩
def topeSuspensionDiasArt105 : Dias := ⟨30⟩

def calcularTopeMultaRemuneracionArt105 (remuneracionMensualCentavos : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase remuneracionMensualCentavos.valor topeMultaPecuniariaBpsArt105⟩

def sancionDisciplinariaValidaArt105
    (clase : ClaseSancionArt105) (bpsMulta : PuntosBase) (diasSuspension : Dias) : Bool :=
  match clase with
  | .amonestacionEscrita => true
  | .sancionPecuniaria => decide (bpsMulta.valor > 0 && bpsMulta.valor ≤ topeMultaPecuniariaBpsArt105.valor)
  | .suspensionSinGoce => decide (diasSuspension.valor > 0 && diasSuspension.valor ≤ topeSuspensionDiasArt105.valor)
  | .destitucion => true

/-- Art. 106 COFJ: prescripción de la acción disciplinaria (`30` días leve, `60` días suspensión,
    `1` año destitución, `5` años vinculada a delito) e interrupción máxima de `1` año. -/
def plazoPrescripcionLeveDiasArt106 : Dias := ⟨30⟩
def plazoPrescripcionSuspensionDiasArt106 : Dias := ⟨60⟩
def plazoPrescripcionDestitucionAniosArt106 : Anios := ⟨1⟩
def plazoPrescripcionDelitoAniosArt106 : Anios := ⟨5⟩
def maxInterrupcionProcesoAniosArt106 : Anios := ⟨1⟩

def accionDisciplinariaPrescritaArt106
    (gravedad : GravedadPrescripcionArt106)
    (diasTranscurridosAntesInicio : Dias)
    (aniosTranscurridosAntesInicio : Anios)
    (procesoIniciado : Bool)
    (aniosDesdeInicioProceso : Anios) : Bool :=
  let prescritaAntesInicio :=
    match gravedad with
    | .leveAmonestacionOPecuniaria =>
        decide (diasTranscurridosAntesInicio.valor > plazoPrescripcionLeveDiasArt106.valor)
    | .suspensionFunciones =>
        decide (diasTranscurridosAntesInicio.valor > plazoPrescripcionSuspensionDiasArt106.valor)
    | .destitucionSimple =>
        decide (aniosTranscurridosAntesInicio.valor > plazoPrescripcionDestitucionAniosArt106.valor)
    | .destitucionVinculadaADelito =>
        decide (aniosTranscurridosAntesInicio.valor > plazoPrescripcionDelitoAniosArt106.valor)
  if prescritaAntesInicio then true
  else if procesoIniciado then
    decide (aniosDesdeInicioProceso.valor > maxInterrupcionProcesoAniosArt106.valor)
  else false

/-- Art. 109-1 COFJ: etapas secuenciales diferenciadas para sancionar dolo, manifiesta negligencia
    o error inexcusable (1. declaratoria jurisdiccional motivada previa; 2. sumario administrativo). -/
def procedimientoErrorInexcusableValidoArt109_1
    (tieneDeclaratoriaPreviaMotivada respetoOrdenSecuencial garantizoDefensaYMotivacionSumario : Bool) : Bool :=
  tieneDeclaratoriaPreviaMotivada && respetoOrdenSecuencial && garantizoDefensaYMotivacionSumario

/-- Art. 109-2 COFJ: determinación del órgano competente para la declaratoria jurisdiccional previa
    y regla de archivo obligatorio si se pretende tramitar denuncia sin declaratoria previa. -/
def organoCompetenteDeclaratoriaArt109_2
    (supuesto : SupuestoDeclaratoriaArt109_2) : OrganoDeclaratoriaArt109_2 :=
  match supuesto with
  | .recursoOrdinarioOExtraordinario => .juezOTribunalDelRecurso
  | .unicaInstancia => .juezNivelOrganicamenteSuperior
  | .juezOConjuezCNJ => .plenoCNJ
  | .garantiaJurisdiccionalApelacion => .tribunalSuperiorApelacionConstitucional
  | .garantiaJurisdiccionalUltimaInstancia => .corteConstitucional
  | .juicioEstadoArt32 => .juezJuicioContraEstado
  | .fiscalODefensorPublico => .tribunalSuperiorDelJuezDeLaCausa

def tramiteDenunciaArt109_2
    (esCausalArt109Num7 tieneDeclaratoriaPrevia cjExpresoCriterioPropio : Bool) : Bool :=
  if !esCausalArt109Num7 then true
  else tieneDeclaratoriaPrevia && !cjExpresoCriterioPropio

/-- Art. 109-3 COFJ: parámetros mínimos verificables para declarar error inexcusable,
    confidencialidad y no exigencia de que el acto haya causado ejecutoria. -/
def declaratoriaErrorInexcusableCumpleParametrosArt109_3
    (sinArgumentacionValidaDisculpa noEsMeraControversiaInterpretativa
     danoEfectivoYGrave escuchoAlServidor motivadaYConfidencial : Bool) : Bool :=
  sinArgumentacionValidaDisculpa && noEsMeraControversiaInterpretativa &&
  danoEfectivoYGrave && escuchoAlServidor && motivadaYConfidencial

def requiereActoEjecutoriadoErrorInexcusableArt109_3 : Bool := false

/-- Art. 109-4 COFJ: contenido mínimo de la resolución administrativa sancionatoria del CJ
    y publicación web obligatoria, sin afectar lo resuelto jurisdiccionalmente. -/
def resolucionCJ_Art109_4_Completa
    (refDeclaratoriaPrevia analisisIdoneidad razonesGravedad
     analisisAutonomoDefensa sancionProporcional publicadaEnWeb afectaFalloJudicial : Bool) : Bool :=
  refDeclaratoriaPrevia && analisisIdoneidad && razonesGravedad &&
  analisisAutonomoDefensa && sancionProporcional && publicadaEnWeb && !afectaFalloJudicial

/-- Art. 111 COFJ: eximentes taxativas de responsabilidad disciplinaria. -/
def exentoResponsabilidadDisciplinariaArt111
    (casoFortuitoOFuerzaMayor legitimaDefensaEnAgresion : Bool) : Bool :=
  casoFortuitoOFuerzaMayor || legitimaDefensaEnAgresion

/-- Art. 112 COFJ: regla de concurrencia de faltas (sanción de la más grave,
    o máximo de la sanción si todas tienen igual gravedad). -/
def sancionConcurrenciaFaltasArt112
    (nivelMasGrave : Nat) (todasIgualGravedad : Bool) (nivelImpuesto : Nat) (esMaximoDeSancion : Bool) : Bool :=
  if todasIgualGravedad then nivelImpuesto == nivelMasGrave && esMaximoDeSancion
  else nivelImpuesto == nivelMasGrave

/-- Art. 112-1 COFJ: vigencia desde notificación, ejecución independiente de amonestación/pecuniaria,
    y terminación de suspensión vigente o preventiva al quedar en firme la destitución. -/
def efectosEjecucionSancionArt112_1
    (notificada destitucionEnFirme suspensionVigenteConcluida : Bool) : Bool :=
  notificada && (!destitucionEnFirme || suspensionVigenteConcluida)

/-- Art. 113 COFJ: admisibilidad de denuncia disciplinaria (6 requisitos), reserva en corrupción,
    prohibición de apelación administrativa del denunciante y prohibición de oficio en Art. 109.7. -/
def denunciaDisciplinariaAdmisibleArt113
    (datosYFirma identificacionServidor resumenHechos pruebaOIndicios direccionNotif
     telematicaSinFirma reconociaFirma : Bool) : Bool :=
  datosYFirma && identificacionServidor && resumenHechos &&
  pruebaOIndicios && direccionNotif && (!telematicaSinFirma || reconociaFirma)

def puedeIniciarDeOficioArt113 (esCausalArt109Num7 : Bool) : Bool :=
  !esCausalArt109Num7

/-- Art. 114 COFJ: competencia para tramitar sumarios (Director Provincial vs Pleno del CJ). -/
def autoridadCompetenteSumarioArt114 (sujeto : SujetoSumariadoArt114) : AutoridadSumarioArt114 :=
  match sujeto with
  | .servidorGeneralOProvincia => .directorProvincialOUnidadDesignada
  | .juezOConjuezCNJ => .plenoConsejoJudicatura
  | .directorGeneralORegionalOProvincial => .plenoConsejoJudicatura
  | .directorComisionOUnidad => .plenoConsejoJudicatura

/-- Art. 114-1 COFJ: derecho a audiencia pública en sumarios por dolo, manifiesta negligencia
    o error inexcusable antes de dictar resolución. -/
def procedeAudienciaPublicaSumarioArt114_1
    (esCausalArt109Num7 solicitoAntesDeResolucion : Bool) : Bool :=
  esCausalArt109Num7 && solicitoAntesDeResolucion

/-- Art. 115 COFJ: inadmisión liminar de denuncia si hechos no son infracción, prescribió la acción
    o se impugnan criterios netamente jurisdiccionales. -/
def debeInadmitirDenunciaArt115
    (constituyeInfraccionDisciplinaria accionPrescrita impugnaCriterioJurisdiccional : Bool) : Bool :=
  !constituyeInfraccionDisciplinaria || accionPrescrita || impugnaCriterioJurisdiccional

/-- Art. 116 COFJ: debido proceso, derecho de defensa y presunción de inocencia hasta firmeza. -/
def garantiasSumarioCumplidasArt116
    (derechoDefensaDebidoProceso presumioInocenteHastaFirmeza : Bool) : Bool :=
  derechoDefensaDebidoProceso && presumioInocenteHastaFirmeza

/-- Art. 117 COFJ: prohibición de imponer más de una sanción por servidor en una resolución,
    efectos desde notificación y remisión al Pleno del CJ si quien conoció es incompetente. -/
def numeroMaximoSancionesPorResolucionArt117 : Nat := 1

def resolucionFinalSumarioValidaArt117
    (motivada cantidadSancionesImpuestas : Nat)
    (autoridadEsCompetenteParaSancion remitioAlPlenoCJ : Bool) : Bool :=
  decide (motivada == 1 && cantidadSancionesImpuestas ≤ numeroMaximoSancionesPorResolucionArt117) &&
  (autoridadEsCompetenteParaSancion || remitioAlPlenoCJ)

/-- Art. 118 COFJ: multa al abogado patrocinador de `1` a `3` SBU cuando se ratifica inocencia
    y se califica la denuncia como maliciosa o temeraria. -/
def minMultaTemeridadSBUArt118 : SBU := ⟨1⟩
def maxMultaTemeridadSBUArt118 : SBU := ⟨3⟩

def multaDenunciaMaliciosaValidaArt118
    (ratificoInocencia calificadaMaliciosaOTemeraria : Bool) (multa : SBU) : Bool :=
  ratificoInocencia && calificadaMaliciosaOTemeraria &&
  decide (multa.cantidad ≥ minMultaTemeridadSBUArt118.cantidad &&
          multa.cantidad ≤ maxMultaTemeridadSBUArt118.cantidad)

/-- Art. 119 COFJ: decisiones del Pleno del CJ no admiten recurso administrativo; decisiones del
    Director Provincial son apelables en `3` días desde notificación ante el Pleno del CJ. -/
def plazoApelacionDirectorProvDiasArt119 : Dias := ⟨3⟩

def recursoAdministrativoSumarioValidoArt119
    (emitidaPorPlenoCJ : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  !emitidaPorPlenoCJ && decide (diasDesdeNotificacion.valor ≤ plazoApelacionDirectorProvDiasArt119.valor)

/-- Art. 120 COFJ: cesación definitiva de funciones y renuncia con `6` meses de antelación para
    juezas y jueces que postulen a cargos de elección popular. -/
def antelacionRenunciaEleccionMesesArt120 : Meses := ⟨6⟩

def cesacionDefinitivaValidaArt120
    (causal : CausalCesacionArt120) (esJuezCandidato : Bool) (mesesAntelacionRenuncia : Meses) : Bool :=
  match causal with
  | .cargoEleccionPopular =>
      !esJuezCandidato || decide (mesesAntelacionRenuncia.valor ≥ antelacionRenunciaEleccionMesesArt120.valor)
  | _ => true

/-- Art. 121 COFJ: funciones prorrogadas tras cesación y liberación de responsabilidad solo
    cuando se entregan archivos, documentos, bienes y depósitos. -/
def liberadoResponsabilidadCesadoArt121
    (entregoArchivosBienesYDepositos : Bool) : Bool :=
  entregoArchivosBienesYDepositos

/-- Art. 122 COFJ: remoción por inhabilidad, nepotismo o `2` evaluaciones negativas periódicas;
    prohibición de reingreso solo cuando la remoción fue por evaluación negativa. -/
def evaluacionesNegativasParaRemocionArt122 : Nat := 2

def procedeRemocionYReingresoArt122
    (inhabilidadSuperveniente nepotismo evaluacionesNegativasConsecutivas : Nat)
    (motivoFueEvaluacionNegativa subsanoMotivo : Bool) : Bool × Bool :=
  let procedeRemocion :=
    inhabilidadSuperveniente ≥ 1 || nepotismo ≥ 1 ||
    evaluacionesNegativasConsecutivas ≥ evaluacionesNegativasParaRemocionArt122
  let puedeReingresar := !motivoFueEvaluacionNegativa && subsanoMotivo
  (procedeRemocion, puedeReingresar)

/-- Art. 123 COFJ: independencia judicial absoluta y deber de denunciar injerencias. -/
def actuacionIndependenciaJudicialValidaArt123
    (revisionSoloPorRecursosLey huboInterferenciaCJ denuncioInjerencia : Bool) : Bool :=
  revisionSoloPorRecursosLey && (!huboInterferenciaCJ || denuncioInjerencia)

/-- Art. 124 COFJ: control de plazos por el juez de recurso y prohibición de invadir
    atribuciones sancionadoras del Consejo de la Judicatura. -/
def controlSuperiorTramiteValidoArt124
    (advirtioViolacion comunicarAlCJ invadioPotestadSancionadora : Bool) : Bool :=
  (!advirtioViolacion || comunicarAlCJ) && !invadioPotestadSancionadora

/-- Art. 125 COFJ: procedimiento administrativo por violación de derechos y garantías de los
    Arts. 75, 76 y 77 CRE declarada en recurso, reclamación o denuncia del Art. 109 num. 7. -/
def habilitaProcedimientoViolacionGarantiasArt125
    (violoGarantiasConstitucionales
     declaradoEnRecurso dedujoReclamacion denunciaArt109Num7 : Bool) : Bool :=
  violoGarantiasConstitucionales && (declaradoEnRecurso || dedujoReclamacion || denunciaArt109Num7)

/-- Art. 126 COFJ: informe semestral en el primer mes de cada semestre (mes `1` enero o mes `7` julio). -/
def mesInformePrimerSemestreArt126 : Nat := 1
def mesInformeSegundoSemestreArt126 : Nat := 7

def informeSemestralEnPlazoArt126 (mesEnvio : Nat) (contieneVaciosDudasYReformas : Bool) : Bool :=
  (mesEnvio == mesInformePrimerSemestreArt126 || mesEnvio == mesInformeSegundoSemestreArt126) &&
  contieneVaciosDudasYReformas

/-- Art. 127 COFJ: destitución de secretarios y servidores por demora injustificada o negligente
    en poner expedientes al despacho o entregarlos. -/
def correspondeDestitucionDemoraDespachoArt127
    (demoraInjustificadaONegligente esPuestaADespachoOEntrega : Bool) : Bool :=
  demoraInjustificadaONegligente && esPuestaADespachoOEntrega

/-- Art. 128 COFJ: prohibiciones a juezas y jueces, incluyendo inhabilidad por parentesco hasta
    `4`to grado de consanguinidad o `2`do de afinidad. -/
def maxGradoConsanguinidadInhabilArt128 : Nat := 4
def maxGradoAfinidadInhabilArt128 : Nat := 2

def juezInhabilitadoPorParentescoOProhibicionArt128
    (gradoConsanguinidad gradoAfinidad : Nat)
    (opinionAnticipada reunionSinNotif48h ejercicioLibreAbogacia : Bool) : Bool :=
  decide ((gradoConsanguinidad > 0 && gradoConsanguinidad ≤ maxGradoConsanguinidadInhabilArt128) ||
          (gradoAfinidad > 0 && gradoAfinidad ≤ maxGradoAfinidadInhabilArt128)) ||
  opinionAnticipada || reunionSinNotif48h || ejercicioLibreAbogacia

/-- Art. 129 COFJ: efecto de la declaratoria de incompetencia (inhibición sin nulidad en
    fuero/territorio/grado; nulidad con suspensión de caducidad/prescripción en materia). -/
def efectoIncompetenciaArt129 (tipo : TipoIncompetenciaArt129) : Bool × Bool :=
  match tipo with
  | .fueroPersonalTerritorioOGrado => (false, false) -- (declaraNulidad, suspendePlazosDesdeCitacion)
  | .materia => (true, true)

/-- Art. 130 COFJ: deber de motivación (nulidad si falta) y comparecencia forzosa por Policía
    hasta por `24` horas con multa de `2` SBU salvo caso fortuito o fuerza mayor. -/
def maxRetencionComparecenciaHorasArt130 : Horas := ⟨24⟩
def multaIncomparecenciaSBUArt130 : SBU := ⟨2⟩

def medidaComparecenciaForzosaValidaArt130
    (horasRetencion : Horas) (casoFortuitoOFuerzaMayor : Bool) (multaAplicada : SBU) : Bool :=
  let plazoOk := decide (horasRetencion.valor > 0 &&
                         horasRetencion.valor ≤ maxRetencionComparecenciaHorasArt130.valor)
  let multaOk :=
    if casoFortuitoOFuerzaMayor then multaAplicada.cantidad == 0
    else multaAplicada.cantidad == multaIncomparecenciaSBUArt130.cantidad
  plazoOk && multaOk

def resolucionMotivadaValidaArt130 (enunciaNormas explicaPertinenciaHechos : Bool) : Bool :=
  enunciaNormas && explicaPertinenciaHechos

/-- Art. 131 COFJ: sanción a defensores privados inasistentes hasta `2` SBU salvo caso fortuito
    o fuerza mayor, y efecto suspensivo solo sobre la sanción al apelar. -/
def topeMultaDefensorAusenteSBUArt131 : SBU := ⟨2⟩

def sancionDefensorAusenteValidaArt131
    (casoFortuitoOFuerzaMayor : Bool) (multa : SBU) (apelacionSuspendeCausaPrincipal : Bool) : Bool :=
  let multaOk :=
    if casoFortuitoOFuerzaMayor then multa.cantidad == 0
    else decide (multa.cantidad > 0 && multa.cantidad ≤ topeMultaDefensorAusenteSBUArt131.cantidad)
  multaOk && !apelacionSuspendeCausaPrincipal

/-- Art. 132 COFJ: multa compulsiva y progresiva diaria entre `1/5` (`2000` bps) y `1` (`10000` bps)
    SBU diaria, con tope acumulado máximo de `25` SBU (`250000` bps de 1 SBU). -/
def minMultaCompulsivaDiariaBpsArt132 : PuntosBase := ⟨2000⟩
def maxMultaCompulsivaDiariaBpsArt132 : PuntosBase := ⟨10000⟩
def topeAcumuladoCompulsivaSBUArt132 : SBU := ⟨25⟩

def calcularMultaDiariaCompulsivaCentavosArt132
    (sbuCentavos : CentavosUSD) (bpsElegidos : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor bpsElegidos⟩

def multaCompulsivaValidaArt132
    (sbuCentavos : CentavosUSD)
    (bpsDiarios : PuntosBase)
    (diasMulta : Dias) : Bool :=
  let diaria := calcularMultaDiariaCompulsivaCentavosArt132 sbuCentavos bpsDiarios
  let minDiaria := calcularMultaDiariaCompulsivaCentavosArt132 sbuCentavos minMultaCompulsivaDiariaBpsArt132
  let maxDiaria := calcularMultaDiariaCompulsivaCentavosArt132 sbuCentavos maxMultaCompulsivaDiariaBpsArt132
  let totalAcumulado := diaria.valor * diasMulta.valor
  let topeAcumulado := sbuCentavos.valor * topeAcumuladoCompulsivaSBUArt132.cantidad
  decide (sbuCentavos.valor > 0 &&
          diaria.valor ≥ minDiaria.valor &&
          diaria.valor ≤ maxDiaria.valor &&
          totalAcumulado ≤ topeAcumulado)

/-- Art. 133 COFJ: continuidad en el puesto de jueces y conjueces aunque hayan cesado,
    hasta ser legalmente reemplazados, salvo excepción legal expresa. -/
def debeContinuarHastaReemplazoArt133
    (haSidoReemplazadoLegalmente excepcionExpresaDeLey : Bool) : Bool :=
  !haSidoReemplazadoLegalmente && !excepcionExpresaDeLey

/-- Art. 134 COFJ: requisitos diferenciados para juezas/jueces ordinarios y juezas/jueces de paz. -/
def cumpleRequisitosJuezArt134
    (cat : CategoriaJudicaturaArt134)
    (ecuatorianoYDerechosPoliticos tituloAbogado aproboCursoEscuelaJudicial
     apoyoComunidadYCursoCJ domicilioPermanenteEnLugar cumpleEspeciales : Bool) : Bool :=
  match cat with
  | .juezDePaz => ecuatorianoYDerechosPoliticos && apoyoComunidadYCursoCJ && domicilioPermanenteEnLugar
  | .juezEspecializadoPrimerNivelOTribunal =>
      ecuatorianoYDerechosPoliticos && tituloAbogado && aproboCursoEscuelaJudicial
  | .juezCNJ => ecuatorianoYDerechosPoliticos && tituloAbogado && cumpleEspeciales
  | .juezCorteProvincial => ecuatorianoYDerechosPoliticos && tituloAbogado && cumpleEspeciales
  | .conjuez => ecuatorianoYDerechosPoliticos && tituloAbogado && cumpleEspeciales

/-- Art. 135 COFJ: exención absoluta de carga militar, electoral o de servicio público,
    incluso durante estados de excepción. -/
def exentoCargaServicioPublicoArt135 (_enEstadoDeExcepcion : Bool) : Bool := true

/-- Art. 136 COFJ: garantía de estabilidad exclusiva de carreras judiciales con concurso,
    excluyendo a cargos de período fijo. -/
def gozaDeEstabilidadArt136 (regimen : RegimenPuestoJudicialArt136) : Bool :=
  match regimen with
  | .carreraJudicialConConcurso => true
  | _ => false

/-- Art. 137 COFJ: carácter vinculante del concurso para ingreso a Escuela Judicial y de las
    calificaciones finales de ésta para nombramiento en vacantes. -/
def provisionVacanteCarreraValidaArt137
    (huboConcursoEImpugnacion respetoOrdenEscuelaJudicial respetoOrdenNombramiento : Bool) : Bool :=
  huboConcursoEImpugnacion && respetoOrdenEscuelaJudicial && respetoOrdenNombramiento

/-- Art. 138 COFJ: fórmula sacramental obligatoria en las sentencias judiciales. -/
def formulaSentenciaValidaArt138 (contieneFormulaConstitucional : Bool) : Bool :=
  contieneFormulaConstitucional

/-- Art. 139 COFJ: responsabilidad administrativa, civil y penal por abandono declarado por incuria. -/
def generaResponsabilidadAbandonoIncuriaArt139
    (abandonoDeclarado incuriaProbada : Bool) : Bool :=
  abandonoDeclarado && incuriaProbada

/-- Art. 140 COFJ: principio iura novit curia y congruencia (no ultra/extra petita),
    derrotable cuando su estricta aplicación vulnere derechos constitucionales o de DDHH. -/
def aplicacionDerechoYCongruenciaValidaArt140
    (aplicoDerechoNoInvocado excedioPetitorioOHechos vulnerariaDerechosConstODH : Bool) : Bool :=
  aplicoDerechoNoInvocado && (!excedioPetitorioOHechos || vulnerariaDerechosConstODH)

/-- Art. 141 COFJ: existencia obligatoria de jueza o juez ponente en resoluciones de tribunal. -/
def conformacionPonenteValidaArt141 (esTribunal tieneJuezPonente : Bool) : Bool :=
  !esTribunal || tieneJuezPonente

/-- Art. 142 COFJ: ejecución de sentencias por juez de primera instancia o remisión a primer nivel
    del domicilio del demandado (por sorteo si hay varios) cuando CNJ o Corte Prov conoció en 1ra. -/
def juezEjecucionSentenciaValidoArt142
    (conocioPrimeraInstanciaCorteSuperior esJuezPrimerNivelDomicilioDemandado
     hayPluralidadJueces radicadoPorSorteo : Bool) : Bool :=
  if !conocioPrimeraInstanciaCorteSuperior then true
  else esJuezPrimerNivelDomicilioDemandado && (!hayPluralidadJueces || radicadoPorSorteo)

/-- Art. 142-1 COFJ: acta de mediación con fuerza de sentencia ejecutoriada; en ejecución solo
    son admisibles excepciones originadas con posterioridad a su suscripción. -/
def excepcionEjecucionMediacionAdmisibleArt142_1
    (originadaPosteriorASuscripcion : Bool) : Bool :=
  originadaPosteriorASuscripcion

/-- Art. 143 COFJ: competencia de Sala especializada de Corte Provincial para homologar sentencia
    extranjera y del juez de primer nivel del domicilio del demandado para ejecutarla. -/
def competenciaSentenciaExtranjeraValidaArt143
    (homologoSalaProvincialEspecializada ejecutoJuezPrimerNivelDomicilio : Bool) : Bool :=
  homologoSalaProvincialEspecializada && ejecutoJuezPrimerNivelDomicilio

/-- Art. 144 COFJ: deber de cumplir exhortos extranjeros de mero trámite. -/
def debeCumplirExhortoExtranjeroArt144 (esDiligenciaMeroTramite : Bool) : Bool :=
  esDiligenciaMeroTramite

/-- Art. 145 COFJ: inspección/reconocimiento directo fuera de territorio vs deprecatorio obligatorio. -/
def diligenciaFueraDeTerritorioValidaArt145
    (esReconocimientoOInspeccion usoDeprecatorioOComision : Bool) : Bool :=
  esReconocimientoOInspeccion || usoDeprecatorioOComision

/-- Art. 146 COFJ: prohibición al deprecado o comisionado de excusarse o admitir recursos/incidencias. -/
def actuacionDeprecadoValidaArt146
    (seExcusoOAdmitioRecursoDilatorio cumplioConProntitudYExactitud : Bool) : Bool :=
  !seExcusoOAdmitioRecursoDilatorio && cumplioConProntitudYExactitud

/-- Art. 147 COFJ: validez de documentos y actuaciones electrónicas salvo alteración de autenticidad
    o exigencia legal de solemnidad de instrumento público (Art. 1718 CC). -/
def documentoElectronicoValidoArt147
    (cumpleProcedimientoLegal alteradoEnAutenticidadOIntegridad requiereSolemnidadPublica1718CC : Bool) : Bool :=
  cumpleProcedimientoLegal && !alteradoEnAutenticidadOIntegridad && !requiereSolemnidadPublica1718CC

/-- Art. 148 COFJ: condena en daños y perjuicios por mala fe o temeridad y derecho de repetición
    contra el defensor culpable. -/
def condenaMalaFeYRepeticionValidaArt148
    (malaFeOTemeridadAcreditada tienePruebaMontoEnSentencia tramitadoComoIncidente : Bool) : Bool :=
  malaFeOTemeridadAcreditada && (tienePruebaMontoEnSentencia || tramitadoComoIncidente)

/-- Art. 149 COFJ: término de despacho colegiado (`90` días + `1` día por cada `100` fojas),
    llamamiento a conjueces en `2` días, multa a conjueces de `1/10` (`1000` bps) de RBU por día
    laborable de retardo, y pérdida de competencia solo para titulares. -/
def baseDespachoColegiadoDiasArt149 : Dias := ⟨90⟩
def fojasPorDiaAdicionalArt149 : Nat := 100
def plazoLlamamientoConjuecesDiasArt149 : Dias := ⟨2⟩
def multaConjuezPorDiaBpsArt149 : PuntosBase := ⟨1000⟩

def terminoMaximoDespachoColegiadoArt149 (fojas : Nat) : Dias :=
  ⟨baseDespachoColegiadoDiasArt149.valor + (fojas / fojasPorDiaAdicionalArt149)⟩

def calcularMultaConjuezDemoraCentavosArt149 (sbuCentavos : CentavosUSD) (diasRetardo : Dias) : CentavosUSD :=
  ⟨aplicarPuntosBase sbuCentavos.valor multaConjuezPorDiaBpsArt149 * diasRetardo.valor⟩

def tramiteDespachoConjuecesValidoArt149
    (diasLlamamiento : Dias) (titularesPierdenCompetencia conjuecesPierdenCompetencia : Bool) : Bool :=
  decide (diasLlamamiento.valor ≤ plazoLlamamientoConjuecesDiasArt149.valor) &&
  titularesPierdenCompetencia && !conjuecesPierdenCompetencia

/-- Art. 151 COFJ: plenitud territorial de la jurisdicción ecuatoriana, derrotable por inmunidad
    de jurisdicción y de ejecución del Derecho Internacional Público. -/
def jurisdiccionTerritorialAplicableArt151
    (promovidoEnTerritorioEcuador cubiertoPorInmunidadDIP : Bool) : Bool :=
  promovidoEnTerritorioEcuador && !cubiertoPorInmunidadDIP

/-- Art. 152 COFJ: inicio del ejercicio jurisdiccional desde la posesión y servicio efectivo hasta
    que el sucesor entre en el ejercicio efectivo del cargo. -/
def ejercicioJurisdiccionActivoArt152
    (nombrado posesionadoEnServicioEfectivo sucesorEnEjercicioEfectivo : Bool) : Bool :=
  nombrado && posesionadoEnServicioEfectivo && !sucesorEnEjercicioEfectivo

/-- Art. 153 COFJ: suspensión de la jurisdicción, suspensión de remuneración en llamamiento a juicio
    o suspensión de derechos políticos, y pago retroactivo al ratificarse inocencia. -/
def estadoJurisdiccionYSueldoArt153
    (causal : CausalSuspensionJurisdiccionArt153)
    (renuncioALicencia ratificoInocencia : Bool) : Bool × Bool :=
  match causal with
  | .ejercicioRegular => (true, true)
  | .licenciaActiva => (renuncioALicencia, true)
  | .llamamientoJuicioPenalPenaPrivativa => (ratificoInocencia, ratificoInocencia)
  | .suspensionDerechosPoliticos => (false, false)

/-- Art. 154 COFJ: causales de pérdida definitiva de la jurisdicción. -/
def pierdeJurisdiccionDefinitivamenteArt154 (causal : CausalPerdidaJurisdiccionArt154) : Bool :=
  match causal with
  | .muerte => true
  | .renunciaAceptada => true
  | .vencimientoPeriodoConSucesorEnEjercicio => true
  | .posesionOtroCargoPublico => true
  | .remocionODestitucionFirme => true

/-- Art. 157 COFJ: competencia legal de materia/grado/persona, excepción técnica del CJ y revisión
    de competencia territorial por lo menos cada `4` años. -/
def periodoRevisionTerritorialAniosArt157 : Anios := ⟨4⟩

def revisionTerritorialOExcepcionValidaArt157
    (aniosDesdeUltimaRevision : Anios) (modificacionPorCreacionTrasladoFusionOSupresion estudioTecnico : Bool) : Bool :=
  decide (aniosDesdeUltimaRevision.valor ≤ periodoRevisionTerritorialAniosArt157.valor) &&
  (!modificacionPorCreacionTrasladoFusionOSupresion || estudioTecnico)

/-- Art. 158 COFJ: prohibición absoluta de delegar competencia, salvo deprecatorio/comisión/exhorto. -/
def delegacionOComisionValidaArt158 (esDelegacionDirectaCompetencia esActuacionFueraTerritorio : Bool) : Bool :=
  !esDelegacionDirectaCompetencia && esActuacionFueraTerritorio

/-- Art. 159 COFJ: exclusión de los demás jueces de igual clase y sección por prevención. -/
def excluyePorPrevencionArt159 (mismaClaseYSeccionTerritorial previnoPrimero : Bool) : Bool :=
  mismaClaseYSeccionTerritorial && previnoPrimero

/-- Art. 160 COFJ: prevención por sorteo o fecha de presentación y archivo/sanción ante
    demandas múltiples idénticas. -/
def prevencionYSorteoMultipleValidoArt160
    (hayPluralidadJuzgados porSorteo multiplesDemandasIdenticas archivoYOficioCJ : Bool) : Bool :=
  (!hayPluralidadJuzgados || porSorteo) && (!multiplesDemandasIdenticas || archivoYOficioCJ)

/-- Art. 160-1 COFJ: sorteo obligatorio en todo cuerpo pluripersonal con más de `3` miembros. -/
def umbralMiembrosSorteoArt160_1 : Nat := 3

def requiereSorteoConformacionTribunalArt160_1 (miembrosDisponibles : Nat) : Bool :=
  decide (miembrosDisponibles > umbralMiembrosSorteoArt160_1)

/-- Art. 161 COFJ: subrogación hacia jueces de sección territorial más inmediata por falta o impedimento. -/
def procedeSubrogacionTerritorialArt161 (faltaOImpedimento esSeccionMasInmediata : Bool) : Bool :=
  faltaOImpedimento && esSeccionMasInmediata

/-- Art. 162 COFJ: prórroga expresa o tácita de competencia territorial; prohibición absoluta de
    prorrogar la competencia en razón de la materia. -/
def prorrogaCompetenciaValidaArt162
    (esPorTerritorio expresaOTacita : Bool) : Bool :=
  esPorTerritorio && expresaOTacita

/-- Art. 163 COFJ: reglas de prevención, perpetuatio iurisdictionis, aplicación inmediata de ley
    procesal (respetando diligencias comenzadas), competencia superior, incidentes y reconvención. -/
def competenciaReglaGeneralValidaArt163
    (alteradaPorCausaSupervinienteSinLey aplicoLeyNuevaADiligenciaYaComenzada
     esIncidenteAlimentosPosterior : Bool) : Bool :=
  !alteradaPorCausaSupervinienteSinLey && !aplicoLeyNuevaADiligenciaYaComenzada &&
  !esIncidenteAlimentosPosterior

/-- Art. 164 COFJ: suspensión de competencia por recurso en efecto suspensivo o por conflicto de
    competencia (salvo prórroga verificada del Art. 162). -/
def competenciaSuspendidaArt164
    (recursoEnEfectoSuspensivo conflictoCompetencia casoProrrogaArt162 : Bool) : Bool :=
  recursoEnEfectoSuspensivo || (conflictoCompetencia && !casoProrrogaArt162)

/-- Art. 165 COFJ: pérdida de competencia en una causa (sentencia ejecutoriada de incompetencia,
    excusa/recusación admitida, o sentencia ejecutada en todas sus partes). -/
def pierdeCompetenciaEnCausaArt165
    (incompetenciaEjecutoriada excusaORecusacionAdmitida sentenciaEjecutadaTotalmente : Bool) : Bool :=
  incompetenciaEjecutoriada || excusaORecusacionAdmitida || sentenciaEjecutadaTotalmente

/-- Art. 166 COFJ: derecho a ser demandado ante el juez del domicilio y opción de declinar o prorrogar. -/
def demandaAnteDomicilioOProrrogaArt166 (esJuezDomicilioDemandado declinoOProrrogo : Bool) : Bool :=
  esJuezDomicilioDemandado || declinoOProrrogo

/-- Art. 167 COFJ: regla general del domicilio del demandado y habilitación ecuatoriana ante
    inadmisión/rechazo territorial en el extranjero, salvo exclusividad legal en Ecuador. -/
def competenciaDomicilioYInternacionalArt167
    (asuntoExclusivoEcuador demandaExtranjeroInadmitidaPorTerritorio esDomicilioDemandado : Bool) : Bool :=
  if asuntoExclusivoEcuador then esDomicilioDemandado
  else esDomicilioDemandado || demandaExtranjeroInadmitidaPorTerritorio

/-- Art. 168 COFJ: resolución de concurso de fueros (mayor grado, arrastre por fuero personal,
    prevalencia del fuero común ante duda sobre fuero especial por materia). -/
def prevaleceFueroComunEnDudaArt168 (hayDudaComunVsEspecialMateria aplicaFueroMayorGrado : Bool) : Bool :=
  if hayDudaComunVsEspecialMateria then true else aplicaFueroMayorGrado

/-- Art. 169 COFJ: alcance del fuero personal tras cesación (actos en funciones) vs juicio previo
    a posesión, y prohibición a jueces de juzgados de dictar medidas cautelares contra aforados. -/
def mantieneFueroYProhibicionMC_Art169
    (actoEnFunciones inicioJuicioAntesPosesion dictandoMedidaCautelarJuezJuzgado : Bool) : Bool × Bool :=
  let conservaFuero := actoEnFunciones && !inicioJuicioAntesPosesion
  let medidaCautelarPermitida := !dictandoMedidaCautelarJuezJuzgado
  (conservaFuero, medidaCautelarPermitida)

/-- Art. 171 COFJ: asignación plural de `2` o más jueces en una misma unidad judicial. -/
def minJuecesUnidadPluralArt171 : Nat := 2

def esUnidadJudicialPluralArt171 (juecesAsignados : Nat) (contingenteCompartido : Bool) : Bool :=
  decide (juecesAsignados ≥ minJuecesUnidadPluralArt171) && contingenteCompartido

/-- Art. 172 COFJ: sede en Quito y jurisdicción en todo el territorio nacional. -/
def sedeYJurisdiccionCNJ_ValidaArt172 (sedeEnQuito jurisdiccionNacional : Bool) : Bool :=
  sedeEnQuito && jurisdiccionNacional

/-- Art. 173 COFJ: integración de `21` jueces, período de `9` años sin reelección y renovación
    parcial por tercios (`7` jueces) cada `3` años. -/
def totalJuecesCNJ_Art173 : Nat := 21
def periodoJuezCNJ_AniosArt173 : Anios := ⟨9⟩
def cadaRenovacionTerciosAniosArt173 : Anios := ⟨3⟩
def juecesPorTercioCNJ_Art173 : Nat := 7

def composicionYRenovacionCNJ_ValidaArt173
    (totalJueces juecesRenovados : Nat) (periodo cadaRenovacion : Anios) (reeleccionInmediata : Bool) : Bool :=
  decide (totalJueces == totalJuecesCNJ_Art173 &&
          juecesRenovados == juecesPorTercioCNJ_Art173 &&
          periodo.valor == periodoJuezCNJ_AniosArt173.valor &&
          cadaRenovacion.valor == cadaRenovacionTerciosAniosArt173.valor) &&
  !reeleccionInmediata

/-- Art. 173-1 COFJ: elegibilidad en concurso de renovación para el conjuez que reemplazó a un
    titular cesado si su reemplazo no superó `2/3` del período de `9` años (`6` años). -/
def topeReemplazoElegibleAniosArt173_1 : Anios := ⟨6⟩

def conjuezReemplazoElegibleConcursoArt173_1
    (aniosDeReemplazo : Anios) (fueMejorPuntuadoEnEvaluacion : Bool) : Bool :=
  fueMejorPuntuadoEnEvaluacion && decide (aniosDeReemplazo.valor ≤ topeReemplazoElegibleAniosArt173_1.valor)

/-- Art. 173-2 COFJ: cesación de jueces/conjueces CNJ por el CJ con veeduría ciudadana por
    incapacidad permanente declarada por tribunal médico o causales del Art. 109. -/
def cesacionJuezCNJ_PorCJ_ValidaArt173_2
    (derechoDefensa veeduriaCiudadana incapacidadTribunalMedico causalArt109 : Bool) : Bool :=
  derechoDefensa && veeduriaCiudadana && (incapacidadTribunalMedico || causalArt109)

/-- Art. 174 COFJ: llamado por sorteo a conjueza o conjuez por Presidencia de CNJ ante ausencia/impedimento. -/
def reemplazoAusenciaCNJ_ValidoArt174 (convocoPresidenteCNJ previoSorteo : Bool) : Bool :=
  convocoPresidenteCNJ && previoSorteo

/-- Art. 175 COFJ: requisitos especiales para juez de la CNJ, incluyendo mínimo `10` años de
    ejercicio profesional, judicatura o docencia universitaria en ciencias jurídicas. -/
def minExperienciaJuezCNJ_AniosArt175 : Anios := ⟨10⟩

def cumpleRequisitosJuezCNJ_Art175
    (ecuatorianoYDerechosPoliticos tituloAbogado : Bool) (aniosExperiencia : Anios) : Bool :=
  ecuatorianoYDerechosPoliticos && tituloAbogado &&
  decide (aniosExperiencia.valor ≥ minExperienciaJuezCNJ_AniosArt175.valor)

/-- Art. 177 COFJ: proceso de designación de jueces CNJ (postulación personal, informe no vinculante
    de comité de expertos, impugnación con prueba y audiencias públicas separadas). -/
def procedimientoDesignacionCNJ_ValidoArt177
    (postulacionPersonal informeExpertosVinculante impugnacionConPrueba
     audienciaCandidatoEImpugnanteJuntos : Bool) : Bool :=
  postulacionPersonal && !informeExpertosVinculante &&
  impugnacionConPrueba && !audienciaCandidatoEImpugnanteJuntos

/-- Art. 179 COFJ: quórum de instalación y decisión del Pleno de la CNJ (`≥ 12` votos conformes
    sobre `21`); segunda votación en siguiente sesión y denegación si no alcanza `12`. -/
def quorumPlenoCNJ_Art179 : Nat := 12

def evaluarVotacionPlenoCNJ_Art179
    (presentes votosConformes : Nat) (esSegundaVotacion : Bool) : ResultadoVotacionPlenoArt179 :=
  if presentes < quorumPlenoCNJ_Art179 then .denegada
  else if votosConformes ≥ quorumPlenoCNJ_Art179 then .aprobada
  else if !esSegundaVotacion then .nuevaVotacionSiguienteSesion
  else .denegada

/-- Art. 180 COFJ: competencia del Pleno de CNJ para conceder licencias entre `9` y `60` días. -/
def minLicenciaPlenoDiasArt180 : Dias := ⟨9⟩
def maxLicenciaPlenoDiasArt180 : Dias := ⟨60⟩

def licenciaPlenoCNJ_ValidaArt180 (dias : Dias) : Bool :=
  decide (dias.valor ≥ minLicenciaPlenoDiasArt180.valor &&
          dias.valor ≤ maxLicenciaPlenoDiasArt180.valor)

/-- Art. 181 COFJ: juzgamiento penal de miembros de la Corte Constitucional por el Pleno de CNJ
    con voto favorable de `2/3` de integrantes, previa acusación del Fiscal General del Estado. -/
def condenaMiembroCC_ValidaArt181
    (acusacionFiscalGeneral : Bool) (votosFavorables totalIntegrantes : Nat) : Bool :=
  acusacionFiscalGeneral && totalIntegrantes > 0 &&
  decide (votosFavorables * 3 ≥ totalIntegrantes * 2)

/-- Art. 182 COFJ: jurisprudencia obligatoria por `3` fallos reiterados y decisión o silencio del Pleno
    en `60` días; cambio de criterio requiere motivación, unanimidad de Sala y resolución del Pleno. -/
def fallosTripleReiteracionArt182 : Nat := 3
def plazoDeliberacionPrecedenteDiasArt182 : Dias := ⟨60⟩

def configuraJurisprudenciaObligatoriaArt182
    (fallosReiterados : Nat) (ratificoPleno : Bool) (diasSinPronunciamiento : Dias) : Bool :=
  decide (fallosReiterados ≥ fallosTripleReiteracionArt182) &&
  (ratificoPleno || decide (diasSinPronunciamiento.valor > plazoDeliberacionPrecedenteDiasArt182.valor))

def cambioCriterioJurisprudencialValidoArt182
    (razonesMotivadas unanimidadSala conocimientoPleno : Bool) : Bool :=
  razonesMotivadas && unanimidadSala && conocimientoPleno

/-- Art. 183 COFJ: conformación de Salas Especializadas de la CNJ (mínimo `3` jueces por Sala,
    Presidente de CNJ integra al menos `1` Sala, Presidente de Sala por `1` año sin reelección). -/
def minJuecesPorSalaCNJ_Art183 : Nat := 3
def minSalasPresidenteCNJ_Art183 : Nat := 1
def periodoPresidenteSalaAniosArt183 : Anios := ⟨1⟩

def conformacionSalaYPresidenciaValidaArt183
    (juecesEnSala salasQueIntegraPresidenteCNJ : Nat)
    (periodoPresidenciaSala : Anios) (reeleccionInmediataPresSala : Bool) : Bool :=
  decide (juecesEnSala ≥ minJuecesPorSalaCNJ_Art183 &&
          salasQueIntegraPresidenteCNJ ≥ minSalasPresidenteCNJ_Art183 &&
          periodoPresidenciaSala.valor == periodoPresidenteSalaAniosArt183.valor) &&
  !reeleccionInmediataPresSala

/-- Art. 185 COFJ: delimitación entre Sala de lo Contencioso Administrativo y Sala de lo Contencioso Tributario. -/
def salaCompetenteAdminTribArt185 (asunto : AsuntoContenciosoCNJ_Art185) : SalaEspecializadaCNJ_Art183 :=
  match asunto with
  | .casacionTributariaOAduanera => .contenciosoTributario
  | .impugnacionReglamentoOOrdenanzaTributaria => .contenciosoTributario
  | _ => .contenciosoAdministrativo

/-- Art. 186 COFJ: competencia de la Sala Penal (penal ordinario, militar, policial, tránsito,
    fuero penal de Corte Nacional). -/
def esCompetenciaSalaPenalArt186 (esMateriaPenalMilitarPolicialOTransito esFueroCNJ : Bool) : Bool :=
  esMateriaPenalMilitarPolicialOTransito || esFueroCNJ

/-- Art. 189 COFJ: competencia de la Sala de Familia, Niñez, Adolescencia y Adolescentes Infractores. -/
def esCompetenciaSalaFamiliaArt189 (casacionFamiliaOSucesiones casacionORevisionAdolescentesInfractores : Bool) : Bool :=
  casacionFamiliaOSucesiones || casacionORevisionAdolescentesInfractores

/-- Art. 190 COFJ: competencia de la Sala Civil y Mercantil (casación, apelación, colusión,
    inquilinato y causas civiles contra el Presidente de la República en 1ra y 2da instancia). -/
def esCompetenciaSalaCivilArt190 (casacionOApelacionCivilInquilinatoColusion causaCivilContraPresidente : Bool) : Bool :=
  casacionOApelacionCivilInquilinatoColusion || causaCivilContraPresidente

/-- Art. 191 COFJ: competencia de la Sala Laboral (casación en contrato individual y ejecución de
    convenios colectivos sobre derechos individuales). -/
def esCompetenciaSalaLaboralArt191 (casacionContratoIndividual ejecucionConvenioDerechosIndividuales : Bool) : Bool :=
  casacionContratoIndividual || ejecucionConvenioDerechosIndividuales

/-- Art. 192 COFJ: integración de tribunales en fuero penal de acción pública ante Sala Penal CNJ
    (`1` juez en indagación/instrucción/intermedia, `3` jueces por sorteo en etapas superiores),
    ejercicio por Fiscal General (o Subrogante) y exclusión de fuero en violencia intrafamiliar. -/
def juecesInstruccionFueroArt192 : Nat := 1
def juecesTribunalFueroArt192 : Nat := 3

def conformacionFueroPenalCNJ_ValidaArt192
    (etapa : EtapaPenalFueroCNJ_Art192)
    (juecesAsignados : Nat)
    (esViolenciaIntrafamiliar : Bool)
    (intervinoPreviamenteEnRevision : Bool)
    (fiscalGeneralProcesado actuaFiscalSubrogante : Bool) : Bool :=
  let sinFueroViolencia := !esViolenciaIntrafamiliar
  let fiscalOk := !fiscalGeneralProcesado || actuaFiscalSubrogante
  let juecesOk :=
    match etapa with
    | .indagacionInstruccionEIntermedia => juecesAsignados == juecesInstruccionFueroArt192
    | .revision => juecesAsignados == juecesTribunalFueroArt192 && !intervinoPreviamenteEnRevision
    | _ => juecesAsignados == juecesTribunalFueroArt192
  sinFueroViolencia && fiscalOk && juecesOk

/-- Art. 193 COFJ: aplicación de las reglas del Art. 192 cuando funcionarios con fuero cometen
    delito en el extranjero juzgable en Ecuador. -/
def aplicaFueroExtranjeroArt193 (funcionarioConFuero delitoJuzgableEnEcuador : Bool) : Bool :=
  funcionarioConFuero && delitoJuzgableEnEcuador

/-- Art. 194 COFJ: fuero de CNJ para delitos de acción privada y colusorios (`1` juez 1ra instancia,
    `3` apelación, `3` otros en casación) con exclusión de violencia intrafamiliar. -/
def juecesPrimeraInstanciaPrivadaArt194 : Nat := 1
def juecesTribunalPrivadaArt194 : Nat := 3

def conformacionAccionPrivadaYColusoriaArt194
    (juecesPrimera juecesApelacion juecesCasacion : Nat)
    (sonOtrosJuecesEnCasacion esViolenciaIntrafamiliar : Bool) : Bool :=
  !esViolenciaIntrafamiliar &&
  juecesPrimera == juecesPrimeraInstanciaPrivadaArt194 &&
  juecesApelacion == juecesTribunalPrivadaArt194 &&
  juecesCasacion == juecesTribunalPrivadaArt194 &&
  sonOtrosJuecesEnCasacion

/-- Art. 195 COFJ: causas contra embajadores/agentes diplomáticos extranjeros (asuntos civiles/otros
    permitidos) y contra el Jefe de Estado (1ra instancia por Presidente de Sala; `3` apelación; `3` casación;
    diligencias preparatorias requieren vinculación precisa con el juicio). -/
def juecesTribunalDiplomaticoArt195 : Nat := 3

def tramiteFueroDiplomaticoOJefeEstadoValidoArt195
    (primeraPorPresidenteSala juecesApelacion juecesCasacion : Nat)
    (diligenciaPreparatoriaSinVinculacion : Bool) : Bool :=
  primeraPorPresidenteSala == 1 &&
  juecesApelacion == juecesTribunalDiplomaticoArt195 &&
  juecesCasacion == juecesTribunalDiplomaticoArt195 &&
  !diligenciaPreparatoriaSinVinculacion

/-- Art. 196 COFJ: publicidad de los sorteos efectuados por el Presidente de sala especializada. -/
def sorteoSalaValidoArt196 (realizadoEnFormaPublica realizadoPorPresidenteSala : Bool) : Bool :=
  realizadoEnFormaPublica && realizadoPorPresidenteSala

/-- Art. 197 COFJ: publicación obligatoria en el Registro Oficial de todas las sentencias de
    casación y de revisión de las salas especializadas de la CNJ. -/
def requierePublicacionRO_SentenciaArt197 (esCasacionORevision : Bool) : Bool :=
  esCasacionORevision

/-- Art. 198 COFJ: elección del Presidente de la CNJ dentro de la primera quincena (`15` días)
    por votación escrita y secreta, duración `3` años, y reemplazo definitivo solo para completar período. -/
def plazoEleccionPresidenteCNJ_DiasArt198 : Dias := ⟨15⟩
def periodoPresidenteCNJ_AniosArt198 : Anios := ⟨3⟩

def eleccionPresidenteCNJ_ValidaArt198
    (diaDelPeriodo : Dias) (duracion : Anios)
    (votacionEscritaYSecreta esReemplazoDefinitivo soloCompletaPeriodo : Bool) : Bool :=
  decide (diaDelPeriodo.valor > 0 && diaDelPeriodo.valor ≤ plazoEleccionPresidenteCNJ_DiasArt198.valor) &&
  votacionEscritaYSecreta &&
  (if esReemplazoDefinitivo then soloCompletaPeriodo else decide (duracion.valor == periodoPresidenteCNJ_AniosArt198.valor))

/-- Art. 199 COFJ: facultad del Presidente de la CNJ para conceder licencias hasta por `8` días. -/
def topeLicenciaPresidenteCNJ_DiasArt199 : Dias := ⟨8⟩

def licenciaPresidenteCNJ_ValidaArt199 (dias : Dias) : Bool :=
  decide (dias.valor > 0 && dias.valor ≤ topeLicenciaPresidenteCNJ_DiasArt199.valor)

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque02 (103/103 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-103", categoria := .regla_derrotable, resumen := "Catálogo de prohibiciones a servidores judiciales (con excepción de docencia universitaria fuera de horario y notificación previa de 48h para reuniones con partes).", funcionesAsociadas := ["ConductaServidorArt103", "antelacionNotifReunionParteHorasArt103", "conductaProhibidaServidorArt103", "reunionConParteValidaArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Independencia de la responsabilidad disciplinaria respecto a la civil o penal y remisión motivada a Fiscalía ante indicios de delito de acción pública.", funcionesAsociadas := ["tramiteConcurrenciaResponsabilidadesArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Clases de sanciones disciplinarias: amonestación escrita, pecuniaria hasta 10% de remuneración mensual, suspensión hasta 30 días y destitución.", funcionesAsociadas := ["ClaseSancionArt105", "topeMultaPecuniariaBpsArt105", "topeSuspensionDiasArt105", "calcularTopeMultaRemuneracionArt105", "sancionDisciplinariaValidaArt105"] }
  , { unidadId := "art-106", categoria := .regla_derrotable, resumen := "Prescripción disciplinaria: 30 días leves, 60 días suspensión, 1 año destitución, 5 años vinculada a delito e interrupción máxima de 1 año.", funcionesAsociadas := ["GravedadPrescripcionArt106", "plazoPrescripcionLeveDiasArt106", "plazoPrescripcionSuspensionDiasArt106", "plazoPrescripcionDestitucionAniosArt106", "plazoPrescripcionDelitoAniosArt106", "maxInterrupcionProcesoAniosArt106", "accionDisciplinariaPrescritaArt106"] }
  , { unidadId := "art-109-1", categoria := .regla_determinista, resumen := "Etapas diferenciadas y secuenciales por dolo, manifiesta negligencia o error inexcusable: declaratoria jurisdiccional previa y sumario administrativo.", funcionesAsociadas := ["procedimientoErrorInexcusableValidoArt109_1"] }
  , { unidadId := "art-109-2", categoria := .regla_derrotable, resumen := "Órgano competente para la declaratoria jurisdiccional previa, archivo obligatorio de denuncia sin declaratoria y valoración autónoma disciplinaria del CJ.", funcionesAsociadas := ["SupuestoDeclaratoriaArt109_2", "OrganoDeclaratoriaArt109_2", "organoCompetenteDeclaratoriaArt109_2", "tramiteDenunciaArt109_2"] }
  , { unidadId := "art-109-3", categoria := .regla_mixta, resumen := "Parámetros mínimos del error inexcusable, confidencialidad y no exigencia de acto ejecutoriado.", funcionesAsociadas := ["declaratoriaErrorInexcusableCumpleParametrosArt109_3", "requiereActoEjecutoriadoErrorInexcusableArt109_3"] }
  , { unidadId := "art-109-4", categoria := .regla_determinista, resumen := "Contenido mínimo de la resolución sancionatoria del CJ por Art. 109 num. 7 y publicación web sin afectar lo jurisdiccional.", funcionesAsociadas := ["resolucionCJ_Art109_4_Completa"] }
  , { unidadId := "art-110", categoria := .estandar_abierto { unidadId := "art-110", conceptoIndeterminado := "Ponderación de circunstancias constitutivas (naturaleza, participación, reiteración, daño, atenuantes y agravantes) para graduar suspensión o destitución", motivoAbstencion := "La ponderación conjunta de los seis criterios constitutivos para fijar la sanción proporcional carece de baremo numérico cerrado en la norma.", autoridadInterprete := "Consejo de la Judicatura en ejercicio de la potestad disciplinaria" }, resumen := "Estándar abierto sobre criterios cualitativos de calificación de infracciones susceptibles de suspensión o destitución.", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Eximentes taxativas de responsabilidad disciplinaria: caso fortuito/fuerza mayor y legítima defensa en agresión.", funcionesAsociadas := ["exentoResponsabilidadDisciplinariaArt111"] }
  , { unidadId := "art-112", categoria := .regla_determinista, resumen := "Concurrencia de faltas: imposición de la sanción más grave o del máximo cuando todas tienen igual gravedad.", funcionesAsociadas := ["sancionConcurrenciaFaltasArt112"] }
  , { unidadId := "art-112-1", categoria := .regla_determinista, resumen := "Vigencia de sanciones desde notificación y cesación automática de suspensión o medida preventiva al quedar en firme la destitución.", funcionesAsociadas := ["efectosEjecucionSancionArt112_1"] }
  , { unidadId := "art-113", categoria := .regla_derrotable, resumen := "Requisitos de la denuncia disciplinaria, reserva en corrupción y prohibición al CJ de iniciar de oficio por Art. 109 num. 7.", funcionesAsociadas := ["denunciaDisciplinariaAdmisibleArt113", "puedeIniciarDeOficioArt113"] }
  , { unidadId := "art-114", categoria := .regla_determinista, resumen := "Competencia de sumarios: Director Provincial para servidores generales y Pleno del CJ para jueces/conjueces CNJ y directores.", funcionesAsociadas := ["SujetoSumariadoArt114", "AutoridadSumarioArt114", "autoridadCompetenteSumarioArt114"] }
  , { unidadId := "art-114-1", categoria := .regla_determinista, resumen := "Audiencia pública obligatoria a petición del sumariado antes de resolver en casos de Art. 109 num. 7.", funcionesAsociadas := ["procedeAudienciaPublicaSumarioArt114_1"] }
  , { unidadId := "art-115", categoria := .regla_determinista, resumen := "Inadmisión liminar de denuncia si hechos no son infracción, acción prescrita o impugna criterios netamente jurisdiccionales.", funcionesAsociadas := ["debeInadmitirDenunciaArt115"] }
  , { unidadId := "art-116", categoria := .regla_determinista, resumen := "Garantías del debido proceso, derecho de defensa y presunción de inocencia hasta resolución firme.", funcionesAsociadas := ["garantiasSumarioCumplidasArt116"] }
  , { unidadId := "art-117", categoria := .regla_determinista, resumen := "Resolución motivada, máximo una sanción por resolución, declaratoria de prescripción y remisión al Pleno del CJ por incompetencia.", funcionesAsociadas := ["numeroMaximoSancionesPorResolucionArt117", "resolucionFinalSumarioValidaArt117"] }
  , { unidadId := "art-118", categoria := .regla_mixta, resumen := "Multa al abogado patrocinador de 1 a 3 SBU ante denuncia calificada como maliciosa o temeraria tras ratificar inocencia.", funcionesAsociadas := ["minMultaTemeridadSBUArt118", "maxMultaTemeridadSBUArt118", "multaDenunciaMaliciosaValidaArt118"] }
  , { unidadId := "art-119", categoria := .regla_determinista, resumen := "Irrecurribilidad administrativa de resoluciones del Pleno del CJ y apelación en 3 días contra decisiones del Director Provincial.", funcionesAsociadas := ["plazoApelacionDirectorProvDiasArt119", "recursoAdministrativoSumarioValidoArt119"] }
  , { unidadId := "art-120", categoria := .regla_determinista, resumen := "Causales de cesación definitiva y renuncia con al menos 6 meses de antelación para jueces candidatos a elección popular.", funcionesAsociadas := ["CausalCesacionArt120", "antelacionRenunciaEleccionMesesArt120", "cesacionDefinitivaValidaArt120"] }
  , { unidadId := "art-121", categoria := .regla_determinista, resumen := "Prórroga de funciones hasta reemplazo y subsistencia de responsabilidad hasta entrega formal de archivos, bienes y depósitos.", funcionesAsociadas := ["liberadoResponsabilidadCesadoArt121"] }
  , { unidadId := "art-122", categoria := .regla_determinista, resumen := "Causales de remoción (inhabilidad, nepotismo, segunda evaluación negativa) e impedimento de reingreso por evaluación negativa.", funcionesAsociadas := ["evaluacionesNegativasParaRemocionArt122", "procedeRemocionYReingresoArt122"] }
  , { unidadId := "art-123", categoria := .regla_determinista, resumen := "Sometimiento exclusivo a Constitución y ley, revisión solo por recursos y prohibición de injerencias incluso del CJ.", funcionesAsociadas := ["actuacionIndependenciaJudicialValidaArt123"] }
  , { unidadId := "art-124", categoria := .regla_determinista, resumen := "Revisión de cumplimiento de plazos por juez de recurso y prohibición de invadir competencia sancionadora del CJ.", funcionesAsociadas := ["controlSuperiorTramiteValidoArt124"] }
  , { unidadId := "art-125", categoria := .regla_determinista, resumen := "Sometimiento a procedimiento administrativo por violación de garantías de Arts. 75–77 CRE previa declaratoria o denuncia.", funcionesAsociadas := ["habilitaProcedimientoViolacionGarantiasArt125"] }
  , { unidadId := "art-126", categoria := .regla_determinista, resumen := "Deber semestral (primer mes de cada semestre: enero y julio) de remitir informe de vacíos y reformas legales.", funcionesAsociadas := ["mesInformePrimerSemestreArt126", "mesInformeSegundoSemestreArt126", "informeSemestralEnPlazoArt126"] }
  , { unidadId := "art-127", categoria := .regla_determinista, resumen := "Destitución de secretarios y servidores judiciales por demora injustificada o negligente al despachar o entregar expedientes.", funcionesAsociadas := ["correspondeDestitucionDemoraDespachoArt127"] }
  , { unidadId := "art-128", categoria := .regla_derrotable, resumen := "Prohibiciones específicas a juezas y jueces, incluyendo inhabilidad por parentesco hasta 4to grado de consanguinidad o 2do de afinidad.", funcionesAsociadas := ["maxGradoConsanguinidadInhabilArt128", "maxGradoAfinidadInhabilArt128", "juezInhabilitadoPorParentescoOProhibicionArt128"] }
  , { unidadId := "art-129", categoria := .regla_determinista, resumen := "Facultades y deberes genéricos de jueces, distinguiendo inhibición sin nulidad (territorio/fuero/grado) y nulidad con suspensión de prescripción (materia).", funcionesAsociadas := ["TipoIncompetenciaArt129", "efectoIncompetenciaArt129"] }
  , { unidadId := "art-130", categoria := .regla_mixta, resumen := "Deber de motivación bajo sanción de nulidad y comparecencia forzosa policial hasta 24h con multa de 2 SBU salvo fuerza mayor.", funcionesAsociadas := ["maxRetencionComparecenciaHorasArt130", "multaIncomparecenciaSBUArt130", "medidaComparecenciaForzosaValidaArt130", "resolucionMotivadaValidaArt130"] }
  , { unidadId := "art-131", categoria := .regla_derrotable, resumen := "Facultades correctivas: sanción de hasta 2 SBU a defensores privados inasistentes salvo fuerza mayor y apelación sin suspender la causa principal.", funcionesAsociadas := ["topeMultaDefensorAusenteSBUArt131", "sancionDefensorAusenteValidaArt131"] }
  , { unidadId := "art-132", categoria := .regla_mixta, resumen := "Multa compulsiva y progresiva diaria entre 1/5 y 1 SBU diaria, sin exceder en ningún caso 25 SBU acumuladas.", funcionesAsociadas := ["minMultaCompulsivaDiariaBpsArt132", "maxMultaCompulsivaDiariaBpsArt132", "topeAcumuladoCompulsivaSBUArt132", "calcularMultaDiariaCompulsivaCentavosArt132", "multaCompulsivaValidaArt132"] }
  , { unidadId := "art-133", categoria := .regla_derrotable, resumen := "Continuidad en el cargo de jueces y conjueces cesados hasta reemplazo legal, salvo excepciones de ley.", funcionesAsociadas := ["debeContinuarHastaReemplazoArt133"] }
  , { unidadId := "art-134", categoria := .regla_derrotable, resumen := "Requisitos generales y diferenciados para ser juez ordinario, de Corte Nacional/Provincial, conjuez o juez de paz.", funcionesAsociadas := ["CategoriaJudicaturaArt134", "cumpleRequisitosJuezArt134"] }
  , { unidadId := "art-135", categoria := .regla_determinista, resumen := "Exención absoluta de cargas militares, electorales y de servicio público, aun en estado de excepción.", funcionesAsociadas := ["exentoCargaServicioPublicoArt135"] }
  , { unidadId := "art-136", categoria := .regla_derrotable, resumen := "Estabilidad para carreras judiciales ingresadas por concurso y exclusión de cargos de período fijo.", funcionesAsociadas := ["RegimenPuestoJudicialArt136", "gozaDeEstabilidadArt136"] }
  , { unidadId := "art-137", categoria := .regla_determinista, resumen := "Carácter vinculante del concurso de méritos y oposición para Escuela Judicial y de las calificaciones para nombramiento.", funcionesAsociadas := ["provisionVacanteCarreraValidaArt137"] }
  , { unidadId := "art-138", categoria := .regla_determinista, resumen := "Fórmula sacramental obligatoria de encabezamiento en toda sentencia judicial.", funcionesAsociadas := ["formulaSentenciaValidaArt138"] }
  , { unidadId := "art-139", categoria := .regla_determinista, resumen := "Obligación de despacho dentro de términos legales y responsabilidad administrativa, civil y penal por abandono debido a incuria.", funcionesAsociadas := ["generaResponsabilidadAbandonoIncuriaArt139"] }
  , { unidadId := "art-140", categoria := .regla_derrotable, resumen := "Aplicación de oficio del derecho (iura novit curia) y congruencia salvo vulneración de derechos constitucionales o de DDHH.", funcionesAsociadas := ["aplicacionDerechoYCongruenciaValidaArt140"] }
  , { unidadId := "art-141", categoria := .regla_determinista, resumen := "Obligatoriedad de designar jueza o juez ponente en todo tribunal colegiado.", funcionesAsociadas := ["conformacionPonenteValidaArt141"] }
  , { unidadId := "art-142", categoria := .regla_determinista, resumen := "Competencia de ejecución de sentencias en primera instancia o por sorteo en primer nivel del domicilio tras 1ra instancia en corte superior.", funcionesAsociadas := ["juezEjecucionSentenciaValidoArt142"] }
  , { unidadId := "art-142-1", categoria := .regla_derrotable, resumen := "Fuerza de sentencia ejecutoriada del acta de mediación, limitando excepciones de ejecución solo a hechos posteriores.", funcionesAsociadas := ["excepcionEjecucionMediacionAdmisibleArt142_1"] }
  , { unidadId := "art-143", categoria := .regla_determinista, resumen := "Competencia de Sala Provincial especializada para homologar sentencias extranjeras y de primer nivel para ejecutarlas.", funcionesAsociadas := ["competenciaSentenciaExtranjeraValidaArt143"] }
  , { unidadId := "art-144", categoria := .regla_determinista, resumen := "Cumplimiento obligatorio de exhortos extranjeros de mero trámite por juezas y jueces nacionales.", funcionesAsociadas := ["debeCumplirExhortoExtranjeroArt144"] }
  , { unidadId := "art-145", categoria := .regla_determinista, resumen := "Facultad directa de inspección o reconocimiento fuera de territorio y deber de deprecar para demás diligencias.", funcionesAsociadas := ["diligenciaFueraDeTerritorioValidaArt145"] }
  , { unidadId := "art-146", categoria := .regla_determinista, resumen := "Irrecusabilidad e inexcusabilidad del juez deprecado o comisionado y prohibición de trabas dilatorias.", funcionesAsociadas := ["actuacionDeprecadoValidaArt146"] }
  , { unidadId := "art-147", categoria := .regla_derrotable, resumen := "Equivalencia probatoria de soportes electrónicos, pérdida de valor por alteración de autenticidad y reserva de solemnidad pública.", funcionesAsociadas := ["documentoElectronicoValidoArt147"] }
  , { unidadId := "art-147-1", categoria := .no_operativa, resumen := "Creación institucional del Sistema único de coordinación de audiencias y diligencias y habilitación reglamentaria al CJ.", funcionesAsociadas := [] }
  , { unidadId := "art-148", categoria := .regla_determinista, resumen := "Condena en daños y perjuicios por mala fe o temeridad acreditadas y derecho de repetición contra el defensor.", funcionesAsociadas := ["condenaMalaFeYRepeticionValidaArt148"] }
  , { unidadId := "art-149", categoria := .regla_determinista, resumen := "Término de despacho colegiado (90d + 1d por cada 100 fojas), llamamiento a conjueces en 2d y multa diaria de 1/10 RBU.", funcionesAsociadas := ["baseDespachoColegiadoDiasArt149", "fojasPorDiaAdicionalArt149", "plazoLlamamientoConjuecesDiasArt149", "multaConjuezPorDiaBpsArt149", "terminoMaximoDespachoColegiadoArt149", "calcularMultaConjuezDemoraCentavosArt149", "tramiteDespachoConjuecesValidoArt149"] }
  , { unidadId := "art-150", categoria := .definicion, resumen := "Definición legal de jurisdicción como potestad pública de juzgar y hacer ejecutar lo juzgado.", funcionesAsociadas := [] }
  , { unidadId := "art-151", categoria := .regla_derrotable, resumen := "Extensión territorial general de la jurisdicción ecuatoriana, derrotable por inmunidades de Derecho Internacional Público.", funcionesAsociadas := ["jurisdiccionTerritorialAplicableArt151"] }
  , { unidadId := "art-152", categoria := .regla_determinista, resumen := "Nacimiento de la jurisdicción por nombramiento, inicio efectivo por posesión y continuidad hasta ejercicio del sucesor.", funcionesAsociadas := ["ejercicioJurisdiccionActivoArt152"] }
  , { unidadId := "art-153", categoria := .regla_derrotable, resumen := "Causales de suspensión de jurisdicción, suspensión salarial en llamamiento a juicio o pérdida de derechos políticos y restitución por inocencia.", funcionesAsociadas := ["CausalSuspensionJurisdiccionArt153", "estadoJurisdiccionYSueldoArt153"] }
  , { unidadId := "art-154", categoria := .regla_determinista, resumen := "Causales taxativas de pérdida definitiva de la jurisdicción judicial.", funcionesAsociadas := ["CausalPerdidaJurisdiccionArt154", "pierdeJurisdiccionDefinitivamenteArt154"] }
  , { unidadId := "art-155", categoria := .definicion, resumen := "Definición de la división territorial de cortes, tribunales, juzgados y juzgados de paz.", funcionesAsociadas := ["NivelTerritorialOrganoArt155"] }
  , { unidadId := "art-156", categoria := .definicion, resumen := "Definición conceptual de competencia en razón de persona, territorio, materia y grado.", funcionesAsociadas := [] }
  , { unidadId := "art-157", categoria := .regla_derrotable, resumen := "Determinación legal de la competencia, modificación excepcional por el CJ previo estudio técnico y revisión territorial cada 4 años.", funcionesAsociadas := ["periodoRevisionTerritorialAniosArt157", "revisionTerritorialOExcepcionValidaArt157"] }
  , { unidadId := "art-158", categoria := .regla_derrotable, resumen := "Prohibición de delegar la competencia salvo deprecatorio, comisión o exhorto territorial.", funcionesAsociadas := ["delegacionOComisionValidaArt158"] }
  , { unidadId := "art-159", categoria := .regla_determinista, resumen := "Exclusión por prevención entre juezas y jueces de igual clase y sección territorial.", funcionesAsociadas := ["excluyePorPrevencionArt159"] }
  , { unidadId := "art-160", categoria := .regla_determinista, resumen := "Modos de prevención (sorteo o fecha de presentación) y archivo con sanción ante presentación múltiple fraudulenta.", funcionesAsociadas := ["prevencionYSorteoMultipleValidoArt160"] }
  , { unidadId := "art-160-1", categoria := .regla_determinista, resumen := "Sorteo obligatorio de juzgadores en cuerpos pluripersonales con más de 3 miembros.", funcionesAsociadas := ["umbralMiembrosSorteoArt160_1", "requiereSorteoConformacionTribunalArt160_1"] }
  , { unidadId := "art-161", categoria := .definicion, resumen := "Definición y operatividad de la subrogación por juezas o jueces de la sección territorial más inmediata.", funcionesAsociadas := ["procedeSubrogacionTerritorialArt161"] }
  , { unidadId := "art-162", categoria := .regla_determinista, resumen := "Prórroga expresa o tácita de competencia territorial y prohibición absoluta de prórroga en razón de la materia.", funcionesAsociadas := ["prorrogaCompetenciaValidaArt162"] }
  , { unidadId := "art-163", categoria := .regla_derrotable, resumen := "Reglas generales de competencia, perpetuatio iurisdictionis, tránsito de leyes procesales e incidentes posteriores de alimentos.", funcionesAsociadas := ["competenciaReglaGeneralValidaArt163"] }
  , { unidadId := "art-164", categoria := .regla_derrotable, resumen := "Causales de suspensión de competencia por recurso suspensivo o conflicto de competencia salvo prórroga.", funcionesAsociadas := ["competenciaSuspendidaArt164"] }
  , { unidadId := "art-165", categoria := .regla_determinista, resumen := "Pérdida de competencia en una causa por declaratoria ejecutoriada, excusa/recusación admitida o ejecución total.", funcionesAsociadas := ["pierdeCompetenciaEnCausaArt165"] }
  , { unidadId := "art-166", categoria := .regla_determinista, resumen := "Derecho del demandado al fuero de su domicilio y facultad de declinar o prorrogar competencia.", funcionesAsociadas := ["demandaAnteDomicilioOProrrogaArt166"] }
  , { unidadId := "art-167", categoria := .regla_derrotable, resumen := "Regla general territorial del domicilio del demandado y habilitación nacional en fuero internacional tras rechazo territorial extranjero.", funcionesAsociadas := ["competenciaDomicilioYInternacionalArt167"] }
  , { unidadId := "art-168", categoria := .regla_determinista, resumen := "Reglas de concurso de fueros: mayor grado, arrastre por fuero personal y prevalencia del fuero común ante duda de materia.", funcionesAsociadas := ["prevaleceFueroComunEnDudaArt168"] }
  , { unidadId := "art-169", categoria := .regla_derrotable, resumen := "Subsistencia del fuero personal para actos del cargo tras cesación y prohibición a juzgados de dictar medidas cautelares contra aforados.", funcionesAsociadas := ["mantieneFueroYProhibicionMC_Art169"] }
  , { unidadId := "art-170", categoria := .definicion, resumen := "Catálogo de órganos jurisdiccionales: jueces de paz, tribunales y juzgados, cortes provinciales y Corte Nacional.", funcionesAsociadas := ["OrganoJurisdiccionalArt170"] }
  , { unidadId := "art-171", categoria := .regla_determinista, resumen := "Asignación plural de dos o más jueces a una unidad judicial con equipo auxiliar compartido.", funcionesAsociadas := ["minJuecesUnidadPluralArt171", "esUnidadJudicialPluralArt171"] }
  , { unidadId := "art-172", categoria := .regla_determinista, resumen := "Sede de la Corte Nacional de Justicia en Quito y jurisdicción nacional.", funcionesAsociadas := ["sedeYJurisdiccionCNJ_ValidaArt172"] }
  , { unidadId := "art-173", categoria := .regla_determinista, resumen := "Integración de la CNJ por 21 jueces, período de 9 años sin reelección y renovación por tercios de 7 jueces cada 3 años.", funcionesAsociadas := ["totalJuecesCNJ_Art173", "periodoJuezCNJ_AniosArt173", "cadaRenovacionTerciosAniosArt173", "juecesPorTercioCNJ_Art173", "composicionYRenovacionCNJ_ValidaArt173"] }
  , { unidadId := "art-173-1", categoria := .regla_derrotable, resumen := "Reemplazo por conjuez mejor puntuado y habilitación concursal si el reemplazo no excedió 6 años (2/3 de 9 años).", funcionesAsociadas := ["topeReemplazoElegibleAniosArt173_1", "conjuezReemplazoElegibleConcursoArt173_1"] }
  , { unidadId := "art-173-2", categoria := .regla_determinista, resumen := "Cesación de jueces y conjueces de la CNJ por el CJ con veeduría ciudadana ante incapacidad permanente o causales del Art. 109.", funcionesAsociadas := ["cesacionJuezCNJ_PorCJ_ValidaArt173_2"] }
  , { unidadId := "art-174", categoria := .regla_determinista, resumen := "Llamamiento por sorteo a conjuez por Presidencia de la CNJ ante ausencia o impedimento de titular.", funcionesAsociadas := ["reemplazoAusenciaCNJ_ValidoArt174"] }
  , { unidadId := "art-175", categoria := .regla_determinista, resumen := "Requisitos para jueza o juez de la CNJ, incluyendo mínimo 10 años de ejercicio, judicatura o docencia universitaria.", funcionesAsociadas := ["minExperienciaJuezCNJ_AniosArt175", "cumpleRequisitosJuezCNJ_Art175"] }
  , { unidadId := "art-176", categoria := .no_operativa, resumen := "Directriz administrativa de convocatoria anticipada de concursos de renovación para transición oportuna.", funcionesAsociadas := [] }
  , { unidadId := "art-177", categoria := .regla_determinista, resumen := "Criterios de designación de jueces CNJ: postulación personal, comité no vinculante, impugnación y audiencias separadas.", funcionesAsociadas := ["procedimientoDesignacionCNJ_ValidoArt177"] }
  , { unidadId := "art-178", categoria := .definicion, resumen := "Estructura orgánica interna de la Corte Nacional de Justicia.", funcionesAsociadas := ["OrganoInternoCNJ_Art178"] }
  , { unidadId := "art-179", categoria := .regla_determinista, resumen := "Quórum del Pleno CNJ de al menos 12 jueces para instalación y decisión y regla de segunda votación.", funcionesAsociadas := ["ResultadoVotacionPlenoArt179", "quorumPlenoCNJ_Art179", "evaluarVotacionPlenoCNJ_Art179"] }
  , { unidadId := "art-180", categoria := .regla_determinista, resumen := "Atribuciones del Pleno de la CNJ, incluida la concesión de licencias entre 9 y 60 días.", funcionesAsociadas := ["minLicenciaPlenoDiasArt180", "maxLicenciaPlenoDiasArt180", "licenciaPlenoCNJ_ValidaArt180"] }
  , { unidadId := "art-181", categoria := .regla_determinista, resumen := "Juzgamiento penal de miembros de la Corte Constitucional por Pleno CNJ con mayoría de 2/3 previa acusación fiscal.", funcionesAsociadas := ["condenaMiembroCC_ValidaArt181"] }
  , { unidadId := "art-182", categoria := .regla_derrotable, resumen := "Precedentes jurisprudenciales por triple reiteración (60 días para Pleno) y cambio de criterio por unanimidad de Sala.", funcionesAsociadas := ["fallosTripleReiteracionArt182", "plazoDeliberacionPrecedenteDiasArt182", "configuraJurisprudenciaObligatoriaArt182", "cambioCriterioJurisprudencialValidoArt182"] }
  , { unidadId := "art-183", categoria := .regla_determinista, resumen := "Seis Salas Especializadas de la CNJ, mínimo 3 jueces por Sala y Presidente de Sala anual sin reelección inmediata.", funcionesAsociadas := ["SalaEspecializadaCNJ_Art183", "minJuecesPorSalaCNJ_Art183", "minSalasPresidenteCNJ_Art183", "periodoPresidenteSalaAniosArt183", "conformacionSalaYPresidenciaValidaArt183"] }
  , { unidadId := "art-184", categoria := .no_operativa, resumen := "Cláusula general remisoria sobre conocimiento de casación y revisión por las salas especializadas.", funcionesAsociadas := [] }
  , { unidadId := "art-185", categoria := .regla_determinista, resumen := "Competencias materiales de las Salas de lo Contencioso Administrativo y de lo Contencioso Tributario.", funcionesAsociadas := ["AsuntoContenciosoCNJ_Art185", "salaCompetenteAdminTribArt185"] }
  , { unidadId := "art-186", categoria := .regla_determinista, resumen := "Competencias materiales y fuero de la Sala Especializada de lo Penal, Penal Militar, Penal Policial y Tránsito.", funcionesAsociadas := ["esCompetenciaSalaPenalArt186"] }
  , { unidadId := "art-189", categoria := .regla_determinista, resumen := "Competencias de la Sala de Familia, Niñez, Adolescencia y Adolescentes Infractores.", funcionesAsociadas := ["esCompetenciaSalaFamiliaArt189"] }
  , { unidadId := "art-190", categoria := .regla_determinista, resumen := "Competencias de la Sala de lo Civil y Mercantil, incluidas controversias civiles contra el Presidente de la República.", funcionesAsociadas := ["esCompetenciaSalaCivilArt190"] }
  , { unidadId := "art-191", categoria := .regla_determinista, resumen := "Competencias de la Sala Laboral en casación individual y ejecución de convenios colectivos.", funcionesAsociadas := ["esCompetenciaSalaLaboralArt191"] }
  , { unidadId := "art-192", categoria := .regla_derrotable, resumen := "Fuero penal de acción pública ante CNJ (1 juez en instrucción, 3 en apelación/juicio/casación/revisión) y exclusión de violencia intrafamiliar.", funcionesAsociadas := ["EtapaPenalFueroCNJ_Art192", "juecesInstruccionFueroArt192", "juecesTribunalFueroArt192", "conformacionFueroPenalCNJ_ValidaArt192"] }
  , { unidadId := "art-193", categoria := .regla_determinista, resumen := "Extensión del fuero de CNJ a delitos cometidos en territorio extranjero por funcionarios aforados.", funcionesAsociadas := ["aplicaFueroExtranjeroArt193"] }
  , { unidadId := "art-194", categoria := .regla_derrotable, resumen := "Fuero de CNJ en acción privada y colusorios (1 juez 1ra instancia, 3 apelación, 3 otros en casación) sin fuero en violencia intrafamiliar.", funcionesAsociadas := ["juecesPrimeraInstanciaPrivadaArt194", "juecesTribunalPrivadaArt194", "conformacionAccionPrivadaYColusoriaArt194"] }
  , { unidadId := "art-195", categoria := .regla_determinista, resumen := "Fuero ante sala especializada para embajadores/agentes extranjeros y Jefe de Estado en asuntos no penales.", funcionesAsociadas := ["juecesTribunalDiplomaticoArt195", "tramiteFueroDiplomaticoOJefeEstadoValidoArt195"] }
  , { unidadId := "art-196", categoria := .regla_determinista, resumen := "Publicidad obligatoria de sorteos practicados por la Presidenta o Presidente de cada sala especializada.", funcionesAsociadas := ["sorteoSalaValidoArt196"] }
  , { unidadId := "art-197", categoria := .regla_determinista, resumen := "Publicación obligatoria en el Registro Oficial de todas las sentencias de casación y revisión de la CNJ.", funcionesAsociadas := ["requierePublicacionRO_SentenciaArt197"] }
  , { unidadId := "art-198", categoria := .regla_determinista, resumen := "Elección del Presidente de la CNJ dentro de la primera quincena (15 días) por 3 años y reglas de subrogación/reemplazo.", funcionesAsociadas := ["plazoEleccionPresidenteCNJ_DiasArt198", "periodoPresidenteCNJ_AniosArt198", "eleccionPresidenteCNJ_ValidaArt198"] }
  , { unidadId := "art-199", categoria := .regla_determinista, resumen := "Atribuciones del Presidente de la CNJ, incluyendo licencias hasta por 8 días a jueces y servidores.", funcionesAsociadas := ["topeLicenciaPresidenteCNJ_DiasArt199", "licenciaPresidenteCNJ_ValidaArt199"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_cofj_b2_tope_suspension_30_dias_art105 :
    ∀ (d : Dias), d.valor > 30 →
      sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ d = false := by
  intro d hd
  unfold sancionDisciplinariaValidaArt105 topeSuspensionDiasArt105
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_cofj_b2_prohibido_oficio_error_inexcusable_art113 :
    puedeIniciarDeOficioArt113 true = false := by
  rfl

theorem thm_cofj_b2_prescripcion_interrupcion_definitiva_art106 :
    ∀ (g : GravedadPrescripcionArt106) (d : Dias) (a0 aInt : Anios),
      aInt.valor > 1 →
      accionDisciplinariaPrescritaArt106 g d a0 true aInt = true := by
  intro g d a0 aInt ha
  unfold accionDisciplinariaPrescritaArt106 maxInterrupcionProcesoAniosArt106
  cases g <;> simp <;> omega

theorem thm_cofj_b2_max_una_sancion_por_resolucion_art117 :
    ∀ (m n : Nat) (comp rem : Bool),
      n > 1 → resolucionFinalSumarioValidaArt117 m n comp rem = false := by
  intro m n comp rem hn
  unfold resolucionFinalSumarioValidaArt117 numeroMaximoSancionesPorResolucionArt117
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
  left
  omega

theorem thm_cofj_b2_retencion_comparecencia_max_24h_art130 :
    ∀ (h : Horas) (cf : Bool) (m : SBU),
      h.valor > 24 → medidaComparecenciaForzosaValidaArt130 h cf m = false := by
  intro h cf m hh
  unfold medidaComparecenciaForzosaValidaArt130 maxRetencionComparecenciaHorasArt130
  simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  left
  omega

theorem thm_cofj_b2_multa_compulsiva_nunca_excede_25_sbu_art132 :
    ∀ (sbu : CentavosUSD) (bps : PuntosBase) (d : Dias),
      sbu.valor > 0 →
      (calcularMultaDiariaCompulsivaCentavosArt132 sbu bps).valor * d.valor > sbu.valor * 25 →
      multaCompulsivaValidaArt132 sbu bps d = false := by
  intro sbu bps d _ hgt
  unfold multaCompulsivaValidaArt132 topeAcumuladoCompulsivaSBUArt132
  simp only [decide_eq_false_iff_not, Bool.and_eq_true, decide_eq_true_eq]
  omega

theorem thm_cofj_b2_termino_despacho_monotono_fojas_art149 :
    ∀ (f1 f2 : Nat),
      f1 ≤ f2 →
      (terminoMaximoDespachoColegiadoArt149 f1).valor ≤
      (terminoMaximoDespachoColegiadoArt149 f2).valor := by
  intro f1 f2 hle
  unfold terminoMaximoDespachoColegiadoArt149 baseDespachoColegiadoDiasArt149 fojasPorDiaAdicionalArt149
  exact Nat.add_le_add_left (Nat.div_le_div_right hle) 90

theorem thm_cofj_b2_materia_nunca_prorrogable_art162 :
    ∀ (et : Bool), prorrogaCompetenciaValidaArt162 false et = false := by
  intro et
  rfl

theorem thm_cofj_b2_quorum_pleno_cnj_12_art179 :
    ∀ (p v : Nat) (seg : Bool),
      p < 12 → evaluarVotacionPlenoCNJ_Art179 p v seg = .denegada := by
  intro p v seg hp
  unfold evaluarVotacionPlenoCNJ_Art179 quorumPlenoCNJ_Art179
  simp [hp]

theorem thm_cofj_b2_violencia_intrafamiliar_sin_fuero_art192 :
    ∀ (e : EtapaPenalFueroCNJ_Art192) (j : Nat) (rev fg sub : Bool),
      conformacionFueroPenalCNJ_ValidaArt192 e j true rev fg sub = false := by
  intro e j rev fg sub
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    conductaProhibidaServidorArt103 .dobleCargoPublico = true ∧
    conductaProhibidaServidorArt103 .docenciaUniversitariaFueraHorario = false ∧
    conductaProhibidaServidorArt103 .desempenoNormalConformeLey = false ∧
    reunionConParteValidaArt103 true ⟨47⟩ = false ∧
    reunionConParteValidaArt103 true ⟨48⟩ = true ∧
    reunionConParteValidaArt103 true ⟨49⟩ = true ∧
    tramiteConcurrenciaResponsabilidadesArt104 true true true = true ∧
    tramiteConcurrenciaResponsabilidadesArt104 true false true = false ∧
    calcularTopeMultaRemuneracionArt105 ⟨10000⟩ = ⟨1000⟩ ∧
    sancionDisciplinariaValidaArt105 .amonestacionEscrita ⟨0⟩ ⟨0⟩ = true ∧
    sancionDisciplinariaValidaArt105 .destitucion ⟨0⟩ ⟨0⟩ = true ∧
    sancionDisciplinariaValidaArt105 .sancionPecuniaria ⟨0⟩ ⟨0⟩ = false ∧
    sancionDisciplinariaValidaArt105 .sancionPecuniaria ⟨1⟩ ⟨0⟩ = true ∧
    sancionDisciplinariaValidaArt105 .sancionPecuniaria ⟨999⟩ ⟨0⟩ = true ∧
    sancionDisciplinariaValidaArt105 .sancionPecuniaria ⟨1000⟩ ⟨0⟩ = true ∧
    sancionDisciplinariaValidaArt105 .sancionPecuniaria ⟨1001⟩ ⟨0⟩ = false ∧
    sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ ⟨0⟩ = false ∧
    sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ ⟨1⟩ = true ∧
    sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ ⟨29⟩ = true ∧
    sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ ⟨30⟩ = true ∧
    sancionDisciplinariaValidaArt105 .suspensionSinGoce ⟨0⟩ ⟨31⟩ = false := by
  decide

example :
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨29⟩ ⟨0⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨30⟩ ⟨0⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨31⟩ ⟨0⟩ false ⟨0⟩ = true ∧
    accionDisciplinariaPrescritaArt106 .suspensionFunciones ⟨59⟩ ⟨0⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .suspensionFunciones ⟨60⟩ ⟨0⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .suspensionFunciones ⟨61⟩ ⟨0⟩ false ⟨0⟩ = true ∧
    accionDisciplinariaPrescritaArt106 .destitucionSimple ⟨0⟩ ⟨0⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .destitucionSimple ⟨0⟩ ⟨1⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .destitucionSimple ⟨0⟩ ⟨2⟩ false ⟨0⟩ = true ∧
    accionDisciplinariaPrescritaArt106 .destitucionVinculadaADelito ⟨0⟩ ⟨4⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .destitucionVinculadaADelito ⟨0⟩ ⟨5⟩ false ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .destitucionVinculadaADelito ⟨0⟩ ⟨6⟩ false ⟨0⟩ = true ∧
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨10⟩ ⟨0⟩ true ⟨0⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨10⟩ ⟨0⟩ true ⟨1⟩ = false ∧
    accionDisciplinariaPrescritaArt106 .leveAmonestacionOPecuniaria ⟨10⟩ ⟨0⟩ true ⟨2⟩ = true := by
  decide

example :
    procedimientoErrorInexcusableValidoArt109_1 true true true = true ∧
    procedimientoErrorInexcusableValidoArt109_1 false true true = false ∧
    organoCompetenteDeclaratoriaArt109_2 .juezOConjuezCNJ = .plenoCNJ ∧
    organoCompetenteDeclaratoriaArt109_2 .garantiaJurisdiccionalUltimaInstancia = .corteConstitucional ∧
    tramiteDenunciaArt109_2 true true false = true ∧
    tramiteDenunciaArt109_2 true false false = false ∧
    declaratoriaErrorInexcusableCumpleParametrosArt109_3 true true true true true = true ∧
    declaratoriaErrorInexcusableCumpleParametrosArt109_3 true false true true true = false ∧
    requiereActoEjecutoriadoErrorInexcusableArt109_3 = false ∧
    resolucionCJ_Art109_4_Completa true true true true true true false = true ∧
    resolucionCJ_Art109_4_Completa true true true true true true true = false ∧
    exentoResponsabilidadDisciplinariaArt111 true false = true ∧
    exentoResponsabilidadDisciplinariaArt111 false false = false ∧
    sancionConcurrenciaFaltasArt112 3 true 3 true = true ∧
    sancionConcurrenciaFaltasArt112 3 true 3 false = false ∧
    efectosEjecucionSancionArt112_1 true true true = true ∧
    efectosEjecucionSancionArt112_1 true true false = false ∧
    denunciaDisciplinariaAdmisibleArt113 true true true true true false false = true ∧
    denunciaDisciplinariaAdmisibleArt113 true true true true true true false = false ∧
    puedeIniciarDeOficioArt113 false = true ∧
    puedeIniciarDeOficioArt113 true = false := by
  decide

example :
    autoridadCompetenteSumarioArt114 .servidorGeneralOProvincia = .directorProvincialOUnidadDesignada ∧
    autoridadCompetenteSumarioArt114 .juezOConjuezCNJ = .plenoConsejoJudicatura ∧
    procedeAudienciaPublicaSumarioArt114_1 true true = true ∧
    procedeAudienciaPublicaSumarioArt114_1 true false = false ∧
    debeInadmitirDenunciaArt115 true false false = false ∧
    debeInadmitirDenunciaArt115 true false true = true ∧
    garantiasSumarioCumplidasArt116 true true = true ∧
    garantiasSumarioCumplidasArt116 true false = false ∧
    resolucionFinalSumarioValidaArt117 0 1 true false = false ∧
    resolucionFinalSumarioValidaArt117 1 0 true false = true ∧
    resolucionFinalSumarioValidaArt117 1 1 true false = true ∧
    resolucionFinalSumarioValidaArt117 1 2 true false = false ∧
    resolucionFinalSumarioValidaArt117 2 1 true false = false ∧
    multaDenunciaMaliciosaValidaArt118 true true ⟨0⟩ = false ∧
    multaDenunciaMaliciosaValidaArt118 true true ⟨1⟩ = true ∧
    multaDenunciaMaliciosaValidaArt118 true true ⟨2⟩ = true ∧
    multaDenunciaMaliciosaValidaArt118 true true ⟨3⟩ = true ∧
    multaDenunciaMaliciosaValidaArt118 true true ⟨4⟩ = false ∧
    recursoAdministrativoSumarioValidoArt119 false ⟨2⟩ = true ∧
    recursoAdministrativoSumarioValidoArt119 false ⟨3⟩ = true ∧
    recursoAdministrativoSumarioValidoArt119 false ⟨4⟩ = false ∧
    recursoAdministrativoSumarioValidoArt119 true ⟨1⟩ = false := by
  decide

example :
    cesacionDefinitivaValidaArt120 .cargoEleccionPopular true ⟨5⟩ = false ∧
    cesacionDefinitivaValidaArt120 .cargoEleccionPopular true ⟨6⟩ = true ∧
    cesacionDefinitivaValidaArt120 .cargoEleccionPopular true ⟨7⟩ = true ∧
    liberadoResponsabilidadCesadoArt121 true = true ∧
    liberadoResponsabilidadCesadoArt121 false = false ∧
    procedeRemocionYReingresoArt122 0 0 1 false true = (false, true) ∧
    procedeRemocionYReingresoArt122 0 0 2 false true = (true, true) ∧
    procedeRemocionYReingresoArt122 0 0 3 true true = (true, false) ∧
    procedeRemocionYReingresoArt122 1 0 0 false true = (true, true) ∧
    procedeRemocionYReingresoArt122 0 1 0 false true = (true, true) ∧
    actuacionIndependenciaJudicialValidaArt123 true true true = true ∧
    actuacionIndependenciaJudicialValidaArt123 true true false = false ∧
    controlSuperiorTramiteValidoArt124 true true false = true ∧
    controlSuperiorTramiteValidoArt124 true true true = false ∧
    habilitaProcedimientoViolacionGarantiasArt125 true true false false = true ∧
    habilitaProcedimientoViolacionGarantiasArt125 true false false false = false ∧
    informeSemestralEnPlazoArt126 0 true = false ∧
    informeSemestralEnPlazoArt126 1 true = true ∧
    informeSemestralEnPlazoArt126 2 true = false ∧
    informeSemestralEnPlazoArt126 6 true = false ∧
    informeSemestralEnPlazoArt126 7 true = true ∧
    informeSemestralEnPlazoArt126 8 true = false ∧
    correspondeDestitucionDemoraDespachoArt127 true true = true ∧
    correspondeDestitucionDemoraDespachoArt127 false true = false := by
  decide

example :
    juezInhabilitadoPorParentescoOProhibicionArt128 3 0 false false false = true ∧
    juezInhabilitadoPorParentescoOProhibicionArt128 4 0 false false false = true ∧
    juezInhabilitadoPorParentescoOProhibicionArt128 5 0 false false false = false ∧
    juezInhabilitadoPorParentescoOProhibicionArt128 0 1 false false false = true ∧
    juezInhabilitadoPorParentescoOProhibicionArt128 0 2 false false false = true ∧
    juezInhabilitadoPorParentescoOProhibicionArt128 0 3 false false false = false ∧
    efectoIncompetenciaArt129 .fueroPersonalTerritorioOGrado = (false, false) ∧
    efectoIncompetenciaArt129 .materia = (true, true) ∧
    medidaComparecenciaForzosaValidaArt130 ⟨0⟩ false ⟨2⟩ = false ∧
    medidaComparecenciaForzosaValidaArt130 ⟨1⟩ false ⟨2⟩ = true ∧
    medidaComparecenciaForzosaValidaArt130 ⟨23⟩ false ⟨2⟩ = true ∧
    medidaComparecenciaForzosaValidaArt130 ⟨24⟩ false ⟨2⟩ = true ∧
    medidaComparecenciaForzosaValidaArt130 ⟨25⟩ false ⟨2⟩ = false ∧
    medidaComparecenciaForzosaValidaArt130 ⟨12⟩ false ⟨1⟩ = false ∧
    medidaComparecenciaForzosaValidaArt130 ⟨12⟩ false ⟨3⟩ = false ∧
    medidaComparecenciaForzosaValidaArt130 ⟨12⟩ true ⟨0⟩ = true ∧
    resolucionMotivadaValidaArt130 true true = true ∧
    sancionDefensorAusenteValidaArt131 false ⟨0⟩ false = false ∧
    sancionDefensorAusenteValidaArt131 false ⟨1⟩ false = true ∧
    sancionDefensorAusenteValidaArt131 false ⟨2⟩ false = true ∧
    sancionDefensorAusenteValidaArt131 false ⟨3⟩ false = false := by
  decide

example :
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨1999⟩ ⟨1⟩ = false ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨2000⟩ ⟨1⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨2001⟩ ⟨1⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨9999⟩ ⟨1⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨10000⟩ ⟨1⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨10001⟩ ⟨1⟩ = false ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨10000⟩ ⟨24⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨10000⟩ ⟨25⟩ = true ∧
    multaCompulsivaValidaArt132 ⟨10000⟩ ⟨10000⟩ ⟨26⟩ = false ∧
    debeContinuarHastaReemplazoArt133 false false = true ∧
    debeContinuarHastaReemplazoArt133 true false = false ∧
    cumpleRequisitosJuezArt134 .juezDePaz true false false true true false = true ∧
    cumpleRequisitosJuezArt134 .juezEspecializadoPrimerNivelOTribunal true true false false false false = false ∧
    exentoCargaServicioPublicoArt135 true = true ∧
    gozaDeEstabilidadArt136 .carreraJudicialConConcurso = true ∧
    gozaDeEstabilidadArt136 .vocalCJ_OJuezCNJ = false ∧
    provisionVacanteCarreraValidaArt137 true true true = true ∧
    formulaSentenciaValidaArt138 true = true ∧
    generaResponsabilidadAbandonoIncuriaArt139 true true = true ∧
    aplicacionDerechoYCongruenciaValidaArt140 true true true = true ∧
    aplicacionDerechoYCongruenciaValidaArt140 true true false = false ∧
    conformacionPonenteValidaArt141 true true = true := by
  decide

example :
    juezEjecucionSentenciaValidoArt142 true true true true = true ∧
    juezEjecucionSentenciaValidoArt142 true true true false = false ∧
    excepcionEjecucionMediacionAdmisibleArt142_1 true = true ∧
    excepcionEjecucionMediacionAdmisibleArt142_1 false = false ∧
    competenciaSentenciaExtranjeraValidaArt143 true true = true ∧
    debeCumplirExhortoExtranjeroArt144 true = true ∧
    diligenciaFueraDeTerritorioValidaArt145 false true = true ∧
    diligenciaFueraDeTerritorioValidaArt145 false false = false ∧
    actuacionDeprecadoValidaArt146 false true = true ∧
    actuacionDeprecadoValidaArt146 true true = false ∧
    documentoElectronicoValidoArt147 true false false = true ∧
    documentoElectronicoValidoArt147 true false true = false ∧
    condenaMalaFeYRepeticionValidaArt148 true false true = true ∧
    terminoMaximoDespachoColegiadoArt149 99 = ⟨90⟩ ∧
    terminoMaximoDespachoColegiadoArt149 100 = ⟨91⟩ ∧
    terminoMaximoDespachoColegiadoArt149 101 = ⟨91⟩ ∧
    calcularMultaConjuezDemoraCentavosArt149 ⟨10000⟩ ⟨2⟩ = ⟨2000⟩ ∧
    tramiteDespachoConjuecesValidoArt149 ⟨1⟩ true false = true ∧
    tramiteDespachoConjuecesValidoArt149 ⟨2⟩ true false = true ∧
    tramiteDespachoConjuecesValidoArt149 ⟨3⟩ true false = false := by
  decide

example :
    jurisdiccionTerritorialAplicableArt151 true false = true ∧
    jurisdiccionTerritorialAplicableArt151 true true = false ∧
    ejercicioJurisdiccionActivoArt152 true true false = true ∧
    ejercicioJurisdiccionActivoArt152 true true true = false ∧
    estadoJurisdiccionYSueldoArt153 .llamamientoJuicioPenalPenaPrivativa false true = (true, true) ∧
    estadoJurisdiccionYSueldoArt153 .llamamientoJuicioPenalPenaPrivativa false false = (false, false) ∧
    pierdeJurisdiccionDefinitivamenteArt154 .renunciaAceptada = true ∧
    revisionTerritorialOExcepcionValidaArt157 ⟨3⟩ false false = true ∧
    revisionTerritorialOExcepcionValidaArt157 ⟨4⟩ false false = true ∧
    revisionTerritorialOExcepcionValidaArt157 ⟨5⟩ false false = false ∧
    delegacionOComisionValidaArt158 false true = true ∧
    delegacionOComisionValidaArt158 true true = false ∧
    excluyePorPrevencionArt159 true true = true ∧
    prevencionYSorteoMultipleValidoArt160 true true true true = true ∧
    requiereSorteoConformacionTribunalArt160_1 2 = false ∧
    requiereSorteoConformacionTribunalArt160_1 3 = false ∧
    requiereSorteoConformacionTribunalArt160_1 4 = true ∧
    procedeSubrogacionTerritorialArt161 true true = true ∧
    prorrogaCompetenciaValidaArt162 true true = true ∧
    prorrogaCompetenciaValidaArt162 false true = false := by
  decide

example :
    competenciaReglaGeneralValidaArt163 false false false = true ∧
    competenciaReglaGeneralValidaArt163 true false false = false ∧
    competenciaSuspendidaArt164 false true false = true ∧
    competenciaSuspendidaArt164 false true true = false ∧
    pierdeCompetenciaEnCausaArt165 false true false = true ∧
    demandaAnteDomicilioOProrrogaArt166 true false = true ∧
    competenciaDomicilioYInternacionalArt167 false true false = true ∧
    competenciaDomicilioYInternacionalArt167 true true false = false ∧
    prevaleceFueroComunEnDudaArt168 true false = true ∧
    mantieneFueroYProhibicionMC_Art169 true false true = (true, false) ∧
    esUnidadJudicialPluralArt171 1 true = false ∧
    esUnidadJudicialPluralArt171 2 true = true ∧
    esUnidadJudicialPluralArt171 3 true = true ∧
    sedeYJurisdiccionCNJ_ValidaArt172 true true = true ∧
    composicionYRenovacionCNJ_ValidaArt173 20 7 ⟨9⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 7 ⟨9⟩ ⟨3⟩ false = true ∧
    composicionYRenovacionCNJ_ValidaArt173 22 7 ⟨9⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 6 ⟨9⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 8 ⟨9⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 7 ⟨8⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 7 ⟨10⟩ ⟨3⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 7 ⟨9⟩ ⟨2⟩ false = false ∧
    composicionYRenovacionCNJ_ValidaArt173 21 7 ⟨9⟩ ⟨4⟩ false = false := by
  decide

example :
    conjuezReemplazoElegibleConcursoArt173_1 ⟨5⟩ true = true ∧
    conjuezReemplazoElegibleConcursoArt173_1 ⟨6⟩ true = true ∧
    conjuezReemplazoElegibleConcursoArt173_1 ⟨7⟩ true = false ∧
    cesacionJuezCNJ_PorCJ_ValidaArt173_2 true true true false = true ∧
    reemplazoAusenciaCNJ_ValidoArt174 true true = true ∧
    cumpleRequisitosJuezCNJ_Art175 true true ⟨9⟩ = false ∧
    cumpleRequisitosJuezCNJ_Art175 true true ⟨10⟩ = true ∧
    cumpleRequisitosJuezCNJ_Art175 true true ⟨11⟩ = true ∧
    procedimientoDesignacionCNJ_ValidoArt177 true false true false = true ∧
    evaluarVotacionPlenoCNJ_Art179 11 11 false = .denegada ∧
    evaluarVotacionPlenoCNJ_Art179 12 11 false = .nuevaVotacionSiguienteSesion ∧
    evaluarVotacionPlenoCNJ_Art179 12 11 true = .denegada ∧
    evaluarVotacionPlenoCNJ_Art179 12 12 false = .aprobada ∧
    evaluarVotacionPlenoCNJ_Art179 13 13 false = .aprobada ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨8⟩ = false ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨9⟩ = true ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨10⟩ = true ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨59⟩ = true ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨60⟩ = true ∧
    licenciaPlenoCNJ_ValidaArt180 ⟨61⟩ = false ∧
    condenaMiembroCC_ValidaArt181 true 13 21 = false ∧
    condenaMiembroCC_ValidaArt181 true 14 21 = true ∧
    condenaMiembroCC_ValidaArt181 true 15 21 = true := by
  decide

example :
    configuraJurisprudenciaObligatoriaArt182 2 true ⟨0⟩ = false ∧
    configuraJurisprudenciaObligatoriaArt182 3 true ⟨0⟩ = true ∧
    configuraJurisprudenciaObligatoriaArt182 4 true ⟨0⟩ = true ∧
    configuraJurisprudenciaObligatoriaArt182 3 false ⟨59⟩ = false ∧
    configuraJurisprudenciaObligatoriaArt182 3 false ⟨60⟩ = false ∧
    configuraJurisprudenciaObligatoriaArt182 3 false ⟨61⟩ = true ∧
    cambioCriterioJurisprudencialValidoArt182 true true true = true ∧
    conformacionSalaYPresidenciaValidaArt183 2 1 ⟨1⟩ false = false ∧
    conformacionSalaYPresidenciaValidaArt183 3 1 ⟨1⟩ false = true ∧
    conformacionSalaYPresidenciaValidaArt183 4 1 ⟨1⟩ false = true ∧
    conformacionSalaYPresidenciaValidaArt183 3 0 ⟨1⟩ false = false ∧
    conformacionSalaYPresidenciaValidaArt183 3 2 ⟨1⟩ false = true ∧
    conformacionSalaYPresidenciaValidaArt183 3 1 ⟨0⟩ false = false ∧
    conformacionSalaYPresidenciaValidaArt183 3 1 ⟨2⟩ false = false ∧
    salaCompetenteAdminTribArt185 .casacionTributariaOAduanera = .contenciosoTributario ∧
    salaCompetenteAdminTribArt185 .casacionAdministrativa = .contenciosoAdministrativo ∧
    esCompetenciaSalaPenalArt186 true false = true ∧
    esCompetenciaSalaFamiliaArt189 true false = true ∧
    esCompetenciaSalaCivilArt190 false true = true ∧
    esCompetenciaSalaLaboralArt191 true false = true := by
  decide

example :
    conformacionFueroPenalCNJ_ValidaArt192 .indagacionInstruccionEIntermedia 0 false false false false = false ∧
    conformacionFueroPenalCNJ_ValidaArt192 .indagacionInstruccionEIntermedia 1 false false false false = true ∧
    conformacionFueroPenalCNJ_ValidaArt192 .indagacionInstruccionEIntermedia 2 false false false false = false ∧
    conformacionFueroPenalCNJ_ValidaArt192 .juicio 2 false false false false = false ∧
    conformacionFueroPenalCNJ_ValidaArt192 .juicio 3 false false false false = true ∧
    conformacionFueroPenalCNJ_ValidaArt192 .juicio 4 false false false false = false ∧
    conformacionFueroPenalCNJ_ValidaArt192 .revision 3 false true false false = false ∧
    aplicaFueroExtranjeroArt193 true true = true ∧
    conformacionAccionPrivadaYColusoriaArt194 0 3 3 true false = false ∧
    conformacionAccionPrivadaYColusoriaArt194 1 3 3 true false = true ∧
    conformacionAccionPrivadaYColusoriaArt194 2 3 3 true false = false ∧
    conformacionAccionPrivadaYColusoriaArt194 1 2 3 true false = false ∧
    conformacionAccionPrivadaYColusoriaArt194 1 4 3 true false = false ∧
    conformacionAccionPrivadaYColusoriaArt194 1 3 2 true false = false ∧
    conformacionAccionPrivadaYColusoriaArt194 1 3 4 true false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 0 3 3 false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 1 3 3 false = true ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 2 3 3 false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 1 2 3 false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 1 4 3 false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 1 3 2 false = false ∧
    tramiteFueroDiplomaticoOJefeEstadoValidoArt195 1 3 4 false = false ∧
    sorteoSalaValidoArt196 true true = true ∧
    requierePublicacionRO_SentenciaArt197 true = true ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨0⟩ ⟨3⟩ true false false = false ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨1⟩ ⟨3⟩ true false false = true ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨14⟩ ⟨3⟩ true false false = true ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨15⟩ ⟨3⟩ true false false = true ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨16⟩ ⟨3⟩ true false false = false ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨15⟩ ⟨2⟩ true false false = false ∧
    eleccionPresidenteCNJ_ValidaArt198 ⟨15⟩ ⟨4⟩ true false false = false ∧
    licenciaPresidenteCNJ_ValidaArt199 ⟨0⟩ = false ∧
    licenciaPresidenteCNJ_ValidaArt199 ⟨1⟩ = true ∧
    licenciaPresidenteCNJ_ValidaArt199 ⟨7⟩ = true ∧
    licenciaPresidenteCNJ_ValidaArt199 ⟨8⟩ = true ∧
    licenciaPresidenteCNJ_ValidaArt199 ⟨9⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COFJ.Bloque02
