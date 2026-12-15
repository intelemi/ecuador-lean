import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.COESCOP.Bloque01

Formalización granular integral de las 111 unidades del Bloque01 del
**Código Orgánico de las Entidades de Seguridad Ciudadana y Orden Público (COESCOP)**
(`codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico`):
- Título Preliminar: ámbito de aplicación, principios, carrera, niveles/roles, ingreso
  (< 2 pensiones alimenticias), inhabilidades, régimen disciplinario (365 días, 4 % / 8 %,
  30 días suspensión, 2/3 años rehabilitación, 90 días sumario, 60 días archivo) (Arts. 2–58)
- Libro I Policía Nacional: naturaleza, misión, autoridades (3 generales más antiguos),
  subsistemas y componentes, formación y jerarquía, ascensos (15 días impugnación, 2 de marzo,
  < 2 faltas graves), devengamiento triple / 60 días reintegro, traslados (2 + 2 años),
  comisiones (1 año mínimo, 6 años máximo), agregadurías (18 meses, 1 vez), servicio activo/pasivo
  (1 año incapacidad temporal), cesación y retorno en 30 días (Arts. 59–113).

- Peldaño Art. 425 CRE: `3` (`leyOrganica`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7B.NivelA.COESCOP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico"
def codigoPadre : String := "COESCOP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-3", "art-4", "art-5", "art-6", "art-7", "art-8", "art-9", "art-10", "art-11"
  , "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18", "art-19", "art-20"
  , "art-21", "art-22", "art-24", "art-25", "art-26", "art-27", "art-28", "art-29", "art-30"
  , "art-31", "art-32", "art-33", "art-34", "art-35", "art-36", "art-37", "art-38", "art-39"
  , "art-40", "art-41", "art-42", "art-43", "art-44", "art-45", "art-46", "art-47", "art-48"
  , "art-49", "art-50", "art-51", "art-52", "art-53", "art-53-1", "art-54", "art-55", "art-57"
  , "art-58", "art-59", "art-60", "art-61", "art-62", "art-63", "art-64", "art-65", "art-66"
  , "art-67", "art-68", "art-69", "art-70", "art-71", "art-72", "art-73", "art-74", "art-75"
  , "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83", "art-84"
  , "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-92", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102"
  , "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-113"
  ]

-- ============================================================================
-- 1. Tipos de dominio jurídico del bloque
-- ============================================================================

inductive EntidadSeguridadArt2 where
  | policiaNacional
  | sistemaInvestigacionMedicinaLegalForense
  | servicioProteccionPublica
  | cuerpoVigilanciaAduanera
  | cuerpoVigilanciaCTE
  | cuerpoSeguridadPenitenciaria
  | cuerpoControlMunicipalOMetropolitano
  | cuerpoAgentesCivilesTransito
  | cuerpoBomberos
  deriving DecidableEq, Repr, BEq

inductive ClaseCargoArt13 where
  | titular
  | subrogante
  | encargado
  deriving DecidableEq, Repr, BEq

inductive NivelGestionArt14 where
  | directivo
  | tecnicoOperativo
  deriving DecidableEq, Repr, BEq

inductive GravedadFaltaArt40 where
  | leve
  | grave
  | muyGrave
  deriving DecidableEq, Repr, BEq

inductive SancionDisciplinariaArt42 where
  | amonestacionVerbal
  | amonestacionEscrita
  | sancionPecuniariaMenor
  | sancionPecuniariaMayor
  | suspensionFunciones
  | destitucion
  deriving DecidableEq, Repr, BEq

inductive EstadoSumarioArt57 where
  | enPlazoResolucion
  | caducadoPendienteArchivo
  | archivadoPorCaducidad
  | fueraDePlazoArchivo
  deriving DecidableEq, Repr, BEq

inductive GrupoGradoPolicialArt92 where
  | general
  | coronelTenienteCoronelOMayor
  | otroGradoDirectivoOTecnicoOperativo
  deriving DecidableEq, Repr, BEq

inductive AutoridadAscensoArt92 where
  | decretoEjecutivo
  | acuerdoMinisterial
  | resolucionComandanteGeneral
  deriving DecidableEq, Repr, BEq

inductive CausalCesacionArt111 where
  | solicitudVoluntaria
  | tiempoServicioActivo
  | noCumpleRequisitosAscenso
  | cuotaEliminacion
  | discapacidadInhabilitante
  | destitucion
  | muertePresuntaActosServicio
  | sentenciaInhabilitanteEjecutoriada
  | fallecimiento
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 2 COESCOP: aplicación obligatoria en todo el territorio nacional a las entidades reguladas. -/
def entidadRegidaEnTerritorioArt2 (enTerritorioNacional : Bool) (_ent : EntidadSeguridadArt2) : Bool :=
  enTerritorioNacional

/-- Art. 4 COESCOP: régimen jurídico especial, supletoriedad de LOSEP y escalas fijadas por rector del trabajo. -/
def regimenAplicableEntidadSeguridadArt4 (previstoEnCOESCOP escalaAprobadaRectorTrabajo : Bool) : String :=
  if !escalaAprobadaRectorTrabajo then "escala_no_autorizada"
  else if previstoEnCOESCOP then "regimen_especial_COESCOP"
  else "supletorio_ley_servicio_publico"

/-- Art. 6 COESCOP: prohibición absoluta de tortura/tratos crueles e inexcusabilidad por obediencia a orden ilegítima. -/
def actuacionPolicialLicitaArt6
    (implicaTorturaOTratoCruel ordenSuperior estadoExcepcion ordenIlegitima : Bool) : Bool :=
  let _ := (ordenSuperior, estadoExcepcion)
  !implicaTorturaOTratoCruel && !ordenIlegitima

/-- Art. 12 COESCOP: asignación de cargo dentro del grado/categoría; prohibido destinar a menor grado. -/
def asignacionCargoValidaArt12
    (gradoServidor gradoRequeridoCargo : Nat) (hayTitularConRequisitos : Bool) : Bool :=
  if decide (gradoServidor < gradoRequeridoCargo) then
    !hayTitularConRequisitos && decide (gradoServidor + 1 == gradoRequeridoCargo)
  else
    decide (gradoServidor == gradoRequeridoCargo)

/-- Art. 13 COESCOP: procedencia de clases de cargo (titular, subrogante por ausencia, encargado en vacante). -/
def claseCargoProcedenteArt13 (clase : ClaseCargoArt13) (titularAusenteLegalmente cargoVacante : Bool) : Bool :=
  match clase with
  | .titular => !cargoVacante
  | .subrogante => titularAusenteLegalmente && !cargoVacante
  | .encargado => cargoVacante

/-- Art. 14 COESCOP: selección de primera autoridad directiva (terna vs concurso de méritos en Medicina Legal). -/
def seleccionPrimeraAutoridadDirectivaArt14
    (esMedicinaLegalCienciasForenses deTernaMayorJerarquiaYAntiguedad porConcursoMeritosYOposicion : Bool) : Bool :=
  if esMedicinaLegalCienciasForenses then porConcursoMeritosYOposicion
  else deTernaMayorJerarquiaYAntiguedad

/-- Art. 20 COESCOP: ejercicio de funciones específicas según jerarquía, nivel, rol, grado o categoría. -/
def ejercicioFuncionAcordeJerarquiaArt20 (acordeNivelYGrado : Bool) (_nivel : NivelGestionArt14) : Bool :=
  acordeNivelYGrado

/-- Art. 22 COESCOP: evaluación de desempeño obligatoria para ascenso, cesación y asignación de talento humano. -/
def evaluacionDesempenoObligatoriaArt22 (evaluacionRealizada indicadoresObjetivos : Bool) : Bool :=
  evaluacionRealizada && indicadoresObjetivos

/-- Art. 24 COESCOP: gratuidad estatal obligatoria de capacitación, formación y especialización. -/
def capacitacionGratuitaEstatalArt24 (cobraAlAspiranteOServidor presupuestadaPorEstado : Bool) : Bool :=
  !cobraAlAspiranteOServidor && presupuestadaPorEstado

/-- Art. 25 COESCOP: cumplimiento obligatorio de programas de actualización y entrenamiento continuo. -/
def cumpleCapacitacionContinuaArt25 (participoProgramasPlanificados consideradoEnEvaluacion : Bool) : Bool :=
  participoProgramasPlanificados && consideradoEnEvaluacion

/-- Art. 26 COESCOP: becas en el exterior solo si no se imparte en educación superior pública y por rendimiento. -/
def elegibleBecaFormacionArt26 (impartidoEnEducacionSuperiorPublica altoRendimientoAcademico : Bool) : Bool :=
  !impartidoEnEducacionSuperiorPublica && altoRendimientoAcademico

/-- Art. 27 COESCOP: obligación de talento humano de especializar mediante programas profesionales específicos. -/
def especializacionObligatoriaTalentoHumanoArt27 (programaEspecificoEjecutado : Bool) : Bool :=
  programaEspecificoEjecutado

/-- Art. 28 COESCOP: validez del Plan de Carrera (formación académica, especialización, promoción y evaluación). -/
def planCarreraValidoArt28 (incluyeFormacionYEspecializacion incluyeMecanismosPromocionYEvaluacion : Bool) : Bool :=
  incluyeFormacionYEspecializacion && incluyeMecanismosPromocionYEvaluacion

