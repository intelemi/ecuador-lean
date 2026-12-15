import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelB.LO_RegulacionContraLaCompetenciaDesleal

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley Orgánica de Regulación contra la Competencia Desleal**
(R.O. 113, Tercer Suplemento, 29-08-2025; 81/81 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cubre el 100 % de las 81 unidades del corpus oficial (`art-1` a `art-73` y disposiciones
  generales, reformatorias, derogatorias y final única).
- Modela los procedimientos sancionadores por competencia desleal agravada ante la
  Superintendencia de Competencia Económica (SCE), los plazos procesales en días hábiles,
  compromisos de cese, medidas preventivas y correctivas, régimen sancionador (12 %, 10 %, 1 %,
  200 RBU/SBU diarios), caducidad y prescripción, acciones jurisdiccionales civiles y
  contradicciones normativas detectadas en el texto legal.
-/

namespace LeyesEc.Fase7B.NivelB.LO_RegulacionContraLaCompetenciaDesleal

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (81/81 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-organica-de-regulacion-contra-la-competencia-desleal"

def jerarquiaNorma : Peldano425 := .leyOrganica

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 81
  , fechaVigenciaDesde := 20250829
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
  , "art-57"
  , "art-58"
  , "art-59"
  , "art-60"
  , "art-61"
  , "art-62"
  , "art-63"
  , "art-64"
  , "art-65"
  , "art-66"
  , "art-67"
  , "art-68"
  , "art-69"
  , "art-70"
  , "art-71"
  , "art-72"
  , "art-73"
  , "disposicion-general-primera"
  , "disposicion-general-segunda"
  , "disposicion-general-tercera"
  , "disposicion-reformatoria-primera"
  , "disposicion-reformatoria-segunda"
  , "disposicion-derogatoria-primera"
  , "disposicion-derogatoria-segunda"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NaturalezaPersona where
  | natural
  | juridica
  deriving DecidableEq, Repr, BEq

inductive SectorPersona where
  | publica
  | privada
  deriving DecidableEq, Repr, BEq

inductive OrigenPersona where
  | nacional
  | extranjera
  deriving DecidableEq, Repr, BEq

structure SujetoLeyArt2 where
  naturaleza : NaturalezaPersona
  sector : SectorPersona
  origen : OrigenPersona
  realizaOAfectadoEnMercadoEcuatoriano : Bool
  conFinesConcurrenciales : Bool
  relacionCompetenciaExistente : Bool
  deriving DecidableEq, Repr, BEq

inductive GravedadCompetenciaDesleal where
  | simple
  | agravada
  deriving DecidableEq, Repr, BEq

structure ElementosCompetenciaDeslealArt4 where
  relacionadoProduccionOIntercambio : Bool
  limitaODistorsionaCompetenciaOAcceso : Bool
  contrarioBuenaFeObjetiva : Bool
  perjudicialInteresEconomicoGeneral : Bool
  afectaOrdenPublicoEconomico : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoActoDeslealArt6 where
  | confusion
  | engano
  | imitacion
  | denigracion
  | comparacion
  | explotacionReputacionAjena
  | violacionSecretosEmpresariales
  | induccionInfraccionContractual
  | violacionNormas
  | practicaAgresiva
  | ventaPiramidal
  | discriminacionConsumidor
  | abusoDependenciaEconomica
  | ventaAPerdida
  | publicidadComparativa
  | publicidadIlicita
  | desgasteConsumidores
  deriving DecidableEq, Repr, BEq

inductive CaracterOrganoSCE where
  | organismoTecnicoControlDesconcentrado
  deriving DecidableEq, Repr, BEq

inductive ViaProcedimental where
  | procedimientoAgravadoSCE
  | procedimientoSancionadorCOA
  | jurisdiccionCivilSumarioCOGEP
  deriving DecidableEq, Repr, BEq

inductive LegitimadoInicioArt13 where
  | oficioSCE
  | peticionParte (interesLegitimo : Bool)
  deriving DecidableEq, Repr, BEq

structure PeticionInicioArt14 where
  designacionAutoridad : Bool
  identificacionPeticionarioYRepresentante : Bool
  identificacionPresuntoInfractor : Bool
  fundamentosHechoYDerecho : Bool
  conductaYAfectacionInteresGeneral : Bool
  detalleElementosIndiciarios : Bool
  solicitudMedidasPreventivasOpcional : Bool
  firmaPeticionario : Bool
  deriving DecidableEq, Repr, BEq

inductive DecisionCalificacionArt15 where
  | admitidaAInvestigacionPrevia
  | requerirSubsanacion
  | archivadaPorNoSubsanar
  | iniciadaDeOficioTrasNoSubsanar
  deriving DecidableEq, Repr, BEq

structure ResolucionInicioArt21 where
  identificacionPresuntosResponsables : Bool
  peticionariosSiHubiere : Bool
  conductaDuracionYRelacionEconomica : Bool
  relacionElementosIndiciarios : Bool
  caracteristicasBienesOServicios : Bool
  pronunciamientoMotivado : Bool
  terminoEtapaInvestigacion : Bool
  deriving DecidableEq, Repr, BEq

inductive EfectoDescargoArt23 where
  | descargoAdmitidoEnTermino
  | negativaPuraYSimplePorFaltaOExtemporaneo
  deriving DecidableEq, Repr, BEq

inductive CausalAmpliacionArt24 where
  | ninguna
  | participacionOtrosPresuntosResponsables
  | presuntaComisionOtrasInfracciones
  deriving DecidableEq, Repr, BEq

structure DictamenArt30 where
  identificacionOperadorYRepresentante : Bool
  determinacionConductaOInfraccion : Bool
  elementosFundamentoYPrueba : Bool
  propuestaSancionYMedidas : Bool
  pronunciamientoMedidasPreventivas : Bool
  deriving DecidableEq, Repr, BEq

structure ResolucionFinalArt34 where
  identificacionOperadorYRepresentante : Bool
  determinacionConductaOInfraccion : Bool
  elementosYEnumeracionPrueba : Bool
  sancionYMedidasPropuestas : Bool
  pronunciamientoMedidasPreventivas : Bool
  sancionConReservaDanosCiviles : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoMedidaPreventivaArt37 where
  | ceseConducta
  | imposicionCondiciones
  | suspensionEfectosActosJuridicos
  | adopcionComportamientosPositivos
  | otraPertinente
  deriving DecidableEq, Repr, BEq

inductive DecisionCompromisoArt45 where
  | aceptadoConcluyeInvestigacion
  | modificadoParaCumplimiento
  | desestimadoContinuaInvestigacion
  deriving DecidableEq, Repr, BEq

structure ResolucionCompromisoArt46 where
  identificacionCompromiso : Bool
  partesIntervinientes : Bool
  plazosCumplimiento : Bool
  condicionesYSuministroInformacion : Bool
  deriving DecidableEq, Repr, BEq

inductive TipoMedidaCorrectivaArt51 where
  | cesePracticaDesleal
  | actividadesOContratosRestablecimiento
  | inoponibilidadClausulasIlicitas
  deriving DecidableEq, Repr, BEq

inductive CausalMulta10Art56 where
  | informacionFalsa
  | incumplimientoMedidasCorrectivas
  | incumplimientoResolucionSCE
  | obstruccionInspeccion
  | incumplimientoCompromisos
  deriving DecidableEq, Repr, BEq

inductive CausalMulta1Art56 where
  | noSuministraInformacion
  | informacionIncompletaOIncorrecta
  | entregaFueraTerminoImpidiendoLabor
  deriving DecidableEq, Repr, BEq

inductive FinalidadMultaCoercitivaArt57 where
  | cesarConductaProhibidaOSancionada
  | cumplirCompromisosOCondiciones
  | cumplirOrdenResolucion
  | cumplirDeberColaboracion
  | cumplirMedidasPreventivasOCorrectivas
  deriving DecidableEq, Repr, BEq

inductive AccionJurisdiccionalArt67 where
  | declarativaDeslealtad
  | cesacionOProhibicionReiteracion
  | remocionEfectos
  | rectificacionInformaciones
  | resarcimientoDanosYPerjuicios
  | medidasPreventivas
  deriving DecidableEq, Repr, BEq

inductive RolLegitimadoArt69 where
  | operadorEconomicoDirectamentePerjudicado
  | consumidorUsuarioNoOperadorPerjudicado
  | participanteMercadoOInteresLegitimo
  | asociacionConsumidoresOProfesional
  deriving DecidableEq, Repr, BEq

inductive SujetoPasivoArt70 where
  | autorUOrdenanteDirecto
  | cooperador
  | trabajadorEnFunciones (principalDemandado : Bool)
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas para reglas mixtas
-- ============================================================================

def fronteraArt3BuenaFe : FormalisationBoundary :=
  { unidadId := "art-3"
  , conceptoIndeterminado :=
      "Límites objetivos de la buena fe, transparencia y ejercicio abusivo de derechos"
  , motivoAbstencion :=
      "La determinación de cuándo una cláusula o conducta excede los límites de la buena fe o desvía fines del ordenamiento requiere ponderación casuística."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica o Juez de lo Civil"
  }

def fronteraArt6Estandares : FormalisationBoundary :=
  { unidadId := "art-6"
  , conceptoIndeterminado :=
      "Idoneidad para crear confusión/engaño, ventaja competitiva significativa, dependencia económica sin alternativa equivalente y causa justificada"
  , motivoAbstencion :=
      "Los elementos cualitativos de percepción del consumidor medio, significatividad de la ventaja y ausencia de alternativa equivalente se difieren al Reglamento y apreciación probatoria."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica, Juez de lo Civil y Reglamento a la Ley"
  }

def fronteraArt7Honestidad : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Principios generalmente aceptados de honestidad y buena fe en las transacciones comerciales"
  , motivoAbstencion :=
      "Estándar comercial ético-jurídico abierto; únicamente la inmunidad frente a efectos hipotéticos es determinista."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica o Juez de lo Civil"
  }

def fronteraArt37Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-37"
  , conceptoIndeterminado :=
      "Ajuste de medidas preventivas a intensidad, mercado relevante, proporcionalidad y necesidades del daño"
  , motivoAbstencion :=
      "La ponderación de proporcionalidad e intensidad de la medida preventiva depende de la prueba económica del mercado relevante."
  , autoridadInterprete :=
      "Órgano de Resolución de la Superintendencia de Competencia Económica"
  }

