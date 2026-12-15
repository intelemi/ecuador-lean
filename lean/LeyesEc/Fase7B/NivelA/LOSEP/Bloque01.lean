import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7B.NivelA.LOSEP.Bloque01

Formalización granular en Lean 4.36.0 puro (sin Mathlib, sin pruebas pendientes, sin postulados externos,
sin evaluación nativa externa) del Bloque 01 de la **Ley Orgánica del Servicio Público (LOSEP)**
(`ley-organica-del-servicio-publico`, Peldaño 3 del Art. 425 CRE, 85 unidades: Arts. 2 a 64).

- `tier`: `autoformalizado-hydrogen-auditado`
- Cobertura: 85/85 unidades del bloque (`art-2` .. `art-64`), 0 `.pendiente_granular`.
- Notas de fidelidad normativa:
  - Art. 5 fija edad mínima `18` años, máximo `2` pensiones alimenticias adeudadas en declaración jurada
    y `5` años de residencia para extranjeros en puestos de carrera.
  - Art. 27 regula licencias remuneradas (`84` días / `12` semanas maternidad + `10` días parto múltiple;
    `15` días paternidad + `5` múltiple/cesárea + `8` prematuro/especial, o `25` días discapacidad severa;
    `30` adopción; `25` hijo hospitalizado/degenerativo; `8` y `3` calamidad doméstica; `3` matrimonio).
  - Art. 28 fija licencias sin remuneración (`15` días jefe, `60` días autoridad, `2` años posgrado,
    `12` meses cuidado de hijos dentro de primeros `15` meses de vida, cesantía solicitada dentro de `3` días
    y entregada el día `61`).
  - Art. 58 fija tope del `20 %` (`2000` bps) de contratos ocasionales y conversión a necesidad permanente
    tras `1` año.
  - Art. 64 fija cuota de inclusión del `4 %` (`400` bps) para instituciones con `> 25` servidores, multas de
    `5` SBU y `20` SBU, y reparto `50 %` MDT / `50 %` CONADIS.
-/

namespace LeyesEc.Fase7B.NivelA.LOSEP.Bloque01

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo exacto del bloque (85/85 unidades)
-- ============================================================================

def slugNorma : String := "ley-organica-del-servicio-publico"
def codigoPadre : String := "LOSEP"
def bloqueId : String := "Bloque01"
def jerarquiaNorma : Peldano425 := .leyOrganica
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-2", "art-4", "art-4-1", "art-4-1-innum-1", "art-4-1-innum-2", "art-5", "art-7", "art-8"
  , "art-9", "art-10", "art-11", "art-12", "art-13", "art-14", "art-15", "art-16", "art-17", "art-18"
  , "art-19", "art-20", "art-21", "art-23", "art-24", "art-24-1", "art-26", "art-27", "art-28"
  , "art-30", "art-31", "art-32", "art-33", "art-34", "art-36", "art-37", "art-39", "art-40"
  , "art-41", "art-42", "art-43-innum-1", "art-44", "art-45", "art-46", "art-47", "art-49"
  , "art-49-innum-1", "art-49-innum-2", "art-49-innum-3", "art-49-innum-4", "art-49-innum-5"
  , "art-49-innum-6", "art-49-innum-7", "art-49-innum-8", "art-49-innum-9", "art-49-innum-10"
  , "art-49-innum-11", "art-49-innum-12", "art-49-innum-13", "art-49-innum-14", "art-49-innum-15"
  , "art-49-innum-16", "art-49-innum-17", "art-49-innum-18", "art-49-innum-19", "art-49-innum-20"
  , "art-49-innum-21", "art-49-innum-22", "art-49-innum-23", "art-49-innum-24", "art-49-innum-25"
  , "art-49-innum-26", "art-49-innum-27", "art-49-innum-28", "art-49-innum-29", "art-50", "art-51"
  , "art-52", "art-53", "art-54", "art-55", "art-56", "art-57", "art-58", "art-61", "art-62"
  , "art-64"
  ]

-- ============================================================================
-- 2. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

/-- Art. 4: Definición general de servidora o servidor público. -/
structure DefinicionServidorPublicoArt4 where
  prestaServiciosEnSectorPublico : Bool
  ejerceCargoFuncionODignidad : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 4.1: Medida de protección al servidor público denunciante/informante de corrupción. -/
inductive MedidaProteccionDenuncianteArt4_1 where
  | trasladoProvisionalMismoGradoYDomicilio
  | licenciaRemuneradaConReservaPuesto
  | noAplica
  deriving DecidableEq, Repr, BEq

/-- Art. 5: Modalidad de puesto para verificación de requisitos de ingreso. -/
inductive ModalidadIngresoArt5 where
  | carreraConcurso
  | eleccionPopular
  | libreNombramientoYRemocion
  deriving DecidableEq, Repr, BEq

/-- Art. 7: Responsabilidad ante designación incursa en nepotismo. -/
inductive ResultadoNepotismoArt7 where
  | nombramientoNuloYResponsabilidadSolidaria (uathExcluida : Bool)
  | sinInfraccion
  deriving DecidableEq, Repr, BEq

/-- Art. 9: Estado frente a la inhabilidad especial por mora al ingreso. -/
inductive EstadoInhabilidadMoraArt9 where
  | habilitado
  | habilitadoConConvenioDeclarado
  | inhabilitadoPorMora
  deriving DecidableEq, Repr, BEq

/-- Art. 12: Categoría de posible excepción a la prohibición de pluriempleo público. -/
inductive ExcepcionPluriempleoArt12 where
  | ninguna
  | docenciaUniversitariaSinInterferencia
  | musicoSinfonicoDocenteConservatorio
  | delegadoDirectorioSinRemuneracion
  | vocalJuntaParroquialCompatible
  | electoConLicenciaSinRemuneracion
  deriving DecidableEq, Repr, BEq

/-- Art. 14: Causa de salida previa para cálculo de devolución al reingreso. -/
inductive CausaIndemnizacionPreviaArt14 where
  | sinIndemnizacion
  | supresionPuesto
  | retiroVoluntarioOCompraRenuncia
  deriving DecidableEq, Repr, BEq

/-- Art. 14: Destino de reingreso al sector público. -/
inductive DestinoReingresoArt14 where
  | puestoCarreraOPermanente
  | nombramientoProvisionalOLibreNombramiento
  | docenciaOInvestigacionOFormacion
  deriving DecidableEq, Repr, BEq

/-- Art. 17: Tipo de nombramiento en la función pública. -/
inductive TipoNombramientoArt17 where
  | permanente
  | provisionalReemplazoSusDest
  | provisionalLicenciaOComision
  | provisionalNivelJerarquicoSuperior
  | provisionalPruebaIngreso
  | provisionalPruebaAscenso
  | libreNombramientoYRemocion
  | periodoFijo
  deriving DecidableEq, Repr, BEq

/-- Art. 17 literal b.5): Resultado del período de prueba. -/
inductive ResultadoPruebaArt17 where
  | otorgarNombramientoDefinitivo
  | mantenerEnPrueba
  | cesarEnElPuesto
  | reintegrarPuestoYRemuneracionAnterior
  deriving DecidableEq, Repr, BEq

/-- Art. 27: Modalidad de parto para licencia de maternidad/paternidad. -/
inductive ModalidadNacimientoArt27 where
  | partoNormal
  | cesareaOMultiple
  | prematuroOCuidadoEspecial
  | cesareaOMultipleYPrematuro
  | enfermedadDegenerativaODiscapacidadSevera
  deriving DecidableEq, Repr, BEq

/-- Art. 27: Tipo de licencia remunerada por evento tasado. -/
inductive TipoLicenciaEventoArt27 where
  | adopcion
  | hijoHospitalizadoODegenerativo
  | matrimonio
  deriving DecidableEq, Repr, BEq

/-- Art. 27 literal i): Grado de afectación por calamidad doméstica. -/
inductive AlcanceCalamidadArt27 where
  | nucleoOPropiedadGrave
  | otroParienteSegundoGrado
  deriving DecidableEq, Repr, BEq

/-- Art. 33: Supuesto de permiso remunerado sin cargo a vacaciones. -/
inductive TipoPermisoArt33 where
  | estudiosRegulares
  | cuidadoRecienNacido
  | cuidadoFamiliarDiscapacidadOEnfermedad
  deriving DecidableEq, Repr, BEq

/-- Art. 42: Gravedad y sanción disciplinaria. -/
inductive GravedadFaltaArt42 where
  | leve
  | grave
  deriving DecidableEq, Repr, BEq

inductive SancionDisciplinariaArt42 where
  | amonestacionVerbal
  | amonestacionEscrita
  | multaAdministrativa
  | suspensionTemporal
  | destitucion
  deriving DecidableEq, Repr, BEq

/-- Art. 47: Causales taxativas de cesación definitiva de funciones. -/
inductive CausalCesacionArt47 where
  | renunciaVoluntaria
  | incapacidadAbsolutaJudicial
  | supresionPuesto
  | perdidaDerechosCiudadania
  | remocion
  | destitucion
  | revocatoriaMandato
  | ingresoSinConcurso
  | retiroVoluntarioConIndemnizacion
  | retiroPorJubilacion
  | compraRenunciaConIndemnizacion
  | muerte
  | otraCausalLegal
  deriving DecidableEq, Repr, BEq

/-- Art. 49.1: Categoría del servidor respecto al derecho de organización. -/
inductive CategoriaOrganizacionArt49Innum1 where
  | servidorCarrera
  | fuerzaPublicaActiva
  | eleccionPopularONominadora
  | periodoFijoOLibreNombramiento
  | cuerpoColegiado
  | contratoServiciosOcasionales
  deriving DecidableEq, Repr, BEq

/-- Art. 49.7: Atribuciones del comité de servidoras y servidores públicos. -/
inductive AtribucionComiteArt49Innum7 where
  | dialogoSocialYConflictos
  | velarCumplimientoNormativo
  | informarYRendirCuentas
  | colaborarInnovacionInstitucional
  | declararHuelgaLegal
  deriving DecidableEq, Repr, BEq

/-- Art. 49.13: Materias del diálogo social. -/
inductive MateriaDialogoSocialArt49Innum13 where
  | formacionYCapacitacion
  | climaYEntornoLaboral
  | seguridadYSaludLaboral
  | inclusionYEquidadGenero
  deriving DecidableEq, Repr, BEq

/-- Art. 49.18: Servicios públicos cuya paralización está prohibida (incluidos administrativos). -/
inductive TipoServicioPublicoArt49Innum18 where
  | salud
  | saneamientoAmbiental
  | educacion
  | justicia
  | bomberos
  | seguridadSocial
  | energiaElectrica
  | aguaPotableYAlcantarillado
  | hidrocarburosYCombustibles
  | transportacionPublica
  | correosYTelecomunicaciones
  | administrativoDeServicioEsencial
  | otroServicioNoProhibido
  deriving DecidableEq, Repr, BEq

/-- Art. 49.20: Causales taxativas de declaratoria de huelga. -/
inductive CausalHuelgaArt49Innum20 where
  | intermediacionOTercerizacionProhibida
  | contratacionPorHorasProhibida
  | privatizacionProhibida
  | desacatoCesacionIneficaz
  | conflictoNoResueltoEnMediacion
  | faltaPagoRMU
  deriving DecidableEq, Repr, BEq

/-- Art. 49.25: Causales de terminación de la huelga. -/
inductive CausalTerminacionHuelgaArt49Innum25 where
  | arregloDirecto
  | acuerdoAnteTribunal
  | falloTribunal
  | estadoDeExcepcion
  | disposicionMDTPorRiesgoServicio
  | declaratoriaIlegalidad
  deriving DecidableEq, Repr, BEq

/-- Art. 49.27: Definición de conflicto colectivo. -/
inductive DefinicionConflictoColectivoArt49Innum27 where
  | incumplimientoResultadosDialogoSocial
  | acaecimientoCausalHuelga
  deriving DecidableEq, Repr, BEq

/-- Arts. 53-55, 61: Estructura conceptual del Sistema Integrado y Subsistema de Clasificación. -/
inductive SubsistemaTalentoHumanoArt54 where
  | planificacionTalentoHumano
  | clasificacionPuestos
  | reclutamientoYSeleccion
  | formacionCapacitacionYEvaluacion
  deriving DecidableEq, Repr, BEq

structure DefinicionSistemaIntegradoArt53 where
  promueveEficienciaYEquidad : Bool
  sinDiscriminacion : Bool
  deriving DecidableEq, Repr, BEq

structure DefinicionPlanificacionTHArt55 where
  determinaSituacionHistoricaActualFutura : Bool
  garantizaCantidadYCalidad : Bool
  deriving DecidableEq, Repr, BEq

structure CriterioClasificacionPuestoArt61 where
  analizaTipoDificultadComplejidad : Bool
  consideraNivelAcademicoYExperiencia : Bool
  deriving DecidableEq, Repr, BEq