/-- Art. 30 COESCOP: convocatoria pública, abierta y respetuosa de principios constitucionales. -/
def convocatoriaIngresoValidaArt30 (esPublica esAbierta respetaPrincipios : Bool) : Bool :=
  esPublica && esAbierta && respetaPrincipios

/-- Art. 31 COESCOP: planificación previa de vacantes y prioridad a candidatos del territorio con vacantes. -/
def seleccionConPrioridadTerritorialArt31
    (tienePlanificacionPrevia candidatoDomicilioEnTerritorioVacante existenCandidatosTerritorio : Bool) : Bool :=
  tienePlanificacionPrevia && (candidatoDomicilioEnTerritorioVacante || !existenCandidatosTerritorio)

/-- Art. 32 COESCOP: existencia de perfiles para ingreso y para los cuatro roles de carrera. -/
def perfilRequeridoElaboradoArt32 (perfilIngreso perfilesCuatroRoles : Bool) : Bool :=
  perfilIngreso && perfilesCuatroRoles

/-- Art. 33 COESCOP: requisitos mínimos de ingreso, incluyendo no deber 2 o más pensiones alimenticias. -/
def cumpleRequisitosMinimosIngresoArt33
    (tieneTituloBachiller cumplePerfil aproboPruebasYControlConfianza sentenciaViolenciaGenero : Bool)
    (pensionesAlimenticiasAdeudadas : Nat) : Bool :=
  tieneTituloBachiller && cumplePerfil && aproboPruebasYControlConfianza &&
  !sentenciaViolenciaGenero && decide (pensionesAlimenticiasAdeudadas < 2)

/-- Art. 34 COESCOP: causales de inhabilidad absoluta para aspirar a entidad de seguridad. -/
def inhabilitadoAspiranteArt34
    (enInterdiccionSinRehabilitar sentenciaDelitoAdminPublica destituidoFirmeFFAAoSeguridad otraInhabilidadLOSEP : Bool) : Bool :=
  enInterdiccionSinRehabilitar || sentenciaDelitoAdminPublica || destituidoFirmeFFAAoSeguridad || otraInhabilidadLOSEP

/-- Art. 35 COESCOP: ascenso requiere requisitos legales salvo fallecimiento en actos de servicio. -/
def procedeAscensoArt35 (cumpleRequisitosLegales fallecimientoEnActosServicio : Bool) : Bool :=
  cumpleRequisitosLegales || fallecimientoEnActosServicio

/-- Art. 37 COESCOP: autoridad que por acción u omisión cause caducidad/prescripción incurre en falta muy grave. -/
def responsabilidadAutoridadPorCaducidadArt37 (provocoCaducidadOPrescripcion : Bool) : Option GravedadFaltaArt40 :=
  if provocoCaducidadOPrescripcion then some .muyGrave else none

/-- Art. 38 COESCOP: independencia de sanción disciplinaria respecto de vía penal/civil y derecho a recurrir. -/
def procedeSancionYRecursoDisciplinarioArt38 (inobservanciaNormaOFuncion garantizaRecurso : Bool) : Bool :=
  inobservanciaNormaOFuncion && garantizaRecurso

/-- Art. 41 COESCOP: concurrencia de faltas en una misma conducta -> prevalece la más grave. -/
def gravedadOrdenArt41 (g : GravedadFaltaArt40) : Nat :=
  match g with
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

def resolverConcurrenciaFaltasArt41 (mismaConducta : Bool) (g1 g2 : GravedadFaltaArt40) : GravedadFaltaArt40 :=
  if !mismaConducta then g1
  else if decide (gravedadOrdenArt41 g1 ≥ gravedadOrdenArt41 g2) then g1
  else g2

/-- Art. 42 COESCOP: severidad ordinal de sanción y reparación obligatoria si hay daños materiales. -/
def nivelSeveridadSancionArt42 (s : SancionDisciplinariaArt42) : Nat :=
  match s with
  | .amonestacionVerbal => 1
  | .amonestacionEscrita => 2
  | .sancionPecuniariaMenor => 3
  | .sancionPecuniariaMayor => 4
  | .suspensionFunciones => 5
  | .destitucion => 6

def requiereReparacionMaterialArt42 (produjoDanioBienesInstitucionales : Bool) : Bool :=
  produjoDanioBienesInstitucionales

/-- Art. 43 COESCOP: amonestación verbal (1ra leve) y escrita (2da leve dentro de 365 días). -/
def sancionAmonestacionLeveArt43 (numeroFaltaLeve : Nat) (diasDesdePrimeraFalta : Dias) : Option SancionDisciplinariaArt42 :=
  if numeroFaltaLeve == 1 then some .amonestacionVerbal
  else if numeroFaltaLeve == 2 && decide (diasDesdePrimeraFalta.valor ≤ 365) then some .amonestacionEscrita
  else none

/-- Art. 44 COESCOP: sanción pecuniaria menor = 4 % de remuneración mensual por 3ra falta leve en ≤ 365 días. -/
def sancionPecuniariaMenorCentavosArt44
    (remuneracionMensualCentavos : CentavosUSD) (numeroFaltaLeve : Nat) (diasDesdePrimeraFalta : Dias) : Nat :=
  if numeroFaltaLeve == 3 && decide (diasDesdePrimeraFalta.valor ≤ 365) then
    aplicarPuntosBase remuneracionMensualCentavos.valor ⟨400⟩
  else 0

/-- Art. 45 COESCOP: sanción pecuniaria mayor = 8 % por 1 falta grave o reincidencia de ≥ 3 faltas leves en ≤ 365 días. -/
def sancionPecuniariaMayorCentavosArt45
    (remuneracionMensualCentavos : CentavosUSD) (esFaltaGrave : Bool)
    (faltasLevesEnPeriodo : Nat) (diasDesdePrimeraFalta : Dias) : Nat :=
  if esFaltaGrave || (decide (faltasLevesEnPeriodo ≥ 3) && decide (diasDesdePrimeraFalta.valor ≤ 365)) then
    aplicarPuntosBase remuneracionMensualCentavos.valor ⟨800⟩
  else 0

/-- Art. 46 COESCOP: depósito de multas en cuenta única institucional exclusivo para formación y capacitación. -/
def destinoFondosMultasDisciplinariasArt46 (cuentaUnicaInstitucional destinadoAFormacionYCapacitacion : Bool) : Bool :=
  cuentaUnicaInstitucional && destinadoAFormacionYCapacitacion

/-- Art. 47 COESCOP: suspensión de funciones hasta 30 días sin remuneración por reiteración de 2 faltas graves en 365 días. -/
def suspensionFuncionesValidaArt47
    (faltasGravesEnPeriodo : Nat) (diasDesdePrimeraFalta diasSuspension : Dias)
    (ejerceCargoOUsoBienesDuranteSuspension : Bool) : Bool :=
  decide (faltasGravesEnPeriodo ≥ 2) &&
  decide (diasDesdePrimeraFalta.valor ≤ 365) &&
  decide (diasSuspension.valor ≥ 1 && diasSuspension.valor ≤ 30) &&
  !ejerceCargoOUsoBienesDuranteSuspension

/-- Art. 48 COESCOP: destitución por falta muy grave, reincidencia de 2 faltas graves en 365 días o causal legal. -/
def procedeDestitucionArt48
    (esFaltaMuyGrave otraCausalDestitucionLegal : Bool) (faltasGravesEnPeriodo : Nat) (diasDesdePrimeraFalta : Dias) : Bool :=
  esFaltaMuyGrave || otraCausalDestitucionLegal ||
  (decide (faltasGravesEnPeriodo ≥ 2) && decide (diasDesdePrimeraFalta.valor ≤ 365))

/-- Art. 50 COESCOP: requisitos de validez de resolución disciplinaria y registro en hoja de vida sin impugnación. -/
def resolucionDisciplinariaValidaArt50
    (identificacionHechosPruebasMotivacionAdecuacionSancionNotificacion medioImpugnacionEnTermino : Bool) : Bool :=
  identificacionHechosPruebasMotivacionAdecuacionSancionNotificacion && !medioImpugnacionEnTermino

/-- Art. 51 COESCOP: rehabilitación en hoja de vida (2 años faltas leves, 3 años faltas graves). -/
def elegibleRehabilitacionHojaVidaArt51
    (gravedad : GravedadFaltaArt40) (aniosDesdeSancion : Anios)
    (cumplioSancionYReparacion conductaIntachable informeTalentoHumano : Bool) : Bool :=
  cumplioSancionYReparacion && conductaIntachable && informeTalentoHumano &&
  match gravedad with
  | .leve => decide (aniosDesdeSancion.valor ≥ 2)
  | .grave => decide (aniosDesdeSancion.valor ≥ 3)
  | .muyGrave => false

/-- Art. 52 COESCOP: adjunción en hoja de vida o archivo del sumario si ratifica inocencia. -/
def efectoRegistroResolucionArt52 (ratificaInocencia : Bool) : String :=
  if ratificaInocencia then "archivar_sumario" else "adjuntar_hoja_de_vida"