def fronteraArt44Discrecionalidad : FormalisationBoundary :=
  { unidadId := "art-44"
  , conceptoIndeterminado :=
      "Potestad discrecional para valorar la suficiencia de las medidas de verificación y no reincidencia"
  , motivoAbstencion :=
      "La ley califica expresamente la valoración del compromiso como potestad discrecional de la autoridad."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica"
  }

def fronteraArt49ModificacionSustancial : FormalisationBoundary :=
  { unidadId := "art-49"
  , conceptoIndeterminado :=
      "Modificación sustancial de las condiciones en el mercado relevante"
  , motivoAbstencion :=
      "Determinar cuándo un cambio económico en el mercado relevante alcanza el umbral de sustancialidad requiere análisis económico casuístico."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica"
  }

def fronteraArt52Proporcionalidad : FormalisationBoundary :=
  { unidadId := "art-52"
  , conceptoIndeterminado :=
      "Criterios de proporcionalidad, razonabilidad y debido proceso para medidas correctivas"
  , motivoAbstencion :=
      "La selección e intensidad de cada medida correctiva se pondera según las circunstancias del expediente."
  , autoridadInterprete :=
      "Superintendencia de Competencia Económica"
  }

-- ============================================================================
-- 4. Constantes legales y funciones ejecutables por unidad (0 constantes muertas)
-- ============================================================================

-- Art. 1 y Art. 2: Objeto y ámbito de aplicación
def cumpleObjetoArt1 (enElMercado conFinesConcurrenciales : Bool) : Bool :=
  enElMercado && conFinesConcurrenciales

def aplicaLeyArt2 (s : SujetoLeyArt2) : Bool :=
  s.realizaOAfectadoEnMercadoEcuatoriano &&
  cumpleObjetoArt1 true s.conFinesConcurrenciales

-- Art. 3: Principios operativos (excepción secreto, exclusión costumbre, concurrencia)
def transparenciaExigibleArt3 (esActoConcurrencial involucraSecretoEmpresarial : Bool) : Bool :=
  esActoConcurrencial && !involucraSecretoEmpresarial

def costumbreExoneraResponsabilidadArt3 (_costumbreCivilOMercantil : Bool) : Bool :=
  false

def concurrenciaSancionesPermitidaArt3 (sancionableOtraLey : Bool) : Bool :=
  sancionableOtraLey

-- Art. 4: Definiciones operativas
def esCompetenciaDeslealArt4 (e : ElementosCompetenciaDeslealArt4) : Bool :=
  e.relacionadoProduccionOIntercambio &&
  e.limitaODistorsionaCompetenciaOAcceso &&
  e.contrarioBuenaFeObjetiva &&
  e.perjudicialInteresEconomicoGeneral

def clasificarGravedadArt4 (e : ElementosCompetenciaDeslealArt4) : GravedadCompetenciaDesleal :=
  if e.afectaOrdenPublicoEconomico then .agravada else .simple

-- Art. 6: Reglas deterministas y derrotables de actos típicos
def imitacionLicitaArt6
    (protegidaPorPI generaAsociacion aprovechamientoIndebido : Bool) : Bool :=
  !protegidaPorPI && !generaAsociacion && !aprovechamientoIndebido

def denigracionLicitaArt6
    (exacta verdadera pertinente aludeVidaPrivadaONacionalidad : Bool) : Bool :=
  exacta && verdadera && pertinente && !aludeVidaPrivadaONacionalidad

def discriminacionConsumidorLicitaArt6 (tratoDesigualPrecioOCondicion causaJustificada : Bool) : Bool :=
  !tratoDesigualPrecioOCondicion || causaJustificada

def publicidadComparativaLicitaArt6
    (informacionVerdadera objetiva verificable ajustadaARealidad : Bool) : Bool :=
  informacionVerdadera && objetiva && verificable && ajustadaARealidad

def esVentaPiramidalArt6
    (contraprestacionConsumidor compensacionPorEntradaOtros : Bool) : Bool :=
  contraprestacionConsumidor && compensacionPorEntradaOtros

def esPublicidadIlicitaArt6
    (atentaDignidadOVulneraConstitucion enganosaAgresivaOSexista afectaNNA encubierta : Bool) : Bool :=
  atentaDignidadOVulneraConstitucion || enganosaAgresivaOSexista || afectaNNA || encubierta

def actoTipicoSujetoAReglamentoArt6 (t : TipoActoDeslealArt6) : Bool :=
  match t with
  | .violacionSecretosEmpresariales => true
  | .ventaAPerdida => true
  | _ => false

-- Art. 7: Licitud y prohibición absoluta de sancionar efectos hipotéticos
def conductaSancionablePorEfectosArt7 (soloEfectosHipoteticos : Bool) : Bool :=
  !soloEfectosHipoteticos

def conductaLicitaArt7 (cumpleNormativaYEstaLey respetaBuenaFe : Bool) : Bool :=
  cumpleNormativaYEstaLey && respetaBuenaFe

-- Art. 8, Art. 9 y Art. 10: Naturaleza y atribuciones de la SCE
def naturalezaInstitucionalArt8 : CaracterOrganoSCE :=
  .organismoTecnicoControlDesconcentrado

def inspeccionDomicilioPermitidaArt9
    (esDomicilioPersonaNatural consentimientoOcupantes ordenJudicial : Bool) : Bool :=
  if esDomicilioPersonaNatural then consentimientoOcupantes || ordenJudicial else true

def reservaDocumentalOponibleArt9 (_alegaReserva : Bool) : Bool :=
  false

def competenciaNormativaSCEArt10 (materiaPropia recursosAdministrativos : Bool) : Bool :=
  materiaPropia || recursosAdministrativos

-- Art. 11: Deber de sigilo, confidencialidad y única excepción judicial/fiscal
def divulgacionExpedientePermitidaArt11
    (esJuezOFiscalCompetente disposicionExpresaCasoEspecifico : Bool) : Bool :=
  esJuezOFiscalCompetente && disposicionExpresaCasoEspecifico

def violacionReservaEsCausalDestitucionArt11 (infringioReserva : Bool) : Bool :=
  infringioReserva

-- Art. 12: Período de enfriamiento de ex servidores SCE (1 año)
def plazoIncompatibilidadPostCeseArt12 : Anios := ⟨1⟩

def puedeEjercerAreaAfinArt12 (fueServidorSCE : Bool) (aniosDesdeCese : Anios) : Bool :=
  if !fueServidorSCE then true
  else decide (aniosDesdeCese.valor ≥ plazoIncompatibilidadPostCeseArt12.valor)

-- Art. 13, Art. 14 y Art. 15: Inicio, requisitos y calificación (10d / 5d)
def puedeIniciarProcedimientoAgravadoArt13 (l : LegitimadoInicioArt13) : Bool :=
  match l with
  | .oficioSCE => true
  | .peticionParte interesLegitimo => interesLegitimo

def peticionCumpleRequisitosArt14 (p : PeticionInicioArt14) : Bool :=
  p.designacionAutoridad &&
  p.identificacionPeticionarioYRepresentante &&
  p.identificacionPresuntoInfractor &&
  p.fundamentosHechoYDerecho &&
  p.conductaYAfectacionInteresGeneral &&
  p.detalleElementosIndiciarios &&
  p.firmaPeticionario

def plazoCalificacionPeticionArt15 : Dias := ⟨10⟩
def plazoSubsanacionPeticionArt15 : Dias := ⟨5⟩

