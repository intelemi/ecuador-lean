import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COIP.Bloque01

Formalización granular integral de las 106 unidades del Bloque01 del
**Código Orgánico Integral Penal (COIP)**
(`codigo-organico-integral-penal`, `art-3` a `art-103`):
- Libro Preliminar (Arts. 3–17): garantías y principios rectores del proceso penal,
  audiencia de flagrancia dentro de 24 horas y presunción de minoría de edad (Art. 6),
  derechos de la víctima y de personas privadas de libertad (Arts. 11–12),
  interpretación estricta y prohibición de analogía (Art. 13), ámbitos espacial,
  personal, temporal e imprescriptibilidad (Arts. 14–16) y ámbito material (Art. 17).
- Libro Primero, Título I (Arts. 18–50): infracción penal, concurso real con tope 40/60 años
  (Art. 20), concurso ideal (Art. 21), dolo y preterintencionalidad 2/3 (Art. 26),
  culpa y omisión dolosa (Arts. 27–28), error de tipo (Art. 28.1), causas de justificación y
  cumplimiento del deber legal de fuerza pública y entidades complementarias (Arts. 30–30.2),
  exceso 1/3 (Art. 31), estado de necesidad y legítima defensa (Arts. 32–33),
  error de prohibición, trastorno mental, embriaguez y minoría de edad < 18 años (Arts. 35–38),
  tentativa 1/3–2/3 y desistimiento (Arts. 39–40), autoría y complicidad 1/3–1/2 (Arts. 41–43),
  atenuantes, agravantes y cooperación eficaz 1/3 (Arts. 44–48.1), y responsabilidad penal de
  personas jurídicas con sus 11 requisitos mínimos de integridad (Arts. 49–50).
- Libro Primero, Título II y III (Arts. 51–78.2): penas, acumulación 40/60 años y duplo de
  multas (Art. 55), expulsión 10 años y plazo 15 días (Art. 61), servicio comunitario
  240/180/120 horas y límites 3h/día y 15h/semana (Art. 63), inhabilitación profesional
  (Art. 65), pérdida de derechos de participación 10–25 años (Art. 68), multa, comiso y
  escala de 15 tramos en SBU (Arts. 69–70), extinción, extradición, amnistía e indulto
  (Arts. 72–74), internamiento psiquiátrico (Art. 76) y reparación integral incluyendo
  fórmula hidrocarburífera (Arts. 77–78.2).
- Libro Primero, Título IV, Cap. I (Arts. 79–103): graves violaciones a DDHH, DIH,
  trata de personas (19–35 años, multa 100–1000 SBU y extinción a PJ), tráfico y extracción
  ilegal de órganos, explotación sexual, prostitución forzada, turismo sexual y pornografía NNA.

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COIP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-integral-penal"
def codigoPadre : String := "COIP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-22", "art-23", "art-24", "art-25", "art-26"
  , "art-27", "art-28", "art-28-1", "art-29", "art-30", "art-30-1", "art-30-2", "art-31"
  , "art-32", "art-33", "art-34", "art-35", "art-35-1", "art-36", "art-37", "art-38"
  , "art-39", "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46"
  , "art-48", "art-48-1", "art-49", "art-50", "art-51", "art-52", "art-53", "art-54"
  , "art-55", "art-56", "art-58", "art-60", "art-61", "art-62", "art-63", "art-64"
  , "art-65", "art-66", "art-67", "art-68", "art-69", "art-70", "art-71", "art-72"
  , "art-72-1", "art-73", "art-74", "art-76", "art-77", "art-77-1", "art-78", "art-78-1"
  , "art-78-2", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84", "art-85"
  , "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101"
  , "art-102", "art-103"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

structure RangoPenaAnios where
  minima : Anios
  maxima : Anios
  deriving DecidableEq, Repr, BEq

structure RangoMultaSBU where
  minima : SBU
  maxima : SBU
  deriving DecidableEq, Repr, BEq

inductive PrincipioDebidoProcesoArt5 where
  | legalidad
  | favorabilidad
  | dudaAFavorReo
  | inocencia
  | igualdad
  | impugnacionProcesal
  | prohibicionEmpeorarSituacion
  | prohibicionAutoincriminacion
  | prohibicionDobleJuzgamiento
  | intimidad
  | oralidad
  | concentracion
  | contradiccion
  | direccionJudicial
  | impulsoProcesal
  | publicidad
  | inmediacion
  | motivacion
  | imparcialidad
  | privacidadConfidencialidad
  | objetividad
  deriving DecidableEq, Repr, BEq

inductive DerechoVictimaArt11 where
  | acusacionONoParticipar
  | reparacionIntegral
  | reparacionPorAgentesEstado
  | proteccionEspecial
  | noRevictimizacion
  | asistenciaDefensor
  | traductorInterprete
  | sistemaProteccionVictimas
  | asistenciaProfesionalIntegral
  | informacionInvestigacion
  | informacionResultadoFinal
  | igualdadYAccionAfirmativa
  deriving DecidableEq, Repr, BEq

inductive AmbitoEspacialArt14 where
  | territorioNacional
  | efectosEnEcuador
  | extranjeroContraEcuatorianoSinJuzgamiento
  | servidorPublicoEnFuncionesExterior
  | bienProtegidoDerechoInternacionalSinJuzgamiento
  | graveViolacionDDHH
  | naveOAeronaveBanderaEcuatoriana
  | fuerzasArmadasExteriorReciprocidad
  deriving DecidableEq, Repr, BEq

inductive DelitoImprescriptibleArt16 where
  | agresionAEstado
  | genocidio
  | lesaHumanidad
  | crimenesGuerra
  | desaparicionForzada
  | peculado
  | cohecho
  | concusion
  | enriquecimientoIlicito
  | danosAmbientales
  | integridadSexualVictimaNNA
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionArt19 where
  | delito
  | contravencion
  deriving DecidableEq, Repr, BEq

inductive ModalidadConductaArt23 where
  | accion
  | omisionSimple
  | omisionImpropiaConDeberJuridico
  deriving DecidableEq, Repr, BEq

inductive CausaExclusionConductaArt24 where
  | ninguna
  | fuerzaFisicaIrresistible
  | movimientoReflejo
  | plenaInconcienciaComprobada
  deriving DecidableEq, Repr, BEq

inductive ModalidadErrorTipoArt28_1 where
  | sinError
  | invencibleElementoObjetivo
  | invencibleAgravanteOCalificante
  | vencible
  deriving DecidableEq, Repr, BEq

inductive ResultadoErrorTipoArt28_1 where
  | persisteDolosa
  | persisteCulposaSiTipificada
  | excluyeAgravanteOCalificante
  | sinInfraccionPenal
  deriving DecidableEq, Repr, BEq

inductive CausaJustificacionArt30 where
  | ninguna
  | estadoNecesidad
  | legitimaDefensa
  | ordenLegitimaExpresa
  | deberLegal
  deriving DecidableEq, Repr, BEq

inductive TipoErrorProhibicionArt35_1 where
  | sinError
  | invencible
  | vencible
  deriving DecidableEq, Repr, BEq

inductive EstadoTrastornoMentalArt36 where
  | imputablePleno
  | capacidadDisminuida
  | incapacidadTotalComprenderODeterminarse
  deriving DecidableEq, Repr, BEq

inductive EstadoIntoxicacionArt37 where
  | sobrio
  | fortuitoPrivacionTotal
  | fortuitoDisminucionConsiderable
  | noFortuito
  | premeditadaParaDelinquirODisculpa
  deriving DecidableEq, Repr, BEq

inductive EfectoIntoxicacionArt37 where
  | sinResponsabilidad
  | penaMinimaReducidaUnTercio
  | regimenOrdinarioSinAtenuarNiAgravar
  | agravanteObligatoria
  deriving DecidableEq, Repr, BEq

inductive RolParticipacionArt41 where
  | autor
  | complice
  deriving DecidableEq, Repr, BEq

inductive ModalidadAutoriaArt42 where
  | directaInmediata
  | directaOmisionConDeber
  | mediataInstigacionDeterminante
  | mediataOrdenConPrecioOEngano
  | mediataCoaccionOViolencia
  | mediataMandoOrganizacionDelictiva
  | coautoriaActoPrincipal
  deriving DecidableEq, Repr, BEq

inductive AtenuanteArt45 where
  | propiedadSinViolenciaPobrezaApremiante
  | temorIntensoOViolencia
  | anularODisminuirConsecuenciasYAuxilio
  | reparacionVoluntariaOIndemnizacionIntegral
  | presentacionVoluntariaAnteAutoridad
  | colaboracionEficazInvestigacion
  | pjDenunciaEspontaneaPreviaInstruccion
  | pjColaboracionPruebasDecisivas
  | pjReparacionIntegralPreviaJuicio
  | pjSistemaIntegridadPrevioAlDelito
  deriving DecidableEq, Repr, BEq

inductive AgravanteIntegridadArt48 where
  | establecimientoCuidadoSaludEducacion
  | centroPrivacionRecintoTurismoCultoNNA
  | contagioEnfermedadGraveIncurableOMortal
  | embarazoPuerperioOAbortoConsecuencia
  | parteNucleoFamiliar
  | vulnerabilidadExtremaNecesidadOAbandono
  | torturaIntimidacionVenganzaOCastigo
  | relacionPoderAutoridadOProfesion
  | conocimientoPrevioDeVictima
  deriving DecidableEq, Repr, BEq

inductive AgravanteEspecificaArt48_1 where
  | contraDefensoresPeriodistasServidoresTestigos
  | beneficioEconomicoIlicitoInmuebleVictima
  deriving DecidableEq, Repr, BEq

inductive ClasificacionPenaArt58 where
  | privativaLibertad
  | noPrivativaLibertad
  | restrictivaDerechosPropiedad
  deriving DecidableEq, Repr, BEq

inductive PenaNoPrivativaArt60 where
  | tratamientoCapacitacionOCurso
  | servicioComunitario
  | comparecenciaPeriodica
  | suspensionLicenciaConducir
  | prohibicionPatriaPotestadOGuardas
  | inhabilitacionProfesionCargoOGerencia
  | prohibicionSalirDomicilioOLugar
  | perdidaPuntosLicenciaTransito
  | restriccionPorteOTenenciaArmas
  | prohibicionAproximacionOComunicacion
  | prohibicionResidirConcurrirOTransitar
  | expulsionYProhibicionRetornoExtranjeros
  | perdidaDerechosParticipacion
  | inhabilitacionContratarEstadoCorrupcion
  deriving DecidableEq, Repr, BEq

inductive CategoriaInfraccionServicioComunitarioArt63 where
  | delitoGeneral
  | penaHastaSeisMeses
  | contravencion
  deriving DecidableEq, Repr, BEq

inductive ModalidadMultaArt69 where
  | pagoIntegroInmediato
  | pagoAPlazosDuranteCondena
  | condonacionParcialExtremaPobreza
  | servicioComunitarioEquivalente
  deriving DecidableEq, Repr, BEq

inductive TramoPenaMultaArt70 where
  | de1A30Dias
  | de1A2Meses
  | de2A6Meses
  | de6MesesA1Anio
  | de6MesesA2Anios
  | de1A3Anios
  | de3A5Anios
  | de5A7Anios
  | de7A10Anios
  | de10A13Anios
  | de13A16Anios
  | de16A19Anios
  | de19A22Anios
  | de22A26Anios
  | de26A30Anios
  deriving DecidableEq, Repr, BEq

inductive ResultadoMultaArt70 where
  | fraccionSBU (porcentajePuntosBase : PuntosBase)
  | rangoSBU (rango : RangoMultaSBU)
  deriving DecidableEq, Repr, BEq

inductive PenaPersonaJuridicaArt71 where
  | multa
  | comisoPenal
  | clausuraTemporalODefinitiva
  | actividadesBeneficioComunidad
  | remediacionIntegralAmbiental
  | disolucionYLiquidacionPatrimonial
  | prohibicionContratarEstado
  deriving DecidableEq, Repr, BEq

inductive CausaExtincionPenaArt72 where
  | cumplimientoIntegral
  | leyPosteriorMasFavorable
  | muerteCondenado
  | indulto
  | recursoRevisionFavorable
  | prescripcion
  | amnistia
  deriving DecidableEq, Repr, BEq

inductive FormaReparacionIntegralArt78 where
  | restitucion
  | rehabilitacion
  | indemnizacionMaterialEInmaterial
  | satisfaccionOSimbolica
  | garantiaNoRepeticion
  deriving DecidableEq, Repr, BEq

inductive MedidaReparacionGeneroArt78_1 where
  | rehabilitacionIntegralDirectaEIndirecta
  | reparacionProyectoDeVidaDIDH
  | reparacionTransformadoraGeneroEInterseccionalidad
  deriving DecidableEq, Repr, BEq

