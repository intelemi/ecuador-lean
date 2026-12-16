import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_SituacionMilitarYAscenso

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley de Situación Militar y Ascenso**
(R.O. S. 356, 06-11-1961; emitida el 12-09-1961; 109/109 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Todas las 109 unidades (`art-1` a `art-108` y `disposicion-final-unica`) constan vigentes en el corpus.
  - Se formalizan con aritmética entera exacta los plazos de actividad, enfermedad (`1` año / `6` meses),
    comisión exterior (`2` años), disponibilidad (`6` meses, `60` días por mala conducta, `1` año sub judice),
    retiro directo (`< 2` años consecutivos), licencia anual (`30`/`60` días, permiso `3` días),
    pases (`2` años / `1` año clima malsano), reincorporaciones (`≤ 5` años retiro, `≥ 4` años bajo límite de edad,
    proporciones `5`/`6`/`4` y tope `50 %` vacantes), tiempos mínimos de grado y mando (en meses para expresar
    exactamente `18` meses = `1` año `6` meses de subteniente piloto FA), calificación de mérito (`≥ 4`
    circunstancias incluyendo `d` y `e`, rebaja `1` año, décima parte) y reclamo de listas (`30` días / `1` año).
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelB.L4_SituacionMilitarYAscenso

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (109/109 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-situacion-militar-y-ascenso"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 109
  , fechaVigenciaDesde := 19611106
  , fechaConocimiento := 20261215
  }

def unidadesOficiales : List String :=
  [ "art-1", "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10"
  , "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-23", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39", "art-40"
  , "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48", "art-49", "art-50"
  , "art-51", "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-59", "art-60"
  , "art-61", "art-62", "art-63", "art-64", "art-65", "art-66", "art-67", "art-68", "art-69", "art-70"
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76", "art-77", "art-78", "art-79", "art-80"
  , "art-81", "art-82", "art-83", "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90"
  , "art-91", "art-92", "art-93", "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100"
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive CategoriaOficial where
  | profesional
  | reserva
  | asimilado
  deriving DecidableEq, Repr, BEq

inductive ClaseEmpleoArt9 where
  | titular
  | interino
  | accidental
  deriving DecidableEq, Repr, BEq

inductive SituacionOficialArt15 where
  | actividad
  | disponibilidad
  | retiro
  deriving DecidableEq, Repr, BEq

inductive CausalDisponibilidadArt29 where
  | retiroVoluntario
  | licenciaSinSueldo
  | enfermedad
  | limiteEdad
  | faltaVacante
  | incompetenciaProfesional
  | malaConducta
  | autoMotivado
  deriving DecidableEq, Repr, BEq

inductive GradoOficial where
  | subteniente
  | teniente
  | capitan
  | mayor
  | tenienteCoronel
  | coronel
  | general
  deriving DecidableEq, Repr, BEq

inductive CategoriaJerarquicaArt78 where
  | oficialInferior
  | oficialSuperior
  | oficialGeneral
  deriving DecidableEq, Repr, BEq

inductive CriterioAscensoArt87 where
  | egresoInstitutoCadetes
  | soloAntiguedad
  | proporcionAntiguedadOMerito (partesAntiguedad partesMerito : Nat)
  | soloMerito
  deriving DecidableEq, Repr, BEq

inductive CargoComandoEquivalenteArt84 where
  | comandanteSuperiorFFAA
  | jefeEstadoMayorGeneral
  | subsecretarioDefensaNacional
  | subjefeEstadoMayorGeneral
  | comandanteGeneralFuerza
  | plantaOComandoInstitutoInstruccion
  | alumnoInstitutoInstruccion
  | oficialServicioGeografico
  | comisionExterior
  | otroCargoNoEquivalente
  deriving DecidableEq, Repr, BEq

inductive CircunstanciaMeritoArt96 where
  | actuacionCampania
  | citadoOrdenGeneral
  | calificacionSobresalientePruebas
  | resultadoSobresalienteInstruccion
  | conductaEspirituMilitarAnual
  | publicacionObraTecnica
  | trabajoReservadoEMG
  | inventoUtilidadMilitar
  | profesoradoInstitutoMilitar
  | comisionExteriorSatisfactoria
  | desempenioGradoSuperior
  deriving DecidableEq, Repr, BEq

inductive TipoDescuentoPensionArt83 where
  | embargoOrdinario
  | sentenciaAlimentos
  | descuentoVoluntarioPrevisionInmueble
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt12CapacidadProfesional : FormalisationBoundary :=
  { unidadId := "art-12"
  , conceptoIndeterminado :=
      "Capacidad profesional del oficial para conferir un empleo"
  , motivoAbstencion :=
      "La evaluación de capacidad profesional junto con la antigüedad corresponde a la apreciación técnica del mando."
  , autoridadInterprete :=
      "Presidente de la República a propuesta del Ministro de Defensa Nacional"
  }

def fronteraArt75ConvenienciaReincorporacion : FormalisationBoundary :=
  { unidadId := "art-75"
  , conceptoIndeterminado :=
      "Conveniencia institucional de reincorporar a un oficial en Retiro"
  , motivoAbstencion :=
      "El dictamen de conveniencia según la Vida Militar y exámenes corresponde al Consejo Superior de las Fuerzas Armadas."
  , autoridadInterprete :=
      "Consejo Superior de las Fuerzas Armadas y Ministro de Defensa Nacional"
  }

def fronteraArt97ProbidadEspirituCapacidad : FormalisationBoundary :=
  { unidadId := "art-97"
  , conceptoIndeterminado :=
      "Reconocida probidad, alto espíritu militar y gran capacidad profesional"
  , motivoAbstencion :=
      "La valoración ética y profesional de estas cualidades exige deliberación y voto de la mayoría absoluta del Consejo Superior."
  , autoridadInterprete :=
      "Consejo Superior de las Fuerzas Armadas"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes por unidad normativa
-- ============================================================================

-- Art. 1 a Art. 7 (Grado, Despacho y Títulos)
def acreditaGradoConDespachoArt1 (esOficial tieneDespacho : Bool) : Bool :=
  esOficial && tieneDespacho

def despachoValidoArt2
    (cat : CategoriaOficial)
    (decretoEjecutivo firmaPresidente firmaMinistro firmaSubsecretario registroContraloriaYMDN : Bool) : Bool :=
  match cat with
  | .profesional =>
      decretoEjecutivo && firmaPresidente && firmaMinistro && firmaSubsecretario && registroContraloriaYMDN
  | .reserva => firmaMinistro && firmaSubsecretario
  | .asimilado =>
      decretoEjecutivo && firmaPresidente && firmaMinistro && firmaSubsecretario && registroContraloriaYMDN

def tituloAsimiladoVigenteArt3 (cumpleRequisitosProfesionales enEjercicioEmpleo : Bool) : Bool :=
  cumpleRequisitosProfesionales && enEjercicioEmpleo

def mantieneCaracterProfesionalArt4 (tieneDespachoProfesional perdidoPorLey naturalizadoOtroEstado : Bool) : Bool :=
  tieneDespachoProfesional && !perdidoPorLey && !naturalizadoOtroEstado

def elegibleDespachoProfesionalArt5
    (ecuatorianoNacimiento carreraInstitutoExtranjeroAutorizado : Bool)
    (ecuatorianoNacionalizado cadeteColegioMilitarEcuador solicitaEstadoMayor : Bool) : Bool :=
  if ecuatorianoNacimiento then true
  else if ecuatorianoNacionalizado then cadeteColegioMilitarEcuador && !solicitaEstadoMayor
  else carreraInstitutoExtranjeroAutorizado

def suboficialAcreditadoArt6 (tituloComandoFuerza : Bool) : Bool :=
  tituloComandoFuerza

def tropaVoluntariaAcreditadaArt7
    (esFuerzaTerrestre firmaComandanteZona firmaJefeEMZona firmaComandanteEntidad tituloComandanciaFuerza : Bool) : Bool :=
  if esFuerzaTerrestre then firmaComandanteZona && firmaJefeEMZona && firmaComandanteEntidad
  else tituloComandanciaFuerza

-- Art. 8 a Art. 14 (Empleo)
def empleoAsignadoLegalmenteArt8 (funcionCreadaPorLey asignadaPorDecretoEjecutivo : Bool) : Bool :=
  funcionCreadaPorLey && asignadaPorDecretoEjecutivo

def efectosEmpleoArt9 (c : ClaseEmpleoArt9) (tieneDecretoEjecutivo : Bool) : Bool :=
  match c with
  | .titular => true
  | .interino => tieneDecretoEjecutivo
  | .accidental => true

def reemplazoAccidentalAutomaticoArt10
    (sinDecretoEjecutivo oficialProfesionalCombatienteOEjecutivo masAntiguoReparticion : Bool) : Bool :=
  sinDecretoEjecutivo && oficialProfesionalCombatienteOEjecutivo && masAntiguoReparticion

def gradoCompatibleConEmpleoArt11 (nivelGradoOficial nivelGradoEmpleo : Nat) : Bool :=
  decide (nivelGradoOficial ≤ nivelGradoEmpleo)

def puedeComandarUnidadGuerraArt12 (esProfesionalArmaCombatienteOEjecutivo : Bool) : Bool :=
  esProfesionalArmaCombatienteOEjecutivo

def autoridadConfiereEmpleoArt13 (propuestaMinistroDefensa decretoPresidencial : Bool) : Bool :=
  propuestaMinistroDefensa && decretoPresidencial

def cumpleRequisitoComandoAscensoArt14 (pasoPorEmpleosComando : Bool) : Bool :=
  pasoPorEmpleosComando

-- Art. 15 a Art. 27 (Situación y Actividad)
def esSituacionLegalOficialArt15 (_s : SituacionOficialArt15) : Bool :=
  true

def situacionFijadaPorDecretoArt16 (existeDecretoEjecutivo : Bool) : Bool :=
  existeDecretoEjecutivo

def enSituacionActividadArt17 (desempeniaFuncionesPermanentes : Bool) : Bool :=
  desempeniaFuncionesPermanentes

def iniciaActividadPorLlamamientoArt18 (llamadoPorDecretoEjecutivo : Bool) : Bool :=
  llamadoPorDecretoEjecutivo

def tieneSuperioridadEnEjercicioArt19 (ejerceEmpleoSuperior : Bool) : Bool :=
  ejerceEmpleoSuperior

def precedenciaDisciplinariaServiciosArt20 (esOficialEjecutivoNaval enFuerzasNavales : Bool) : Bool :=
  esOficialEjecutivoNaval && enFuerzasNavales

def protegidoEstabilidadActividadArt21 (causalLegalDeCambio : Bool) : Bool :=
  !causalLegalDeCambio

def plazoMaxActividadEnfermedadMesesArt22 : Meses := ⟨12⟩

def mantieneActividadPorEnfermedadActoServicioArt22
    (enActoServicio enfermedadGrave mesesLicencia : Meses) (esEnActoServicio esGrave : Bool) : Bool :=
  let _ := enActoServicio
  let _ := enfermedadGrave
  esEnActoServicio && esGrave && decide (mesesLicencia.valor ≤ plazoMaxActividadEnfermedadMesesArt22.valor)

def plazoConvalecenciaMesesArt23 : Meses := ⟨6⟩

def convalecenciaConSueldoValidaArt23 (curadoEnfermedadGrave mesesSolicitados : Meses) (curado : Bool) : Bool :=
  let _ := curadoEnfermedadGrave
  curado && decide (mesesSolicitados.valor ≤ plazoConvalecenciaMesesArt23.valor)

def duracionMaxComisionExteriorAniosArt24 : Anios := ⟨2⟩

def comisionExteriorEnPlazoArt24
    (aniosComision : Anios) (ordenGobiernoEstudiosMayorDuracion : Bool) : Bool :=
  ordenGobiernoEstudiosMayorDuracion || decide (aniosComision.valor ≤ duracionMaxComisionExteriorAniosArt24.valor)

def actividadPublicaPermitidaEnPazArt25 (tiempoDePaz ajenaAProfesionMilitar : Bool) : Bool :=
  !(tiempoDePaz && ajenaAProfesionMilitar)

def esMasAntiguoArt26
    (tiempoGradoA tiempoGradoB tiempoGradoInfA tiempoGradoInfB califPromocionA califPromocionB : Nat)
    (ambosSubtenientesMismaPromocion : Bool) : Bool :=
  if tiempoGradoA != tiempoGradoB then decide (tiempoGradoA > tiempoGradoB)
  else if ambosSubtenientesMismaPromocion then decide (califPromocionA > califPromocionB)
  else decide (tiempoGradoInfA > tiempoGradoInfB)

def mandoAsimiladoLimitadoACargoArt27 (dentroDeFuncionesCargo : Bool) : Bool :=
  dentroDeFuncionesCargo

-- Art. 28 a Art. 42 (Disponibilidad)
def esDisponibilidadSinMandoArt28 (sinMandoDirecto sinColocacionEfectiva : Bool) : Bool :=
  sinMandoDirecto && sinColocacionEfectiva

def esCausalDisponibilidadArt29 (_c : CausalDisponibilidadArt29) : Bool :=
  true

def maxMesesDisponibilidadGeneral : Meses := ⟨6⟩
def maxDiasDisponibilidadMalaConductaArt36 : Dias := ⟨60⟩
def maxMesesSubJudiceArt37 : Meses := ⟨12⟩

def disponibilidadRetiroVoluntarioEnPlazoArt30 (meses : Meses) : Bool :=
  decide (meses.valor ≤ maxMesesDisponibilidadGeneral.valor)

def vacanteReservadaLicenciaSinSueldoArt31 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor < maxMesesDisponibilidadGeneral.valor)

def disponibilidadPorEnfermedadExcedidaArt32 (mesesEnDisponibilidad : Meses) : Bool :=
  decide (mesesEnDisponibilidad.valor ≤ maxMesesDisponibilidadGeneral.valor)

def disponibilidadPorLimiteEdadEnPlazoArt33 (meses : Meses) : Bool :=
  decide (meses.valor ≤ maxMesesDisponibilidadGeneral.valor)

def mesesDisponibilidadFacultadesExtraordinariasArt34 (mesesServicioActivo : Meses) : Meses :=
  let cuartaParte := mesesServicioActivo.valor / 4
  if cuartaParte ≤ maxMesesDisponibilidadGeneral.valor then ⟨cuartaParte⟩ else maxMesesDisponibilidadGeneral

def pasaARetiroPorIncompetenciaArt35 (mesesEnDisponibilidad : Meses) : Bool :=
  decide (mesesEnDisponibilidad.valor ≥ maxMesesDisponibilidadGeneral.valor)

def estadoDisponibilidadMalaConductaArt36 (diasTranscurridos : Dias) (comprobadaMalaConducta : Bool) : Bool :=
  !comprobadaMalaConducta && decide (diasTranscurridos.valor ≤ maxDiasDisponibilidadMalaConductaArt36.valor)

def debeSepararPorAutoMotivadoArt37
    (sentenciaCondenatoria : Bool) (mesesSubJudice : Meses) : Bool :=
  sentenciaCondenatoria || decide (mesesSubJudice.valor > maxMesesSubJudiceArt37.valor)

def empleoQuedaOcupableDefinitivamenteArt38 (c : CausalDisponibilidadArt29) : Bool :=
  match c with
  | .licenciaSinSueldo => false
  | .enfermedad => false
  | .malaConducta => false
  | .autoMotivado => false
  | _ => true

def puedeAscenderOComisionEnDisponibilidadArt39 (enDisponibilidad : Bool) : Bool :=
  !enDisponibilidad

def tiempoDisponibilidadComputaAntiguedadArt40 (falloAbsolutorioArts36o37 : Bool) : Bool :=
  falloAbsolutorioArts36o37

def procedimientoIncompetenciaConsejoArt41 (informesJefes examenTribunal : Bool) : Bool :=
  informesJefes && examenTribunal

def ordenaSumariaMalaConductaArt42 (informeSuperior ordenMinistroDefensa : Bool) : Bool :=
  informeSuperior && ordenMinistroDefensa

-- Art. 43 a Art. 48 (Retiro)
def conservaDespachoEnRetiroArt43 (enRetiro : Bool) : Bool :=
  enRetiro

def constaEnEscalafonRetiradosArt44 (pasoARetiro : Bool) : Bool :=
  pasoARetiro

def aniosConsecutivosMinimosParaDisponibilidadArt46 : Anios := ⟨2⟩

def puedePasarDirectoARetiroArt45 (solicitudInteresado : Bool) (aniosConsecutivosUltimos : Anios) : Bool :=
  solicitudInteresado || decide (aniosConsecutivosUltimos.valor < aniosConsecutivosMinimosParaDisponibilidadArt46.valor)

def retiroDirectoSinDisponibilidadArt46 (aniosServicioConsecutivo : Anios) : Bool :=
  decide (aniosServicioConsecutivo.valor < aniosConsecutivosMinimosParaDisponibilidadArt46.valor)

def solicitudRetiroPorOrganoRegularArt47 (dirigidaMinistroDefensa porOrganoRegular : Bool) : Bool :=
  dirigidaMinistroDefensa && porOrganoRegular

def ministroAceptaSolicitudRetiroArt48 (sometidoOProximoASumario : Bool) : Bool :=
  !sometidoOProximoASumario

-- Art. 49 a Art. 65 (Reserva, Reclutamiento y Canje de Despachos)
def mantieneCategoriaReservaArt49 (enSituacionReserva : Bool) : Bool :=
  enSituacionReserva

def esOficialReservasArt50 (sirvioConJerarquiaOficial cumplioPrescripcionesMovilizacion : Bool) : Bool :=
  sirvioConJerarquiaOficial || cumplioPrescripcionesMovilizacion

def sujetoFueroYPensionReservaEnActivoArt51 (enServicioActivo : Bool) : Bool :=
  enServicioActivo

def puedeAscenderEnReservaArt52 (enReserva cumpleRequisitos : Bool) : Bool :=
  enReserva && cumpleRequisitos

def despachoValidoEnLlamamientoReservaArt53 (reincorporacionPermanentePaz : Bool) : CategoriaOficial :=
  if reincorporacionPermanentePaz then .profesional else .reserva

def atribucionesIgualesEnMovilizacionArt54 (movilizado : Bool) : Bool :=
  movilizado

def reclutamientoProfesionalValidoArt55 (deInstitutoProfesional tecnicoCivilCurso suboficialPrimerasAntiguedades : Bool) : Bool :=
  deInstitutoProfesional || tecnicoCivilCurso || suboficialPrimerasAntiguedades

def reclutamientoInstitutoExtranjeroArt56 (ecuatoriano autorizacionGobiernoNacional : Bool) : Bool :=
  ecuatoriano && autorizacionGobiernoNacional

def integraCuerpoEstadoMayorArt57 (tituladoEstadoMayor : Bool) : Bool :=
  tituladoEstadoMayor

def reclutamientoReservaValidoArt58 (cumpleFuenteLegal : Bool) : Bool :=
  cumpleFuenteLegal

def despachoReservaGradoSuperiorEnMovilizacionArt59
    (tieneDespachoProfesional retiradoPorInvalidez llamadoEnMovilizacion : Bool) : Bool :=
  tieneDespachoProfesional && !retiradoPorInvalidez && llamadoEnMovilizacion

def excluidoGradoSuperiorPorConductaOIncompetenciaArt60
    (retiradoIncompetenciaOMalaConducta : Bool) : Bool :=
  !retiradoIncompetenciaOMalaConducta

def invalidoAbsolutoSoloEnRetiradosArt61 (invalidoAbsoluto : Bool) : Bool :=
  invalidoAbsoluto

def aniosServicioSargentoReservaArt62 : Anios := ⟨7⟩
def aniosGradoSargentoReservaArt62 : Anios := ⟨2⟩

def sargentoPrimeroDerechoSubtenienteReservaArt62
    (separacionVoluntaria retiradoInvalidezOMalaConducta : Bool)
    (aniosServicio aniosEnGrado : Anios) : Bool :=
  separacionVoluntaria && !retiradoInvalidezOMalaConducta &&
  decide (aniosServicio.valor > aniosServicioSargentoReservaArt62.valor) &&
  decide (aniosEnGrado.valor ≥ aniosGradoSargentoReservaArt62.valor)

def reclutamientoTropaConformeSMOArt63 (cumpleSMO : Bool) : Bool :=
  cumpleSMO

def puedeCanjearDespachoArmaCombatienteArt64
    (esProfesionalArmaCombatiente aproboCursoEspecializacion decretoEjecutivo : Bool) : Bool :=
  esProfesionalArmaCombatiente && aproboCursoEspecializacion && decretoEjecutivo

def puedeCanjearPorDespachoProfesionalArt65 (cat : CategoriaOficial) : Bool :=
  cat == .profesional

-- Art. 66 a Art. 74 (Licencias, Pases y Comisiones)
def diasLicenciaAnualArt66 : Dias := ⟨30⟩
def diasLicenciaAcumuladaMaxArt66 : Dias := ⟨60⟩

def diasLicenciaPermitidosArt66 (noUsoAnioAnterior : Bool) (diasSolicitados : Dias) : Bool :=
  let tope := if noUsoAnioAnterior then diasLicenciaAcumuladaMaxArt66.valor else diasLicenciaAnualArt66.valor
  decide (diasSolicitados.valor ≤ tope)

def maxDiasPermisoComandanteUnidadArt67 : Dias := ⟨3⟩

def permisoUnidadLocalValidoArt67
    (fueraCabeceraZonaOGrandeUnidad noAfectaServicio : Bool) (diasPermiso : Dias) : Bool :=
  fueraCabeceraZonaOGrandeUnidad && noAfectaServicio &&
  decide (diasPermiso.valor ≤ maxDiasPermisoComandanteUnidadArt67.valor)

def paseDecretadoValidoArt68 (porNecesidadServicio porSaludOParticular : Bool) : Bool :=
  porNecesidadServicio || porSaludOParticular

def jefeReparticionSolicitaPaseArt69 (porMejorServicio : Bool) : Bool :=
  porMejorServicio

def aniosPermanenciaPaseOrdinarioArt70 : Anios := ⟨2⟩
def aniosPermanenciaClimaMalsanoArt70 : Anios := ⟨1⟩

def puedeSolicitarPaseArt70
    (aniosEnLocalidad : Anios) (climaMalsano prescripcionMedicaCertificada : Bool) : Bool :=
  if prescripcionMedicaCertificada then true
  else if climaMalsano then decide (aniosEnLocalidad.valor ≥ aniosPermanenciaClimaMalsanoArt70.valor)
  else decide (aniosEnLocalidad.valor ≥ aniosPermanenciaPaseOrdinarioArt70.valor)

def paseComandoParaAscensoArt71 (necesitaParaAscenso informeRazonadoEMGSuplente : Bool) : Bool :=
  necesitaParaAscenso || informeRazonadoEMGSuplente

def esComisionProfesionalArt72 (tareaEspecialProfesional enServicioActivo : Bool) : Bool :=
  tareaEspecialProfesional && enServicioActivo

def ordenComisionValidaArt73 (porDecretoEjecutivo porSuperiorDirecto : Bool) : Bool :=
  porDecretoEjecutivo || porSuperiorDirecto

def registraComisionEnLibroVidaArt74 (cumplidaPorOficial : Bool) : Bool :=
  cumplidaPorOficial

-- Art. 75 a Art. 79 (Reincorporaciones)
def dictamenReincorporacionArt75 (apruebaConsejoSuperior existeVacante : Bool) : Bool :=
  apruebaConsejoSuperior && existeVacante

def topeVacantesReincorporacionGeneralBpsArt76 : PuntosBase := ⟨5000⟩

def reincorporacionGeneralOSuperiorEMAutorizadaArt76
    (motivosDefensaONecesidad sinCausales678Art29 : Bool)
    (reincorporados totalVacantes : Nat) : Bool :=
  motivosDefensaONecesidad && sinCausales678Art29 && totalVacantes > 0 &&
  decide (reincorporados * 10000 ≤ totalVacantes * topeVacantesReincorporacionGeneralBpsArt76.valor)

def maxAniosRetiroReincorporacionArt77 : Anios := ⟨5⟩
def margenMinimoEdadReincorporacionArt77 : Anios := ⟨4⟩

def cumpleRequisitosReincorporacionArt77
    (aniosEnRetiro edadActual edadLimiteRetiroGrado : Anios) (aproboExamenGradoSuperior : Bool) : Bool :=
  aproboExamenGradoSuperior &&
  decide (aniosEnRetiro.valor ≤ maxAniosRetiroReincorporacionArt77.valor) &&
  decide (edadActual.valor + margenMinimoEdadReincorporacionArt77.valor ≤ edadLimiteRetiroGrado.valor)

def ascensosPorReincorporacionInferiorArt78 : Nat := 5
def ascensosPorReincorporacionSuperiorArt78 : Nat := 6
def ascensosPorReincorporacionGeneralArt78 : Nat := 4

def cupoReincorporacionesPorAscensosArt78 (cat : CategoriaJerarquicaArt78) (ascensos : Nat) : Nat :=
  match cat with
  | .oficialInferior => ascensos / ascensosPorReincorporacionInferiorArt78
  | .oficialSuperior => ascensos / ascensosPorReincorporacionSuperiorArt78
  | .oficialGeneral => ascensos / ascensosPorReincorporacionGeneralArt78

def puedeVolverRetiradoPorEdadIncompetenciaOMalaConductaArt79 (enMovilizacion : Bool) : Bool :=
  enMovilizacion

-- Art. 80 a Art. 84 (Sueldos, Pensiones y Comando equivalente)
def sueldoMonedaExtranjeraExteriorArt80 (comisionEnExterior : Bool) : Bool :=
  comisionEnExterior

def porcentajeSueldoReservaInstruccionBpsArt81 : PuntosBase := ⟨5000⟩

def asignacionReservaInstruccionBpsArt81 (prefierePensionRetiro tienePensionRetiro : Bool) : PuntosBase :=
  if tienePensionRetiro && prefierePensionRetiro then ⟨0⟩
  else porcentajeSueldoReservaInstruccionBpsArt81

def porcentajeSueldoReservaMovilizacionBpsArt82 : PuntosBase := ⟨10000⟩

def asignacionReservaMovilizacionBpsArt82 (enMovilizacion : Bool) : PuntosBase :=
  if enMovilizacion then porcentajeSueldoReservaMovilizacionBpsArt82 else ⟨0⟩

def descuentoPermitidoEnPensionRetiroArt83 (t : TipoDescuentoPensionArt83) : Bool :=
  match t with
  | .embargoOrdinario => false
  | .sentenciaAlimentos => true
  | .descuentoVoluntarioPrevisionInmueble => true

def computaComoComandoTropasArt84 (c : CargoComandoEquivalenteArt84) : Bool :=
  match c with
  | .otroCargoNoEquivalente => false
  | _ => true

-- Art. 85 a Art. 101 (Consejo Superior y Ascensos)
def ejerceCompetenciaConsejoSuperiorArt85 (calificaYClasifica garantizaCarrera : Bool) : Bool :=
  calificaYClasifica && garantizaCarrera

def miembrosNatosConsejoArt86 : Nat := 5
def miembrosEleccionConsejoArt86 : Nat := 4

def sesionConsejoValidaArt86 (natosPresentes eleccionPresentes : Nat) (asuntoMarinaOAviacion presenteMasAltoGradoFuerza : Bool) : Bool :=
  decide (natosPresentes ≤ miembrosNatosConsejoArt86 && eleccionPresentes ≤ miembrosEleccionConsejoArt86) &&
  (!asuntoMarinaOAviacion || presenteMasAltoGradoFuerza)

def criterioAscensoPorGradoArt87 (g : GradoOficial) : CriterioAscensoArt87 :=
  match g with
  | .subteniente => .egresoInstitutoCadetes
  | .teniente => .soloAntiguedad
  | .capitan => .proporcionAntiguedadOMerito 4 1
  | .mayor => .proporcionAntiguedadOMerito 1 1
  | .tenienteCoronel => .proporcionAntiguedadOMerito 1 2
  | .coronel => .soloMerito
  | .general => .soloMerito

def habilitadoAscensoArt88 (capacidadComprobada : Bool) : Bool :=
  capacidadComprobada

def aniosMinGradoSubtenienteArt89 : Anios := ⟨2⟩
def aniosMinGradoDemasArt89 : Anios := ⟨3⟩
def rebajaMaxMeritoAniosArt89 : Anios := ⟨1⟩

def cumpleTiempoEnGradoCombatienteArt89
    (g : GradoOficial) (aniosEnGrado : Anios)
    (hizoGuarnicionFronteraOArchipielago rebajaMeritoAplicada : Bool) : Bool :=
  let base := match g with
    | .subteniente => aniosMinGradoSubtenienteArt89.valor
    | _ => aniosMinGradoDemasArt89.valor
  let req := if rebajaMeritoAplicada then base - rebajaMaxMeritoAniosArt89.valor else base
  let reqMayor := match g with
    | .mayor => hizoGuarnicionFronteraOArchipielago
    | _ => true
  reqMayor && decide (aniosEnGrado.valor ≥ req)

def mandoEfectivoMinSubtenienteArt90 : Anios := ⟨2⟩
def mandoEfectivoMinTenienteCapitanArt90 : Anios := ⟨2⟩
def mandoEfectivoMinMayorACoronelArt90 : Anios := ⟨1⟩

def cumpleMandoEfectivoTropasArt90 (g : GradoOficial) (aniosMando : Anios) : Bool :=
  match g with
  | .subteniente => decide (aniosMando.valor ≥ mandoEfectivoMinSubtenienteArt90.valor)
  | .teniente => decide (aniosMando.valor ≥ mandoEfectivoMinTenienteCapitanArt90.valor)
  | .capitan => decide (aniosMando.valor ≥ mandoEfectivoMinTenienteCapitanArt90.valor)
  | .mayor => decide (aniosMando.valor ≥ mandoEfectivoMinMayorACoronelArt90.valor)
  | .tenienteCoronel => decide (aniosMando.valor ≥ mandoEfectivoMinMayorACoronelArt90.valor)
  | .coronel => decide (aniosMando.valor ≥ mandoEfectivoMinMayorACoronelArt90.valor)
  | .general => true

def mesesVueloSubtenienteArt91 : Meses := ⟨18⟩
def mesesVueloTenCapMayArt91 : Meses := ⟨24⟩
def mesesVueloTcrnCorArt91 : Meses := ⟨36⟩

def cumpleTiempoPilotoFAAArt91
    (g : GradoOficial) (mesesEnGrado : Meses) (enActividadVuelo dispensaPresidencialMerito : Bool) : Bool :=
  if dispensaPresidencialMerito then true
  else if !enActividadVuelo then
    let reqOrd := match g with
      | .subteniente => 24
      | _ => 36
    decide (mesesEnGrado.valor ≥ reqOrd)
  else
    match g with
    | .subteniente => decide (mesesEnGrado.valor ≥ mesesVueloSubtenienteArt91.valor)
    | .teniente => decide (mesesEnGrado.valor ≥ mesesVueloTenCapMayArt91.valor)
    | .capitan => decide (mesesEnGrado.valor ≥ mesesVueloTenCapMayArt91.valor)
    | .mayor => decide (mesesEnGrado.valor ≥ mesesVueloTenCapMayArt91.valor)
    | .tenienteCoronel => decide (mesesEnGrado.valor ≥ mesesVueloTcrnCorArt91.valor)
    | .coronel => decide (mesesEnGrado.valor ≥ mesesVueloTcrnCorArt91.valor)
    | .general => true

def aniosAdicionalesServiciosArt92 : Anios := ⟨1⟩

def cumpleTiempoOficialServiciosArt92 (g : GradoOficial) (aniosEnGrado : Anios) (aproboExamenes : Bool) : Bool :=
  let base := match g with
    | .subteniente => aniosMinGradoSubtenienteArt89.valor
    | _ => aniosMinGradoDemasArt89.valor
  aproboExamenes && decide (aniosEnGrado.valor ≥ base + aniosAdicionalesServiciosArt92.valor)

def aniosConsecutivosCalificacionArt93 : Anios := ⟨2⟩

def cumpleListasAscensoArt93 (aproboExamenesEscritoOralPractico : Bool) (aniosConsecutivosCalificacion : Anios) : Bool :=
  aproboExamenesEscritoOralPractico &&
  decide (aniosConsecutivosCalificacion.valor ≥ aniosConsecutivosCalificacionArt93.valor)

def miembrosTribunalEstadoMayorArt94 : Nat := 3

def sustituyeExamenesEstadoMayorArt94
    (diplomadoEstadoMayor presentoTemaEMG : Bool) (numMiembrosTribunal : Nat) : Bool :=
  diplomadoEstadoMayor && presentoTemaEMG && numMiembrosTribunal == miembrosTribunalEstadoMayorArt94

def suspendeRequisitosAscensoPorMovilizacionArt95 (movilizacionGeneralInternacional : Bool) : Bool :=
  movilizacionGeneralInternacional

def evaluaCircunstanciaMeritoArt96 (_c : CircunstanciaMeritoArt96) : Bool :=
  true

def minCircunstanciasMeritoArt97 : Nat := 4

def calificaSeleccionMeritoArt97
    (circunstancias : List CircunstanciaMeritoArt96) (mayoriaAbsolutaVocalesConceptos : Bool) : Bool :=
  let unicas := circunstancias.eraseDups
  unicas.length ≥ minCircunstanciasMeritoArt97 &&
  unicas.contains .resultadoSobresalienteInstruccion &&
  unicas.contains .conductaEspirituMilitarAnual &&
  mayoriaAbsolutaVocalesConceptos

def divisorDecimaParteArt98 : Nat := 10

def cupoSobrepasoMeritoArt98 (g : GradoOficial) (totalOficialesGradoPaz : Nat) : Nat :=
  match g with
  | .capitan => totalOficialesGradoPaz / divisorDecimaParteArt98
  | .mayor => totalOficialesGradoPaz / divisorDecimaParteArt98
  | _ => 0

def puedeSerSeleccionadoMeritoSinNotaMinimaArt99 (alcanzoNotaMinimaIdoneidad : Bool) : Bool :=
  alcanzoNotaMinimaIdoneidad

def plazoReclamoListasDiasArt100 : Dias := ⟨30⟩

def reclamoListaEnPlazoArt100 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoReclamoListasDiasArt100.valor)

def vigenciaListaDefinitivaAniosArt101 : Anios := ⟨1⟩

def puedeAlterarListaDefinitivaArt101 (faltaGraveDisciplinariaComprobada : Bool) (aniosTranscurridos : Anios) : Bool :=
  faltaGraveDisciplinariaComprobada || decide (aniosTranscurridos.valor ≥ vigenciaListaDefinitivaAniosArt101.valor)

-- Art. 102 a Art. 108 y Disposición Final Única
def actividadCompatibleConProfesionArt102 (perjudicaLaboresProfesionales : Bool) : Bool :=
  !perjudicaLaboresProfesionales

def puedeSerGarantePoliticoOAdminArt103 (enServicioActivoODisponibilidad : Bool) : Bool :=
  !enServicioActivoODisponibilidad

def oficialExtranjeroEjerceJurisdiccionOAdminArt104 (_esOficialExtranjero : Bool) : Bool :=
  false

def puedeUsarCondecoracionArt105 (esExtranjeraOCivil autorizacionPresidencial : Bool) : Bool :=
  !esExtranjeraOCivil || autorizacionPresidencial

def derechoAsistenciaSanitariaMilitarArt106 (retiradoOReserva pagaEstancia : Bool) : Bool :=
  retiradoOReserva && pagaEstancia

def estadoAbonaFuneralesArt107 (fallecioEnServicioActivo esOficialGeneral : Bool) : Bool :=
  fallecioEnServicioActivo || esOficialGeneral

def cadeteBajoJurisdiccionMilitarArt108 (nombradoCadete : Bool) : Bool :=
  nombradoCadete

def vigenciaCodificacionDFU (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 109/109
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .definicion, resumen := "Caracterización del grado de los oficiales y acreditación mediante Despacho.", funcionesAsociadas := ["acreditaGradoConDespachoArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Firmas, Decreto Ejecutivo y registros exigidos para Despacho profesional y de Reserva.", funcionesAsociadas := ["despachoValidoArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista, resumen := "Requisitos y validez temporal de los títulos de oficiales asimilados.", funcionesAsociadas := ["tituloAsimiladoVigenteArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Carácter permanente del Despacho profesional y causales de pérdida.", funcionesAsociadas := ["mantieneCaracterProfesionalArt4"] }
  , { unidadId := "art-5", categoria := .regla_derrotable, resumen := "Concesión de Despachos profesionales a ecuatorianos por nacimiento o naturalización con restricción de Estado Mayor.", funcionesAsociadas := ["elegibleDespachoProfesionalArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Carácter profesional de Suboficiales acreditado por título de Comandos de Fuerza.", funcionesAsociadas := ["suboficialAcreditadoArt6"] }
  , { unidadId := "art-7", categoria := .regla_determinista, resumen := "Expedición de títulos para clases, soldados y tripulantes voluntarios contratados.", funcionesAsociadas := ["tropaVoluntariaAcreditadaArt7"] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Definición de empleo asignado a oficiales por Decreto Ejecutivo.", funcionesAsociadas := ["empleoAsignadoLegalmenteArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Clasificación del empleo en titular, interino (con Decreto) y accidental.", funcionesAsociadas := ["efectosEmpleoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Ocupación accidental automática de vacante por el oficial combatiente o ejecutivo más antiguo.", funcionesAsociadas := ["reemplazoAccidentalAutomaticoArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Habilitación para ejercer empleos superiores y prohibición de ocupar funciones inferiores.", funcionesAsociadas := ["gradoCompatibleConEmpleoArt11"] }
  , { unidadId := "art-12", categoria := .regla_mixta, resumen := "Criterios de antigüedad/capacidad para empleos y reserva de comando de guerra.", funcionesAsociadas := ["puedeComandarUnidadGuerraArt12", "fronteraArt12CapacidadProfesional"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Atribución del Presidente a propuesta del Ministro de Defensa para conferir empleos.", funcionesAsociadas := ["autoridadConfiereEmpleoArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Requisito indispensable de haber pasado por empleos de Comando para el ascenso.", funcionesAsociadas := ["cumpleRequisitoComandoAscensoArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Situaciones militares de los oficiales: Actividad, Disponibilidad y Retiro.", funcionesAsociadas := ["esSituacionLegalOficialArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Determinación individual de la situación militar mediante Decreto Ejecutivo.", funcionesAsociadas := ["situacionFijadaPorDecretoArt16"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición de Actividad como desempeño de funciones en las Fuerzas Armadas permanentes.", funcionesAsociadas := ["enSituacionActividadArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Inicio de la situación de Actividad desde la fecha del llamamiento por Decreto Ejecutivo.", funcionesAsociadas := ["iniciaActividadPorLlamamientoArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista, resumen := "Precedencia de la antigüedad y superioridad funcional derivada del empleo.", funcionesAsociadas := ["tieneSuperioridadEnEjercicioArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Subordinación disciplinaria de Servicios y precedencia ejecutiva en Fuerzas Navales.", funcionesAsociadas := ["precedenciaDisciplinariaServiciosArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable, resumen := "Derecho de estabilidad en actividad salvo causas determinadas en la Ley.", funcionesAsociadas := ["protegidoEstabilidadActividadArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Mantenimiento en actividad eximido de funciones hasta 1 año (12 meses) por enfermedad grave en servicio.", funcionesAsociadas := ["mantieneActividadPorEnfermedadActoServicioArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Derecho a 6 meses de licencia con sueldo para convalecencia tras curación de enfermedad grave.", funcionesAsociadas := ["convalecenciaConSueldoValidaArt23"] }
  , { unidadId := "art-24", categoria := .regla_derrotable, resumen := "Duración máxima de 2 años para comisiones en el exterior, salvo estudios autorizados.", funcionesAsociadas := ["comisionExteriorEnPlazoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Prohibición en tiempo de paz de desempeñar actividades públicas ajenas a la profesión.", funcionesAsociadas := ["actividadPublicaPermitidaEnPazArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Reglas de cómputo y desempate de la antigüedad entre oficiales y subtenientes.", funcionesAsociadas := ["esMasAntiguoArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Alcance del mando y prerrogativas del oficial asimilado limitado a su cargo.", funcionesAsociadas := ["mandoAsimiladoLimitadoACargoArt27"] }
  , { unidadId := "art-28", categoria := .definicion, resumen := "Definición de Disponibilidad como situación transitoria sin mando ni colocación efectiva.", funcionesAsociadas := ["esDisponibilidadSinMandoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Catálogo de ocho causales taxativas de pase a Disponibilidad.", funcionesAsociadas := ["esCausalDisponibilidadArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Plazo máximo de 6 meses de Disponibilidad para tramitar retiro voluntario o pase a Reservas.", funcionesAsociadas := ["disponibilidadRetiroVoluntarioEnPlazoArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Reserva de vacante en Planta hasta por 6 meses en disponibilidad por licencia sin sueldo.", funcionesAsociadas := ["vacanteReservadaLicenciaSinSueldoArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Disponibilidad por enfermedad o convalecencia hasta 6 meses con sueldo y reserva de vacante.", funcionesAsociadas := ["disponibilidadPorEnfermedadExcedidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Disponibilidad por límite de edad hasta un máximo de 6 meses.", funcionesAsociadas := ["disponibilidadPorLimiteEdadEnPlazoArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Disponibilidad hasta 6 meses por falta de vacante y regla de cuarta parte tras Facultades Extraordinarias.", funcionesAsociadas := ["mesesDisponibilidadFacultadesExtraordinariasArt34"] }
  , { unidadId := "art-35", categoria := .regla_determinista, resumen := "Disponibilidad hasta 6 meses por incompetencia profesional comprobada previa a retiro.", funcionesAsociadas := ["pasaARetiroPorIncompetenciaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Disponibilidad por presunta mala conducta hasta 60 días para información sumaria.", funcionesAsociadas := ["estadoDisponibilidadMalaConductaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Disponibilidad por auto motivado y separación por sentencia condenatoria o exceso de 1 año sub judice.", funcionesAsociadas := ["debeSepararPorAutoMotivadoArt37"] }
  , { unidadId := "art-38", categoria := .regla_derrotable, resumen := "Vacancia ocupable de empleos en disponibilidad salvo causales 2, 3, 7 y 8 del Art. 29.", funcionesAsociadas := ["empleoQuedaOcupableDefinitivamenteArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Prohibición de ascenso y de comisión del servicio para oficiales en Disponibilidad.", funcionesAsociadas := ["puedeAscenderOComisionEnDisponibilidadArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable, resumen := "No cómputo de disponibilidad para antigüedad/ascenso salvo fallo absolutorio (Arts. 36 y 37).", funcionesAsociadas := ["tiempoDisponibilidadComputaAntiguedadArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Procedimiento ante Consejo Superior y Tribunal examinador por incompetencia profesional.", funcionesAsociadas := ["procedimientoIncompetenciaConsejoArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Colocación en disponibilidad y orden de información sumaria por el Ministro ante mala conducta.", funcionesAsociadas := ["ordenaSumariaMalaConductaArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "Definición de Retiro conservando Despachos y carácter profesional fuera de cuadros permanentes.", funcionesAsociadas := ["conservaDespachoEnRetiroArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Pertenencia de retirados al Cuerpo de Oficiales Retirados y Escalafones.", funcionesAsociadas := ["constaEnEscalafonRetiradosArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Exigencia de Disponibilidad previa al Retiro salvo solicitud del interesado o caso del Art. 46.", funcionesAsociadas := ["puedePasarDirectoARetiroArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Retiro directo sin Disponibilidad si no sirvió consecutivamente los últimos 2 años.", funcionesAsociadas := ["retiroDirectoSinDisponibilidadArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Presentación de solicitud de retiro voluntario al Ministro de Defensa por órgano regular.", funcionesAsociadas := ["solicitudRetiroPorOrganoRegularArt47"] }
  , { unidadId := "art-48", categoria := .regla_derrotable, resumen := "Negativa obligatoria de solicitud de retiro cuando el oficial esté o vaya a ser sometido a sumario.", funcionesAsociadas := ["ministroAceptaSolicitudRetiroArt48"] }
  , { unidadId := "art-49", categoria := .definicion, resumen := "Definición de situación de Reserva para ejercicio de categoría en casos legales.", funcionesAsociadas := ["mantieneCategoriaReservaArt49"] }
  , { unidadId := "art-50", categoria := .definicion, resumen := "Determinación de quiénes integran la categoría de oficiales de Reservas.", funcionesAsociadas := ["esOficialReservasArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Sujeción al fuero militar y derechos de pensión de oficiales de Reservas en servicio activo.", funcionesAsociadas := ["sujetoFueroYPensionReservaEnActivoArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Derecho al ascenso de oficiales de Reservas cumpliendo requisitos legales y reglamentarios.", funcionesAsociadas := ["puedeAscenderEnReservaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Validez de grados de Reserva en llamamiento temporal vs despachos profesionales en reincorporación permanente.", funcionesAsociadas := ["despachoValidoEnLlamamientoReservaArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Equiparación de atribuciones de oficiales de Reservas movilizados con profesionales permanentes.", funcionesAsociadas := ["atribucionesIgualesEnMovilizacionArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Fuentes de reclutamiento de oficiales profesionales (institutos, técnicos civiles, suboficiales).", funcionesAsociadas := ["reclutamientoProfesionalValidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Reclutamiento de ecuatorianos con estudios militares autorizados en institutos extranjeros.", funcionesAsociadas := ["reclutamientoInstitutoExtranjeroArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Conformación del cuerpo de Estado Mayor por oficiales titulados.", funcionesAsociadas := ["integraCuerpoEstadoMayorArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Fuentes de reclutamiento de oficiales de Reservas (literales a–f).", funcionesAsociadas := ["reclutamientoReservaValidoArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable, resumen := "Concesión de Despachos de Reserva del grado inmediato superior en movilización salvo invalidez.", funcionesAsociadas := ["despachoReservaGradoSuperiorEnMovilizacionArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista, resumen := "Exclusión del beneficio del Art. 59 a retirados por incompetencia profesional o mala conducta.", funcionesAsociadas := ["excluidoGradoSuperiorPorConductaOIncompetenciaArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Permanencia exclusiva de inválidos absolutos en el cuerpo de oficiales retirados.", funcionesAsociadas := ["invalidoAbsolutoSoloEnRetiradosArt61"] }
  , { unidadId := "art-62", categoria := .regla_derrotable, resumen := "Derecho de sargentos primeros (> 7 años servicio y ≥ 2 en grado) a Despachos de Subtenientes de Reservas.", funcionesAsociadas := ["sargentoPrimeroDerechoSubtenienteReservaArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Reclutamiento de suboficiales, clases y soldados conforme Ley de Servicio Militar y Reglamento.", funcionesAsociadas := ["reclutamientoTropaConformeSMOArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Requisitos para canje de despachos de Arma Combatiente (curso de especialización y Decreto Ejecutivo).", funcionesAsociadas := ["puedeCanjearDespachoArmaCombatienteArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Prohibición absoluta de canje de despachos de Reservas o Asimilados por profesionales.", funcionesAsociadas := ["puedeCanjearPorDespachoProfesionalArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Licencia anual de 30 días acumulable hasta 60 días en el año siguiente.", funcionesAsociadas := ["diasLicenciaPermitidosArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Permisos hasta por 3 días concedidos por comandantes fuera de cabeceras de Zona/Grande Unidad.", funcionesAsociadas := ["permisoUnidadLocalValidoArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Causales habilitantes para decretar pases de oficiales y tropa.", funcionesAsociadas := ["paseDecretadoValidoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Facultad de jefes de repartición para solicitar pases por mejor servicio.", funcionesAsociadas := ["jefeReparticionSolicitaPaseArt69"] }
  , { unidadId := "art-70", categoria := .regla_derrotable, resumen := "Permanencia de 2 años (1 año en clima malsano) para solicitar pase, salvo prescripción médica.", funcionesAsociadas := ["puedeSolicitarPaseArt70"] }
  , { unidadId := "art-71", categoria := .regla_derrotable, resumen := "Derecho a pase a reparto con Comando de tropas para ascenso, supletorio por informe EMG.", funcionesAsociadas := ["paseComandoParaAscensoArt71"] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Definición de comisiones como tareas especiales profesionales en servicio activo.", funcionesAsociadas := ["esComisionProfesionalArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Autoridades competentes para ordenar comisiones (Decreto Ejecutivo o Superiores directos).", funcionesAsociadas := ["ordenComisionValidaArt73"] }
  , { unidadId := "art-74", categoria := .regla_determinista, resumen := "Registro obligatorio de comisiones cumplidas por oficiales en el Libro de Vida Militar.", funcionesAsociadas := ["registraComisionEnLibroVidaArt74"] }
  , { unidadId := "art-75", categoria := .regla_mixta, resumen := "Trámite de reincorporación mediante dictamen del Consejo Superior y verificación de vacantes.", funcionesAsociadas := ["dictamenReincorporacionArt75", "fronteraArt75ConvenienciaReincorporacion"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Reincorporación presidencial de generales y superiores de Estado Mayor hasta el 50 % de vacantes.", funcionesAsociadas := ["reincorporacionGeneralOSuperiorEMAutorizadaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Requisitos de reincorporación (≤ 5 años en retiro, ≥ 4 años bajo límite de edad y examen).", funcionesAsociadas := ["cumpleRequisitosReincorporacionArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Proporción de reincorporaciones respecto a ascensos (1/5 inferiores, 1/6 superiores, 1/4 generales).", funcionesAsociadas := ["cupoReincorporacionesPorAscensosArt78"] }
  , { unidadId := "art-79", categoria := .regla_derrotable, resumen := "Imposibilidad de retorno de retirados por edad, incompetencia o mala conducta salvo movilización.", funcionesAsociadas := ["puedeVolverRetiradoPorEdadIncompetenciaOMalaConductaArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Derecho a sueldo especial en moneda extranjera durante comisión en el exterior.", funcionesAsociadas := ["sueldoMonedaExtranjeraExteriorArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Asignación del 50 % del sueldo de grado para oficiales de Reserva en instrucción, con opción a pensión.", funcionesAsociadas := ["asignacionReservaInstruccionBpsArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Equiparación al 100 % de asignaciones de profesionales para Reservas en movilización.", funcionesAsociadas := ["asignacionReservaMovilizacionBpsArt82"] }
  , { unidadId := "art-83", categoria := .regla_derrotable, resumen := "Inembargabilidad de pensión de Retiro salvo sentencia de alimentos o descuentos voluntarios autorizados.", funcionesAsociadas := ["descuentoPermitidoEnPensionRetiroArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Cargos cuyo desempeño se computa como tiempo de comando en tropas para ascensos.", funcionesAsociadas := ["computaComoComandoTropasArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Competencias del Consejo Superior de las Fuerzas Armadas.", funcionesAsociadas := ["ejerceCompetenciaConsejoSuperiorArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Integración del Consejo Superior Militar (5 miembros natos y 4 de elección).", funcionesAsociadas := ["sesionConsejoValidaArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Reglas de provisión de vacantes y proporciones antigüedad/mérito por grado.", funcionesAsociadas := ["criterioAscensoPorGradoArt87"] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Exigencia de capacidad comprobada e insuficiencia de la mera antigüedad para ascender.", funcionesAsociadas := ["habilitadoAscensoArt88"] }
  , { unidadId := "art-89", categoria := .regla_derrotable, resumen := "Guarnición territorial para Mayor y tiempos mínimos en grado (2 y 3 años; rebaja de 1 año por mérito).", funcionesAsociadas := ["cumpleTiempoEnGradoCombatienteArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "Tiempos mínimos de mando efectivo de tropas (2 años subteniente/teniente/capitán; 1 año superiores).", funcionesAsociadas := ["cumpleMandoEfectivoTropasArt90"] }
  , { unidadId := "art-91", categoria := .regla_derrotable, resumen := "Tiempos mínimos de servicio para pilotos de la Fuerza Aérea (18, 24 y 36 meses) y dispensa por mérito.", funcionesAsociadas := ["cumpleTiempoPilotoFAAArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Exención de mando de tropa y requisito de 1 año adicional en el grado para oficiales de Servicios.", funcionesAsociadas := ["cumpleTiempoOficialServiciosArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Requisitos para listas de ascenso: aprobación de exámenes y 2 años consecutivos en listas de calificación.", funcionesAsociadas := ["cumpleListasAscensoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Sustitución de exámenes para diplomados de Estado Mayor mediante tema calificado por Tribunal de 3 miembros.", funcionesAsociadas := ["sustituyeExamenesEstadoMayorArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Suspensión de tiempos y pruebas para ascenso durante movilización general internacional.", funcionesAsociadas := ["suspendeRequisitosAscensoPorMovilizacionArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Catálogo de once circunstancias constitutivas de mérito militar (literales a–k).", funcionesAsociadas := ["evaluaCircunstanciaMeritoArt96"] }
  , { unidadId := "art-97", categoria := .regla_mixta, resumen := "Exigencia de al menos 4 circunstancias de mérito (incluidas d y e) y mayoría absoluta del Consejo.", funcionesAsociadas := ["calificaSeleccionMeritoArt97", "fronteraArt97ProbidadEspirituCapacidad"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Límite anual de sobrepaso por mérito en capitanes y mayores (décima parte del total del grado).", funcionesAsociadas := ["cupoSobrepasoMeritoArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Prohibición absoluta de selección por mérito sin nota mínima de idoneidad en pruebas previas.", funcionesAsociadas := ["puedeSerSeleccionadoMeritoSinNotaMinimaArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Publicación de listas de selección A y B y plazo perentorio de 30 días para reclamos.", funcionesAsociadas := ["reclamoListaEnPlazoArt100"] }
  , { unidadId := "art-101", categoria := .regla_derrotable, resumen := "Inalterabilidad de listas definitivas durante 1 año salvo faltas graves disciplinarias comprobadas.", funcionesAsociadas := ["puedeAlterarListaDefinitivaArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Prohibición de actividades que perjudiquen las labores profesionales de oficiales permanentes.", funcionesAsociadas := ["actividadCompatibleConProfesionArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Prohibición de servir de garantes en causas políticas o servicios administrativos.", funcionesAsociadas := ["puedeSerGarantePoliticoOAdminArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Prohibición absoluta de funciones jurisdiccionales o administrativas a oficiales extranjeros.", funcionesAsociadas := ["oficialExtranjeroEjerceJurisdiccionOAdminArt104"] }
  , { unidadId := "art-105", categoria := .regla_derrotable, resumen := "Derecho a condecoraciones y autorización presidencial para usar las extranjeras o civiles.", funcionesAsociadas := ["puedeUsarCondecoracionArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Asistencia sanitaria militar para oficiales Retirados y de Reservas satisfaciendo estancias.", funcionesAsociadas := ["derechoAsistenciaSanitariaMilitarArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Abono estatal de funerales para fallecidos en Servicio Activo y oficiales generales activos o pasivos.", funcionesAsociadas := ["estadoAbonaFuneralesArt107"] }
  , { unidadId := "art-108", categoria := .regla_determinista, resumen := "Sujeción de los cadetes de Institutos Militares a la jurisdicción militar desde su nombramiento.", funcionesAsociadas := ["cadeteBajoJurisdiccionMilitarArt108"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista, resumen := "Publicación en el Registro Oficial conforme al Art. 137 de la Ley de Régimen Administrativo.", funcionesAsociadas := ["vigenciaCodificacionDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_disponibilidad_impide_ascenso_y_comision_art39 :
    puedeAscenderOComisionEnDisponibilidadArt39 true = false := by
  rfl

theorem thm_reservas_asimilados_no_canjean_por_profesional_art65 :
    ∀ (c : CategoriaOficial),
      c ≠ .profesional →
      puedeCanjearPorDespachoProfesionalArt65 c = false := by
  intro c hc
  cases c with
  | profesional => exact False.elim (hc rfl)
  | reserva => rfl
  | asimilado => rfl

theorem thm_oficial_extranjero_sin_jurisdiccion_art104 :
    ∀ (b : Bool), oficialExtranjeroEjerceJurisdiccionOAdminArt104 b = false := by
  intro b
  rfl

theorem thm_embargo_ordinario_prohibido_pension_art83 :
    descuentoPermitidoEnPensionRetiroArt83 .embargoOrdinario = false := by
  rfl

theorem thm_disponibilidad_extraordinaria_acotada_6_meses_art34 :
    ∀ (m : Meses),
      (mesesDisponibilidadFacultadesExtraordinariasArt34 m).valor ≤ 6 := by
  intro m
  unfold mesesDisponibilidadFacultadesExtraordinariasArt34 maxMesesDisponibilidadGeneral
  dsimp
  split <;> rename_i h
  · exact h
  · exact Nat.le_refl 6

theorem thm_sin_nota_minima_imposible_merito_art99 :
    puedeSerSeleccionadoMeritoSinNotaMinimaArt99 false = false := by
  rfl

theorem thm_sumario_impide_retiro_voluntario_art48 :
    ministroAceptaSolicitudRetiroArt48 true = false := by
  rfl

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1 - 27 (enfermedad 11/12/13; convalecencia 5/6/7; comision 1/2/3)
    acreditaGradoConDespachoArt1 true true = true ∧
    despachoValidoArt2 .reserva false false true true false = true ∧
    tituloAsimiladoVigenteArt3 true true = true ∧
    mantieneCaracterProfesionalArt4 true false false = true ∧
    elegibleDespachoProfesionalArt5 false false true true true = false ∧
    suboficialAcreditadoArt6 true = true ∧
    tropaVoluntariaAcreditadaArt7 true true true true false = true ∧
    empleoAsignadoLegalmenteArt8 true true = true ∧
    efectosEmpleoArt9 .interino true = true ∧
    reemplazoAccidentalAutomaticoArt10 true true true = true ∧
    gradoCompatibleConEmpleoArt11 3 4 = true ∧
    puedeComandarUnidadGuerraArt12 true = true ∧
    autoridadConfiereEmpleoArt13 true true = true ∧
    cumpleRequisitoComandoAscensoArt14 true = true ∧
    esSituacionLegalOficialArt15 .actividad = true ∧
    situacionFijadaPorDecretoArt16 true = true ∧
    enSituacionActividadArt17 true = true ∧
    iniciaActividadPorLlamamientoArt18 true = true ∧
    tieneSuperioridadEnEjercicioArt19 true = true ∧
    precedenciaDisciplinariaServiciosArt20 true true = true ∧
    protegidoEstabilidadActividadArt21 false = true ∧
    mantieneActividadPorEnfermedadActoServicioArt22 ⟨0⟩ ⟨0⟩ ⟨11⟩ true true = true ∧
    mantieneActividadPorEnfermedadActoServicioArt22 ⟨0⟩ ⟨0⟩ ⟨12⟩ true true = true ∧
    mantieneActividadPorEnfermedadActoServicioArt22 ⟨0⟩ ⟨0⟩ ⟨13⟩ true true = false ∧
    convalecenciaConSueldoValidaArt23 ⟨0⟩ ⟨5⟩ true = true ∧
    convalecenciaConSueldoValidaArt23 ⟨0⟩ ⟨6⟩ true = true ∧
    convalecenciaConSueldoValidaArt23 ⟨0⟩ ⟨7⟩ true = false ∧
    comisionExteriorEnPlazoArt24 ⟨1⟩ false = true ∧
    comisionExteriorEnPlazoArt24 ⟨2⟩ false = true ∧
    comisionExteriorEnPlazoArt24 ⟨3⟩ false = false ∧
    actividadPublicaPermitidaEnPazArt25 true true = false ∧
    esMasAntiguoArt26 5 5 2 1 9 8 false = true ∧
    mandoAsimiladoLimitadoACargoArt27 true = true := by
  decide

example :
    -- Art. 28 - 48 (disponibilidad 5/6/7 meses; mala conducta 59/60/61 días; sub judice 11/12/13; retiro 1/2/3)
    esDisponibilidadSinMandoArt28 true true = true ∧
    esCausalDisponibilidadArt29 .enfermedad = true ∧
    disponibilidadRetiroVoluntarioEnPlazoArt30 ⟨5⟩ = true ∧
    disponibilidadRetiroVoluntarioEnPlazoArt30 ⟨6⟩ = true ∧
    disponibilidadRetiroVoluntarioEnPlazoArt30 ⟨7⟩ = false ∧
    vacanteReservadaLicenciaSinSueldoArt31 ⟨5⟩ = true ∧
    vacanteReservadaLicenciaSinSueldoArt31 ⟨6⟩ = false ∧
    disponibilidadPorEnfermedadExcedidaArt32 ⟨6⟩ = true ∧
    disponibilidadPorEnfermedadExcedidaArt32 ⟨7⟩ = false ∧
    disponibilidadPorLimiteEdadEnPlazoArt33 ⟨6⟩ = true ∧
    disponibilidadPorLimiteEdadEnPlazoArt33 ⟨7⟩ = false ∧
    mesesDisponibilidadFacultadesExtraordinariasArt34 ⟨20⟩ = ⟨5⟩ ∧
    mesesDisponibilidadFacultadesExtraordinariasArt34 ⟨24⟩ = ⟨6⟩ ∧
    mesesDisponibilidadFacultadesExtraordinariasArt34 ⟨28⟩ = ⟨6⟩ ∧
    pasaARetiroPorIncompetenciaArt35 ⟨5⟩ = false ∧
    pasaARetiroPorIncompetenciaArt35 ⟨6⟩ = true ∧
    pasaARetiroPorIncompetenciaArt35 ⟨7⟩ = true ∧
    estadoDisponibilidadMalaConductaArt36 ⟨59⟩ false = true ∧
    estadoDisponibilidadMalaConductaArt36 ⟨60⟩ false = true ∧
    estadoDisponibilidadMalaConductaArt36 ⟨61⟩ false = false ∧
    debeSepararPorAutoMotivadoArt37 false ⟨11⟩ = false ∧
    debeSepararPorAutoMotivadoArt37 false ⟨12⟩ = false ∧
    debeSepararPorAutoMotivadoArt37 false ⟨13⟩ = true ∧
    empleoQuedaOcupableDefinitivamenteArt38 .faltaVacante = true ∧
    empleoQuedaOcupableDefinitivamenteArt38 .autoMotivado = false ∧
    tiempoDisponibilidadComputaAntiguedadArt40 true = true ∧
    procedimientoIncompetenciaConsejoArt41 true true = true ∧
    ordenaSumariaMalaConductaArt42 true true = true ∧
    conservaDespachoEnRetiroArt43 true = true ∧
    constaEnEscalafonRetiradosArt44 true = true ∧
    puedePasarDirectoARetiroArt45 false ⟨1⟩ = true ∧
    puedePasarDirectoARetiroArt45 false ⟨2⟩ = false ∧
    retiroDirectoSinDisponibilidadArt46 ⟨1⟩ = true ∧
    retiroDirectoSinDisponibilidadArt46 ⟨2⟩ = false ∧
    retiroDirectoSinDisponibilidadArt46 ⟨3⟩ = false ∧
    solicitudRetiroPorOrganoRegularArt47 true true = true := by
  decide

example :
    -- Art. 49 - 74 (sargento >7 y ≥2; licencia 29/30/31 y 59/60/61; permiso 2/3/4; pase 1/2/3 y 0/1/2)
    mantieneCategoriaReservaArt49 true = true ∧
    esOficialReservasArt50 true false = true ∧
    sujetoFueroYPensionReservaEnActivoArt51 true = true ∧
    puedeAscenderEnReservaArt52 true true = true ∧
    despachoValidoEnLlamamientoReservaArt53 false = .reserva ∧
    atribucionesIgualesEnMovilizacionArt54 true = true ∧
    reclutamientoProfesionalValidoArt55 true false false = true ∧
    reclutamientoInstitutoExtranjeroArt56 true true = true ∧
    integraCuerpoEstadoMayorArt57 true = true ∧
    reclutamientoReservaValidoArt58 true = true ∧
    despachoReservaGradoSuperiorEnMovilizacionArt59 true false true = true ∧
    excluidoGradoSuperiorPorConductaOIncompetenciaArt60 false = true ∧
    invalidoAbsolutoSoloEnRetiradosArt61 true = true ∧
    sargentoPrimeroDerechoSubtenienteReservaArt62 true false ⟨7⟩ ⟨2⟩ = false ∧
    sargentoPrimeroDerechoSubtenienteReservaArt62 true false ⟨8⟩ ⟨2⟩ = true ∧
    sargentoPrimeroDerechoSubtenienteReservaArt62 true false ⟨8⟩ ⟨1⟩ = false ∧
    sargentoPrimeroDerechoSubtenienteReservaArt62 true false ⟨8⟩ ⟨3⟩ = true ∧
    reclutamientoTropaConformeSMOArt63 true = true ∧
    puedeCanjearDespachoArmaCombatienteArt64 true true true = true ∧
    diasLicenciaPermitidosArt66 false ⟨29⟩ = true ∧
    diasLicenciaPermitidosArt66 false ⟨30⟩ = true ∧
    diasLicenciaPermitidosArt66 false ⟨31⟩ = false ∧
    diasLicenciaPermitidosArt66 true ⟨59⟩ = true ∧
    diasLicenciaPermitidosArt66 true ⟨60⟩ = true ∧
    diasLicenciaPermitidosArt66 true ⟨61⟩ = false ∧
    permisoUnidadLocalValidoArt67 true true ⟨2⟩ = true ∧
    permisoUnidadLocalValidoArt67 true true ⟨3⟩ = true ∧
    permisoUnidadLocalValidoArt67 true true ⟨4⟩ = false ∧
    paseDecretadoValidoArt68 true false = true ∧
    jefeReparticionSolicitaPaseArt69 true = true ∧
    puedeSolicitarPaseArt70 ⟨1⟩ false false = false ∧
    puedeSolicitarPaseArt70 ⟨2⟩ false false = true ∧
    puedeSolicitarPaseArt70 ⟨3⟩ false false = true ∧
    puedeSolicitarPaseArt70 ⟨0⟩ true false = false ∧
    puedeSolicitarPaseArt70 ⟨1⟩ true false = true ∧
    puedeSolicitarPaseArt70 ⟨2⟩ true false = true ∧
    paseComandoParaAscensoArt71 true false = true ∧
    esComisionProfesionalArt72 true true = true ∧
    ordenComisionValidaArt73 true false = true ∧
    registraComisionEnLibroVidaArt74 true = true := by
  decide

example :
    -- Art. 75 - 91 (reinc 4999/5000/5001 bps; retiro 4/5/6; edad 3/4/5; prop 5/6/4; sueldo 5000/10000; grado 2/3-1; vuelo 18/24/36)
    dictamenReincorporacionArt75 true true = true ∧
    reincorporacionGeneralOSuperiorEMAutorizadaArt76 true true 4999 10000 = true ∧
    reincorporacionGeneralOSuperiorEMAutorizadaArt76 true true 5000 10000 = true ∧
    reincorporacionGeneralOSuperiorEMAutorizadaArt76 true true 5001 10000 = false ∧
    cumpleRequisitosReincorporacionArt77 ⟨4⟩ ⟨50⟩ ⟨54⟩ true = true ∧
    cumpleRequisitosReincorporacionArt77 ⟨5⟩ ⟨50⟩ ⟨54⟩ true = true ∧
    cumpleRequisitosReincorporacionArt77 ⟨6⟩ ⟨50⟩ ⟨54⟩ true = false ∧
    cumpleRequisitosReincorporacionArt77 ⟨5⟩ ⟨51⟩ ⟨54⟩ true = false ∧
    cumpleRequisitosReincorporacionArt77 ⟨5⟩ ⟨49⟩ ⟨54⟩ true = true ∧
    cupoReincorporacionesPorAscensosArt78 .oficialInferior 10 = 2 ∧
    cupoReincorporacionesPorAscensosArt78 .oficialInferior 4 = 0 ∧
    cupoReincorporacionesPorAscensosArt78 .oficialSuperior 12 = 2 ∧
    cupoReincorporacionesPorAscensosArt78 .oficialSuperior 5 = 0 ∧
    cupoReincorporacionesPorAscensosArt78 .oficialGeneral 8 = 2 ∧
    cupoReincorporacionesPorAscensosArt78 .oficialGeneral 3 = 0 ∧
    puedeVolverRetiradoPorEdadIncompetenciaOMalaConductaArt79 true = true ∧
    sueldoMonedaExtranjeraExteriorArt80 true = true ∧
    asignacionReservaInstruccionBpsArt81 false false = ⟨5000⟩ ∧
    asignacionReservaMovilizacionBpsArt82 true = ⟨10000⟩ ∧
    descuentoPermitidoEnPensionRetiroArt83 .sentenciaAlimentos = true ∧
    computaComoComandoTropasArt84 .comandanteSuperiorFFAA = true ∧
    computaComoComandoTropasArt84 .otroCargoNoEquivalente = false ∧
    ejerceCompetenciaConsejoSuperiorArt85 true true = true ∧
    sesionConsejoValidaArt86 5 4 true true = true ∧
    sesionConsejoValidaArt86 6 4 true true = false ∧
    sesionConsejoValidaArt86 5 5 true true = false ∧
    criterioAscensoPorGradoArt87 .capitan = .proporcionAntiguedadOMerito 4 1 ∧
    criterioAscensoPorGradoArt87 .tenienteCoronel = .proporcionAntiguedadOMerito 1 2 ∧
    habilitadoAscensoArt88 true = true ∧
    cumpleTiempoEnGradoCombatienteArt89 .subteniente ⟨0⟩ true true = false ∧
    cumpleTiempoEnGradoCombatienteArt89 .subteniente ⟨1⟩ true false = false ∧
    cumpleTiempoEnGradoCombatienteArt89 .subteniente ⟨2⟩ true false = true ∧
    cumpleTiempoEnGradoCombatienteArt89 .subteniente ⟨1⟩ true true = true ∧
    cumpleTiempoEnGradoCombatienteArt89 .mayor ⟨1⟩ true true = false ∧
    cumpleTiempoEnGradoCombatienteArt89 .mayor ⟨2⟩ true true = true ∧
    cumpleTiempoEnGradoCombatienteArt89 .mayor ⟨2⟩ true false = false ∧
    cumpleTiempoEnGradoCombatienteArt89 .mayor ⟨3⟩ true false = true ∧
    cumpleMandoEfectivoTropasArt90 .subteniente ⟨1⟩ = false ∧
    cumpleMandoEfectivoTropasArt90 .subteniente ⟨2⟩ = true ∧
    cumpleMandoEfectivoTropasArt90 .teniente ⟨1⟩ = false ∧
    cumpleMandoEfectivoTropasArt90 .teniente ⟨2⟩ = true ∧
    cumpleMandoEfectivoTropasArt90 .mayor ⟨0⟩ = false ∧
    cumpleMandoEfectivoTropasArt90 .mayor ⟨1⟩ = true ∧
    cumpleTiempoPilotoFAAArt91 .subteniente ⟨17⟩ true false = false ∧
    cumpleTiempoPilotoFAAArt91 .subteniente ⟨18⟩ true false = true ∧
    cumpleTiempoPilotoFAAArt91 .capitan ⟨23⟩ true false = false ∧
    cumpleTiempoPilotoFAAArt91 .capitan ⟨24⟩ true false = true ∧
    cumpleTiempoPilotoFAAArt91 .coronel ⟨35⟩ true false = false ∧
    cumpleTiempoPilotoFAAArt91 .coronel ⟨36⟩ true false = true ∧
    cumpleTiempoPilotoFAAArt91 .subteniente ⟨23⟩ false false = false ∧
    cumpleTiempoPilotoFAAArt91 .subteniente ⟨24⟩ false false = true ∧
    cumpleTiempoPilotoFAAArt91 .capitan ⟨35⟩ false false = false ∧
    cumpleTiempoPilotoFAAArt91 .capitan ⟨36⟩ false false = true := by
  decide

example :
    -- Art. 92 - 108 y DFU (servicios +1; calif 1/2/3; tribunal 3; merito 3/4/5; decima 10; reclamo 29/30/31; lista 0/1/2)
    cumpleTiempoOficialServiciosArt92 .subteniente ⟨2⟩ true = false ∧
    cumpleTiempoOficialServiciosArt92 .subteniente ⟨3⟩ true = true ∧
    cumpleTiempoOficialServiciosArt92 .capitan ⟨3⟩ true = false ∧
    cumpleTiempoOficialServiciosArt92 .capitan ⟨4⟩ true = true ∧
    cumpleListasAscensoArt93 true ⟨1⟩ = false ∧
    cumpleListasAscensoArt93 true ⟨2⟩ = true ∧
    cumpleListasAscensoArt93 true ⟨3⟩ = true ∧
    sustituyeExamenesEstadoMayorArt94 true true 2 = false ∧
    sustituyeExamenesEstadoMayorArt94 true true 3 = true ∧
    sustituyeExamenesEstadoMayorArt94 true true 4 = false ∧
    suspendeRequisitosAscensoPorMovilizacionArt95 true = true ∧
    evaluaCircunstanciaMeritoArt96 .actuacionCampania = true ∧
    calificaSeleccionMeritoArt97
      [.actuacionCampania, .citadoOrdenGeneral, .resultadoSobresalienteInstruccion, .conductaEspirituMilitarAnual] true = true ∧
    calificaSeleccionMeritoArt97
      [.actuacionCampania, .resultadoSobresalienteInstruccion, .conductaEspirituMilitarAnual] true = false ∧
    cupoSobrepasoMeritoArt98 .capitan 100 = 10 ∧
    cupoSobrepasoMeritoArt98 .capitan 9 = 0 ∧
    reclamoListaEnPlazoArt100 ⟨29⟩ = true ∧
    reclamoListaEnPlazoArt100 ⟨30⟩ = true ∧
    reclamoListaEnPlazoArt100 ⟨31⟩ = false ∧
    puedeAlterarListaDefinitivaArt101 false ⟨0⟩ = false ∧
    puedeAlterarListaDefinitivaArt101 false ⟨1⟩ = true ∧
    puedeAlterarListaDefinitivaArt101 false ⟨2⟩ = true ∧
    actividadCompatibleConProfesionArt102 false = true ∧
    puedeSerGarantePoliticoOAdminArt103 false = true ∧
    puedeUsarCondecoracionArt105 true true = true ∧
    derechoAsistenciaSanitariaMilitarArt106 true true = true ∧
    estadoAbonaFuneralesArt107 true false = true ∧
    cadeteBajoJurisdiccionMilitarArt108 true = true ∧
    vigenciaCodificacionDFU true ⟨100⟩ ⟨100⟩ = true ∧
    vigenciaCodificacionDFU true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SituacionMilitarYAscenso