def calificacionEnTerminoArt15 (diasTranscurridos : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos ⟨0⟩ plazoCalificacionPeticionArt15 false

def evaluarSubsanacionArt15
    (cumpleRequisitos : Bool) (diasSubsanacion : Dias) (iniciaDeOficio : Bool) :
    DecisionCalificacionArt15 :=
  if cumpleRequisitos then
    if decide (diasSubsanacion.valor ≤ plazoSubsanacionPeticionArt15.valor) then
      .admitidaAInvestigacionPrevia
    else if iniciaDeOficio then
      .iniciadaDeOficioTrasNoSubsanar
    else
      .archivadaPorNoSubsanar
  else
    .requerirSubsanacion

-- Art. 16, Art. 17, Art. 18, Art. 19: Actuaciones previas (60d), acumulación, examen, carga prueba
def plazoActuacionesPreviasArt16 : Dias := ⟨60⟩

def evaluarActuacionesPreviasArt16 (diasTranscurridos : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasTranscurridos ⟨0⟩ plazoActuacionesPreviasArt16 false

def puedeAcumularODividirArt17
    (antesIdentificacionResponsabilidades : Bool)
    (pretensionesSimilaresOConexion naturalezaExigeDivision : Bool) : Bool :=
  antesIdentificacionResponsabilidades && (pretensionesSimilaresOConexion || naturalezaExigeDivision)

def requerimientoSinAvisoPrevioArt18 (previoAperturaExpediente : Bool) : Bool :=
  previoAperturaExpediente

def cargaPruebaRecaeEnOrganoInvestigacionArt19 : Bool := true

-- Art. 20, Art. 21, Art. 22: Investigación (10d, 150d + 75d), resolución inicio, vía COA Art. 56
def plazoResolucionInicioArt20 : Dias := ⟨10⟩
def plazoBaseInvestigacionArt20 : Dias := ⟨150⟩
def plazoProrrogaInvestigacionArt20 : Dias := ⟨75⟩

def plazoMaximoInvestigacionArt20 (conProrroga : Bool) : Dias :=
  if conProrroga then ⟨plazoBaseInvestigacionArt20.valor + plazoProrrogaInvestigacionArt20.valor⟩
  else plazoBaseInvestigacionArt20

def evaluarResolucionInicioArt20 (diasDesdeFinPrevias : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeFinPrevias ⟨0⟩ plazoResolucionInicioArt20 false

def evaluarInvestigacionArt20 (diasInvestigacion : Dias) (conProrroga : Bool) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasInvestigacion ⟨0⟩ (plazoMaximoInvestigacionArt20 conProrroga) false

def requiereNotificacionSFNArt20 (esEntidadSistemaFinanciero : Bool) : Bool :=
  esEntidadSistemaFinanciero

def resolucionInicioValidaArt21 (r : ResolucionInicioArt21) : Bool :=
  r.identificacionPresuntosResponsables &&
  r.conductaDuracionYRelacionEconomica &&
  r.relacionElementosIndiciarios &&
  r.caracteristicasBienesOServicios &&
  r.pronunciamientoMotivado &&
  r.terminoEtapaInvestigacion

def viaProcedimentalArt22
    (esConductaDeslealAgravada esInfraccionArt56 : Bool) : ViaProcedimental :=
  if esConductaDeslealAgravada then .procedimientoAgravadoSCE
  else if esInfraccionArt56 then .procedimientoSancionadorCOA
  else .jurisdiccionCivilSumarioCOGEP

-- Art. 23 y Art. 24: Descargos (20d) y ampliación (20d)
def plazoDescargoArt23 : Dias := ⟨20⟩
def plazoDescargoAmpliacionArt24 : Dias := ⟨20⟩

def evaluarDescargoArt23 (presentoRespuesta : Bool) (diasDesdeNotificacion : Dias) : EfectoDescargoArt23 :=
  if presentoRespuesta && decide (diasDesdeNotificacion.valor ≤ plazoDescargoArt23.valor) then
    .descargoAdmitidoEnTermino
  else
    .negativaPuraYSimplePorFaltaOExtemporaneo

def procedeAmpliacionArt24 (c : CausalAmpliacionArt24) : Bool :=
  match c with
  | .ninguna => false
  | .participacionOtrosPresuntosResponsables => true
  | .presuntaComisionOtrasInfracciones => true

def evaluarDescargoAmpliacionArt24 (diasDesdeNotificacion : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeNotificacion ⟨0⟩ plazoDescargoAmpliacionArt24 false

-- Art. 25, Art. 26, Art. 27, Art. 28, Art. 29, Art. 30, Art. 31
def proponeMedidasYSancionesArt25 (identificoPresuntaResponsabilidad : Bool) : Bool :=
  identificoPresuntaResponsabilidad

def plazoNotificacionCargosArt26 : Dias := ⟨5⟩
def plazoArchivoInvestigacionArt27 : Dias := ⟨5⟩
def plazoExcepcionesArt28 : Dias := ⟨15⟩
def plazoProbatorioArt29 : Dias := ⟨30⟩
def plazoDictamenArt30 : Dias := ⟨15⟩
def plazoNotificacionDictamenArt31 : Dias := ⟨3⟩
def plazoDescargoResolucionArt31 : Dias := ⟨10⟩
def plazoResolucionMotivadaArt31 : Dias := ⟨45⟩

def evaluarNotificacionCargosArt26
    (presuntaResponsabilidad : Bool) (diasDesdeInforme : Dias) : Option EstadoPlazoProcesal :=
  if presuntaResponsabilidad then
    some (evaluarPlazoProcesal diasDesdeInforme ⟨0⟩ plazoNotificacionCargosArt26 false)
  else none

def evaluarArchivoInvestigacionArt27
    (sinResponsabilidad : Bool) (diasDesdeInforme : Dias) : Option EstadoPlazoProcesal :=
  if sinResponsabilidad then
    some (evaluarPlazoProcesal diasDesdeInforme ⟨0⟩ plazoArchivoInvestigacionArt27 false)
  else none

def continuaEnRebeldiaArt28 (dedujoExcepciones : Bool) (diasDesdeNotificacion : Dias) : Bool :=
  !dedujoExcepciones || decide (diasDesdeNotificacion.valor > plazoExcepcionesArt28.valor)

def evaluarTerminoProbatorioArt29 (diasPrueba : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasPrueba ⟨0⟩ plazoProbatorioArt29 false

def dictamenValidoArt30 (d : DictamenArt30) : Bool :=
  d.identificacionOperadorYRepresentante &&
  d.determinacionConductaOInfraccion &&
  d.elementosFundamentoYPrueba &&
  d.propuestaSancionYMedidas

def evaluarDictamenArt30 (diasDesdeFinPrueba : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeFinPrueba ⟨0⟩ plazoDictamenArt30 false

def evaluarNotificacionResolucionArt31 (dias : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal dias ⟨0⟩ plazoNotificacionDictamenArt31 false

def evaluarDescargoResolucionArt31 (dias : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal dias ⟨0⟩ plazoDescargoResolucionArt31 false

def evaluarResolucionMotivadaArt31 (diasDesdeRecepcion : Dias) : EstadoPlazoProcesal :=
  evaluarPlazoProcesal diasDesdeRecepcion ⟨0⟩ plazoResolucionMotivadaArt31 false

/-- Suma mínima de plazos entre emisión del informe de resultados (Art. 26) y el dictamen (Art. 30). -/
def diasMinimosEntreInformeYDictamen : Dias :=
  ⟨plazoNotificacionCargosArt26.valor + plazoExcepcionesArt28.valor +
   plazoProbatorioArt29.valor + plazoDictamenArt30.valor⟩

-- Art. 33, Art. 34, Art. 35, Art. 36: Pruebas complementarias, resolución final, archivo, ejecutividad
def procedeActuacionComplementariaArt33 (solicitadaPorOrganoResolucion : Bool) : Bool :=
  solicitadaPorOrganoResolucion

def resolucionFinalValidaArt34 (r : ResolucionFinalArt34) : Bool :=
  r.identificacionOperadorYRepresentante &&
  r.determinacionConductaOInfraccion &&
  r.elementosYEnumeracionPrueba &&
  r.sancionYMedidasPropuestas &&
  r.sancionConReservaDanosCiviles

def procedeArchivoResolucionArt35 (elementosSuficientes : Bool) : Bool :=
  !elementosSuficientes

def actoEjecutivoArt36 (causoEstadoEnViaAdministrativa : Bool) : Bool :=
  causoEstadoEnViaAdministrativa

-- Art. 37, Art. 38, Art. 39: Medidas preventivas
def medidaPreventivaAdmisibleArt37
    (t : TipoMedidaPreventivaArt37) (ajustadaProporcionalidad : Bool) : Bool :=
  match t with
  | .ceseConducta => ajustadaProporcionalidad
  | .imposicionCondiciones => ajustadaProporcionalidad
  | .suspensionEfectosActosJuridicos => ajustadaProporcionalidad
  | .adopcionComportamientosPositivos => ajustadaProporcionalidad
  | .otraPertinente => ajustadaProporcionalidad

def procedeModificarMedidaPreventivaArt38
    (medidaEmitida : Bool) (circunstanciaSobrevinienteODesconocida : Bool) : Bool :=
  medidaEmitida && circunstanciaSobrevinienteODesconocida

def medidaPreventivaVigenteArt39 (plazoEstablecidoVencido resolucionDefinitivaAdoptada : Bool) : Bool :=
  !plazoEstablecidoVencido && !resolucionDefinitivaAdoptada

-- Art. 40 y Art. 41: Caducidad (4 años) y prescripción (4 años)
def plazoCaducidadOficioArt40 : Anios := ⟨4⟩
def plazoPrescripcionArt41 : Anios := ⟨4⟩

def evaluarCaducidadOficioArt40 (aniosTranscurridos : Anios) (interrumpidaPorActoNotificado : Bool) :
    EstadoPlazoProcesal :=
  evaluarCaducidadProcesal ⟨aniosTranscurridos.valor⟩ ⟨plazoCaducidadOficioArt40.valor⟩
    interrumpidaPorActoNotificado

def evaluarPrescripcionArt41 (aniosDesdeActoOCese : Anios) : EstadoPlazoProcesal :=
  if aniosDesdeActoOCese.valor ≥ plazoPrescripcionArt41.valor then .vencidoExtemporaneo
  else .enTermino

-- Art. 42, Art. 43, Art. 44, Art. 45, Art. 46, Art. 47, Art. 48, Art. 49: Compromiso de cese
def plazoCompromisoArt42 : Dias := ⟨45⟩
def topeSuspensionCompromisoArt43 : Dias := ⟨120⟩

def evaluarPlazoCompromisoArt42 (previoAResolucion : Bool) (diasDesdePropuesta : Dias) :
    EstadoPlazoProcesal :=
  if !previoAResolucion then .vencidoExtemporaneo
  else evaluarPlazoProcesal diasDesdePropuesta ⟨0⟩ plazoCompromisoArt42 false

def compromisoImplicaAceptacionResponsabilidadArt42 (_propuestaPresentada : Bool) : Bool :=
  false

def diasSuspensionEfectivaArt43 (diasSolicitados : Dias) : Dias :=
  ⟨min diasSolicitados.valor topeSuspensionCompromisoArt43.valor⟩

def cumpleCondicionCompromisoArt44
    (permiteVerificacionAdecuada garantizaNoReincidencia : Bool) : Bool :=
  permiteVerificacionAdecuada && garantizaNoReincidencia

def efectoResolucionCompromisoArt45
    (cumpleArt44 modificadoParaCumplir : Bool) : DecisionCompromisoArt45 :=
  if cumpleArt44 then .aceptadoConcluyeInvestigacion
  else if modificadoParaCumplir then .modificadoParaCumplimiento
  else .desestimadoContinuaInvestigacion

def resolucionCompromisoValidaArt46 (r : ResolucionCompromisoArt46) : Bool :=
  r.identificacionCompromiso &&
  r.partesIntervinientes &&
  r.plazosCumplimiento &&
  r.condicionesYSuministroInformacion

def compromisoDesistidoArt47 (cumpleCondiciones modificoEnTermino : Bool) : Bool :=
  !cumpleCondiciones && !modificoEnTermino

def procedeSancionPorIncumplimientoCompromisoArt48 (incumplioCompromiso : Bool) : Bool :=
  incumplioCompromiso

def procedeRevisionCompromisoArt49 (asumioCompromiso modificacionSustancialMercado : Bool) : Bool :=
  asumioCompromiso && modificacionSustancialMercado

-- Art. 50, Art. 51, Art. 52, Art. 53: Medidas correctivas
def procedeMedidaCorrectivaArt50 (responsabilidadIdentificada : Bool) : Bool :=
  responsabilidadIdentificada

def medidaCorrectivaAdmisibleArt51 (_t : TipoMedidaCorrectivaArt51) (buscaRestablecerLealtad : Bool) : Bool :=
  buscaRestablecerLealtad

def medidaCorrectivaCompatibleConSancionArt52 (aplicaSancion : Bool) : Bool :=
  aplicaSancion

def consecuenciaIncumplimientoCorrectivasArt53
    (cumplimientoTardioParcialODefectuoso : Bool) : Bool :=
  cumplimientoTardioParcialODefectuoso

-- Art. 54, Art. 56, Art. 57: Multas (12 %, 10 %, 1 %, 200 SBU/RBU)
def tasaMultaCompetenciaDeslealArt54 : PuntosBase := ⟨1200⟩
def tasaMultaGraveProcedimentalArt56 : PuntosBase := ⟨1000⟩
def tasaMultaInformacionArt56 : PuntosBase := ⟨100⟩
def topeMultaCoercitivaDiariaArt57 : SBU := ⟨200⟩

def aplicaParametroIngresosBrutosArt54 (acreditoIngresosBrutos esReincidente : Bool) : Bool :=
  acreditoIngresosBrutos && !esReincidente

def multaTopeArt54
    (ingresosBrutosAnterior : CentavosUSD)
    (acreditoIngresosBrutos esReincidente : Bool) : Option CentavosUSD :=
  if aplicaParametroIngresosBrutosArt54 acreditoIngresosBrutos esReincidente then
    some ⟨aplicarPuntosBase ingresosBrutosAnterior.valor tasaMultaCompetenciaDeslealArt54⟩
  else none

def multaTope10Art56 (_c : CausalMulta10Art56) (ingresosBrutosAnterior : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosBrutosAnterior.valor tasaMultaGraveProcedimentalArt56⟩

def multaTope1Art56 (_c : CausalMulta1Art56) (ingresosBrutosAnterior : CentavosUSD) : CentavosUSD :=
  ⟨aplicarPuntosBase ingresosBrutosAnterior.valor tasaMultaInformacionArt56⟩

def montoMultaCoercitivaArt57 (_f : FinalidadMultaCoercitivaArt57) (sbuSolicitados : SBU) : SBU :=
  ⟨min sbuSolicitados.cantidad topeMultaCoercitivaDiariaArt57.cantidad⟩

-- Art. 58, Art. 59, Art. 60: Recaudación, publicación, coactiva
def multaIngresaATesoroNacionalArt58 (recaudadaPorSCE : Bool) : Bool :=
  recaudadaPorSCE

def debePublicarseResolucionArt59 (causoEstadoEnSedeAdministrativa : Bool) : Bool :=
  causoEstadoEnSedeAdministrativa

def puedeEjercerCoactivaYAcuerdoPagoArt60 (existeMultaExigible : Bool) : Bool :=
  existeMultaExigible

-- Art. 61, Art. 62, Art. 63: Prescripción sanción (8 años), Fiscalía, inhabilitación (3 años)
def plazoPrescripcionSancionArt61 : Anios := ⟨8⟩
def aniosInhabilitacionArt63 : Anios := ⟨3⟩

def evaluarPrescripcionSancionArt61
    (aniosDesdeDiaSiguienteImposicion : Anios) (interrumpidaPorActoEjecucion : Bool) :
    EstadoPlazoProcesal :=
  evaluarCaducidadProcesal ⟨aniosDesdeDiaSiguienteImposicion.valor⟩
    ⟨plazoPrescripcionSancionArt61.valor⟩ interrumpidaPorActoEjecucion

def debeRemitirFiscaliaArt62 (existenIndiciosInfraccionPenal : Bool) : Bool :=
  existenIndiciosInfraccionPenal

def aniosInhabilitacionCargosPublicosArt63 (incumplioArt12 : Bool) : Anios :=
  if incumplioArt12 then aniosInhabilitacionArt63 else ⟨0⟩

-- Art. 64, Art. 65, Art. 66: Recursos y revocatoria
def actoApelableCOAArt64 (esActoAdministrativoLey : Bool) : Bool :=
  esActoAdministrativoLey

def procedeRevisionExtraordinariaArt65 (interpuestoPorParteAnteSuperintendente : Bool) : Bool :=
  interpuestoPorParteAnteSuperintendente

def procedeRevocatoriaArt66
    (esActoDesfavorableOGravamen contrariaIgualdadInteresPublicoOLey : Bool) : Bool :=
  esActoDesfavorableOGravamen && !contrariaIgualdadInteresPublicoOLey

-- Art. 67, Art. 68, Art. 69, Art. 70, Art. 71, Art. 72, Art. 73: Acciones jurisdiccionales
def viaJurisdiccionalArt67 (_a : AccionJurisdiccionalArt67) : ViaProcedimental :=
  .jurisdiccionCivilSumarioCOGEP

def procedePublicacionSentenciaArt67 (a : AccionJurisdiccionalArt67) : Bool :=
  match a with
  | .declarativaDeslealtad => true
  | .cesacionOProhibicionReiteracion => true
  | .remocionEfectos => true
  | .rectificacionInformaciones => true
  | .resarcimientoDanosYPerjuicios => false
  | .medidasPreventivas => false

def accionJudicialAdmisibleArt68
    (g : GravedadCompetenciaDesleal) (optoPorProcedimientoAdmin : Bool) (a : AccionJurisdiccionalArt67) :
    Bool :=
  match g with
  | .simple => true
  | .agravada =>
      if !optoPorProcedimientoAdmin then true
      else match a with
        | .resarcimientoDanosYPerjuicios => true
        | _ => false

def tieneLegitimacionArt69 (rol : RolLegitimadoArt69) (a : AccionJurisdiccionalArt67) : Bool :=
  match a with
  | .resarcimientoDanosYPerjuicios =>
      match rol with
      | .operadorEconomicoDirectamentePerjudicado => true
      | _ => false
  | _ => true

def sujetoPasivoValidoArt70 (s : SujetoPasivoArt70) : Bool :=
  match s with
  | .autorUOrdenanteDirecto => true
  | .cooperador => true
  | .trabajadorEnFunciones principalDemandado => principalDemandado

def tieneLegitimacionDanosArt71 (sufrioDanosYPerjuicios : Bool) : Bool :=
  sufrioDanosYPerjuicios

def tieneLegitimacionNoResarcitoriaArt72 (a : AccionJurisdiccionalArt67) (afectadoOGremioOConsumidores : Bool) : Bool :=
  match a with
  | .declarativaDeslealtad => afectadoOGremioOConsumidores
  | .cesacionOProhibicionReiteracion => afectadoOGremioOConsumidores
  | .remocionEfectos => afectadoOGremioOConsumidores
  | .rectificacionInformaciones => afectadoOGremioOConsumidores
  | _ => false

def plazoPrescripcionConocimientoArt73 : Anios := ⟨1⟩
def plazoPrescripcionAbsolutoArt73 : Anios := ⟨3⟩

def evaluarPrescripcionArt73
    (aniosDesdeConocimiento aniosDesdeRealizacion : Anios) : EstadoPlazoProcesal :=
  if aniosDesdeConocimiento.valor ≥ plazoPrescripcionConocimientoArt73.valor ||
     aniosDesdeRealizacion.valor ≥ plazoPrescripcionAbsolutoArt73.valor then
    .vencidoExtemporaneo
  else
    .enTermino

-- Disposiciones generales y final
def interpretacionExtensivaPermitidaDG2 : Bool := false

def requiereInterpretacionEstrictaDG2 (_supuestoNoPrevisto : Bool) : Bool :=
  !interpretacionExtensivaPermitidaDG2

def publicacionObligatoriaDG3 (causoEstado : Bool) : Bool :=
  causoEstado

def leyVigenteDesdeRO (publicadaEnRO : Bool) (diaActual diaPublicacionRO : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacionRO.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 81/81 (en orden exacto de unidadesOficiales)
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .regla_determinista
    , resumen := "Objeto de la ley condicionado a la realización en el mercado y con fines concurrenciales."
    , funcionesAsociadas := ["cumpleObjetoArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Ámbito subjetivo y territorial amplio; no supeditado a relación de competencia entre sujeto activo y pasivo."
    , funcionesAsociadas := ["SujetoLeyArt2", "aplicaLeyArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_mixta
    , resumen := "Principios de buena fe, transparencia (con excepción de secreto empresarial), no abuso, protección al consumidor, primacía de realidad (costumbre no exonera) y no exclusión."
    , funcionesAsociadas := ["transparenciaExigibleArt3", "costumbreExoneraResponsabilidadArt3", "concurrenciaSancionesPermitidaArt3", "fronteraArt3BuenaFe"] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definiciones de competencia desleal, agravada, simple, persona consumidora media, distorsión y fines concurrenciales."
    , funcionesAsociadas := ["GravedadCompetenciaDesleal", "ElementosCompetenciaDeslealArt4", "esCompetenciaDeslealArt4", "clasificarGravedadArt4"] }
  , { unidadId := "art-5"
    , categoria := .estandar_abierto
        { unidadId := "art-5"
        , conceptoIndeterminado := "Cláusula general de prohibición de todo comportamiento objetivamente contrario a las exigencias de la buena fe"
        , motivoAbstencion := "La cláusula general de deslealtad carece de parámetros cuantitativos cerrados y requiere valoración jurídica objetiva del mercado en cada caso concreto."
        , autoridadInterprete := "Superintendencia de Competencia Económica o Juez de lo Civil" }
    , resumen := "Cláusula general prohibitiva de todo acto o práctica objetivamente contrario a la buena fe."
    , funcionesAsociadas := [] }
  , { unidadId := "art-6"
    , categoria := .regla_mixta
    , resumen := "Catálogo no taxativo de 17 actos desleales con reglas de licitud/ilicitud (imitación, denigración, discriminación, publicidad comparativa, piramidal, ilícita) y remisión reglamentaria."
    , funcionesAsociadas := ["TipoActoDeslealArt6", "imitacionLicitaArt6", "denigracionLicitaArt6", "discriminacionConsumidorLicitaArt6", "publicidadComparativaLicitaArt6", "esVentaPiramidalArt6", "esPublicidadIlicitaArt6", "actoTipicoSujetoAReglamentoArt6", "fronteraArt6Estandares"] }
  , { unidadId := "art-7"
    , categoria := .regla_mixta
    , resumen := "Licitud conforme a honestidad y buena fe; regla terminante de no sancionabilidad de efectos hipotéticos."
    , funcionesAsociadas := ["conductaSancionablePorEfectosArt7", "conductaLicitaArt7", "fronteraArt7Honestidad"] }
  , { unidadId := "art-8"
    , categoria := .definicion
    , resumen := "Naturaleza institucional de la Superintendencia de Competencia Económica como organismo técnico desconcentrado."
    , funcionesAsociadas := ["CaracterOrganoSCE", "naturalezaInstitucionalArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Atribuciones de la SCE para investigar y sancionar competencia desleal agravada; inspección domiciliaria derrotada salvo consentimiento u orden judicial y prohibición de reserva."
    , funcionesAsociadas := ["inspeccionDomicilioPermitidaArt9", "reservaDocumentalOponibleArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Atribuciones adicionales de la SCE: resolución motivada de recursos, normativa técnica general y estructura orgánica."
    , funcionesAsociadas := ["competenciaNormativaSCEArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_derrotable
    , resumen := "Deber de confidencialidad, reserva y secreto bajo causal de destitución, derrotable solo por disposición expresa de jueces o fiscales en un caso específico."
    , funcionesAsociadas := ["divulgacionExpedientePermitidaArt11", "violacionReservaEsCausalDestitucionArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Prohibición de ejercer actividades profesionales afines durante 1 año tras cesar como servidor público de la SCE."
    , funcionesAsociadas := ["plazoIncompatibilidadPostCeseArt12", "puedeEjercerAreaAfinArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Inicio del procedimiento sancionador por competencia desleal agravada de oficio o a petición de interesado con legítimo interés."
    , funcionesAsociadas := ["LegitimadoInicioArt13", "puedeIniciarProcedimientoAgravadoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Ocho requisitos formales de la petición escrita de inicio del procedimiento administrativo sancionador."
    , funcionesAsociadas := ["PeticionInicioArt14", "peticionCumpleRequisitosArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Calificación en 10 días hábiles, subsanación en 5 días hábiles, archivo o inicio facultativo de oficio."
    , funcionesAsociadas := ["plazoCalificacionPeticionArt15", "plazoSubsanacionPeticionArt15", "calificacionEnTerminoArt15", "evaluarSubsanacionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Actuaciones previas de hasta 60 días hábiles tras calificación o conocimiento expreso de oficio."
    , funcionesAsociadas := ["plazoActuacionesPreviasArt16", "evaluarActuacionesPreviasArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Acumulación o división de expedientes en cualquier momento hasta antes de identificar responsabilidades."
    , funcionesAsociadas := ["puedeAcumularODividirArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Facultad de examen y requerimiento documental sin aviso previo antes de la apertura del expediente."
    , funcionesAsociadas := ["requerimientoSinAvisoPrevioArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Carga de la prueba asignada al órgano de investigación, sin perjuicio de pruebas aportadas por investigados."
    , funcionesAsociadas := ["cargaPruebaRecaeEnOrganoInvestigacionArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "10 días hábiles para resolver inicio o archivo; 150 días hábiles de investigación prorrogables por 75 días; notificación obligatoria a SB y SEPS."
    , funcionesAsociadas := ["plazoResolucionInicioArt20", "plazoMaximoInvestigacionArt20", "evaluarResolucionInicioArt20", "evaluarInvestigacionArt20", "requiereNotificacionSFNArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de la resolución de inicio de la etapa de investigación."
    , funcionesAsociadas := ["ResolucionInicioArt21", "resolucionInicioValidaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Tramitación por el procedimiento sancionador del COA de las infracciones administrativas del Art. 56 no derivadas de deslealtad agravada."
    , funcionesAsociadas := ["viaProcedimentalArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Término de 20 días hábiles para descargo del operador investigado y presunción de negativa pura y simple por silencio o extemporaneidad."
    , funcionesAsociadas := ["plazoDescargoArt23", "evaluarDescargoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_determinista
    , resumen := "Ampliación de la resolución de inicio por nuevos responsables o infracciones con nuevo término de 20 días hábiles para descargos."
    , funcionesAsociadas := ["CausalAmpliacionArt24", "procedeAmpliacionArt24", "evaluarDescargoAmpliacionArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Emisión del informe de resultados con propuesta de medidas correctivas y sanciones si se identifica presunta responsabilidad."
    , funcionesAsociadas := ["proponeMedidasYSancionesArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Formulación y notificación de cargos junto al informe de resultados en el término de 5 días hábiles."
    , funcionesAsociadas := ["plazoNotificacionCargosArt26", "evaluarNotificacionCargosArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Archivo de la investigación en 5 días hábiles desde el informe de resultados cuando no se determine responsabilidad."
    , funcionesAsociadas := ["plazoArchivoInvestigacionArt27", "evaluarArchivoInvestigacionArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_determinista
    , resumen := "Término de 15 días hábiles para deducir excepciones o continuación del procedimiento en rebeldía."
    , funcionesAsociadas := ["plazoExcepcionesArt28", "continuaEnRebeldiaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Apertura del término probatorio por 30 días hábiles una vez deducidas excepciones o fenecido su término."
    , funcionesAsociadas := ["plazoProbatorioArt29", "evaluarTerminoProbatorioArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Emisión del dictamen del órgano de investigación en 15 días hábiles con contenido mínimo obligatorio."
    , funcionesAsociadas := ["DictamenArt30", "dictamenValidoArt30", "evaluarDictamenArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Remisión al órgano de resolución: 3 días para notificar, 10 días para descargo y 45 días para resolver (anomalía: refiere recepción del informe de resultados)."
    , funcionesAsociadas := ["evaluarNotificacionResolucionArt31", "evaluarDescargoResolucionArt31", "evaluarResolucionMotivadaArt31", "diasMinimosEntreInformeYDictamen"] }
  , { unidadId := "art-32"
    , categoria := .estandar_abierto
        { unidadId := "art-32"
        , conceptoIndeterminado := "De estimarlo conveniente el órgano de resolución para convocar a audiencia pública"
        , motivoAbstencion := "La convocatoria a audiencia pública queda enteramente sujeta a la valoración discrecional de conveniencia del órgano resolutor."
        , autoridadInterprete := "Órgano de Resolución de la Superintendencia de Competencia Económica" }
    , resumen := "Potestad facultativa de convocar a audiencia pública según criterio de conveniencia."
    , funcionesAsociadas := [] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Potestad del órgano de resolución para requerir actuaciones probatorias complementarias al órgano de investigación."
    , funcionesAsociadas := ["procedeActuacionComplementariaArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo de la resolución motivada y reserva de las acciones civiles de daños y perjuicios."
    , funcionesAsociadas := ["ResolucionFinalArt34", "resolucionFinalValidaArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Archivo del procedimiento sancionador por insuficiencia de elementos."
    , funcionesAsociadas := ["procedeArchivoResolucionArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Ejecutividad del acto administrativo resolutivo desde que causa estado conforme al COA."
    , funcionesAsociadas := ["actoEjecutivoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_mixta
    , resumen := "Catálogo de medidas preventivas y exigencia de ajuste a intensidad, mercado relevante, proporcionalidad y daño."
    , funcionesAsociadas := ["TipoMedidaPreventivaArt37", "medidaPreventivaAdmisibleArt37", "fronteraArt37Proporcionalidad"] }
  , { unidadId := "art-38"
    , categoria := .regla_derrotable
    , resumen := "Suspensión, modificación o revocatoria de medidas preventivas por circunstancias sobrevinientes o desconocidas."
    , funcionesAsociadas := ["procedeModificarMedidaPreventivaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Cese de medidas preventivas por vencimiento del plazo fijado o adopción de la resolución definitiva."
    , funcionesAsociadas := ["medidaPreventivaVigenteArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Caducidad de 4 años de la facultad para iniciar investigaciones de oficio, interrumpible por acto notificado."
    , funcionesAsociadas := ["plazoCaducidadOficioArt40", "evaluarCaducidadOficioArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Prescripción de 4 años para peticiones administrativas agravadas y acciones civiles desde el acto o su cese en infracciones continuadas."
    , funcionesAsociadas := ["plazoPrescripcionArt41", "evaluarPrescripcionArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_determinista
    , resumen := "Compromiso de cese previo a resolución: no implica aceptación de responsabilidad, trámite en 45 días hábiles en expediente accesorio."
    , funcionesAsociadas := ["plazoCompromisoArt42", "evaluarPlazoCompromisoArt42", "compromisoImplicaAceptacionResponsabilidadArt42"] }
  , { unidadId := "art-43"
    , categoria := .regla_determinista
    , resumen := "Facultad de suspender términos y plazos del procedimiento principal hasta por 120 días hábiles para compromiso."
    , funcionesAsociadas := ["topeSuspensionCompromisoArt43", "diasSuspensionEfectivaArt43"] }
  , { unidadId := "art-44"
    , categoria := .regla_mixta
    , resumen := "Condición obligatoria de verificación adecuada y garantía de no reincidencia valorada discrecionalmente por la SCE."
    , funcionesAsociadas := ["cumpleCondicionCompromisoArt44", "fronteraArt44Discrecionalidad"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Resolución motivada aceptando, modificando o desestimando el compromiso; conclusión o continuación sin causal de recusación."
    , funcionesAsociadas := ["DecisionCompromisoArt45", "efectoResolucionCompromisoArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de la resolución sobre el compromiso de cese."
    , funcionesAsociadas := ["ResolucionCompromisoArt46", "resolucionCompromisoValidaArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Término de modificación y desistimiento tácito si no se presentan las correcciones requeridas al compromiso."
    , funcionesAsociadas := ["compromisoDesistidoArt47"] }
  , { unidadId := "art-48"
    , categoria := .regla_determinista
    , resumen := "Inicio de procedimiento administrativo sancionador por incumplimiento del compromiso acordado."
    , funcionesAsociadas := ["procedeSancionPorIncumplimientoCompromisoArt48"] }
  , { unidadId := "art-49"
    , categoria := .regla_mixta
    , resumen := "Derecho a solicitar revisión del compromiso cuando se modifiquen sustancialmente las condiciones del mercado relevante."
    , funcionesAsociadas := ["procedeRevisionCompromisoArt49", "fronteraArt49ModificacionSustancial"] }
  , { unidadId := "art-50"
    , categoria := .regla_determinista
    , resumen := "Potestad de dictar medidas correctivas además de la sanción para prevenir, impedir, corregir o revertir conductas."
    , funcionesAsociadas := ["procedeMedidaCorrectivaArt50"] }
  , { unidadId := "art-51"
    , categoria := .regla_determinista
    , resumen := "Catálogo de medidas correctivas: cese de práctica, actividades o contratos correctivos e inoponibilidad de cláusulas."
    , funcionesAsociadas := ["TipoMedidaCorrectivaArt51", "medidaCorrectivaAdmisibleArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_mixta
    , resumen := "Implementación de medidas correctivas bajo proporcionalidad, razonabilidad y debido proceso sin obstar las sanciones."
    , funcionesAsociadas := ["medidaCorrectivaCompatibleConSancionArt52", "fronteraArt52Proporcionalidad"] }
  , { unidadId := "art-53"
    , categoria := .regla_determinista
    , resumen := "Facultad de ordenar medidas complementarias y aplicar sanciones ante cumplimiento omitido, tardío, parcial o defectuoso."
    , funcionesAsociadas := ["consecuenciaIncumplimientoCorrectivasArt53"] }
  , { unidadId := "art-54"
    , categoria := .regla_derrotable
    , resumen := "Multa de hasta 12 % de ingresos brutos del ejercicio anterior, derrotado este parámetro por falta de acreditación o reincidencia."
    , funcionesAsociadas := ["tasaMultaCompetenciaDeslealArt54", "aplicaParametroIngresosBrutosArt54", "multaTopeArt54"] }
  , { unidadId := "art-55"
    , categoria := .estandar_abierto
        { unidadId := "art-55"
        , conceptoIndeterminado := "Criterios cualitativos de gradación del importe sancionatorio (dimensión de mercado, cuota, alcance, duración, beneficio, agravantes/atenuantes)"
        , motivoAbstencion := "La ley enumera siete criterios de ponderación sin fijar ponderadores numéricos ni fórmula aritmética cerrada."
        , autoridadInterprete := "Órgano de Resolución de la Superintendencia de Competencia Económica" }
    , resumen := "Criterios abiertos para graduar el importe de las sanciones por competencia desleal agravada."
    , funcionesAsociadas := [] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Multa de hasta 10 % de ingresos brutos por 5 infracciones procedimentales graves y de hasta 1 % por omisión o entrega tardía/incorrecta de información."
    , funcionesAsociadas := ["CausalMulta10Art56", "CausalMulta1Art56", "multaTope10Art56", "multaTope1Art56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Multas coercitivas de hasta 200 RBU/SBU al día, independientes de las sanciones, para 5 finalidades de cumplimiento."
    , funcionesAsociadas := ["FinalidadMultaCoercitivaArt57", "topeMultaCoercitivaDiariaArt57", "montoMultaCoercitivaArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_determinista
    , resumen := "Recaudación de multas por la SCE y depósito en la Cuenta Única del Tesoro Nacional."
    , funcionesAsociadas := ["multaIngresaATesoroNacionalArt58"] }
  , { unidadId := "art-59"
    , categoria := .regla_determinista
    , resumen := "Publicación en el Registro Oficial y medios de amplia difusión de resoluciones sancionadoras firmes en sede administrativa."
    , funcionesAsociadas := ["debePublicarseResolucionArt59"] }
  , { unidadId := "art-60"
    , categoria := .regla_determinista
    , resumen := "Ejercicio y delegación de la potestad coactiva por el Superintendente y suscripción de acuerdos de pago."
    , funcionesAsociadas := ["puedeEjercerCoactivaYAcuerdoPagoArt60"] }
  , { unidadId := "art-61"
    , categoria := .regla_determinista
    , resumen := "Prescripción de las sanciones impuestas a los 8 años desde el día siguiente a la imposición, interrumpible por actos de ejecución."
    , funcionesAsociadas := ["plazoPrescripcionSancionArt61", "evaluarPrescripcionSancionArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Notificación y envío obligatorio de copia del expediente a la Fiscalía General del Estado ante indicios de infracción penal."
    , funcionesAsociadas := ["debeRemitirFiscaliaArt62"] }
  , { unidadId := "art-63"
    , categoria := .regla_determinista
    , resumen := "Inhabilitación de 3 años para ejercer cargos públicos conforme a la LOSEP por incumplimiento del Art. 12."
    , funcionesAsociadas := ["aniosInhabilitacionArt63", "aniosInhabilitacionCargosPublicosArt63"] }
  , { unidadId := "art-64"
    , categoria := .regla_determinista
    , resumen := "Apelabilidad de actos administrativos bajo las normas del Código Orgánico Administrativo."
    , funcionesAsociadas := ["actoApelableCOAArt64"] }
  , { unidadId := "art-65"
    , categoria := .regla_determinista
    , resumen := "Procedencia del recurso extraordinario de revisión ante el Superintendente conforme al COA."
    , funcionesAsociadas := ["procedeRevisionExtraordinariaArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_derrotable
    , resumen := "Potestad revocatoria de actos desfavorables o de gravamen, derrotada si implica dispensa prohibida o contraría igualdad, interés público o ley."
    , funcionesAsociadas := ["procedeRevocatoriaArt66"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Seis acciones jurisdiccionales ante juez de lo civil en procedimiento sumario COGEP y publicación/rectificación para literales a–d."
    , funcionesAsociadas := ["AccionJurisdiccionalArt67", "viaJurisdiccionalArt67", "procedePublicacionSentenciaArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Opción excluyente entre procedimiento administrativo y acción judicial en casos agravados (salvo daños y perjuicios) y vía civil en los demás."
    , funcionesAsociadas := ["accionJudicialAdmisibleArt68"] }
  , { unidadId := "art-69"
    , categoria := .regla_determinista
    , resumen := "Legitimación activa amplia salvo acción de daños restringida literalmente al operador económico directamente perjudicado."
    , funcionesAsociadas := ["RolLegitimadoArt69", "tieneLegitimacionArt69"] }
  , { unidadId := "art-70"
    , categoria := .regla_determinista
    , resumen := "Legitimación pasiva de autores, ordenantes y cooperadores; demanda contra el principal por colaboradores y exclusividad civil de daños."
    , funcionesAsociadas := ["SujetoPasivoArt70", "sujetoPasivoValidoArt70"] }
  , { unidadId := "art-71"
    , categoria := .regla_determinista
    , resumen := "Legitimación activa en daños y perjuicios atribuida a toda persona perjudicada (tensión con Art. 69)."
    , funcionesAsociadas := ["tieneLegitimacionDanosArt71"] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Legitimación activa de afectados, gremios y defensores de consumidores para acciones declarativa, de cesación, remoción y rectificación."
    , funcionesAsociadas := ["tieneLegitimacionNoResarcitoriaArt72"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Prescripción de acciones en 1 año desde conocimiento y 3 años absoluto (contradice plazo de 4 años del Art. 41); remisión a LODC para consumidores."
    , funcionesAsociadas := ["plazoPrescripcionConocimientoArt73", "plazoPrescripcionAbsolutoArt73", "evaluarPrescripcionArt73"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .no_operativa
    , resumen := "Cláusula de supletoriedad normativa (LORCPM, COA, Código Civil, COGEP y demás leyes aplicables)."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Prohibición expresa de interpretación extensiva en la aplicación de la Ley."
    , funcionesAsociadas := ["interpretacionExtensivaPermitidaDG2", "requiereInterpretacionEstrictaDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Publicación obligatoria de resoluciones administrativas que causen estado en R.O., web y Gaceta Oficial de la SCE."
    , funcionesAsociadas := ["publicacionObligatoriaDG3"] }
  , { unidadId := "disposicion-reformatoria-primera"
    , categoria := .no_operativa
    , resumen := "Sustitución del texto del artículo 1 de la Ley Orgánica de Regulación y Control del Poder de Mercado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-reformatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Sustitución del texto del artículo 37 de la Ley Orgánica de Regulación y Control del Poder de Mercado."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-primera"
    , categoria := .no_operativa
    , resumen := "Derogatoria expresa de los artículos 25, 26, 27, 27.2, inciso final del 28, y literales del Art. 78 de la LORCPM."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-derogatoria-segunda"
    , categoria := .no_operativa
    , resumen := "Cláusula derogatoria general de disposiciones de igual o inferior jerarquía contrarias a la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Entrada en vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 6. Cobertura 100 % y teoremas universales no tautológicos (incl. anomalías)
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_no_competencia_no_excluye_art2 :
    ∀ (nat : NaturalezaPersona) (sec : SectorPersona) (ori : OrigenPersona)
      (merc conc rel1 rel2 : Bool),
      aplicaLeyArt2 ⟨nat, sec, ori, merc, conc, rel1⟩ =
      aplicaLeyArt2 ⟨nat, sec, ori, merc, conc, rel2⟩ := by
  intro nat sec ori merc conc rel1 rel2
  rfl

theorem thm_costumbre_nunca_exonera_art3 :
    ∀ (c : Bool), costumbreExoneraResponsabilidadArt3 c = false := by
  intro c
  rfl

theorem thm_efectos_hipoteticos_nunca_sancionables_art7 :
    ∀ (sanc : Bool),
      conductaSancionablePorEfectosArt7 true = false ∧
      (conductaSancionablePorEfectosArt7 sanc = true → sanc = false) := by
  intro sanc
  constructor
  · rfl
  · intro h
    cases sanc
    · rfl
    · simp [conductaSancionablePorEfectosArt7] at h

theorem thm_reserva_expediente_solo_juez_o_fiscal_art11 :
    ∀ (juezOFiscal expr : Bool),
      divulgacionExpedientePermitidaArt11 juezOFiscal expr = true →
      juezOFiscal = true ∧ expr = true := by
  intro juezOFiscal expr h
  unfold divulgacionExpedientePermitidaArt11 at h
  cases juezOFiscal <;> cases expr <;> simp at h ⊢

theorem thm_plazo_investigacion_art20_acotado :
    ∀ (conProrroga : Bool),
      150 ≤ (plazoMaximoInvestigacionArt20 conProrroga).valor ∧
      (plazoMaximoInvestigacionArt20 conProrroga).valor ≤ 225 := by
  intro conProrroga
  unfold plazoMaximoInvestigacionArt20 plazoBaseInvestigacionArt20 plazoProrrogaInvestigacionArt20
  cases conProrroga <;> dsimp <;> omega

theorem thm_negativa_pura_y_simple_por_extemporaneo_art23 :
    ∀ (pres : Bool) (d : Dias),
      (!pres || d.valor > 20) →
      evaluarDescargoArt23 pres d = .negativaPuraYSimplePorFaltaOExtemporaneo := by
  intro pres d h
  unfold evaluarDescargoArt23 plazoDescargoArt23
  cases pres with
  | false => rfl
  | true =>
      have hgt : d.valor > 20 := by
        simp at h
        exact h
      have hle : decide (d.valor ≤ 20) = false := by
        simp [Nat.not_le.mpr hgt]
      simp [hle]

theorem thm_caducidad_interrumpida_art40 :
    ∀ (a : Anios),
      evaluarCaducidadOficioArt40 a true = .enTermino := by
  intro a
  rfl

theorem thm_compromiso_no_acepta_responsabilidad_art42 :
    ∀ (p : Bool),
      compromisoImplicaAceptacionResponsabilidadArt42 p = false := by
  intro p
  rfl

theorem thm_suspension_compromiso_acotada_art43 :
    ∀ (d : Dias),
      (diasSuspensionEfectivaArt43 d).valor ≤ 120 := by
  intro d
  unfold diasSuspensionEfectivaArt43 topeSuspensionCompromisoArt43
  dsimp
  omega

theorem thm_multa_art54_acotada_y_monotona :
    ∀ (i1 i2 : CentavosUSD) (m : CentavosUSD),
      i1.valor ≤ i2.valor →
      multaTopeArt54 i1 true false = some m →
      m.valor ≤ (i1.valor * 1200) / 10000 ∧
      ∃ m2, multaTopeArt54 i2 true false = some m2 ∧ m.valor ≤ m2.valor := by
  intro i1 i2 m hle hm
  unfold multaTopeArt54 aplicaParametroIngresosBrutosArt54 tasaMultaCompetenciaDeslealArt54
    aplicarPuntosBase at hm ⊢
  simp at hm ⊢
  subst hm
  refine ⟨Nat.le_refl _, ?_⟩
  exact Nat.div_le_div_right (Nat.mul_le_mul_right 1200 hle)

theorem thm_multa_art56_jerarquia_10_vs_1 :
    ∀ (c10 : CausalMulta10Art56) (c1 : CausalMulta1Art56) (ing : CentavosUSD),
      (multaTope1Art56 c1 ing).valor ≤ (multaTope10Art56 c10 ing).valor := by
  intro c10 c1 ing
  unfold multaTope1Art56 multaTope10Art56 tasaMultaInformacionArt56
    tasaMultaGraveProcedimentalArt56 aplicarPuntosBase
  dsimp
  exact Nat.div_le_div_right (Nat.mul_le_mul_left ing.valor (by omega))

theorem thm_coercitiva_art57_acotada_200_rbu :
    ∀ (f : FinalidadMultaCoercitivaArt57) (s : SBU),
      (montoMultaCoercitivaArt57 f s).cantidad ≤ 200 := by
  intro f s
  unfold montoMultaCoercitivaArt57 topeMultaCoercitivaDiariaArt57
  dsimp
  omega

/-- Anomalía normativa 1 (Art. 41 vs Art. 73): para acciones civiles entre el año 1 (o 3)
    y antes del año 4, el Art. 41 las considera en término mientras el Art. 73 las declara prescritas. -/
theorem thm_contradiccion_prescripcion_art41_vs_art73 :
    ∀ (aniosConoc aniosActo : Anios),
      3 ≤ aniosActo.valor →
      aniosActo.valor < 4 →
      evaluarPrescripcionArt41 aniosActo = .enTermino ∧
      evaluarPrescripcionArt73 aniosConoc aniosActo = .vencidoExtemporaneo := by
  intro aniosConoc aniosActo h3 h4
  unfold evaluarPrescripcionArt41 plazoPrescripcionArt41
    evaluarPrescripcionArt73 plazoPrescripcionConocimientoArt73 plazoPrescripcionAbsolutoArt73
  have hlt : ¬ (aniosActo.valor ≥ 4) := by omega
  have hge : aniosActo.valor ≥ 3 := h3
  simp [hlt, hge]

/-- Anomalía normativa 2 (Art. 69 vs Art. 71): una persona consumidora perjudicada
    que no sea operador económico carece de legitimación en daños según el Art. 69,
    pero sí la tiene según el Art. 71. -/
theorem thm_contradiccion_legitimacion_danos_art69_vs_art71 :
    tieneLegitimacionArt69 .consumidorUsuarioNoOperadorPerjudicado .resarcimientoDanosYPerjuicios = false ∧
    tieneLegitimacionDanosArt71 true = true := by
  constructor <;> rfl

/-- Anomalía normativa 3 (Art. 31 vs Arts. 26-30): los plazos legales previos al envío del
    dictamen al órgano de resolución suman 65 días hábiles, superando el término de 45 días
    hábiles fijado en el Art. 31 si se computara desde la emisión del informe de resultados. -/
theorem thm_anomalia_computo_art31_vs_fases_26_30 :
    plazoResolucionMotivadaArt31.valor < diasMinimosEntreInformeYDictamen.valor := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1, 2, 3, 4, 6, 7, 9, 10, 11
    cumpleObjetoArt1 true true = true ∧
    aplicaLeyArt2 ⟨.natural, .privada, .nacional, true, true, false⟩ = true ∧
    transparenciaExigibleArt3 true false = true ∧
    transparenciaExigibleArt3 true true = false ∧
    concurrenciaSancionesPermitidaArt3 true = true ∧
    esCompetenciaDeslealArt4 ⟨true, true, true, true, false⟩ = true ∧
    clasificarGravedadArt4 ⟨true, true, true, true, true⟩ = .agravada ∧
    imitacionLicitaArt6 false false false = true ∧
    denigracionLicitaArt6 true true true false = true ∧
    discriminacionConsumidorLicitaArt6 true true = true ∧
    publicidadComparativaLicitaArt6 true true true true = true ∧
    esVentaPiramidalArt6 true true = true ∧
    esPublicidadIlicitaArt6 false false false true = true ∧
    actoTipicoSujetoAReglamentoArt6 .violacionSecretosEmpresariales = true ∧
    conductaLicitaArt7 true true = true ∧
    naturalezaInstitucionalArt8 = .organismoTecnicoControlDesconcentrado ∧
    inspeccionDomicilioPermitidaArt9 true false false = false ∧
    inspeccionDomicilioPermitidaArt9 true false true = true ∧
    reservaDocumentalOponibleArt9 true = false ∧
    competenciaNormativaSCEArt10 true false = true ∧
    violacionReservaEsCausalDestitucionArt11 true = true ∧
    -- Art. 12 (frontera 1 año: 0/1/2)
    puedeEjercerAreaAfinArt12 true ⟨0⟩ = false ∧
    puedeEjercerAreaAfinArt12 true ⟨1⟩ = true ∧
    puedeEjercerAreaAfinArt12 true ⟨2⟩ = true ∧
    -- Art. 13, 14, 15 (fronteras 10 días: 9/10/11 y 5 días: 4/5/6)
    puedeIniciarProcedimientoAgravadoArt13 (.peticionParte true) = true ∧
    peticionCumpleRequisitosArt14 ⟨true, true, true, true, true, true, false, true⟩ = true ∧
    calificacionEnTerminoArt15 ⟨9⟩ = .enTermino ∧
    calificacionEnTerminoArt15 ⟨10⟩ = .enTermino ∧
    calificacionEnTerminoArt15 ⟨11⟩ = .vencidoExtemporaneo ∧
    evaluarSubsanacionArt15 true ⟨4⟩ false = .admitidaAInvestigacionPrevia ∧
    evaluarSubsanacionArt15 true ⟨5⟩ false = .admitidaAInvestigacionPrevia ∧
    evaluarSubsanacionArt15 true ⟨6⟩ false = .archivadaPorNoSubsanar ∧
    -- Art. 16, 17, 18, 19 (fronteras 60 días: 59/60/61)
    evaluarActuacionesPreviasArt16 ⟨59⟩ = .enTermino ∧
    evaluarActuacionesPreviasArt16 ⟨60⟩ = .enTermino ∧
    evaluarActuacionesPreviasArt16 ⟨61⟩ = .vencidoExtemporaneo ∧
    puedeAcumularODividirArt17 true true false = true ∧
    requerimientoSinAvisoPrevioArt18 true = true ∧
    cargaPruebaRecaeEnOrganoInvestigacionArt19 = true := by
  decide

example :
    -- Art. 20 (fronteras 10d: 9/10/11; 150d: 149/150/151; 225d = 150+75: 224/225/226)
    evaluarResolucionInicioArt20 ⟨9⟩ = .enTermino ∧
    evaluarResolucionInicioArt20 ⟨10⟩ = .enTermino ∧
    evaluarResolucionInicioArt20 ⟨11⟩ = .vencidoExtemporaneo ∧
    evaluarInvestigacionArt20 ⟨149⟩ false = .enTermino ∧
    evaluarInvestigacionArt20 ⟨150⟩ false = .enTermino ∧
    evaluarInvestigacionArt20 ⟨151⟩ false = .vencidoExtemporaneo ∧
    evaluarInvestigacionArt20 ⟨224⟩ true = .enTermino ∧
    evaluarInvestigacionArt20 ⟨225⟩ true = .enTermino ∧
    evaluarInvestigacionArt20 ⟨226⟩ true = .vencidoExtemporaneo ∧
    plazoMaximoInvestigacionArt20 true = ⟨225⟩ ∧
    plazoMaximoInvestigacionArt20 false = ⟨150⟩ ∧
    requiereNotificacionSFNArt20 true = true ∧
    -- Art. 21, 22, 23 (20d: 19/20/21), 24 (20d: 19/20/21), 25
    resolucionInicioValidaArt21 ⟨true, false, true, true, true, true, true⟩ = true ∧
    viaProcedimentalArt22 false true = .procedimientoSancionadorCOA ∧
    evaluarDescargoArt23 true ⟨19⟩ = .descargoAdmitidoEnTermino ∧
    evaluarDescargoArt23 true ⟨20⟩ = .descargoAdmitidoEnTermino ∧
    evaluarDescargoArt23 true ⟨21⟩ = .negativaPuraYSimplePorFaltaOExtemporaneo ∧
    procedeAmpliacionArt24 .participacionOtrosPresuntosResponsables = true ∧
    evaluarDescargoAmpliacionArt24 ⟨19⟩ = .enTermino ∧
    evaluarDescargoAmpliacionArt24 ⟨20⟩ = .enTermino ∧
    evaluarDescargoAmpliacionArt24 ⟨21⟩ = .vencidoExtemporaneo ∧
    proponeMedidasYSancionesArt25 true = true ∧
    -- Art. 26 (5d: 4/5/6), 27 (5d: 4/5/6), 28 (15d: 14/15/16), 29 (30d: 29/30/31), 30 (15d: 14/15/16)
    evaluarNotificacionCargosArt26 true ⟨4⟩ = some .enTermino ∧
    evaluarNotificacionCargosArt26 true ⟨5⟩ = some .enTermino ∧
    evaluarNotificacionCargosArt26 true ⟨6⟩ = some .vencidoExtemporaneo ∧
    evaluarArchivoInvestigacionArt27 true ⟨4⟩ = some .enTermino ∧
    evaluarArchivoInvestigacionArt27 true ⟨5⟩ = some .enTermino ∧
    evaluarArchivoInvestigacionArt27 true ⟨6⟩ = some .vencidoExtemporaneo ∧
    continuaEnRebeldiaArt28 true ⟨14⟩ = false ∧
    continuaEnRebeldiaArt28 true ⟨15⟩ = false ∧
    continuaEnRebeldiaArt28 true ⟨16⟩ = true ∧
    evaluarTerminoProbatorioArt29 ⟨29⟩ = .enTermino ∧
    evaluarTerminoProbatorioArt29 ⟨30⟩ = .enTermino ∧
    evaluarTerminoProbatorioArt29 ⟨31⟩ = .vencidoExtemporaneo ∧
    dictamenValidoArt30 ⟨true, true, true, true, false⟩ = true ∧
    evaluarDictamenArt30 ⟨14⟩ = .enTermino ∧
    evaluarDictamenArt30 ⟨15⟩ = .enTermino ∧
    evaluarDictamenArt30 ⟨16⟩ = .vencidoExtemporaneo := by
  decide

example :
    -- Art. 31 (3d: 2/3/4; 10d: 9/10/11; 45d: 44/45/46), 33, 34, 35, 36, 37, 38, 39
    evaluarNotificacionResolucionArt31 ⟨2⟩ = .enTermino ∧
    evaluarNotificacionResolucionArt31 ⟨3⟩ = .enTermino ∧
    evaluarNotificacionResolucionArt31 ⟨4⟩ = .vencidoExtemporaneo ∧
    evaluarDescargoResolucionArt31 ⟨9⟩ = .enTermino ∧
    evaluarDescargoResolucionArt31 ⟨10⟩ = .enTermino ∧
    evaluarDescargoResolucionArt31 ⟨11⟩ = .vencidoExtemporaneo ∧
    evaluarResolucionMotivadaArt31 ⟨44⟩ = .enTermino ∧
    evaluarResolucionMotivadaArt31 ⟨45⟩ = .enTermino ∧
    evaluarResolucionMotivadaArt31 ⟨46⟩ = .vencidoExtemporaneo ∧
    procedeActuacionComplementariaArt33 true = true ∧
    resolucionFinalValidaArt34 ⟨true, true, true, true, false, true⟩ = true ∧
    procedeArchivoResolucionArt35 false = true ∧
    actoEjecutivoArt36 true = true ∧
    medidaPreventivaAdmisibleArt37 .ceseConducta true = true ∧
    procedeModificarMedidaPreventivaArt38 true true = true ∧
    medidaPreventivaVigenteArt39 false false = true ∧
    -- Art. 40 (4a: 3/4/5), 41 (4a: 3/4/5), 42 (45d: 44/45/46), 43 (120d: 119/120/121), 44-49
    evaluarCaducidadOficioArt40 ⟨3⟩ false = .enTermino ∧
    evaluarCaducidadOficioArt40 ⟨4⟩ false = .caducado ∧
    evaluarCaducidadOficioArt40 ⟨5⟩ false = .caducado ∧
    evaluarPrescripcionArt41 ⟨3⟩ = .enTermino ∧
    evaluarPrescripcionArt41 ⟨4⟩ = .vencidoExtemporaneo ∧
    evaluarPrescripcionArt41 ⟨5⟩ = .vencidoExtemporaneo ∧
    evaluarPlazoCompromisoArt42 true ⟨44⟩ = .enTermino ∧
    evaluarPlazoCompromisoArt42 true ⟨45⟩ = .enTermino ∧
    evaluarPlazoCompromisoArt42 true ⟨46⟩ = .vencidoExtemporaneo ∧
    diasSuspensionEfectivaArt43 ⟨119⟩ = ⟨119⟩ ∧
    diasSuspensionEfectivaArt43 ⟨120⟩ = ⟨120⟩ ∧
    diasSuspensionEfectivaArt43 ⟨121⟩ = ⟨120⟩ ∧
    cumpleCondicionCompromisoArt44 true true = true ∧
    efectoResolucionCompromisoArt45 true false = .aceptadoConcluyeInvestigacion ∧
    resolucionCompromisoValidaArt46 ⟨true, true, true, true⟩ = true ∧
    compromisoDesistidoArt47 false false = true ∧
    procedeSancionPorIncumplimientoCompromisoArt48 true = true ∧
    procedeRevisionCompromisoArt49 true true = true := by
  decide

example :
    -- Art. 50-54 (1200 bps = 12%), 56 (1000 bps = 10%, 100 bps = 1%), 57 (200 SBU)
    procedeMedidaCorrectivaArt50 true = true ∧
    medidaCorrectivaAdmisibleArt51 .cesePracticaDesleal true = true ∧
    medidaCorrectivaCompatibleConSancionArt52 true = true ∧
    consecuenciaIncumplimientoCorrectivasArt53 true = true ∧
    multaTopeArt54 ⟨10000⟩ true false = some ⟨1200⟩ ∧
    multaTopeArt54 ⟨10000⟩ false false = none ∧
    multaTopeArt54 ⟨10000⟩ true true = none ∧
    multaTope10Art56 .informacionFalsa ⟨10000⟩ = ⟨1000⟩ ∧
    multaTope1Art56 .noSuministraInformacion ⟨10000⟩ = ⟨100⟩ ∧
    montoMultaCoercitivaArt57 .cesarConductaProhibidaOSancionada ⟨199⟩ = ⟨199⟩ ∧
    montoMultaCoercitivaArt57 .cesarConductaProhibidaOSancionada ⟨200⟩ = ⟨200⟩ ∧
    montoMultaCoercitivaArt57 .cesarConductaProhibidaOSancionada ⟨201⟩ = ⟨200⟩ ∧
    -- Art. 58-66 (61: 8a 7/8/9; 63: 3a)
    multaIngresaATesoroNacionalArt58 true = true ∧
    debePublicarseResolucionArt59 true = true ∧
    puedeEjercerCoactivaYAcuerdoPagoArt60 true = true ∧
    evaluarPrescripcionSancionArt61 ⟨7⟩ false = .enTermino ∧
    evaluarPrescripcionSancionArt61 ⟨8⟩ false = .caducado ∧
    evaluarPrescripcionSancionArt61 ⟨9⟩ false = .caducado ∧
    debeRemitirFiscaliaArt62 true = true ∧
    aniosInhabilitacionCargosPublicosArt63 true = ⟨3⟩ ∧
    aniosInhabilitacionCargosPublicosArt63 false = ⟨0⟩ ∧
    actoApelableCOAArt64 true = true ∧
    procedeRevisionExtraordinariaArt65 true = true ∧
    procedeRevocatoriaArt66 true false = true ∧
    -- Art. 67-73 (73: 1a/3a) y Disposiciones
    viaJurisdiccionalArt67 .declarativaDeslealtad = .jurisdiccionCivilSumarioCOGEP ∧
    procedePublicacionSentenciaArt67 .declarativaDeslealtad = true ∧
    accionJudicialAdmisibleArt68 .agravada true .resarcimientoDanosYPerjuicios = true ∧
    accionJudicialAdmisibleArt68 .agravada true .declarativaDeslealtad = false ∧
    sujetoPasivoValidoArt70 (.trabajadorEnFunciones true) = true ∧
    tieneLegitimacionNoResarcitoriaArt72 .declarativaDeslealtad true = true ∧
    evaluarPrescripcionArt73 ⟨0⟩ ⟨2⟩ = .enTermino ∧
    evaluarPrescripcionArt73 ⟨1⟩ ⟨2⟩ = .vencidoExtemporaneo ∧
    evaluarPrescripcionArt73 ⟨0⟩ ⟨3⟩ = .vencidoExtemporaneo ∧
    requiereInterpretacionEstrictaDG2 true = true ∧
    publicacionObligatoriaDG3 true = true ∧
    leyVigenteDesdeRO true ⟨100⟩ ⟨100⟩ = true ∧
    leyVigenteDesdeRO true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelB.LO_RegulacionContraLaCompetenciaDesleal