inductive ModalidadExplotacionTrataArt91 where
  | extraccionComercializacionOrganosTejidos
  | explotacionSexualYMaterialAbusoInfantil
  | explotacionLaboralServidumbreTrabajoInfantil
  | matrimonioOUnionDeHechoServil
  | adopcionIlegalNNA
  | mendicidad
  | reclutamientoForzoso
  | otraModalidadAnalogaSometimiento
  deriving DecidableEq, Repr, BEq

inductive AgravanteTrataArt92 where
  | base
  | grupoAtencionPrioritariaOVinculo
  | lesionesOEnfermedadGravePermanente
  | muerteVictima
  deriving DecidableEq, Repr, BEq

inductive ModalidadOrganosArt95 where
  | organoVitalTejidoIrreproduciblePersonaViva
  | organoVitalAtencionPrioritaria
  | componenteNoVitalOTejidoReproducible
  | sobreCadaver
  | muerteVictima
  deriving DecidableEq, Repr, BEq

inductive AgravantePornografiaNNAArt103 where
  | base
  | victimaConDiscapacidadOEnfermedadGrave
  | infractorFamiliarTutorAutoridadOProfesion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Constantes normativas y funciones ejecutables puras
-- ============================================================================

/-- Art. 4: prohibición absoluta de hacinamiento y garantía de trato digno en privación de libertad. -/
def hacinamientoPermitidoArt4 (_motivoSeguridad : Bool) : Bool :=
  false

def tratoDignoPPLValidoArt4 (hayHacinamiento tratoHumanitario : Bool) : Bool :=
  !hayHacinamiento && tratoHumanitario

/-- Art. 5: garantías de no empeorar situación del único recurrente y prohibición de doble juzgamiento penal. -/
def empeorarSituacionRecurrentePermitidoArt5 (procesadoUnicoRecurrente : Bool) : Bool :=
  !procesadoUnicoRecurrente

def dobleJuzgamientoPenalPermitidoArt5
    (mismosHechos yaResueltoPenalOIndigena esSoloSancionAdminOCivil : Bool) : Bool :=
  if !mismosHechos then true
  else if esSoloSancionAdminOCivil then true
  else !yaResueltoPenalOIndigena

def principioDebidoProcesoAplicaArt5 (_p : PrincipioDebidoProcesoArt5) : Bool :=
  true

/-- Art. 6: audiencia de flagrancia dentro de las `24` horas, presunción de minoría de edad y veto de tortura/aislamiento. -/
def plazoAudienciaFlagranciaHorasArt6 : Horas := ⟨24⟩

def garantiasPrivacionLibertadCumplidasArt6
    (esDelitoFlagrante horasDesdeAprehension : Horas)
    (dudaSobreEdad presumeMinoriaDeEdad incomunicadoOAislado : Bool) : Bool :=
  !incomunicadoOAislado &&
  (!dudaSobreEdad || presumeMinoriaDeEdad) &&
  if esDelitoFlagrante.valor > 0 then
    decide (horasDesdeAprehension.valor ≤ plazoAudienciaFlagranciaHorasArt6.valor)
  else true

/-- Art. 7: separación de personas privadas de libertad sin discriminación ni tratos más rigurosos. -/
def separacionPPLValidaArt7
    (criterioLegalSeparacion justificaDiscriminacionOTortura : Bool) : Bool :=
  criterioLegalSeparacion && !justificaDiscriminacionOTortura

/-- Art. 9: participación en programas penitenciarios es integral, individual y voluntaria. -/
def participacionProgramasCPLValidaArt9 (integral individual voluntaria : Bool) : Bool :=
  integral && individual && voluntaria

/-- Art. 10: prohibición de privación de libertad en lugares no autorizados o por disciplina administrativa. -/
def privacionLibertadAutorizadaArt10
    (instalacionAutorizadaPorLey derivaDeSancionDisciplinariaAdmin : Bool) : Bool :=
  instalacionAutorizadaPorLey && !derivaDeDisciplinarioAdminHelper derivaDeSancionDisciplinariaAdmin
where
  derivaDeDisciplinarioAdminHelper (b : Bool) : Bool := b

/-- Art. 11: derechos de la víctima y prohibición de obligarla a comparecer. -/
def obligacionComparecenciaVictimaPermitidaArt11 (_d : DerechoVictimaArt11) : Bool :=
  false

/-- Art. 12: sufragio en PPL sin sentencia ejecutoriada, prohibición de sancionar quitando visitas salvo riesgo, y libertad inmediata. -/
def sufragioPPLPermitidoArt12 (tieneSentenciaCondenatoriaEjecutoriada : Bool) : Bool :=
  !tieneSentenciaCondenatoriaEjecutoriada

def restriccionVisitaPPLValidaArt12
    (comoSancionDisciplinaria riesgoParaVictimaOVisitante : Bool) : Bool :=
  !comoSancionDisciplinaria && riesgoParaVictimaOVisitante

def libertadInmediataPPLProcedeArt12
    (cumplioCondenaOAminstiaOIndultoORevocatoria ordenExcarcelacionEmitida : Bool) : Bool :=
  cumplioCondenaOAminstiaOIndultoORevocatoria && ordenExcarcelacionEmitida

/-- Art. 13: interpretación estricta de tipos y penas; prohibición absoluta de analogía extensiva o creadora. -/
def analogiaPenalPermitidaArt13 (_paraCrearTipoOAmpliarSancionORestringirDerecho : Bool) : Bool :=
  false

/-- Art. 14: ámbitos de aplicación espacial del COIP. -/
def aplicaCOIPEnEspacioArt14 (ambito : AmbitoEspacialArt14) (condicionCumplida : Bool) : Bool :=
  match ambito with
  | .territorioNacional => condicionCumplida
  | .extranjeroContraEcuatorianoSinJuzgamiento => condicionCumplida
  | .bienProtegidoDerechoInternacionalSinJuzgamiento => condicionCumplida
  | _ => condicionCumplida

/-- Art. 15: ámbito personal de aplicación a nacionales y extranjeros. -/
def aplicaCOIPAPersonaArt15 (esNacionalOExtranjero : Bool) : Bool :=
  esNacionalOExtranjero

/-- Art. 16: favorabilidad temporal e imprescriptibilidad de graves crímenes y corrupción. -/
def esDelitoImprescriptibleArt16 (_d : DelitoImprescriptibleArt16) : Bool :=
  true

def aplicaLeyPosteriorMasBenignaArt16
    (leyPosteriorMasBenigna : Bool) : Bool :=
  leyPosteriorMasBenigna

/-- Art. 17: exclusividad de tipificación en COIP salvo niñez/adolescencia y consumidores; tránsito observa LOTTTSV. -/
def infraccionPenalValidaPorMateriaArt17
    (tipificadaEnCOIP esMateriaNinezOConsumidores : Bool) : Bool :=
  tipificadaEnCOIP || esMateriaNinezOConsumidores

/-- Art. 18: definición de infracción penal como conducta típica, antijurídica y culpable sancionada en COIP. -/
def esInfraccionPenalArt18 (tipica antijuridica culpable sancionadaEnCOIP : Bool) : Bool :=
  tipica && antijuridica && culpable && sancionadaEnCOIP

/-- Art. 19: clasificación de infracciones en delitos y contravenciones. -/
def esDelitoArt19 : TipoInfraccionArt19 → Bool
  | .delito => true
  | .contravencion => false

/-- Art. 20: concurso real de delitos: tope general `40` años; con `3` o más delitos dolosos autónomos cuya suma supere `40` años, hasta `60` años sin exceder el doble de la pena más grave. -/
def topeGeneralConcursoAniosArt20 : Anios := ⟨40⟩
def umbralDelitosDolososArt20 : Nat := 3
def topeExcepcionalConcursoAniosArt20 : Anios := ⟨60⟩

def penaConcursoRealAniosArt20
    (numDelitosAutonomos : Nat) (todosDolosos : Bool) (sumaPenas penaMasGrave : Anios) : Anios :=
  if numDelitosAutonomos ≥ umbralDelitosDolososArt20 && todosDolosos &&
     sumaPenas.valor > topeGeneralConcursoAniosArt20.valor then
    ⟨min sumaPenas.valor (min (2 * penaMasGrave.valor) topeExcepcionalConcursoAniosArt20.valor)⟩
  else
    ⟨min sumaPenas.valor (min (2 * penaMasGrave.valor) topeGeneralConcursoAniosArt20.valor)⟩

/-- Art. 21: concurso ideal de infracciones: se aplica la pena de la infracción más grave. -/
def penaConcursoIdealAniosArt21 (penaInfraccionA penaInfraccionB : Anios) : Anios :=
  ⟨max penaInfraccionA.valor penaInfraccionB.valor⟩

/-- Art. 22: conducta penalmente relevante y prohibición de sancionar por identidad, peligrosidad o características personales. -/
def conductaPenalmenteRelevanteArt22
    (resultadoLesivoOPeligroDemostrable basadoEnIdentidadOPeligrosidad : Bool) : Bool :=
  resultadoLesivoOPeligroDemostrable && !basadoEnIdentidadOPeligrosidad

/-- Art. 23: acción, omisión y comisión por omisión cuando existe obligación jurídica de impedir el resultado. -/
def equivaleACausarResultadoArt23 (m : ModalidadConductaArt23) (tieneObligacionJuridicaImpedir : Bool) : Bool :=
  match m with
  | .accion => true
  | .omisionSimple => false
  | .omisionImpropiaConDeberJuridico => tieneObligacionJuridicaImpedir

/-- Art. 24: causas de exclusión de la conducta debidamente comprobadas. -/
def existeConductaPenalArt24 (causa : CausaExclusionConductaArt24) (debidamenteComprobada : Bool) : Bool :=
  match causa with
  | .ninguna => true
  | _ => !debidamenteComprobada

/-- Art. 26: dolo y delito preterintencional sancionado con dos tercios (`2/3`) de la pena. -/
def penaPreterintencionalArt26 (penaBase : Nat) (esPreterintencional : Bool) : Nat :=
  if esPreterintencional then (2 * penaBase) / 3
  else penaBase

/-- Art. 27: culpa requiere infracción al deber objetivo de cuidado y tipificación expresa. -/
def esCulpaPunibleArt27 (infringeDeberObjetivoCuidado tipificadaComoCulposa : Bool) : Bool :=
  infringeDeberObjetivoCuidado && tipificadaComoCulposa

/-- Art. 28: posición de garante en la omisión dolosa. -/
def enPosicionDeGaranteArt28
    (obligacionLegalOContractualCuidado provocoOIncrementoRiesgoDeterminante : Bool) : Bool :=
  obligacionLegalOContractualCuidado && provocoOIncrementoRiesgoDeterminante

/-- Art. 28.1: efectos del error de tipo invencible y vencible. -/
def efectoErrorDeTipoArt28_1
    (m : ModalidadErrorTipoArt28_1) (existeModalidadCulposa : Bool) : ResultadoErrorTipoArt28_1 :=
  match m with
  | .sinError => .persisteDolosa
  | .invencibleElementoObjetivo => .sinInfraccionPenal
  | .invencibleAgravanteOCalificante => .excluyeAgravanteOCalificante
  | .vencible => if existeModalidadCulposa then .persisteCulposaSiTipificada else .sinInfraccionPenal

/-- Art. 29: antijuridicidad formal y material (amenaza o lesión sin justa causa). -/
def esConductaAntijuridicaArt29 (amenazaOLesionaBienJuridico tieneJustaCausa : Bool) : Bool :=
  amenazaOLesionaBienJuridico && !tieneJustaCausa

/-- Art. 30: causas de exclusión de antijuridicidad debidamente comprobadas. -/
def estaJustificadaConductaArt30 (c : CausaJustificacionArt30) (comprobada : Bool) : Bool :=
  match c with
  | .ninguna => false
  | _ => comprobada

/-- Art. 30.1: cumplimiento del deber legal de Policía Nacional, FFAA y Cuerpo de Seguridad y Vigilancia Penitenciaria. -/
def cumplimientoDeberFuerzasSeguridadArt30_1
    (enActoDeServicio cumplePrincipiosUsoFuerza usaArmaLetal amenazaInminenteMuerteOLesionGrave : Bool) : Bool :=
  enActoDeServicio && cumplePrincipiosUsoFuerza &&
  (!usaArmaLetal || amenazaInminenteMuerteOLesionGrave)

/-- Art. 30.2: cumplimiento del deber legal de entidades complementarias de seguridad ciudadana. -/
def cumplimientoDeberEntidadesComplementariasArt30_2
    (enActoDeServicio agresionActualIlegitima necesidadRacionalDefensaVida faltaProvocacionSuficiente : Bool) : Bool :=
  enActoDeServicio && agresionActualIlegitima && necesidadRacionalDefensaVida && faltaProvocacionSuficiente