/-- Art. 56 y Art. 57: Régimen institucional para planificación y creación de puestos. -/
inductive RegimenInstitucionalArt56 where
  | funcionEjecutivaOCentral
  | gobiernoAutonomoDescentralizado
  | fuerzaPublica
  | universidadPublica
  | empresaPublicaLOEP
  deriving DecidableEq, Repr, BEq

/-- Art. 64: Nivel de sanción por incumplimiento de cuota de inclusión laboral (4 %). -/
inductive SancionInclusionArt64 where
  | sinSancion
  | multaPrimera (monto : SBU)
  | multaReincidencia (monto : SBU)
  | remocionODestitucion
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y reglas ejecutables por artículo
-- ============================================================================

-- Art. 4.1: Protección al denunciante de corrupción
def evaluarProteccionDenuncianteArt4_1
    (denuncioCorrupcion esInformanteOTestigo aportoDatosBienes trasladoPosible : Bool) :
    MedidaProteccionDenuncianteArt4_1 :=
  if !(denuncioCorrupcion && esInformanteOTestigo && aportoDatosBienes) then .noAplica
  else if trasladoPosible then .trasladoProvisionalMismoGradoYDomicilio
  else .licenciaRemuneradaConReservaPuesto

-- Art. (...) posterior al 4.1 (segundo innumerado): In dubio pro servidor público
def aplicarInterpretacionFavorableArt4_1Innum2
    (existeDudaAlcanze opcionFavorableServidor : Bool) : Bool :=
  if existeDudaAlcanze then opcionFavorableServidor else true

-- Art. 5: Requisitos de ingreso al servicio público
def edadMinimaIngresoArt5 : Anios := ⟨18⟩
def maxPensionesAlimenticiasAdeudadasArt5 : Nat := 2
def residenciaMinimaExtranjeroCarreraArt5 : Anios := ⟨5⟩

def cumpleIngresoServicioPublicoArt5
    (edad : Anios)
    (pensionesAlimenticiasAdeudadas : Nat)
    (plenoEjercicioDerechos sinInterdiccionNiProhibicion sufragioCumplidoOExcusado : Bool)
    (sinMoraOParaExcepcionArt9 declaracionJuradaCompleta : Bool)
    (modalidad : ModalidadIngresoArt5)
    (ganadorConcurso esExtranjero autorizacionMDT : Bool)
    (aniosResidenciaEcuador : Anios) : Bool :=
  let base :=
    edad.valor ≥ edadMinimaIngresoArt5.valor &&
    pensionesAlimenticiasAdeudadas ≤ maxPensionesAlimenticiasAdeudadasArt5 &&
    plenoEjercicioDerechos && sinInterdiccionNiProhibicion && sufragioCumplidoOExcusado &&
    sinMoraOParaExcepcionArt9 && declaracionJuradaCompleta
  let concursoOk :=
    match modalidad with
    | .carreraConcurso => ganadorConcurso
    | .eleccionPopular => true
    | .libreNombramientoYRemocion => true
  let extranjeroOk :=
    if !esExtranjero then true
    else match modalidad with
      | .carreraConcurso =>
        autorizacionMDT && aniosResidenciaEcuador.valor ≥ residenciaMinimaExtranjeroCarreraArt5.valor
      | _ => autorizacionMDT
  base && concursoOk && extranjeroOk

-- Art. 7: Nulidad y responsabilidad solidaria por nepotismo
def evaluarResponsabilidadNepotismoArt7
    (incursoEnNepotismo uathNotificoPorEscritoPrevio : Bool) : ResultadoNepotismoArt7 :=
  if !incursoEnNepotismo then .sinInfraccion
  else .nombramientoNuloYResponsabilidadSolidaria uathNotificoPorEscritoPrevio

-- Art. 8: Prohibición de registro por parentesco con autoridades de la CGE
def gradoConsanguinidadMaxCGEArt8 : Nat := 4
def gradoAfinidadMaxCGEArt8 : Nat := 2

def prohibidoRegistroPorParentescoCGEArt8
    (manejaFondosOEstadosFinancierosCGE : Bool)
    (gradoConsanguinidadCGE gradoAfinidadCGE : Nat) : Bool :=
  manejaFondosOEstadosFinancierosCGE &&
  ((gradoConsanguinidadCGE > 0 && gradoConsanguinidadCGE ≤ gradoConsanguinidadMaxCGEArt8) ||
   (gradoAfinidadCGE > 0 && gradoAfinidadCGE ≤ gradoAfinidadMaxCGEArt8))

-- Art. 9: Inhabilidad especial por mora
def participacionPublicaMoraBpsArt9 : PuntosBase := ⟨5000⟩
def aniosExigibilidadMoraArt9 : Anios := ⟨1⟩

def incurreInhabilidadMoraArt9
    (enEjercicioDeFunciones : Bool)
    (moraConEntidadEstado : Bool)
    (participacionPublicaEntidadPrivadaBps : PuntosBase)
    (aniosDeudaExigible : Anios)
    (incapacidadCivilJudicial : Bool)
    (convenioDeclaradoEnPatrimonial : Bool) : EstadoInhabilidadMoraArt9 :=
  if enEjercicioDeFunciones then .habilitado
  else
    let causalMora :=
      moraConEntidadEstado ||
      participacionPublicaEntidadPrivadaBps.valor ≥ participacionPublicaMoraBpsArt9.valor ||
      aniosDeudaExigible.valor ≥ aniosExigibilidadMoraArt9.valor
    if incapacidadCivilJudicial then .inhabilitadoPorMora
    else if !causalMora then .habilitado
    else if convenioDeclaradoEnPatrimonial then .habilitadoConConvenioDeclarado
    else .inhabilitadoPorMora

-- Art. 10: Prohibición absoluta por sentencia ejecutoriada, créditos vinculados o paraísos fiscales
def prohibidoPorSentenciaOParaisoFiscalArt10
    (sentenciaCorrupcionODefraudacion sentenciaDelitoAduaneroSexualOTrafico : Bool)
    (creditosVinculadosIlegales bienesEnParaisosFiscales : Bool) : Bool :=
  sentenciaCorrupcionODefraudacion ||
  sentenciaDelitoAduaneroSexualOTrafico ||
  creditosVinculadosIlegales ||
  bienesEnParaisosFiscales

-- Art. 11: Plazo máximo de 45 días para remoción de servidor impedido
def plazoMaxSeparacionArt11 : Dias := ⟨45⟩

def evaluarPlazoRemocionImpedidoArt11
    (esGAD diasDesdeSolicitudRemocion : Dias) (autoridadEjecutoRemocion : Bool) : Bool :=
  let _ := esGAD
  autoridadEjecutoRemocion || diasDesdeSolicitudRemocion.valor > plazoMaxSeparacionArt11.valor

def procedeRemocionDirectaCGEArt11
    (esGAD : Bool) (diasDesdeSolicitud : Dias) (yaRemovido : Bool) : Bool :=
  if esGAD || yaRemovido then false
  else diasDesdeSolicitud.valor > plazoMaxSeparacionArt11.valor

-- Art. 12: Prohibición de desempeñar más de un cargo público y excepciones
def puedeDesempenarCargosSimultaneosArt12
    (cantidadPuestos : Nat) (excepcion : ExcepcionPluriempleoArt12) (sinInterferenciaHoraria : Bool) : Bool :=
  if cantidadPuestos ≤ 1 then true
  else match excepcion with
    | .ninguna => false
    | .docenciaUniversitariaSinInterferencia => sinInterferenciaHoraria
    | .musicoSinfonicoDocenteConservatorio => sinInterferenciaHoraria
    | .delegadoDirectorioSinRemuneracion => true
    | .vocalJuntaParroquialCompatible => sinInterferenciaHoraria
    | .electoConLicenciaSinRemuneracion => true

-- Art. 13: Pérdida de hecho de todos los puestos por pluriempleo prohibido
def sancionPluriempleoArt13 (pluriempleoProhibido : Bool) : Bool :=
  pluriempleoProhibido

-- Art. 14: Cálculo de devolución de indemnización al reingreso
def montoDevolucionReingresoArt14
    (causa : CausaIndemnizacionPreviaArt14)
    (destino : DestinoReingresoArt14)
    (indemnizacionCentavos ultimaRMUCentavos : CentavosUSD)
    (mesesFueraSectorPublico : Meses) : CentavosUSD :=
  match destino with
  | .nombramientoProvisionalOLibreNombramiento => ⟨0⟩
  | .docenciaOInvestigacionOFormacion => ⟨0⟩
  | .puestoCarreraOPermanente =>
    match causa with
    | .sinIndemnizacion => ⟨0⟩
    | .retiroVoluntarioOCompraRenuncia => indemnizacionCentavos
    | .supresionPuesto =>
      let devengado := ultimaRMUCentavos.valor * mesesFueraSectorPublico.valor
      ⟨indemnizacionCentavos.valor - devengado⟩

-- Art. 15: Prohibición de reingreso tras destitución (2 años en general, perpetua en misma institución)
def plazoProhibicionReingresoDestitucionArt15 : Anios := ⟨2⟩

def puedeReingresarTrasDestitucionArt15
    (fueDestituido mismaInstitucion : Bool) (aniosDesdeDestitucion : Anios) : Bool :=
  if !fueDestituido then true
  else if mismaInstitucion then false
  else aniosDesdeDestitucion.valor ≥ plazoProhibicionReingresoDestitucionArt15.valor

-- Art. 16: Término de 15 días para posesionarse del cargo
def terminoPosesionArt16 : Dias := ⟨15⟩

def estadoPosesionNombramientoArt16 (diasDesdeNotificacion : Dias) (posesionado : Bool) : EstadoPlazoProcesal :=
  if posesionado && diasDesdeNotificacion.valor ≤ terminoPosesionArt16.valor then .enTermino
  else if diasDesdeNotificacion.valor > terminoPosesionArt16.valor then .caducado
  else .pendiente

-- Art. 17: Períodos de prueba (3 meses ingreso, 6 meses ascenso) y protección de provisionales
def mesesPruebaIngresoArt17 : Meses := ⟨3⟩
def mesesPruebaAscensoMaxArt17 : Meses := ⟨6⟩

def evaluarPeriodoPruebaArt17
    (tipo : TipoNombramientoArt17)
    (mesesTranscurridos : Meses)
    (evaluacionRealizada aproboEvaluacion : Bool) : ResultadoPruebaArt17 :=
  match tipo with
  | .provisionalPruebaIngreso =>
    if mesesTranscurridos.valor < mesesPruebaIngresoArt17.valor then
      if evaluacionRealizada && !aproboEvaluacion then .cesarEnElPuesto else .mantenerEnPrueba
    else
      if !evaluacionRealizada || aproboEvaluacion then .otorgarNombramientoDefinitivo
      else .cesarEnElPuesto
  | .provisionalPruebaAscenso =>
    if evaluacionRealizada then
      if aproboEvaluacion then .otorgarNombramientoDefinitivo
      else .reintegrarPuestoYRemuneracionAnterior
    else if mesesTranscurridos.valor ≥ mesesPruebaAscensoMaxArt17.valor then .otorgarNombramientoDefinitivo
    else .mantenerEnPrueba
  | _ => .mantenerEnPrueba

def puedeCesarProvisionalProtegidoArt17
    (esProvisionalReemplazo licenciaOMaternidadODiscapacidadOCatastrofica titularSeReincorpora causalLegal : Bool) : Bool :=
  if !esProvisionalReemplazo then true
  else if !licenciaOMaternidadODiscapacidadOCatastrofica then true
  else titularSeReincorpora || causalLegal

-- Art. 18: Plazo de 15 días para registrar nombramientos en UATH
def plazoRegistroNombramientoArt18 : Dias := ⟨15⟩

def registroNombramientoEnPlazoArt18 (diasDesdeExpedicion : Dias) : Bool :=
  decide (diasDesdeExpedicion.valor ≤ plazoRegistroNombramientoArt18.valor)

-- Art. 19: Señalamiento de domicilio y correo electrónico al inscribir nombramiento
def cumpleRegistroDomicilioArt19 (senalaDomicilio senalaCorreoElectronico : Bool) : Bool :=
  senalaDomicilio && senalaCorreoElectronico

-- Art. 20: Prohibición de inscribir nombramientos sin requisitos legales
def habilitadoParaInscripcionArt20 (cumpleRequisitosLegales : Bool) : Bool :=
  cumpleRequisitosLegales

-- Art. 21: Caución obligatoria y autoridades impedidas de ser garantes
def debePrestarCaucionArt21
    (recepcionaOAdministraCustodiaRecursosPublicos : Bool) : Bool :=
  recepcionaOAdministraCustodiaRecursosPublicos

def prohibidoSerGaranteCaucionArt21 (esAutoridadListaArt21 : Bool) : Bool :=
  esAutoridadListaArt21

-- Art. 23: Plazos y garantías de derechos irrenunciables (30 días post-servicio militar, 5 días restitución, 5 años cuidado infantil)
def diasRestitucionServicioMilitarArt23 : Dias := ⟨30⟩
def terminoRestitucionSentenciaArt23 : Dias := ⟨5⟩
def edadMaximaCuidadoInfantilArt23 : Anios := ⟨5⟩

