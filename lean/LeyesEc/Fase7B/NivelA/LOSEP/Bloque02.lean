import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOSEP.Bloque02

Formalización granular en Lean 4.36.0 puro (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) del Bloque 02 de la **Ley Orgánica del Servicio Público (LOSEP)**
(`ley-organica-del-servicio-publico`, Peldaño 3 del Art. 425 CRE, 105 unidades: Arts. 65 a 136,
Disposiciones Generales 1.ª–22.ª y Disposiciones Transitorias 1.ª–16.ª).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura: 105/105 unidades del bloque (`art-65` .. `disposicion-transitoria-decima-sexta`), 0 `.pendiente_granular`.
- Notas de fidelidad normativa:
  - Art. 73–74 fijan devengación por el triple (`3x`) del tiempo de formación/capacitación y reintegro
    dentro de `60` días.
  - Art. 78–80 regulan la escala de evaluación del desempeño (`8` días notificación y recalificación,
    tribunal de `3` NJS, reevaluación a los `3` meses por calificación `Regular`).
  - Art. 81 fija tope de carrera a los `65` años y retiro obligatorio a los `70` años (con excepción IES).
  - Art. 90–91 fijan término de `90` días para demandar y caducidad de derechos.
  - Art. 96–99 regulan RMU (`1/12`), décimo tercero (hasta `20` de diciembre), décimo cuarto (`1` SBU,
    `15` de abril Costa/Insular y `15` de agosto Sierra/Amazonía) y fondos de reserva desde el `2.º` año.
  - Art. 114 fija topes de `60` horas extraordinarias y `60` suplementarias al mes (máx. `4` h/día),
    con recargos de `25 %`, `60 %` y `100 %` (`25 %` si integra jornada ordinaria de `5` días).
  - Art. 129 fija estímulo de jubilación de `5` SBU por año desde el `5.º` año con tope de `150` SBU.
  - Anomalías reales detectadas en el texto oficial: (a) Art. 81 y DG 12.ª remiten a la "Disposición
    General Primera" para la compensación por retiro, pero `disposicion-general-primera` versa sobre
    traslado de feriados; (b) DG 11.ª destina las multas a la cuenta única institucional para
    capacitación, en tensión con el Art. 43 innumerado 1.
-/

namespace LeyesEc.Fase7B.NivelA.LOSEP.Bloque02

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo exacto del bloque (105/105 unidades)
-- ============================================================================

def slugNorma : String := "ley-organica-del-servicio-publico"
def codigoPadre : String := "LOSEP"
def bloqueId : String := "Bloque02"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-65", "art-66", "art-67", "art-68", "art-69", "art-71", "art-72", "art-73", "art-74"
  , "art-75", "art-76", "art-77", "art-78", "art-79", "art-80", "art-81", "art-82", "art-83"
  , "art-84", "art-85", "art-86", "art-87", "art-88", "art-89", "art-90", "art-91", "art-93"
  , "art-94", "art-95", "art-96", "art-97", "art-98", "art-99", "art-100", "art-101", "art-102"
  , "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109", "art-110"
  , "art-111", "art-112", "art-114", "art-115", "art-116", "art-117", "art-118", "art-119"
  , "art-120", "art-121", "art-122", "art-123", "art-124", "art-125", "art-126", "art-127"
  , "art-128", "art-129", "art-130", "art-131", "art-132", "art-134", "art-136"
  , "disposicion-general-primera", "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta", "disposicion-general-sexta"
  , "disposicion-general-septima", "disposicion-general-octava", "disposicion-general-novena"
  , "disposicion-general-decima", "disposicion-general-decima-primera"
  , "disposicion-general-decima-segunda", "disposicion-general-decima-tercera"
  , "disposicion-general-decima-cuarta", "disposicion-general-decima-quinta"
  , "disposicion-general-decima-sexta", "disposicion-general-decima-septima"
  , "disposicion-general-decima-octava", "disposicion-general-decima-novena"
  , "disposicion-general-vigesima", "disposicion-general-vigesima-primera"
  , "disposicion-general-vigesima-segunda", "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda", "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta", "disposicion-transitoria-quinta"
  , "disposicion-transitoria-sexta", "disposicion-transitoria-septima"
  , "disposicion-transitoria-octava", "disposicion-transitoria-novena"
  , "disposicion-transitoria-decima", "disposicion-transitoria-decima-primera"
  , "disposicion-transitoria-duodecima", "disposicion-transitoria-decima-tercera"
  , "disposicion-transitoria-decima-cuarta", "disposicion-transitoria-decima-quinta"
  , "disposicion-transitoria-decima-sexta"
  ]

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Arts. 69, 76, 82, 103: Estructuras conceptuales de subsistemas y carrera. -/
structure DefinicionFormacionArt69 where
  nivelSuperiorODesarrollo : Bool
  alineadaPlanNacionalDesarrollo : Bool
  deriving DecidableEq, Repr, BEq

structure DefinicionEvaluacionDesempenoArt76 where
  parametrosObjetivos : Bool
  indicadoresCuantitativosYCualitativos : Bool
  deriving DecidableEq, Repr, BEq

structure DefinicionCarreraPublicaArt82 where
  basadaEnMeritos : Bool
  garantizaEstabilidadYPromocion : Bool
  deriving DecidableEq, Repr, BEq

structure DefinicionRegimenRemuneracionesArt103 where
  politicasNormasYMetodos : Bool
  racionalizaYDeterminaRMU : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 78 y Art. 80: Escala de calificaciones y efectos jurídicos. -/
inductive CalificacionDesempenoArt78 where
  | excelente
  | muyBueno
  | satisfactorio
  | regular
  | insuficiente
  deriving DecidableEq, Repr, BEq

inductive EfectoEvaluacionArt80 where
  | elegibleAscensoYEstimulo
  | reevaluarEnTresMeses
  | destitucionPrevioSumario
  deriving DecidableEq, Repr, BEq

/-- Art. 79: Finalidades legales de la evaluación del desempeño. -/
inductive FinalidadEvaluacionArt79 where
  | ascensoOCesacion
  | estimulosBecasYCapacitacion
  deriving DecidableEq, Repr, BEq

/-- Art. 81: Estado de carrera y jubilación según edad. -/
inductive EstadoEdadCarreraArt81 where
  | carreraActivaConAscenso
  | topeCarreraSinAscenso
  | retiroObligatorio
  | permanenciaExcepcionalIES
  deriving DecidableEq, Repr, BEq

/-- Art. 83: Categorías de puestos en relación con la carrera del servicio público. -/
inductive PuestoRegimenArt83 where
  | carreraAdministrativaOrdinaria
  | direccionPoliticaLitA
  | periodoFijoLitB
  | eleccionPopularLitC
  | carreraJudicialFiscalOJurisdiccionalLitD
  | electoralOConstitucionalLitEF
  | fuerzaPublicaLitG
  | libreNombramientoOProvisionalLitH
  | servicioExteriorLitI
  | cuerpoColegiadoLitJ
  | empresaPublicaLOEPLitK
  | docenteOInvestigadorLOESOLOSEILitLM
  | seguridadComplementariaLitN
  deriving DecidableEq, Repr, BEq

/-- Art. 96: Conceptos de ingreso respecto a su inclusión en la RMU. -/
inductive ConceptoIngresoArt96 where
  | remuneracionBasePresupuestada
  | decimoTercerSueldo
  | decimoCuartoSueldo
  | viaticoDietaOExtraordinaria
  | fondoDeReserva
  | subrogacionOEncargo
  | honorariosCapacitacion
  | remuneracionVariableEficiencia
  | gastosResidenciaOBonificacionGeografica
  deriving DecidableEq, Repr, BEq

/-- Art. 98: Región para fecha tope de pago acumulado del décimo cuarto sueldo. -/
inductive RegionEcuadorArt98 where
  | costaOInsular
  | sierraOAmazonia
  deriving DecidableEq, Repr, BEq

/-- Art. 106 y Art. 107: Modalidad de pago y categoría del servidor para fecha de inicio. -/
inductive PeriodicidadPagoArt106 where
  | mensualidadVencida
  | quincenaVencida
  | anticipadaNoPrevista
  deriving DecidableEq, Repr, BEq

inductive CategoriaInicioPagoArt107 where
  | generalPrimerDiaHabilMes
  | generalDiaPosteriorMes
  | nivelJerarquicoSuperior
  | servicioExterior
  deriving DecidableEq, Repr, BEq

/-- Art. 114: Modalidad de jornada adicional. -/
inductive TipoHoraAdicionalArt114 where
  | suplementaria
  | extraordinariaNocturnaOFeriado
  | finDeSemanaODescansoFueraOrdinaria
  | finDeSemanaEnJornadaOrdinaria5Dias
  deriving DecidableEq, Repr, BEq

/-- Art. 119: Consecuencia de accidente laboral o enfermedad profesional. -/
inductive ReglaIndemnizacionAccidenteArt119 where
  | incapacidadParcialCodigoTrabajoYIESS
  | fallecimientoOTotalPermanenteSupresionPuesto
  deriving DecidableEq, Repr, BEq

/-- Art. 131: Organismos de gestión, control y regulación de remuneraciones. -/
inductive OrganismoControlRemuneracionArt131 where
  | ministerioDelTrabajo
  | ministerioDeFinanzas
  | contraloriaGeneralDelEstado
  | consejoParticipacionCiudadanaYControlSocial
  deriving DecidableEq, Repr, BEq

/-- Disposición General Primera: Pares de días continuos de feriado y regla de traslado. -/
inductive ParFeriadoContinuoDG1 where
  | lunesYMartes
  | martesYMiercoles
  | miercolesYJueves
  | juevesYViernes
  | viernesYSabado
  | domingoYLunes
  deriving DecidableEq, Repr, BEq

inductive TrasladoFeriadoDG1 where
  | sinTraslado
  | miercolesPasaALunesAnterior
  | miercolesPasaAViernesSiguiente
  | sabadoPasaAJuevesAnterior
  | domingoPasaAMartesSiguiente
  deriving DecidableEq, Repr, BEq

/-- Disposición General Decimoctava: Definiciones legales de categorías de personal. -/
inductive CategoriaPersonalLOSEPDG18 where
  | dignatarioEleccionPopular
  | docenteEducacionPublica
  | funcionarioNJSLibreONomPeriodoFijo
  | miembroServicioActivoFuerzaPublica
  | servidorPublicoGeneral
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y reglas ejecutables por artículo y disposición
-- ============================================================================

-- Art. 65: Concurso objetivo de méritos y oposición (invalidez por injerencia subjetiva)
def procesoSeleccionValidoArt65
    (porConcurso parametrosObjetivos intervencionDiscrecionalAutoridad : Bool) : Bool :=
  porConcurso && parametrosObjetivos && !intervencionDiscrecionalAutoridad

-- Art. 66: Ejecución de concursos de vacantes por la UATH sin discriminación
def concursoVacanteValidoArt66 (ejecutadoPorUATH sinDiscriminacion : Bool) : Bool :=
  ejecutadoPorUATH && sinDiscriminacion

-- Art. 67: Designación al ganador con mejores puntajes conforme informe UATH
def designacionGanadorValidaArt67 (conformeInformeUATH obtuvoMejorPuntaje : Bool) : Bool :=
  conformeInformeUATH && obtuvoMejorPuntaje

-- Art. 68: Ascensos mediante concurso evaluando primordialmente eficiencia y años de servicio
def ascensoValidoArt68
    (medianteConcurso evaluoEficienciaYAnios cumpleRequisitosPuesto : Bool) : Bool :=
  medianteConcurso && evaluoEficienciaYAnios && cumpleRequisitosPuesto

-- Art. 72: Coordinación del Plan Nacional de Formación y Capacitación (autonomía GAD)
def regimenCoordinacionCapacitacionArt72 (esGAD : Bool) : String :=
  if esGAD then "ley_propia_gad" else "mdt_redes_y_uath"