/-- Art. 31: exceso en causas de exclusión: pena reducida en un tercio de la mínima. -/
def penaExcesoJustificacionArt31 (penaMinimaTipo : Nat) : Nat :=
  penaMinimaTipo - penaMinimaTipo / 3

/-- Art. 32: estado de necesidad con tres requisitos concurrentes. -/
def existeEstadoDeNecesidadArt32
    (peligroRealYActual resultadoNoMayorALesionEvitada sinOtroMedioMenosPerjudicial : Bool) : Bool :=
  peligroRealYActual && resultadoNoMayorALesionEvitada && sinOtroMedioMenosPerjudicial

/-- Art. 33: legítima defensa con tres requisitos concurrentes. -/
def existeLegitimaDefensaArt33
    (agresionActualIlegitima necesidadRacionalDefensa faltaProvocacionSuficiente : Bool) : Bool :=
  agresionActualIlegitima && necesidadRacionalDefensa && faltaProvocacionSuficiente

/-- Art. 34: culpabilidad requiere imputabilidad y conocimiento de antijuridicidad. -/
def esCulpableArt34 (imputable conoceAntijuridicidad : Bool) : Bool :=
  imputable && conoceAntijuridicidad

/-- Art. 35: causas de inculpabilidad comprobadas (error de prohibición invencible y trastorno mental). -/
def exentoPorInculpabilidadArt35
    (errorProhibicionInvencible trastornoMentalIncapaz comprobado : Bool) : Bool :=
  comprobado && (errorProhibicionInvencible || trastornoMentalIncapaz)

/-- Art. 35.1: error de prohibición invencible (exento) y vencible (mínima reducida en un tercio). -/
def penaErrorProhibicionArt35_1 (t : TipoErrorProhibicionArt35_1) (penaMinima : Nat) : Nat :=
  match t with
  | .sinError => penaMinima
  | .invencible => 0
  | .vencible => penaMinima - penaMinima / 3

/-- Art. 36: trastorno mental total (inimputable + medida de seguridad) o capacidad disminuida (pena mínima reducida en 1/3). -/
def penaTrastornoMentalArt36 (e : EstadoTrastornoMentalArt36) (penaMinima : Nat) : Nat × Bool :=
  match e with
  | .imputablePleno => (penaMinima, false)
  | .capacidadDisminuida => (penaMinima - penaMinima / 3, false)
  | .incapacidadTotalComprenderODeterminarse => (0, true)

/-- Art. 37: embriaguez o intoxicación por sustancias (salvo delitos de tránsito). -/
def efectoEmbriaguezArt37 (esDelitoTransito : Bool) (estado : EstadoIntoxicacionArt37) : Option EfectoIntoxicacionArt37 :=
  if esDelitoTransito then none
  else
    some (match estado with
      | .sobrio => .regimenOrdinarioSinAtenuarNiAgravar
      | .fortuitoPrivacionTotal => .sinResponsabilidad
      | .fortuitoDisminucionConsiderable => .penaMinimaReducidaUnTercio
      | .noFortuito => .regimenOrdinarioSinAtenuarNiAgravar
      | .premeditadaParaDelinquirODisculpa => .agravanteObligatoria)

/-- Art. 38: personas menores de `18` años en conflicto con la ley penal sometidas al CONA. -/
def edadMayoriaPenalAniosArt38 : Anios := ⟨18⟩

def sometidoACONAPorEdadArt38 (edad : Anios) : Bool :=
  decide (edad.valor < edadMayoriaPenalAniosArt38.valor)

/-- Art. 39: tentativa (1/3 a 2/3 del delito consumado) y contravenciones solo punibles consumadas. -/
def rangoPenaTentativaArt39 (tipo : TipoInfraccionArt19) (consumada : Bool) (penaConsumado : Nat) : Option (Nat × Nat) :=
  match tipo with
  | .contravencion => if consumada then some (penaConsumado, penaConsumado) else none
  | .delito => if consumada then some (penaConsumado, penaConsumado) else some (penaConsumado / 3, (2 * penaConsumado) / 3)

/-- Art. 40: desistimiento voluntario exime de responsabilidad por tentativa, dejando a salvo actos ejecutados. -/
def exentoTentativaPorDesistimientoArt40 (evitaConsumacionVoluntariamente : Bool) : Bool :=
  evitaConsumacionVoluntariamente

/-- Art. 41: incomunicabilidad de circunstancias personales entre partícipes. -/
def circunstanciaPersonalAplicaAOtroParticipeArt41 (_r1 _r2 : RolParticipacionArt41) : Bool :=
  false

/-- Art. 42: siete supuestos legales de autoría directa, mediata y coautoría. -/
def esAutorArt42 (_m : ModalidadAutoriaArt42) : Bool :=
  true

/-- Art. 43: complicidad dolosa (1/3 a 1/2 de pena del autor; excluida en infracciones culposas). -/
def rangoPenaCompliceArt43 (infraccionDolosa : Bool) (penaAutorActoPretendido : Nat) : Option (Nat × Nat) :=
  if !infraccionDolosa then none
  else some (penaAutorActoPretendido / 3, penaAutorActoPretendido / 2)

/-- Art. 44: reglas de aplicación de atenuantes (`≥ 2` sin agravantes -> min - 1/3) y agravantes (`≥ 1` -> max + 1/3). -/
def umbralAtenuantesArt44 : Nat := 2
def umbralAgravantesArt44 : Nat := 1

def rangoPenaConCircunstanciasArt44
    (numAtenuantes numAgravantesNoConstitutivas penaMin penaMax : Nat) : Nat × Nat :=
  if numAgravantesNoConstitutivas ≥ umbralAgravantesArt44 then
    (penaMax + penaMax / 3, penaMax + penaMax / 3)
  else if numAtenuantes ≥ umbralAtenuantesArt44 then
    (penaMin - penaMin / 3, penaMin - penaMin / 3)
  else
    (penaMin, penaMax)

/-- Art. 45: catálogo de circunstancias atenuantes (generales y para persona jurídica). -/
def esAtenuantePersonaJuridicaArt45 : AtenuanteArt45 → Bool
  | .pjDenunciaEspontaneaPreviaInstruccion
  | .pjColaboracionPruebasDecisivas
  | .pjReparacionIntegralPreviaJuicio
  | .pjSistemaIntegridadPrevioAlDelito => true
  | _ => false

/-- Art. 46: atenuante trascendental: un tercio (`1/3`) de la pena sin agravantes no constitutivas. -/
def penaAtenuanteTrascendentalArt46
    (datosVerdaderosComprobablesRelevantes : Bool) (numAgravantesNoConstitutivas : Nat) (penaCorrespondiente : Nat) : Nat :=
  if datosVerdaderosComprobablesRelevantes && numAgravantesNoConstitutivas == 0 then
    penaCorrespondiente / 3
  else
    penaCorrespondiente

/-- Art. 48 y Art. 48.1: agravantes específicas de integridad sexual/libertad y delitos contra víctimas vulnerables. -/
def aplicaAgravanteIntegridadArt48 (_a : AgravanteIntegridadArt48) : Bool :=
  true

def aplicaAgravanteEspecificaArt48_1 (_a : AgravanteEspecificaArt48_1) : Bool :=
  true

/-- Art. 49: responsabilidad penal de persona jurídica (`11` requisitos mínimos de compliance) excluida si el delito beneficia a tercero ajeno. -/
def requisitosMinimosSistemaIntegridadArt49 : Nat := 11

def personaJuridicaPenalmenteResponsableArt49
    (delitoPrevistoEnCOIP accionOrganoORepresentante beneficioPropioOAsociados beneficioTerceroAjeno : Bool) : Bool :=
  delitoPrevistoEnCOIP && accionOrganoORepresentante && beneficioPropioOAsociados && !beneficioTerceroAjeno

def sistemaIntegridadCumpleMinimosArt49 (numRequisitosCumplidos : Nat) : Bool :=
  decide (numRequisitosCumplidos ≥ requisitosMinimosSistemaIntegridadArt49)

/-- Art. 50: subsistencia de responsabilidad penal de persona jurídica pese a muerte/fuga/sobreseimiento de personas naturales o transformación societaria. -/
def subsisteResponsabilidadPJArt50
    (_concurrenciaNaturales _muerteOElusionNaturales _fusionEscisionDisolucionLiquidacion : Bool) : Bool :=
  true

/-- Art. 53: prohibición absoluta de penas indefinidas y penas más severas que las tipificadas. -/
def penaDeterminadaValidaArt53 (duracionDeterminada dentroTipoPenal : Bool) : Bool :=
  duracionDeterminada && dentroTipoPenal

/-- Art. 55: acumulación de penas privativas (`40`/`60` años, tope doble de la más grave) y multas (hasta doble de la máxima impuesta). -/
def topeGeneralPenaArt55 : Anios := ⟨40⟩
def umbralDelitosDolososArt55 : Nat := 3
def topeExcepcionalPenaArt55 : Anios := ⟨60⟩

def acumulacionPenaPrivativaArt55
    (numDelitosAutonomos : Nat) (todosDolosos : Bool) (sumaPenas penaMasGrave : Anios) : Anios :=
  if numDelitosAutonomos ≥ umbralDelitosDolososArt55 && todosDolosos &&
     sumaPenas.valor > topeGeneralPenaArt55.valor then
    ⟨min sumaPenas.valor (min (2 * penaMasGrave.valor) topeExcepcionalPenaArt55.valor)⟩
  else
    ⟨min sumaPenas.valor (min (2 * penaMasGrave.valor) topeGeneralPenaArt55.valor)⟩

def acumulacionMultasSBUArt55 (sumaMultas multaMaxima : SBU) : SBU :=
  ⟨min sumaMultas.cantidad (2 * multaMaxima.cantidad)⟩

/-- Art. 56: interdicción desde sentencia condenatoria ejecutoriada inhibe disponer bienes salvo por sucesión mortis causa. -/
def puedeDisponerBienesInterdictoArt56 (sentenciaEjecutoriada esSucesionPorMuerte : Bool) : Bool :=
  !sentenciaEjecutoriada || esSucesionPorMuerte

/-- Art. 61: expulsión por `10` años, resolución en `15` días y excepciones por protección/vínculo familiar (`≥ 2` años) derogables por catálogo grave o conmoción. -/
def periodoProhibicionRetornoAniosArt61 : Anios := ⟨10⟩
def plazoResolucionExpulsionDiasArt61 : Dias := ⟨15⟩
def antiguedadMinimaMatrimonioOUnionAniosArt61 : Anios := ⟨2⟩

def procedeExpulsionExtranjeroArt61
    (penaPrivativa : Bool) (proteccionInternacionalOPrimerGrado : Bool)
    (aniosMatrimonioOUnion : Anios) (delitoExcluidoOConmocion : Bool) : Bool :=
  if !penaPrivativa then false
  else if delitoExcluidoOConmocion then true
  else
    let tieneExcepcionVinculo := decide (aniosMatrimonioOUnion.valor ≥ antiguedadMinimaMatrimonioOUnionAniosArt61.valor)
    !(proteccionInternacionalOPrimerGrado || tieneExcepcionVinculo)

def resolucionExpulsionEnPlazoArt61 (diasTranscurridos : Dias) : Bool :=
  decide (diasTranscurridos.valor ≤ plazoResolucionExpulsionDiasArt61.valor)

def duracionProhibicionRetornoArt61 (reingresaAntesDelPlazo : Bool) : Anios :=
  if reingresaAntesDelPlazo then periodoProhibicionRetornoAniosArt61 else periodoProhibicionRetornoAniosArt61

/-- Art. 62: obligatoriedad del tratamiento/curso en delitos contra integridad sexual/reproductiva con víctima mujer o NNA. -/
def tratamientoPsicologicoObligatorioArt62 (delitoSexual victimaMujerONNA : Bool) : Bool :=
  delitoSexual && victimaMujerONNA

/-- Art. 63: límites de servicio comunitario (`240h` general, `180h` pena ≤ `6` meses, `120h` contravención; `≤ 3h/día` y `≥ 15h/semana`). -/
def topeServicioComunitarioGeneralHorasArt63 : Horas := ⟨240⟩
def topeServicioComunitarioSeisMesesHorasArt63 : Horas := ⟨180⟩
def topeServicioComunitarioContravencionHorasArt63 : Horas := ⟨120⟩
def limiteDiarioServicioHorasArt63 : Horas := ⟨3⟩
def minimoSemanalServicioHorasArt63 : Horas := ⟨15⟩

def topeHorasServicioComunitarioArt63 : CategoriaInfraccionServicioComunitarioArt63 → Horas
  | .delitoGeneral => topeServicioComunitarioGeneralHorasArt63
  | .penaHastaSeisMeses => topeServicioComunitarioSeisMesesHorasArt63
  | .contravencion => topeServicioComunitarioContravencionHorasArt63