def plazoRestitucionPostMilitarArt23 (diasDesdeLicenciamiento : Dias) : Bool :=
  decide (diasDesdeLicenciamiento.valor ≤ diasRestitucionServicioMilitarArt23.valor)

def evaluarRestitucionPorSentenciaArt23
    (diasDesdeEjecutoria : Dias) (restituido : Bool) : Bool :=
  restituido && diasDesdeEjecutoria.valor ≤ terminoRestitucionSentenciaArt23.valor

def tieneDerechoCuidadoInfantilArt23 (edadHijo : Anios) : Bool :=
  decide (edadHijo.valor ≤ edadMaximaCuidadoInfantilArt23.valor)

-- Art. 24: Prohibiciones a servidoras y servidores públicos (conflicto de interés 4to consang. / 2do afin.)
def gradoConsanguinidadProhibArt24 : Nat := 4
def gradoAfinidadProhibArt24 : Nat := 2

def incurreEnProhibicionArt24
    (abandonoTrabajo paralizoServicioEsencial : Bool)
    (bienesParaisosFiscales acosoLaboral : Bool)
    (privilegioFamiliarConsang gradoAfinidad : Nat)
    (esGrupoAtencionPrioritariaJustificado : Bool) : Bool :=
  let privilegio :=
    !esGrupoAtencionPrioritariaJustificado &&
    ((privilegioFamiliarConsang > 0 && privilegioFamiliarConsang ≤ gradoConsanguinidadProhibArt24) ||
     (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadProhibArt24))
  abandonoTrabajo || paralizoServicioEsencial || bienesParaisosFiscales || acosoLaboral || privilegio

-- Art. 27: Licencias con remuneración
def mesesLicenciaEnfermedadArt27 : Meses := ⟨3⟩
def mesesLicenciaRehabilitacionArt27 : Meses := ⟨3⟩
def semanasLicenciaMaternidadArt27 : Nat := 12
def diasPorSemanaArt27 : Nat := 7
def diasAdicMaternidadMultipleArt27 : Dias := ⟨10⟩
def diasPaternidadNormalArt27 : Dias := ⟨15⟩
def diasAdicPaternidadMultipleCesareaArt27 : Dias := ⟨5⟩
def diasAdicPaternidadPrematuroArt27 : Dias := ⟨8⟩
def diasPaternidadDiscapacidadSeveraArt27 : Dias := ⟨25⟩
def diasLicenciaAdopcionArt27 : Dias := ⟨30⟩
def diasCuidadoHijoHospitalizadoArt27 : Dias := ⟨25⟩
def diasCalamidadNucleoArt27 : Dias := ⟨8⟩
def diasCalamidadOtrosParientesArt27 : Dias := ⟨3⟩
def diasLicenciaMatrimonioArt27 : Dias := ⟨3⟩

def mesesMaxEnfermedadYRehabArt27 (incluyeRehabilitacion : Bool) : Meses :=
  if incluyeRehabilitacion then
    ⟨mesesLicenciaEnfermedadArt27.valor + mesesLicenciaRehabilitacionArt27.valor⟩
  else mesesLicenciaEnfermedadArt27

def diasLicenciaMaternidadArt27 (partoMultiple : Bool) : Dias :=
  ⟨semanasLicenciaMaternidadArt27 * diasPorSemanaArt27 +
   if partoMultiple then diasAdicMaternidadMultipleArt27.valor else 0⟩

def diasLicenciaPaternidadArt27 (modalidad : ModalidadNacimientoArt27) : Dias :=
  match modalidad with
  | .partoNormal => diasPaternidadNormalArt27
  | .cesareaOMultiple => ⟨diasPaternidadNormalArt27.valor + diasAdicPaternidadMultipleCesareaArt27.valor⟩
  | .prematuroOCuidadoEspecial => ⟨diasPaternidadNormalArt27.valor + diasAdicPaternidadPrematuroArt27.valor⟩
  | .cesareaOMultipleYPrematuro =>
      ⟨diasPaternidadNormalArt27.valor + diasAdicPaternidadMultipleCesareaArt27.valor + diasAdicPaternidadPrematuroArt27.valor⟩
  | .enfermedadDegenerativaODiscapacidadSevera => diasPaternidadDiscapacidadSeveraArt27

/-- Art. 41 LOSEP: La responsabilidad administrativa procede independientemente de acciones civiles o penales,
    con garantía obligatoria de debido proceso. -/
def responsabilidadAdminIndependienteArt41 (cumpleDebidoProceso existeAccionCivilOPenal : Bool) : Bool :=
  let _ := existeAccionCivilOPenal
  cumpleDebidoProceso

def diasLicenciaEventoArt27 (tipo : TipoLicenciaEventoArt27) : Dias :=
  match tipo with
  | .adopcion => diasLicenciaAdopcionArt27
  | .hijoHospitalizadoODegenerativo => diasCuidadoHijoHospitalizadoArt27
  | .matrimonio => diasLicenciaMatrimonioArt27

def diasLicenciaCalamidadArt27 (alcance : AlcanceCalamidadArt27) : Dias :=
  match alcance with
  | .nucleoOPropiedadGrave => diasCalamidadNucleoArt27
  | .otroParienteSegundoGrado => diasCalamidadOtrosParientesArt27

-- Art. 28: Licencias sin remuneración
def diasLicenciaSinSueldoJefeArt28 : Dias := ⟨15⟩
def diasLicenciaSinSueldoAutoridadArt28 : Dias := ⟨60⟩
def aniosServicioPosgradoArt28 : Anios := ⟨2⟩
def mesesLicenciaCuidadoHijosArt28 : Meses := ⟨12⟩
def mesesLimiteVidaNinoArt28 : Meses := ⟨15⟩
def diasSolicitudCesantiaArt28 : Dias := ⟨3⟩
def diaEntregaCesantiaArt28 : Dias := ⟨61⟩

def maxDiasLicenciaSinRemuneracionArt28 (apruebaAutoridadNominadora : Bool) : Dias :=
  if apruebaAutoridadNominadora then diasLicenciaSinSueldoAutoridadArt28
  else diasLicenciaSinSueldoJefeArt28

def elegibleLicenciaPosgradoArt28 (aniosServicio : Anios) (autorizadaPorNominadora : Bool) : Bool :=
  autorizadaPorNominadora && aniosServicio.valor ≥ aniosServicioPosgradoArt28.valor

def evaluarLicenciaCuidadoHijosArt28
    (edadHijoMeses duracionSolicitadaMeses : Meses)
    (diasParaSolicitarCesantia diaEntregaFondos : Dias) : Bool :=
  edadHijoMeses.valor ≤ mesesLimiteVidaNinoArt28.valor &&
  duracionSolicitadaMeses.valor ≤ mesesLicenciaCuidadoHijosArt28.valor &&
  diasParaSolicitarCesantia.valor ≤ diasSolicitudCesantiaArt28.valor &&
  diaEntregaFondos.valor == diaEntregaCesantiaArt28.valor

-- Art. 30: Comisión de servicios con remuneración (1 año mínimo, hasta 2 años)
def aniosServicioComisionConSueldoArt30 : Anios := ⟨1⟩
def aniosMaxComisionConSueldoArt30 : Anios := ⟨2⟩

def puedeComisionConRemuneracionArt30
    (esCarrera aceptacionEscrita dictamenUATH : Bool)
    (aniosServicio duracionSolicitadaAnios : Anios)
    (esEstudiosPosgrado : Bool) : Bool :=
  esCarrera && aceptacionEscrita && dictamenUATH &&
  aniosServicio.valor ≥ aniosServicioComisionConSueldoArt30.valor &&
  (esEstudiosPosgrado || duracionSolicitadaAnios.valor ≤ aniosMaxComisionConSueldoArt30.valor)

-- Art. 31: Comisión de servicios sin remuneración (1 año mínimo, hasta 6 años, excluidos NJS/provisionales/ocasionales)
def aniosServicioComisionSinSueldoArt31 : Anios := ⟨1⟩
def aniosMaxComisionSinSueldoArt31 : Anios := ⟨6⟩

def puedeComisionSinRemuneracionArt31
    (esCarreraAceptadaSinExclusiones aceptacionEscrita dictamenUATH : Bool)
    (aniosServicio aniosAcumulados : Anios) : Bool :=
  esCarreraAceptadaSinExclusiones && aceptacionEscrita && dictamenUATH &&
  aniosServicio.valor ≥ aniosServicioComisionSinSueldoArt31.valor &&
  aniosAcumulados.valor ≤ aniosMaxComisionSinSueldoArt31.valor

-- Art. 32: No acumulación de licencias (salvo vacaciones hasta 2 períodos)
def maxPeriodosAcumulacionVacacionesArt32 : Nat := 2

def esAcumulableLicenciaArt32 (esVacacion : Bool) (periodosAcumulados : Nat) : Bool :=
  esVacacion && periodosAcumulados ≤ maxPeriodosAcumulacionVacacionesArt32

-- Art. 33: Permisos remunerados (3h estudios, 2h recién nacido por 15 meses, 2h cuidado familiar 4to/2do)
def horasPermisoEstudiosArt33 : Horas := ⟨3⟩
def horasPermisoRecienNacidoArt33 : Horas := ⟨2⟩
def mesesPermisoRecienNacidoArt33 : Meses := ⟨15⟩
def horasPermisoCuidadoFamiliarArt33 : Horas := ⟨2⟩
def gradoConsanguinidadCuidadoArt33 : Nat := 4
def gradoAfinidadCuidadoArt33 : Nat := 2

def horasPermisoDiarioArt33
    (tipo : TipoPermisoArt33) (jornadaEspecial : Bool) (mesesPostMaternidad : Meses) : Horas :=
  match tipo with
  | .estudiosRegulares => if jornadaEspecial then ⟨0⟩ else horasPermisoEstudiosArt33
  | .cuidadoRecienNacido =>
    if mesesPostMaternidad.valor ≤ mesesPermisoRecienNacidoArt33.valor then horasPermisoRecienNacidoArt33
    else ⟨0⟩
  | .cuidadoFamiliarDiscapacidadOEnfermedad => horasPermisoCuidadoFamiliarArt33

def tieneDerechoPermisoCuidadoFamiliarArt33
    (informeUATH discapacidadSeveraOCatastrofica : Bool)
    (gradoConsanguinidad gradoAfinidad : Nat) : Bool :=
  informeUATH && discapacidadSeveraOCatastrofica &&
  ((gradoConsanguinidad > 0 && gradoConsanguinidad ≤ gradoConsanguinidadCuidadoArt33) ||
   (gradoAfinidad > 0 && gradoAfinidad ≤ gradoAfinidadCuidadoArt33))

-- Art. 34: Permisos imputables a vacaciones
def permisoImputableAVacacionesValidoArt34 (diasSolicitados diasDisponibles : Dias) : Bool :=
  decide (diasSolicitados.valor ≤ diasDisponibles.valor)

-- Art. 36: Traslado de puesto
def trasladoValidoArt36 (igualRemuneracion cumpleRequerimientosPuesto : Bool) : Bool :=
  igualRemuneracion && cumpleRequerimientosPuesto

-- Art. 37: Traspaso de puesto con partida presupuestaria
def requisitosTraspasoPuestoArt37
    (informeUATH interinstitucional aumentaMasaSalarial dictamenMEF aprobacionMDT : Bool) : Bool :=
  if !informeUATH then false
  else if !interinstitucional then true
  else aprobacionMDT && (!aumentaMasaSalarial || dictamenMEF)

-- Art. 39: Intercambio voluntario de puestos (sin pago alguno)
def intercambioVoluntarioValidoArt39
    (mismoNivel causalValida informeUATH medioPago : Bool) : Bool :=
  mismoNivel && causalValida && informeUATH && !medioPago

-- Art. 40: Cambio fuera del domicilio civil requiere aceptación escrita
def cambioFueraDomicilioValidoArt40
    (fueraDeDomicilioCivil aceptacionPorEscrito : Bool) : Bool :=
  !fueraDeDomicilioCivil || aceptacionPorEscrito

-- Art. 42: Régimen de faltas leves y graves
def clasificarFaltaDisciplinariaArt42
    (esCausalArt48OTransparencia esReincidenciaLeves : Bool) : GravedadFaltaArt42 :=
  if esCausalArt48OTransparencia || esReincidenciaLeves then .grave else .leve

def sancionAdmisibleParaFaltaArt42
    (gravedad : GravedadFaltaArt42) (sancion : SancionDisciplinariaArt42) : Bool :=
  match gravedad, sancion with
  | .leve, .amonestacionVerbal => true
  | .leve, .amonestacionEscrita => true
  | .leve, .multaAdministrativa => true
  | .leve, _ => false
  | .grave, .suspensionTemporal => true
  | .grave, .destitucion => true
  | .grave, _ => false

-- Art. 43 innumerado 1: Transferencia 100 % de multa al comité (50 % capacitación / 50 % gastos organización)
def porcentajeCapacitacionMultaBpsArt43Innum1 : PuntosBase := ⟨5000⟩
def porcentajeGastosOrgMultaBpsArt43Innum1 : PuntosBase := ⟨5000⟩