-- Art. 73: Obligación de devengación por el triple (3x) del tiempo de formación/capacitación
def factorDevengacionCapacitacionArt73 : Nat := 3

def tiempoDevengacionCapacitacionArt73 (mesesCapacitacion : Meses) : Meses :=
  ⟨mesesCapacitacion.valor * factorDevengacionCapacitacionArt73⟩

-- Art. 74: Reintegro de inversión por cese a, d, f, i del Art. 47 o reprobación (máx. 60 días)
def plazoMaxReintegroCapacitacionArt74 : Dias := ⟨60⟩

def debeReintegrarCapacitacionArt74
    (inversionEstatal ceseLitADFIArt47 reproboEstudios : Bool) : Bool :=
  inversionEstatal && (ceseLitADFIArt47 || reproboEstudios)

def reintegroCapacitacionEnPlazoArt74 (diasDesdeExigibilidad : Dias) : Bool :=
  decide (diasDesdeExigibilidad.valor ≤ plazoMaxReintegroCapacitacionArt74.valor)

-- Art. 75: Honorarios por dictar capacitación fuera de jornada ordinaria
def procedeHonorariosCapacitacionArt75
    (requeridoPorConocimientos fueraHorarioJornada : Bool) : Bool :=
  requeridoPorConocimientos && fueraHorarioJornada

-- Art. 77: Evaluación del desempeño 1 vez al año (salvo calificación Regular)
def evaluacionesAnualesOrdinariasArt77 : Nat := 1

def frecuenciaEvaluacionArt77
    (evaluacionesEnAnio : Nat) (obtuvoRegular : Bool) : Bool :=
  if obtuvoRegular then evaluacionesEnAnio ≥ evaluacionesAnualesOrdinariasArt77 + 1
  else evaluacionesEnAnio == evaluacionesAnualesOrdinariasArt77

-- Art. 78: Notificación (8 días), recalificación (8 días) y tribunal de 3 NJS
def plazoNotificacionEvaluacionArt78 : Dias := ⟨8⟩
def plazoResolucionRecalificacionArt78 : Dias := ⟨8⟩
def integrantesTribunalRecalificacionArt78 : Nat := 3

def notificacionEvaluacionEnPlazoArt78 (diasNotif diasRecalif : Dias) : Bool :=
  diasNotif.valor ≤ plazoNotificacionEvaluacionArt78.valor &&
  diasRecalif.valor ≤ plazoResolucionRecalificacionArt78.valor

def tribunalRecalificacionValidoArt78
    (miembros sonNJS todosSinIntervencionPrevia : Bool) (totalMiembros : Nat) : Bool :=
  let _ := miembros
  sonNJS && todosSinIntervencionPrevia && totalMiembros == integrantesTribunalRecalificacionArt78

-- Art. 80: Efectos de la calificación de desempeño (reevaluación en 3 meses si Regular)
def mesesReevaluacionRegularArt80 : Meses := ⟨3⟩

def efectoCalificacionDesempenoArt80
    (calif : CalificacionDesempenoArt78)
    (segundaRegularConsecutiva : Bool)
    (mesesHastaReevaluacion : Meses) : EfectoEvaluacionArt80 :=
  match calif with
  | .insuficiente => .destitucionPrevioSumario
  | .regular =>
    if segundaRegularConsecutiva && mesesHastaReevaluacion.valor ≤ mesesReevaluacionRegularArt80.valor then
      .destitucionPrevioSumario
    else .reevaluarEnTresMeses
  | _ => .elegibleAscensoYEstimulo

-- Art. 81: Tope de carrera (65 años) y retiro obligatorio (70 años, excepción IES)
def edadTopeCarreraArt81 : Anios := ⟨65⟩
def edadRetiroObligatorioArt81 : Anios := ⟨70⟩

def evaluarEdadCarreraArt81
    (edad : Anios) (cumpleRequisitosJubilacion esDocenteIES : Bool) : EstadoEdadCarreraArt81 :=
  if edad.valor ≥ edadRetiroObligatorioArt81.valor && cumpleRequisitosJubilacion then
    if esDocenteIES then .permanenciaExcepcionalIES else .retiroObligatorio
  else if edad.valor ≥ edadTopeCarreraArt81.valor then .topeCarreraSinAscenso
  else .carreraActivaConAscenso

-- Art. 83: Exclusiones de la carrera del servicio público
def excluidoCarreraPublicaArt83 (puesto : PuestoRegimenArt83) : Bool :=
  match puesto with
  | .carreraAdministrativaOrdinaria => false
  | _ => true

def conservaCarreraAlOcuparPuestoExcluidoArt83
    (puesto : PuestoRegimenArt83) (porEncargoSubrogacionOProvisional : Bool) : Bool :=
  match puesto with
  | .carreraAdministrativaOrdinaria => true
  | .direccionPoliticaLitA => porEncargoSubrogacionOProvisional
  | .periodoFijoLitB => porEncargoSubrogacionOProvisional
  | _ => false

-- Art. 84: Régimen docente bajo Ley de Carrera Docente o LOES
def regimenDocenteAplicableArt84 (esEducacionSuperior : Bool) : String :=
  if esEducacionSuperior then "LOES" else "LeyCarreraDocenteYMagisterio"

-- Art. 85: Libre nombramiento y remoción en literales a) y h) del Art. 83
def remocionLibreValidaArt85 (puesto : PuestoRegimenArt83) : Bool :=
  match puesto with
  | .direccionPoliticaLitA => true
  | .libreNombramientoOProvisionalLitH => true
  | _ => false

-- Art. 86: Requisitos de ingreso a la carrera del servicio público
def cumpleIngresoCarreraArt86
    (cumpleRequisitosPuesto ganadorConcursoEnActa posesionadoEnCargo : Bool) : Bool :=
  cumpleRequisitosPuesto && ganadorConcursoEnActa && posesionadoEnCargo

-- Art. 87: Amparo de carrera y excepción de residentes no permanentes en Galápagos
def amparadoPorCarreraArt87
    (nombramientoPermanentePorConcurso posesionado enGalapagosSinResidenciaPermanente : Bool) : Bool :=
  nombramientoPermanentePorConcurso && posesionado && !enGalapagosSinResidenciaPermanente

-- Art. 88: Pérdida de calidad de servidor de carrera por cesación de funciones
def mantieneCalidadCarreraArt88 (eraDeCarrera cesoEnFunciones : Bool) : Bool :=
  eraDeCarrera && !cesoEnFunciones

-- Art. 89: Garantías adicionales de estabilidad y traslado preferente por supresión
def garantiaEstabilidadYPreferenciaArt89
    (esDeCarrera tieneSumarioConCausalLegal : Bool) (puestoSuprimido : Bool) : Bool :=
  if puestoSuprimido then esDeCarrera
  else esDeCarrera && !tieneSumarioConCausalLegal

-- Art. 90: Término de 90 días para demandar ante lo Contencioso Administrativo
def terminoAccionContenciosaArt90 : Dias := ⟨90⟩

def accionContenciosaEnTerminoArt90 (diasDesdeNotificacion : Dias) : Bool :=
  decide (diasDesdeNotificacion.valor ≤ terminoAccionContenciosaArt90.valor)

-- Art. 91: Caducidad de derechos a demandar en 90 días (salvo término especial)
def terminoCaducidadDerechosArt91 : Dias := ⟨90⟩

def derechoDemandarCaducadoArt91
    (diasDesdeExigibilidad : Dias) (tieneTerminoEspecial : Bool) : Bool :=
  if tieneTerminoEspecial then false
  else diasDesdeExigibilidad.valor > terminoCaducidadDerechosArt91.valor

-- Art. 93: Declaración judicial de prescripción o caducidad invocada como acción o excepción
def puedeDeclararPrescripcionOCaducidadArt93 (invocadaPorParte : Bool) : Bool :=
  invocadaPorParte

-- Art. 94: Aplicación obligatoria del Título VIII salvo régimen notarial del CJ
def aplicaRegimenRemuneracionesArt94 (esNotario : Bool) : Bool :=
  !esNotario

-- Art. 96: RMU (suma anual / 12) y exclusión de 9 conceptos complementarios
def mesesAnioRMUArt96 : Nat := 12

def calcularRMUArt96 (ingresosAnualesPresupuestados : CentavosUSD) : CentavosUSD :=
  ⟨ingresosAnualesPresupuestados.valor / mesesAnioRMUArt96⟩

def conceptoIncluidoEnRMUArt96 (c : ConceptoIngresoArt96) : Bool :=
  match c with
  | .remuneracionBasePresupuestada => true
  | _ => false

-- Art. 97: Décimo tercera remuneración (1/12 mensual, acumulada hasta 20 de diciembre)
def divisorDecimoTerceroArt97 : Nat := 12
def diaLimiteDecimoTerceroArt97 : Nat := 20
def mesLimiteDecimoTerceroArt97 : Nat := 12