def servicioComunitarioValidoArt63
    (cat : CategoriaInfraccionServicioComunitarioArt63)
    (horasTotales horasDiarias horasSemanales : Horas) (actividadSeguridadOUtilidadEconomica : Bool) : Bool :=
  !actividadSeguridadOUtilidadEconomica &&
  decide (horasTotales.valor ≤ (topeHorasServicioComunitarioArt63 cat).valor) &&
  decide (horasDiarias.valor ≤ limiteDiarioServicioHorasArt63.valor) &&
  decide (horasSemanales.valor ≥ minimoSemanalServicioHorasArt63.valor)

/-- Art. 64: prohibición de ejercer patria potestad o guardas durante el tiempo fijado en sentencia. -/
def ejercicioPatriaPotestadPermitidoArt64 (prohibicionVigente : Bool) : Bool :=
  !prohibicionVigente

/-- Art. 65: inhabilitación profesional tras cumplir pena privativa (duplo para funcionarios en delitos aduaneros/PI). -/
def inhabilitacionProfesionalAniosArt65
    (penaPrivativaImposta : Anios) (esDelitoAduaneroOPI esFuncionarioPublico : Bool) : Anios :=
  if esDelitoAduaneroOPI && esFuncionarioPublico then ⟨2 * penaPrivativaImposta.valor⟩
  else penaPrivativaImposta

/-- Art. 66: prohibición de salir del domicilio o lugar determinado. -/
def cumpleProhibicionSalirDomicilioArt66 (permaneceEnLugarDeterminado : Bool) : Bool :=
  permaneceEnLugarDeterminado

/-- Art. 68: pérdida de derechos de participación (`10` a `25` años obligatoria en delitos de corrupción y delincuencia organizada). -/
def minimaPerdidaDerechosCorrupcionAniosArt68 : Anios := ⟨10⟩
def maximaPerdidaDerechosCorrupcionAniosArt68 : Anios := ⟨25⟩

def perdidaDerechosCorrupcionEnRangoArt68 (aniosFijados : Anios) : Bool :=
  decide (minimaPerdidaDerechosCorrupcionAniosArt68.valor ≤ aniosFijados.valor) &&
  decide (aniosFijados.valor ≤ maximaPerdidaDerechosCorrupcionAniosArt68.valor)

/-- Art. 69: comiso penal (solo delitos dolosos) y modalidades excepcionales de cumplimiento de multa (`≤ 6` meses para servicio comunitario). -/
def limitePenaServicioEquivalenteMesesArt69 : Meses := ⟨6⟩

def comisoPenalProcedeArt69 (esDelitoDoloso esInstrumentoProductoORedito : Bool) : Bool :=
  esDelitoDoloso && esInstrumentoProductoORedito

def modalidadMultaPermitidaArt69
    (m : ModalidadMultaArt69) (incapacidadMaterial extremaPobreza : Bool) (penaPrivativaMeses : Meses) : Bool :=
  match m with
  | .pagoIntegroInmediato => true
  | .pagoAPlazosDuranteCondena => incapacidadMaterial
  | .condonacionParcialExtremaPobreza => incapacidadMaterial && extremaPobreza
  | .servicioComunitarioEquivalente =>
    incapacidadMaterial && decide (penaPrivativaMeses.valor ≤ limitePenaServicioEquivalenteMesesArt69.valor)

/-- Art. 70: escala general de multas en SBU (15 tramos legales según duración de pena privativa). -/
def porcentajeMultaContravencionBpsArt70 : PuntosBase := ⟨2500⟩

def multaSegunTramoPenaArt70 : TramoPenaMultaArt70 → ResultadoMultaArt70
  | .de1A30Dias => .fraccionSBU porcentajeMultaContravencionBpsArt70
  | .de1A2Meses => .rangoSBU { minima := ⟨1⟩, maxima := ⟨2⟩ }
  | .de2A6Meses => .rangoSBU { minima := ⟨2⟩, maxima := ⟨3⟩ }
  | .de6MesesA1Anio => .rangoSBU { minima := ⟨3⟩, maxima := ⟨4⟩ }
  | .de6MesesA2Anios => .rangoSBU { minima := ⟨3⟩, maxima := ⟨8⟩ }
  | .de1A3Anios => .rangoSBU { minima := ⟨4⟩, maxima := ⟨10⟩ }
  | .de3A5Anios => .rangoSBU { minima := ⟨10⟩, maxima := ⟨12⟩ }
  | .de5A7Anios => .rangoSBU { minima := ⟨12⟩, maxima := ⟨20⟩ }
  | .de7A10Anios => .rangoSBU { minima := ⟨20⟩, maxima := ⟨40⟩ }
  | .de10A13Anios => .rangoSBU { minima := ⟨40⟩, maxima := ⟨60⟩ }
  | .de13A16Anios => .rangoSBU { minima := ⟨100⟩, maxima := ⟨300⟩ }
  | .de16A19Anios => .rangoSBU { minima := ⟨300⟩, maxima := ⟨600⟩ }
  | .de19A22Anios => .rangoSBU { minima := ⟨600⟩, maxima := ⟨800⟩ }
  | .de22A26Anios => .rangoSBU { minima := ⟨800⟩, maxima := ⟨1000⟩ }
  | .de26A30Anios => .rangoSBU { minima := ⟨1000⟩, maxima := ⟨1500⟩ }

/-- Art. 72: causas de extinción de la pena. -/
def penaExtinguidaArt72 (_c : CausaExtincionPenaArt72) : Bool :=
  true

/-- Art. 72.1: suspensión de prescripción de acción y pena por extradición pasiva ejecutada. -/
def prescripcionSuspendidaPorExtradicionArt72_1
    (extradicionPasivaEjecutada procesadoOCumpliendoEnRequirente : Bool) : Bool :=
  extradicionPasivaEjecutada && procesadoOCumpliendoEnRequirente

/-- Art. 73: amnistía/indulto de Asamblea Nacional prohibido en administración pública y crímenes graves. -/
def procedeAmnistiaOIndultoAsambleaArt73
    (delitoPoliticoOMotivoHumanitario delitoContraAdminPublicaOGenocidioTorturaSecuestroHomicidioPolitico : Bool) : Bool :=
  delitoPoliticoOMotivoHumanitario && !delitoContraAdminPublicaOGenocidioTorturaSecuestroHomicidioPolitico

/-- Art. 74: indulto presidencial requiere privación de libertad, buena conducta y `≥ 1` año adicional tras negativa previa. -/
def esperaReiteracionIndultoAniosArt74 : Anios := ⟨1⟩

def procedeSolicitudIndultoPresidencialArt74
    (privadoLibertad buenaConducta huboNegativaPrevia : Bool)
    (aniosAdicionalesCumplidos : Anios) (conductaEjemplar : Bool) : Bool :=
  privadoLibertad && buenaConducta &&
  (!huboNegativaPrevia || (decide (aniosAdicionalesCumplidos.valor ≥ esperaReiteracionIndultoAniosArt74.valor) && conductaEjemplar))

/-- Art. 76: internamiento psiquiátrico requiere inimputabilidad, informe técnico, plazo claro y egreso inmediato al término. -/
def internamientoPsiquiatricoValidoArt76
    (inimputableTrastorno informeTecnicoCompleto tiempoYCondicionesClaras : Bool) : Bool :=
  inimputableTrastorno && informeTecnicoCompleto && tiempoYCondicionesClaras

def debeEgresarInmediatoSinOrdenArt76 (tiempoInternamientoCulminado : Bool) : Bool :=
  tiempoInternamientoCulminado

/-- Art. 77: responsabilidad patrimonial integral en delitos de corrupción y lavado relacionado. -/
def respondeConTodosBienesReparacionArt77 (sentenciaEjecutoriadaCorrupcionOLavado : Bool) : Bool :=
  sentenciaEjecutoriadaCorrupcionOLavado

/-- Art. 78.2: cálculo exacto en centavos de reparación material en delitos hidrocarburíferos. -/
def reparacionHidrocarburiferaCentavosArt78_2
    (cantidadUnidades : Nat) (precioTerminalCentavos subsidioUnitarioCentavos : CentavosUSD)
    (costoInfraestructuraCentavos costoAmbientalCentavos : CentavosUSD) : CentavosUSD :=
  let valorProducto := cantidadUnidades * (2 * precioTerminalCentavos.valor + subsidioUnitarioCentavos.valor)
  ⟨valorProducto + costoInfraestructuraCentavos.valor + costoAmbientalCentavos.valor⟩

/-- Arts. 79–89: penas privativas de libertad por graves violaciones a DDHH y DIH. -/
def penaGenocidioArt79 : RangoPenaAnios := { minima := ⟨26⟩, maxima := ⟨30⟩ }
def penaEtnocidioArt80 : RangoPenaAnios := { minima := ⟨16⟩, maxima := ⟨19⟩ }
def penaExterminioArt81 : RangoPenaAnios := { minima := ⟨26⟩, maxima := ⟨30⟩ }
def penaEsclavitudArt82 : RangoPenaAnios := { minima := ⟨22⟩, maxima := ⟨26⟩ }

def penaDeportacionForzosaArt83 (objetoProtegerDerechosPoblacion : Bool) : Option RangoPenaAnios :=
  if objetoProtegerDerechosPoblacion then none
  else some { minima := ⟨22⟩, maxima := ⟨26⟩ }

def penaDesaparicionForzadaArt84 : RangoPenaAnios := { minima := ⟨22⟩, maxima := ⟨26⟩ }
def penaEjecucionExtrajudicialArt85 : RangoPenaAnios := { minima := ⟨22⟩, maxima := ⟨26⟩ }
def penaPersecucionArt86 : RangoPenaAnios := { minima := ⟨26⟩, maxima := ⟨30⟩ }
def penaApartheidArt87 : RangoPenaAnios := { minima := ⟨26⟩, maxima := ⟨30⟩ }

def penaAgresionArt88 (autorizadoCartaONU : Bool) : Option RangoPenaAnios :=
  if autorizadoCartaONU then none
  else some { minima := ⟨26⟩, maxima := ⟨30⟩ }

def penaLesaHumanidadArt89 : RangoPenaAnios := { minima := ⟨26⟩, maxima := ⟨30⟩ }

def evaluarPenaCrimenesInternacionalesArt79A89
    (codigoTipo : Nat) (excepcionAplica : Bool) : Option RangoPenaAnios :=
  match codigoTipo with
  | 79 => some penaGenocidioArt79
  | 80 => some penaEtnocidioArt80
  | 81 => some penaExterminioArt81
  | 82 => some penaEsclavitudArt82
  | 83 => penaDeportacionForzosaArt83 excepcionAplica
  | 84 => some penaDesaparicionForzadaArt84
  | 85 => some penaEjecucionExtrajudicialArt85
  | 86 => some penaPersecucionArt86
  | 87 => some penaApartheidArt87
  | 88 => penaAgresionArt88 excepcionAplica
  | 89 => some penaLesaHumanidadArt89
  | _ => none

/-- Art. 90: sanción de extinción a la persona jurídica en Sección Primera (DDHH/DIH). -/
def sancionExtincionPJArt90 (pjResponsableSeccionPrimera : Bool) : Bool :=
  pjResponsableSeccionPrimera

/-- Art. 91: configuración de trata de personas (en víctimas NNA no se exige medio comisivo). -/
def configuraTrataPersonasArt91
    (conductaCaptacionOTraslado finExplotacion medioComisivo victimaEsNNA : Bool) : Bool :=
  conductaCaptacionOTraslado && finExplotacion && (victimaEsNNA || medioComisivo)

/-- Art. 92: penas de trata de personas (`19–22`, `22–26`, `26–30`, `30–35` años). -/
def penaTrataPersonasArt92 : AgravanteTrataArt92 → RangoPenaAnios
  | .base => { minima := ⟨19⟩, maxima := ⟨22⟩ }
  | .grupoAtencionPrioritariaOVinculo => { minima := ⟨22⟩, maxima := ⟨26⟩ }
  | .lesionesOEnfermedadGravePermanente => { minima := ⟨26⟩, maxima := ⟨30⟩ }
  | .muerteVictima => { minima := ⟨30⟩, maxima := ⟨35⟩ }

/-- Art. 93: no punibilidad de la víctima de trata ni sanciones migratorias por actos derivados de su situación. -/
def victimaTrataEsPunibleArt93 (_resultadoDirectoDeTrata : Bool) : Bool :=
  false

/-- Art. 94: sanción a persona jurídica por trata: multa `100` a `1000` SBU y extinción. -/
def multaPJTrataArt94 : RangoMultaSBU := { minima := ⟨100⟩, maxima := ⟨1000⟩ }

def sancionPJTrataArt94 (pjResponsable : Bool) : Option (RangoMultaSBU × Bool) :=
  if pjResponsable then some (multaPJTrataArt94, true) else none