def distribuirMultaComiteArt43Innum1 (multa : CentavosUSD) : CentavosUSD × CentavosUSD :=
  (⟨aplicarPuntosBase multa.valor porcentajeCapacitacionMultaBpsArt43Innum1⟩,
   ⟨aplicarPuntosBase multa.valor porcentajeGastosOrgMultaBpsArt43Innum1⟩)

-- Art. 44: Sumario administrativo oral del MDT por faltas graves
def competenciaSumarioMDTArt44 (esFaltaGrave respetaDebidoProcesoYInDubio : Bool) : Bool :=
  esFaltaGrave && respetaDebidoProcesoYInDubio

-- Art. 45: Renuncia no suspende el sumario administrativo iniciado
def sumarioContinuaTrasRenunciaArt45 (sumarioIniciado presentoRenuncia : Bool) : Bool :=
  let _ := presentoRenuncia
  sumarioIniciado

-- Art. 46: Restitución judicial, cálculo de liquidación neta y pago en máximo 60 días
def plazoMaxPagoSentenciaArt46 : Dias := ⟨60⟩

def calculoPagoRestitucionArt46
    (remuneracionesDejadasMasIntereses percibidoEnOtraEntidadPublica : CentavosUSD) : CentavosUSD :=
  ⟨remuneracionesDejadasMasIntereses.valor - percibidoEnOtraEntidadPublica.valor⟩

def plazoPagoRestitucionEnTerminoArt46 (diasDesdeAutoPago : Dias) : Bool :=
  decide (diasDesdeAutoPago.valor ≤ plazoMaxPagoSentenciaArt46.valor)

-- Art. 47: Causales de cesación definitiva (distinción remoción no sancionatoria)
def esCesacionSinSancionArt47 (causal : CausalCesacionArt47) : Bool :=
  match causal with
  | .destitucion => false
  | .ingresoSinConcurso => false
  | _ => true

-- Art. 49: Inhabilitación definitiva por destitución relacionada con recursos públicos
def inhabilitadoPorDestitucionRecursosArt49
    (destituidoPorSumario asuntoRecursosOBienesPublicos : Bool) : Bool :=
  destituidoPorSumario && asuntoRecursosOBienesPublicos

-- Art. 49.1: Titularidad y exclusiones del derecho de organización y huelga
def tieneDerechoOrganizacionArt49Innum1 (cat : CategoriaOrganizacionArt49Innum1) : Bool :=
  match cat with
  | .servidorCarrera => true
  | _ => false

-- Art. 49.2: Independencia sindical y disolución exclusiva por sentencia judicial
def disolucionValidaOrganizacionArt49Innum2 (existeSentenciaJudicial : Bool) : Bool :=
  existeSentenciaJudicial

-- Art. 49.3: Libertad de afiliación, retiro y participación
def derechoAfiliacionYParticipacionArt49Innum3 (cumpleConstitucionYLey : Bool) : Bool :=
  cumpleConstitucionYLey

-- Art. 49.4: Prohibición de discriminación antisindical
def actoDiscriminacionSindicalProhibidoArt49Innum4
    (condicionaEmpleoANoAfiliarse oCesaPorAfiliacionOActividad : Bool) : Bool :=
  condicionaEmpleoANoAfiliarse || oCesaPorAfiliacionOActividad

-- Art. 49.5: Quórum de constitución del comité (mitad más uno de la institución)
def cumpleQuorumComiteArt49Innum5 (afiliados totalServidoresInstitucion : Nat) : Bool :=
  totalServidoresInstitucion > 0 && afiliados * 2 > totalServidoresInstitucion

-- Art. 49.6: Requisitos para integrar la directiva del comité
def elegibleDirectivaComiteArt49Innum6
    (esServidorCarrera mismaInstitucion afiliadoAlComite eleccionSecretaYDirecta : Bool) : Bool :=
  esServidorCarrera && mismaInstitucion && afiliadoAlComite && eleccionSecretaYDirecta

-- Art. 49.8: Obligaciones de dirigentes del comité
def cumpleObligacionesDirigenteArt49Innum8
    (informaResultadosDialogo rindeCuentasAnualFondos usoResponsablePermisos : Bool) : Bool :=
  informaResultadosDialogo && rindeCuentasAnualFondos && usoResponsablePermisos

-- Art. 49.9: Requisitos mínimos del acta de constitución
def actaConstitucionValidaArt49Innum9
    (lugarYFecha declaracionExpresa denominacion nominaPromotores nominaDirectivaProvisional : Bool) : Bool :=
  lugarYFecha && declaracionExpresa && denominacion && nominaPromotores && nominaDirectivaProvisional

-- Art. 49.10: Requisitos mínimos de los estatutos del comité
def estatutosComiteValidosArt49Innum10
    (nombreUnico domicilio eleccionDemocratica reformaYDisolucion afiliacionYFinanzasPublicas : Bool) : Bool :=
  nombreUnico && domicilio && eleccionDemocratica && reformaYDisolucion && afiliacionYFinanzasPublicas

-- Art. 49.11: Aporte sindical máximo 1 % RMU y prohibición de financiamiento estatal de sedes
def topeAporteComiteBpsArt49Innum11 : PuntosBase := ⟨100⟩

def aporteComiteValidoArt49Innum11
    (rmu aporteMensual : CentavosUSD)
    (autorizacionExpresa sedeFinanciadaConRecursosPublicos : Bool) : Bool :=
  autorizacionExpresa && !sedeFinanciadaConRecursosPublicos &&
  aporteMensual.valor ≤ aplicarPuntosBase rmu.valor topeAporteComiteBpsArt49Innum11

-- Art. 49.12: Protección a dirigentes desde la constitución del comité
def dirigenteProtegidoDesdeConstitucionArt49Innum12
    (comiteConstituido registroCompletadoAnteMDT : Bool) : Bool :=
  let _ := registroCompletadoAnteMDT
  comiteConstituido

-- Art. 49.14: Plazos del diálogo social (48 h convocatoria, 30 días + 15 días prórroga, 5 días informe MDT)
def horasConvocatoriaDialogoArt49Innum14 : Horas := ⟨48⟩
def diasMaxDialogoArt49Innum14 : Dias := ⟨30⟩
def diasProrrogaDialogoArt49Innum14 : Dias := ⟨15⟩
def diasInformeDialogoMDTArt49Innum14 : Dias := ⟨5⟩

def convocatoriaDialogoEnTerminoArt49Innum14 (horasTranscurridas : Horas) : Bool :=
  decide (horasTranscurridas.valor ≤ horasConvocatoriaDialogoArt49Innum14.valor)

def dialogoSocialEnPlazoArt49Innum14
    (diasDuracion : Dias) (prorrogaMotivadaAcordada : Bool) : Bool :=
  let limite :=
    if prorrogaMotivadaAcordada then diasMaxDialogoArt49Innum14.valor + diasProrrogaDialogoArt49Innum14.valor
    else diasMaxDialogoArt49Innum14.valor
  decide (diasDuracion.valor ≤ limite)

def informeDialogoEnTerminoArt49Innum14 (diasDesdeSuscripcion : Dias) : Bool :=
  decide (diasDesdeSuscripcion.valor ≤ diasInformeDialogoMDTArt49Innum14.valor)

-- Art. 49.15: Controversias del diálogo social -> mediación obligatoria -> Tribunal
def viaControversiaDialogoArt49Innum15 (solucionadaEnMediacion : Bool) : String :=
  if solucionadaEnMediacion then "acuerdo_mediacion" else "tribunal_conciliacion_arbitraje"

-- Art. 49.17 y Art. 49.18: Reconocimiento de huelga y prohibición en servicios esenciales
def servicioProhibidoParalizarArt49Innum18 (srv : TipoServicioPublicoArt49Innum18) : Bool :=
  match srv with
  | .otroServicioNoProhibido => false
  | _ => true

def reconoceDerechoHuelgaArt49Innum17 (srv : TipoServicioPublicoArt49Innum18) : Bool :=
  !servicioProhibidoParalizarArt49Innum18 srv

-- Art. 49.19: Legitimación para declarar la huelga (mayoría absoluta de miembros del comité)
def quorumDeclaratoriaHuelgaArt49Innum19 (votosAFavor totalMiembrosComite : Nat) : Bool :=
  totalMiembrosComite > 0 && votosAFavor * 2 > totalMiembrosComite

-- Art. 49.20: Causales de huelga (mora de RMU > 3 meses consecutivos)
def mesesMoraRMUHuelgaArt49Innum20 : Meses := ⟨3⟩

def causalHuelgaValidaArt49Innum20 (causal : CausalHuelgaArt49Innum20) (mesesMoraRMU : Meses) : Bool :=
  match causal with
  | .faltaPagoRMU => mesesMoraRMU.valor > mesesMoraRMUHuelgaArt49Innum20.valor
  | _ => true

-- Art. 49.21: Suspensión de labores solo tras mediación fallida, notificación y 20 días de espera
def diasEsperaHuelgaArt49Innum21 : Dias := ⟨20⟩

def puedeSuspenderLaboresHuelgaArt49Innum21
    (mediacionPreviaSinAcuerdo notificadoAutoridadYMDT : Bool)
    (diasDesdeDeclaratoria : Dias) : Bool :=
  mediacionPreviaSinAcuerdo && notificadoAutoridadYMDT &&
  diasDesdeDeclaratoria.valor > diasEsperaHuelgaArt49Innum21.valor

-- Art. 49.22: Servicios mínimos durante la huelga (48 h para acordar, piso porcentual MDT)
def horasAcuerdoServiciosMinimosArt49Innum22 : Horas := ⟨48⟩

def serviciosMinimosValidosArt49Innum22
    (horasDesdeNotificacion : Horas)
    (acuerdoPartes fijadoPorMDT : Bool)
    (servidoresEnTurno porcentajePisoMDTBps totalNomina : Nat) : Bool :=
  let plazoAcuerdoOk := horasDesdeNotificacion.valor ≤ horasAcuerdoServiciosMinimosArt49Innum22.valor
  let modalidadOk := (acuerdoPartes && plazoAcuerdoOk) || fijadoPorMDT
  let piso := (totalNomina * porcentajePisoMDTBps) / 10000
  modalidadOk && servidoresEnTurno ≥ piso

-- Art. 49.23: Huelga ilegal
def esHuelgaIlegalArt49Innum23
    (causalValida cumplioServiciosMinimos sinDanosNiLesiones sinParalizServicioPublico : Bool) : Bool :=
  !(causalValida && cumplioServiciosMinimos && sinDanosNiLesiones && sinParalizServicioPublico)

-- Art. 49.24: Comisión de integridad de instalaciones (3 delegados)
def integrantesComisionHuelgaArt49Innum24 : Nat := 3

def comisionIntegridadHuelgaValidaArt49Innum24
    (delegadoInstitucion delegadoComite delegadoMDT : Bool) (totalIntegrantes : Nat) : Bool :=
  delegadoInstitucion && delegadoComite && delegadoMDT &&
  totalIntegrantes == integrantesComisionHuelgaArt49Innum24

-- Art. 49.25: Remisión al Tribunal tras terminación por estado de excepción o riesgo de servicio
def requiereRemisionTribunalTrasFinArt49Innum25 (c : CausalTerminacionHuelgaArt49Innum25) : Bool :=
  match c with
  | .estadoDeExcepcion => true
  | .disposicionMDTPorRiesgoServicio => true
  | _ => false

-- Art. 49.26: Garantía de retorno post-huelga
def garantiaRetornoPostHuelgaArt49Innum26 (huelgaTerminada causalCesacionLegal : Bool) : Bool :=
  huelgaTerminada && !causalCesacionLegal

-- Art. 49.28: Plazos de mediación obligatoria (24 h designar mediador, 48 h convocar audiencia, 20 días mediación)
def horasDesignacionMediadorArt49Innum28 : Horas := ⟨24⟩
def horasAnticipacionAudienciaArt49Innum28 : Horas := ⟨48⟩
def terminoMediacionDiasArt49Innum28 : Dias := ⟨20⟩

def mediacionEnPlazosArt49Innum28
    (horasDesignacion horasAnticipacionConvocatoria : Horas) (diasMediacion : Dias) : Bool :=
  horasDesignacion.valor ≤ horasDesignacionMediadorArt49Innum28.valor &&
  horasAnticipacionConvocatoria.valor ≤ horasAnticipacionAudienciaArt49Innum28.valor &&
  diasMediacion.valor ≤ terminoMediacionDiasArt49Innum28.valor

-- Art. 49.29: Remisión al Tribunal de Conciliación y Arbitraje
def procedeRemisionTribunalArt49Innum29 (acuerdoTotalEnMediacion huelgaDeclarada : Bool) : Bool :=
  !acuerdoTotalEnMediacion || huelgaDeclarada

-- Art. 51: Plazo de 15 días de entrega de información por UATH y autonomía de GADs
def plazoEntregaInfoUATHArt51 : Dias := ⟨15⟩