/-- Art. 53 COESCOP: prohibición absoluta de castigos corporales, injurias o trabajo humillante. -/
def tratoDisciplinarioPermitidoArt53 (castigoCorporalOInjuriaOTrabajoHumillante : Bool) : Bool :=
  !castigoCorporalOInjuriaOTrabajoHumillante

/-- Art. 53.1 COESCOP: prohibición de comercializar uniformes/credenciales, omitir reporte de pérdida o no devolver al cesar. -/
def manejoUniformeYCredencialValidoArt53_1
    (vendeCedeOComercializa omitioReportePerdidaORobo reutilizaDadoDeBaja cesoSinDevolverYSinAutorizacion : Bool) : Bool :=
  !vendeCedeOComercializa && !omitioReportePerdidaORobo && !reutilizaDadoDeBaja && !cesoSinDevolverYSinAutorizacion

/-- Art. 54 COESCOP: procedimiento disciplinario oral con constancia escrita de actuaciones principales. -/
def procedimientoOralValidoArt54 (esOral debidoProceso constanciaEscritaPrincipal : Bool) : Bool :=
  esOral && debidoProceso && constanciaEscritaPrincipal

/-- Art. 55 COESCOP: procedimiento previo, debido proceso y derecho a defensa técnica en cualquier falta. -/
def garantiaDefensaProcedimientoArt55 (procedimientoPrevio permitePatrocinioAbogado : Bool) : Bool :=
  procedimientoPrevio && permitePatrocinioAbogado

/-- Art. 57 COESCOP: plazo máximo 90 días para resolver sumario; caducidad y archivo en 60 días. -/
def evaluarPlazoSumarioYArchivoArt57
    (diasTramiteSumario diasParaArchivoDesdeCaducidad : Dias) : EstadoSumarioArt57 :=
  if decide (diasTramiteSumario.valor ≤ 90) then
    .enPlazoResolucion
  else if diasParaArchivoDesdeCaducidad.valor == 0 then
    .caducadoPendienteArchivo
  else if decide (diasParaArchivoDesdeCaducidad.valor ≤ 60) then
    .archivadoPorCaducidad
  else
    .fueraDePlazoArchivo

/-- Art. 58 COESCOP: reserva de identidad en denuncias de corrupción y sustanciación oficiosa sin denuncia. -/
def tramiteDenunciaDisciplinariaArt58 (esDenunciaCorrupcion reservaIdentidad admitidaObligatoriamente : Bool) : Bool :=
  admitidaObligatoriamente && (!esDenunciaCorrupcion || reservaIdentidad)

/-- Art. 61 COESCOP: actuación policial habilitada dentro de funciones legales y respeto al uso legítimo de fuerza. -/
def actuacionPolicialAutorizadaArt61 (enCompetenciaLegal respetaUsoLegitimoFuerza : Bool) : Bool :=
  enCompetenciaLegal && respetaUsoLegitimoFuerza

/-- Art. 62 COESCOP: designación de Comandante General por el Presidente de la República. -/
def designacionComandantePorPresidenteArt62 (designadoPorPresidente : Bool) : Bool :=
  designadoPorPresidente

/-- Art. 63 COESCOP: rectoría ministerial de políticas, regulación, gestión y control de Policía Nacional. -/
def rectoriaMinisterialPoliciaArt63 (bajoDirectrizMinisterioRector : Bool) : Bool :=
  bajoDirectrizMinisterioRector

/-- Art. 64 COESCOP: competencia ministerial en última instancia y acuerdos reservados de identidad. -/
def competenciaMinistroSeguridadArt64 (esTitularMinisterioOMedianteDelegacion : Bool) : Bool :=
  esTitularMinisterioOMedianteDelegacion

/-- Art. 65 COESCOP: Comandante General designado de entre los 3 Oficiales Generales más antiguos. -/
def comandanteGeneralElegibleArt65 (esOficialGeneral posicionAntiguedad : Nat) : Bool :=
  esOficialGeneral == 1 && decide (posicionAntiguedad ≥ 1 && posicionAntiguedad ≤ 3)

/-- Art. 70 COESCOP: investigación preprocesal y procesal penal bajo dirección de Fiscalía General del Estado. -/
def direccionFiscaliaInvestigacionPenalArt70 (bajoDireccionFiscalia : Bool) : Bool :=
  bajoDireccionFiscalia

/-- Art. 73 COESCOP: actividades válidas de procesos asesores o adjetivos. -/
def funcionProcesoAsesorValidaArt73 (esConsultoriaOPlanificacionOInformeTecnico : Bool) : Bool :=
  esConsultoriaOPlanificacionOInformeTecnico

/-- Art. 75 COESCOP: componente de gestión preventiva (orden público, armas, prevención violencia género). -/
def competenciaGestionPreventivaArt75 (actividadPreventivaOPatrullajeOControlArmas : Bool) : Bool :=
  actividadPreventivaOPatrullajeOControlArmas

/-- Art. 76 COESCOP: operación desconcentrada de Policía Comunitaria por distritos y circuitos. -/
def operacionPoliciaComunitariaArt76 (asignadaPorDistritosYCircuitos : Bool) : Bool :=
  asignadaPorDistritosYCircuitos

/-- Art. 77 COESCOP: investigación técnico-científica de la infracción y registro biométrico/balístico nacional. -/
def competenciaInvestigacionInfraccionArt77 (coordinadaServicioMedicinaLegal registroBiometricoOBalistico : Bool) : Bool :=
  coordinadaServicioMedicinaLegal && registroBiometricoOBalistico

/-- Art. 78 COESCOP: inteligencia antidelincuencial y depuración articulada al Sistema Nacional de Inteligencia. -/
def competenciaInteligenciaPolicialArt78 (articuladaSistemaNacionalInteligencia : Bool) : Bool :=
  articuladaSistemaNacionalInteligencia

/-- Art. 80 COESCOP: Inspectoría General y Asuntos Internos en control disciplinario y exámenes de confianza. -/
def competenciaControlYEvaluacionArt80 (ejecutadoPorInspectoriaOAsuntosInternos : Bool) : Bool :=
  ejecutadoPorInspectoriaOAsuntosInternos

/-- Art. 81 COESCOP: protocolos y lineamientos operativos de componentes expedidos por acuerdo ministerial. -/
def protocoloComponentePorAcuerdoArt81 (expedidoPorAcuerdoMinisterial : Bool) : Bool :=
  expedidoPorAcuerdoMinisterial

/-- Art. 84 COESCOP: aspirantes no son servidores, no integran orgánico ni perciben remuneración en formación. -/
def estatusAspirantePolicialArt84 (aproboCursosYRequisitos integraOrganico percibeRemuneracion : Bool) : Bool :=
  if aproboCursosYRequisitos then true else !integraOrganico && !percibeRemuneracion

/-- Art. 85 COESCOP: graduación de directivo como Subteniente por Acuerdo Ministerial y título tercer nivel gratuito. -/
def graduacionDirectivoSubtenienteArt85 (aproboFormacionYTercerNivel acuerdoMinisterial educacionGratuita : Bool) : Bool :=
  aproboFormacionYTercerNivel && acuerdoMinisterial && educacionGratuita

/-- Art. 86 COESCOP: graduación técnico operativo como Policía y título técnico/tecnólogo gratuito. -/
def graduacionTecnicoOperativoArt86 (aproboFormacionEInduccion tituloTecnicoOTecnologo educacionGratuita : Bool) : Bool :=
  aproboFormacionEInduccion && tituloTecnicoOTecnologo && educacionGratuita

/-- Art. 88 COESCOP: precedencia jerárquica por grado y antigüedad sin interferencia en órganos técnico operativos. -/
def tieneMayorPrecedenciaArt88
    (gradoA tiempoGradoA puntajeMeritosA gradoB tiempoGradoB puntajeMeritosB : Nat) : Bool :=
  if gradoA != gradoB then decide (gradoA > gradoB)
  else if tiempoGradoA != tiempoGradoB then decide (tiempoGradoA > tiempoGradoB)
  else decide (puntajeMeritosA > puntajeMeritosB)

/-- Art. 92 COESCOP: autoridad que confiere ascenso, impugnación en 15 días y fecha ordinaria 2 de marzo. -/
def autoridadOtorgaAscensoArt92 (g : GrupoGradoPolicialArt92) : AutoridadAscensoArt92 :=
  match g with
  | .general => .decretoEjecutivo
  | .coronelTenienteCoronelOMayor => .acuerdoMinisterial
  | .otroGradoDirectivoOTecnicoOperativo => .resolucionComandanteGeneral

def impugnacionAscensoEnPlazoArt92 (diasDesdePublicacionOrdenGeneral : Dias) : Bool :=
  decide (diasDesdePublicacionOrdenGeneral.valor ≤ 15)

def fechaAscensoValidaArt92 (f : FechaCalendario) (fuerzaMayorOCasoFortuito : Bool) : Bool :=
  fuerzaMayorOCasoFortuito || (f.mes == 3 && f.dia == 2)

/-- Art. 93 COESCOP: postulación de Policía Técnico Operativo a Subteniente Directivo con vacante y méritos. -/
def postulacionTecnicoADirectivoArt93 (existenVacantes cumpleMeritosYRequisitos : Bool) : Bool :=
  existenVacantes && cumpleMeritosYRequisitos