/-- Art. 95: extracción y tratamiento ilegal de órganos, tejidos y células. -/
def penaExtraccionIlegalOrganosArt95 (m : ModalidadOrganosArt95) (esProfesionalSalud : Bool) : RangoPenaAnios × Bool :=
  let rango := match m with
    | .organoVitalTejidoIrreproduciblePersonaViva => { minima := ⟨10⟩, maxima := ⟨13⟩ }
    | .organoVitalAtencionPrioritaria => { minima := ⟨13⟩, maxima := ⟨16⟩ }
    | .componenteNoVitalOTejidoReproducible => { minima := ⟨7⟩, maxima := ⟨10⟩ }
    | .sobreCadaver => { minima := ⟨7⟩, maxima := ⟨10⟩ }
    | .muerteVictima => { minima := ⟨22⟩, maxima := ⟨26⟩ }
  (rango, esProfesionalSalud)

/-- Art. 96: tráfico de órganos, tejidos, fluidos, células o sustancias corporales (`13–16` años). -/
def penaTraficoOrganosArt96 (fueraCasosPermitidos : Bool) : Option RangoPenaAnios :=
  if fueraCasosPermitidos then some { minima := ⟨13⟩, maxima := ⟨16⟩ } else none

/-- Art. 97: publicidad de tráfico ilegal de órganos (`7–10` años). -/
def penaPublicidadTraficoOrganosArt97 (promueveOPublicita : Bool) : Option RangoPenaAnios :=
  if promueveOPublicita then some { minima := ⟨7⟩, maxima := ⟨10⟩ } else none

/-- Art. 98: trasplante de órganos sin autorización (`3–5` años; NNA/discapacidad/adulto mayor `5–7` años). -/
def penaTrasplanteSinAutorizacionArt98 (victimaPrioritaria : Bool) : RangoPenaAnios :=
  if victimaPrioritaria then { minima := ⟨5⟩, maxima := ⟨7⟩ }
  else { minima := ⟨3⟩, maxima := ⟨5⟩ }

/-- Art. 99: turismo para extracción, tratamiento ilegal o tráfico de órganos (`7–10` años). -/
def penaTurismoOrganosArt99 (organizaOContrata : Bool) : Option RangoPenaAnios :=
  if organizaOContrata then some { minima := ⟨7⟩, maxima := ⟨10⟩ } else none

/-- Art. 100: explotación sexual (`13–16` años; agravada `16–19` años). -/
def penaExplotacionSexualArt100 (victimaVulnerableOVinculo : Bool) : RangoPenaAnios :=
  if victimaVulnerableOVinculo then { minima := ⟨16⟩, maxima := ⟨19⟩ }
  else { minima := ⟨13⟩, maxima := ⟨16⟩ }

/-- Art. 101: prostitución forzada (`13–16` años; incluye parientes hasta `4to` consanguinidad o `2do` afinidad). -/
def gradoConsanguinidadProstForzadaArt101 : Nat := 4
def gradoAfinidadProstForzadaArt101 : Nat := 2

def penaProstitucionForzadaArt101
    (vulnerabilidadOViolencia : Bool) (gradoConsanguinidad gradoAfinidad : Nat) (confianzaOAutoridad : Bool) : Option RangoPenaAnios :=
  let vinculoFamiliar :=
    (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadProstForzadaArt101) ||
    (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadProstForzadaArt101)
  if vulnerabilidadOViolencia || vinculoFamiliar || confianzaOAutoridad then
    some { minima := ⟨13⟩, maxima := ⟨16⟩ }
  else
    none

/-- Art. 102: turismo sexual (`7–10` años; NNA/vulnerabilidad/violencia/incapacidad: `10–13` años). -/
def penaTurismoSexualArt102 (nnaOViolenciaOVulnerabilidad : Bool) : RangoPenaAnios :=
  if nnaOViolenciaOVulnerabilidad then { minima := ⟨10⟩, maxima := ⟨13⟩ }
  else { minima := ⟨7⟩, maxima := ⟨10⟩ }

/-- Art. 103: pornografía NNA (`13–16` años; discapacidad/enfermedad grave: `16–19` años; familiar hasta `4to`/`2do` grado o autoridad/profesión: `22–26` años). -/
def gradoConsanguinidadPornografiaArt103 : Nat := 4
def gradoAfinidadPornografiaArt103 : Nat := 2