def plazoEntregaInfoMDTValidoArt51 (diasRespuesta : Dias) : Bool :=
  decide (diasRespuesta.valor ≤ plazoEntregaInfoUATHArt51.valor)

def puedeIntervenirMDTEnEntidadArt51 (reg : RegimenInstitucionalArt56) : Bool :=
  match reg with
  | .funcionEjecutivaOCentral => true
  | _ => false

-- Art. 52: Evaluación anual obligatoria del desempeño por la UATH (1 vez al año)
def frecuenciaEvaluacionAnualArt52 : Nat := 1

def frecuenciaEvaluacionUATHValidaArt52 (evaluacionesEnElAnio : Nat) : Bool :=
  evaluacionesEnElAnio ≥ frecuenciaEvaluacionAnualArt52

-- Art. 56: Planificación de talento humano presentada al MDT a los 30 días de Directrices Presupuestarias
def diasPresentacionPlanTHArt56 : Dias := ⟨30⟩

def planificacionTHEnPlazoArt56
    (reg : RegimenInstitucionalArt56) (diasDesdeDirectrices : Dias) : Bool :=
  match reg with
  | .funcionEjecutivaOCentral => diasDesdeDirectrices.valor ≤ diasPresentacionPlanTHArt56.valor
  | _ => true

-- Art. 57: Creación de puestos con informe UATH, dictamen MEF y aprobación MDT
def creacionPuestoValidaArt57
    (reg : RegimenInstitucionalArt56)
    (informeUATH afectaMasaSalarial dictamenMEF aprobacionMDT : Bool) : Bool :=
  match reg with
  | .gobiernoAutonomoDescentralizado => informeUATH
  | .universidadPublica => informeUATH
  | .empresaPublicaLOEP => informeUATH
  | _ => informeUATH && aprobacionMDT && (!afectaMasaSalarial || dictamenMEF)

-- Art. 58: Contratos de servicios ocasionales (tope 20 %, prórroga tras 1 año)
def topeContratosOcasionalesBpsArt58 : PuntosBase := ⟨2000⟩
def aniosNecesidadPermanenteArt58 : Anios := ⟨1⟩

def superaTopeOcasionalesArt58
    (ocasionalesComputables totalPersonal : Nat) (autorizacionPreviaMDT : Bool) : Bool :=
  if autorizacionPreviaMDT then false
  else ocasionalesComputables * 10000 > totalPersonal * topeContratosOcasionalesBpsArt58.valor

def necesidadPasaASerPermanenteArt58 (aniosContratacionMismaNecesidad : Anios) : Bool :=
  decide (aniosContratacionMismaNecesidad.valor ≥ aniosNecesidadPermanenteArt58.valor)

-- Art. 62: Uso obligatorio del subsistema de clasificación del MDT (salvo GADs)
def aplicaClasificadorMDTArt62 (reg : RegimenInstitucionalArt56) : Bool :=
  match reg with
  | .gobiernoAutonomoDescentralizado => false
  | _ => true

-- Art. 64: Cuota 4 % de inclusión (> 25 servidores), multas 5 y 20 SBU, reparto 50/50 MDT/CONADIS
def umbralPersonalInclusionArt64 : Nat := 25
def cuotaInclusionBpsArt64 : PuntosBase := ⟨400⟩
def multaPrimeraInclusionSBUArt64 : SBU := ⟨5⟩
def multaSegundaInclusionSBUArt64 : SBU := ⟨20⟩
def porcentajeMultaMDTBpsArt64 : PuntosBase := ⟨5000⟩
def porcentajeMultaCONADISBpsArt64 : PuntosBase := ⟨5000⟩

def obligadoCuotaInclusionArt64 (totalServidores : Nat) : Bool :=
  decide (totalServidores > umbralPersonalInclusionArt64)

def cumpleCuotaInclusionArt64 (totalServidores personasIncluidas : Nat) : Bool :=
  if totalServidores ≤ umbralPersonalInclusionArt64 then true
  else personasIncluidas * 10000 ≥ totalServidores * cuotaInclusionBpsArt64.valor

def sancionIncumplimientoInclusionArt64
    (totalServidores personasIncluidas reincidenciasPrevias : Nat)
    (poblacionDisponibleCONADIS : Bool) : SancionInclusionArt64 :=
  if cumpleCuotaInclusionArt64 totalServidores personasIncluidas then .sinSancion
  else if reincidenciasPrevias == 0 then .multaPrimera multaPrimeraInclusionSBUArt64
  else if reincidenciasPrevias == 1 then .multaReincidencia multaSegundaInclusionSBUArt64
  else if poblacionDisponibleCONADIS then .remocionODestitucion
  else .multaReincidencia multaSegundaInclusionSBUArt64

def distribuirMultaInclusionArt64 (multaCentavos : CentavosUSD) : CentavosUSD × CentavosUSD :=
  (⟨aplicarPuntosBase multaCentavos.valor porcentajeMultaMDTBpsArt64⟩,
   ⟨aplicarPuntosBase multaCentavos.valor porcentajeMultaCONADISBpsArt64⟩)

