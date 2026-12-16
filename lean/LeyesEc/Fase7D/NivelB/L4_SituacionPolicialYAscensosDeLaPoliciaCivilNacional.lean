import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelB.L4_SituacionPolicialYAscensosDeLaPoliciaCivilNacional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley de Situación Policial y Ascensos de la Policía Civil Nacional**
(R.O. S. 1202, 20 de agosto de 1960; codificación de 07-01-1959; 77/77 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- `jerarquia`: Peldaño 4 (`leyOrdinaria`)
- Cobertura 100 % artículo por artículo (`art-1` a `art-76` y `disposicion-final-unica`).
-/

namespace LeyesEc.Fase7D.NivelB.L4_SituacionPolicialYAscensosDeLaPoliciaCivilNacional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (77/77 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 77
  , fechaVigenciaDesde := 19600820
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
  , "art-71", "art-72", "art-73", "art-74", "art-75", "art-76"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive NacionalidadArt5 where
  | ecuatorianoNacimiento
  | ecuatorianoNaturalizado
  | extranjero
  deriving DecidableEq, Repr, BEq

inductive GradoOficialArt58 where
  | subinspectorSegundo
  | subinspectorPrimero
  | inspector
  | subprefecto
  | prefecto
  deriving DecidableEq, Repr, BEq, Ord

def rangoGradoOficial : GradoOficialArt58 → Nat
  | .subinspectorSegundo => 1
  | .subinspectorPrimero => 2
  | .inspector => 3
  | .subprefecto => 4
  | .prefecto => 5

def esOficialSuperiorGrado (g : GradoOficialArt58) : Bool :=
  match g with
  | .subprefecto => true
  | .prefecto => true
  | _ => false

inductive GradoTropaArt70 where
  | policiaCivil
  | cabo
  | sargento
  | sargentoPrimero
  deriving DecidableEq, Repr, BEq

inductive ClaseEmpleoArt8 where
  | titular
  | accidental
  deriving DecidableEq, Repr, BEq

inductive SituacionPolicialArt13 where
  | actividad
  | transitoria
  | retiro
  deriving DecidableEq, Repr, BEq

inductive CausalTransitoriaArt25 where
  | retiroVoluntario
  | licenciaSinSueldo
  | enfermedad
  | limiteEdad
  | incompetenciaProfesional
  | malaConducta
  | juicioPlenario
  deriving DecidableEq, Repr, BEq

inductive ResultadoTransitoriaArt30_32 where
  | permaneceTransitoria (porcentajeSueldoBps : PuntosBase) (conservaVacante : Bool)
  | insubsistenteRetornaActivo
  | vuelveActivoConAntiguedad
  | pasaARetiro
  | separadoInstitucion
  deriving DecidableEq, Repr, BEq

inductive CargoComandoArt57 where
  | comandanteGeneral
  | jefeDepartamentoComandancia
  | ayudanteUOficialComandancia
  | oficialBecadoExterior
  | mandoUnidadTropa
  | otroCargoAdministrativo
  deriving DecidableEq, Repr, BEq

inductive CriterioAscensoArt58 where
  | egresadosEscuelaYSargentosPrimeros
  | antiguedad
  | mitadMeritoMitadAntiguedad
  | dosMeritoUnoAntiguedad
  | meritoYUnoAntiguedad
  deriving DecidableEq, Repr, BEq

inductive ModoAscensoArt66 where
  | merito
  | antiguedad
  deriving DecidableEq, Repr, BEq

inductive CausalRetiroArt56 where
  | voluntarioOSolicitado
  | limiteEdad
  | incompetenciaProfesional
  | malaConducta
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención
-- ============================================================================

def fronteraArt11CapacidadNecesidades : FormalisationBoundary :=
  { unidadId := "art-11"
  , conceptoIndeterminado :=
      "Capacidad profesional del oficial elegido y necesidades del servicio para proveer empleos"
  , motivoAbstencion :=
      "La evaluación discrecional de las necesidades del servicio y la idoneidad técnica para cada destino corresponde a la Comandancia General."
  , autoridadInterprete :=
      "Comandancia General de la Policía Civil Nacional"
  }

def fronteraArt22Incompatibilidad : FormalisationBoundary :=
  { unidadId := "art-22"
  , conceptoIndeterminado :=
      "Funciones o actividades que obsten al buen desempeño de la profesión policial"
  , motivoAbstencion :=
      "Determinar si una actividad extrainstitucional obstaculiza el buen desempeño policial exige apreciación casuística."
  , autoridadInterprete :=
      "Superioridad policial y Ministerio de Gobierno"
  }

-- ============================================================================
-- 4. Funciones ejecutables por unidad normativa (0 constantes muertas)
-- ============================================================================

-- Art. 1 - Art. 6 (Del Grado)
def gradoAcreditadoPorTituloArt1 (tieneTitulo : Bool) : Bool :=
  tieneTitulo

def tituloOficialProfesionalValidoArt2
    (decretoEjecutivo firmaPresidente firmaMinistroGobierno : Bool)
    (certSubsecretario anotadoContraloria registradoSeccionPolicia : Bool) : Bool :=
  decretoEjecutivo && firmaPresidente && firmaMinistroGobierno &&
  certSubsecretario && anotadoContraloria && registradoSeccionPolicia

def tituloOficialAdministracionValidoArt3
    (decretoEjecutivo firmaPresidente firmaMinistroGobierno : Bool)
    (certSubsecretario anotadoContraloria registradoSeccionPolicia : Bool) : Bool :=
  tituloOficialProfesionalValidoArt2
    decretoEjecutivo firmaPresidente firmaMinistroGobierno
    certSubsecretario anotadoContraloria registradoSeccionPolicia

def conservaCaracterProfesionalArt4
    (tieneTitulo causalLegalPerdida naturalizadoOtroEstado : Bool) : Bool :=
  tieneTitulo && !causalLegalPerdida && !naturalizadoOtroEstado

def puedeRecibirTituloGradoArt5
    (nac : NacionalidadArt5) (perteneceOEstudioAutorizado : Bool)
    (inicioInstruccionEscuelaNacional : Bool) (gradoObjetivo : GradoOficialArt58) : Bool :=
  match nac with
  | .ecuatorianoNacimiento => perteneceOEstudioAutorizado
  | .ecuatorianoNaturalizado =>
      perteneceOEstudioAutorizado && inicioInstruccionEscuelaNacional &&
      !(esOficialSuperiorGrado gradoObjetivo)
  | .extranjero => false

def tituloTropaValidoArt6
    (concedidoComandancia firmaComandanteGral firmaJefePersonal : Bool) : Bool :=
  concedidoComandancia && firmaComandanteGral && firmaJefePersonal

-- Art. 7 - Art. 12 (Del Empleo)
def empleoAsignadoPorOrdenComandanciaArt7 (ordenComandanciaGeneral : Bool) : Bool :=
  ordenComandanciaGeneral

def empleoIncluyeDerechosPropiosCargoArt8 (clase : ClaseEmpleoArt8) : Bool :=
  match clase with
  | .titular => true
  | .accidental => false

def asumeVacanteAccidentalArt9
    (titularProveido esOficialComando esMasAntiguoReparticion : Bool) : Bool :=
  !titularProveido && esOficialComando && esMasAntiguoReparticion

def puedeOcuparEmpleoSegunGradoArt10
    (gradoOficial gradoEmpleo : GradoOficialArt58) : Bool :=
  decide (rangoGradoOficial gradoEmpleo ≥ rangoGradoOficial gradoOficial)

def puedeSerComandanteUnidadArt11 (esOficialProfesional : Bool) : Bool :=
  esOficialProfesional

def cumpleRequisitoComandoParaAscensoArt12 (pasoPorEmpleosComando : Bool) : Bool :=
  pasoPorEmpleosComando

-- Art. 13 - Art. 23 (Situación y Actividad)
def esSituacionLegalArt13 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => true
  | .transitoria => true
  | .retiro => true

def desempenaMandoYFuncionesArt14 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => true
  | .transitoria => false
  | .retiro => false

def entraEnActividadArt15 (llamadoAlServicio decretoCorrespondiente : Bool) : Bool :=
  llamadoAlServicio && decretoCorrespondiente

def tienePrecedenciaMandoArt16
    (mismoGrado tieneSuperioridadEmpleo mayorAntiguedad : Bool) : Bool :=
  tieneSuperioridadEmpleo || (mismoGrado && mayorAntiguedad)

def conservaDerechoActividadArt17 (puestoEnOtraSituacionPorLey : Bool) : Bool :=
  !puestoEnOtraSituacionPorLey

def estaSubordinadoAComandanteUnidadArt18
    (perteneceAUnidad comandanteEsOficialProfesional : Bool) : Bool :=
  perteneceAUnidad && comandanteEsOficialProfesional

def mesesMaxExencionEnfermedadServicioArt19 : Meses := ⟨6⟩

def evaluarExencionEnfermedadServicioArt19
    (enActosServicio imposibilitaServicio : Bool) (mesesExencion : Meses) : Bool :=
  enActosServicio && imposibilitaServicio &&
  decide (mesesExencion.valor ≤ mesesMaxExencionEnfermedadServicioArt19.valor)

def mesesMaxLicenciaConvalecenciaArt20 : Meses := ⟨6⟩

def procedeLicenciaRestablecimientoArt20
    (enfermedadGraveEnServicio curado : Bool) (mesesSolicitados : Meses) : Bool :=
  enfermedadGraveEnServicio && curado &&
  decide (mesesSolicitados.valor ≤ mesesMaxLicenciaConvalecenciaArt20.valor)

def anioMaxComisionExteriorArt21 : Anios := ⟨1⟩

def comisionExteriorDentroLimiteArt21
    (aniosComision : Anios) (institutoPorOrdenGobiernoRequiereMas : Bool) : Bool :=
  institutoPorOrdenGobiernoRequiereMas ||
  decide (aniosComision.valor ≤ anioMaxComisionExteriorArt21.valor)

def actividadCompatibleProfesionArt22 (obstaBuenDesempeno : Bool) : Bool :=
  !obstaBuenDesempeno

def esMasAntiguoArt23
    (mesesGradoA mesesGradoB mesesGradoInferiorA mesesGradoInferiorB : Nat)
    (esSubinspectorSegundoPromocionMisma : Bool) (notaEscuelaA notaEscuelaB : Nat) : Bool :=
  if mesesGradoA != mesesGradoB then
    decide (mesesGradoA > mesesGradoB)
  else if mesesGradoInferiorA != mesesGradoInferiorB then
    decide (mesesGradoInferiorA > mesesGradoInferiorB)
  else if esSubinspectorSegundoPromocionMisma then
    decide (notaEscuelaA > notaEscuelaB)
  else
    false

-- Art. 24 - Art. 37 (Situación Transitoria)
def tieneMandoOColocacionEfectivaArt24 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => true
  | .transitoria => false
  | .retiro => false

def causalTransitoriaValidaArt25 (_c : CausalTransitoriaArt25) : Bool :=
  true

def mesesTransitoriaRetiroArt26 : Meses := ⟨3⟩

def evaluarTransitoriaRetiroVoluntarioArt26
    (mesesEnTransitoria : Meses) (conRancho : Bool) : Bool :=
  !conRancho && decide (mesesEnTransitoria.valor ≤ mesesTransitoriaRetiroArt26.valor)

def mesesReservaVacanteLicenciaArt27 : Meses := ⟨3⟩

def puedeLlenarVacanteLicenciaSinSueldoArt27 (mesesTranscurridos : Meses) : Bool :=
  decide (mesesTranscurridos.valor ≥ mesesReservaVacanteLicenciaArt27.valor)

def mesesReservaVacanteEnfermedadArt28 : Meses := ⟨3⟩

def pasaATransitoriaPorEnfermedadArt28
    (mesesEnfermedadLicencia mesesEnTransitoria : Meses) : Bool :=
  decide (mesesEnfermedadLicencia.valor > mesesMaxExencionEnfermedadServicioArt19.valor) &&
  decide (mesesEnTransitoria.valor ≤ mesesReservaVacanteEnfermedadArt28.valor)

def pasaTransitoriaPorLimiteEdadArt29 (alcanzoLimiteEdadLeyPensionesFFAA : Bool) : Bool :=
  alcanzoLimiteEdadLeyPensionesFFAA

def mesesTransitoriaIncompetenciaArt30 : Meses := ⟨3⟩
def porcentajeSueldoIncompetenciaArt30 : PuntosBase := ⟨7500⟩

def evaluarTransitoriaIncompetenciaArt30
    (peticionComandanteGral : Bool) (mesesTranscurridos : Meses) : ResultadoTransitoriaArt30_32 :=
  if peticionComandanteGral && mesesTranscurridos.valor ≤ mesesTransitoriaIncompetenciaArt30.valor then
    .permaneceTransitoria porcentajeSueldoIncompetenciaArt30 false
  else
    .pasaARetiro

def diasMaxTransitoriaMalaConductaArt31 : Dias := ⟨60⟩
def porcentajeSueldoMalaConductaArt31 : PuntosBase := ⟨5000⟩

def evaluarTransitoriaMalaConductaArt31
    (diasTranscurridos : Dias) (comprobadaPorSumaria : Bool) : ResultadoTransitoriaArt30_32 :=
  if comprobadaPorSumaria then
    .pasaARetiro
  else if diasTranscurridos.valor ≤ diasMaxTransitoriaMalaConductaArt31.valor then
    .permaneceTransitoria porcentajeSueldoMalaConductaArt31 true
  else
    .insubsistenteRetornaActivo

def mesesMaxSubJudiceArt32 : Meses := ⟨6⟩
def porcentajeSueldoCompletoArt32 : PuntosBase := ⟨10000⟩

def evaluarTransitoriaJuicioPlenarioArt32
    (sentenciaCondenatoria absuelto : Bool) (mesesProceso : Meses) : ResultadoTransitoriaArt30_32 :=
  if sentenciaCondenatoria then
    .separadoInstitucion
  else if absuelto then
    .vuelveActivoConAntiguedad
  else if mesesProceso.valor > mesesMaxSubJudiceArt32.valor then
    .separadoInstitucion
  else
    .permaneceTransitoria porcentajeSueldoCompletoArt32 true

def vacanteOcupableDefinitivamenteArt33 (c : CausalTransitoriaArt25) : Bool :=
  match c with
  | .retiroVoluntario => true
  | .licenciaSinSueldo => false
  | .enfermedad => false
  | .limiteEdad => true
  | .incompetenciaProfesional => true
  | .malaConducta => false
  | .juicioPlenario => false

def habilitadoPrivilegiosActivoArt34 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => true
  | .transitoria => false
  | .retiro => false

def computaTiempoTransitoriaArt35
    (paraRetiroOMontepio : Bool) (c : CausalTransitoriaArt25) (falloAbsolutorio : Bool) : Bool :=
  if paraRetiroOMontepio then true
  else
    match c with
    | .malaConducta => falloAbsolutorio
    | .juicioPlenario => falloAbsolutorio
    | _ => false

def determinaIncompetenciaArt36
    (aproboExamenAscenso dudaComandanteGral aproboPruebaExtra : Bool) : Bool :=
  if !aproboExamenAscenso then true
  else if dudaComandanteGral then !aproboPruebaExtra
  else false

def informeMalaConductaValidoArt37
    (acompanaInformacionSumaria tramitePorComandanteGral : Bool) : Bool :=
  acompanaInformacionSumaria && tramitePorComandanteGral

-- Art. 38 - Art. 41 (Del Retiro)
def situacionRetiroConservaTituloArt38 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .retiro => true
  | _ => false

def cumplePasoPrevioTransitoriaRetiroArt39 (pasoPorTransitoria : Bool) : Bool :=
  pasoPorTransitoria

def solicitudRetiroFormalmenteValidaArt40
    (dirigidaMinistroGobierno porOrganoRegular : Bool) : Bool :=
  dirigidaMinistroGobierno && porOrganoRegular

def puedeAceptarseSolicitudRetiroArt41
    (peticionValida sometidoOEnViaSumario : Bool) : Bool :=
  peticionValida && !sometidoOEnViaSumario

-- Art. 42 - Art. 43 (Reclutamiento)
def origenReclutamientoOficialValidoArt42
    (deEscuelaPolicia estudioExtranjeroAutorizado tropaCursoOCumpleArt64 : Bool) : Bool :=
  deEscuelaPolicia || estudioExtranjeroAutorizado || tropaCursoOCumpleArt64

def reclutamientoTropaConformeLeyOrganicaArt43 (cumpleLeyOrganica : Bool) : Bool :=
  cumpleLeyOrganica

-- Art. 44 - Art. 45 (Licencias)
def diasLicenciaOrdinariaMaxArt44 : Dias := ⟨15⟩
def diasLicenciaUrgenteMaxArt44 : Dias := ⟨30⟩

def evaluarLicenciaAnualArt44 (diasSolicitados : Dias) (urgenteNecesidadComprobada : Bool) : Bool :=
  if urgenteNecesidadComprobada then
    decide (diasSolicitados.valor ≤ diasLicenciaUrgenteMaxArt44.valor)
  else
    decide (diasSolicitados.valor ≤ diasLicenciaOrdinariaMaxArt44.valor)

def diasMaxPermisoDistritoArt45 : Dias := ⟨3⟩

def procedePermisoDistritoArt45
    (diasSolicitados : Dias) (saleDelDistrito afectaServicio : Bool) : Bool :=
  decide (diasSolicitados.valor ≤ diasMaxPermisoDistritoArt45.valor) &&
  !saleDelDistrito && !afectaServicio

-- Art. 46 - Art. 49 (Pases)
def paseValidoPorAutoridadArt46
    (esOficial : Bool) (porAcuerdoMinisterial porComandanteGral : Bool)
    (necesidadServicioORazonSalud : Bool) : Bool :=
  necesidadServicioORazonSalud &&
  (if esOficial then porAcuerdoMinisterial else porComandanteGral)

def solicitudPasePorJefeUnidadArt47
    (razonesMejorServicio comunicoCausasAComandancia : Bool) : Bool :=
  razonesMejorServicio && comunicoCausasAComandancia

def aniosMinPaseNormalArt48 : Anios := ⟨2⟩
def aniosMinPaseMalsanaArt48 : Anios := ⟨1⟩

def tieneDerechoSolicitarPaseArt48
    (aniosEnMismaUnidad : Anios) (localidadMalsana prescripcionMedica : Bool) : Bool :=
  if prescripcionMedica then true
  else if localidadMalsana then decide (aniosEnMismaUnidad.valor ≥ aniosMinPaseMalsanaArt48.valor)
  else decide (aniosEnMismaUnidad.valor ≥ aniosMinPaseNormalArt48.valor)

def procedePaseComandoOSuplenciaArt49
    (necesitaComandoParaAscenso esNecesarioPorTecnicaOCapacidad informeRazonadoDeptoTecnico : Bool) : Bool :=
  necesitaComandoParaAscenso && (!esNecesarioPorTecnicaOCapacidad || informeRazonadoDeptoTecnico)

-- Art. 50 - Art. 52 (Comisiones)
def esComisionValidaArt50 (oficialEnActivo tareaEspecialProfesional : Bool) : Bool :=
  oficialEnActivo && tareaEspecialProfesional

def autoridadOrdenaComisionValidaArt51
    (porMinistroGobierno porComandanteGral porSuperiorDirecto : Bool) : Bool :=
  porMinistroGobierno || porComandanteGral || porSuperiorDirecto

def registroComisionLibroVidaArt52 (comisionDesempenada constanciaLibroVida : Bool) : Bool :=
  !comisionDesempenada || constanciaLibroVida

-- Art. 53 - Art. 56 (Reincorporaciones)
def tramiteReincorporacionValidoArt53
    (solicitudComandante informePersonal informeJuridico pasoMinistroGobierno : Bool) : Bool :=
  solicitudComandante && informePersonal && informeJuridico && pasoMinistroGobierno

def aniosMaxRetiroReincorpArt54 : Anios := ⟨5⟩
def margenEdadMinReincorpArt54 : Anios := ⟨4⟩

def cumpleRequisitosReincorporacionArt54
    (aniosRetirado : Anios) (edadActual edadLimiteRetiroGrado : Anios)
    (aproboExamenPromocionSuperior : Bool) : Bool :=
  decide (aniosRetirado.valor ≤ aniosMaxRetiroReincorpArt54.valor) &&
  decide (edadActual.valor + margenEdadMinReincorpArt54.valor ≤ edadLimiteRetiroGrado.valor) &&
  aproboExamenPromocionSuperior

def ascensosBloqueInferiorArt55 : Nat := 6
def cupoBloqueInferiorArt55 : Nat := 2
def ascensosBloqueSuperiorArt55 : Nat := 4

def cupoReincorporacionesPermitidoArt55 (esGradoSuperior : Bool) (ascensosEfectuados : Nat) : Nat :=
  if esGradoSuperior then
    ascensosEfectuados / ascensosBloqueSuperiorArt55
  else
    (ascensosEfectuados / ascensosBloqueInferiorArt55) * cupoBloqueInferiorArt55

def habilitadoVolverActivoPorCausalRetiroArt56 (causal : CausalRetiroArt56) : Bool :=
  match causal with
  | .voluntarioOSolicitado => true
  | .limiteEdad => false
  | .incompetenciaProfesional => false
  | .malaConducta => false

-- Art. 57 (Cómputo del tiempo de comando)
def computaComoComandoTropaArt57 (cargo : CargoComandoArt57) : Bool :=
  match cargo with
  | .comandanteGeneral => true
  | .jefeDepartamentoComandancia => true
  | .ayudanteUOficialComandancia => true
  | .oficialBecadoExterior => true
  | .mandoUnidadTropa => true
  | .otroCargoAdministrativo => false

-- Art. 58 - Art. 60 (Ascensos: Normas Generales)
def criterioAscensoPorGradoArt58 (g : GradoOficialArt58) : CriterioAscensoArt58 :=
  match g with
  | .subinspectorSegundo => .egresadosEscuelaYSargentosPrimeros
  | .subinspectorPrimero => .antiguedad
  | .inspector => .mitadMeritoMitadAntiguedad
  | .subprefecto => .dosMeritoUnoAntiguedad
  | .prefecto => .meritoYUnoAntiguedad

def notaMinimaAscensoArt59 : Nat := 12
def notaMaximaEscalaArt59 : Nat := 20

def apruebaExamenAscensoArt59 (gradoObjetivo : GradoOficialArt58) (notaObtenida : Nat) : Bool :=
  match gradoObjetivo with
  | .subinspectorSegundo => true
  | .subinspectorPrimero => true
  | _ => decide (notaObtenida ≥ notaMinimaAscensoArt59 && notaObtenida ≤ notaMaximaEscalaArt59)

def anioEsperaNuevoExamenArt60 : Anios := ⟨1⟩

def tiempoEsperaTrasReprobarArt60 (reproboExamen : Bool) : Anios :=
  if reproboExamen then anioEsperaNuevoExamenArt60 else ⟨0⟩

-- Art. 61 - Art. 62 (Tiempo necesario para el ascenso)
def aniosSubinspectorSegundoAPrimeroArt61 : Anios := ⟨3⟩
def aniosSubinspectorPrimeroAInspectorArt61 : Anios := ⟨4⟩
def aniosInspectorASubprefectoArt61 : Anios := ⟨4⟩
def aniosSubprefectoAPrefectoArt61 : Anios := ⟨4⟩

def tiempoMinimoGradoOficialArt61 (gradoActual : GradoOficialArt58) : Anios :=
  match gradoActual with
  | .subinspectorSegundo => aniosSubinspectorSegundoAPrimeroArt61
  | .subinspectorPrimero => aniosSubinspectorPrimeroAInspectorArt61
  | .inspector => aniosInspectorASubprefectoArt61
  | .subprefecto => aniosSubprefectoAPrefectoArt61
  | .prefecto => ⟨0⟩

def cumpleTiempoAscensoOficialArt61 (gradoActual : GradoOficialArt58) (aniosEnGrado : Anios) : Bool :=
  match gradoActual with
  | .prefecto => false
  | _ => decide (aniosEnGrado.valor ≥ (tiempoMinimoGradoOficialArt61 gradoActual).valor)

def aniosMinActivoComandanteGralArt62 : Anios := ⟨3⟩

def elegibleComandanteGeneralArt62
    (grado : GradoOficialArt58) (activoIninterrumpidoAnios : Anios) : Bool :=
  esOficialSuperiorGrado grado &&
  decide (activoIninterrumpidoAnios.valor ≥ aniosMinActivoComandanteGralArt62.valor)

-- Art. 63 - Art. 69 (Selección por mérito y antigüedad)
def notaMeritoPruebaArt63 : Nat := 18
def aniosMinProfesoradoMeritoArt63 : Anios := ⟨1⟩

def cumpleCircunstanciaMeritoNotaOProfesoradoArt63
    (notaPrueba : Nat) (aniosProfesorado : Anios) (buenExitoCalificado : Bool) : Bool :=
  decide (notaPrueba ≥ notaMeritoPruebaArt63 && notaPrueba ≤ notaMaximaEscalaArt59) ||
  (buenExitoCalificado && decide (aniosProfesorado.valor > aniosMinProfesoradoMeritoArt63.valor))

def minCircunstanciasMeritoArt64 : Nat := 4

def calificaListaMeritoArt64
    (numCircunstanciasReunidas : Nat) (cumpleCuartaEstudios cumpleQuintaConducta : Bool) : Bool :=
  cumpleCuartaEstudios && cumpleQuintaConducta &&
  decide (numCircunstanciasReunidas ≥ minCircunstanciasMeritoArt64)

def calificaAscensoAntiguedadArt65 (notaExamen : Nat) (buenaConducta : Bool) : Bool :=
  buenaConducta && decide (notaExamen ≥ notaMinimaAscensoArt59 && notaExamen ≤ notaMaximaEscalaArt59)

def precedenciaAscensoMismaFechaArt66 (modoA modoB : ModoAscensoArt66) : Bool :=
  match modoA, modoB with
  | .merito, .antiguedad => true
  | _, _ => false

def maxReprobacionesAscensoArt67 : Nat := 2

def debeSerSeparadoPorReprobacionesArt67 (ocasionesReprobado : Nat) : Bool :=
  decide (ocasionesReprobado ≥ maxReprobacionesAscensoArt67)

def diasPlazoReclamoListasArt68 : Dias := ⟨30⟩

def reclamoListaEnTerminoArt68 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ diasPlazoReclamoListasArt68.valor)

def puedeAlterarListaDefinitivaArt69 (faltaGraveDisciplinariaComprobada : Bool) : Bool :=
  faltaGraveDisciplinariaComprobada

-- Art. 70 - Art. 72 (Ascensos del Personal de Tropa)
def aniosTropaPoliciaACaboArt70 : Anios := ⟨2⟩
def aniosTropaCaboASargentoArt70 : Anios := ⟨2⟩
def aniosTropaSargentoASargentoPrimeroArt70 : Anios := ⟨2⟩

def tiempoMinimoGradoTropaArt70 (g : GradoTropaArt70) : Anios :=
  match g with
  | .policiaCivil => aniosTropaPoliciaACaboArt70
  | .cabo => aniosTropaCaboASargentoArt70
  | .sargento => aniosTropaSargentoASargentoPrimeroArt70
  | .sargentoPrimero => ⟨3⟩

def cumpleAscensoTropaArt70
    (g : GradoTropaArt70) (buenaConductaEspiritu : Bool) (aniosEnGrado : Anios) : Bool :=
  buenaConductaEspiritu && decide (aniosEnGrado.valor ≥ (tiempoMinimoGradoTropaArt70 g).valor)

def aniosMinSargentoPrimeroArt71 : Anios := ⟨3⟩

def calificaAscensoSargentoASubinspectorArt71
    (participoCursoEscuelaOficiales : Bool) (aniosEnGrado : Anios) : Bool :=
  participoCursoEscuelaOficiales &&
  decide (aniosEnGrado.valor ≥ aniosMinSargentoPrimeroArt71.valor)

def meritoEspecialTropaValidoArt72
    (aprobadoReunionOficialesUnidad envioActaYMotivosComandancia : Bool) : Bool :=
  aprobadoReunionOficialesUnidad && envioActaYMotivosComandancia

-- Art. 73 - Art. 76 y Disposición Final Única
def habilitadoSerGarantePoliticoOAdminArt73 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => false
  | .transitoria => false
  | .retiro => true

def puedeUsarCondecoracionArt74
    (esCondecoracionExtranjera autorizacionComandanteGral : Bool) : Bool :=
  !esCondecoracionExtranjera || autorizacionComandanteGral

def estadoAbonaFuneralesArt75 (s : SituacionPolicialArt13) : Bool :=
  match s with
  | .actividad => true
  | _ => false

def cadeteSujetoALeyPolicialArt76 (haSidoNombrado : Bool) : Bool :=
  haSidoNombrado

def fechaPublicacionCodificacionDFU : FechaCalendario := ⟨1960, 8, 20⟩

def codificacionVigenteDFU (publicadaEnRO : Bool) (fechaConsulta : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacionCodificacionDFU fechaConsulta

-- ============================================================================
-- 5. Clasificación exhaustiva 77/77
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .regla_determinista
    , resumen := "El grado caracteriza a los oficiales y se acredita con el título correspondiente."
    , funcionesAsociadas := ["gradoAcreditadoPorTituloArt1"] }
  , { unidadId := "art-2", categoria := .regla_determinista
    , resumen := "Requisitos formales del título de oficiales profesionales: Decreto Ejecutivo, firmas, certificación, Contraloría y registro."
    , funcionesAsociadas := ["tituloOficialProfesionalValidoArt2"] }
  , { unidadId := "art-3", categoria := .regla_determinista
    , resumen := "Los títulos de oficiales de administración deben cumplir los mismos requisitos del Art. 2."
    , funcionesAsociadas := ["tituloOficialAdministracionValidoArt3"] }
  , { unidadId := "art-4", categoria := .regla_derrotable
    , resumen := "Carácter profesional permanente del título y escalafón, perdido solo por causales legales o naturalización extranjera."
    , funcionesAsociadas := ["conservaCaracterProfesionalArt4"] }
  , { unidadId := "art-5", categoria := .regla_derrotable
    , resumen := "Título reservado a ecuatorianos de nacimiento; naturalizados pueden obtenerlo bajo condición pero sin llegar a oficial superior."
    , funcionesAsociadas := ["puedeRecibirTituloGradoArt5"] }
  , { unidadId := "art-6", categoria := .regla_determinista
    , resumen := "Título profesional de tropa concedido por la Comandancia General y suscrito por Comandante General y Jefe de Personal."
    , funcionesAsociadas := ["tituloTropaValidoArt6"] }
  , { unidadId := "art-7", categoria := .definicion
    , resumen := "Definición de empleo como función especial asignada a oficiales por orden de la Comandancia General."
    , funcionesAsociadas := ["empleoAsignadoPorOrdenComandanciaArt7"] }
  , { unidadId := "art-8", categoria := .definicion
    , resumen := "Clasificación del empleo en titular y accidental y alcance de sus atribuciones."
    , funcionesAsociadas := ["empleoIncluyeDerechosPropiosCargoArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista
    , resumen := "Ocupación accidental automática de vacante por el oficial de comando más antiguo de la repartición."
    , funcionesAsociadas := ["asumeVacanteAccidentalArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista
    , resumen := "Posibilidad de ocupar empleo de grado superior y prohibición absoluta de ocupar funciones de grado inferior."
    , funcionesAsociadas := ["puedeOcuparEmpleoSegunGradoArt10"] }
  , { unidadId := "art-11", categoria := .regla_mixta
    , resumen := "Provisión de empleos según capacidad y antigüedad; reserva exclusiva de comando de unidad a oficiales profesionales."
    , funcionesAsociadas := ["puedeSerComandanteUnidadArt11", "fronteraArt11CapacidadNecesidades"] }
  , { unidadId := "art-12", categoria := .regla_determinista
    , resumen := "Obligación de haber pasado por empleos de comando como requisito indispensable de ascenso."
    , funcionesAsociadas := ["cumpleRequisitoComandoParaAscensoArt12"] }
  , { unidadId := "art-13", categoria := .definicion
    , resumen := "Enumeración taxativa de las tres situaciones del oficial: actividad, transitoria y retiro."
    , funcionesAsociadas := ["esSituacionLegalArt13"] }
  , { unidadId := "art-14", categoria := .definicion
    , resumen := "Definición de situación de actividad como desempeño de mando y funciones en la Policía Civil Nacional."
    , funcionesAsociadas := ["desempenaMandoYFuncionesArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista
    , resumen := "Inicio de la situación de actividad desde el llamamiento al servicio mediante decreto."
    , funcionesAsociadas := ["entraEnActividadArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista
    , resumen := "Prevalencia del empleo en ejercicio de funciones sobre la antigüedad dentro del mismo grado."
    , funcionesAsociadas := ["tienePrecedenciaMandoArt16"] }
  , { unidadId := "art-17", categoria := .regla_derrotable
    , resumen := "Derecho a permanecer en actividad mientras la ley no coloque al oficial en otra situación."
    , funcionesAsociadas := ["conservaDerechoActividadArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista
    , resumen := "Subordinación jerárquica de todo oficial al oficial profesional que ejerza el mando de su unidad."
    , funcionesAsociadas := ["estaSubordinadoAComandanteUnidadArt18"] }
  , { unidadId := "art-19", categoria := .regla_determinista
    , resumen := "Exención de funciones hasta por 6 meses en actividad por enfermedad en actos de servicio."
    , funcionesAsociadas := ["mesesMaxExencionEnfermedadServicioArt19", "evaluarExencionEnfermedadServicioArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista
    , resumen := "Derecho a licencia con sueldo hasta por 6 meses tras curación de enfermedad grave en servicio."
    , funcionesAsociadas := ["mesesMaxLicenciaConvalecenciaArt20", "procedeLicenciaRestablecimientoArt20"] }
  , { unidadId := "art-21", categoria := .regla_derrotable
    , resumen := "Duración máxima de 1 año para comisiones en el exterior, salvo estudios autorizados por orden del Gobierno."
    , funcionesAsociadas := ["anioMaxComisionExteriorArt21", "comisionExteriorDentroLimiteArt21"] }
  , { unidadId := "art-22", categoria := .regla_mixta
    , resumen := "Incompatibilidad de funciones o actividades que obsten al buen desempeño profesional."
    , funcionesAsociadas := ["actividadCompatibleProfesionArt22", "fronteraArt22Incompatibilidad"] }
  , { unidadId := "art-23", categoria := .regla_determinista
    , resumen := "Reglas de cómputo de antigüedad por tiempo en el grado, grado inferior inmediato y nota de Escuela."
    , funcionesAsociadas := ["esMasAntiguoArt23"] }
  , { unidadId := "art-24", categoria := .definicion
    , resumen := "Efecto de la situación transitoria: pérdida de mando directo y de colocación efectiva en cuadros."
    , funcionesAsociadas := ["tieneMandoOColocacionEfectivaArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista
    , resumen := "Catálogo de siete causales de pase a situación transitoria."
    , funcionesAsociadas := ["causalTransitoriaValidaArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista
    , resumen := "Permanencia de 3 meses en transitoria por retiro voluntario con sueldo del grado y sin rancho."
    , funcionesAsociadas := ["mesesTransitoriaRetiroArt26", "evaluarTransitoriaRetiroVoluntarioArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista
    , resumen := "Reserva de vacante durante 3 meses en situación transitoria por licencia sin sueldo."
    , funcionesAsociadas := ["mesesReservaVacanteLicenciaArt27", "puedeLlenarVacanteLicenciaSinSueldoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista
    , resumen := "Pase a transitoria por enfermedad que exceda Arts. 19 y 20 con sueldo y reserva de vacante hasta 3 meses."
    , funcionesAsociadas := ["mesesReservaVacanteEnfermedadArt28", "pasaATransitoriaPorEnfermedadArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista
    , resumen := "Pase a situación transitoria por límite de edad conforme a la Ley de Pensiones de las FFAA."
    , funcionesAsociadas := ["pasaTransitoriaPorLimiteEdadArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista
    , resumen := "Transitoria por incompetencia profesional: 3 meses con 75 % del sueldo y posterior paso a retiro."
    , funcionesAsociadas := ["mesesTransitoriaIncompetenciaArt30", "porcentajeSueldoIncompetenciaArt30", "evaluarTransitoriaIncompetenciaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista
    , resumen := "Transitoria por presunta mala conducta hasta 60 días con 50 % del sueldo y reserva de vacante."
    , funcionesAsociadas := ["diasMaxTransitoriaMalaConductaArt31", "porcentajeSueldoMalaConductaArt31", "evaluarTransitoriaMalaConductaArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista
    , resumen := "Transitoria por juicio plenario con sueldo y vacante; separación por condena o > 6 meses y reintegro por absolución."
    , funcionesAsociadas := ["mesesMaxSubJudiceArt32", "porcentajeSueldoCompletoArt32", "evaluarTransitoriaJuicioPlenarioArt32"] }
  , { unidadId := "art-33", categoria := .regla_derrotable
    , resumen := "Ocupación definitiva de vacantes de transitoria, salvo causales b), c), f) y g) del Art. 25."
    , funcionesAsociadas := ["vacanteOcupableDefinitivamenteArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista
    , resumen := "Prohibición de ascenso, uso de uniforme, comisiones y privilegios de activo en situación transitoria."
    , funcionesAsociadas := ["habilitadoPrivilegiosActivoArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable
    , resumen := "Cómputo de transitoria para retiro/montepío y exclusión de antigüedad/ascenso salvo fallo absolutorio Arts. 31-32."
    , funcionesAsociadas := ["computaTiempoTransitoriaArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista
    , resumen := "Determinación de incompetencia profesional mediante exámenes de ascenso o pruebas ordenadas por Comandancia General."
    , funcionesAsociadas := ["determinaIncompetenciaArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista
    , resumen := "Exigencia de información sumaria adjunta al parte de mala conducta."
    , funcionesAsociadas := ["informeMalaConductaValidoArt37"] }
  , { unidadId := "art-38", categoria := .definicion
    , resumen := "Definición de retiro: separación de cuadros permanentes conservando título y carácter profesional."
    , funcionesAsociadas := ["situacionRetiroConservaTituloArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista
    , resumen := "Obligación previa de pasar por situación transitoria para acogerse al retiro."
    , funcionesAsociadas := ["cumplePasoPrevioTransitoriaRetiroArt39"] }
  , { unidadId := "art-40", categoria := .regla_determinista
    , resumen := "Presentación de solicitud de retiro ante el Ministro de Gobierno por órgano regular."
    , funcionesAsociadas := ["solicitudRetiroFormalmenteValidaArt40"] }
  , { unidadId := "art-41", categoria := .regla_derrotable
    , resumen := "Negativa obligatoria de solicitud de retiro si el peticionario está o va a ser sometido a sumario."
    , funcionesAsociadas := ["puedeAceptarseSolicitudRetiroArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista
    , resumen := "Tres vías de reclutamiento de oficiales profesionales."
    , funcionesAsociadas := ["origenReclutamientoOficialValidoArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista
    , resumen := "Remisión del reclutamiento de tropa a la Ley Orgánica de la Institución."
    , funcionesAsociadas := ["reclutamientoTropaConformeLeyOrganicaArt43"] }
  , { unidadId := "art-44", categoria := .regla_derrotable
    , resumen := "Licencia anual ordinaria hasta 15 días, prorrogable hasta 30 días por urgente necesidad comprobada."
    , funcionesAsociadas := ["diasLicenciaOrdinariaMaxArt44", "diasLicenciaUrgenteMaxArt44", "evaluarLicenciaAnualArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable
    , resumen := "Permiso del Comandante de Distrito hasta por 3 días dentro del distrito y sin afectar el servicio."
    , funcionesAsociadas := ["diasMaxPermisoDistritoArt45", "procedePermisoDistritoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista
    , resumen := "Competencia para pases de oficiales por acuerdo ministerial y de tropa por Comandancia General."
    , funcionesAsociadas := ["paseValidoPorAutoridadArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista
    , resumen := "Solicitud motivada de pase de subordinados por razones de mejor servicio."
    , funcionesAsociadas := ["solicitudPasePorJefeUnidadArt47"] }
  , { unidadId := "art-48", categoria := .regla_derrotable
    , resumen := "Derecho a solicitar pase tras 2 años en unidad (1 año en zona malsana) o en cualquier tiempo por prescripción médica."
    , funcionesAsociadas := ["aniosMinPaseNormalArt48", "aniosMinPaseMalsanaArt48", "tieneDerechoSolicitarPaseArt48"] }
  , { unidadId := "art-49", categoria := .regla_derrotable
    , resumen := "Derecho al pase para cumplir comando de tropa, salvo suplencia mediante informe razonado del Departamento Técnico."
    , funcionesAsociadas := ["procedePaseComandoOSuplenciaArt49"] }
  , { unidadId := "art-50", categoria := .definicion
    , resumen := "Definición de comisiones como tareas especiales profesionales confiadas a oficiales en activo."
    , funcionesAsociadas := ["esComisionValidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_determinista
    , resumen := "Autoridades competentes para ordenar comisiones: Ministro de Gobierno, Comandante General y superiores directos."
    , funcionesAsociadas := ["autoridadOrdenaComisionValidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista
    , resumen := "Obligación de registrar el desempeño de comisiones en el Libro de Vida Policial."
    , funcionesAsociadas := ["registroComisionLibroVidaArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista
    , resumen := "Procedimiento administrativo e informes previos para la reincorporación de oficiales."
    , funcionesAsociadas := ["tramiteReincorporacionValidoArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista
    , resumen := "Requisitos de reincorporación: ≤ 5 años de retiro, al menos 4 años menor al límite de edad y examen de promoción."
    , funcionesAsociadas := ["aniosMaxRetiroReincorpArt54", "margenEdadMinReincorpArt54", "cumpleRequisitosReincorporacionArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista
    , resumen := "Cupos proporcionales de reincorporación: 2 por cada 6 ascensos en grados inferiores y 1 por cada 4 en superiores."
    , funcionesAsociadas := ["ascensosBloqueInferiorArt55", "cupoBloqueInferiorArt55", "ascensosBloqueSuperiorArt55", "cupoReincorporacionesPermitidoArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista
    , resumen := "Prohibición absoluta de retorno al activo para retirados por límite de edad, incompetencia o mala conducta."
    , funcionesAsociadas := ["habilitadoVolverActivoPorCausalRetiroArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista
    , resumen := "Cargos de alta dirección y beca exterior computables como tiempo de comando de tropa para ascenso."
    , funcionesAsociadas := ["computaComoComandoTropaArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista
    , resumen := "Reglas y proporciones mérito/antigüedad para llenar vacantes por ascenso en cada grado."
    , funcionesAsociadas := ["criterioAscensoPorGradoArt58"] }
  , { unidadId := "art-59", categoria := .regla_derrotable
    , resumen := "Exigencia de nota mínima 12/20 en exámenes de ascenso, exceptuando Subinspector Segundo y Primero."
    , funcionesAsociadas := ["notaMinimaAscensoArt59", "notaMaximaEscalaArt59", "apruebaExamenAscensoArt59"] }
  , { unidadId := "art-60", categoria := .regla_determinista
    , resumen := "Permanencia de 1 año adicional en el grado para repetir examen tras no alcanzar la nota mínima."
    , funcionesAsociadas := ["anioEsperaNuevoExamenArt60", "tiempoEsperaTrasReprobarArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista
    , resumen := "Tiempos mínimos de servicio en cada grado de oficiales para ascender (3, 4, 4 y 4 años)."
    , funcionesAsociadas := ["aniosSubinspectorSegundoAPrimeroArt61", "aniosSubinspectorPrimeroAInspectorArt61", "aniosInspectorASubprefectoArt61", "aniosSubprefectoAPrefectoArt61", "tiempoMinimoGradoOficialArt61", "cumpleTiempoAscensoOficialArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista
    , resumen := "Designación del Comandante General entre oficiales superiores profesionales con ≥ 3 años continuos en activo."
    , funcionesAsociadas := ["aniosMinActivoComandanteGralArt62", "elegibleComandanteGeneralArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista
    , resumen := "Catálogo de nueve circunstancias de mérito, incluyendo nota ≥ 18 y profesorado > 1 año."
    , funcionesAsociadas := ["notaMeritoPruebaArt63", "aniosMinProfesoradoMeritoArt63", "cumpleCircunstanciaMeritoNotaOProfesoradoArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista
    , resumen := "Requisito mínimo de 4 circunstancias de mérito (indispensables 4a y 5a) para listas de selección."
    , funcionesAsociadas := ["minCircunstanciasMeritoArt64", "calificaListaMeritoArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista
    , resumen := "Requisitos de ascenso por antigüedad: nota mínima 12 en exámenes de promoción y buena conducta."
    , funcionesAsociadas := ["calificaAscensoAntiguedadArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista
    , resumen := "Precedencia de antigüedad a favor de quienes ascendieron por mérito en la misma fecha."
    , funcionesAsociadas := ["precedenciaAscensoMismaFechaArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista
    , resumen := "Separación de filas por no alcanzar nota mínima de idoneidad en 2 ocasiones diferentes."
    , funcionesAsociadas := ["maxReprobacionesAscensoArt67", "debeSerSeparadoPorReprobacionesArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista
    , resumen := "Publicación de listas de selección y plazo perentorio de 30 días para presentar reclamos."
    , funcionesAsociadas := ["diasPlazoReclamoListasArt68", "reclamoListaEnTerminoArt68"] }
  , { unidadId := "art-69", categoria := .regla_derrotable
    , resumen := "Inalterabilidad de listas definitivas de selección, salvo falta disciplinaria grave comprobada."
    , funcionesAsociadas := ["puedeAlterarListaDefinitivaArt69"] }
  , { unidadId := "art-70", categoria := .regla_determinista
    , resumen := "Requisitos de ascenso de tropa: buena conducta y 2 años en cada grado hasta sargento primero."
    , funcionesAsociadas := ["aniosTropaPoliciaACaboArt70", "aniosTropaCaboASargentoArt70", "aniosTropaSargentoASargentoPrimeroArt70", "tiempoMinimoGradoTropaArt70", "cumpleAscensoTropaArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista
    , resumen := "Ascenso de sargento primero a subinspector segundo: cursos en Escuela para Oficiales y 3 años en grado."
    , funcionesAsociadas := ["aniosMinSargentoPrimeroArt71", "calificaAscensoSargentoASubinspectorArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista
    , resumen := "Aprobación de mérito especial de tropa en reunión de oficiales de unidad y remisión de acta a Comandancia General."
    , funcionesAsociadas := ["meritoEspecialTropaValidoArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista
    , resumen := "Prohibición a oficiales y tropa en activo o transitoria de servir de garantes en causas políticas o servicios administrativos."
    , funcionesAsociadas := ["habilitadoSerGarantePoliticoOAdminArt73"] }
  , { unidadId := "art-74", categoria := .regla_derrotable
    , resumen := "Derecho a condecoraciones reglamentarias y autorización del Comandante General para usar las extranjeras."
    , funcionesAsociadas := ["puedeUsarCondecoracionArt74"] }
  , { unidadId := "art-75", categoria := .regla_determinista
    , resumen := "Obligación estatal de abonar los funerales de oficiales y tropa en servicio activo."
    , funcionesAsociadas := ["estadoAbonaFuneralesArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista
    , resumen := "Sujeción disciplinaria de cadetes y alumnos de la Escuela de Policía desde su nombramiento."
    , funcionesAsociadas := ["cadeteSujetoALeyPolicialArt76"] }
  , { unidadId := "disposicion-final-unica", categoria := .regla_determinista
    , resumen := "Publicación de la codificación en el Registro Oficial (20-08-1960) y cita obligatoria de la nueva numeración."
    , funcionesAsociadas := ["fechaPublicacionCodificacionDFU", "codificacionVigenteDFU"] }
  ]

-- ============================================================================
-- 6. Teoremas universales no tautológicos y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_naturalizado_nunca_oficial_superior_art5 :
    ∀ (g : GradoOficialArt58) (p e : Bool),
      esOficialSuperiorGrado g = true →
      puedeRecibirTituloGradoArt5 .ecuatorianoNaturalizado p e g = false := by
  intro g p e hg
  unfold puedeRecibirTituloGradoArt5
  simp [hg]

theorem thm_vacante_licencia_sin_sueldo_protegida_art33 :
    vacanteOcupableDefinitivamenteArt33 .licenciaSinSueldo = false ∧
    vacanteOcupableDefinitivamenteArt33 .enfermedad = false ∧
    vacanteOcupableDefinitivamenteArt33 .malaConducta = false ∧
    vacanteOcupableDefinitivamenteArt33 .juicioPlenario = false := by
  decide

theorem thm_transitoria_impide_privilegios_activo_art34 :
    habilitadoPrivilegiosActivoArt34 .transitoria = false ∧
    tieneMandoOColocacionEfectivaArt24 .transitoria = false := by
  decide

theorem thm_mala_conducta_o_edad_impiden_reincorporacion_art56 :
    ∀ (c : CausalRetiroArt56),
      c ≠ .voluntarioOSolicitado →
      habilitadoVolverActivoPorCausalRetiroArt56 c = false := by
  intro c hc
  cases c with
  | voluntarioOSolicitado => exact False.elim (hc rfl)
  | limiteEdad => rfl
  | incompetenciaProfesional => rfl
  | malaConducta => rfl

theorem thm_subinspector_exento_examen_art59 :
    ∀ (nota : Nat),
      apruebaExamenAscensoArt59 .subinspectorSegundo nota = true ∧
      apruebaExamenAscensoArt59 .subinspectorPrimero nota = true := by
  intro nota
  exact ⟨rfl, rfl⟩

theorem thm_dos_reprobaciones_causan_separacion_art67 :
    ∀ (n : Nat),
      n ≥ 2 → debeSerSeparadoPorReprobacionesArt67 n = true := by
  intro n hn
  unfold debeSerSeparadoPorReprobacionesArt67 maxReprobacionesAscensoArt67
  simp [hn]

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) y cobertura ejecutable
-- ============================================================================

example :
    -- Art. 1 - 23 (Grado, Empleo, Situación de Actividad)
    gradoAcreditadoPorTituloArt1 true = true ∧
    tituloOficialProfesionalValidoArt2 true true true true true true = true ∧
    tituloOficialAdministracionValidoArt3 true true true true true true = true ∧
    conservaCaracterProfesionalArt4 true false false = true ∧
    puedeRecibirTituloGradoArt5 .ecuatorianoNacimiento true false .prefecto = true ∧
    puedeRecibirTituloGradoArt5 .ecuatorianoNaturalizado true true .inspector = true ∧
    puedeRecibirTituloGradoArt5 .ecuatorianoNaturalizado true true .subprefecto = false ∧
    puedeRecibirTituloGradoArt5 .extranjero true true .subinspectorSegundo = false ∧
    tituloTropaValidoArt6 true true true = true ∧
    empleoAsignadoPorOrdenComandanciaArt7 true = true ∧
    empleoIncluyeDerechosPropiosCargoArt8 .titular = true ∧
    empleoIncluyeDerechosPropiosCargoArt8 .accidental = false ∧
    asumeVacanteAccidentalArt9 false true true = true ∧
    rangoGradoOficial .subinspectorSegundo = 1 ∧
    rangoGradoOficial .subinspectorPrimero = 2 ∧
    rangoGradoOficial .inspector = 3 ∧
    rangoGradoOficial .subprefecto = 4 ∧
    rangoGradoOficial .prefecto = 5 ∧
    puedeOcuparEmpleoSegunGradoArt10 .inspector .subprefecto = true ∧
    puedeOcuparEmpleoSegunGradoArt10 .inspector .inspector = true ∧
    puedeOcuparEmpleoSegunGradoArt10 .inspector .subinspectorPrimero = false ∧
    puedeSerComandanteUnidadArt11 true = true ∧
    cumpleRequisitoComandoParaAscensoArt12 true = true ∧
    esSituacionLegalArt13 .transitoria = true ∧
    desempenaMandoYFuncionesArt14 .actividad = true ∧
    desempenaMandoYFuncionesArt14 .transitoria = false ∧
    entraEnActividadArt15 true true = true ∧
    tienePrecedenciaMandoArt16 true true false = true ∧
    conservaDerechoActividadArt17 false = true ∧
    estaSubordinadoAComandanteUnidadArt18 true true = true ∧
    evaluarExencionEnfermedadServicioArt19 true true ⟨5⟩ = true ∧
    evaluarExencionEnfermedadServicioArt19 true true ⟨6⟩ = true ∧
    evaluarExencionEnfermedadServicioArt19 true true ⟨7⟩ = false ∧
    procedeLicenciaRestablecimientoArt20 true true ⟨5⟩ = true ∧
    procedeLicenciaRestablecimientoArt20 true true ⟨6⟩ = true ∧
    procedeLicenciaRestablecimientoArt20 true true ⟨7⟩ = false ∧
    comisionExteriorDentroLimiteArt21 ⟨0⟩ false = true ∧
    comisionExteriorDentroLimiteArt21 ⟨1⟩ false = true ∧
    comisionExteriorDentroLimiteArt21 ⟨2⟩ false = false ∧
    comisionExteriorDentroLimiteArt21 ⟨3⟩ true = true ∧
    actividadCompatibleProfesionArt22 false = true ∧
    esMasAntiguoArt23 24 24 12 12 true 19 18 = true := by
  decide

example :
    -- Art. 24 - 43 (Situación Transitoria, Retiro, Reclutamiento)
    causalTransitoriaValidaArt25 .enfermedad = true ∧
    evaluarTransitoriaRetiroVoluntarioArt26 ⟨2⟩ false = true ∧
    evaluarTransitoriaRetiroVoluntarioArt26 ⟨3⟩ false = true ∧
    evaluarTransitoriaRetiroVoluntarioArt26 ⟨4⟩ false = false ∧
    puedeLlenarVacanteLicenciaSinSueldoArt27 ⟨2⟩ = false ∧
    puedeLlenarVacanteLicenciaSinSueldoArt27 ⟨3⟩ = true ∧
    puedeLlenarVacanteLicenciaSinSueldoArt27 ⟨4⟩ = true ∧
    pasaATransitoriaPorEnfermedadArt28 ⟨7⟩ ⟨2⟩ = true ∧
    pasaATransitoriaPorEnfermedadArt28 ⟨7⟩ ⟨3⟩ = true ∧
    pasaATransitoriaPorEnfermedadArt28 ⟨7⟩ ⟨4⟩ = false ∧
    pasaTransitoriaPorLimiteEdadArt29 true = true ∧
    evaluarTransitoriaIncompetenciaArt30 true ⟨2⟩ = .permaneceTransitoria ⟨7500⟩ false ∧
    evaluarTransitoriaIncompetenciaArt30 true ⟨3⟩ = .permaneceTransitoria ⟨7500⟩ false ∧
    evaluarTransitoriaIncompetenciaArt30 true ⟨4⟩ = .pasaARetiro ∧
    evaluarTransitoriaMalaConductaArt31 ⟨59⟩ false = .permaneceTransitoria ⟨5000⟩ true ∧
    evaluarTransitoriaMalaConductaArt31 ⟨60⟩ false = .permaneceTransitoria ⟨5000⟩ true ∧
    evaluarTransitoriaMalaConductaArt31 ⟨61⟩ false = .insubsistenteRetornaActivo ∧
    evaluarTransitoriaJuicioPlenarioArt32 false false ⟨5⟩ = .permaneceTransitoria ⟨10000⟩ true ∧
    evaluarTransitoriaJuicioPlenarioArt32 false false ⟨6⟩ = .permaneceTransitoria ⟨10000⟩ true ∧
    evaluarTransitoriaJuicioPlenarioArt32 false false ⟨7⟩ = .separadoInstitucion ∧
    computaTiempoTransitoriaArt35 false .juicioPlenario true = true ∧
    computaTiempoTransitoriaArt35 false .retiroVoluntario true = false ∧
    determinaIncompetenciaArt36 false false true = true ∧
    informeMalaConductaValidoArt37 true true = true ∧
    situacionRetiroConservaTituloArt38 .retiro = true ∧
    cumplePasoPrevioTransitoriaRetiroArt39 true = true ∧
    solicitudRetiroFormalmenteValidaArt40 true true = true ∧
    puedeAceptarseSolicitudRetiroArt41 true false = true ∧
    origenReclutamientoOficialValidoArt42 true false false = true ∧
    reclutamientoTropaConformeLeyOrganicaArt43 true = true := by
  decide

example :
    -- Art. 44 - 57 (Licencias, Pases, Comisiones, Reincorporaciones, Comando)
    evaluarLicenciaAnualArt44 ⟨14⟩ false = true ∧
    evaluarLicenciaAnualArt44 ⟨15⟩ false = true ∧
    evaluarLicenciaAnualArt44 ⟨16⟩ false = false ∧
    evaluarLicenciaAnualArt44 ⟨29⟩ true = true ∧
    evaluarLicenciaAnualArt44 ⟨30⟩ true = true ∧
    evaluarLicenciaAnualArt44 ⟨31⟩ true = false ∧
    procedePermisoDistritoArt45 ⟨2⟩ false false = true ∧
    procedePermisoDistritoArt45 ⟨3⟩ false false = true ∧
    procedePermisoDistritoArt45 ⟨4⟩ false false = false ∧
    paseValidoPorAutoridadArt46 true true false true = true ∧
    solicitudPasePorJefeUnidadArt47 true true = true ∧
    tieneDerechoSolicitarPaseArt48 ⟨1⟩ false false = false ∧
    tieneDerechoSolicitarPaseArt48 ⟨2⟩ false false = true ∧
    tieneDerechoSolicitarPaseArt48 ⟨3⟩ false false = true ∧
    tieneDerechoSolicitarPaseArt48 ⟨0⟩ true false = false ∧
    tieneDerechoSolicitarPaseArt48 ⟨1⟩ true false = true ∧
    tieneDerechoSolicitarPaseArt48 ⟨2⟩ true false = true ∧
    procedePaseComandoOSuplenciaArt49 true true true = true ∧
    esComisionValidaArt50 true true = true ∧
    autoridadOrdenaComisionValidaArt51 false true false = true ∧
    registroComisionLibroVidaArt52 true true = true ∧
    tramiteReincorporacionValidoArt53 true true true true = true ∧
    cumpleRequisitosReincorporacionArt54 ⟨4⟩ ⟨40⟩ ⟨45⟩ true = true ∧
    cumpleRequisitosReincorporacionArt54 ⟨5⟩ ⟨40⟩ ⟨45⟩ true = true ∧
    cumpleRequisitosReincorporacionArt54 ⟨6⟩ ⟨40⟩ ⟨45⟩ true = false ∧
    cumpleRequisitosReincorporacionArt54 ⟨5⟩ ⟨41⟩ ⟨45⟩ true = true ∧
    cumpleRequisitosReincorporacionArt54 ⟨5⟩ ⟨42⟩ ⟨45⟩ true = false ∧
    cupoReincorporacionesPermitidoArt55 false 5 = 0 ∧
    cupoReincorporacionesPermitidoArt55 false 6 = 2 ∧
    cupoReincorporacionesPermitidoArt55 false 12 = 4 ∧
    cupoReincorporacionesPermitidoArt55 true 3 = 0 ∧
    cupoReincorporacionesPermitidoArt55 true 4 = 1 ∧
    cupoReincorporacionesPermitidoArt55 true 8 = 2 ∧
    computaComoComandoTropaArt57 .oficialBecadoExterior = true ∧
    computaComoComandoTropaArt57 .otroCargoAdministrativo = false := by
  decide

example :
    -- Art. 58 - 76 y DFU (Ascensos oficiales y tropa, Disposiciones Generales)
    criterioAscensoPorGradoArt58 .subprefecto = .dosMeritoUnoAntiguedad ∧
    apruebaExamenAscensoArt59 .inspector 11 = false ∧
    apruebaExamenAscensoArt59 .inspector 12 = true ∧
    apruebaExamenAscensoArt59 .inspector 20 = true ∧
    apruebaExamenAscensoArt59 .inspector 21 = false ∧
    tiempoEsperaTrasReprobarArt60 true = ⟨1⟩ ∧
    tiempoEsperaTrasReprobarArt60 false = ⟨0⟩ ∧
    cumpleTiempoAscensoOficialArt61 .subinspectorSegundo ⟨2⟩ = false ∧
    cumpleTiempoAscensoOficialArt61 .subinspectorSegundo ⟨3⟩ = true ∧
    cumpleTiempoAscensoOficialArt61 .subinspectorPrimero ⟨3⟩ = false ∧
    cumpleTiempoAscensoOficialArt61 .subinspectorPrimero ⟨4⟩ = true ∧
    cumpleTiempoAscensoOficialArt61 .inspector ⟨3⟩ = false ∧
    cumpleTiempoAscensoOficialArt61 .inspector ⟨4⟩ = true ∧
    cumpleTiempoAscensoOficialArt61 .subprefecto ⟨3⟩ = false ∧
    cumpleTiempoAscensoOficialArt61 .subprefecto ⟨4⟩ = true ∧
    elegibleComandanteGeneralArt62 .prefecto ⟨2⟩ = false ∧
    elegibleComandanteGeneralArt62 .prefecto ⟨3⟩ = true ∧
    elegibleComandanteGeneralArt62 .prefecto ⟨4⟩ = true ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 17 ⟨0⟩ false = false ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 18 ⟨0⟩ false = true ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 19 ⟨0⟩ false = true ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 20 ⟨0⟩ false = true ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 21 ⟨0⟩ false = false ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 10 ⟨1⟩ true = false ∧
    cumpleCircunstanciaMeritoNotaOProfesoradoArt63 10 ⟨2⟩ true = true ∧
    calificaListaMeritoArt64 3 true true = false ∧
    calificaListaMeritoArt64 4 true true = true ∧
    calificaListaMeritoArt64 5 true true = true ∧
    calificaAscensoAntiguedadArt65 11 true = false ∧
    calificaAscensoAntiguedadArt65 12 true = true ∧
    calificaAscensoAntiguedadArt65 20 true = true ∧
    calificaAscensoAntiguedadArt65 21 true = false ∧
    precedenciaAscensoMismaFechaArt66 .merito .antiguedad = true ∧
    debeSerSeparadoPorReprobacionesArt67 1 = false ∧
    debeSerSeparadoPorReprobacionesArt67 2 = true ∧
    debeSerSeparadoPorReprobacionesArt67 3 = true ∧
    reclamoListaEnTerminoArt68 ⟨29⟩ = true ∧
    reclamoListaEnTerminoArt68 ⟨30⟩ = true ∧
    reclamoListaEnTerminoArt68 ⟨31⟩ = false ∧
    puedeAlterarListaDefinitivaArt69 true = true ∧
    cumpleAscensoTropaArt70 .policiaCivil true ⟨1⟩ = false ∧
    cumpleAscensoTropaArt70 .policiaCivil true ⟨2⟩ = true ∧
    cumpleAscensoTropaArt70 .cabo true ⟨1⟩ = false ∧
    cumpleAscensoTropaArt70 .cabo true ⟨2⟩ = true ∧
    cumpleAscensoTropaArt70 .sargento true ⟨1⟩ = false ∧
    cumpleAscensoTropaArt70 .sargento true ⟨2⟩ = true ∧
    cumpleAscensoTropaArt70 .sargentoPrimero true ⟨2⟩ = false ∧
    cumpleAscensoTropaArt70 .sargentoPrimero true ⟨3⟩ = true ∧
    calificaAscensoSargentoASubinspectorArt71 true ⟨2⟩ = false ∧
    calificaAscensoSargentoASubinspectorArt71 true ⟨3⟩ = true ∧
    calificaAscensoSargentoASubinspectorArt71 true ⟨4⟩ = true ∧
    meritoEspecialTropaValidoArt72 true true = true ∧
    habilitadoSerGarantePoliticoOAdminArt73 .actividad = false ∧
    habilitadoSerGarantePoliticoOAdminArt73 .transitoria = false ∧
    puedeUsarCondecoracionArt74 true false = false ∧
    puedeUsarCondecoracionArt74 true true = true ∧
    estadoAbonaFuneralesArt75 .actividad = true ∧
    cadeteSujetoALeyPolicialArt76 true = true ∧
    codificacionVigenteDFU true ⟨1960, 8, 19⟩ = false ∧
    codificacionVigenteDFU true ⟨1960, 8, 20⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_SituacionPolicialYAscensosDeLaPoliciaCivilNacional