def calcularDecimoTerceroMensualArt97 (remuneracionMensual : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionMensual.valor / divisorDecimoTerceroArt97⟩

def fechaTopeDecimoTerceroArt97 (anio : Nat) : FechaCalendario :=
  { anio := anio, mes := mesLimiteDecimoTerceroArt97, dia := diaLimiteDecimoTerceroArt97 }

-- Art. 98: Décimo cuarta remuneración (1 SBU, acumulada hasta 15-abr Costa/Insular o 15-ago Sierra/Amazonía)
def bonificacionDecimoCuartoSBUArt98 : SBU := ⟨1⟩
def diaLimiteDecimoCuartoArt98 : Nat := 15
def mesCostaInsularDecimoCuartoArt98 : Nat := 4
def mesSierraAmazoniaDecimoCuartoArt98 : Nat := 8

def calcularDecimoCuartoAnualCentavosArt98
    (sbuCentavos : CentavosUSD) (enGalapagos : Bool) (indiceIPCRegimenEspecialBps : PuntosBase) : CentavosUSD :=
  let base := bonificacionDecimoCuartoSBUArt98.cantidad * sbuCentavos.valor
  if enGalapagos then ⟨aplicarPuntosBase base indiceIPCRegimenEspecialBps⟩
  else ⟨base⟩

def fechaTopeDecimoCuartoArt98 (anio : Nat) (region : RegionEcuadorArt98) : FechaCalendario :=
  match region with
  | .costaOInsular => { anio := anio, mes := mesCostaInsularDecimoCuartoArt98, dia := diaLimiteDecimoCuartoArt98 }
  | .sierraOAmazonia => { anio := anio, mes := mesSierraAmazoniaDecimoCuartoArt98, dia := diaLimiteDecimoCuartoArt98 }

-- Art. 99: Fondos de reserva a partir del segundo año (1 RMU anual)
def anioInicioFondoReservaArt99 : Anios := ⟨2⟩

def tieneDerechoFondoReservaArt99 (anioServicio : Anios) : Bool :=
  decide (anioServicio.valor ≥ anioInicioFondoReservaArt99.valor)

-- Art. 100: Directores/administradores como mandatarios sin relación de dependencia laboral
def vinculoMandatarioNJSArt100 (esMiembroDirectorioOAdministrador : Bool) : Bool :=
  !esMiembroDirectorioOAdministrador

-- Art. 101: Modificaciones de grados RMU (puestos ocupados requieren informe MEF)
def modificacionEscalaValidaArt101
    (puestosOcupados resolucionMDT informeFavorableMEF vulneraDerechosAdquiridos : Bool) : Bool :=
  if vulneraDerechosAdquiridos then false
  else if puestosOcupados then resolucionMDT && informeFavorableMEF
  else resolucionMDT

-- Art. 102: Escalas FF.AA. y Policía dentro de piso y techo de escala del servicio público
def escalaFuerzasArmadasValidaArt102
    (pisoEscalaPublica techoEscalaPublica escalaPropuesta : CentavosUSD) : Bool :=
  decide (pisoEscalaPublica.valor ≤ escalaPropuesta.valor &&
          escalaPropuesta.valor ≤ techoEscalaPublica.valor)

-- Art. 105: Prohibición de fijar remuneración sin partida presupuestaria con fondos disponibles
def actoRemunerativoAplicableArt105 (existePartidaPresupuestaria disponibilidadEfectivaFondos : Bool) : Bool :=
  existePartidaPresupuestaria && disponibilidadEfectivaFondos

-- Art. 106: Pago por mensualidades o quincenas vencidas
def modalidadPagoValidaArt106 (p : PeriodicidadPagoArt106) : Bool :=
  match p with
  | .mensualidadVencida => true
  | .quincenaVencida => true
  | .anticipadaNoPrevista => false

-- Art. 107: Fecha de inicio del pago de remuneración según categoría
def inicioPagoRemuneracionArt107 (cat : CategoriaInicioPagoArt107) : String :=
  match cat with
  | .generalPrimerDiaHabilMes => "primer_dia_mes_registro"
  | .generalDiaPosteriorMes => "primer_dia_mes_siguiente"
  | .nivelJerarquicoSuperior => "dia_inicio_efectivo_funciones"
  | .servicioExterior => "dia_salida_o_ejercicio_en_destino"

-- Art. 108: Pago proporcional por entrada posterior al primer día hábil en puesto vacante
def pagoProporcionalVacanteArt108
    (rmuMensual : CentavosUSD) (diasTrabajados diasMes : Dias) : CentavosUSD :=
  if diasMes.valor == 0 then ⟨0⟩
  else ⟨(rmuMensual.valor * diasTrabajados.valor) / diasMes.valor⟩

-- Art. 109: Pago por fracción de mes con cargo a grupo de gastos de personal en honorarios
def pagoFraccionSinPartidaEspecificaArt109
    (fondosEnPartidaEspecifica fondosEnGrupoGastosPersonal : Bool) : Bool :=
  fondosEnPartidaEspecifica || fondosEnGrupoGastosPersonal

-- Art. 110: Fraccionamiento dentro de un mismo mes entre servidor cesante y entrante
def fraccionarRemuneracionMesArt110
    (rmuMensual : CentavosUSD) (diasCesante diasMes : Dias) : CentavosUSD × CentavosUSD :=
  if diasMes.valor == 0 then (⟨0⟩, ⟨0⟩)
  else
    let parteCesante := (rmuMensual.valor * diasCesante.valor) / diasMes.valor
    let parteEntrante := rmuMensual.valor - parteCesante
    (⟨parteCesante⟩, ⟨parteEntrante⟩)

-- Art. 112: Remuneración variable por eficiencia sujeta a certificación previa de calidad e indicadores MDT
def procedeRemuneracionVariableArt112
    (certificacionCalidadPrevia indicadoresAprobadosMDT : Bool) : Bool :=
  certificacionCalidadPrevia && indicadoresAprobadosMDT

-- Art. 114: Horas suplementarias (máx. 60/mes, 4/día, +25 %) y extraordinarias (máx. 60/mes, +60 %, fin semana +100 % o +25 %)
def maxHorasExtraordinariasArt114 : Horas := ⟨60⟩
def maxHorasSuplementariasArt114 : Horas := ⟨60⟩
def maxHorasSuplementariasDiariasArt114 : Horas := ⟨4⟩
def horaFinNocturnaArt114 : Horas := ⟨6⟩
def recargoSuplementariasBpsArt114 : PuntosBase := ⟨2500⟩
def recargoExtraordinariasBpsArt114 : PuntosBase := ⟨6000⟩
def recargoFeriadoDescansoBpsArt114 : PuntosBase := ⟨10000⟩
def recargoFinSemanaOrdinarioBpsArt114 : PuntosBase := ⟨2500⟩

def recargoHorasAdicionalesBpsArt114
    (esNivelJerarquicoSuperior : Bool) (tipo : TipoHoraAdicionalArt114) : PuntosBase :=
  if esNivelJerarquicoSuperior then ⟨0⟩
  else match tipo with
    | .suplementaria => recargoSuplementariasBpsArt114
    | .extraordinariaNocturnaOFeriado => recargoExtraordinariasBpsArt114
    | .finDeSemanaODescansoFueraOrdinaria => recargoFeriadoDescansoBpsArt114
    | .finDeSemanaEnJornadaOrdinaria5Dias => recargoFinSemanaOrdinarioBpsArt114

def horasAdicionalesEnTopeArt114
    (horasSuplMes horasSuplDia horasExtraMes : Horas) : Bool :=
  horasSuplMes.valor ≤ maxHorasSuplementariasArt114.valor &&
  horasSuplDia.valor ≤ maxHorasSuplementariasDiariasArt114.valor &&
  horasExtraMes.valor ≤ maxHorasExtraordinariasArt114.valor

def esHoraMadrugadaExtraordinariaArt114 (horaDelDia : Horas) : Bool :=
  decide (horaDelDia.valor < horaFinNocturnaArt114.valor)

-- Art. 115: Compensación especial para FF.AA., Policía y seguridad complementaria
def procedeCompensacionSeguridadArt115 (esFuerzaPublicaOSeguridadComplementaria : Bool) : Bool :=
  esFuerzaPublicaOSeguridadComplementaria

-- Art. 116: Prohibición de dádivas o pagos por deberes oficiales (4to consang. / 2do afin.)
def gradoConsanguinidadCohechoArt116 : Nat := 4
def gradoAfinidadCohechoArt116 : Nat := 2

def incurreEnCohechoDisciplinarioArt116
    (recibioPagoOVentajaDeParticular paraSiOConyuge : Bool)
    (gradoConsangBeneficiario gradoAfinBeneficiario : Nat) : Bool :=
  recibioPagoOVentajaDeParticular &&
  (paraSiOConyuge ||
   (gradoConsangBeneficiario > 0 && gradoConsangBeneficiario ≤ gradoConsanguinidadCohechoArt116) ||
   (gradoAfinBeneficiario > 0 && gradoAfinBeneficiario ≤ gradoAfinidadCohechoArt116))

-- Art. 117: Prohibición de doble remuneración o dietas (excepción capacitación fuera de jornada)
def puedePercibirSegundoIngresoArt117
    (esHonorarioCapacitacionOProgramas fueraJornadaOrdinaria disponibilidadPresupuestaria : Bool) : Bool :=
  esHonorarioCapacitacionOProgramas && fueraJornadaOrdinaria && disponibilidadPresupuestaria

-- Art. 118: Inembargabilidad salvo alimentos debidos por ley y prohibición de descuentos no autorizados
def embargoODescuentoValidoArt118 (esPorAlimentosDebidosPorLey autorizadoPorServidorOLey : Bool) : Bool :=
  esPorAlimentosDebidosPorLey || autorizadoPorServidorOLey

-- Art. 119: Regla de indemnización por accidente de trabajo / enfermedad profesional y presunción in itinere
def indemnizacionAccidenteLaboralArt119
    (enTrayectoDomicilioTrabajo fallecimientoOIncapacidadTotalPermanente : Bool) :
    Option ReglaIndemnizacionAccidenteArt119 :=
  if !enTrayectoDomicilioTrabajo then none
  else if fallecimientoOIncapacidadTotalPermanente then some .fallecimientoOTotalPermanenteSupresionPuesto
  else some .incapacidadParcialCodigoTrabajoYIESS

-- Art. 120: Garantía de no reducción de remuneración por clasificación de puesto
def proteccionRemuneracionPorClasificacionArt120 (rmuAnterior rmuNueva : CentavosUSD) : Bool :=
  decide (rmuNueva.valor ≥ rmuAnterior.valor)

-- Art. 121: Responsabilidad personal y pecuniaria por pagos en contravención de la Ley
def responsabilidadPagoIndebidoArt121 (actoEnContravencion : Bool) : Bool :=
  actoEnContravencion

-- Art. 124: Viático de vivienda por cambio de residencia a otra provincia (tope 3 SBU/mes)
def topeViaticoViviendaSBUArt124 : SBU := ⟨3⟩

def viaticoViviendaValidoArt124
    (domicilioEnOtraProvincia aprobadoSinExcepcion montoSolicitadoSBU : Nat) : Bool :=
  let _ := domicilioEnOtraProvincia
  aprobadoSinExcepcion > 0 && montoSolicitadoSBU ≤ topeViaticoViviendaSBUArt124.cantidad

-- Art. 125: Dietas para miembros de directorios/juntas que no perciban ingresos del Estado
def puedePercibirDietasArt125 (percibeOtrosIngresosEstado : Bool) : Bool :=
  !percibeOtrosIngresosEstado

-- Art. 126: Pago por subrogación (diferencia de RMU del puesto subrogado)
def diferenciaSubrogacionArt126 (rmuTitularSubrogante rmuPuestoSubrogado : CentavosUSD) : CentavosUSD :=
  ⟨rmuPuestoSubrogado.valor - rmuTitularSubrogante.valor⟩

-- Art. 127: Procedencia del pago por encargo de puesto directivo vacante
def procedePagoEncargoArt127 (puestoVacante ordenEscritaActoEjecutado : Bool) : Bool :=
  puestoVacante && ordenEscritaActoEjecutado

-- Art. 129: Estímulo de jubilación (5 SBU por año desde 5.º año, tope 150 SBU) y reingreso restringido
def sbuPorAnioJubilacionArt129 : SBU := ⟨5⟩
def anioInicioConteoJubilacionArt129 : Anios := ⟨5⟩
def topeJubilacionSBUArt129 : SBU := ⟨150⟩

def calculoEstimuloJubilacionSBUArt129
    (aniosServicio : Anios) (esFuerzaPublica yaRecibioBeneficio : Bool) : SBU :=
  if esFuerzaPublica || yaRecibioBeneficio then ⟨0⟩
  else if aniosServicio.valor < anioInicioConteoJubilacionArt129.valor then ⟨0⟩
  else
    let aniosComputables := aniosServicio.valor - (anioInicioConteoJubilacionArt129.valor - 1)
    ⟨min (sbuPorAnioJubilacionArt129.cantidad * aniosComputables) topeJubilacionSBUArt129.cantidad⟩

def puedeReingresarJubiladoArt129
    (libreNombramientoONJS docenciaOInvestigacion : Bool) : Bool :=
  libreNombramientoONJS || docenciaOInvestigacion

-- Art. 130: Certificación de calidad de servicio para remuneración variable
def habilitaRemuneracionVariableCertArt130
    (alineadoPND evaluacionUsuarios cumpleNormaMDT dentroVigenciaPND : Bool) : Bool :=
  alineadoPND && evaluacionUsuarios && cumpleNormaMDT && dentroVigenciaPND

-- Art. 132: Competencias del Ministerio de Finanzas (30 días para remitir directrices salariales)
def plazoDirectricesMEFArt132 : Dias := ⟨30⟩

def remisionDirectricesMEFEnPlazoArt132 (diasDesdeDirectricesPresupuestarias : Dias) : Bool :=
  decide (diasDesdeDirectricesPresupuestarias.valor ≤ plazoDirectricesMEFArt132.valor)

-- Art. 134: Sanción por comprometer recursos al margen de políticas del MDT
def sancionCompromisoIlegalFondosArt134 (alMargenPoliticasMDT : Bool) : Bool :=
  alMargenPoliticasMDT

-- Art. 136: Pensión vitalicia de sobrevivientes (cónyuge/conviviente, o hijos menores/discapacidad severa)
def beneficiarioPensionVitaliciaArt136
    (esConyugeOConviviente esHijoMenorOHijoDiscapacidadSevera existeConyuge : Bool) : Bool :=
  esConyugeOConviviente || (!existeConyuge && esHijoMenorOHijoDiscapacidadSevera)

-- Disposición General Primera: Reglas de traslado de días feriados continuos
def reglaTrasladoFeriadosConsecutivosDG1 (par : ParFeriadoContinuoDG1) : TrasladoFeriadoDG1 :=
  match par with
  | .lunesYMartes => .sinTraslado
  | .martesYMiercoles => .miercolesPasaALunesAnterior
  | .miercolesYJueves => .miercolesPasaAViernesSiguiente
  | .juevesYViernes => .sinTraslado
  | .viernesYSabado => .sabadoPasaAJuevesAnterior
  | .domingoYLunes => .domingoPasaAMartesSiguiente

-- Disposición General Segunda: Continuidad de servicios públicos básicos en días de descanso obligatorio
def servicioEsencialEnFeriadoDG2 (garantizaPersonalMinimo : Bool) : Bool :=
  garantizaPersonalMinimo

-- Disposición General Tercera: Compensación en industrias privadas no interrumpibles en feriado
def compensacionDescansoPrivadoDG3 (designaTiempoIgualDescanso pagaRecargoExtraordinario : Bool) : Bool :=
  designaTiempoIgualDescanso || pagaRecargoExtraordinario

-- Disposición General Cuarta: Expedición del cronograma de feriados al menos 1 vez al año
def frecuenciaMinCalendarioFeriadosDG4 : Nat := 1

def calendarioFeriadosAnualValidoDG4 (decretosEnElAnio : Nat) : Bool :=
  decide (decretosEnElAnio ≥ frecuenciaMinCalendarioFeriadosDG4)

-- Disposición General Quinta: Suspensión ejecutiva de jornada en día hábil con compensación
def suspensionJornadaDecretoDG5 (existeDecretoEjecutivo jornadaCompensable : Bool) : Bool :=
  existeDecretoEjecutivo && jornadaCompensable

-- Disposición General Sexta: Órgano de control ante incumplimiento de políticas técnicas
def organoControlIncumplimientoDG6 (esGAD : Bool) : String :=
  if esGAD then "ContraloriaGeneralDelEstado" else "AutoridadNominadoraYCGE"

-- Disposición General Séptima: Piso (≥ mínimo MDT) y techo (< RMU Presidente) de remuneraciones
def rmuDentroRangoLegalDG7
    (rmu rmuMinimaMDT rmuPresidente : CentavosUSD)
    (esExcepcionExteriorOInvitadoOCorporativa : Bool) : Bool :=
  if esExcepcionExteriorOInvitadoOCorporativa then rmu.valor ≥ rmuMinimaMDT.valor
  else rmu.valor ≥ rmuMinimaMDT.valor && rmu.valor < rmuPresidente.valor

-- Disposición General Octava: Gerentes y representantes de empresas públicas sin contratación colectiva
def regimenGerenteEmpresaPublicaDG8 (beneficioDeContratacionColectiva : Bool) : Bool :=
  !beneficioDeContratacionColectiva

-- Disposición General Novena: RMU de Galápagos ajustada por diferencia de IPC
def calcularRMUGalapagosDG9 (rmuContinental : CentavosUSD) (factorIPCBps : PuntosBase) : CentavosUSD :=
  ⟨aplicarPuntosBase rmuContinental.valor factorIPCBps⟩

-- Disposición General Décima: Intervención del MDT en UATH de la Función Ejecutiva
def procedeIntervencionUATHDG10 (esFuncionEjecutiva incumplioNormativa : Bool) : Bool :=
  esFuncionEjecutiva && incumplioNormativa

-- Disposición General Decimoprimera: Destino exclusivo de multas disciplinarias a capacitación institucional
def destinoFondosMultaInstitucionDG11 (depositadoCuentaUnica usadoSoloCapacitacion : Bool) : Bool :=
  depositadoCuentaUnica && usadoSoloCapacitacion

-- Disposición General Decimosegunda: Compensación por renuncia voluntaria desde 5.º año
def aniosMinCompensacionRenunciaDG12 : Anios := ⟨5⟩

def elegibleCompensacionRenunciaDG12
    (aniosServicioMismaInstitucion renunciaAceptada sumarioPendiente exoneradoSumario : Bool)
    (anios : Anios) : Bool :=
  let _ := aniosServicioMismaInstitucion
  renunciaAceptada && anios.valor ≥ aniosMinCompensacionRenunciaDG12.valor &&
  (!sumarioPendiente || exoneradoSumario)

def compensacionUnicaMayorDG12 (compDG12 compArt129 : CentavosUSD) : CentavosUSD :=
  ⟨max compDG12.valor compArt129.valor⟩

-- Disposición General Decimocuarta: Prohibición de rubros adicionales salvo 4 excepciones
def beneficioAdicionalPermitidoDG14 (esTransporteAlimentacionGuarderiaOUniformes : Bool) : Bool :=
  esTransporteAlimentacionGuarderiaOUniformes

-- Disposición General Decimoquinta: Prohibición absoluta de percibir utilidades en el sector público
def prohibidoPercibirUtilidadesDG15 (esServidorInstitucionArt3 : Bool) : Bool :=
  esServidorInstitucionArt3

-- Disposición General Decimosexta: Prohibición de intermediación laboral y tercerización
def prohibidaTercerizacionDG16 (esActividadPropiaOHabitual : Bool) : Bool :=
  esActividadPropiaOHabitual

-- Disposición General Decimoséptima: Responsabilidad por ingreso/ascenso sin concurso o mala ubicación
def responsabilidadIngresoSinConcursoDG17 (sinConcurso ubicacionGradoIncorrecta : Bool) : Bool :=
  sinConcurso || ubicacionGradoIncorrecta

-- Disposición General Decimonovena: Acompañamiento psicológico en procesos por acoso o agresión
def tieneAcompanamientoPsicologicoDG19 (enProcesoEsclarecimientoAcosoOAgresion : Bool) : Bool :=
  enProcesoEsclarecimientoAcosoOAgresion

-- Disposición General Vigésima: Patrocinio institucional salvo acción propia, flagrancia, prisión o llamamiento a juicio
def procedePatrocinioInstitucionalDG20
    (porEjercicioFunciones accionDePropiaInstitucion delitoFlagrante prisionOAutoLlamamientoJuicio : Bool) : Bool :=
  porEjercicioFunciones && !accionDePropiaInstitucion && !delitoFlagrante && !prisionOAutoLlamamientoJuicio

-- Disposición General Vigesimoprimera: Mantenimiento de pensiones vitalicias previas en valor nominal
def mantienePensionVitaliciaNominalDG21 (pensionAnteriorCentavos : CentavosUSD) : CentavosUSD :=
  pensionAnteriorCentavos

-- Disposición General Vigesimosegunda: Cambio administrativo nacional del Servicio de Vigilancia Aduanera
def cambioAdministrativoVigilanciaDG22 (esVigilanciaAduaneraOControl necesidadSeguridad : Bool) : Bool :=
  esVigilanciaAduaneraOControl && necesidadSeguridad

-- Disposiciones Transitorias 2.ª a 16.ª
def aniosMaxPlanHomologacionDT2 : Anios := ⟨2⟩
def planHomologacionEnPlazoDT2 (aniosPlan : Anios) : Bool :=
  decide (aniosPlan.valor ≤ aniosMaxPlanHomologacionDT2.valor)

def mantieneRMUSuperiorTransitoriaDT3
    (titularPuestoLegal libreNombramientoOContratoOcasional : Bool) : Bool :=
  titularPuestoLegal && !libreNombramientoOContratoOcasional

def aniosPlazoRegulacionComplementariosDT4 : Anios := ⟨1⟩
def acuerdoComplementariosEnPlazoDT4 (anios : Anios) : Bool :=
  decide (anios.valor ≤ aniosPlazoRegulacionComplementariosDT4.valor)

def normaProcesalAplicableDT5 (iniciadoAntesDeLOSEP : Bool) : String :=
  if iniciadoAntesDeLOSEP then "LOSCCA_2005" else "LOSEP_2010"

def reubicacionClasificacionValidaDT6 (reduceRemuneracion reconoceRetroactivo : Bool) : Bool :=
  !reduceRemuneracion && !reconoceRetroactivo

def aniosOcasionalExcepcionDT7 : Anios := ⟨4⟩
def aplicaExcepcionCuatroAniosDT7
    (aniosContratoOcasional : Anios) (puestoExcluidoCarrera aproboConcurso : Bool) : Bool :=
  !puestoExcluidoCarrera && aproboConcurso &&
  aniosContratoOcasional.valor > aniosOcasionalExcepcionDT7.valor

def diasPrimerInformeInclusionDT8 : Dias := ⟨180⟩
def metaInclusionAnualBpsDT8 (anio : Nat) (diasHastaInspeccion : Dias) : PuntosBase × Bool :=
  let cuotaBps : PuntosBase :=
    if anio ≥ 2013 then ⟨400⟩
    else if anio == 2012 then ⟨300⟩
    else if anio == 2011 then ⟨200⟩
    else if anio == 2010 then ⟨100⟩
    else ⟨0⟩
  (cuotaBps, decide (diasHastaInspeccion.valor ≤ diasPrimerInformeInclusionDT8.valor))

def diasHomologacionSaludDT9 : Dias := ⟨90⟩
def horasJornadaSaludDT9 : Horas := ⟨8⟩
def jornadaSaludReformadaDT9 (diasExpedicion : Dias) (horasContrato : Horas) : Bool :=
  diasExpedicion.valor ≤ diasHomologacionSaludDT9.valor &&
  horasContrato.valor == horasJornadaSaludDT9.valor

def aniosNormativaGADDT10 : Anios := ⟨1⟩
def fechaTopeEquiparacionGADDT10 : FechaCalendario := { anio := 2013, mes := 12, dia := 31 }
def equiparacionGADEnFechaDT10 (aniosNorma : Anios) (f : FechaCalendario) : Bool :=
  aniosNorma.valor ≤ aniosNormativaGADDT10.valor && fechaLe f fechaTopeEquiparacionGADDT10

def aniosServiciosContinuosDT11 : Anios := ⟨4⟩
def ganadorConcursoPorAntiguedadDT11
    (aniosContinuos : Anios) (alcanzoPuntajeMinimo : Bool) : Bool :=
  alcanzoPuntajeMinimo && aniosContinuos.valor ≥ aniosServiciosContinuosDT11.valor

def diasReformaReglamentoDT12 : Dias := ⟨90⟩
def reformaReglamentoEnPlazoDT12 (dias : Dias) : Bool :=
  decide (dias.valor ≤ diasReformaReglamentoDT12.valor)

def diasNormaTecnicaMDTDT13 : Dias := ⟨90⟩
def normaTecnicaMDTEnPlazoDT13 (dias : Dias) : Bool :=
  decide (dias.valor ≤ diasNormaTecnicaMDTDT13.valor)

def diasInicioConcursoOcasionalesDT14 : Dias := ⟨180⟩
def mesesOcasionalDT14 : Meses := ⟨12⟩
def sujetoAConcursoDT14
    (diasInicio : Dias) (mesesContrato : Meses) (esExcepcionLegal : Bool) : Bool :=
  !esExcepcionLegal &&
  diasInicio.valor ≤ diasInicioConcursoOcasionalesDT14.valor &&
  mesesContrato.valor > mesesOcasionalDT14.valor

def diasConclusionConcursoProvisionalDT15 : Dias := ⟨180⟩
def conclusionConcursoDT15EnPlazo (dias : Dias) : Bool :=
  decide (dias.valor ≤ diasConclusionConcursoProvisionalDT15.valor)

def diasIncorporacionPerfilesTecnicosDT16 : Dias := ⟨180⟩
def incorporacionPerfilesEnPlazoDT16 (dias : Dias) : Bool :=
  decide (dias.valor ≤ diasIncorporacionPerfilesTecnicosDT16.valor)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (105/105 unidades; 0 .pendiente_granular)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-65"
    , categoria := .regla_derrotable
    , resumen := "Ingreso por concurso de merecimientos y oposición con parámetros objetivos, acciones afirmativas y nulidad por injerencia discrecional."
    , funcionesAsociadas := ["procesoSeleccionValidoArt65"] }
  , { unidadId := "art-66"
    , categoria := .regla_determinista
    , resumen := "Concurso público de merecimientos y oposición para llenar vacantes ejecutado por la UATH sin discriminación."
    , funcionesAsociadas := ["concursoVacanteValidoArt66"] }
  , { unidadId := "art-67"
    , categoria := .regla_determinista
    , resumen := "Designación obligatoria de la persona ganadora del concurso conforme informe UATH y mejores puntajes."
    , funcionesAsociadas := ["designacionGanadorValidaArt67"] }
  , { unidadId := "art-68"
    , categoria := .regla_determinista
    , resumen := "Ascensos mediante concurso de méritos y oposición evaluando eficiencia, años de servicio y requisitos."
    , funcionesAsociadas := ["ascensoValidoArt68"] }
  , { unidadId := "art-69"
    , categoria := .definicion
    , resumen := "Definición del subsistema de formación y su alineación con el Plan Nacional de Desarrollo."
    , funcionesAsociadas := ["DefinicionFormacionArt69"] }
  , { unidadId := "art-71"
    , categoria := .no_operativa
    , resumen := "Mandato programático de garantía y financiamiento estatal de programas de capacitación continua."
    , funcionesAsociadas := [] }
  , { unidadId := "art-72"
    , categoria := .regla_determinista
    , resumen := "Coordinación desconcentrada del Plan Nacional de Capacitación por el MDT, con régimen propio para GADs."
    , funcionesAsociadas := ["regimenCoordinacionCapacitacionArt72"] }
  , { unidadId := "art-73"
    , categoria := .regla_determinista
    , resumen := "Obligación de transmitir y aplicar conocimientos por un lapso igual al triple del tiempo de capacitación."
    , funcionesAsociadas := ["tiempoDevengacionCapacitacionArt73"] }
  , { unidadId := "art-74"
    , categoria := .regla_derrotable
    , resumen := "Reintegro total o proporcional de inversión estatal en capacitación en plazo máximo de 60 días ante cese tasado o reprobación."
    , funcionesAsociadas := ["debeReintegrarCapacitacionArt74", "reintegroCapacitacionEnPlazoArt74"] }
  , { unidadId := "art-75"
    , categoria := .regla_determinista
    , resumen := "Derecho a honorarios para servidores que colaboren como instructores o facilitadores fuera de su jornada laboral."
    , funcionesAsociadas := ["procedeHonorariosCapacitacionArt75"] }
  , { unidadId := "art-76"
    , categoria := .definicion
    , resumen := "Definición del Subsistema de Evaluación del Desempeño basado en indicadores cuantitativos y cualitativos."
    , funcionesAsociadas := ["DefinicionEvaluacionDesempenoArt76"] }
  , { unidadId := "art-77"
    , categoria := .regla_derrotable
    , resumen := "Periodicidad anual ordinaria (1 vez al año) de la evaluación del desempeño, salvo reevaluación tras calificación Regular."
    , funcionesAsociadas := ["frecuenciaEvaluacionArt77"] }
  , { unidadId := "art-78"
    , categoria := .regla_determinista
    , resumen := "Escala de 5 calificaciones, notificación y recalificación en 8 días, y tribunal de 3 servidores NJS sin intervención previa."
    , funcionesAsociadas := ["notificacionEvaluacionEnPlazoArt78", "tribunalRecalificacionValidoArt78"] }
  , { unidadId := "art-79"
    , categoria := .definicion
    , resumen := "Finalidades jurídicas de la evaluación del desempeño: ascensos, cesación y estímulos."
    , funcionesAsociadas := ["FinalidadEvaluacionArt79"] }
  , { unidadId := "art-80"
    , categoria := .regla_determinista
    , resumen := "Destitución por calificación Insuficiente, reevaluación a los 3 meses por Regular y destitución ante segunda Regular."
    , funcionesAsociadas := ["efectoCalificacionDesempenoArt80"] }
  , { unidadId := "art-81"
    , categoria := .regla_derrotable
    , resumen := "Tope de carrera a los 65 años y retiro obligatorio a los 70 años cumpliendo requisitos de seguridad social, con excepción IES."
    , funcionesAsociadas := ["evaluarEdadCarreraArt81"] }
  , { unidadId := "art-82"
    , categoria := .definicion
    , resumen := "Definición conceptual de la carrera del servicio público fundada en el sistema de méritos."
    , funcionesAsociadas := ["DefinicionCarreraPublicaArt82"] }
  , { unidadId := "art-83"
    , categoria := .regla_derrotable
    , resumen := "Catálogo de exclusiones de la carrera pública y conservación condicional ante encargo, subrogación o nombramiento provisional."
    , funcionesAsociadas := ["excluidoCarreraPublicaArt83", "conservaCarreraAlOcuparPuestoExcluidoArt83"] }
  , { unidadId := "art-84"
    , categoria := .regla_determinista
    , resumen := "Sujeción del personal docente a la Ley de Carrera Docente y Escalafón del Magisterio o a la LOES en educación superior."
    , funcionesAsociadas := ["regimenDocenteAplicableArt84"] }
  , { unidadId := "art-85"
    , categoria := .regla_determinista
    , resumen := "Facultad de libre designación y remoción no sancionatoria en los puestos de los literales a) y h) del Art. 83."
    , funcionesAsociadas := ["remocionLibreValidaArt85"] }
  , { unidadId := "art-86"
    , categoria := .regla_determinista
    , resumen := "Requisitos acumulativos para ingresar a la carrera: perfil legal, ganador de concurso en acta y posesión del cargo."
    , funcionesAsociadas := ["cumpleIngresoCarreraArt86"] }
  , { unidadId := "art-87"
    , categoria := .regla_derrotable
    , resumen := "Amparo de la carrera por nombramiento permanente y excepción de nombramiento a período fijo para no residentes permanentes en Galápagos."
    , funcionesAsociadas := ["amparadoPorCarreraArt87"] }
  , { unidadId := "art-88"
    , categoria := .regla_determinista
    , resumen := "Pérdida de la calidad de servidora o servidor de carrera por cesación de funciones."
    , funcionesAsociadas := ["mantieneCalidadCarreraArt88"] }
  , { unidadId := "art-89"
    , categoria := .regla_determinista
    , resumen := "Garantías de estabilidad en el puesto y derecho preferente de traslado ante supresión de partida."
    , funcionesAsociadas := ["garantiaEstabilidadYPreferenciaArt89"] }
  , { unidadId := "art-90"
    , categoria := .regla_determinista
    , resumen := "Derecho de acción ante la Sala Distrital de lo Contencioso Administrativo en el término de 90 días desde la notificación."
    , funcionesAsociadas := ["accionContenciosaEnTerminoArt90"] }
  , { unidadId := "art-91"
    , categoria := .regla_derrotable
    , resumen := "Caducidad de derechos a demandar en el término de 90 días desde que pudieron hacerse efectivos, salvo término especial."
    , funcionesAsociadas := ["derechoDemandarCaducadoArt91"] }
  , { unidadId := "art-93"
    , categoria := .regla_determinista
    , resumen := "Declaración de prescripción o caducidad por el órgano jurisdiccional cuando sea invocada por cualquiera de las partes."
    , funcionesAsociadas := ["puedeDeclararPrescripcionOCaducidadArt93"] }
  , { unidadId := "art-94"
    , categoria := .regla_derrotable
    , resumen := "Ámbito obligatorio del régimen remunerativo en entidades del Art. 3, con excepción de notarias y notarios."
    , funcionesAsociadas := ["aplicaRegimenRemuneracionesArt94"] }
  , { unidadId := "art-95"
    , categoria := .no_operativa
    , resumen := "Declaración programática del objeto de unificación y homologación de ingresos del Título VIII."
    , funcionesAsociadas := [] }
  , { unidadId := "art-96"
    , categoria := .regla_determinista
    , resumen := "Cálculo de la RMU dividiendo para 12 los ingresos anuales presupuestados y exclusión de 9 conceptos complementarios."
    , funcionesAsociadas := ["calcularRMUArt96", "conceptoIncluidoEnRMUArt96"] }
  , { unidadId := "art-97"
    , categoria := .regla_determinista
    , resumen := "Décima tercera remuneración equivalente a la doceava parte mensual, acumulable hasta el 20 de diciembre."
    , funcionesAsociadas := ["calcularDecimoTerceroMensualArt97", "fechaTopeDecimoTerceroArt97"] }
  , { unidadId := "art-98"
    , categoria := .regla_determinista
    , resumen := "Décima cuarta remuneración equivalente a 1 SBU anual (ajustada por IPC en Galápagos), acumulable hasta 15 de abril o 15 de agosto."
    , funcionesAsociadas := ["calcularDecimoCuartoAnualCentavosArt98", "fechaTopeDecimoCuartoArt98"] }
  , { unidadId := "art-99"
    , categoria := .regla_determinista
    , resumen := "Derecho anual a fondos de reserva por 1 RMU a partir del segundo año de servicio."
    , funcionesAsociadas := ["tieneDerechoFondoReservaArt99"] }
  , { unidadId := "art-100"
    , categoria := .regla_mixta
    , resumen := "Escala del nivel jerárquico superior emitida por el MDT y carácter de mandatarios sin dependencia laboral de directores y administradores."
    , funcionesAsociadas := ["vinculoMandatarioNJSArt100"] }
  , { unidadId := "art-101"
    , categoria := .regla_determinista
    , resumen := "Modificación de escalas RMU por resolución MDT con informe favorable del MEF cuando los puestos estén ocupados y sin vulnerar derechos."
    , funcionesAsociadas := ["modificacionEscalaValidaArt101"] }
  , { unidadId := "art-102"
    , categoria := .regla_determinista
    , resumen := "Rangos de valoración MDT-MEF y sujeción de escalas de FF.AA. y Policía al piso y techo de la escala del servicio público."
    , funcionesAsociadas := ["escalaFuerzasArmadasValidaArt102"] }
  , { unidadId := "art-103"
    , categoria := .definicion
    , resumen := "Definición conceptual del régimen de remuneraciones y de ingresos complementarios."
    , funcionesAsociadas := ["DefinicionRegimenRemuneracionesArt103"] }
  , { unidadId := "art-104"
    , categoria := .estandar_abierto { unidadId := "art-104", conceptoIndeterminado := "remuneración proporcional y trabajo de igual valor", motivoAbstencion := "Estándar valorativo cualitativo de equidad salarial cuya ponderación técnica corresponde a escalas y manuales.", autoridadInterprete := "Ministerio del Trabajo (MDT)" }
    , resumen := "Principio de proporcionalidad salarial y de igual remuneración por trabajo de igual valor."
    , funcionesAsociadas := [] }
  , { unidadId := "art-105"
    , categoria := .regla_determinista
    , resumen := "Inaplicabilidad de norma, acto o contrato que fije remuneración sin partida presupuestaria con disponibilidad efectiva."
    , funcionesAsociadas := ["actoRemunerativoAplicableArt105"] }
  , { unidadId := "art-106"
    , categoria := .regla_determinista
    , resumen := "Pago de remuneraciones únicamente por mensualidades o quincenas vencidas."
    , funcionesAsociadas := ["modalidadPagoValidaArt106"] }
  , { unidadId := "art-107"
    , categoria := .regla_determinista
    , resumen := "Determinación del día inicial de devengamiento salarial según registro, NJS o servicio exterior."
    , funcionesAsociadas := ["inicioPagoRemuneracionArt107"] }
  , { unidadId := "art-108"
    , categoria := .regla_determinista
    , resumen := "Pago proporcional en honorarios al tiempo efectivamente trabajado por ingreso posterior al primer día hábil."
    , funcionesAsociadas := ["pagoProporcionalVacanteArt108"] }
  , { unidadId := "art-109"
    , categoria := .regla_determinista
    , resumen := "Pago en honorarios por fracción de mes con cargo al grupo presupuestario de gastos de personal si falta partida específica."
    , funcionesAsociadas := ["pagoFraccionSinPartidaEspecificaArt109"] }
  , { unidadId := "art-110"
    , categoria := .regla_determinista
    , resumen := "Fraccionamiento exacto de remuneraciones dentro de un mismo mes entre servidor cesante y entrante."
    , funcionesAsociadas := ["fraccionarRemuneracionMesArt110"] }
  , { unidadId := "art-111"
    , categoria := .no_operativa
    , resumen := "Remisión normativa a las reglas presupuestarias vigentes para creación de cargos o aumentos salariales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-112"
    , categoria := .regla_determinista
    , resumen := "Remuneración variable por eficiencia sujeta a indicadores MDT y certificación previa de calidad de servicio."
    , funcionesAsociadas := ["procedeRemuneracionVariableArt112"] }
  , { unidadId := "art-114"
    , categoria := .regla_derrotable
    , resumen := "Topes de 60 horas suplementarias (máx. 4 h/día) y 60 extraordinarias al mes, recargos de 25 %, 60 % y 100 % (25 % si integra jornada de 5 días) y exclusión de NJS."
    , funcionesAsociadas := ["recargoHorasAdicionalesBpsArt114", "horasAdicionalesEnTopeArt114", "esHoraMadrugadaExtraordinariaArt114"] }
  , { unidadId := "art-115"
    , categoria := .regla_determinista
    , resumen := "Régimen de compensaciones especiales para FF.AA., Policía Nacional y entidades complementarias de seguridad."
    , funcionesAsociadas := ["procedeCompensacionSeguridadArt115"] }
  , { unidadId := "art-116"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de solicitar o aceptar pagos o dádivas (hasta 4.º consanguinidad / 2.º afinidad) bajo sanción de destitución."
    , funcionesAsociadas := ["incurreEnCohechoDisciplinarioArt116"] }
  , { unidadId := "art-117"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de percibir dos o más remuneraciones o dietas públicas, con excepción de honorarios por capacitación fuera de jornada."
    , funcionesAsociadas := ["puedePercibirSegundoIngresoArt117"] }
  , { unidadId := "art-118"
    , categoria := .regla_derrotable
    , resumen := "Intransferibilidad e inembargabilidad de remuneraciones y pensiones salvo alimentos debidos por ley o autorización expresa."
    , funcionesAsociadas := ["embargoODescuentoValidoArt118"] }
  , { unidadId := "art-119"
    , categoria := .regla_determinista
    , resumen := "Indemnización por accidente laboral o enfermedad profesional, equiparación a supresión ante muerte/incapacidad total y presunción in itinere."
    , funcionesAsociadas := ["indemnizacionAccidenteLaboralArt119"] }
  , { unidadId := "art-120"
    , categoria := .regla_determinista
    , resumen := "Garantía de intangibilidad remunerativa frente a reclasificaciones de puestos y control de CGE."
    , funcionesAsociadas := ["proteccionRemuneracionPorClasificacionArt120"] }
  , { unidadId := "art-121"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad personal y pecuniaria solidaria y reintegro con intereses por pagos dispuestos o ejecutados ilegalmente."
    , funcionesAsociadas := ["responsabilidadPagoIndebidoArt121"] }
  , { unidadId := "art-122"
    , categoria := .no_operativa
    , resumen := "Disposición remisiva sobre elaboración y ejecución del Presupuesto General del Estado y presupuestos institucionales."
    , funcionesAsociadas := [] }
  , { unidadId := "art-123"
    , categoria := .no_operativa
    , resumen := "Mandato reglamentario al Ministerio del Trabajo para expedir acuerdo de viáticos, movilizaciones y subsistencias."
    , funcionesAsociadas := [] }
  , { unidadId := "art-124"
    , categoria := .regla_derrotable
    , resumen := "Viático de residencia en otra provincia con tope máximo de 3 SBU mensuales."
    , funcionesAsociadas := ["viaticoViviendaValidoArt124"] }
  , { unidadId := "art-125"
    , categoria := .regla_determinista
    , resumen := "Derecho a dietas de miembros de directorios, juntas o cuerpos colegiados que no perciban ingresos del Estado."
    , funcionesAsociadas := ["puedePercibirDietasArt125"] }
  , { unidadId := "art-126"
    , categoria := .regla_determinista
    , resumen := "Derecho a la diferencia de RMU durante la subrogación de puesto del nivel jerárquico superior."
    , funcionesAsociadas := ["diferenciaSubrogacionArt126"] }
  , { unidadId := "art-127"
    , categoria := .regla_determinista
    , resumen := "Procedencia y devengamiento del pago por encargo de puesto directivo vacante hasta la designación del titular."
    , funcionesAsociadas := ["procedePagoEncargoArt127"] }
  , { unidadId := "art-128"
    , categoria := .no_operativa
    , resumen := "Norma remisiva sobre jubilación definitiva conforme los requisitos de las Leyes de Seguridad Social."
    , funcionesAsociadas := [] }
  , { unidadId := "art-129"
    , categoria := .regla_derrotable
    , resumen := "Beneficio único por jubilación de 5 SBU por año desde el 5.º año con tope de 150 SBU (SBU 2015), excluidos FF.AA./Policía, y reingreso limitado."
    , funcionesAsociadas := ["calculoEstimuloJubilacionSBUArt129", "puedeReingresarJubiladoArt129"] }
  , { unidadId := "art-130"
    , categoria := .regla_mixta
    , resumen := "Certificación de calidad de servicio por el MDT como condición habilitante para remuneraciones variables."
    , funcionesAsociadas := ["habilitaRemuneracionVariableCertArt130"] }
  , { unidadId := "art-131"
    , categoria := .definicion
    , resumen := "Enumeración orgánica de los cuatro organismos de gestión, regulación y control de remuneraciones."
    , funcionesAsociadas := ["OrganismoControlRemuneracionArt131"] }
  , { unidadId := "art-132"
    , categoria := .regla_determinista
    , resumen := "Competencias del Ministerio de Finanzas, incluyendo plazo de 30 días para remitir lineamientos salariales y dictamen presupuestario."
    , funcionesAsociadas := ["remisionDirectricesMEFEnPlazoArt132"] }
  , { unidadId := "art-134"
    , categoria := .regla_determinista
    , resumen := "Destitución, nulidad del acto, responsabilidad pecuniaria y derecho de repetición por comprometer fondos fuera de políticas del MDT."
    , funcionesAsociadas := ["sancionCompromisoIlegalFondosArt134"] }
  , { unidadId := "art-136"
    , categoria := .regla_determinista
    , resumen := "Extensión de pensión vitalicia al cónyuge o conviviente sobreviviente y, en su falta, a hijos menores o con discapacidad severa."
    , funcionesAsociadas := ["beneficiarioPensionVitaliciaArt136"] }
  , { unidadId := "disposicion-general-primera"
    , categoria := .regla_determinista
    , resumen := "Reglas taxativas de traslado de días feriados nacionales o locales coincidentes en días continuos."
    , funcionesAsociadas := ["reglaTrasladoFeriadosConsecutivosDG1"] }
  , { unidadId := "disposicion-general-segunda"
    , categoria := .regla_determinista
    , resumen := "Obligación de garantizar personal mínimo para servicios públicos básicos durante días de descanso obligatorio."
    , funcionesAsociadas := ["servicioEsencialEnFeriadoDG2"] }
  , { unidadId := "disposicion-general-tercera"
    , categoria := .regla_determinista
    , resumen := "Compensación con tiempo igual de descanso o recargo extraordinario en labores privadas no interrumpibles durante feriados."
    , funcionesAsociadas := ["compensacionDescansoPrivadoDG3"] }
  , { unidadId := "disposicion-general-cuarta"
    , categoria := .regla_determinista
    , resumen := "Expedición ejecutiva al menos anual del cronograma oficial de días de descanso obligatorio y puentes vacacionales."
    , funcionesAsociadas := ["calendarioFeriadosAnualValidoDG4"] }
  , { unidadId := "disposicion-general-quinta"
    , categoria := .regla_determinista
    , resumen := "Facultad presidencial de suspender por decreto ejecutivo la jornada laboral con mecanismo de compensación."
    , funcionesAsociadas := ["suspensionJornadaDecretoDG5"] }
  , { unidadId := "disposicion-general-sexta"
    , categoria := .regla_determinista
    , resumen := "Comunicación de incumplimientos técnicos a la autoridad nominadora y CGE, y control exclusivo de CGE en GADs."
    , funcionesAsociadas := ["organoControlIncumplimientoDG6"] }
  , { unidadId := "disposicion-general-septima"
    , categoria := .regla_derrotable
    , resumen := "Piso y techo remunerativo (entre mínima MDT e inferior a RMU presidencial), salvo excepciones diplomáticas e invitados."
    , funcionesAsociadas := ["rmuDentroRangoLegalDG7"] }
  , { unidadId := "disposicion-general-octava"
    , categoria := .regla_determinista
    , resumen := "Calidad de mandatarios, responsabilidad pecuniaria y exclusión de contratación colectiva para gerentes y administradores."
    , funcionesAsociadas := ["regimenGerenteEmpresaPublicaDG8"] }
  , { unidadId := "disposicion-general-novena"
    , categoria := .regla_determinista
    , resumen := "Cálculo de RMU en la provincia de Galápagos multiplicando la escala continental por el diferencial de IPC."
    , funcionesAsociadas := ["calcularRMUGalapagosDG9"] }
  , { unidadId := "disposicion-general-decima"
    , categoria := .regla_derrotable
    , resumen := "Facultad de intervención y sanción administrativa del MDT sobre UATH de la Función Ejecutiva respetando el debido proceso."
    , funcionesAsociadas := ["procedeIntervencionUATHDG10"] }
  , { unidadId := "disposicion-general-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Depósito de multas disciplinarias en la cuenta única institucional con destino exclusivo a capacitación de servidores."
    , funcionesAsociadas := ["destinoFondosMultaInstitucionDG11"] }
  , { unidadId := "disposicion-general-decima-segunda"
    , categoria := .regla_derrotable
    , resumen := "Compensación por renuncia voluntaria desde el 5.º año, incompatibilidad con sumario sancionado y opción por monto mayor."
    , funcionesAsociadas := ["elegibleCompensacionRenunciaDG12", "compensacionUnicaMayorDG12"] }
  , { unidadId := "disposicion-general-decima-tercera"
    , categoria := .no_operativa
    , resumen := "Mandato programático de infraestructura accesible y atención prioritaria para personas con discapacidad."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-decima-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de crear o mantener rubros económicos adicionales, salvo transporte, alimentación, guardería y uniformes."
    , funcionesAsociadas := ["beneficioAdicionalPermitidoDG14"] }
  , { unidadId := "disposicion-general-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de percibir utilidades en las entidades contempladas en el Art. 3."
    , funcionesAsociadas := ["prohibidoPercibirUtilidadesDG15"] }
  , { unidadId := "disposicion-general-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Prohibición de intermediación y tercerización en actividades propias y habituales bajo sanción de destitución."
    , funcionesAsociadas := ["prohibidaTercerizacionDG16"] }
  , { unidadId := "disposicion-general-decima-septima"
    , categoria := .regla_determinista
    , resumen := "Responsabilidades administrativas, civiles solidarias y penales por permitir ingresos/ascensos sin concurso o mala ubicación."
    , funcionesAsociadas := ["responsabilidadIngresoSinConcursoDG17"] }
  , { unidadId := "disposicion-general-decima-octava"
    , categoria := .definicion
    , resumen := "Glosario legal de dignatario, docente, funcionario, miembro en servicio activo y servidor público."
    , funcionesAsociadas := ["CategoriaPersonalLOSEPDG18"] }
  , { unidadId := "disposicion-general-decima-novena"
    , categoria := .regla_determinista
    , resumen := "Acompañamiento psicológico institucional obligatorio durante procesos de esclarecimiento de delitos de acoso o agresión."
    , funcionesAsociadas := ["tieneAcompanamientoPsicologicoDG19"] }
  , { unidadId := "disposicion-general-vigesima"
    , categoria := .regla_derrotable
    , resumen := "Patrocinio jurídico institucional por actos de función, excluido si demanda la entidad o hay flagrancia y cesante ante prisión o juicio."
    , funcionesAsociadas := ["procedePatrocinioInstitucionalDG20"] }
  , { unidadId := "disposicion-general-vigesima-primera"
    , categoria := .regla_determinista
    , resumen := "Congelamiento nominal de pensiones vitalicias otorgadas con anterioridad a la vigencia de la LOSEP."
    , funcionesAsociadas := ["mantienePensionVitaliciaNominalDG21"] }
  , { unidadId := "disposicion-general-vigesima-segunda"
    , categoria := .regla_derrotable
    , resumen := "Movilidad administrativa nacional del Servicio de Vigilancia Aduanera y organismos de control por razones operativas o de seguridad."
    , funcionesAsociadas := ["cambioAdministrativoVigilanciaDG22"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .no_operativa
    , resumen := "Cláusula transitoria de pérdida de efectos de escalas anteriores tras publicación de resolución del MDT."
    , funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Plan de homologación salarial de mediano plazo no mayor a 2 años desde la promulgación de la Ley."
    , funcionesAsociadas := ["planHomologacionEnPlazoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_derrotable
    , resumen := "Mantenimiento transitorio de RMU superior al grado para titulares, con ajuste inmediato en libre remoción y contratos ocasionales."
    , funcionesAsociadas := ["mantieneRMUSuperiorTransitoriaDT3"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para que el MDT expida acuerdos ministeriales regulatorios de ingresos complementarios."
    , funcionesAsociadas := ["acuerdoComplementariosEnPlazoDT4"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Ultractividad procesal de la LOSCCA (R.O. 16, 12-05-2005) para procesos y trámites iniciados con anterioridad."
    , funcionesAsociadas := ["normaProcesalAplicableDT5"] }
  , { unidadId := "disposicion-transitoria-sexta"
    , categoria := .regla_determinista
    , resumen := "Reubicación de puestos mal clasificados sin pago retroactivo ni reducción remunerativa."
    , funcionesAsociadas := ["reubicacionClasificacionValidaDT6"] }
  , { unidadId := "disposicion-transitoria-septima"
    , categoria := .regla_derrotable
    , resumen := "Régimen excepcional de concurso con puntaje adicional para contratos ocasionales mayores a 4 años en la misma institución."
    , funcionesAsociadas := ["aplicaExcepcionCuatroAniosDT7"] }
  , { unidadId := "disposicion-transitoria-octava"
    , categoria := .regla_derrotable
    , resumen := "Cronograma progresivo de inclusión laboral (1 % en 2010, 2 % en 2011, 3 % en 2012, 4 % en 2013) y primera inspección en 180 días."
    , funcionesAsociadas := ["metaInclusionAnualBpsDT8"] }
  , { unidadId := "disposicion-transitoria-novena"
    , categoria := .regla_determinista
    , resumen := "Homologación de técnicos docentes del MSP en 90 días y reforma de contratos de profesionales de salud a jornada de 8 horas."
    , funcionesAsociadas := ["jornadaSaludReformadaDT9"] }
  , { unidadId := "disposicion-transitoria-decima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 1 año para normativa de talento humano en GADs y límite máximo hasta 31 de diciembre de 2013 para equiparación."
    , funcionesAsociadas := ["equiparacionGADEnFechaDT10"] }
  , { unidadId := "disposicion-transitoria-decima-primera"
    , categoria := .regla_determinista
    , resumen := "Declaración de ganadores de concurso a quienes hayan prestado servicios continuos por 4 años o más obteniendo el puntaje mínimo."
    , funcionesAsociadas := ["ganadorConcursoPorAntiguedadDT11"] }
  , { unidadId := "disposicion-transitoria-duodecima"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días tras publicación en el Registro Oficial para reformas reglamentarias por el Presidente de la República."
    , funcionesAsociadas := ["reformaReglamentoEnPlazoDT12"] }
  , { unidadId := "disposicion-transitoria-decima-tercera"
    , categoria := .regla_determinista
    , resumen := "Plazo de 90 días tras publicación en el Registro Oficial para que el MDT dicte la normativa técnica."
    , funcionesAsociadas := ["normaTecnicaMDTEnPlazoDT13"] }
  , { unidadId := "disposicion-transitoria-decima-cuarta"
    , categoria := .regla_derrotable
    , resumen := "Plazo máximo de 180 días para iniciar concursos de contratos ocasionales vigentes por más de 12 meses, salvo excepciones."
    , funcionesAsociadas := ["sujetoAConcursoDT14"] }
  , { unidadId := "disposicion-transitoria-decima-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para concluir concursos de nombramientos provisionales del Art. 18 literal c) del Reglamento."
    , funcionesAsociadas := ["conclusionConcursoDT15EnPlazo"] }
  , { unidadId := "disposicion-transitoria-decima-sexta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 180 días para que el MDT incorpore perfiles técnicos y tecnológicos en grupos ocupacionales."
    , funcionesAsociadas := ["incorporacionPerfilesEnPlazoDT16"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales sustantivos (thm_*)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_estimulo_jubilacion_acotado_150_sbu_art129 :
    ∀ (anios : Anios) (fp yr : Bool),
      (calculoEstimuloJubilacionSBUArt129 anios fp yr).cantidad ≤ 150 := by
  intro anios fp yr
  unfold calculoEstimuloJubilacionSBUArt129 topeJubilacionSBUArt129
  by_cases h1 : fp || yr
  · simp [h1]
  · simp only [h1, Bool.false_eq_true, ↓reduceIte]
    split <;> dsimp <;> omega

theorem thm_jubilado_fp_o_reincidente_cero_art129 :
    ∀ (anios : Anios),
      calculoEstimuloJubilacionSBUArt129 anios true false = ⟨0⟩ ∧
      calculoEstimuloJubilacionSBUArt129 anios false true = ⟨0⟩ := by
  intro anios
  exact ⟨rfl, rfl⟩

theorem thm_njs_sin_recargo_horas_adicionales_art114 :
    ∀ (t : TipoHoraAdicionalArt114),
      recargoHorasAdicionalesBpsArt114 true t = ⟨0⟩ := by
  intro t
  rfl

theorem thm_alimentos_siempre_embargables_art118 :
    ∀ (aut : Bool), embargoODescuentoValidoArt118 true aut = true := by
  intro aut
  rfl

theorem thm_utilidades_siempre_prohibidas_sector_publico_dg15 :
    prohibidoPercibirUtilidadesDG15 true = true := by
  rfl

theorem thm_fraccionamiento_mes_conserva_total_art110 :
    ∀ (rmu : CentavosUSD) (dc dm : Dias),
      dm.valor > 0 → dc.valor ≤ dm.valor →
      (fraccionarRemuneracionMesArt110 rmu dc dm).1.valor +
      (fraccionarRemuneracionMesArt110 rmu dc dm).2.valor = rmu.valor := by
  intro rmu dc dm hdm hdc
  unfold fraccionarRemuneracionMesArt110
  have hne : (dm.valor == 0) = false := by
    cases h : dm.valor with
    | zero => omega
    | succ _ => rfl
  simp only [hne, Bool.false_eq_true, ↓reduceIte]
  have hle : rmu.valor * dc.valor / dm.valor ≤ rmu.valor := by
    rw [Nat.div_le_iff_le_mul_add_pred hdm]
    have hm : rmu.valor * dc.valor ≤ rmu.valor * dm.valor := Nat.mul_le_mul_left rmu.valor hdc
    have hcomm : rmu.valor * dm.valor = dm.valor * rmu.valor := Nat.mul_comm _ _
    omega
  omega

theorem thm_devengacion_capacitacion_triple_art73 :
    ∀ (m : Meses), (tiempoDevengacionCapacitacionArt73 m).valor = 3 * m.valor := by
  intro m
  unfold tiempoDevengacionCapacitacionArt73 factorDevengacionCapacitacionArt73
  dsimp
  exact Nat.mul_comm m.valor 3

theorem thm_injerencia_discrecional_invalida_concurso_art65 :
    ∀ (c o : Bool), procesoSeleccionValidoArt65 c o true = false := by
  intro c o
  cases c <;> cases o <;> rfl

theorem thm_rmu_galapagos_monotono_dg9 :
    ∀ (r1 r2 : CentavosUSD) (ipc : PuntosBase),
      r1.valor ≤ r2.valor →
      (calcularRMUGalapagosDG9 r1 ipc).valor ≤ (calcularRMUGalapagosDG9 r2 ipc).valor := by
  intro r1 r2 ipc h
  exact aplicarPuntosBase_monotono r1.valor r2.valor ipc h

-- ============================================================================
-- 6. Pruebas exhaustivas de fronteras numéricas (x-1, x, x+1) y cobertura
-- ============================================================================

example :
    -- Arts. 65..80 fronteras: triple 3x, 59/60/61, 0/1/2 evals, 7/8/9 días, 2/3/4 tribunal, 2/3/4 meses
    procesoSeleccionValidoArt65 true true false = true ∧
    concursoVacanteValidoArt66 true true = true ∧
    designacionGanadorValidaArt67 true true = true ∧
    ascensoValidoArt68 true true true = true ∧
    regimenCoordinacionCapacitacionArt72 true = "ley_propia_gad" ∧
    tiempoDevengacionCapacitacionArt73 ⟨4⟩ = ⟨12⟩ ∧
    debeReintegrarCapacitacionArt74 true true false = true ∧
    reintegroCapacitacionEnPlazoArt74 ⟨60⟩ = true ∧
    reintegroCapacitacionEnPlazoArt74 ⟨61⟩ = false ∧
    procedeHonorariosCapacitacionArt75 true true = true ∧
    frecuenciaEvaluacionArt77 0 false = false ∧
    frecuenciaEvaluacionArt77 1 false = true ∧
    frecuenciaEvaluacionArt77 2 false = false ∧
    frecuenciaEvaluacionArt77 1 true = false ∧
    frecuenciaEvaluacionArt77 2 true = true ∧
    notificacionEvaluacionEnPlazoArt78 ⟨8⟩ ⟨8⟩ = true ∧
    notificacionEvaluacionEnPlazoArt78 ⟨9⟩ ⟨8⟩ = false ∧
    notificacionEvaluacionEnPlazoArt78 ⟨8⟩ ⟨9⟩ = false ∧
    tribunalRecalificacionValidoArt78 true true true 2 = false ∧
    tribunalRecalificacionValidoArt78 true true true 3 = true ∧
    tribunalRecalificacionValidoArt78 true true true 4 = false ∧
    efectoCalificacionDesempenoArt80 .regular true ⟨3⟩ = .destitucionPrevioSumario ∧
    efectoCalificacionDesempenoArt80 .regular true ⟨4⟩ = .reevaluarEnTresMeses := by
  decide

example :
    -- Arts. 81..95 fronteras: 64/65/66, 69/70/71, 89/90/91
    evaluarEdadCarreraArt81 ⟨64⟩ true false = .carreraActivaConAscenso ∧
    evaluarEdadCarreraArt81 ⟨65⟩ true false = .topeCarreraSinAscenso ∧
    evaluarEdadCarreraArt81 ⟨69⟩ true false = .topeCarreraSinAscenso ∧
    evaluarEdadCarreraArt81 ⟨70⟩ true false = .retiroObligatorio ∧
    evaluarEdadCarreraArt81 ⟨70⟩ true true = .permanenciaExcepcionalIES ∧
    excluidoCarreraPublicaArt83 .carreraAdministrativaOrdinaria = false ∧
    conservaCarreraAlOcuparPuestoExcluidoArt83 .direccionPoliticaLitA true = true ∧
    regimenDocenteAplicableArt84 true = "LOES" ∧
    remocionLibreValidaArt85 .direccionPoliticaLitA = true ∧
    cumpleIngresoCarreraArt86 true true true = true ∧
    amparadoPorCarreraArt87 true true false = true ∧
    mantieneCalidadCarreraArt88 true false = true ∧
    garantiaEstabilidadYPreferenciaArt89 true false false = true ∧
    accionContenciosaEnTerminoArt90 ⟨90⟩ = true ∧
    accionContenciosaEnTerminoArt90 ⟨91⟩ = false ∧
    derechoDemandarCaducadoArt91 ⟨90⟩ false = false ∧
    derechoDemandarCaducadoArt91 ⟨91⟩ false = true ∧
    puedeDeclararPrescripcionOCaducidadArt93 true = true ∧
    aplicaRegimenRemuneracionesArt94 true = false := by
  decide

example :
    -- Arts. 96..112 fronteras: /12, 20/12, 1 SBU, 15/04, 15/08, 1/2/3 años
    calcularRMUArt96 ⟨120000⟩ = ⟨10000⟩ ∧
    calcularRMUArt96 ⟨119999⟩ = ⟨9999⟩ ∧
    conceptoIncluidoEnRMUArt96 .remuneracionBasePresupuestada = true ∧
    conceptoIncluidoEnRMUArt96 .decimoTercerSueldo = false ∧
    calcularDecimoTerceroMensualArt97 ⟨12000⟩ = ⟨1000⟩ ∧
    calcularDecimoTerceroMensualArt97 ⟨11999⟩ = ⟨999⟩ ∧
    fechaTopeDecimoTerceroArt97 2025 = { anio := 2025, mes := 12, dia := 20 } ∧
    calcularDecimoCuartoAnualCentavosArt98 ⟨46000⟩ false ⟨10000⟩ = ⟨46000⟩ ∧
    fechaTopeDecimoCuartoArt98 2025 .costaOInsular = { anio := 2025, mes := 4, dia := 15 } ∧
    fechaTopeDecimoCuartoArt98 2025 .sierraOAmazonia = { anio := 2025, mes := 8, dia := 15 } ∧
    tieneDerechoFondoReservaArt99 ⟨1⟩ = false ∧
    tieneDerechoFondoReservaArt99 ⟨2⟩ = true ∧
    tieneDerechoFondoReservaArt99 ⟨3⟩ = true ∧
    vinculoMandatarioNJSArt100 true = false ∧
    modificacionEscalaValidaArt101 true true true false = true ∧
    escalaFuerzasArmadasValidaArt102 ⟨1000⟩ ⟨5000⟩ ⟨3000⟩ = true ∧
    actoRemunerativoAplicableArt105 true true = true ∧
    modalidadPagoValidaArt106 .mensualidadVencida = true ∧
    inicioPagoRemuneracionArt107 .nivelJerarquicoSuperior = "dia_inicio_efectivo_funciones" ∧
    pagoProporcionalVacanteArt108 ⟨30000⟩ ⟨15⟩ ⟨30⟩ = ⟨15000⟩ ∧
    pagoFraccionSinPartidaEspecificaArt109 false true = true ∧
    fraccionarRemuneracionMesArt110 ⟨30000⟩ ⟨10⟩ ⟨30⟩ = (⟨10000⟩, ⟨20000⟩) ∧
    procedeRemuneracionVariableArt112 true true = true := by
  decide

example :
    -- Arts. 114..136 fronteras: 60/4/6h, 2500/6000/10000 bps, 4/2 grados, 3 SBU, 5/150 SBU, 30 días
    recargoHorasAdicionalesBpsArt114 false .suplementaria = ⟨2500⟩ ∧
    recargoHorasAdicionalesBpsArt114 false .extraordinariaNocturnaOFeriado = ⟨6000⟩ ∧
    recargoHorasAdicionalesBpsArt114 false .finDeSemanaODescansoFueraOrdinaria = ⟨10000⟩ ∧
    recargoHorasAdicionalesBpsArt114 false .finDeSemanaEnJornadaOrdinaria5Dias = ⟨2500⟩ ∧
    horasAdicionalesEnTopeArt114 ⟨60⟩ ⟨4⟩ ⟨60⟩ = true ∧
    horasAdicionalesEnTopeArt114 ⟨61⟩ ⟨4⟩ ⟨60⟩ = false ∧
    horasAdicionalesEnTopeArt114 ⟨60⟩ ⟨5⟩ ⟨60⟩ = false ∧
    horasAdicionalesEnTopeArt114 ⟨60⟩ ⟨4⟩ ⟨61⟩ = false ∧
    esHoraMadrugadaExtraordinariaArt114 ⟨5⟩ = true ∧
    esHoraMadrugadaExtraordinariaArt114 ⟨6⟩ = false ∧
    procedeCompensacionSeguridadArt115 true = true ∧
    incurreEnCohechoDisciplinarioArt116 true false 4 0 = true ∧
    incurreEnCohechoDisciplinarioArt116 true false 5 0 = false ∧
    incurreEnCohechoDisciplinarioArt116 true false 0 2 = true ∧
    incurreEnCohechoDisciplinarioArt116 true false 0 3 = false ∧
    puedePercibirSegundoIngresoArt117 true true true = true ∧
    indemnizacionAccidenteLaboralArt119 true true = some .fallecimientoOTotalPermanenteSupresionPuesto ∧
    proteccionRemuneracionPorClasificacionArt120 ⟨1000⟩ ⟨1000⟩ = true ∧
    responsabilidadPagoIndebidoArt121 true = true ∧
    viaticoViviendaValidoArt124 1 1 3 = true ∧
    viaticoViviendaValidoArt124 1 1 4 = false ∧
    puedePercibirDietasArt125 false = true ∧
    diferenciaSubrogacionArt126 ⟨100000⟩ ⟨150000⟩ = ⟨50000⟩ ∧
    procedePagoEncargoArt127 true true = true ∧
    calculoEstimuloJubilacionSBUArt129 ⟨4⟩ false false = ⟨0⟩ ∧
    calculoEstimuloJubilacionSBUArt129 ⟨5⟩ false false = ⟨5⟩ ∧
    calculoEstimuloJubilacionSBUArt129 ⟨34⟩ false false = ⟨150⟩ ∧
    calculoEstimuloJubilacionSBUArt129 ⟨35⟩ false false = ⟨150⟩ ∧
    puedeReingresarJubiladoArt129 true false = true ∧
    habilitaRemuneracionVariableCertArt130 true true true true = true ∧
    remisionDirectricesMEFEnPlazoArt132 ⟨30⟩ = true ∧
    remisionDirectricesMEFEnPlazoArt132 ⟨31⟩ = false ∧
    sancionCompromisoIlegalFondosArt134 true = true ∧
    beneficiarioPensionVitaliciaArt136 false true false = true := by
  decide

example :
    -- Disposiciones Generales 1..22 y Transitorias 2..16 fronteras
    reglaTrasladoFeriadosConsecutivosDG1 .martesYMiercoles = .miercolesPasaALunesAnterior ∧
    servicioEsencialEnFeriadoDG2 true = true ∧
    compensacionDescansoPrivadoDG3 true false = true ∧
    calendarioFeriadosAnualValidoDG4 1 = true ∧
    calendarioFeriadosAnualValidoDG4 0 = false ∧
    suspensionJornadaDecretoDG5 true true = true ∧
    organoControlIncumplimientoDG6 true = "ContraloriaGeneralDelEstado" ∧
    rmuDentroRangoLegalDG7 ⟨500⟩ ⟨500⟩ ⟨4000⟩ false = true ∧
    regimenGerenteEmpresaPublicaDG8 false = true ∧
    calcularRMUGalapagosDG9 ⟨10000⟩ ⟨15000⟩ = ⟨15000⟩ ∧
    procedeIntervencionUATHDG10 true true = true ∧
    destinoFondosMultaInstitucionDG11 true true = true ∧
    elegibleCompensacionRenunciaDG12 true true false false ⟨4⟩ = false ∧
    elegibleCompensacionRenunciaDG12 true true false false ⟨5⟩ = true ∧
    compensacionUnicaMayorDG12 ⟨100⟩ ⟨200⟩ = ⟨200⟩ ∧
    beneficioAdicionalPermitidoDG14 true = true ∧
    prohibidaTercerizacionDG16 true = true ∧
    responsabilidadIngresoSinConcursoDG17 true false = true ∧
    tieneAcompanamientoPsicologicoDG19 true = true ∧
    procedePatrocinioInstitucionalDG20 true false false false = true ∧
    mantienePensionVitaliciaNominalDG21 ⟨50000⟩ = ⟨50000⟩ ∧
    cambioAdministrativoVigilanciaDG22 true true = true := by
  decide

example :
    -- Disposiciones Transitorias 2..16 fronteras exactas
    planHomologacionEnPlazoDT2 ⟨2⟩ = true ∧
    planHomologacionEnPlazoDT2 ⟨3⟩ = false ∧
    mantieneRMUSuperiorTransitoriaDT3 true false = true ∧
    acuerdoComplementariosEnPlazoDT4 ⟨1⟩ = true ∧
    acuerdoComplementariosEnPlazoDT4 ⟨2⟩ = false ∧
    normaProcesalAplicableDT5 true = "LOSCCA_2005" ∧
    reubicacionClasificacionValidaDT6 false false = true ∧
    aplicaExcepcionCuatroAniosDT7 ⟨4⟩ false true = false ∧
    aplicaExcepcionCuatroAniosDT7 ⟨5⟩ false true = true ∧
    metaInclusionAnualBpsDT8 2009 ⟨180⟩ = (⟨0⟩, true) ∧
    metaInclusionAnualBpsDT8 2010 ⟨180⟩ = (⟨100⟩, true) ∧
    metaInclusionAnualBpsDT8 2011 ⟨180⟩ = (⟨200⟩, true) ∧
    metaInclusionAnualBpsDT8 2012 ⟨180⟩ = (⟨300⟩, true) ∧
    metaInclusionAnualBpsDT8 2013 ⟨180⟩ = (⟨400⟩, true) ∧
    metaInclusionAnualBpsDT8 2013 ⟨181⟩ = (⟨400⟩, false) ∧
    jornadaSaludReformadaDT9 ⟨90⟩ ⟨8⟩ = true ∧
    jornadaSaludReformadaDT9 ⟨91⟩ ⟨8⟩ = false ∧
    jornadaSaludReformadaDT9 ⟨90⟩ ⟨7⟩ = false ∧
    jornadaSaludReformadaDT9 ⟨90⟩ ⟨9⟩ = false ∧
    fechaTopeEquiparacionGADDT10 = { anio := 2013, mes := 12, dia := 31 } ∧
    equiparacionGADEnFechaDT10 ⟨1⟩ { anio := 2013, mes := 12, dia := 31 } = true ∧
    equiparacionGADEnFechaDT10 ⟨2⟩ { anio := 2013, mes := 12, dia := 31 } = false ∧
    ganadorConcursoPorAntiguedadDT11 ⟨3⟩ true = false ∧
    ganadorConcursoPorAntiguedadDT11 ⟨4⟩ true = true ∧
    reformaReglamentoEnPlazoDT12 ⟨90⟩ = true ∧
    reformaReglamentoEnPlazoDT12 ⟨91⟩ = false ∧
    normaTecnicaMDTEnPlazoDT13 ⟨90⟩ = true ∧
    normaTecnicaMDTEnPlazoDT13 ⟨91⟩ = false ∧
    sujetoAConcursoDT14 ⟨180⟩ ⟨12⟩ false = false ∧
    sujetoAConcursoDT14 ⟨180⟩ ⟨13⟩ false = true ∧
    sujetoAConcursoDT14 ⟨181⟩ ⟨13⟩ false = false ∧
    conclusionConcursoDT15EnPlazo ⟨180⟩ = true ∧
    conclusionConcursoDT15EnPlazo ⟨181⟩ = false ∧
    incorporacionPerfilesEnPlazoDT16 ⟨180⟩ = true ∧
    incorporacionPerfilesEnPlazoDT16 ⟨181⟩ = false := by
  decide

end LeyesEc.Fase7B.NivelA.LOSEP.Bloque02