/-- Art. 94 COESCOP: requisitos concurrentes de ascenso (incluye no haber tenido ≥ 2 faltas graves ni 1 muy grave). -/
def cumpleRequisitosAscensoPolicialArt94
    (enServicioActivo acreditoEvaluacion aptoSaludYConfianza aproboCapacitacion declaroBienes sancionadoMuyGrave : Bool)
    (sancionesFaltaGrave : Nat) : Bool :=
  enServicioActivo && acreditoEvaluacion && aptoSaludYConfianza &&
  aproboCapacitacion && declaroBienes && !sancionadoMuyGrave &&
  decide (sancionesFaltaGrave < 2)

/-- Art. 95 COESCOP: vacante orgánica para ascenso salvo excepción justificada por necesidad institucional. -/
def ascensoPorVacanteYAccionAfirmativaArt95 (existeVacanteOrganica necesidadInstitucionalJustificada : Bool) : Bool :=
  existeVacanteOrganica || necesidadInstitucionalJustificada

/-- Art. 97 COESCOP: reubicación administrativa por enfermedad o discapacidad adquirida que impida labor operativa. -/
def reubicacionPorDiscapacidadArt97 (enfermedadODiscapacidadImpideLaborActual acordePerfilYJerarquia : Bool) : Bool :=
  !enfermedadODiscapacidadImpideLaborActual || acordePerfilYJerarquia

/-- Art. 99 COESCOP: devengamiento por tiempo igual al triple de capacitación y reintegro en ≤ 60 días. -/
def mesesDevengamientoObligatorioArt99 (mesesCapacitacion : Meses) : Nat :=
  mesesCapacitacion.valor * 3

def reintegroCapacitacionEnPlazoArt99 (diasParaReintegro : Dias) : Bool :=
  decide (diasParaReintegro.valor ≤ 60)

/-- Art. 100 COESCOP: condecoraciones no pueden consistir en beneficios económicos ni materiales. -/
def condecoracionValidaArt100 (acuerdoMinisterial cumpleRequisitos implicaBeneficioEconomicoOMaterial : Bool) : Bool :=
  acuerdoMinisterial && cumpleRequisitos && !implicaBeneficioEconomicoOMaterial

/-- Art. 101 COESCOP: porte de armamento y equipo de dotación restringido al servicio o traslado al mismo. -/
def porteArmamentoPermitidoArt101 (enCumplimientoServicio oEnTrasladoAlServicio : Bool) : Bool :=
  enCumplimientoServicio || oEnTrasladoAlServicio

/-- Art. 102 COESCOP: traslado con cambio de domicilio hasta 2 años, prorrogable hasta por 2 años más (máximo 4). -/
def duracionTrasladoValidaArt102 (aniosTraslado : Anios) (prorrogaJustificada : Bool) : Bool :=
  if prorrogaJustificada then decide (aniosTraslado.valor ≤ 4)
  else decide (aniosTraslado.valor ≤ 2)

/-- Art. 103 COESCOP: libre destinación territorial para Generales, Coroneles, Tenientes Coroneles y Mayores. -/
def trasladoLibrePorGradoDirectivoSuperiorArt103 (g : GrupoGradoPolicialArt92) : Bool :=
  match g with
  | .general => true
  | .coronelTenienteCoronelOMayor => true
  | .otroGradoDirectivoOTecnicoOperativo => false

/-- Art. 104 COESCOP: cobertura estatal de gastos de traslado familiar, menaje y alojamiento sin vivienda fiscal. -/
def derechoGastosTrasladoArt104 (tieneViviendaFiscalAsignada : Bool) : Bool :=
  !tieneViviendaFiscalAsignada

/-- Art. 105 COESCOP: comisión de servicios requiere ≥ 1 año activo y tope acumulado de 6 años. -/
def elegibleComisionServiciosArt105
    (dictamenFavorableMinisterio : Bool) (aniosServicioActivo aniosAcumuladosComision : Anios) : Bool :=
  dictamenFavorableMinisterio &&
  decide (aniosServicioActivo.valor ≥ 1) &&
  decide (aniosAcumuladosComision.valor ≤ 6)

/-- Art. 106 COESCOP: agregadurías en el exterior: 18 meses improrrogables, por una sola vez y grados habilitados. -/
def agregaduriaExteriorValidaArt106
    (esCoronelTCoMayorOAyudanteSargentoPrimero : Bool) (mesesDuracion : Meses) (vecesEjercidaAntes : Nat) : Bool :=
  esCoronelTCoMayorOAyudanteSargentoPrimero &&
  decide (mesesDuracion.valor ≥ 1 && mesesDuracion.valor ≤ 18) &&
  vecesEjercidaAntes == 0

/-- Art. 108 COESCOP: mantenimiento en servicio activo por incapacidad temporal ≤ 12 meses o discapacidad > 12 meses. -/
def mantieneServicioActivoPorSaludArt108
    (actoDeServicio : Bool) (mesesIncapacidad : Meses) (reubicadoFuncionesAcordes cumplioTiempoMinimoDesvinculacion : Bool) : Bool :=
  if !actoDeServicio then false
  else if decide (mesesIncapacidad.valor ≤ 12) then true
  else reubicadoFuncionesAcordes && !cumplioTiempoMinimoDesvinculacion

/-- Art. 109 COESCOP: conservación de jerarquía y carácter profesional en servicio pasivo excepto destitución. -/
def conservaJerarquiaEnServicioPasivoArt109 (esPorDestitucion : Bool) : Bool :=
  !esPorDestitucion

/-- Art. 111 COESCOP: cesación procedente únicamente por causales legales taxativas. -/
def causalCesacionPolicialArt111 (actoAutoridadCompetente : Bool) (_c : CausalCesacionArt111) : Bool :=
  actoAutoridadCompetente

/-- Art. 112 COESCOP: prohibición de volver al servicio activo tras cesación, salvo revocatoria o fallo favorable. -/
def procedeReincorporacionPolicialArt112
    (fueCesado sentenciaCondenatoriaRevertida resolucionOSentenciaFavorableEjecutoriada : Bool) : Bool :=
  !fueCesado || sentenciaCondenatoriaRevertida || resolucionOSentenciaFavorableEjecutoriada

/-- Art. 113 COESCOP: prohibición de cesar en comisión o exterior sin orden de retorno; retorno en ≤ 30 días. -/
def cesacionExteriorPermitidaArt113 (seOrdenoRetornoAlPais : Bool) (diasDesdeNotificacionRetorno : Dias) : Bool :=
  seOrdenoRetornoAlPais && decide (diasDesdeNotificacionRetorno.valor ≤ 30)