-- ============================================================================
-- 4. Clasificación exhaustiva 100 % (85/85 unidades; 0 .pendiente_granular)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-2"
    , categoria := .no_operativa
    , resumen := "Disposición programática sobre los objetivos generales del servicio público y la carrera administrativa."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4"
    , categoria := .definicion
    , resumen := "Definición legal de servidora o servidor público en el sector público."
    , funcionesAsociadas := ["DefinicionServidorPublicoArt4"] }
  , { unidadId := "art-4-1"
    , categoria := .regla_derrotable
    , resumen := "Medidas de protección (traslado provisional o licencia remunerada con reserva) al denunciante o testigo de corrupción."
    , funcionesAsociadas := ["evaluarProteccionDenuncianteArt4_1"] }
  , { unidadId := "art-4-1-innum-1"
    , categoria := .estandar_abierto { unidadId := "art-4-1-innum-1", conceptoIndeterminado := "oportuna y debida protección", motivoAbstencion := "Deber general cualitativo de protección judicial y administrativa sin umbral numérico.", autoridadInterprete := "Jueces competentes y autoridades administrativas" }
    , resumen := "Obligación de funcionarios judiciales y administrativos de brindar oportuna y debida protección."
    , funcionesAsociadas := [] }
  , { unidadId := "art-4-1-innum-2"
    , categoria := .regla_determinista
    , resumen := "Regla de interpretación más favorable a las y los servidores públicos en caso de duda sobre el alcance de la ley."
    , funcionesAsociadas := ["aplicarInterpretacionFavorableArt4_1Innum2"] }
  , { unidadId := "art-5"
    , categoria := .regla_derrotable
    , resumen := "Requisitos de ingreso al servicio público: edad mínima 18 años, máximo 2 pensiones alimenticias, concurso y 5 años de residencia para extranjeros en carrera."
    , funcionesAsociadas := ["cumpleIngresoServicioPublicoArt5"] }
  , { unidadId := "art-7"
    , categoria := .regla_derrotable
    , resumen := "Nulidad de nombramientos incursos en nepotismo, destitución y responsabilidad solidaria salvo advertencia escrita previa de la UATH."
    , funcionesAsociadas := ["evaluarResponsabilidadNepotismoArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de inscribir nombramientos de administradores de fondos u ordenadores de gasto hasta 4.º grado de consanguinidad o 2.º de afinidad con autoridades de la CGE."
    , funcionesAsociadas := ["prohibidoRegistroPorParentescoCGEArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Inhabilidad especial por mora con el Estado o entidades con ≥ 50 % de recursos públicos o deudas exigibles ≥ 1 año, derrotada por convenio declarado."
    , funcionesAsociadas := ["incurreInhabilidadMoraArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_determinista
    , resumen := "Prohibición absoluta de ejercer cargo público por sentencias ejecutoriadas tasadas, créditos vinculados ilegales o bienes en paraísos fiscales."
    , funcionesAsociadas := ["prohibidoPorSentenciaOParaisoFiscalArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Remoción de servidor impedido en plazo máximo de 45 días por autoridad nominadora o por el Contralor General del Estado."
    , funcionesAsociadas := ["evaluarPlazoRemocionImpedidoArt11", "procedeRemocionDirectaCGEArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de desempeñar más de un cargo público, con excepciones de docencia universitaria, músicos, delegaciones no remuneradas y vocales parroquiales."
    , funcionesAsociadas := ["puedeDesempenarCargosSimultaneosArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Remoción y pérdida de hecho de todos los puestos por desempeño simultáneo prohibido."
    , funcionesAsociadas := ["sancionPluriempleoArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_derrotable
    , resumen := "Condiciones de devolución de indemnización por supresión de puesto, retiro voluntario o compra de renuncia para reingreso al sector público."
    , funcionesAsociadas := ["montoDevolucionReingresoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Prohibición de reingreso al sector público por 2 años tras destitución y prohibición perpetua respecto de la misma institución."
    , funcionesAsociadas := ["puedeReingresarTrasDestitucionArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Término de 15 días desde la notificación para posesionarse del cargo público bajo pena de caducidad."
    , funcionesAsociadas := ["estadoPosesionNombramientoArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_mixta
    , resumen := "Clases de nombramientos, períodos de prueba (3 meses ingreso, máximo 6 meses ascenso) y protección de provisionales en situación prioritaria."
    , funcionesAsociadas := ["evaluarPeriodoPruebaArt17", "puedeCesarProvisionalProtegidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Plazo de 15 días para registro de nombramientos en la UATH y régimen registral de contratos ocasionales."
    , funcionesAsociadas := ["registroNombramientoEnPlazoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Obligación de señalar domicilio y dirección electrónica para notificaciones al inscribir nombramiento o contrato."
    , funcionesAsociadas := ["cumpleRegistroDomicilioArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Prohibición al registrador de inscribir nombramientos o contratos que incumplan requisitos legales."
    , funcionesAsociadas := ["habilitadoParaInscripcionArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Obligación previa de rendir caución para custodios de recursos públicos y prohibición de ser garantes a altas autoridades."
    , funcionesAsociadas := ["debePrestarCaucionArt21", "prohibidoSerGaranteCaucionArt21"] }
  , { unidadId := "art-23"
    , categoria := .regla_mixta
    , resumen := "Derechos irrenunciables: 30 días post-servicio militar, restitución en 5 días tras sentencia favorable y cuidado infantil hasta 5 años."
    , funcionesAsociadas := ["plazoRestitucionPostMilitarArt23", "evaluarRestitucionPorSentenciaArt23", "tieneDerechoCuidadoInfantilArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Prohibiciones a los servidores públicos, incluyendo privilegios familiares hasta 4.º grado de consanguinidad o 2.º de afinidad y paraísos fiscales."
    , funcionesAsociadas := ["incurreEnProhibicionArt24"] }
  , { unidadId := "art-24-1"
    , categoria := .no_operativa
    , resumen := "Norma meramente remisiva que dispone sancionar el incumplimiento del Art. 24 conforme a la ley y reglamento."
    , funcionesAsociadas := [] }
  , { unidadId := "art-26"
    , categoria := .no_operativa
    , resumen := "Norma general habilitante de licencias o permisos ocasionales con remisión a las disposiciones de la Ley."
    , funcionesAsociadas := [] }
  , { unidadId := "art-27"
    , categoria := .regla_determinista
    , resumen := "Licencias con remuneración: enfermedad/rehab 3+3 meses, maternidad 12 semanas (+10 días múltiple), paternidad 15 (+5/+8/25), adopción 30, hospitalización 25, calamidad 8/3 y matrimonio 3 días."
    , funcionesAsociadas := ["mesesMaxEnfermedadYRehabArt27", "diasLicenciaMaternidadArt27", "diasLicenciaPaternidadArt27", "diasLicenciaEventoArt27", "diasLicenciaCalamidadArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_derrotable
    , resumen := "Licencias sin remuneración: 15 días jefe, 60 autoridad, posgrado ≥ 2 años de servicio, cuidado hijos hasta 12 meses dentro de 15 meses, cesantía en 3 días / entrega día 61."
    , funcionesAsociadas := ["maxDiasLicenciaSinRemuneracionArt28", "elegibleLicenciaPosgradoArt28", "evaluarLicenciaCuidadoHijosArt28"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Comisión de servicios con remuneración para carrera con ≥ 1 año de servicio hasta por 2 años (o duración de posgrado)."
    , funcionesAsociadas := ["puedeComisionConRemuneracionArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_derrotable
    , resumen := "Comisión de servicios sin remuneración hasta por 6 años para carrera con ≥ 1 año, con exclusión de NJS, provisionales y ocasionales."
    , funcionesAsociadas := ["puedeComisionSinRemuneracionArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_determinista
    , resumen := "Reintegro inmediato obligatorio y prohibición de acumular licencias, salvo vacaciones hasta por 2 períodos."
    , funcionesAsociadas := ["esAcumulableLicenciaArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Permisos sin cargo a vacaciones: 3 horas/día estudios (no jornada especial), 2 horas/día recién nacido por 15 meses y 2 horas/día cuidado familiar (4.º/2.º)."
    , funcionesAsociadas := ["horasPermisoDiarioArt33", "tieneDerechoPermisoCuidadoFamiliarArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Permisos imputables a vacaciones siempre que no excedan el saldo disponible al momento de la solicitud."
    , funcionesAsociadas := ["permisoImputableAVacacionesValidoArt34"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Requisitos del traslado de puesto: igual remuneración y cumplimiento de perfil del puesto de destino."
    , funcionesAsociadas := ["trasladoValidoArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_derrotable
    , resumen := "Traspaso de puesto con partida presupuestaria, requiriendo informe UATH y, si es interinstitucional, aprobación MDT y dictamen MEF ante aumento de masa salarial."
    , funcionesAsociadas := ["requisitosTraspasoPuestoArt37"] }
  , { unidadId := "art-39"
    , categoria := .regla_derrotable
    , resumen := "Intercambio voluntario de puestos de igual nivel por enfermedad, estado civil o seguridad, bajo prohibición absoluta de pago."
    , funcionesAsociadas := ["intercambioVoluntarioValidoArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Requerimiento de aceptación escrita del servidor para traspaso, cambio o intercambio fuera de su domicilio civil."
    , funcionesAsociadas := ["cambioFueraDomicilioValidoArt40"] }
  , { unidadId := "art-41"
    , categoria := .regla_determinista
    , resumen := "Responsabilidad administrativa independiente de acciones civiles o penales (no excluyente) con garantía obligatoria de debido proceso."
    , funcionesAsociadas := ["responsabilidadAdminIndependienteArt41"] }
  , { unidadId := "art-42"
    , categoria := .regla_mixta
    , resumen := "Clasificación de faltas disciplinarias en leves (verbal/escrita/multa) y graves (suspensión/destitución), considerando la reincidencia leve como falta grave."
    , funcionesAsociadas := ["clasificarFaltaDisciplinariaArt42", "sancionAdmisibleParaFaltaArt42"] }
  , { unidadId := "art-43-innum-1"
    , categoria := .regla_determinista
    , resumen := "Transferencia del 100 % de la multa disciplinaria al comité de servidores públicos: 50 % para capacitación y 50 % para gastos de la organización."
    , funcionesAsociadas := ["distribuirMultaComiteArt43Innum1"] }
  , { unidadId := "art-44"
    , categoria := .regla_mixta
    , resumen := "Competencia del Ministerio del Trabajo para sustanciar sumario administrativo oral y motivado por faltas graves bajo debido proceso e in dubio pro servidor."
    , funcionesAsociadas := ["competenciaSumarioMDTArt44"] }
  , { unidadId := "art-45"
    , categoria := .regla_determinista
    , resumen := "Continuación del sumario administrativo iniciado aun cuando el servidor presente su renuncia."
    , funcionesAsociadas := ["sumarioContinuaTrasRenunciaArt45"] }
  , { unidadId := "art-46"
    , categoria := .regla_determinista
    , resumen := "Acción contencioso administrativa ante suspensión o destitución, liquidación neta de haberes y pago dentro de término máximo de 60 días."
    , funcionesAsociadas := ["calculoPagoRestitucionArt46", "plazoPagoRestitucionEnTerminoArt46"] }
  , { unidadId := "art-47"
    , categoria := .regla_determinista
    , resumen := "Catálogo taxativo de causales de cesación definitiva de funciones y carácter no sancionatorio de la remoción."
    , funcionesAsociadas := ["esCesacionSinSancionArt47"] }
  , { unidadId := "art-49"
    , categoria := .regla_determinista
    , resumen := "Inhabilitación para puesto público de quien fuere destituido tras sumario por indebida administración o custodia de recursos o bienes públicos."
    , funcionesAsociadas := ["inhabilitadoPorDestitucionRecursosArt49"] }
  , { unidadId := "art-49-innum-1"
    , categoria := .regla_determinista
    , resumen := "Derecho de organización sin autorización previa y exclusión de Fuerza Pública, elección popular, nominadoras, período fijo, libre remoción y ocasionales."
    , funcionesAsociadas := ["tieneDerechoOrganizacionArt49Innum1"] }
  , { unidadId := "art-49-innum-2"
    , categoria := .regla_determinista
    , resumen := "Independencia organizativa frente a injerencia estatal y disolución exclusivamente por sentencia judicial."
    , funcionesAsociadas := ["disolucionValidaOrganizacionArt49Innum2"] }
  , { unidadId := "art-49-innum-3"
    , categoria := .regla_determinista
    , resumen := "Libertad individual de constituir, afiliarse, retirarse, elegir y ser elegido en organizaciones de servidores públicos."
    , funcionesAsociadas := ["derechoAfiliacionYParticipacionArt49Innum3"] }
  , { unidadId := "art-49-innum-4"
    , categoria := .regla_determinista
    , resumen := "Prohibición de actos discriminatorios o separación del servidor por afiliación o actividad sindical."
    , funcionesAsociadas := ["actoDiscriminacionSindicalProhibidoArt49Innum4"] }
  , { unidadId := "art-49-innum-5"
    , categoria := .regla_determinista
    , resumen := "Representación por comité institucional cuyas afiliadas y afiliados alcancen al menos la mitad más uno de los servidores."
    , funcionesAsociadas := ["cumpleQuorumComiteArt49Innum5"] }
  , { unidadId := "art-49-innum-6"
    , categoria := .regla_determinista
    , resumen := "Elección universal, directa y secreta de directiva integrada exclusivamente por servidores de carrera afiliados de la misma institución."
    , funcionesAsociadas := ["elegibleDirectivaComiteArt49Innum6"] }
  , { unidadId := "art-49-innum-7"
    , categoria := .definicion
    , resumen := "Catálogo conceptual de atribuciones del comité de las y los servidores públicos."
    , funcionesAsociadas := ["AtribucionComiteArt49Innum7"] }
  , { unidadId := "art-49-innum-8"
    , categoria := .regla_determinista
    , resumen := "Obligaciones de rendición de cuentas anual y uso responsable de permisos por dirigentes del comité."
    , funcionesAsociadas := ["cumpleObligacionesDirigenteArt49Innum8"] }
  , { unidadId := "art-49-innum-9"
    , categoria := .regla_determinista
    , resumen := "Requisitos mínimos del acta constitutiva del comité de servidoras y servidores públicos."
    , funcionesAsociadas := ["actaConstitucionValidaArt49Innum9"] }
  , { unidadId := "art-49-innum-10"
    , categoria := .regla_determinista
    , resumen := "Contenido mínimo obligatorio de los estatutos del comité de servidoras y servidores públicos."
    , funcionesAsociadas := ["estatutosComiteValidosArt49Innum10"] }
  , { unidadId := "art-49-innum-11"
    , categoria := .regla_determinista
    , resumen := "Aportación máxima del 1 % de la RMU con autorización expresa y prohibición de financiar sedes sociales con fondos públicos."
    , funcionesAsociadas := ["aporteComiteValidoArt49Innum11"] }
  , { unidadId := "art-49-innum-12"
    , categoria := .regla_determinista
    , resumen := "Registro ante el MDT y protección de dirigentes vigente desde el momento de constitución del comité."
    , funcionesAsociadas := ["dirigenteProtegidoDesdeConstitucionArt49Innum12"] }
  , { unidadId := "art-49-innum-13"
    , categoria := .definicion
    , resumen := "Enumeración conceptual de materias tratables en el mecanismo de diálogo social."
    , funcionesAsociadas := ["MateriaDialogoSocialArt49Innum13"] }
  , { unidadId := "art-49-innum-14"
    , categoria := .regla_derrotable
    , resumen := "Plazos del diálogo social: convocatoria en 48 horas, desarrollo en máximo 30 días prorrogables por 15 días e informe al MDT en 5 días."
    , funcionesAsociadas := ["convocatoriaDialogoEnTerminoArt49Innum14", "dialogoSocialEnPlazoArt49Innum14", "informeDialogoEnTerminoArt49Innum14"] }
  , { unidadId := "art-49-innum-15"
    , categoria := .regla_determinista
    , resumen := "Sometimiento de controversias de diálogo social a mediación obligatoria y, en defecto de acuerdo, al Tribunal de Conciliación y Arbitraje."
    , funcionesAsociadas := ["viaControversiaDialogoArt49Innum15"] }
  , { unidadId := "art-49-innum-16"
    , categoria := .no_operativa
    , resumen := "Disposición orgánica de seguimiento y control del Ministerio del Trabajo sobre resultados del diálogo social."
    , funcionesAsociadas := [] }
  , { unidadId := "art-49-innum-17"
    , categoria := .regla_determinista
    , resumen := "Reconocimiento del derecho de huelga en instituciones estatales donde no esté prohibida la paralización."
    , funcionesAsociadas := ["reconoceDerechoHuelgaArt49Innum17"] }
  , { unidadId := "art-49-innum-18"
    , categoria := .regla_determinista
    , resumen := "Prohibición constitucional de paralizar servicios públicos esenciales enumerados, incluidos sus servicios administrativos."
    , funcionesAsociadas := ["servicioProhibidoParalizarArt49Innum18"] }
  , { unidadId := "art-49-innum-19"
    , categoria := .regla_determinista
    , resumen := "Legitimación del comité para declarar huelga por decisión de la mayoría absoluta de sus miembros."
    , funcionesAsociadas := ["quorumDeclaratoriaHuelgaArt49Innum19"] }
  , { unidadId := "art-49-innum-20"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de huelga, incluida la falta de pago de RMU por más de 3 meses consecutivos."
    , funcionesAsociadas := ["causalHuelgaValidaArt49Innum20"] }
  , { unidadId := "art-49-innum-21"
    , categoria := .regla_determinista
    , resumen := "Mediación previa obligatoria, notificación y suspensión de labores únicamente después de 20 días de declarada la huelga."
    , funcionesAsociadas := ["puedeSuspenderLaboresHuelgaArt49Innum21"] }
  , { unidadId := "art-49-innum-22"
    , categoria := .regla_derrotable
    , resumen := "Acuerdo de servicios mínimos dentro de 48 horas no inferior al piso porcentual del MDT, o fijación subsidiaria por el MDT."
    , funcionesAsociadas := ["serviciosMinimosValidosArt49Innum22"] }
  , { unidadId := "art-49-innum-23"
    , categoria := .regla_determinista
    , resumen := "Supuestos de huelga ilegal por paralización prohibida, incumplimiento de servicios mínimos o daños/lesiones."
    , funcionesAsociadas := ["esHuelgaIlegalArt49Innum23"] }
  , { unidadId := "art-49-innum-24"
    , categoria := .regla_determinista
    , resumen := "Desarrollo pacífico de la huelga en instalaciones y comisión previa de 3 delegados (institución, comité y MDT)."
    , funcionesAsociadas := ["comisionIntegridadHuelgaValidaArt49Innum24"] }
  , { unidadId := "art-49-innum-25"
    , categoria := .regla_determinista
    , resumen := "Causales de terminación de la huelga y remisión forzosa al Tribunal tras estado de excepción o riesgo de servicio."
    , funcionesAsociadas := ["requiereRemisionTribunalTrasFinArt49Innum25"] }
  , { unidadId := "art-49-innum-26"
    , categoria := .regla_determinista
    , resumen := "Garantía de retorno de los servidores tras la huelga sin separación salvo causal legal de cesación."
    , funcionesAsociadas := ["garantiaRetornoPostHuelgaArt49Innum26"] }
  , { unidadId := "art-49-innum-27"
    , categoria := .definicion
    , resumen := "Definición de conflicto colectivo y establecimiento de mediación obligatoria y conciliación/arbitraje."
    , funcionesAsociadas := ["DefinicionConflictoColectivoArt49Innum27"] }
  , { unidadId := "art-49-innum-28"
    , categoria := .regla_determinista
    , resumen := "Plazos de mediación obligatoria: 24 horas designación de mediador, 48 horas antelación de audiencia y 20 días de término."
    , funcionesAsociadas := ["mediacionEnPlazosArt49Innum28"] }
  , { unidadId := "art-49-innum-29"
    , categoria := .regla_determinista
    , resumen := "Remisión al Tribunal de Conciliación y Arbitraje ante falta de acuerdo total o declaratoria de huelga."
    , funcionesAsociadas := ["procedeRemisionTribunalArt49Innum29"] }
  , { unidadId := "art-50"
    , categoria := .no_operativa
    , resumen := "Asignación orgánica general de competencias al Ministerio del Trabajo y a las Unidades de Administración del Talento Humano."
    , funcionesAsociadas := [] }
  , { unidadId := "art-51"
    , categoria := .regla_mixta
    , resumen := "Competencias del MDT: remisión de información en 15 días por UATH y límites de intervención frente a autonomía de GADs."
    , funcionesAsociadas := ["plazoEntregaInfoMDTValidoArt51", "puedeIntervenirMDTEnEntidadArt51"] }
  , { unidadId := "art-52"
    , categoria := .regla_mixta
    , resumen := "Atribuciones de las UATH, incluida la evaluación anual obligatoria del desempeño (1 vez al año)."
    , funcionesAsociadas := ["frecuenciaEvaluacionUATHValidaArt52"] }
  , { unidadId := "art-53"
    , categoria := .definicion
    , resumen := "Definición conceptual del Sistema Integrado de Desarrollo del Talento Humano del Sector Público."
    , funcionesAsociadas := ["DefinicionSistemaIntegradoArt53"] }
  , { unidadId := "art-54"
    , categoria := .definicion
    , resumen := "Conformación estructural del Sistema Integrado por sus subsistemas técnicos."
    , funcionesAsociadas := ["SubsistemaTalentoHumanoArt54"] }
  , { unidadId := "art-55"
    , categoria := .definicion
    , resumen := "Definición conceptual del Subsistema de Planificación del Talento Humano."
    , funcionesAsociadas := ["DefinicionPlanificacionTHArt55"] }
  , { unidadId := "art-56"
    , categoria := .regla_determinista
    , resumen := "Presentación de planificación anual de talento humano al MDT 30 días después de Directrices Presupuestarias, con exclusiones."
    , funcionesAsociadas := ["planificacionTHEnPlazoArt56"] }
  , { unidadId := "art-57"
    , categoria := .regla_determinista
    , resumen := "Aprobación de creación de puestos por el MDT con informe UATH y dictamen MEF si afecta masa salarial, salvo GADs, universidades y LOEP."
    , funcionesAsociadas := ["creacionPuestoValidaArt57"] }
  , { unidadId := "art-58"
    , categoria := .regla_derrotable
    , resumen := "Contratos de servicios ocasionales: tope máximo 20 % del personal (salvo excepciones y autorización MDT) y necesidad permanente tras 1 año."
    , funcionesAsociadas := ["superaTopeOcasionalesArt58", "necesidadPasaASerPermanenteArt58"] }
  , { unidadId := "art-61"
    , categoria := .definicion
    , resumen := "Definición y criterios técnicos del Subsistema de Clasificación de Puestos."
    , funcionesAsociadas := ["CriterioClasificacionPuestoArt61"] }
  , { unidadId := "art-62"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad del clasificador diseñado por el MDT en movimientos de personal y presupuestos, con autonomía para GADs."
    , funcionesAsociadas := ["aplicaClasificadorMDTArt62"] }
  , { unidadId := "art-64"
    , categoria := .regla_derrotable
    , resumen := "Inclusión laboral del 4 % para entidades con > 25 servidores, multas de 5 y 20 SBU o destitución, y reparto 50 % MDT / 50 % CONADIS."
    , funcionesAsociadas := ["obligadoCuotaInclusionArt64", "cumpleCuotaInclusionArt64", "sancionIncumplimientoInclusionArt64", "distribuirMultaInclusionArt64"] }
  ]

-- ============================================================================
-- 5. Cobertura 100 % y teoremas universales sustantivos (thm_*)
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_destituido_nunca_reingresa_misma_institucion_art15 :
    ∀ (a : Anios), puedeReingresarTrasDestitucionArt15 true true a = false := by
  intro a
  rfl

theorem thm_provisional_o_docencia_sin_devolucion_art14 :
    ∀ (c : CausaIndemnizacionPreviaArt14) (ind rmu : CentavosUSD) (m : Meses),
      montoDevolucionReingresoArt14 c .nombramientoProvisionalOLibreNombramiento ind rmu m = ⟨0⟩ ∧
      montoDevolucionReingresoArt14 c .docenciaOInvestigacionOFormacion ind rmu m = ⟨0⟩ := by
  intro c ind rmu m
  exact ⟨rfl, rfl⟩

theorem thm_en_ejercicio_no_procede_inhabilidad_mora_art9 :
    ∀ (mora inc conv : Bool) (bps : PuntosBase) (anios : Anios),
      incurreInhabilidadMoraArt9 true mora bps anios inc conv = .habilitado := by
  intro mora inc conv bps anios
  rfl

theorem thm_sancion_grave_no_admite_amonestacion_ni_multa_art42 :
    ∀ (s : SancionDisciplinariaArt42),
      s ≠ .suspensionTemporal → s ≠ .destitucion →
      sancionAdmisibleParaFaltaArt42 .grave s = false := by
  intro s h1 h2
  cases s with
  | amonestacionVerbal => rfl
  | amonestacionEscrita => rfl
  | multaAdministrativa => rfl
  | suspensionTemporal => exact False.elim (h1 rfl)
  | destitucion => exact False.elim (h2 rfl)

theorem thm_servicio_esencial_siempre_prohibido_paralizar_art49_18 :
    ∀ (srv : TipoServicioPublicoArt49Innum18),
      srv ≠ .otroServicioNoProhibido →
      reconoceDerechoHuelgaArt49Innum17 srv = false := by
  intro srv h
  cases srv <;> first | rfl | exact False.elim (h rfl)

theorem thm_disolucion_sindical_sin_sentencia_invalida_art49_2 :
    disolucionValidaOrganizacionArt49Innum2 false = false := by
  rfl

theorem thm_licencia_enfermedad_y_rehab_acotada_6_meses_art27 :
    ∀ (inc : Bool), (mesesMaxEnfermedadYRehabArt27 inc).valor ≤ 6 := by
  intro inc
  cases inc <;> decide

theorem thm_quorum_inclusion_exime_hasta_25_servidores_art64 :
    ∀ (n p : Nat), n ≤ 25 → cumpleCuotaInclusionArt64 n p = true := by
  intro n p hn
  unfold cumpleCuotaInclusionArt64 umbralPersonalInclusionArt64
  simp [hn]

theorem thm_sin_autorizacion_ocasional_20pct_monotono_art58 :
    ∀ (o1 o2 tot : Nat),
      o1 ≤ o2 →
      superaTopeOcasionalesArt58 o1 tot false = true →
      superaTopeOcasionalesArt58 o2 tot false = true := by
  intro o1 o2 tot hle h1
  unfold superaTopeOcasionalesArt58 topeContratosOcasionalesBpsArt58 at *
  dsimp at *
  simp only [decide_eq_true_eq] at *
  have hmul : o1 * 10000 ≤ o2 * 10000 := Nat.mul_le_mul_right 10000 hle
  omega

-- ============================================================================
-- 6. Pruebas exhaustivas de fronteras numéricas (x-1, x, x+1) y cobertura
-- ============================================================================

example :
    -- Art. 4.1 y 4.1 innum. 2
    evaluarProteccionDenuncianteArt4_1 true true true true = .trasladoProvisionalMismoGradoYDomicilio ∧
    evaluarProteccionDenuncianteArt4_1 true true true false = .licenciaRemuneradaConReservaPuesto ∧
    evaluarProteccionDenuncianteArt4_1 false true true true = .noAplica ∧
    aplicarInterpretacionFavorableArt4_1Innum2 true true = true ∧
    aplicarInterpretacionFavorableArt4_1Innum2 true false = false ∧
    -- Art. 5 fronteras: edad 17/18/19, pensiones 1/2/3, residencia 4/5/6
    cumpleIngresoServicioPublicoArt5 ⟨17⟩ 2 true true true true true .carreraConcurso true false true ⟨0⟩ = false ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 2 true true true true true .carreraConcurso true false true ⟨0⟩ = true ∧
    cumpleIngresoServicioPublicoArt5 ⟨19⟩ 2 true true true true true .carreraConcurso true false true ⟨0⟩ = true ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 3 true true true true true .carreraConcurso true false true ⟨0⟩ = false ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 1 true true true true true .carreraConcurso true false true ⟨0⟩ = true ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 0 true true true true true .carreraConcurso true true true ⟨4⟩ = false ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 0 true true true true true .carreraConcurso true true true ⟨5⟩ = true ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 0 true true true true true .carreraConcurso true true true ⟨6⟩ = true ∧
    cumpleIngresoServicioPublicoArt5 ⟨18⟩ 0 true true true true true .libreNombramientoYRemocion false true true ⟨0⟩ = true ∧
    -- Art. 7 y Art. 8 fronteras: consang 4/5, afinidad 2/3
    evaluarResponsabilidadNepotismoArt7 true true = .nombramientoNuloYResponsabilidadSolidaria true ∧
    evaluarResponsabilidadNepotismoArt7 false false = .sinInfraccion ∧
    prohibidoRegistroPorParentescoCGEArt8 true 4 0 = true ∧
    prohibidoRegistroPorParentescoCGEArt8 true 5 0 = false ∧
    prohibidoRegistroPorParentescoCGEArt8 true 0 2 = true ∧
    prohibidoRegistroPorParentescoCGEArt8 true 0 3 = false ∧
    -- Art. 9 fronteras: 4999/5000/5001 bps y 0/1/2 años
    incurreInhabilidadMoraArt9 false false ⟨4999⟩ ⟨0⟩ false false = .habilitado ∧
    incurreInhabilidadMoraArt9 false false ⟨5000⟩ ⟨0⟩ false false = .inhabilitadoPorMora ∧
    incurreInhabilidadMoraArt9 false false ⟨5001⟩ ⟨0⟩ false true = .habilitadoConConvenioDeclarado ∧
    incurreInhabilidadMoraArt9 false false ⟨0⟩ ⟨1⟩ false false = .inhabilitadoPorMora ∧
    incurreInhabilidadMoraArt9 false false ⟨0⟩ ⟨2⟩ false false = .inhabilitadoPorMora ∧
    -- Art. 10, 11 (44/45/46), 12, 13
    prohibidoPorSentenciaOParaisoFiscalArt10 false false false true = true ∧
    prohibidoPorSentenciaOParaisoFiscalArt10 false false false false = false ∧
    evaluarPlazoRemocionImpedidoArt11 ⟨0⟩ ⟨45⟩ false = false ∧
    evaluarPlazoRemocionImpedidoArt11 ⟨0⟩ ⟨46⟩ false = true ∧
    procedeRemocionDirectaCGEArt11 false ⟨45⟩ false = false ∧
    procedeRemocionDirectaCGEArt11 false ⟨46⟩ false = true ∧
    procedeRemocionDirectaCGEArt11 true ⟨46⟩ false = false ∧
    puedeDesempenarCargosSimultaneosArt12 2 .ninguna true = false ∧
    puedeDesempenarCargosSimultaneosArt12 2 .docenciaUniversitariaSinInterferencia true = true ∧
    sancionPluriempleoArt13 true = true := by
  decide

example :
    -- Art. 14, 15 (1/2/3), 16 (14/15/16)
    montoDevolucionReingresoArt14 .supresionPuesto .puestoCarreraOPermanente ⟨500000⟩ ⟨100000⟩ ⟨3⟩ = ⟨200000⟩ ∧
    montoDevolucionReingresoArt14 .retiroVoluntarioOCompraRenuncia .puestoCarreraOPermanente ⟨500000⟩ ⟨100000⟩ ⟨3⟩ = ⟨500000⟩ ∧
    puedeReingresarTrasDestitucionArt15 true false ⟨1⟩ = false ∧
    puedeReingresarTrasDestitucionArt15 true false ⟨2⟩ = true ∧
    puedeReingresarTrasDestitucionArt15 true false ⟨3⟩ = true ∧
    estadoPosesionNombramientoArt16 ⟨14⟩ true = .enTermino ∧
    estadoPosesionNombramientoArt16 ⟨15⟩ true = .enTermino ∧
    estadoPosesionNombramientoArt16 ⟨16⟩ true = .caducado ∧
    -- Art. 17 fronteras: 2/3/4 y 5/6/7; Art. 18: 14/15/16; Art. 19, 20, 21
    evaluarPeriodoPruebaArt17 .provisionalPruebaIngreso ⟨2⟩ false false = .mantenerEnPrueba ∧
    evaluarPeriodoPruebaArt17 .provisionalPruebaIngreso ⟨3⟩ false false = .otorgarNombramientoDefinitivo ∧
    evaluarPeriodoPruebaArt17 .provisionalPruebaIngreso ⟨3⟩ true false = .cesarEnElPuesto ∧
    evaluarPeriodoPruebaArt17 .provisionalPruebaAscenso ⟨5⟩ false false = .mantenerEnPrueba ∧
    evaluarPeriodoPruebaArt17 .provisionalPruebaAscenso ⟨6⟩ false false = .otorgarNombramientoDefinitivo ∧
    evaluarPeriodoPruebaArt17 .provisionalPruebaAscenso ⟨4⟩ true false = .reintegrarPuestoYRemuneracionAnterior ∧
    puedeCesarProvisionalProtegidoArt17 true true false false = false ∧
    registroNombramientoEnPlazoArt18 ⟨14⟩ = true ∧
    registroNombramientoEnPlazoArt18 ⟨15⟩ = true ∧
    registroNombramientoEnPlazoArt18 ⟨16⟩ = false ∧
    cumpleRegistroDomicilioArt19 true true = true ∧
    habilitadoParaInscripcionArt20 true = true ∧
    debePrestarCaucionArt21 true = true ∧
    prohibidoSerGaranteCaucionArt21 true = true ∧
    -- Art. 23 fronteras: 29/30/31, 4/5/6, 4/5/6; Art. 24: 4/5, 2/3
    plazoRestitucionPostMilitarArt23 ⟨30⟩ = true ∧
    plazoRestitucionPostMilitarArt23 ⟨31⟩ = false ∧
    evaluarRestitucionPorSentenciaArt23 ⟨5⟩ true = true ∧
    evaluarRestitucionPorSentenciaArt23 ⟨6⟩ true = false ∧
    tieneDerechoCuidadoInfantilArt23 ⟨5⟩ = true ∧
    tieneDerechoCuidadoInfantilArt23 ⟨6⟩ = false ∧
    incurreEnProhibicionArt24 false false false false 4 0 false = true ∧
    incurreEnProhibicionArt24 false false false false 5 0 false = false ∧
    incurreEnProhibicionArt24 false false false false 0 2 false = true ∧
    incurreEnProhibicionArt24 false false false false 0 3 false = false := by
  decide

example :
    -- Art. 27 fronteras: 3+3, 84/94, 15/20/23/25, 30/25/3, 8/3
    mesesMaxEnfermedadYRehabArt27 false = ⟨3⟩ ∧
    mesesMaxEnfermedadYRehabArt27 true = ⟨6⟩ ∧
    diasLicenciaMaternidadArt27 false = ⟨84⟩ ∧
    diasLicenciaMaternidadArt27 true = ⟨94⟩ ∧
    diasLicenciaPaternidadArt27 .partoNormal = ⟨15⟩ ∧
    diasLicenciaPaternidadArt27 .cesareaOMultiple = ⟨20⟩ ∧
    diasLicenciaPaternidadArt27 .prematuroOCuidadoEspecial = ⟨23⟩ ∧
    diasLicenciaPaternidadArt27 .cesareaOMultipleYPrematuro = ⟨28⟩ ∧
    diasLicenciaPaternidadArt27 .enfermedadDegenerativaODiscapacidadSevera = ⟨25⟩ ∧
    responsabilidadAdminIndependienteArt41 true true = true ∧
    responsabilidadAdminIndependienteArt41 true false = true ∧
    responsabilidadAdminIndependienteArt41 false true = false ∧
    diasLicenciaEventoArt27 .adopcion = ⟨30⟩ ∧
    diasLicenciaEventoArt27 .hijoHospitalizadoODegenerativo = ⟨25⟩ ∧
    diasLicenciaEventoArt27 .matrimonio = ⟨3⟩ ∧
    diasLicenciaCalamidadArt27 .nucleoOPropiedadGrave = ⟨8⟩ ∧
    diasLicenciaCalamidadArt27 .otroParienteSegundoGrado = ⟨3⟩ ∧
    -- Art. 28 fronteras: 15/60, 1/2/3, 12/15/3/61
    maxDiasLicenciaSinRemuneracionArt28 false = ⟨15⟩ ∧
    maxDiasLicenciaSinRemuneracionArt28 true = ⟨60⟩ ∧
    elegibleLicenciaPosgradoArt28 ⟨1⟩ true = false ∧
    elegibleLicenciaPosgradoArt28 ⟨2⟩ true = true ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨15⟩ ⟨12⟩ ⟨3⟩ ⟨61⟩ = true ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨16⟩ ⟨12⟩ ⟨3⟩ ⟨61⟩ = false ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨15⟩ ⟨13⟩ ⟨3⟩ ⟨61⟩ = false ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨15⟩ ⟨12⟩ ⟨4⟩ ⟨61⟩ = false ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨15⟩ ⟨12⟩ ⟨3⟩ ⟨60⟩ = false ∧
    evaluarLicenciaCuidadoHijosArt28 ⟨15⟩ ⟨12⟩ ⟨3⟩ ⟨62⟩ = false := by
  decide

example :
    -- Art. 30, 31, 32, 33, 34, 36, 37, 39, 40
    puedeComisionConRemuneracionArt30 true true true ⟨0⟩ ⟨2⟩ false = false ∧
    puedeComisionConRemuneracionArt30 true true true ⟨1⟩ ⟨2⟩ false = true ∧
    puedeComisionConRemuneracionArt30 true true true ⟨1⟩ ⟨3⟩ false = false ∧
    puedeComisionConRemuneracionArt30 true true true ⟨1⟩ ⟨3⟩ true = true ∧
    puedeComisionSinRemuneracionArt31 true true true ⟨1⟩ ⟨6⟩ = true ∧
    puedeComisionSinRemuneracionArt31 true true true ⟨1⟩ ⟨7⟩ = false ∧
    puedeComisionSinRemuneracionArt31 true true true ⟨0⟩ ⟨1⟩ = false ∧
    esAcumulableLicenciaArt32 true 2 = true ∧
    esAcumulableLicenciaArt32 true 3 = false ∧
    horasPermisoDiarioArt33 .estudiosRegulares false ⟨0⟩ = ⟨3⟩ ∧
    horasPermisoDiarioArt33 .estudiosRegulares true ⟨0⟩ = ⟨0⟩ ∧
    horasPermisoDiarioArt33 .cuidadoRecienNacido false ⟨15⟩ = ⟨2⟩ ∧
    horasPermisoDiarioArt33 .cuidadoRecienNacido false ⟨16⟩ = ⟨0⟩ ∧
    horasPermisoDiarioArt33 .cuidadoFamiliarDiscapacidadOEnfermedad false ⟨0⟩ = ⟨2⟩ ∧
    tieneDerechoPermisoCuidadoFamiliarArt33 true true 4 0 = true ∧
    tieneDerechoPermisoCuidadoFamiliarArt33 true true 5 0 = false ∧
    tieneDerechoPermisoCuidadoFamiliarArt33 true true 0 2 = true ∧
    tieneDerechoPermisoCuidadoFamiliarArt33 true true 0 3 = false ∧
    permisoImputableAVacacionesValidoArt34 ⟨5⟩ ⟨5⟩ = true ∧
    trasladoValidoArt36 true true = true ∧
    requisitosTraspasoPuestoArt37 true true true true true = true ∧
    intercambioVoluntarioValidoArt39 true true true false = true ∧
    cambioFueraDomicilioValidoArt40 true false = false ∧
    -- Art. 42, 43.1, 44, 45, 46 (59/60/61), 47, 49
    clasificarFaltaDisciplinariaArt42 false true = .grave ∧
    distribuirMultaComiteArt43Innum1 ⟨10000⟩ = (⟨5000⟩, ⟨5000⟩) ∧
    competenciaSumarioMDTArt44 true true = true ∧
    sumarioContinuaTrasRenunciaArt45 true true = true ∧
    calculoPagoRestitucionArt46 ⟨100000⟩ ⟨40000⟩ = ⟨60000⟩ ∧
    plazoPagoRestitucionEnTerminoArt46 ⟨60⟩ = true ∧
    plazoPagoRestitucionEnTerminoArt46 ⟨61⟩ = false ∧
    esCesacionSinSancionArt47 .remocion = true ∧
    inhabilitadoPorDestitucionRecursosArt49 true true = true := by
  decide

example :
    -- Art. 49.1 .. 49.29 fronteras
    tieneDerechoOrganizacionArt49Innum1 .servidorCarrera = true ∧
    tieneDerechoOrganizacionArt49Innum1 .contratoServiciosOcasionales = false ∧
    derechoAfiliacionYParticipacionArt49Innum3 true = true ∧
    actoDiscriminacionSindicalProhibidoArt49Innum4 true false = true ∧
    cumpleQuorumComiteArt49Innum5 5 10 = false ∧
    cumpleQuorumComiteArt49Innum5 6 10 = true ∧
    elegibleDirectivaComiteArt49Innum6 true true true true = true ∧
    cumpleObligacionesDirigenteArt49Innum8 true true true = true ∧
    actaConstitucionValidaArt49Innum9 true true true true true = true ∧
    estatutosComiteValidosArt49Innum10 true true true true true = true ∧
    aporteComiteValidoArt49Innum11 ⟨10000⟩ ⟨100⟩ true false = true ∧
    aporteComiteValidoArt49Innum11 ⟨10000⟩ ⟨101⟩ true false = false ∧
    dirigenteProtegidoDesdeConstitucionArt49Innum12 true false = true ∧
    convocatoriaDialogoEnTerminoArt49Innum14 ⟨48⟩ = true ∧
    convocatoriaDialogoEnTerminoArt49Innum14 ⟨49⟩ = false ∧
    dialogoSocialEnPlazoArt49Innum14 ⟨30⟩ false = true ∧
    dialogoSocialEnPlazoArt49Innum14 ⟨31⟩ false = false ∧
    dialogoSocialEnPlazoArt49Innum14 ⟨45⟩ true = true ∧
    dialogoSocialEnPlazoArt49Innum14 ⟨46⟩ true = false ∧
    informeDialogoEnTerminoArt49Innum14 ⟨5⟩ = true ∧
    informeDialogoEnTerminoArt49Innum14 ⟨6⟩ = false ∧
    viaControversiaDialogoArt49Innum15 false = "tribunal_conciliacion_arbitraje" ∧
    reconoceDerechoHuelgaArt49Innum17 .otroServicioNoProhibido = true ∧
    quorumDeclaratoriaHuelgaArt49Innum19 5 10 = false ∧
    quorumDeclaratoriaHuelgaArt49Innum19 6 10 = true ∧
    causalHuelgaValidaArt49Innum20 .faltaPagoRMU ⟨3⟩ = false ∧
    causalHuelgaValidaArt49Innum20 .faltaPagoRMU ⟨4⟩ = true ∧
    puedeSuspenderLaboresHuelgaArt49Innum21 true true ⟨20⟩ = false ∧
    puedeSuspenderLaboresHuelgaArt49Innum21 true true ⟨21⟩ = true ∧
    serviciosMinimosValidosArt49Innum22 ⟨48⟩ true false 2 2000 10 = true ∧
    serviciosMinimosValidosArt49Innum22 ⟨49⟩ true false 2 2000 10 = false ∧
    esHuelgaIlegalArt49Innum23 true false true true = true ∧
    comisionIntegridadHuelgaValidaArt49Innum24 true true true 3 = true ∧
    comisionIntegridadHuelgaValidaArt49Innum24 true true true 2 = false ∧
    comisionIntegridadHuelgaValidaArt49Innum24 true true true 4 = false ∧
    requiereRemisionTribunalTrasFinArt49Innum25 .estadoDeExcepcion = true ∧
    garantiaRetornoPostHuelgaArt49Innum26 true false = true ∧
    mediacionEnPlazosArt49Innum28 ⟨24⟩ ⟨48⟩ ⟨20⟩ = true ∧
    mediacionEnPlazosArt49Innum28 ⟨25⟩ ⟨48⟩ ⟨20⟩ = false ∧
    mediacionEnPlazosArt49Innum28 ⟨24⟩ ⟨49⟩ ⟨20⟩ = false ∧
    mediacionEnPlazosArt49Innum28 ⟨24⟩ ⟨48⟩ ⟨21⟩ = false ∧
    procedeRemisionTribunalArt49Innum29 false false = true := by
  decide

example :
    -- Art. 51, 52, 56, 57, 58, 62, 64 fronteras
    plazoEntregaInfoMDTValidoArt51 ⟨15⟩ = true ∧
    plazoEntregaInfoMDTValidoArt51 ⟨16⟩ = false ∧
    puedeIntervenirMDTEnEntidadArt51 .funcionEjecutivaOCentral = true ∧
    frecuenciaEvaluacionUATHValidaArt52 1 = true ∧
    frecuenciaEvaluacionUATHValidaArt52 0 = false ∧
    planificacionTHEnPlazoArt56 .funcionEjecutivaOCentral ⟨30⟩ = true ∧
    planificacionTHEnPlazoArt56 .funcionEjecutivaOCentral ⟨31⟩ = false ∧
    creacionPuestoValidaArt57 .funcionEjecutivaOCentral true true true true = true ∧
    superaTopeOcasionalesArt58 2000 10000 false = false ∧
    superaTopeOcasionalesArt58 2001 10000 false = true ∧
    necesidadPasaASerPermanenteArt58 ⟨0⟩ = false ∧
    necesidadPasaASerPermanenteArt58 ⟨1⟩ = true ∧
    necesidadPasaASerPermanenteArt58 ⟨2⟩ = true ∧
    aplicaClasificadorMDTArt62 .gobiernoAutonomoDescentralizado = false ∧
    obligadoCuotaInclusionArt64 25 = false ∧
    obligadoCuotaInclusionArt64 26 = true ∧
    cumpleCuotaInclusionArt64 10000 399 = false ∧
    cumpleCuotaInclusionArt64 10000 400 = true ∧
    sancionIncumplimientoInclusionArt64 100 3 0 true = .multaPrimera ⟨5⟩ ∧
    sancionIncumplimientoInclusionArt64 100 3 1 true = .multaReincidencia ⟨20⟩ ∧
    sancionIncumplimientoInclusionArt64 100 3 2 true = .remocionODestitucion ∧
    distribuirMultaInclusionArt64 ⟨10000⟩ = (⟨5000⟩, ⟨5000⟩) := by
  decide

end LeyesEc.Fase7B.NivelA.LOSEP.Bloque01