def esParienteAgravadoPornografiaArt103 (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  (gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadPornografiaArt103) ||
  (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadPornografiaArt103)

def penaPornografiaNNAArt103
    (agrav : AgravantePornografiaNNAArt103) (gradoConsanguinidad gradoAfinidad : Nat) : RangoPenaAnios :=
  match agrav with
  | .infractorFamiliarTutorAutoridadOProfesion => { minima := ⟨22⟩, maxima := ⟨26⟩ }
  | .victimaConDiscapacidadOEnfermedadGrave =>
    if esParienteAgravadoPornografiaArt103 gradoConsanguinidad gradoAfinidad then { minima := ⟨22⟩, maxima := ⟨26⟩ }
    else { minima := ⟨16⟩, maxima := ⟨19⟩ }
  | .base =>
    if esParienteAgravadoPornografiaArt103 gradoConsanguinidad gradoAfinidad then { minima := ⟨22⟩, maxima := ⟨26⟩ }
    else { minima := ⟨13⟩, maxima := ⟨16⟩ }

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % del Bloque01 (106/106 unidades)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-3", categoria := .estandar_abierto { unidadId := "art-3", conceptoIndeterminado := "Necesidad estricta e insuficiencia de mecanismos extrapenales (mínima intervención penal)", motivoAbstencion := "La suficiencia de los mecanismos extrapenales y la estricta necesidad de la intervención penal requieren ponderación valorativa en cada política o caso concreto.", autoridadInterprete := "Asamblea Nacional y Jueces y Tribunales de Garantías Penales" }, resumen := "Principio de mínima intervención penal como último recurso.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_determinista, resumen := "Dignidad humana de intervinientes y prohibición absoluta de hacinamiento penitenciario.", funcionesAsociadas := ["hacinamientoPermitidoArt4", "tratoDignoPPLValidoArt4"] }
  , { unidadId := "art-5", categoria := .regla_derrotable, resumen := "Veintiún principios rectores del debido proceso penal, incluyendo no reformatio in peius y non bis in idem.", funcionesAsociadas := ["PrincipioDebidoProcesoArt5", "empeorarSituacionRecurrentePermitidoArt5", "dobleJuzgamientoPenalPermitidoArt5", "principioDebidoProcesoAplicaArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Garantías en privación de libertad: audiencia en 24h en flagrancia, presunción de minoría de edad y prohibición de aislamiento/tortura.", funcionesAsociadas := ["garantiasPrivacionLibertadCumplidasArt6"] }
  , { unidadId := "art-7", categoria := .regla_derrotable, resumen := "Separación de PPL según criterios legales sin discriminación ni agravamiento de trato.", funcionesAsociadas := ["separacionPPLValidaArt7"] }
  , { unidadId := "art-8", categoria := .no_operativa, resumen := "Principio programático de tratamiento rehabilitador según necesidades, capacidades y habilidades de la PPL.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Carácter integral, individual y voluntario de la participación en programas de rehabilitación.", funcionesAsociadas := ["participacionProgramasCPLValidaArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Prohibición de privación de libertad en lugares no autorizados o derivada de disciplina administrativa.", funcionesAsociadas := ["privacionLibertadAutorizadaArt10"] }
  , { unidadId := "art-11", categoria := .regla_derrotable, resumen := "Doce derechos de la víctima en el proceso penal y prohibición de obligarla a comparecer.", funcionesAsociadas := ["DerechoVictimaArt11", "obligacionComparecenciaVictimaPermitidaArt11"] }
  , { unidadId := "art-12", categoria := .regla_mixta, resumen := "Dieciséis derechos de las PPL: sufragio, prohibición de retiro de visitas como sanción y libertad inmediata.", funcionesAsociadas := ["sufragioPPLPermitidoArt12", "restriccionVisitaPPLValidaArt12", "libertadInmediataPPLProcedeArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Interpretación estricta conforme a Constitución y DDHH con prohibición absoluta de analogía extensiva.", funcionesAsociadas := ["analogiaPenalPermitidaArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Ámbito espacial de aplicación territorial, extraterritorial, naves/aeronaves y reciprocidad militar.", funcionesAsociadas := ["AmbitoEspacialArt14", "aplicaCOIPEnEspacioArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Ámbito personal aplicable a toda persona nacional o extranjera.", funcionesAsociadas := ["aplicaCOIPAPersonaArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Ámbito temporal, retroactividad benigna de oficio e imprescriptibilidad de graves crímenes y corrupción.", funcionesAsociadas := ["DelitoImprescriptibleArt16", "esDelitoImprescriptibleArt16", "aplicaLeyPosteriorMasBenignaArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable, resumen := "Ámbito material exclusivo del COIP salvo niñez/adolescencia, consumidores y preceptos administrativos de tránsito.", funcionesAsociadas := ["infraccionPenalValidaPorMateriaArt17"] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Definición de infracción penal como conducta típica, antijurídica y culpable sancionada en el COIP.", funcionesAsociadas := ["esInfraccionPenalArt18"] }
  , { unidadId := "art-19", categoria := .definicion, resumen := "Clasificación bipartita de las infracciones penales en delitos y contravenciones.", funcionesAsociadas := ["TipoInfraccionArt19", "esDelitoArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Concurso real de delitos con tope general de 40 años y excepcional de 60 años para 3 o más delitos dolosos.", funcionesAsociadas := ["penaConcursoRealAniosArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Concurso ideal de infracciones: aplicación de la pena de la infracción más grave.", funcionesAsociadas := ["penaConcursoIdealAniosArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Conducta penalmente relevante y prohibición de derecho penal de autor.", funcionesAsociadas := ["conductaPenalmenteRelevanteArt22"] }
  , { unidadId := "art-23", categoria := .definicion, resumen := "Modalidades de acción, omisión y equivalencia de comisión por omisión con deber jurídico.", funcionesAsociadas := ["ModalidadConductaArt23", "equivaleACausarResultadoArt23"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Exclusión de la conducta por fuerza física irresistible, movimientos reflejos o plena inconciencia.", funcionesAsociadas := ["CausaExclusionConductaArt24", "existeConductaPenalArt24"] }
  , { unidadId := "art-25", categoria := .definicion, resumen := "Definición de tipicidad como descripción de los elementos de conductas penalmente relevantes.", funcionesAsociadas := [] }
  , { unidadId := "art-26", categoria := .regla_mixta, resumen := "Definición de dolo y sanción del delito preterintencional con dos tercios de la pena.", funcionesAsociadas := ["penaPreterintencionalArt26"] }
  , { unidadId := "art-27", categoria := .definicion, resumen := "Definición de culpa por infracción al deber objetivo de cuidado punible solo si tipificada.", funcionesAsociadas := ["esCulpaPunibleArt27"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Definición de omisión dolosa y requisitos de la posición de garante.", funcionesAsociadas := ["enPosicionDeGaranteArt28"] }
  , { unidadId := "art-28-1", categoria := .regla_determinista, resumen := "Efectos del error de tipo invencible (eximente o excluye agravante) y vencible (culpa si existe).", funcionesAsociadas := ["ModalidadErrorTipoArt28_1", "ResultadoErrorTipoArt28_1", "efectoErrorDeTipoArt28_1"] }
  , { unidadId := "art-29", categoria := .definicion, resumen := "Definición de antijuridicidad como amenaza o lesión sin justa causa a bien jurídico protegido.", funcionesAsociadas := ["esConductaAntijuridicaArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Causas de exclusión de antijuridicidad: estado de necesidad, legítima defensa, orden legítima y deber legal.", funcionesAsociadas := ["CausaJustificacionArt30", "estaJustificadaConductaArt30"] }
  , { unidadId := "art-30-1", categoria := .regla_determinista, resumen := "Cumplimiento del deber legal de Policía Nacional, FFAA y Cuerpo de Seguridad Penitenciaria.", funcionesAsociadas := ["cumplimientoDeberFuerzasSeguridadArt30_1"] }
  , { unidadId := "art-30-2", categoria := .regla_determinista, resumen := "Cumplimiento del deber legal de entidades complementarias de seguridad ciudadana.", funcionesAsociadas := ["cumplimientoDeberEntidadesComplementariasArt30_2"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Exceso en causas de exclusión sancionado con pena mínima reducida en un tercio.", funcionesAsociadas := ["penaExcesoJustificacionArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Tres requisitos concurrentes para configurar el estado de necesidad justificante.", funcionesAsociadas := ["existeEstadoDeNecesidadArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Tres requisitos concurrentes para configurar la legítima defensa.", funcionesAsociadas := ["existeLegitimaDefensaArt33"] }
  , { unidadId := "art-34", categoria := .definicion, resumen := "Definición de culpabilidad por imputabilidad y conocimiento de antijuridicidad.", funcionesAsociadas := ["esCulpableArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Causas de inculpabilidad: error de prohibición invencible y trastorno mental comprobados.", funcionesAsociadas := ["exentoPorInculpabilidadArt35"] }
  , { unidadId := "art-35-1", categoria := .regla_determinista, resumen := "Error de prohibición invencible (exento) y vencible (pena mínima reducida en un tercio).", funcionesAsociadas := ["TipoErrorProhibicionArt35_1", "penaErrorProhibicionArt35_1"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Trastorno mental: inimputabilidad con medida de seguridad o atenuación en un tercio de pena mínima.", funcionesAsociadas := ["EstadoTrastornoMentalArt36", "penaTrastornoMentalArt36"] }
  , { unidadId := "art-37", categoria := .regla_derrotable, resumen := "Efectos de embriaguez o intoxicación según caso fortuito o premeditación (salvo delitos de tránsito).", funcionesAsociadas := ["EstadoIntoxicacionArt37", "EfectoIntoxicacionArt37", "efectoEmbriaguezArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Menores de 18 años en conflicto con la ley penal sometidos al CONA.", funcionesAsociadas := ["sometidoACONAPorEdadArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Tentativa sancionada con 1/3 a 2/3 del delito consumado; contravenciones solo punibles consumadas.", funcionesAsociadas := ["rangoPenaTentativaArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista, resumen := "Desistimiento y arrepentimiento eficaz eximen de responsabilidad por tentativa.", funcionesAsociadas := ["exentoTentativaPorDesistimientoArt40"] }
  , { unidadId := "art-41", categoria := .definicion, resumen := "Participación en calidad de autores o cómplices e incomunicabilidad de circunstancias personales.", funcionesAsociadas := ["RolParticipacionArt41", "circunstanciaPersonalAplicaAOtroParticipeArt41"] }
  , { unidadId := "art-42", categoria := .definicion, resumen := "Modalidades de autoría directa, mediata y coautoría.", funcionesAsociadas := ["ModalidadAutoriaArt42", "esAutorArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Complicidad dolosa sancionada de 1/3 a 1/2 de pena del autor; excluida en delitos culposos.", funcionesAsociadas := ["rangoPenaCompliceArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Aplicación de circunstancias: 2+ atenuantes reducen mínimo en 1/3; 1+ agravante aumenta máximo en 1/3.", funcionesAsociadas := ["rangoPenaConCircunstanciasArt44"] }
  , { unidadId := "art-45", categoria := .definicion, resumen := "Catálogo de circunstancias atenuantes generales y de personas jurídicas.", funcionesAsociadas := ["AtenuanteArt45", "esAtenuantePersonaJuridicaArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Atenuante trascendental por cooperación eficaz: un tercio de la pena sin agravantes.", funcionesAsociadas := ["penaAtenuanteTrascendentalArt46"] }
  , { unidadId := "art-48", categoria := .definicion, resumen := "Nueve agravantes específicas contra integridad sexual, reproductiva y libertad personal.", funcionesAsociadas := ["AgravanteIntegridadArt48", "aplicaAgravanteIntegridadArt48"] }
  , { unidadId := "art-48-1", categoria := .definicion, resumen := "Dos agravantes específicas por calidad de la víctima o beneficio ilícito con su inmueble.", funcionesAsociadas := ["AgravanteEspecificaArt48_1", "aplicaAgravanteEspecificaArt48_1"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Responsabilidad penal de personas jurídicas y 11 requisitos mínimos de sistemas de integridad.", funcionesAsociadas := ["personaJuridicaPenalmenteResponsableArt49", "sistemaIntegridadCumpleMinimosArt49"] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Subsistencia de responsabilidad penal de persona jurídica frente a fusión, liquidación o muerte de naturales.", funcionesAsociadas := ["subsisteResponsabilidadPJArt50"] }
  , { unidadId := "art-51", categoria := .definicion, resumen := "Definición de pena como restricción legal de libertad o derechos impuesta en sentencia ejecutoriada.", funcionesAsociadas := [] }
  , { unidadId := "art-52", categoria := .no_operativa, resumen := "Finalidad de prevención general, desarrollo progresivo de derechos y reparación, excluyendo neutralización.", funcionesAsociadas := [] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Legalidad, determinación temporal de la pena y proscripción de penas indefinidas.", funcionesAsociadas := ["penaDeterminadaValidaArt53"] }
  , { unidadId := "art-54", categoria := .estandar_abierto { unidadId := "art-54", conceptoIndeterminado := "Individualización judicial de la pena", motivoAbstencion := "La ponderación individualizada de circunstancias del hecho, vulnerabilidad de la víctima y grado de participación carece de fórmula numérica fija.", autoridadInterprete := "Jueces y Tribunales de Garantías Penales" }, resumen := "Criterios cualitativos de individualización judicial de la pena.", funcionesAsociadas := [] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Acumulación de penas privativas (tope 40/60 años) y acumulación de multas hasta el doble de la máxima.", funcionesAsociadas := ["acumulacionPenaPrivativaArt55", "acumulacionMultasSBUArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Interdicción civil desde sentencia ejecutoriada con excepción de sucesión por causa de muerte.", funcionesAsociadas := ["puedeDisponerBienesInterdictoArt56"] }
  , { unidadId := "art-58", categoria := .definicion, resumen := "Clasificación de penas en privativas, no privativas y restrictivas de propiedad.", funcionesAsociadas := ["ClasificacionPenaArt58"] }
  , { unidadId := "art-60", categoria := .definicion, resumen := "Catálogo de catorce penas no privativas de libertad.", funcionesAsociadas := ["PenaNoPrivativaArt60"] }
  , { unidadId := "art-61", categoria := .regla_derrotable, resumen := "Expulsión de extranjeros por 10 años, plazo de 15 días y excepciones por protección o vínculo de 2 años.", funcionesAsociadas := ["procedeExpulsionExtranjeroArt61", "resolucionExpulsionEnPlazoArt61", "duracionProhibicionRetornoArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Tratamiento o curso obligatorio para delitos sexuales contra mujeres, niñas, niños o adolescentes.", funcionesAsociadas := ["tratamientoPsicologicoObligatorioArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Servicio comunitario con topes de 240h, 180h y 120h, máximo 3h diarias y mínimo 15h semanales.", funcionesAsociadas := ["CategoriaInfraccionServicioComunitarioArt63", "topeHorasServicioComunitarioArt63", "servicioComunitarioValidoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Prohibición de ejercer patria potestad o guardas durante el tiempo dispuesto en sentencia.", funcionesAsociadas := ["ejercicioPatriaPotestadPermitidoArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Inhabilitación profesional o de cargo público, con regla del duplo para funcionarios en aduaneros o PI.", funcionesAsociadas := ["inhabilitacionProfesionalAniosArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Obligación de permanecer en domicilio o lugar determinado conforme a sentencia.", funcionesAsociadas := ["cumpleProhibicionSalirDomicilioArt66"] }
  , { unidadId := "art-67", categoria := .no_operativa, resumen := "Remisión de la duración de suspensión de licencia al tipo específico de cada infracción de tránsito.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Pérdida de derechos de participación entre 10 y 25 años en delitos de corrupción y crimen organizado.", funcionesAsociadas := ["perdidaDerechosCorrupcionEnRangoArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable, resumen := "Penas restrictivas de propiedad: modalidades de multa (servicio hasta 6 meses) y comiso solo en dolosos.", funcionesAsociadas := ["ModalidadMultaArt69", "comisoPenalProcedeArt69", "modalidadMultaPermitidaArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Escala de multas en quince tramos desde 25 % de un SBU hasta 1500 SBU según pena privativa.", funcionesAsociadas := ["TramoPenaMultaArt70", "ResultadoMultaArt70", "multaSegunTramoPenaArt70"] }
  , { unidadId := "art-71", categoria := .definicion, resumen := "Catálogo de siete penas específicas aplicables a personas jurídicas.", funcionesAsociadas := ["PenaPersonaJuridicaArt71"] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Siete causas de extinción de la pena.", funcionesAsociadas := ["CausaExtincionPenaArt72", "penaExtinguidaArt72"] }
  , { unidadId := "art-72-1", categoria := .regla_determinista, resumen := "Suspensión de prescripción de acción y pena durante extradición pasiva ejecutada.", funcionesAsociadas := ["prescripcionSuspendidaPorExtradicionArt72_1"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Amnistía e indulto por Asamblea Nacional con prohibición en administración pública y crímenes graves.", funcionesAsociadas := ["procedeAmnistiaOIndultoAsambleaArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Indulto presidencial y espera mínima de 1 año adicional tras negativa previa.", funcionesAsociadas := ["procedeSolicitudIndultoPresidencialArt74"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Internamiento psiquiátrico por inimputabilidad y egreso inmediato al concluir plazo sin orden judicial.", funcionesAsociadas := ["internamientoPsiquiatricoValidoArt76", "debeEgresarInmediatoSinOrdenArt76"] }
  , { unidadId := "art-77", categoria := .regla_mixta, resumen := "Reparación integral de la víctima y responsabilidad con todos los bienes en corrupción y lavado.", funcionesAsociadas := ["respondeConTodosBienesReparacionArt77"] }
  , { unidadId := "art-77-1", categoria := .estandar_abierto { unidadId := "art-77-1", conceptoIndeterminado := "Reparación transformadora restitutiva y correctiva", motivoAbstencion := "La determinación del efecto correctivo y transformador según la gravedad del caso concreto requiere valoración judicial abierta.", autoridadInterprete := "Jueces y Tribunales de Garantías Penales" }, resumen := "Reparación transformadora con efecto restitutivo y correctivo.", funcionesAsociadas := [] }
  , { unidadId := "art-78", categoria := .definicion, resumen := "Cinco formas no excluyentes de reparación integral, individual o colectiva.", funcionesAsociadas := ["FormaReparacionIntegralArt78"] }
  , { unidadId := "art-78-1", categoria := .definicion, resumen := "Tres medidas especiales de reparación en femicidio y violencia contra mujeres.", funcionesAsociadas := ["MedidaReparacionGeneroArt78_1"] }
  , { unidadId := "art-78-2", categoria := .regla_determinista, resumen := "Fórmula de reparación material en delitos hidrocarburíferos: cantidad por (2*precio terminal + subsidio).", funcionesAsociadas := ["reparacionHidrocarburiferaCentavosArt78_2"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Genocidio sancionado con pena privativa de libertad de 26 a 30 años.", funcionesAsociadas := ["penaGenocidioArt79", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Etnocidio sancionado con pena privativa de libertad de 16 a 19 años.", funcionesAsociadas := ["penaEtnocidioArt80", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Exterminio sancionado con pena privativa de libertad de 26 a 30 años.", funcionesAsociadas := ["penaExterminioArt81", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Esclavitud sancionada con pena privativa de libertad de 22 a 26 años.", funcionesAsociadas := ["penaEsclavitudArt82", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-83", categoria := .regla_derrotable, resumen := "Deportación o traslado forzoso sancionado con 22 a 26 años salvo protección de derechos.", funcionesAsociadas := ["penaDeportacionForzosaArt83", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Desaparición forzada sancionada con pena privativa de libertad de 22 a 26 años.", funcionesAsociadas := ["penaDesaparicionForzadaArt84", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Ejecución extrajudicial sancionada con pena privativa de libertad de 22 a 26 años.", funcionesAsociadas := ["penaEjecucionExtrajudicialArt85", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Persecución sancionada con pena privativa de libertad de 26 a 30 años.", funcionesAsociadas := ["penaPersecucionArt86", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Apartheid sancionado con pena privativa de libertad de 26 a 30 años.", funcionesAsociadas := ["penaApartheidArt87", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-88", categoria := .regla_derrotable, resumen := "Agresión sancionada con 26 a 30 años fuera de los casos previstos en la Carta de la ONU.", funcionesAsociadas := ["penaAgresionArt88", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-89", categoria := .regla_determinista, resumen := "Delitos de lesa humanidad sancionados con pena privativa de libertad de 26 a 30 años.", funcionesAsociadas := ["penaLesaHumanidadArt89", "evaluarPenaCrimenesInternacionalesArt79A89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Sanción de extinción para personas jurídicas responsables de graves violaciones a DDHH y DIH.", funcionesAsociadas := ["sancionExtincionPJArt90"] }
  , { unidadId := "art-91", categoria := .definicion, resumen := "Definición de trata de personas y sus ocho modalidades de explotación; inexigibilidad de medio en NNA.", funcionesAsociadas := ["ModalidadExplotacionTrataArt91", "configuraTrataPersonasArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Sanción de trata de personas en cuatro tramos de 19–22, 22–26, 26–30 y 30–35 años.", funcionesAsociadas := ["AgravanteTrataArt92", "penaTrataPersonasArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Principio de no punibilidad de la víctima de trata ni sanciones migratorias derivadas.", funcionesAsociadas := ["victimaTrataEsPunibleArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Sanción a persona jurídica por trata: multa de 100 a 1000 SBU y extinción.", funcionesAsociadas := ["sancionPJTrataArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Extracción y tratamiento ilegal de órganos o tejidos (7–10, 10–13, 13–16 y 22–26 años) e inhabilitación.", funcionesAsociadas := ["ModalidadOrganosArt95", "penaExtraccionIlegalOrganosArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Tráfico de órganos, tejidos, fluidos, células o sustancias corporales sancionado de 13 a 16 años.", funcionesAsociadas := ["penaTraficoOrganosArt96"] }
  , { unidadId := "art-97", categoria := .regla_determinista, resumen := "Publicidad o facilitación de tráfico ilegal de órganos sancionada de 7 a 10 años.", funcionesAsociadas := ["penaPublicidadTraficoOrganosArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Trasplante sin autorización sancionado de 3 a 5 años (5 a 7 años en NNA, discapacidad o adultos mayores).", funcionesAsociadas := ["penaTrasplanteSinAutorizacionArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Turismo para extracción, tratamiento o tráfico ilegal de órganos sancionado de 7 a 10 años.", funcionesAsociadas := ["penaTurismoOrganosArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Explotación sexual sancionada de 13 a 16 años y agravada de 16 a 19 años.", funcionesAsociadas := ["penaExplotacionSexualArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Prostitución forzada sancionada de 13 a 16 años (hasta 4to grado consanguinidad o 2do afinidad).", funcionesAsociadas := ["penaProstitucionForzadaArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Turismo sexual sancionado de 7 a 10 años y de 10 a 13 años con víctimas NNA, vulnerables o violencia.", funcionesAsociadas := ["penaTurismoSexualArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Pornografía NNA sancionada de 13–16, 16–19 y 22–26 años (parientes hasta 4to/2do grado o autoridad).", funcionesAsociadas := ["AgravantePornografiaNNAArt103", "esParienteAgravadoPornografiaArt103", "penaPornografiaNNAArt103"] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coip_b1_hacinamiento_siempre_prohibido_art4 :
    ∀ (motivo : Bool), hacinamientoPermitidoArt4 motivo = false := by
  intro motivo
  rfl

theorem thm_coip_b1_analogia_penal_siempre_prohibida_art13 :
    ∀ (b : Bool), analogiaPenalPermitidaArt13 b = false := by
  intro b
  rfl

theorem thm_coip_b1_concurso_real_nunca_excede_60_ni_doble_art20 :
    ∀ (n : Nat) (dol : Bool) (suma grave : Anios),
      (penaConcursoRealAniosArt20 n dol suma grave).valor ≤ 60 ∧
      (penaConcursoRealAniosArt20 n dol suma grave).valor ≤ 2 * grave.valor := by
  intro n dol suma grave
  unfold penaConcursoRealAniosArt20 topeGeneralConcursoAniosArt20 topeExcepcionalConcursoAniosArt20
  split
  · constructor
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)
  · constructor
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _) (by decide))
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem thm_coip_b1_victima_trata_nunca_punible_art93 :
    ∀ (b : Bool), victimaTrataEsPunibleArt93 b = false := by
  intro b
  rfl

theorem thm_coip_b1_menor_de_18_siempre_al_cona_art38 :
    ∀ (e : Anios), e.valor < 18 → sometidoACONAPorEdadArt38 e = true := by
  intro e h
  unfold sometidoACONAPorEdadArt38 edadMayoriaPenalAniosArt38
  simp [h]

theorem thm_coip_b1_reparacion_hidrocarburifera_monotona_art78_2 :
    ∀ (q1 q2 : Nat) (p s ci ca : CentavosUSD),
      q1 ≤ q2 →
      (reparacionHidrocarburiferaCentavosArt78_2 q1 p s ci ca).valor ≤
      (reparacionHidrocarburiferaCentavosArt78_2 q2 p s ci ca).valor := by
  intro q1 q2 p s ci ca hq
  unfold reparacionHidrocarburiferaCentavosArt78_2
  exact Nat.add_le_add_right (Nat.add_le_add_right (Nat.mul_le_mul_right _ hq) _) _

theorem thm_coip_b1_acumulacion_multas_acotada_art55 :
    ∀ (s m : SBU),
      (acumulacionMultasSBUArt55 s m).cantidad ≤ 2 * m.cantidad := by
  intro s m
  unfold acumulacionMultasSBUArt55
  exact Nat.min_le_right s.cantidad (2 * m.cantidad)

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    hacinamientoPermitidoArt4 true = false ∧
    tratoDignoPPLValidoArt4 false true = true ∧
    tratoDignoPPLValidoArt4 true true = false ∧
    empeorarSituacionRecurrentePermitidoArt5 true = false ∧
    empeorarSituacionRecurrentePermitidoArt5 false = true ∧
    dobleJuzgamientoPenalPermitidoArt5 true true false = false ∧
    dobleJuzgamientoPenalPermitidoArt5 true true true = true ∧
    principioDebidoProcesoAplicaArt5 .legalidad = true ∧
    garantiasPrivacionLibertadCumplidasArt6 ⟨1⟩ ⟨23⟩ true true false = true ∧
    garantiasPrivacionLibertadCumplidasArt6 ⟨1⟩ ⟨24⟩ true true false = true ∧
    garantiasPrivacionLibertadCumplidasArt6 ⟨1⟩ ⟨25⟩ true true false = false ∧
    garantiasPrivacionLibertadCumplidasArt6 ⟨0⟩ ⟨30⟩ false false false = true ∧
    garantiasPrivacionLibertadCumplidasArt6 ⟨1⟩ ⟨10⟩ true false false = false ∧
    separacionPPLValidaArt7 true false = true ∧
    separacionPPLValidaArt7 true true = false ∧
    participacionProgramasCPLValidaArt9 true true true = true ∧
    participacionProgramasCPLValidaArt9 true true false = false ∧
    privacionLibertadAutorizadaArt10 true false = true ∧
    privacionLibertadAutorizadaArt10 true true = false ∧
    obligacionComparecenciaVictimaPermitidaArt11 .noRevictimizacion = false ∧
    sufragioPPLPermitidoArt12 false = true ∧
    sufragioPPLPermitidoArt12 true = false ∧
    restriccionVisitaPPLValidaArt12 false true = true ∧
    restriccionVisitaPPLValidaArt12 true true = false ∧
    libertadInmediataPPLProcedeArt12 true true = true ∧
    libertadInmediataPPLProcedeArt12 true false = false ∧
    analogiaPenalPermitidaArt13 true = false ∧
    aplicaCOIPEnEspacioArt14 .territorioNacional true = true ∧
    aplicaCOIPEnEspacioArt14 .extranjeroContraEcuatorianoSinJuzgamiento false = false ∧
    aplicaCOIPAPersonaArt15 true = true ∧
    esDelitoImprescriptibleArt16 .peculado = true ∧
    aplicaLeyPosteriorMasBenignaArt16 true = true ∧
    infraccionPenalValidaPorMateriaArt17 false true = true ∧
    infraccionPenalValidaPorMateriaArt17 false false = false ∧
    esInfraccionPenalArt18 true true true true = true ∧
    esInfraccionPenalArt18 true true false true = false ∧
    esDelitoArt19 .delito = true ∧
    esDelitoArt19 .contravencion = false := by
  decide

example :
    penaConcursoRealAniosArt20 2 true ⟨50⟩ ⟨30⟩ = ⟨40⟩ ∧
    penaConcursoRealAniosArt20 3 true ⟨40⟩ ⟨30⟩ = ⟨40⟩ ∧
    penaConcursoRealAniosArt20 3 true ⟨41⟩ ⟨30⟩ = ⟨41⟩ ∧
    penaConcursoRealAniosArt20 3 true ⟨70⟩ ⟨35⟩ = ⟨60⟩ ∧
    penaConcursoRealAniosArt20 3 true ⟨50⟩ ⟨20⟩ = ⟨40⟩ ∧
    penaConcursoIdealAniosArt21 ⟨10⟩ ⟨13⟩ = ⟨13⟩ ∧
    conductaPenalmenteRelevanteArt22 true false = true ∧
    conductaPenalmenteRelevanteArt22 true true = false ∧
    equivaleACausarResultadoArt23 .omisionImpropiaConDeberJuridico true = true ∧
    equivaleACausarResultadoArt23 .omisionSimple true = false ∧
    existeConductaPenalArt24 .ninguna false = true ∧
    existeConductaPenalArt24 .fuerzaFisicaIrresistible true = false ∧
    penaPreterintencionalArt26 9 true = 6 ∧
    penaPreterintencionalArt26 9 false = 9 ∧
    esCulpaPunibleArt27 true true = true ∧
    esCulpaPunibleArt27 true false = false ∧
    enPosicionDeGaranteArt28 true true = true ∧
    enPosicionDeGaranteArt28 true false = false ∧
    efectoErrorDeTipoArt28_1 .invencibleElementoObjetivo true = .sinInfraccionPenal ∧
    efectoErrorDeTipoArt28_1 .invencibleAgravanteOCalificante true = .excluyeAgravanteOCalificante ∧
    efectoErrorDeTipoArt28_1 .vencible true = .persisteCulposaSiTipificada ∧
    efectoErrorDeTipoArt28_1 .vencible false = .sinInfraccionPenal ∧
    esConductaAntijuridicaArt29 true false = true ∧
    esConductaAntijuridicaArt29 true true = false ∧
    estaJustificadaConductaArt30 .legitimaDefensa true = true ∧
    estaJustificadaConductaArt30 .ninguna true = false ∧
    cumplimientoDeberFuerzasSeguridadArt30_1 true true true true = true ∧
    cumplimientoDeberFuerzasSeguridadArt30_1 true true true false = false ∧
    cumplimientoDeberEntidadesComplementariasArt30_2 true true true true = true ∧
    cumplimientoDeberEntidadesComplementariasArt30_2 true true false true = false ∧
    penaExcesoJustificacionArt31 9 = 6 ∧
    existeEstadoDeNecesidadArt32 true true true = true ∧
    existeEstadoDeNecesidadArt32 true false true = false ∧
    existeLegitimaDefensaArt33 true true true = true ∧
    existeLegitimaDefensaArt33 true true false = false ∧
    esCulpableArt34 true true = true ∧
    esCulpableArt34 false true = false ∧
    exentoPorInculpabilidadArt35 true false true = true ∧
    exentoPorInculpabilidadArt35 true false false = false := by
  decide

example :
    penaErrorProhibicionArt35_1 .sinError 9 = 9 ∧
    penaErrorProhibicionArt35_1 .invencible 9 = 0 ∧
    penaErrorProhibicionArt35_1 .vencible 9 = 6 ∧
    penaTrastornoMentalArt36 .imputablePleno 9 = (9, false) ∧
    penaTrastornoMentalArt36 .capacidadDisminuida 9 = (6, false) ∧
    penaTrastornoMentalArt36 .incapacidadTotalComprenderODeterminarse 9 = (0, true) ∧
    efectoEmbriaguezArt37 true .fortuitoPrivacionTotal = none ∧
    efectoEmbriaguezArt37 false .fortuitoPrivacionTotal = some .sinResponsabilidad ∧
    efectoEmbriaguezArt37 false .fortuitoDisminucionConsiderable = some .penaMinimaReducidaUnTercio ∧
    efectoEmbriaguezArt37 false .premeditadaParaDelinquirODisculpa = some .agravanteObligatoria ∧
    sometidoACONAPorEdadArt38 ⟨17⟩ = true ∧
    sometidoACONAPorEdadArt38 ⟨18⟩ = false ∧
    sometidoACONAPorEdadArt38 ⟨19⟩ = false ∧
    rangoPenaTentativaArt39 .delito false 9 = some (3, 6) ∧
    rangoPenaTentativaArt39 .contravencion false 9 = none ∧
    rangoPenaTentativaArt39 .contravencion true 9 = some (9, 9) ∧
    exentoTentativaPorDesistimientoArt40 true = true ∧
    exentoTentativaPorDesistimientoArt40 false = false ∧
    circunstanciaPersonalAplicaAOtroParticipeArt41 .autor .complice = false ∧
    esAutorArt42 .coautoriaActoPrincipal = true ∧
    rangoPenaCompliceArt43 true 12 = some (4, 6) ∧
    rangoPenaCompliceArt43 false 12 = none ∧
    rangoPenaConCircunstanciasArt44 1 0 6 9 = (6, 9) ∧
    rangoPenaConCircunstanciasArt44 2 0 6 9 = (4, 4) ∧
    rangoPenaConCircunstanciasArt44 2 1 6 9 = (12, 12) ∧
    esAtenuantePersonaJuridicaArt45 .pjSistemaIntegridadPrevioAlDelito = true ∧
    esAtenuantePersonaJuridicaArt45 .colaboracionEficazInvestigacion = false ∧
    penaAtenuanteTrascendentalArt46 true 0 9 = 3 ∧
    penaAtenuanteTrascendentalArt46 true 1 9 = 9 ∧
    aplicaAgravanteIntegridadArt48 .parteNucleoFamiliar = true ∧
    aplicaAgravanteEspecificaArt48_1 .beneficioEconomicoIlicitoInmuebleVictima = true ∧
    personaJuridicaPenalmenteResponsableArt49 true true true false = true ∧
    personaJuridicaPenalmenteResponsableArt49 true true true true = false ∧
    sistemaIntegridadCumpleMinimosArt49 10 = false ∧
    sistemaIntegridadCumpleMinimosArt49 11 = true ∧
    sistemaIntegridadCumpleMinimosArt49 12 = true ∧
    subsisteResponsabilidadPJArt50 true true true = true ∧
    penaDeterminadaValidaArt53 true true = true ∧
    penaDeterminadaValidaArt53 false true = false := by
  decide

example :
    acumulacionPenaPrivativaArt55 2 true ⟨50⟩ ⟨30⟩ = ⟨40⟩ ∧
    acumulacionPenaPrivativaArt55 3 true ⟨40⟩ ⟨30⟩ = ⟨40⟩ ∧
    acumulacionPenaPrivativaArt55 3 true ⟨41⟩ ⟨30⟩ = ⟨41⟩ ∧
    acumulacionPenaPrivativaArt55 3 true ⟨70⟩ ⟨35⟩ = ⟨60⟩ ∧
    acumulacionMultasSBUArt55 ⟨50⟩ ⟨20⟩ = ⟨40⟩ ∧
    acumulacionMultasSBUArt55 ⟨30⟩ ⟨20⟩ = ⟨30⟩ ∧
    puedeDisponerBienesInterdictoArt56 true false = false ∧
    puedeDisponerBienesInterdictoArt56 true true = true ∧
    procedeExpulsionExtranjeroArt61 true false ⟨1⟩ false = true ∧
    procedeExpulsionExtranjeroArt61 true false ⟨2⟩ false = false ∧
    procedeExpulsionExtranjeroArt61 true false ⟨3⟩ false = false ∧
    procedeExpulsionExtranjeroArt61 true true ⟨5⟩ true = true ∧
    resolucionExpulsionEnPlazoArt61 ⟨14⟩ = true ∧
    resolucionExpulsionEnPlazoArt61 ⟨15⟩ = true ∧
    resolucionExpulsionEnPlazoArt61 ⟨16⟩ = false ∧
    duracionProhibicionRetornoArt61 true = ⟨10⟩ ∧
    tratamientoPsicologicoObligatorioArt62 true true = true ∧
    tratamientoPsicologicoObligatorioArt62 true false = false ∧
    servicioComunitarioValidoArt63 .delitoGeneral ⟨240⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    servicioComunitarioValidoArt63 .delitoGeneral ⟨241⟩ ⟨3⟩ ⟨15⟩ false = false ∧
    servicioComunitarioValidoArt63 .penaHastaSeisMeses ⟨180⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    servicioComunitarioValidoArt63 .penaHastaSeisMeses ⟨181⟩ ⟨3⟩ ⟨15⟩ false = false ∧
    servicioComunitarioValidoArt63 .contravencion ⟨120⟩ ⟨3⟩ ⟨15⟩ false = true ∧
    servicioComunitarioValidoArt63 .contravencion ⟨121⟩ ⟨3⟩ ⟨15⟩ false = false ∧
    servicioComunitarioValidoArt63 .contravencion ⟨120⟩ ⟨4⟩ ⟨15⟩ false = false ∧
    servicioComunitarioValidoArt63 .contravencion ⟨120⟩ ⟨3⟩ ⟨14⟩ false = false ∧
    ejercicioPatriaPotestadPermitidoArt64 false = true ∧
    ejercicioPatriaPotestadPermitidoArt64 true = false ∧
    inhabilitacionProfesionalAniosArt65 ⟨5⟩ true true = ⟨10⟩ ∧
    inhabilitacionProfesionalAniosArt65 ⟨5⟩ true false = ⟨5⟩ ∧
    cumpleProhibicionSalirDomicilioArt66 true = true ∧
    perdidaDerechosCorrupcionEnRangoArt68 ⟨9⟩ = false ∧
    perdidaDerechosCorrupcionEnRangoArt68 ⟨10⟩ = true ∧
    perdidaDerechosCorrupcionEnRangoArt68 ⟨25⟩ = true ∧
    perdidaDerechosCorrupcionEnRangoArt68 ⟨26⟩ = false ∧
    comisoPenalProcedeArt69 true true = true ∧
    comisoPenalProcedeArt69 false true = false ∧
    modalidadMultaPermitidaArt69 .servicioComunitarioEquivalente true false ⟨5⟩ = true ∧
    modalidadMultaPermitidaArt69 .servicioComunitarioEquivalente true false ⟨6⟩ = true ∧
    modalidadMultaPermitidaArt69 .servicioComunitarioEquivalente true false ⟨7⟩ = false := by
  decide

example :
    multaSegunTramoPenaArt70 .de1A30Dias = .fraccionSBU ⟨2500⟩ ∧
    multaSegunTramoPenaArt70 .de1A2Meses = .rangoSBU { minima := ⟨1⟩, maxima := ⟨2⟩ } ∧
    multaSegunTramoPenaArt70 .de2A6Meses = .rangoSBU { minima := ⟨2⟩, maxima := ⟨3⟩ } ∧
    multaSegunTramoPenaArt70 .de6MesesA1Anio = .rangoSBU { minima := ⟨3⟩, maxima := ⟨4⟩ } ∧
    multaSegunTramoPenaArt70 .de6MesesA2Anios = .rangoSBU { minima := ⟨3⟩, maxima := ⟨8⟩ } ∧
    multaSegunTramoPenaArt70 .de1A3Anios = .rangoSBU { minima := ⟨4⟩, maxima := ⟨10⟩ } ∧
    multaSegunTramoPenaArt70 .de3A5Anios = .rangoSBU { minima := ⟨10⟩, maxima := ⟨12⟩ } ∧
    multaSegunTramoPenaArt70 .de5A7Anios = .rangoSBU { minima := ⟨12⟩, maxima := ⟨20⟩ } ∧
    multaSegunTramoPenaArt70 .de7A10Anios = .rangoSBU { minima := ⟨20⟩, maxima := ⟨40⟩ } ∧
    multaSegunTramoPenaArt70 .de10A13Anios = .rangoSBU { minima := ⟨40⟩, maxima := ⟨60⟩ } ∧
    multaSegunTramoPenaArt70 .de13A16Anios = .rangoSBU { minima := ⟨100⟩, maxima := ⟨300⟩ } ∧
    multaSegunTramoPenaArt70 .de16A19Anios = .rangoSBU { minima := ⟨300⟩, maxima := ⟨600⟩ } ∧
    multaSegunTramoPenaArt70 .de19A22Anios = .rangoSBU { minima := ⟨600⟩, maxima := ⟨800⟩ } ∧
    multaSegunTramoPenaArt70 .de22A26Anios = .rangoSBU { minima := ⟨800⟩, maxima := ⟨1000⟩ } ∧
    multaSegunTramoPenaArt70 .de26A30Anios = .rangoSBU { minima := ⟨1000⟩, maxima := ⟨1500⟩ } ∧
    penaExtinguidaArt72 .cumplimientoIntegral = true ∧
    prescripcionSuspendidaPorExtradicionArt72_1 true true = true ∧
    prescripcionSuspendidaPorExtradicionArt72_1 true false = false ∧
    procedeAmnistiaOIndultoAsambleaArt73 true false = true ∧
    procedeAmnistiaOIndultoAsambleaArt73 true true = false ∧
    procedeSolicitudIndultoPresidencialArt74 true true true ⟨0⟩ true = false ∧
    procedeSolicitudIndultoPresidencialArt74 true true true ⟨1⟩ true = true ∧
    procedeSolicitudIndultoPresidencialArt74 true true true ⟨2⟩ true = true ∧
    internamientoPsiquiatricoValidoArt76 true true true = true ∧
    debeEgresarInmediatoSinOrdenArt76 true = true ∧
    respondeConTodosBienesReparacionArt77 true = true ∧
    reparacionHidrocarburiferaCentavosArt78_2 10 ⟨100⟩ ⟨50⟩ ⟨200⟩ ⟨300⟩ = ⟨3000⟩ := by
  decide

example :
    evaluarPenaCrimenesInternacionalesArt79A89 79 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 80 false = some { minima := ⟨16⟩, maxima := ⟨19⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 81 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 82 false = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 83 false = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 83 true = none ∧
    evaluarPenaCrimenesInternacionalesArt79A89 84 false = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 85 false = some { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 86 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 87 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 88 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 88 true = none ∧
    evaluarPenaCrimenesInternacionalesArt79A89 89 false = some { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    evaluarPenaCrimenesInternacionalesArt79A89 90 false = none ∧
    sancionExtincionPJArt90 true = true ∧
    configuraTrataPersonasArt91 true true false true = true ∧
    configuraTrataPersonasArt91 true true false false = false ∧
    penaTrataPersonasArt92 .base = { minima := ⟨19⟩, maxima := ⟨22⟩ } ∧
    penaTrataPersonasArt92 .grupoAtencionPrioritariaOVinculo = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaTrataPersonasArt92 .lesionesOEnfermedadGravePermanente = { minima := ⟨26⟩, maxima := ⟨30⟩ } ∧
    penaTrataPersonasArt92 .muerteVictima = { minima := ⟨30⟩, maxima := ⟨35⟩ } ∧
    victimaTrataEsPunibleArt93 true = false ∧
    sancionPJTrataArt94 true = some ({ minima := ⟨100⟩, maxima := ⟨1000⟩ }, true) ∧
    penaExtraccionIlegalOrganosArt95 .organoVitalTejidoIrreproduciblePersonaViva true = ({ minima := ⟨10⟩, maxima := ⟨13⟩ }, true) ∧
    penaExtraccionIlegalOrganosArt95 .organoVitalAtencionPrioritaria false = ({ minima := ⟨13⟩, maxima := ⟨16⟩ }, false) ∧
    penaExtraccionIlegalOrganosArt95 .componenteNoVitalOTejidoReproducible false = ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, false) ∧
    penaExtraccionIlegalOrganosArt95 .sobreCadaver false = ({ minima := ⟨7⟩, maxima := ⟨10⟩ }, false) ∧
    penaExtraccionIlegalOrganosArt95 .muerteVictima true = ({ minima := ⟨22⟩, maxima := ⟨26⟩ }, true) ∧
    penaTraficoOrganosArt96 true = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaPublicidadTraficoOrganosArt97 true = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaTrasplanteSinAutorizacionArt98 false = { minima := ⟨3⟩, maxima := ⟨5⟩ } ∧
    penaTrasplanteSinAutorizacionArt98 true = { minima := ⟨5⟩, maxima := ⟨7⟩ } ∧
    penaTurismoOrganosArt99 true = some { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaExplotacionSexualArt100 false = { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaExplotacionSexualArt100 true = { minima := ⟨16⟩, maxima := ⟨19⟩ } ∧
    penaProstitucionForzadaArt101 false 4 0 false = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaProstitucionForzadaArt101 false 5 0 false = none ∧
    penaProstitucionForzadaArt101 false 0 2 false = some { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaProstitucionForzadaArt101 false 0 3 false = none ∧
    penaTurismoSexualArt102 false = { minima := ⟨7⟩, maxima := ⟨10⟩ } ∧
    penaTurismoSexualArt102 true = { minima := ⟨10⟩, maxima := ⟨13⟩ } ∧
    penaPornografiaNNAArt103 .base 0 0 = { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaPornografiaNNAArt103 .victimaConDiscapacidadOEnfermedadGrave 0 0 = { minima := ⟨16⟩, maxima := ⟨19⟩ } ∧
    penaPornografiaNNAArt103 .victimaConDiscapacidadOEnfermedadGrave 4 0 = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaPornografiaNNAArt103 .infractorFamiliarTutorAutoridadOProfesion 0 0 = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaPornografiaNNAArt103 .base 4 0 = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaPornografiaNNAArt103 .base 5 0 = { minima := ⟨13⟩, maxima := ⟨16⟩ } ∧
    penaPornografiaNNAArt103 .base 0 2 = { minima := ⟨22⟩, maxima := ⟨26⟩ } ∧
    penaPornografiaNNAArt103 .base 0 3 = { minima := ⟨13⟩, maxima := ⟨16⟩ } := by
  decide

end LeyesEc.Fase7B.NivelA.COIP.Bloque01