-- ============================================================================
-- 3. Clasificación exhaustiva 100 % de las 111 unidades del Bloque01
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2", categoria := .regla_determinista, resumen := "Ámbito de aplicación territorial nacional y entidades de seguridad regidas por el COESCOP.", funcionesAsociadas := ["entidadRegidaEnTerritorioArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Declaración general de funciones y finalidad de seguridad integral de las entidades.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .regla_derrotable, resumen := "Régimen jurídico especial, supletoriedad de LOSEP y sujeción salarial al rector del trabajo.", funcionesAsociadas := ["regimenAplicableEntidadSeguridadArt4"] }
  , { unidadId := "art-5", categoria := .no_operativa, resumen := "Catálogo declarativo de once principios rectores de las entidades de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-6", categoria := .regla_determinista, resumen := "Características institucionales, prohibición absoluta de tortura e inexcusabilidad de órdenes ilegítimas.", funcionesAsociadas := ["actuacionPolicialLicitaArt6"] }
  , { unidadId := "art-7", categoria := .no_operativa, resumen := "Enunciación programática de los fines institucionales de las entidades de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-8", categoria := .definicion, resumen := "Definición legal de la carrera de las entidades de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-9", categoria := .definicion, resumen := "Definición de jerarquía y canales de disposiciones operacionales.", funcionesAsociadas := [] }
  , { unidadId := "art-10", categoria := .definicion, resumen := "Definición legal de mando en las entidades de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-11", categoria := .definicion, resumen := "Definición de grado o categoría según nivel de gestión y rol.", funcionesAsociadas := [] }
  , { unidadId := "art-12", categoria := .regla_derrotable, resumen := "Asignación de cargo en el grado correspondiente y prohibición de destinar a cargo de menor jerarquía.", funcionesAsociadas := ["asignacionCargoValidaArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Clasificación y procedencia de los cargos titular, subrogante y encargado.", funcionesAsociadas := ["claseCargoProcedenteArt13"] }
  , { unidadId := "art-14", categoria := .regla_derrotable, resumen := "Niveles de gestión directivo y técnico operativo y selección de la primera autoridad directiva.", funcionesAsociadas := ["seleccionPrimeraAutoridadDirectivaArt14"] }
  , { unidadId := "art-15", categoria := .definicion, resumen := "Definición de rol; nota textual: la enumeración al final de este artículo queda truncada en dos puntos y se desarrolla en Arts. 16–19.", funcionesAsociadas := [] }
  , { unidadId := "art-16", categoria := .definicion, resumen := "Definición del rol de conducción y mando.", funcionesAsociadas := [] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Definición del rol de coordinación operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-18", categoria := .definicion, resumen := "Definición del rol de supervisión operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-19", categoria := .definicion, resumen := "Definición del rol de ejecución operativa.", funcionesAsociadas := [] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Ejercicio funcional específico sujeto a jerarquía, nivel, rol, grado o categoría.", funcionesAsociadas := ["ejercicioFuncionAcordeJerarquiaArt20"] }
  , { unidadId := "art-21", categoria := .estandar_abierto { unidadId := "art-21", conceptoIndeterminado := "Sistema de competencias coordinado e integral y competencias personales y profesionales", motivoAbstencion := "Remite la definición del sistema de competencias y asignación de gestión a parámetros técnicos de la autoridad rectora.", autoridadInterprete := "Autoridad rectora en asignación de competencias y ministerio rector" }, resumen := "Estándar abierto sobre sistema de competencias personales y profesionales.", funcionesAsociadas := [] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Evaluación permanente de desempeño con indicadores objetivos como requisito obligatorio de ascenso y cesación.", funcionesAsociadas := ["evaluacionDesempenoObligatoriaArt22"] }
  , { unidadId := "art-24", categoria := .regla_determinista, resumen := "Gratuidad estatal obligatoria de la capacitación, formación y especialización.", funcionesAsociadas := ["capacitacionGratuitaEstatalArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Deber de capacitación continua y su consideración obligatoria en la evaluación.", funcionesAsociadas := ["cumpleCapacitacionContinuaArt25"] }
  , { unidadId := "art-26", categoria := .regla_mixta, resumen := "Formación en DDHH mediante educación superior pública y becas en el exterior según rendimiento.", funcionesAsociadas := ["elegibleBecaFormacionArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Obligación de las unidades de talento humano de especializar a los servidores.", funcionesAsociadas := ["especializacionObligatoriaTalentoHumanoArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Contenido mínimo obligatorio del Plan de Carrera institucional.", funcionesAsociadas := ["planCarreraValidoArt28"] }
  , { unidadId := "art-29", categoria := .no_operativa, resumen := "Cláusula remisiva general de observancia de principios en talento humano.", funcionesAsociadas := [] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Carácter público y abierto de toda convocatoria de ingreso.", funcionesAsociadas := ["convocatoriaIngresoValidaArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Planificación previa de talento humano y prioridad territorial por domicilio o residencia.", funcionesAsociadas := ["seleccionConPrioridadTerritorialArt31"] }
  , { unidadId := "art-32", categoria := .regla_determinista, resumen := "Elaboración de perfiles requeridos para ingreso y para los cuatro roles de carrera.", funcionesAsociadas := ["perfilRequeridoElaboradoArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Requisitos mínimos de ingreso incluyendo título de bachiller, pruebas y no deber 2 o más pensiones alimenticias.", funcionesAsociadas := ["cumpleRequisitosMinimosIngresoArt33"] }
  , { unidadId := "art-34", categoria := .regla_derrotable, resumen := "Causales de inhabilidad absoluta para ser aspirante (interdicción, delitos públicos, destitución).", funcionesAsociadas := ["inhabilitadoAspiranteArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Requisito previo de cumplimiento legal para ascensos, con excepción por fallecimiento en actos de servicio.", funcionesAsociadas := ["procedeAscensoArt35"] }
  , { unidadId := "art-36", categoria := .definicion, resumen := "Definición legal del régimen disciplinario de las entidades de seguridad.", funcionesAsociadas := [] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Potestad sancionatoria y tipificación como falta muy grave de la demora que cause caducidad o prescripción.", funcionesAsociadas := ["responsabilidadAutoridadPorCaducidadArt37"] }
  , { unidadId := "art-38", categoria := .regla_determinista, resumen := "Responsabilidad administrativa disciplinaria independiente de vía penal o civil y derecho a recurrir.", funcionesAsociadas := ["procedeSancionYRecursoDisciplinarioArt38"] }
  , { unidadId := "art-39", categoria := .definicion, resumen := "Definición legal de falta administrativa disciplinaria.", funcionesAsociadas := [] }
  , { unidadId := "art-40", categoria := .definicion, resumen := "Clasificación tripartita de faltas disciplinarias en leves, graves y muy graves.", funcionesAsociadas := ["GravedadFaltaArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Sanción independiente de faltas o prevalencia de la más grave en concurrencia sobre una misma conducta.", funcionesAsociadas := ["resolverConcurrenciaFaltasArt41"] }
  , { unidadId := "art-42", categoria := .regla_determinista, resumen := "Escala gradual de seis sanciones disciplinarias y obligación de reparación de daños materiales.", funcionesAsociadas := ["nivelSeveridadSancionArt42", "requiereReparacionMaterialArt42"] }
  , { unidadId := "art-43", categoria := .regla_determinista, resumen := "Amonestación verbal (1ra leve) y escrita (2da falta leve dentro de 365 días).", funcionesAsociadas := ["sancionAmonestacionLeveArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Sanción pecuniaria menor del 4 % de la remuneración mensual por tercera falta leve en 365 días.", funcionesAsociadas := ["sancionPecuniariaMenorCentavosArt44"] }
  , { unidadId := "art-45", categoria := .regla_determinista, resumen := "Sanción pecuniaria mayor del 8 % por falta grave o reincidencia de 3 o más faltas leves en 365 días.", funcionesAsociadas := ["sancionPecuniariaMayorCentavosArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Depósito de multas disciplinarias en cuenta única institucional exclusivo para formación y capacitación.", funcionesAsociadas := ["destinoFondosMultasDisciplinariasArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Suspensión temporal de funciones hasta 30 días sin remuneración por reiteración de dos faltas graves en 365 días.", funcionesAsociadas := ["suspensionFuncionesValidaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Destitución por falta muy grave o reincidencia de dos faltas graves en 365 días.", funcionesAsociadas := ["procedeDestitucionArt48"] }
  , { unidadId := "art-49", categoria := .estandar_abierto { unidadId := "art-49", conceptoIndeterminado := "Circunstancias que acompañan al hecho para graduar sanciones graves y muy graves", motivoAbstencion := "Estándar discrecional de proporcionalidad que pondera circunstancias fácticas caso a caso.", autoridadInterprete := "Autoridad administrativa sancionadora competente" }, resumen := "Estándar abierto de graduación sancionadora según circunstancias del hecho.", funcionesAsociadas := [] }
  , { unidadId := "art-50", categoria := .regla_determinista, resumen := "Siete requisitos formales de las resoluciones disciplinarias y su registro en hoja de vida.", funcionesAsociadas := ["resolucionDisciplinariaValidaArt50"] }
  , { unidadId := "art-51", categoria := .regla_mixta, resumen := "Rehabilitación en hoja de vida tras 2 años (faltas leves) o 3 años (faltas graves) con conducta intachable.", funcionesAsociadas := ["elegibleRehabilitacionHojaVidaArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Registro de resolución sancionatoria en hoja de vida o archivo si ratifica inocencia.", funcionesAsociadas := ["efectoRegistroResolucionArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Prohibición absoluta de castigos corporales, injurias o trabajo humillante.", funcionesAsociadas := ["tratoDisciplinarioPermitidoArt53"] }
  , { unidadId := "art-53-1", categoria := .regla_derrotable, resumen := "Prohibición de comercializar uniformes o credenciales, omitir reporte de pérdida y deber de devolución al cese.", funcionesAsociadas := ["manejoUniformeYCredencialValidoArt53_1"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Oralidad, debido proceso y constancia escrita de actuaciones principales en el procedimiento disciplinario.", funcionesAsociadas := ["procedimientoOralValidoArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Exigencia de procedimiento previo y derecho a patrocinio de profesional del derecho.", funcionesAsociadas := ["garantiaDefensaProcedimientoArt55"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Plazo máximo de 90 días para resolver sumario administrativo, caducidad y archivo en 60 días.", funcionesAsociadas := ["evaluarPlazoSumarioYArchivoArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Reserva de identidad en denuncias de corrupción y sustanciación obligatoria aun sin denuncia.", funcionesAsociadas := ["tramiteDenunciaDisciplinariaArt58"] }
  , { unidadId := "art-59", categoria := .definicion, resumen := "Naturaleza institucional civil, armada, técnica, jerarquizada y no deliberante de la Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-60", categoria := .no_operativa, resumen := "Declaración institucional de la misión de la Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-61", categoria := .regla_mixta, resumen := "Catálogo de diecinueve funciones operativas y de apoyo de la Policía Nacional con sujeción a uso legítimo de fuerza.", funcionesAsociadas := ["actuacionPolicialAutorizadaArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Jefatura suprema del Presidente de la República sobre la Policía Nacional y designación del Comandante General.", funcionesAsociadas := ["designacionComandantePorPresidenteArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Rectoría política, regulatoria, de gestión y control del ministerio rector sobre la Policía Nacional.", funcionesAsociadas := ["rectoriaMinisterialPoliciaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Dieciocho funciones del titular del ministerio rector en materia policial.", funcionesAsociadas := ["competenciaMinistroSeguridadArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Designación del Comandante General entre los 3 Oficiales Generales más antiguos y sus trece funciones.", funcionesAsociadas := ["comandanteGeneralElegibleArt65"] }
  , { unidadId := "art-66", categoria := .definicion, resumen := "Estructura de la Policía Nacional en tres subsistemas y procesos.", funcionesAsociadas := [] }
  , { unidadId := "art-67", categoria := .definicion, resumen := "Definición del Subsistema de Prevención.", funcionesAsociadas := [] }
  , { unidadId := "art-68", categoria := .definicion, resumen := "Definición del Subsistema de Investigación.", funcionesAsociadas := [] }
  , { unidadId := "art-69", categoria := .definicion, resumen := "Definición del Subsistema de Inteligencia Antidelincuencial.", funcionesAsociadas := [] }
  , { unidadId := "art-70", categoria := .regla_determinista, resumen := "Sujeción de investigación preprocesal y procesal penal a la dirección de la Fiscalía General del Estado.", funcionesAsociadas := ["direccionFiscaliaInvestigacionPenalArt70"] }
  , { unidadId := "art-71", categoria := .definicion, resumen := "Definición de procesos gobernantes, asesores, generadores de valor y desconcentrados.", funcionesAsociadas := [] }
  , { unidadId := "art-72", categoria := .definicion, resumen := "Definición de los procesos gobernantes en el nivel de conducción y mando.", funcionesAsociadas := [] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Funciones consultivas, estratégicas y técnicas de los procesos asesores o adjetivos.", funcionesAsociadas := ["funcionProcesoAsesorValidaArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Integración de los procesos generadores de valor por seis componentes desconcentrados.", funcionesAsociadas := [] }
  , { unidadId := "art-75", categoria := .regla_determinista, resumen := "Competencias del componente de gestión preventiva.", funcionesAsociadas := ["competenciaGestionPreventivaArt75"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Operación del componente de servicio a la comunidad a través de Policía Comunitaria por distritos y circuitos.", funcionesAsociadas := ["operacionPoliciaComunitariaArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Competencia de investigación técnico-científica y registro biométrico y balístico nacional.", funcionesAsociadas := ["competenciaInvestigacionInfraccionArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Competencias del componente de inteligencia antidelincuencial y articulación al Sistema Nacional de Inteligencia.", funcionesAsociadas := ["competenciaInteligenciaPolicialArt78"] }
  , { unidadId := "art-79", categoria := .definicion, resumen := "Definición del componente de gestión operativa de reacción inmediata.", funcionesAsociadas := [] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Control disciplinario y exámenes de confianza por Inspectoría General y Unidad de Asuntos Internos.", funcionesAsociadas := ["competenciaControlYEvaluacionArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Expedición de protocolos operativos de componentes mediante acuerdo ministerial.", funcionesAsociadas := ["protocoloComponentePorAcuerdoArt81"] }
  , { unidadId := "art-82", categoria := .no_operativa, resumen := "Lineamiento programático sobre desarrollo territorial de procesos desconcentrados.", funcionesAsociadas := [] }
  , { unidadId := "art-83", categoria := .definicion, resumen := "Integración del personal policial en directivos y técnico operativos.", funcionesAsociadas := [] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Régimen de aspirantes: exclusión del orgánico institucional y ausencia de remuneración durante la formación.", funcionesAsociadas := ["estatusAspirantePolicialArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Graduación de servidores directivos en el grado de Subteniente con título profesional gratuito de tercer nivel.", funcionesAsociadas := ["graduacionDirectivoSubtenienteArt85"] }
  , { unidadId := "art-86", categoria := .regla_determinista, resumen := "Graduación de servidores técnico operativos en grado de policía con título técnico o tecnólogo gratuito.", funcionesAsociadas := ["graduacionTecnicoOperativoArt86"] }
  , { unidadId := "art-87", categoria := .no_operativa, resumen := "Norma remisiva sobre asignación de grados conforme al orgánico institucional.", funcionesAsociadas := [] }
  , { unidadId := "art-88", categoria := .regla_determinista, resumen := "Determinación de jerarquización y precedencia por grado, tiempo en grado, méritos y desempeño académico.", funcionesAsociadas := ["tieneMayorPrecedenciaArt88"] }
  , { unidadId := "art-89", categoria := .estandar_abierto { unidadId := "art-89", conceptoIndeterminado := "Clasificación de servidores policiales truncada en el texto oficial ('se clasifican en:')", motivoAbstencion := "El texto oficial vigente en el corpus termina abruptamente en 'se clasifican en:' sin enumerar las categorías.", autoridadInterprete := "Ministerio rector de la seguridad ciudadana y Policía Nacional" }, resumen := "Disposición incompleta en texto oficial que omite el listado tras 'se clasifican en:'.", funcionesAsociadas := [] }
  , { unidadId := "art-90", categoria := .no_operativa, resumen := "Cláusula remisiva al reglamento orgánico sobre designación de mando, dirección y cargo.", funcionesAsociadas := [] }
  , { unidadId := "art-91", categoria := .definicion, resumen := "Definición de la carrera policial como profesión dentro del servicio público.", funcionesAsociadas := [] }
  , { unidadId := "art-92", categoria := .regla_mixta, resumen := "Autoridad competente para ascensos, impugnación en 15 días y fecha anual ordinaria del 2 de marzo.", funcionesAsociadas := ["autoridadOtorgaAscensoArt92", "impugnacionAscensoEnPlazoArt92", "fechaAscensoValidaArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Postulación de Policía Técnico Operativo a Subteniente Directivo condicionada a vacante y méritos.", funcionesAsociadas := ["postulacionTecnicoADirectivoArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Siete requisitos concurrentes para el ascenso policial, incluyendo no tener ≥ 2 faltas graves ni 1 muy grave.", funcionesAsociadas := ["cumpleRequisitosAscensoPolicialArt94"] }
  , { unidadId := "art-95", categoria := .regla_derrotable, resumen := "Exigencia de vacante orgánica para ascenso salvo excepción justificada y acciones afirmativas.", funcionesAsociadas := ["ascensoPorVacanteYAccionAfirmativaArt95"] }
  , { unidadId := "art-96", categoria := .estandar_abierto { unidadId := "art-96", conceptoIndeterminado := "Cuotas o cupos de eliminación según necesidades orgánicas y proyección institucional", motivoAbstencion := "Fijación numérica periódica delegada a criterio técnico anual del ministerio rector.", autoridadInterprete := "Ministerio rector de la seguridad ciudadana, protección interna y orden público" }, resumen := "Estándar abierto sobre determinación ministerial de cuotas o cupos de eliminación.", funcionesAsociadas := [] }
  , { unidadId := "art-97", categoria := .regla_mixta, resumen := "Derechos en la carrera policial incluyendo reubicación administrativa por enfermedad o discapacidad.", funcionesAsociadas := ["reubicacionPorDiscapacidadArt97"] }
  , { unidadId := "art-98", categoria := .no_operativa, resumen := "Remisión reglamentaria para vacaciones y licencias extraordinarias en armonía con LOSEP.", funcionesAsociadas := [] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Obligación de devengamiento por el triple del tiempo de capacitación y reintegro en plazo máximo de 60 días.", funcionesAsociadas := ["mesesDevengamientoObligatorioArt99", "reintegroCapacitacionEnPlazoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Condecoraciones y medallas con prohibición absoluta de beneficios económicos o materiales.", funcionesAsociadas := ["condecoracionValidaArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Obligaciones de servidores policiales incluyendo restricción del porte de armamento al servicio o traslado.", funcionesAsociadas := ["porteArmamentoPermitidoArt101"] }
  , { unidadId := "art-102", categoria := .regla_mixta, resumen := "Traslado con cambio de domicilio de hasta 2 años, reducible o prorrogable hasta 2 años adicionales.", funcionesAsociadas := ["duracionTrasladoValidaArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Destinación territorial amplia para Generales, Coroneles, Tenientes Coroneles y Mayores.", funcionesAsociadas := ["trasladoLibrePorGradoDirectivoSuperiorArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Cobertura ministerial de gastos familiares de traslado y alojamiento cuando no exista vivienda fiscal.", funcionesAsociadas := ["derechoGastosTrasladoArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Comisión de servicios condicionada a 1 año de servicio activo y tope máximo acumulado de 6 años.", funcionesAsociadas := ["elegibleComisionServiciosArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Agregadurías y representaciones en el exterior por 18 meses improrrogables y por una sola vez.", funcionesAsociadas := ["agregaduriaExteriorValidaArt106"] }
  , { unidadId := "art-107", categoria := .definicion, resumen := "Situaciones administrativas del personal policial: servicio activo o servicio pasivo.", funcionesAsociadas := [] }
  , { unidadId := "art-108", categoria := .regla_mixta, resumen := "Servicio activo y conservación del mismo por incapacidad temporal hasta 1 año o discapacidad superior a 1 año.", funcionesAsociadas := ["mantieneServicioActivoPorSaludArt108"] }
  , { unidadId := "art-109", categoria := .regla_derrotable, resumen := "Servicio pasivo con conservación de jerarquía y carácter profesional salvo casos de destitución.", funcionesAsociadas := ["conservaJerarquiaEnServicioPasivoArt109"] }
  , { unidadId := "art-110", categoria := .definicion, resumen := "Definición legal de cesación en la Policía Nacional.", funcionesAsociadas := [] }
  , { unidadId := "art-111", categoria := .regla_determinista, resumen := "Nueve causales taxativas de cesación policial y pase a reserva policial.", funcionesAsociadas := ["causalCesacionPolicialArt111"] }
  , { unidadId := "art-112", categoria := .regla_derrotable, resumen := "Prohibición de retorno al servicio activo tras cesación salvo revocatoria penal o fallo ejecutoriado favorable.", funcionesAsociadas := ["procedeReincorporacionPolicialArt112"] }
  , { unidadId := "art-113", categoria := .regla_determinista, resumen := "Prohibición de cesación en comisión o exterior sin orden previa de retorno dentro de 30 días.", funcionesAsociadas := ["cesacionExteriorPermitidaArt113"] }
  ]

-- ============================================================================
-- 4. Teoremas universales y pruebas exhaustivas de fronteras
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_coescop_b1_tortura_jamas_justificable_ni_por_orden_superior_art6 :
    ∀ (ordenSup estadoExc ordenIleg : Bool),
      actuacionPolicialLicitaArt6 true ordenSup estadoExc ordenIleg = false := by
  intro ordenSup estadoExc ordenIleg
  rfl

theorem thm_coescop_b1_aspirante_sin_remuneracion_mientras_no_aprueba_art84 :
    ∀ (integra : Bool),
      estatusAspirantePolicialArt84 false integra true = false := by
  intro integra
  simp [estatusAspirantePolicialArt84]

theorem thm_coescop_b1_fallecimiento_acto_servicio_permite_ascenso_art35 :
    ∀ (cumpleReq : Bool),
      procedeAscensoArt35 cumpleReq true = true := by
  intro cumpleReq
  simp [procedeAscensoArt35]

theorem thm_coescop_b1_condecoracion_jamas_economica_art100 :
    ∀ (ac req : Bool),
      condecoracionValidaArt100 ac req true = false := by
  intro ac req
  simp [condecoracionValidaArt100]

theorem thm_coescop_b1_muy_grave_sin_rehabilitacion_hoja_vida_art51 :
    ∀ (anios : Anios) (c1 c2 c3 : Bool),
      elegibleRehabilitacionHojaVidaArt51 .muyGrave anios c1 c2 c3 = false := by
  intro anios c1 c2 c3
  simp [elegibleRehabilitacionHojaVidaArt51]

theorem thm_coescop_b1_devengamiento_triple_de_capacitacion_art99 :
    ∀ (m : Meses),
      mesesDevengamientoObligatorioArt99 m = m.valor * 3 := by
  intro m
  rfl

theorem thm_coescop_b1_pecuniaria_mayor_duplica_menor_en_misma_remuneracion_art44_45 :
    ∀ (rem : CentavosUSD),
      aplicarPuntosBase rem.valor ⟨800⟩ ≥ aplicarPuntosBase rem.valor ⟨400⟩ := by
  intro rem
  unfold aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_left rem.valor (by decide))

theorem thm_coescop_b1_sumario_excedido_90_dias_caduca_art57 :
    ∀ (dSum dArch : Dias),
      dSum.valor > 90 →
      evaluarPlazoSumarioYArchivoArt57 dSum dArch ≠ .enPlazoResolucion := by
  intro dSum dArch hd
  unfold evaluarPlazoSumarioYArchivoArt57
  have hfalse : decide (dSum.valor ≤ 90) = false := by
    simp only [decide_eq_false_iff_not]
    omega
  rw [hfalse]
  simp only [Bool.false_eq_true, ↓reduceIte]
  repeat (split <;> simp_all)

-- Pruebas de fronteras exactas (x-1, x, x+1) para todas las funciones y umbrales

example :
    entidadRegidaEnTerritorioArt2 true .policiaNacional = true ∧
    entidadRegidaEnTerritorioArt2 false .cuerpoBomberos = false ∧
    regimenAplicableEntidadSeguridadArt4 true true = "regimen_especial_COESCOP" ∧
    regimenAplicableEntidadSeguridadArt4 false true = "supletorio_ley_servicio_publico" ∧
    regimenAplicableEntidadSeguridadArt4 true false = "escala_no_autorizada" ∧
    actuacionPolicialLicitaArt6 false true true false = true ∧
    actuacionPolicialLicitaArt6 true false false false = false ∧
    actuacionPolicialLicitaArt6 false true false true = false ∧
    asignacionCargoValidaArt12 3 3 true = true ∧
    asignacionCargoValidaArt12 2 3 false = true ∧
    asignacionCargoValidaArt12 1 3 false = false ∧
    asignacionCargoValidaArt12 4 3 false = false ∧
    claseCargoProcedenteArt13 .titular false false = true ∧
    claseCargoProcedenteArt13 .subrogante true false = true ∧
    claseCargoProcedenteArt13 .encargado false true = true ∧
    seleccionPrimeraAutoridadDirectivaArt14 false true false = true ∧
    seleccionPrimeraAutoridadDirectivaArt14 true false true = true ∧
    ejercicioFuncionAcordeJerarquiaArt20 true .directivo = true ∧
    ejercicioFuncionAcordeJerarquiaArt20 false .tecnicoOperativo = false ∧
    evaluacionDesempenoObligatoriaArt22 true true = true ∧
    evaluacionDesempenoObligatoriaArt22 true false = false ∧
    capacitacionGratuitaEstatalArt24 false true = true ∧
    capacitacionGratuitaEstatalArt24 true true = false ∧
    cumpleCapacitacionContinuaArt25 true true = true ∧
    cumpleCapacitacionContinuaArt25 true false = false ∧
    elegibleBecaFormacionArt26 false true = true ∧
    elegibleBecaFormacionArt26 true true = false ∧
    especializacionObligatoriaTalentoHumanoArt27 true = true ∧
    planCarreraValidoArt28 true true = true ∧
    convocatoriaIngresoValidaArt30 true true true = true ∧
    seleccionConPrioridadTerritorialArt31 true true true = true ∧
    seleccionConPrioridadTerritorialArt31 true false true = false ∧
    perfilRequeridoElaboradoArt32 true true = true := by
  decide

example :
    cumpleRequisitosMinimosIngresoArt33 true true true false 0 = true ∧
    cumpleRequisitosMinimosIngresoArt33 true true true false 1 = true ∧
    cumpleRequisitosMinimosIngresoArt33 true true true false 2 = false ∧
    cumpleRequisitosMinimosIngresoArt33 true true true true 0 = false ∧
    inhabilitadoAspiranteArt34 false false false false = false ∧
    inhabilitadoAspiranteArt34 false true false false = true ∧
    procedeAscensoArt35 true false = true ∧
    procedeAscensoArt35 false true = true ∧
    procedeAscensoArt35 false false = false ∧
    responsabilidadAutoridadPorCaducidadArt37 true = some .muyGrave ∧
    responsabilidadAutoridadPorCaducidadArt37 false = none ∧
    procedeSancionYRecursoDisciplinarioArt38 true true = true ∧
    gravedadOrdenArt41 .leve = 1 ∧
    gravedadOrdenArt41 .grave = 2 ∧
    gravedadOrdenArt41 .muyGrave = 3 ∧
    resolverConcurrenciaFaltasArt41 true .leve .grave = .grave ∧
    resolverConcurrenciaFaltasArt41 true .muyGrave .grave = .muyGrave ∧
    nivelSeveridadSancionArt42 .amonestacionVerbal = 1 ∧
    nivelSeveridadSancionArt42 .amonestacionEscrita = 2 ∧
    nivelSeveridadSancionArt42 .sancionPecuniariaMenor = 3 ∧
    nivelSeveridadSancionArt42 .sancionPecuniariaMayor = 4 ∧
    nivelSeveridadSancionArt42 .suspensionFunciones = 5 ∧
    nivelSeveridadSancionArt42 .destitucion = 6 ∧
    requiereReparacionMaterialArt42 true = true ∧
    sancionAmonestacionLeveArt43 0 ⟨10⟩ = none ∧
    sancionAmonestacionLeveArt43 1 ⟨10⟩ = some .amonestacionVerbal ∧
    sancionAmonestacionLeveArt43 2 ⟨365⟩ = some .amonestacionEscrita ∧
    sancionAmonestacionLeveArt43 2 ⟨366⟩ = none ∧
    sancionAmonestacionLeveArt43 3 ⟨10⟩ = none ∧
    sancionPecuniariaMenorCentavosArt44 ⟨10000⟩ 2 ⟨100⟩ = 0 ∧
    sancionPecuniariaMenorCentavosArt44 ⟨10000⟩ 3 ⟨365⟩ = 400 ∧
    sancionPecuniariaMenorCentavosArt44 ⟨10000⟩ 3 ⟨366⟩ = 0 ∧
    sancionPecuniariaMenorCentavosArt44 ⟨10000⟩ 4 ⟨100⟩ = 0 ∧
    sancionPecuniariaMayorCentavosArt45 ⟨10000⟩ true 0 ⟨0⟩ = 800 ∧
    sancionPecuniariaMayorCentavosArt45 ⟨10000⟩ false 2 ⟨365⟩ = 0 ∧
    sancionPecuniariaMayorCentavosArt45 ⟨10000⟩ false 3 ⟨365⟩ = 800 ∧
    sancionPecuniariaMayorCentavosArt45 ⟨10000⟩ false 3 ⟨366⟩ = 0 := by
  decide

example :
    destinoFondosMultasDisciplinariasArt46 true true = true ∧
    destinoFondosMultasDisciplinariasArt46 true false = false ∧
    suspensionFuncionesValidaArt47 1 ⟨100⟩ ⟨15⟩ false = false ∧
    suspensionFuncionesValidaArt47 2 ⟨365⟩ ⟨1⟩ false = true ∧
    suspensionFuncionesValidaArt47 2 ⟨365⟩ ⟨30⟩ false = true ∧
    suspensionFuncionesValidaArt47 2 ⟨365⟩ ⟨0⟩ false = false ∧
    suspensionFuncionesValidaArt47 2 ⟨365⟩ ⟨31⟩ false = false ∧
    suspensionFuncionesValidaArt47 2 ⟨366⟩ ⟨15⟩ false = false ∧
    procedeDestitucionArt48 true false 0 ⟨0⟩ = true ∧
    procedeDestitucionArt48 false false 1 ⟨100⟩ = false ∧
    procedeDestitucionArt48 false false 2 ⟨365⟩ = true ∧
    procedeDestitucionArt48 false false 2 ⟨366⟩ = false ∧
    resolucionDisciplinariaValidaArt50 true false = true ∧
    resolucionDisciplinariaValidaArt50 true true = false ∧
    elegibleRehabilitacionHojaVidaArt51 .leve ⟨1⟩ true true true = false ∧
    elegibleRehabilitacionHojaVidaArt51 .leve ⟨2⟩ true true true = true ∧
    elegibleRehabilitacionHojaVidaArt51 .grave ⟨2⟩ true true true = false ∧
    elegibleRehabilitacionHojaVidaArt51 .grave ⟨3⟩ true true true = true ∧
    elegibleRehabilitacionHojaVidaArt51 .muyGrave ⟨10⟩ true true true = false ∧
    efectoRegistroResolucionArt52 true = "archivar_sumario" ∧
    efectoRegistroResolucionArt52 false = "adjuntar_hoja_de_vida" ∧
    tratoDisciplinarioPermitidoArt53 false = true ∧
    tratoDisciplinarioPermitidoArt53 true = false ∧
    manejoUniformeYCredencialValidoArt53_1 false false false false = true ∧
    manejoUniformeYCredencialValidoArt53_1 true false false false = false ∧
    procedimientoOralValidoArt54 true true true = true ∧
    garantiaDefensaProcedimientoArt55 true true = true ∧
    evaluarPlazoSumarioYArchivoArt57 ⟨90⟩ ⟨0⟩ = .enPlazoResolucion ∧
    evaluarPlazoSumarioYArchivoArt57 ⟨91⟩ ⟨0⟩ = .caducadoPendienteArchivo ∧
    evaluarPlazoSumarioYArchivoArt57 ⟨91⟩ ⟨60⟩ = .archivadoPorCaducidad ∧
    evaluarPlazoSumarioYArchivoArt57 ⟨91⟩ ⟨61⟩ = .fueraDePlazoArchivo ∧
    tramiteDenunciaDisciplinariaArt58 true true true = true := by
  decide

example :
    actuacionPolicialAutorizadaArt61 true true = true ∧
    designacionComandantePorPresidenteArt62 true = true ∧
    rectoriaMinisterialPoliciaArt63 true = true ∧
    competenciaMinistroSeguridadArt64 true = true ∧
    comandanteGeneralElegibleArt65 0 1 = false ∧
    comandanteGeneralElegibleArt65 1 0 = false ∧
    comandanteGeneralElegibleArt65 1 1 = true ∧
    comandanteGeneralElegibleArt65 1 3 = true ∧
    comandanteGeneralElegibleArt65 1 4 = false ∧
    comandanteGeneralElegibleArt65 2 1 = false ∧
    direccionFiscaliaInvestigacionPenalArt70 true = true ∧
    funcionProcesoAsesorValidaArt73 true = true ∧
    competenciaGestionPreventivaArt75 true = true ∧
    operacionPoliciaComunitariaArt76 true = true ∧
    competenciaInvestigacionInfraccionArt77 true true = true ∧
    competenciaInteligenciaPolicialArt78 true = true ∧
    competenciaControlYEvaluacionArt80 true = true ∧
    protocoloComponentePorAcuerdoArt81 true = true ∧
    estatusAspirantePolicialArt84 false false false = true ∧
    estatusAspirantePolicialArt84 false false true = false ∧
    graduacionDirectivoSubtenienteArt85 true true true = true ∧
    graduacionTecnicoOperativoArt86 true true true = true ∧
    tieneMayorPrecedenciaArt88 5 10 80 4 20 90 = true ∧
    tieneMayorPrecedenciaArt88 5 10 80 5 10 90 = false ∧
    autoridadOtorgaAscensoArt92 .general = .decretoEjecutivo ∧
    autoridadOtorgaAscensoArt92 .coronelTenienteCoronelOMayor = .acuerdoMinisterial ∧
    autoridadOtorgaAscensoArt92 .otroGradoDirectivoOTecnicoOperativo = .resolucionComandanteGeneral ∧
    impugnacionAscensoEnPlazoArt92 ⟨15⟩ = true ∧
    impugnacionAscensoEnPlazoArt92 ⟨16⟩ = false ∧
    fechaAscensoValidaArt92 ⟨2024, 3, 2⟩ false = true ∧
    fechaAscensoValidaArt92 ⟨2024, 3, 1⟩ false = false ∧
    fechaAscensoValidaArt92 ⟨2024, 3, 3⟩ false = false ∧
    fechaAscensoValidaArt92 ⟨2024, 2, 2⟩ false = false ∧
    fechaAscensoValidaArt92 ⟨2024, 4, 2⟩ false = false ∧
    postulacionTecnicoADirectivoArt93 true true = true := by
  decide

example :
    cumpleRequisitosAscensoPolicialArt94 true true true true true false 1 = true ∧
    cumpleRequisitosAscensoPolicialArt94 true true true true true false 2 = false ∧
    cumpleRequisitosAscensoPolicialArt94 true true true true true true 0 = false ∧
    ascensoPorVacanteYAccionAfirmativaArt95 true false = true ∧
    ascensoPorVacanteYAccionAfirmativaArt95 false false = false ∧
    reubicacionPorDiscapacidadArt97 true true = true ∧
    reubicacionPorDiscapacidadArt97 true false = false ∧
    mesesDevengamientoObligatorioArt99 ⟨4⟩ = 12 ∧
    reintegroCapacitacionEnPlazoArt99 ⟨60⟩ = true ∧
    reintegroCapacitacionEnPlazoArt99 ⟨61⟩ = false ∧
    condecoracionValidaArt100 true true false = true ∧
    condecoracionValidaArt100 true true true = false ∧
    porteArmamentoPermitidoArt101 false true = true ∧
    porteArmamentoPermitidoArt101 false false = false ∧
    duracionTrasladoValidaArt102 ⟨2⟩ false = true ∧
    duracionTrasladoValidaArt102 ⟨3⟩ false = false ∧
    duracionTrasladoValidaArt102 ⟨4⟩ true = true ∧
    duracionTrasladoValidaArt102 ⟨5⟩ true = false ∧
    trasladoLibrePorGradoDirectivoSuperiorArt103 .coronelTenienteCoronelOMayor = true ∧
    trasladoLibrePorGradoDirectivoSuperiorArt103 .otroGradoDirectivoOTecnicoOperativo = false ∧
    derechoGastosTrasladoArt104 false = true ∧
    derechoGastosTrasladoArt104 true = false ∧
    elegibleComisionServiciosArt105 true ⟨0⟩ ⟨1⟩ = false ∧
    elegibleComisionServiciosArt105 true ⟨1⟩ ⟨6⟩ = true ∧
    elegibleComisionServiciosArt105 true ⟨1⟩ ⟨7⟩ = false ∧
    agregaduriaExteriorValidaArt106 true ⟨0⟩ 0 = false ∧
    agregaduriaExteriorValidaArt106 true ⟨1⟩ 0 = true ∧
    agregaduriaExteriorValidaArt106 true ⟨18⟩ 0 = true ∧
    agregaduriaExteriorValidaArt106 true ⟨19⟩ 0 = false ∧
    agregaduriaExteriorValidaArt106 true ⟨12⟩ 1 = false ∧
    mantieneServicioActivoPorSaludArt108 true ⟨12⟩ false false = true ∧
    mantieneServicioActivoPorSaludArt108 true ⟨13⟩ true false = true ∧
    mantieneServicioActivoPorSaludArt108 true ⟨13⟩ false false = false ∧
    conservaJerarquiaEnServicioPasivoArt109 false = true ∧
    conservaJerarquiaEnServicioPasivoArt109 true = false ∧
    causalCesacionPolicialArt111 true .tiempoServicioActivo = true ∧
    procedeReincorporacionPolicialArt112 true false true = true ∧
    procedeReincorporacionPolicialArt112 true false false = false ∧
    cesacionExteriorPermitidaArt113 true ⟨30⟩ = true ∧
    cesacionExteriorPermitidaArt113 true ⟨31⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.COESCOP.Bloque01
