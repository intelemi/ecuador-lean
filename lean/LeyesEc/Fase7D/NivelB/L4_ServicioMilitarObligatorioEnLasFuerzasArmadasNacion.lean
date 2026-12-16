import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_ServicioMilitarObligatorioEnLasFuerzasArmadasNacion

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin axiomas externos, sin evaluación nativa)
de la **Ley de Servicio Militar Obligatorio en las Fuerzas Armadas Nacionales**
(R.O. 527, 15-09-1994; última reforma 27-06-2007; 109/109 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- Notas de fidelidad normativa:
  - Arts. 88 y 108 constan en el corpus con `estado = "inconstitucional"` y se clasifican
    como `.no_operativa` con `funcionesAsociadas := []`.
  - Art. 99 conserva sus literales vigentes a–d y f–i (el literal e consta derogado).
  - Se formalizan con exactitud entera todas las ventanas temporales (`18`–`55` años de edad militar,
    registro enero–mayo, sorteo segundo viernes de junio, calificación julio–noviembre, `30` días
    de retorno del exterior y de apelación, `12` meses de servicio activo, `5` años con licencia
    temporal, `1`/`2` años de anticipo/diferimiento, `8` días de pago en coactiva) y las escalas
    de remuneración (`100 %`, `50 %`, `25 %`), multas y cuotas de compensación en porcentajes
    enteros del salario mínimo vital general (`100` = `1` SMVG).
-/

set_option maxRecDepth 200000
set_option maxHeartbeats 400000

namespace LeyesEc.Fase7D.NivelB.L4_ServicioMilitarObligatorioEnLasFuerzasArmadasNacion

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (109/109 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 109
  , fechaVigenciaDesde := 19940915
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
  , "art-101", "art-102", "art-103", "art-104", "art-105", "art-106", "art-107", "art-108", "art-109"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive AutoridadSMOArt10 where
  | presidenteRepublica
  | ministroDefensaNacional
  | jefeComandoConjunto
  | directorMovilizacion
  | comandantesGeneralesFuerza
  | comandantesDivisionBrigada
  | jefesCentrosReclutamiento
  | otraAutoridad
  deriving DecidableEq, Repr, BEq

inductive OrganismoAplicacionArt11 where
  | direccionMovilizacion
  | centrosReclutamientoYReservas
  | comandosDivisionBrigada
  | otroOrganismo
  deriving DecidableEq, Repr, BEq

inductive SituacionMilitarCiudadano where
  | enRegistro
  | favorecidoSorteo
  | noFavorecido
  | servicioActivo
  | disposicionLicenciaTemporal
  | reservaConInstruccion
  | reservaSinInstruccion
  | exento
  | remiso
  deriving DecidableEq, Repr, BEq

inductive CausalExencionArt75 where
  | ninguna
  | hijoVaronSostenFamilia
  | varonCasadoVidaConyugal
  | clerigoSeminaristaSantaSede
  | minusvalidoNoIdoneo
  | recluidoRehabilitacionSocial
  | estudianteEscuelaOColegioMilitar
  | residenteExterior
  deriving DecidableEq, Repr, BEq

inductive CausalInterrupcionServicioArt50 where
  | ninguna
  | fallecimiento
  | sentenciaPrivativaLibertad
  | declaradoDesaparecido
  | ausenciaIlegalODesercion
  | convenirBuenServicio
  | hijoSostenFamiliaSobreviniente
  | discapacitacionInvalidezComprobada
  deriving DecidableEq, Repr, BEq

inductive CausalLlamamientoArt57 where
  | ninguna
  | agresionExternaGuerraConmocion
  | reentrenamientoMilitar
  deriving DecidableEq, Repr, BEq

inductive InfraccionSMOArt87 where
  | noConcurrirCalificacion
  | noPresentarseAcuartelamiento
  | incumplirAnticipoODiferimiento
  | noConcurrirReentrenamiento
  | noPresentarseMovilizacion
  | emplearRemisos
  | noDevolverPuestoTrabajo
  | matricularRemisos
  deriving DecidableEq, Repr, BEq

inductive TipoInfraccionMultaArt89 where
  | noPresentarseCalificacion
  | noPresentarseAcuartelamiento
  | empleadorOEducadorIncumplidor
  | incumplirDiferimientoAcuartelamiento
  | noAsistirReentrenamiento
  deriving DecidableEq, Repr, BEq

inductive CasoCuotaCompensacionArt97 where
  | noRealizaServicioActivo
  | sinInstruccionSalePais
  | remisoSalePais
  | extranjeroInmigranteEdadMilitar
  | noIdoneo
  deriving DecidableEq, Repr, BEq

inductive DocumentoMilitarArt99 where
  | comprobanteAnticipoDiferimiento
  | comprobanteNoFavorecido
  | ordenPresentacionAcuartelamiento
  | comprobanteNoIdoneo
  | cedulaReservista
  | cedulaRemisoSancionado
  | cedulaExento
  | cedulaLicenciaFinal
  deriving DecidableEq, Repr, BEq

inductive RubroDestinoFondosArt102 where
  | ejerciciosReentrenamiento
  | fondoEmergenciaMovilizacion
  | equipoMinimoCampaniaReservistas
  | procesosReclutamientoYAcuartelamiento
  | administracionDirMovYCentros
  | otroDestinoAjeno
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Fronteras explícitas de abstención (estándares abiertos genuinos)
-- ============================================================================

def fronteraArt7NecesidadesDefensaMujeres : FormalisationBoundary :=
  { unidadId := "art-7"
  , conceptoIndeterminado :=
      "Necesidades de la Defensa Nacional que ameriten incorporación de mujeres"
  , motivoAbstencion :=
      "La calificación estratégica de necesidades de defensa que justifiquen incorporación femenina corresponde al Reglamento y al mando competente."
  , autoridadInterprete :=
      "Comando Conjunto de las Fuerzas Armadas y Reglamento General"
  }

def fronteraArt50ConvenirBuenServicio : FormalisationBoundary :=
  { unidadId := "art-50"
  , conceptoIndeterminado :=
      "Causal de interrupción del servicio activo por 'convenir al buen servicio'"
  , motivoAbstencion :=
      "La apreciación disciplinaria y operativa de conveniencia al buen servicio es discrecionalidad motivada del mando."
  , autoridadInterprete :=
      "Comandante de Fuerza o autoridad militar competente"
  }

def fronteraArt75SostenVidaConyugal : FormalisationBoundary :=
  { unidadId := "art-75"
  , conceptoIndeterminado :=
      "Comprobación de calidad de hijo sostén de familia y vida conyugal efectiva"
  , motivoAbstencion :=
      "La verificación socioeconómica y familiar requiere prueba documental conforme al Reglamento."
  , autoridadInterprete :=
      "Jefe del Centro de Reclutamiento y Reservas respectivo"
  }

-- ============================================================================
-- 4. Funciones ejecutables y constantes por unidad normativa
-- ============================================================================

-- Art. 2 y Art. 5 a Art. 9
def deberCivicoServicioMilitarArt2 (esEcuatoriano capacitaDefensaODesarrollo : Bool) : Bool :=
  esEcuatoriano && capacitaDefensaODesarrollo

def edadMilitarMinimaArt5 : Anios := ⟨18⟩
def edadMilitarMaximaArt5 : Anios := ⟨55⟩

def estaEnEdadMilitarArt5 (edad : Anios) : Bool :=
  decide (edadMilitarMinimaArt5.valor ≤ edad.valor && edad.valor ≤ edadMilitarMaximaArt5.valor)

def perteneceALevaArt6 (anioNacimientoCiudadano anioLeva : Nat) : Bool :=
  anioNacimientoCiudadano == anioLeva

def incorporacionMujeresHabilitadaArt7 (necesidadesDefensaLoAmeritan conformeReglamento : Bool) : Bool :=
  necesidadesDefensaLoAmeritan && conformeReglamento

def obligadoVaronEdadMilitarArt8 (esEcuatorianoVaron : Bool) (edad : Anios) : Bool :=
  esEcuatorianoVaron && estaEnEdadMilitarArt5 edad

def obligadoNaturalizadoArt9
    (edad : Anios) (cartaNaturalizacionInscritaEnRegistroCivil : Bool) : Bool :=
  estaEnEdadMilitarArt5 edad && cartaNaturalizacionInscritaEnRegistroCivil

-- Art. 10 a Art. 16
def esAutoridadSMOArt10 (a : AutoridadSMOArt10) : Bool :=
  match a with
  | .otraAutoridad => false
  | _ => true

def esOrganismoAplicacionSMOArt11 (o : OrganismoAplicacionArt11) : Bool :=
  match o with
  | .otroOrganismo => false
  | _ => true

def esMaximoOrganismoResponsableArt12 (o : OrganismoAplicacionArt11) : Bool :=
  o == .direccionMovilizacion

def ejerceCompetenciaDirMovilizacionArt13
    (o : OrganismoAplicacionArt11) (autorizadoPorComandoConjunto : Bool) : Bool :=
  esMaximoOrganismoResponsableArt12 o && autorizadoPorComandoConjunto

def centroReclutamientoEnJurisdiccionArt14 (esCapitalProvincialOCabeceraInteresMilitar : Bool) : Bool :=
  esCapitalProvincialOCabeceraInteresMilitar

def aniosContactoLicenciadosArt15 : Anios := ⟨2⟩

def mantieneContactoLicenciadosArt15 (aniosDesdeLicenciamiento : Anios) : Bool :=
  decide (aniosDesdeLicenciamiento.valor ≥ aniosContactoLicenciadosArt15.valor)

def ejerceResponsabilidadComandoDivisionArt16
    (o : OrganismoAplicacionArt11) (enSuJurisdiccion : Bool) : Bool :=
  o == .comandosDivisionBrigada && enSuJurisdiccion

-- Art. 17 a Art. 23 (Registro: enero = 1 a mayo = 5; retorno exterior = 30 días)
def participaEnSorteoPorRegistroArt17
    (enPadronRegistroCivil solicitudExencionOAntODifAceptada : Bool) : Bool :=
  enPadronRegistroCivil && !solicitudExencionOAntODifAceptada

def mesInicioRegistroArt18 : Meses := ⟨1⟩
def mesFinRegistroArt18 : Meses := ⟨5⟩

def enPeriodoRegistroArt18 (mes : Meses) (diaHoraLaborable : Bool) : Bool :=
  diaHoraLaborable && decide (mesInicioRegistroArt18.valor ≤ mes.valor && mes.valor ≤ mesFinRegistroArt18.valor)

def puedeInformarPorTercerosArt19
    (minusvalidoIncapacitado recluidoRehabilitacion residenteExterior : Bool)
    (mesAviso : Meses) : Bool :=
  (minusvalidoIncapacitado || recluidoRehabilitacion || residenteExterior) &&
  enPeriodoRegistroArt18 mesAviso true

def plazoLegalizarRetornoExteriorDiasArt20 : Dias := ⟨30⟩

def legalizaSituacionEnPlazoExteriorArt20
    (cumplioEdadEnExterior : Bool) (diasDesdeArribo : Dias) : Bool :=
  !cumplioEdadEnExterior || decide (diasDesdeArribo.valor ≤ plazoLegalizarRetornoExteriorDiasArt20.valor)

def solicitudExencionJustificadaArt21 (presentaDocumentosYCertificados : Bool) : Bool :=
  presentaDocumentosYCertificados

def integraListadoDefinitivoArt22
    (voluntario exceptuado diferido anticipado : Bool) : Bool :=
  voluntario || exceptuado || diferido || anticipado

def pasaAutomaticamenteASorteoArt23
    (enPadronRegistroCivil presentoSolicitudVolExtAntDif : Bool) : Bool :=
  enPadronRegistroCivil && !presentoSolicitudVolExtAntDif

-- Art. 24 a Art. 29 (Sorteo: segundo viernes de junio = mes 6, ordinal 2)
def excluidoDeSorteoArt24
    (voluntario exceptuado anticipo solicitoDiferimiento : Bool) : Bool :=
  voluntario || exceptuado || anticipo || solicitoDiferimiento

def determinaCuposSorteoArt25 (requerimientoFuerzasTotal cupoVoluntarios : Nat) : Nat :=
  requerimientoFuerzasTotal - cupoVoluntarios

def mesSorteoArt26 : Meses := ⟨6⟩
def ordinalViernesSorteoArt26 : Nat := 2

def esFechaSorteoLegalArt26 (mes : Meses) (ordinalViernes : Nat) : Bool :=
  mes.valor == mesSorteoArt26.valor && ordinalViernes == ordinalViernesSorteoArt26

def actaSorteoValidaArt27 (constanFavorecidos constanNoFavorecidos : Bool) : Bool :=
  constanFavorecidos && constanNoFavorecidos

def mesPublicacionSorteoArt28 : Meses := ⟨6⟩

def publicacionSorteoEnPlazoArt28 (mes : Meses) (ultimaSemanaDelMes diariosMayorCirculacion : Bool) : Bool :=
  mes.valor == mesPublicacionSorteoArt28.valor && ultimaSemanaDelMes && diariosMayorCirculacion

def tramitePostSorteoArt29 (favorecido pagoCuotaCompensacion : Bool) : Bool :=
  if favorecido then true else pagoCuotaCompensacion

-- Art. 30 a Art. 37 (Calificación, selección y destinación: julio = 7 a noviembre = 11)
def sometidoACalificacionYSeleccionArt30 (favorecidoEnSorteo voluntario : Bool) : Bool :=
  favorecidoEnSorteo || voluntario

def citacionPublicaValidaArt31 (citadoPorDirMovilizacion favorecidoSorteo : Bool) : Bool :=
  citadoPorDirMovilizacion && favorecidoSorteo

def destinacionValidaArt32 (calificadoIdoneo asignadoAUnidad : Bool) : Bool :=
  calificadoIdoneo && asignadoAUnidad

def ejecutaCalificacionCentroArt33 (autorizadoPorDirMovilizacion : Bool) : Bool :=
  autorizadoPorDirMovilizacion

def documentoClasificacionIdoneidadArt34 (idoneoFisicoMedicoPsico : Bool) : DocumentoMilitarArt99 :=
  if idoneoFisicoMedicoPsico then .ordenPresentacionAcuartelamiento else .comprobanteNoIdoneo

def puedeAbandonarPaisFavorecidoArt35 (favorecidoSorteo excepcionReglamentaria : Bool) : Bool :=
  !favorecidoSorteo || excepcionReglamentaria

def mesInicioCalificacionArt36 : Meses := ⟨7⟩
def mesFinCalificacionArt36 : Meses := ⟨11⟩

def enPeriodoCalificacionSeleccionArt36 (mes : Meses) : Bool :=
  decide (mesInicioCalificacionArt36.valor ≤ mes.valor && mes.valor ≤ mesFinCalificacionArt36.valor)

def esRemisoPorNoPresentarseCalificacionArt37 (favorecidoSorteo sePresento : Bool) : Bool :=
  favorecidoSorteo && !sePresento

-- Art. 38 a Art. 42 (Acuartelamiento)
def incorporadoPorAcuartelamientoArt38 (recibioOrdenPresentacion ingresoInstalacion : Bool) : Bool :=
  recibioOrdenPresentacion && ingresoInstalacion

def acuartelamientoConformeReglamentoArt39 (enFormaYFechasReglamento : Bool) : Bool :=
  enFormaYFechasReglamento

def excluidoAcuartelamientoArt40
    (ingresoEscuelaOficiales ingresoSeminarioReligioso enCentroRehabilitacion justificacionPrevia : Bool) : Bool :=
  (ingresoEscuelaOficiales || ingresoSeminarioReligioso || enCentroRehabilitacion) && justificacionPrevia

def documentoNoDadoDeAltaArt41 (acuartelado dadoDeAlta : Bool) : Option DocumentoMilitarArt99 :=
  if acuartelado && !dadoDeAlta then some .comprobanteNoFavorecido else none

def esRemisoPorNoAcuartelarseArt42
    (recibioOrdenPresentacion concurrio : Bool)
    (ingresoEscuelaOficiales ingresoSeminarioReligioso enCentroRehabilitacion justificacionPrevia : Bool) : Bool :=
  recibioOrdenPresentacion && !concurrio &&
  !(excluidoAcuartelamientoArt40 ingresoEscuelaOficiales ingresoSeminarioReligioso enCentroRehabilitacion justificacionPrevia)

-- Art. 43 a Art. 50 (Servicio activo: 12 meses; equivalencia 1 año escuela o 3 años colegio militar)
def esServicioActivoArt43 (destinado dadoDeAlta : Bool) : Bool :=
  destinado && dadoDeAlta

def sujetoALeyesMilitaresPorAltaArt44 (altaPublicadaOrdenGeneral : Bool) : Bool :=
  altaPublicadaOrdenGeneral

def duracionServicioActivoMesesArt45 : Meses := ⟨12⟩

def cumplioTiempoServicioActivoArt45
    (mesesCumplidos : Meses) (guerraOEmergenciaNacional prorrogaPresidencialAPedidoMDN : Bool) : Bool :=
  if guerraOEmergenciaNacional && prorrogaPresidencialAPedidoMDN then false
  else decide (mesesCumplidos.valor ≥ duracionServicioActivoMesesArt45.valor)

def unidadServicioActivoValidaArt46
    (enTresRamasFFAA convenioMDNPorDecretoEjecutivo : Bool) : Bool :=
  enTresRamasFFAA || convenioMDNPorDecretoEjecutivo

def seleccionadoCursoOficialesReservaArt47 (enServicioActivo mejorConscripto : Bool) : Bool :=
  enServicioActivo && mejorConscripto

def puedeLlenarVacanteConscriptoArt48 (altaPublicadaOrdenGeneral : Bool) : Bool :=
  !altaPublicadaOrdenGeneral

def aniosMinimosEscuelaOficialesArt49 : Anios := ⟨1⟩
def aniosMinimosColegioMilitarArt49 : Anios := ⟨3⟩

def tieneDerechoExentoInstruidoArt49
    (exAlumnoEscuelaOficiales : Anios) (aniosDiversificadoColegio : Anios)
    (egresadoColegioMilitar aproboInstruccionMilitar : Bool)
    (esExAlumno : Bool) : Bool :=
  if esExAlumno then decide (exAlumnoEscuelaOficiales.valor ≥ aniosMinimosEscuelaOficialesArt49.valor)
  else egresadoColegioMilitar && decide (aniosDiversificadoColegio.valor ≥ aniosMinimosColegioMilitarArt49.valor) && aproboInstruccionMilitar

def interrumpeServicioActivoArt50 (c : CausalInterrupcionServicioArt50) : Bool :=
  match c with
  | .ninguna => false
  | _ => true

-- Art. 51 a Art. 59 (A disposición con licencia temporal: 5 años)
def pasaADisposicionLicenciaTemporalArt51 (finalizoServicioActivo : Bool) : SituacionMilitarCiudadano :=
  if finalizoServicioActivo then .disposicionLicenciaTemporal else .servicioActivo

def recibeCedulaReservistaAlFinalizarArt52 (finalizoServicioActivo : Bool) : Option DocumentoMilitarArt99 :=
  if finalizoServicioActivo then some .cedulaReservista else none

def duracionDisposicionLicenciaTemporalAniosArt53 : Anios := ⟨5⟩

def permaneceEnDisposicionLicenciaTemporalArt53 (aniosTranscurridos : Anios) : Bool :=
  decide (aniosTranscurridos.valor < duracionDisposicionLicenciaTemporalAniosArt53.valor)

def exentoInstruidoEnLicenciaTemporalArt54 (cumplioArt49 : Bool) : Bool :=
  cumplioArt49

def responsabilidadControlReservistaArt55 (asignadoAFuerzas : Bool) : Bool :=
  asignadoAFuerzas

def controlCentroNoAsignadosArt56 (enDisposicionLicenciaTemporal asignadoAFuerzas : Bool) : Bool :=
  enDisposicionLicenciaTemporal && !asignadoAFuerzas

def procedenciaLlamamientoLicenciaTemporalArt57
    (c : CausalLlamamientoArt57) (acuerdoMinisterial : Bool) : Bool :=
  acuerdoMinisterial && (c != .ninguna)

def obligadoRetornarExteriorLicenciaTemporalArt58
    (enDisposicionLicenciaTemporal fueraDelPais notificadoViaDiplomatica : Bool) : Bool :=
  enDisposicionLicenciaTemporal && fueraDelPais && notificadoViaDiplomatica

def bajaAlTerminoLicenciaTemporalArt59
    (aniosTranscurridos : Anios) (publicadaOrdenGeneral : Bool) : Bool :=
  decide (aniosTranscurridos.valor ≥ duracionDisposicionLicenciaTemporalAniosArt53.valor) && publicadaOrdenGeneral

-- Art. 60 a Art. 67 (Servicio en las reservas; licencia final a los 55 años)
def estaEnServicioReservasArt60
    (edad : Anios) (enServicioActivo enLicenciaTemporal : Bool) : Bool :=
  estaEnEdadMilitarArt5 edad && !enServicioActivo && !enLicenciaTemporal

def clasificacionReservaConInstruccionArt61 (recibioInstruccionMilitar : Bool) : SituacionMilitarCiudadano :=
  if recibioInstruccionMilitar then .reservaConInstruccion else .reservaSinInstruccion

def controlReservasPorDirMovilizacionArt62 (coordinacionDirNacMovilizacion : Bool) : Bool :=
  coordinacionDirNacMovilizacion

def instrumentoLlamamientoReservaArt63
    (c : CausalLlamamientoArt57) (decretoEjecutivo acuerdoMinisterial : Bool) : Bool :=
  match c with
  | .ninguna => false
  | .agresionExternaGuerraConmocion => decretoEjecutivo
  | .reentrenamientoMilitar => acuerdoMinisterial

def incorporacionReservaEfectivaArt64 (altaPublicadaOrdenGeneral : Bool) : Bool :=
  altaPublicadaOrdenGeneral

def obligadoRetornarExteriorReservaArt65
    (integraReservas fueraDelPais notificadoViaDiplomatica : Bool) : Bool :=
  integraReservas && fueraDelPais && notificadoViaDiplomatica

def reintegraAutomaticamenteAReservasArt66 (causaConcluida bajaPublicadaOrdenGeneral : Bool) : Bool :=
  causaConcluida && bajaPublicadaOrdenGeneral

def edadLicenciaFinalArt67 : Anios := ⟨55⟩

def obtieneCedulaLicenciaFinalArt67 (integraReservas : Bool) (edad : Anios) : Option DocumentoMilitarArt99 :=
  if integraReservas && edad.valor ≥ edadLicenciaFinalArt67.valor then some .cedulaLicenciaFinal else none

-- Art. 68 a Art. 75 (Voluntarios, anticipo 1 año, diferimiento 2 años, exención)
def solicitudVoluntarioEnPlazoArt68 (deLevaConvocada : Bool) (mes : Meses) : Bool :=
  deLevaConvocada && enPeriodoRegistroArt18 mes true

def jefeCentroAceptaVoluntarioArt69 (cumpleProcedimientoReglamento : Bool) : Bool :=
  cumpleProcedimientoReglamento

def ejerceDerechoAnticipoODiferimientoArt70 (esCiudadanoEcuatoriano : Bool) : Bool :=
  esCiudadanoEcuatoriano

def maxAniosAnticipoArt71 : Anios := ⟨1⟩
def maxAniosDiferimientoArt71 : Anios := ⟨2⟩

def plazoAnticipoValidoArt71 (aniosAnticipo : Anios) : Bool :=
  decide (aniosAnticipo.valor ≤ maxAniosAnticipoArt71.valor)

def plazoDiferimientoValidoArt71 (aniosDiferimiento : Anios) : Bool :=
  decide (aniosDiferimiento.valor ≤ maxAniosDiferimientoArt71.valor)

def solicitudAnticipoODiferimientoValidaArt72
    (porEscrito justificada : Bool) (mes : Meses) : Bool :=
  porEscrito && justificada && enPeriodoRegistroArt18 mes true

def remisoPorIncumplirDiferimientoArt73 (autorizadoDiferir sePresentoEnFechaDirMov : Bool) : Bool :=
  autorizadoDiferir && !sePresentoEnFechaDirMov

def exencionEfectivaEnPazArt74 (tiempoDePaz subsisteCausal : Bool) : Bool :=
  tiempoDePaz && subsisteCausal

def exentoServicioActivoArt75 (c : CausalExencionArt75) (comprobacionLegal : Bool) : Bool :=
  comprobacionLegal && (c != .ninguna)

-- Art. 76 a Art. 85 (Derechos y garantías; remuneración 100 %, 50 %, 25 %)
def derechoDocumentoMilitarArt76 (cumplioDisposicionesLey : Bool) : Bool :=
  cumplioDisposicionesLey

def prioridadIngresoFuerzasArt77 (cumplioComoVoluntario : Bool) : Bool :=
  cumplioComoVoluntario

def coberturaISSFFAAPorActoServicioArt78 (incorporadoServicioActivo invalidezOFallecimientoEnActo : Bool) : Bool :=
  incorporadoServicioActivo && invalidezOFallecimientoEnActo

def cedulaReservistaPorBajaEnfermedadArt79 (bajaPorEnfermedad sinCompletarPeriodo : Bool) : Option DocumentoMilitarArt99 :=
  if bajaPorEnfermedad && sinCompletarPeriodo then some .cedulaReservista else none

def derechoRetornoTrabajoArt80 (terminoServicioOReentrenamientoOMovilizacion enPlazoReglamento : Bool) : Bool :=
  terminoServicioOReentrenamientoOMovilizacion && enPlazoReglamento

def porcentajeSueldoMes1BpsArt81 : PuntosBase := ⟨10000⟩
def porcentajeSueldoMes2BpsArt81 : PuntosBase := ⟨5000⟩
def porcentajeSueldoMes3BpsArt81 : PuntosBase := ⟨2500⟩

def porcentajeSueldoLlamamientoBpsArt81 (numeroMesAusencia : Meses) : PuntosBase :=
  if numeroMesAusencia.valor == 1 then porcentajeSueldoMes1BpsArt81
  else if numeroMesAusencia.valor == 2 then porcentajeSueldoMes2BpsArt81
  else if numeroMesAusencia.valor == 3 then porcentajeSueldoMes3BpsArt81
  else ⟨0⟩

def exoneradoCuotaCompensacionAlSalirArt82 (cumplioServicioActivo : Bool) : Bool :=
  cumplioServicioActivo

def empleadorPagaAportesIESSArt83 (dadoDeAltaConscripto trabajabaEnEmpresaODependencia antesLicenciamiento : Bool) : Bool :=
  dadoDeAltaConscripto && trabajabaEnEmpresaODependencia && antesLicenciamiento

def preferenciaCargosPublicosArt84 (cumplioServicioActivoConscripto : Bool) : Bool :=
  cumplioServicioActivoConscripto

def voluntarioEligeFuerzaArmaLugarArt85 (esVoluntario : Bool) : Bool :=
  esVoluntario

-- Art. 86, Art. 87, Art. 89 a Art. 95 (Infracciones y multas; Arts. 88 y 108 son inconstitucionales)
def esInfraccionSMOArt86 (transgredeLeyOReglamento : Bool) : Bool :=
  transgredeLeyOReglamento

def tipificaInfraccionArt87 (i : InfraccionSMOArt87) : Bool :=
  match i with
  | _ => true

def multaBaseCalificacionPctArt89 : Nat := 50
def multaBaseAcuartelamientoPctArt89 : Nat := 100
def multaMoraAnualPctArt89 : Nat := 20
def multaEmpleadorOEducadorPctArt89 : Nat := 300
def multaIncumplirDiferimientoPctArt89 : Nat := 500
def multaReentrenamientoPctArt89 : Nat := 300

/-- Calcula la multa en puntos porcentuales del salario mínimo vital general (`100` = `1` SMVG). -/
def calcularMultaPorcentajeSMVGArt89
    (tipo : TipoInfraccionMultaArt89)
    (aniosMora cantidadCiudadanos : Nat)
    (justificadoSaludOExterior : Bool) : Nat :=
  match tipo with
  | .noPresentarseCalificacion =>
      multaBaseCalificacionPctArt89 + aniosMora * multaMoraAnualPctArt89
  | .noPresentarseAcuartelamiento =>
      multaBaseAcuartelamientoPctArt89 + aniosMora * multaMoraAnualPctArt89
  | .empleadorOEducadorIncumplidor =>
      cantidadCiudadanos * multaEmpleadorOEducadorPctArt89
  | .incumplirDiferimientoAcuartelamiento =>
      multaIncumplirDiferimientoPctArt89
  | .noAsistirReentrenamiento =>
      if justificadoSaludOExterior then 0 else multaReentrenamientoPctArt89

def eximeConvocatoriaPorPagoMultaArt90 (_pagoMulta : Bool) : Bool :=
  false

def esDesertorPorMovilizacionArt91
    (enLicenciaTemporalOReserva causalEmergenciaOGuerra sePresento : Bool) : Bool :=
  enLicenciaTemporalOReserva && causalEmergenciaOGuerra && !sePresento

def sancionFalsedadDocumentosArt92 (emitioOUtilizoDolosamenteDocumentoFalso : Bool) : Bool :=
  emitioOUtilizoDolosamenteDocumentoFalso

def sancionAutoridadOEmpleadoMilitarArt93 (esAutoridadOEmpleadoMilitar infringioLey : Bool) : Bool :=
  esAutoridadOEmpleadoMilitar && infringioLey

def puedeTramitarCedulaRemisoArt94 (levaPasoADisposicionLicenciaTemporal : Bool) : Bool :=
  levaPasoADisposicionLicenciaTemporal

def sancionInfraccionMilitarEnServicioActivoArt95 (incorporadoServicioActivo cometioInfraccionMilitar : Bool) : Bool :=
  incorporadoServicioActivo && cometioInfraccionMilitar

-- Art. 96 a Art. 109 (Coactiva 8 días, Cuota compensación, Documentos, Registro Civil nov=11, Apelación 30 días)
def plazoPagoTituloCreditoDiasArt96 : Dias := ⟨8⟩

def procedeAccionCoactivaArt96 (diasDesdeNotificacionTitulo : Dias) (pagoEnCuenta : Bool) : Bool :=
  !pagoEnCuenta && decide (diasDesdeNotificacionTitulo.valor > plazoPagoTituloCreditoDiasArt96.valor)

def cuotaNoServicioPctArt97 : Nat := 20
def cuotaSinInstruccionSalePctArt97 : Nat := 200
def cuotaRemisoSalePctArt97 : Nat := 500
def cuotaInmigrantePctArt97 : Nat := 500

def calcularCuotaCompensacionPctSMVGArt97 (c : CasoCuotaCompensacionArt97) : Nat :=
  match c with
  | .noRealizaServicioActivo => cuotaNoServicioPctArt97
  | .sinInstruccionSalePais => cuotaSinInstruccionSalePctArt97
  | .remisoSalePais => cuotaRemisoSalePctArt97
  | .extranjeroInmigranteEdadMilitar => cuotaInmigrantePctArt97
  | .noIdoneo => 0

def obligadoObtenerDocumentoMilitarArt98 (edad : Anios) : Bool :=
  estaEnEdadMilitarArt5 edad

def documentoMilitarValidoArt99 (_d : DocumentoMilitarArt99) : Bool :=
  true

def reemplazaDocumentosConTIMArt100 (esMilitarServicioActivoOPasivo tieneTIM : Bool) : Bool :=
  esMilitarServicioActivoOPasivo && tieneTIM

def edadMinimaExtranjeroInmigranteArt101 : Anios := ⟨18⟩
def edadMaximaExtranjeroInmigranteArt101 : Anios := ⟨55⟩

def obligadoPortarCedulaInmigranteArt101 (esExtranjeroInmigranteVaron : Bool) (edad : Anios) : Bool :=
  esExtranjeroInmigranteVaron &&
  decide (edadMinimaExtranjeroInmigranteArt101.valor ≤ edad.valor &&
          edad.valor ≤ edadMaximaExtranjeroInmigranteArt101.valor)

def destinoAutorizadoFondoCompensacionArt102 (r : RubroDestinoFondosArt102) : Bool :=
  match r with
  | .otroDestinoAjeno => false
  | _ => true

def convocatoriaEstudianteSuperiorArt103 (cumplioObligacionesLey conformeReglamento : Bool) : Bool :=
  cumplioObligacionesLey && conformeReglamento

def mesLimiteEnvioRegistroCivilArt104 : Meses := ⟨11⟩

def envioRegistroCivilEnPlazoArt104 (mesEnvio : Meses) (ultimoDiaLaborableOAntes : Bool) : Bool :=
  decide (mesEnvio.valor < mesLimiteEnvioRegistroCivilArt104.valor) ||
  (mesEnvio.valor == mesLimiteEnvioRegistroCivilArt104.valor && ultimoDiaLaborableOAntes)

def plazoApelacionDiasArt105 : Dias := ⟨30⟩

def apelacionEnPlazoArt105 (diasDesdeResolucionCentro : Dias) : Bool :=
  decide (diasDesdeResolucionCentro.valor ≤ plazoApelacionDiasArt105.valor)

def obligadoEspacioGratuitoMediosArt106 (solicitadoPorDirMovilizacion : Bool) : Bool :=
  solicitadoPorDirMovilizacion

def obligadoDifundirPublicacionesSMOArt107 (esDependenciaEmpresaInstitutoOFuerzaPublica : Bool) : Bool :=
  esDependenciaEmpresaInstitutoOFuerzaPublica

def vigenciaLeyDesdeROArt109 (publicadaEnRO : Bool) (diaActual diaPublicacion : Dias) : Bool :=
  publicadaEnRO && decide (diaPublicacion.valor ≤ diaActual.valor)

-- ============================================================================
-- 5. Clasificación exhaustiva 109/109
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1", categoria := .no_operativa, resumen := "Finalidad declarativa de la Ley de Servicio Militar Obligatorio.", funcionesAsociadas := [] }
  , { unidadId := "art-2", categoria := .regla_determinista, resumen := "Obligación cívica de todo ecuatoriano de capacitarse y participar en defensa y desarrollo.", funcionesAsociadas := ["deberCivicoServicioMilitarArt2"] }
  , { unidadId := "art-3", categoria := .no_operativa, resumen := "Remisión normativa general a la Ley, su Reglamento y leyes conexas.", funcionesAsociadas := [] }
  , { unidadId := "art-4", categoria := .no_operativa, resumen := "Objetivos programáticos del Servicio Militar Obligatorio (literales a–e).", funcionesAsociadas := [] }
  , { unidadId := "art-5", categoria := .definicion, resumen := "Definición de edad militar comprendida entre los 18 y 55 años de edad.", funcionesAsociadas := ["edadMilitarMinimaArt5", "edadMilitarMaximaArt5", "estaEnEdadMilitarArt5"] }
  , { unidadId := "art-6", categoria := .definicion, resumen := "Definición de leva como el grupo de ecuatorianos nacidos en un mismo año.", funcionesAsociadas := ["perteneceALevaArt6"] }
  , { unidadId := "art-7", categoria := .regla_mixta, resumen := "Incorporación de mujeres cuando las necesidades de la Defensa Nacional lo ameriten según Reglamento.", funcionesAsociadas := ["incorporacionMujeresHabilitadaArt7", "fronteraArt7NecesidadesDefensaMujeres"] }
  , { unidadId := "art-8", categoria := .regla_determinista, resumen := "Sujeción de ecuatorianos varones en edad militar a las obligaciones de la Ley.", funcionesAsociadas := ["obligadoVaronEdadMilitarArt8"] }
  , { unidadId := "art-9", categoria := .regla_determinista, resumen := "Obligaciones de ecuatorianos por naturalización en edad militar desde la inscripción de la carta.", funcionesAsociadas := ["obligadoNaturalizadoArt9"] }
  , { unidadId := "art-10", categoria := .regla_determinista, resumen := "Catálogo taxativo de las siete autoridades del Servicio Militar Obligatorio.", funcionesAsociadas := ["esAutoridadSMOArt10"] }
  , { unidadId := "art-11", categoria := .regla_determinista, resumen := "Organismos responsables de la aplicación de la Ley.", funcionesAsociadas := ["esOrganismoAplicacionSMOArt11"] }
  , { unidadId := "art-12", categoria := .regla_determinista, resumen := "Designación de la Dirección de Movilización como máximo organismo responsable.", funcionesAsociadas := ["esMaximoOrganismoResponsableArt12"] }
  , { unidadId := "art-13", categoria := .regla_determinista, resumen := "Funciones y responsabilidades de la Dirección de Movilización de las Fuerzas Armadas.", funcionesAsociadas := ["ejerceCompetenciaDirMovilizacionArt13"] }
  , { unidadId := "art-14", categoria := .regla_determinista, resumen := "Funcionamiento permanente de Centros de Reclutamiento y Reservas en capitales provinciales y cabeceras cantonales.", funcionesAsociadas := ["centroReclutamientoEnJurisdiccionArt14"] }
  , { unidadId := "art-15", categoria := .regla_determinista, resumen := "Responsabilidades de los Centros de Reclutamiento y Reservas, incluido contacto luego de 2 años de licenciados.", funcionesAsociadas := ["aniosContactoLicenciadosArt15", "mantieneContactoLicenciadosArt15"] }
  , { unidadId := "art-16", categoria := .regla_determinista, resumen := "Responsabilidades de los Comandos de División y Brigada o sus equivalentes.", funcionesAsociadas := ["ejerceResponsabilidadComandoDivisionArt16"] }
  , { unidadId := "art-17", categoria := .definicion, resumen := "Procedimiento de registro sobre padrones del Registro Civil con excepciones, anticipos, diferimientos y voluntarios.", funcionesAsociadas := ["participaEnSorteoPorRegistroArt17"] }
  , { unidadId := "art-18", categoria := .regla_determinista, resumen := "Período improrrogable de registro comprendido entre enero (1) y mayo (5) de cada año.", funcionesAsociadas := ["enPeriodoRegistroArt18"] }
  , { unidadId := "art-19", categoria := .regla_derrotable, resumen := "Dispensa de presentación personal para minusválidos, recluidos y residentes en el exterior mediante aviso por terceros.", funcionesAsociadas := ["puedeInformarPorTercerosArt19"] }
  , { unidadId := "art-20", categoria := .regla_determinista, resumen := "Plazo de 30 días desde el arribo al país para legalizar situación militar de retornados.", funcionesAsociadas := ["plazoLegalizarRetornoExteriorDiasArt20", "legalizaSituacionEnPlazoExteriorArt20"] }
  , { unidadId := "art-21", categoria := .regla_determinista, resumen := "Exigencia de documentos y certificados justificativos para obtener exención.", funcionesAsociadas := ["solicitudExencionJustificadaArt21"] }
  , { unidadId := "art-22", categoria := .regla_determinista, resumen := "Elaboración del listado definitivo por Centros de Reclutamiento y Reservas.", funcionesAsociadas := ["integraListadoDefinitivoArt22"] }
  , { unidadId := "art-23", categoria := .regla_determinista, resumen := "Inclusión automática en sorteo de quienes no presenten solicitud de voluntariado, exención, anticipo o diferimiento.", funcionesAsociadas := ["pasaAutomaticamenteASorteoArt23"] }
  , { unidadId := "art-24", categoria := .definicion, resumen := "Definición de sorteo sobre padrones depurados excluyendo voluntarios, exceptuados, anticipos y diferidos.", funcionesAsociadas := ["excluidoDeSorteoArt24"] }
  , { unidadId := "art-25", categoria := .regla_determinista, resumen := "Determinación anual de cupos considerando prioritariamente a los voluntarios.", funcionesAsociadas := ["determinaCuposSorteoArt25"] }
  , { unidadId := "art-26", categoria := .regla_determinista, resumen := "Fecha improrrogable del sorteo: segundo viernes del mes de junio de cada año.", funcionesAsociadas := ["esFechaSorteoLegalArt26"] }
  , { unidadId := "art-27", categoria := .regla_determinista, resumen := "Elaboración del acta de sorteo con nómina de favorecidos y no favorecidos.", funcionesAsociadas := ["actaSorteoValidaArt27"] }
  , { unidadId := "art-28", categoria := .regla_determinista, resumen := "Publicación del listado definitivo de favorecidos en la última semana de junio.", funcionesAsociadas := ["publicacionSorteoEnPlazoArt28"] }
  , { unidadId := "art-29", categoria := .regla_determinista, resumen := "Presentación de favorecidos a calificación y retiro de comprobante de no favorecidos previo pago de cuota.", funcionesAsociadas := ["tramitePostSorteoArt29"] }
  , { unidadId := "art-30", categoria := .regla_determinista, resumen := "Obligación de calificación y selección física, médica y psicológica para favorecidos y voluntarios.", funcionesAsociadas := ["sometidoACalificacionYSeleccionArt30"] }
  , { unidadId := "art-31", categoria := .regla_determinista, resumen := "Citación pública a favorecidos en el sorteo para calificación, selección y destinación.", funcionesAsociadas := ["citacionPublicaValidaArt31"] }
  , { unidadId := "art-32", categoria := .definicion, resumen := "Definición de destinación como asignación de idóneos a unidades de cumplimiento.", funcionesAsociadas := ["destinacionValidaArt32"] }
  , { unidadId := "art-33", categoria := .regla_determinista, resumen := "Responsabilidad de la Dirección de Movilización a través de los Centros en calificación y destinación.", funcionesAsociadas := ["ejecutaCalificacionCentroArt33"] }
  , { unidadId := "art-34", categoria := .regla_determinista, resumen := "Clasificación en idóneos y no idóneos y entrega del documento militar correspondiente.", funcionesAsociadas := ["documentoClasificacionIdoneidadArt34"] }
  , { unidadId := "art-35", categoria := .regla_derrotable, resumen := "Prohibición de salida del país para favorecidos en sorteo salvo casos reglamentarios.", funcionesAsociadas := ["puedeAbandonarPaisFavorecidoArt35"] }
  , { unidadId := "art-36", categoria := .regla_determinista, resumen := "Período de calificación, selección y destinación de julio (7) a noviembre (11) de cada año.", funcionesAsociadas := ["enPeriodoCalificacionSeleccionArt36"] }
  , { unidadId := "art-37", categoria := .regla_determinista, resumen := "Calificación como remisos de los favorecidos que no se presentaren a calificación y selección.", funcionesAsociadas := ["esRemisoPorNoPresentarseCalificacionArt37"] }
  , { unidadId := "art-38", categoria := .definicion, resumen := "Definición de acuartelamiento como incorporación en calidad de conscriptos.", funcionesAsociadas := ["incorporadoPorAcuartelamientoArt38"] }
  , { unidadId := "art-39", categoria := .regla_determinista, resumen := "Ejecución de acuartelamientos en la forma y fechas reglamentarias.", funcionesAsociadas := ["acuartelamientoConformeReglamentoArt39"] }
  , { unidadId := "art-40", categoria := .regla_derrotable, resumen := "Exclusiones del acuartelamiento para cadetes de escuelas militares/policía, seminarios y centros de rehabilitación.", funcionesAsociadas := ["excluidoAcuartelamientoArt40"] }
  , { unidadId := "art-41", categoria := .regla_determinista, resumen := "Entrega de comprobante de no favorecido a acuartelados no dados de alta.", funcionesAsociadas := ["documentoNoDadoDeAltaArt41"] }
  , { unidadId := "art-42", categoria := .regla_derrotable, resumen := "Calificación como remiso por inasistencia al acuartelamiento salvo exclusión del Art. 40.", funcionesAsociadas := ["esRemisoPorNoAcuartelarseArt42"] }
  , { unidadId := "art-43", categoria := .definicion, resumen := "Definición de servicio activo dentro de los efectivos orgánicos permanentes.", funcionesAsociadas := ["esServicioActivoArt43"] }
  , { unidadId := "art-44", categoria := .regla_determinista, resumen := "Determinación del servicio activo y fuero militar desde la publicación del alta en Orden General.", funcionesAsociadas := ["sujetoALeyesMilitaresPorAltaArt44"] }
  , { unidadId := "art-45", categoria := .regla_derrotable, resumen := "Duración de 12 meses del servicio activo, prorrogable en guerra o emergencia nacional.", funcionesAsociadas := ["duracionServicioActivoMesesArt45", "cumplioTiempoServicioActivoArt45"] }
  , { unidadId := "art-46", categoria := .regla_determinista, resumen := "Unidades y repartos de las tres ramas o convenios autorizados para cumplir servicio activo.", funcionesAsociadas := ["unidadServicioActivoValidaArt46"] }
  , { unidadId := "art-47", categoria := .regla_determinista, resumen := "Selección de mejores conscriptos para cursos especiales de oficiales y clases de reserva.", funcionesAsociadas := ["seleccionadoCursoOficialesReservaArt47"] }
  , { unidadId := "art-48", categoria := .regla_determinista, resumen := "Prohibición de llenar vacantes producidas tras la publicación del alta en Orden General.", funcionesAsociadas := ["puedeLlenarVacanteConscriptoArt48"] }
  , { unidadId := "art-49", categoria := .regla_determinista, resumen := "Equivalencia de servicio activo (1 año en escuelas de oficiales o 3 años en colegios militares).", funcionesAsociadas := ["tieneDerechoExentoInstruidoArt49"] }
  , { unidadId := "art-50", categoria := .regla_mixta, resumen := "Siete causales de interrupción total o parcial del servicio activo.", funcionesAsociadas := ["interrumpeServicioActivoArt50", "fronteraArt50ConvenirBuenServicio"] }
  , { unidadId := "art-51", categoria := .regla_determinista, resumen := "Pase a disposición con licencia temporal al finalizar el servicio activo.", funcionesAsociadas := ["pasaADisposicionLicenciaTemporalArt51"] }
  , { unidadId := "art-52", categoria := .regla_determinista, resumen := "Entrega de cédula militar de reservista con grado alcanzado al finalizar servicio activo.", funcionesAsociadas := ["recibeCedulaReservistaAlFinalizarArt52"] }
  , { unidadId := "art-53", categoria := .regla_determinista, resumen := "Permanencia de 5 años en situación a disposición con licencia temporal sin remuneración.", funcionesAsociadas := ["duracionDisposicionLicenciaTemporalAniosArt53", "permaneceEnDisposicionLicenciaTemporalArt53"] }
  , { unidadId := "art-54", categoria := .regla_determinista, resumen := "Inclusión de los exentos instruidos del Art. 49 en disposición con licencia temporal.", funcionesAsociadas := ["exentoInstruidoEnLicenciaTemporalArt54"] }
  , { unidadId := "art-55", categoria := .regla_determinista, resumen := "Asignación de reservistas a unidades militares por la Dirección de Movilización.", funcionesAsociadas := ["responsabilidadControlReservistaArt55"] }
  , { unidadId := "art-56", categoria := .regla_determinista, resumen := "Control por Centros de Reclutamiento de los no asignados a las Fuerzas.", funcionesAsociadas := ["controlCentroNoAsignadosArt56"] }
  , { unidadId := "art-57", categoria := .regla_determinista, resumen := "Incorporación mediante Acuerdo Ministerial por agresión externa, guerra, conmoción o reentrenamiento.", funcionesAsociadas := ["procedenciaLlamamientoLicenciaTemporalArt57"] }
  , { unidadId := "art-58", categoria := .regla_determinista, resumen := "Obligación de retorno inmediato desde el exterior para personal con licencia temporal notificado.", funcionesAsociadas := ["obligadoRetornarExteriorLicenciaTemporalArt58"] }
  , { unidadId := "art-59", categoria := .regla_determinista, resumen := "Baja mediante Orden General al término del período de 5 años.", funcionesAsociadas := ["bajaAlTerminoLicenciaTemporalArt59"] }
  , { unidadId := "art-60", categoria := .definicion, resumen := "Definición de servicio en las reservas para ciudadanos en edad militar fuera de activo y licencia temporal.", funcionesAsociadas := ["estaEnServicioReservasArt60"] }
  , { unidadId := "art-61", categoria := .regla_determinista, resumen := "Clasificación en reservas con instrucción y reservas sin instrucción.", funcionesAsociadas := ["clasificacionReservaConInstruccionArt61"] }
  , { unidadId := "art-62", categoria := .regla_determinista, resumen := "Organización y control de reservas por Dirección de Movilización en coordinación con Dirección Nacional.", funcionesAsociadas := ["controlReservasPorDirMovilizacionArt62"] }
  , { unidadId := "art-63", categoria := .regla_determinista, resumen := "Llamamiento de reservas con instrucción por Decreto Ejecutivo (crisis) o Acuerdo Ministerial (reentrenamiento).", funcionesAsociadas := ["instrumentoLlamamientoReservaArt63"] }
  , { unidadId := "art-64", categoria := .regla_determinista, resumen := "Efectividad de la incorporación mediante publicación del alta en la Orden General.", funcionesAsociadas := ["incorporacionReservaEfectivaArt64"] }
  , { unidadId := "art-65", categoria := .regla_determinista, resumen := "Obligación de retorno inmediato de reservistas en el exterior notificados diplomáticamente.", funcionesAsociadas := ["obligadoRetornarExteriorReservaArt65"] }
  , { unidadId := "art-66", categoria := .regla_determinista, resumen := "Reintegración automática a las reservas tras publicación de baja al concluir la causa.", funcionesAsociadas := ["reintegraAutomaticamenteAReservasArt66"] }
  , { unidadId := "art-67", categoria := .regla_determinista, resumen := "Obtención de cédula de licencia final al cumplir los 55 años de edad.", funcionesAsociadas := ["edadLicenciaFinalArt67", "obtieneCedulaLicenciaFinalArt67"] }
  , { unidadId := "art-68", categoria := .regla_determinista, resumen := "Presentación voluntaria de la leva convocada dentro del plazo de registro del Art. 18.", funcionesAsociadas := ["solicitudVoluntarioEnPlazoArt68"] }
  , { unidadId := "art-69", categoria := .regla_determinista, resumen := "Aceptación de solicitudes voluntarias por jefes de Centros conforme al Reglamento.", funcionesAsociadas := ["jefeCentroAceptaVoluntarioArt69"] }
  , { unidadId := "art-70", categoria := .definicion, resumen := "Anticipo y diferimiento como derechos para adelantar o postergar temporalmente el servicio activo.", funcionesAsociadas := ["ejerceDerechoAnticipoODiferimientoArt70"] }
  , { unidadId := "art-71", categoria := .regla_determinista, resumen := "Topes temporales: anticipo hasta 1 año y diferimiento hasta un máximo de 2 años.", funcionesAsociadas := ["maxAniosAnticipoArt71", "maxAniosDiferimientoArt71", "plazoAnticipoValidoArt71", "plazoDiferimientoValidoArt71"] }
  , { unidadId := "art-72", categoria := .regla_determinista, resumen := "Solicitud escrita y justificada en período de registro ante Jefe del Centro.", funcionesAsociadas := ["solicitudAnticipoODiferimientoValidaArt72"] }
  , { unidadId := "art-73", categoria := .regla_determinista, resumen := "Comprobante de diferimiento y condición de remiso ante inasistencia al acuartelamiento fijado.", funcionesAsociadas := ["remisoPorIncumplirDiferimientoArt73"] }
  , { unidadId := "art-74", categoria := .definicion, resumen := "Definición de exención como dispensa en tiempo de paz que cesa con su causa.", funcionesAsociadas := ["exencionEfectivaEnPazArt74"] }
  , { unidadId := "art-75", categoria := .regla_mixta, resumen := "Siete causales taxativas de exención del servicio activo previa comprobación documental.", funcionesAsociadas := ["exentoServicioActivoArt75", "fronteraArt75SostenVidaConyugal"] }
  , { unidadId := "art-76", categoria := .regla_determinista, resumen := "Derecho a recibir documentos militares acreditativos del cumplimiento legal.", funcionesAsociadas := ["derechoDocumentoMilitarArt76"] }
  , { unidadId := "art-77", categoria := .regla_determinista, resumen := "Prioridad de voluntarios licenciados para ingresar a FFAA, Fuerza Auxiliar y Paramilitares.", funcionesAsociadas := ["prioridadIngresoFuerzasArt77"] }
  , { unidadId := "art-78", categoria := .regla_determinista, resumen := "Derecho a prestaciones ISSFFAA por invalidez o fallecimiento en actos de servicio.", funcionesAsociadas := ["coberturaISSFFAAPorActoServicioArt78"] }
  , { unidadId := "art-79", categoria := .regla_determinista, resumen := "Otorgamiento de cédula militar de reservista a conscripto dado de baja por enfermedad.", funcionesAsociadas := ["cedulaReservistaPorBajaEnfermedadArt79"] }
  , { unidadId := "art-80", categoria := .regla_determinista, resumen := "Derecho de retorno al puesto de trabajo público o privado tras servicio, reentrenamiento o movilización.", funcionesAsociadas := ["derechoRetornoTrabajoArt80"] }
  , { unidadId := "art-81", categoria := .regla_determinista, resumen := "Escala salarial durante llamamiento: 100 % mes 1, 50 % mes 2 y 25 % mes 3.", funcionesAsociadas := ["porcentajeSueldoLlamamientoBpsArt81"] }
  , { unidadId := "art-82", categoria := .regla_determinista, resumen := "Exoneración de cuota de compensación militar al salir del país por cumplimiento de servicio activo.", funcionesAsociadas := ["exoneradoCuotaCompensacionAlSalirArt82"] }
  , { unidadId := "art-83", categoria := .regla_determinista, resumen := "Obligación patronal de continuar aportando al IESS durante el servicio activo hasta el licenciamiento.", funcionesAsociadas := ["empleadorPagaAportesIESSArt83"] }
  , { unidadId := "art-84", categoria := .regla_determinista, resumen := "Preferencia laboral en FFAA, Policía, Paramilitares y entidades públicas.", funcionesAsociadas := ["preferenciaCargosPublicosArt84"] }
  , { unidadId := "art-85", categoria := .regla_determinista, resumen := "Opción de los voluntarios para elegir Fuerza, arma y lugar del servicio activo.", funcionesAsociadas := ["voluntarioEligeFuerzaArmaLugarArt85"] }
  , { unidadId := "art-86", categoria := .definicion, resumen := "Definición de infracción como toda transgresión o incumplimiento a la Ley y Reglamento.", funcionesAsociadas := ["esInfraccionSMOArt86"] }
  , { unidadId := "art-87", categoria := .regla_determinista, resumen := "Catálogo de las ocho infracciones tipificadas en los literales a–h.", funcionesAsociadas := ["tipificaInfraccionArt87"] }
  , { unidadId := "art-88", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional en el corpus vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-89", categoria := .regla_derrotable, resumen := "Cuantía de multas en porcentajes del SMVG (50 %+20 %/año, 100 %+20 %/año, 300 %, 500 % y 300 % salvo salud/exterior).", funcionesAsociadas := ["calcularMultaPorcentajeSMVGArt89"] }
  , { unidadId := "art-90", categoria := .regla_determinista, resumen := "No exención de convocatoria al servicio activo pese al pago de la multa.", funcionesAsociadas := ["eximeConvocatoriaPorPagoMultaArt90"] }
  , { unidadId := "art-91", categoria := .regla_determinista, resumen := "Tipificación como desertores ante inasistencia a llamamiento por agresión, guerra o conmoción.", funcionesAsociadas := ["esDesertorPorMovilizacionArt91"] }
  , { unidadId := "art-92", categoria := .regla_determinista, resumen := "Responsabilidad penal común por emisión o uso doloso de documentos falsos.", funcionesAsociadas := ["sancionFalsedadDocumentosArt92"] }
  , { unidadId := "art-93", categoria := .regla_determinista, resumen := "Sanción disciplinaria a autoridades militares y empleados civiles conforme leyes militares.", funcionesAsociadas := ["sancionAutoridadOEmpleadoMilitarArt93"] }
  , { unidadId := "art-94", categoria := .regla_determinista, resumen := "Habilitación a remisos para tramitar cédula militar cuando su leva pase a licencia temporal.", funcionesAsociadas := ["puedeTramitarCedulaRemisoArt94"] }
  , { unidadId := "art-95", categoria := .regla_determinista, resumen := "Sujeción de infracciones militares cometidas en servicio activo a leyes y reglamentos militares.", funcionesAsociadas := ["sancionInfraccionMilitarEnServicioActivoArt95"] }
  , { unidadId := "art-96", categoria := .regla_determinista, resumen := "Emisión de títulos de crédito con plazo de 8 días para pago y acción coactiva posterior.", funcionesAsociadas := ["plazoPagoTituloCreditoDiasArt96", "procedeAccionCoactivaArt96"] }
  , { unidadId := "art-97", categoria := .regla_derrotable, resumen := "Cuota de compensación militar: 20 % SMVG (no servicio), 200 % (sin instrucción sale), 500 % (remiso sale o inmigrante); exento no idóneo.", funcionesAsociadas := ["calcularCuotaCompensacionPctSMVGArt97"] }
  , { unidadId := "art-98", categoria := .regla_determinista, resumen := "Responsabilidad de ecuatorianos en edad militar de obtener sus documentos militares.", funcionesAsociadas := ["obligadoObtenerDocumentoMilitarArt98"] }
  , { unidadId := "art-99", categoria := .regla_determinista, resumen := "Catálogo vigente de documentos militares (literales a–d y f–i; literal e derogado).", funcionesAsociadas := ["documentoMilitarValidoArt99"] }
  , { unidadId := "art-100", categoria := .regla_determinista, resumen := "Sustitución de documentos del Art. 99 por la tarjeta de identificación militar en servicio activo/pasivo.", funcionesAsociadas := ["reemplazaDocumentosConTIMArt100"] }
  , { unidadId := "art-101", categoria := .regla_determinista, resumen := "Obligación de portar cédula de extranjero inmigrante para varones de 18 a 55 años.", funcionesAsociadas := ["obligadoPortarCedulaInmigranteArt101"] }
  , { unidadId := "art-102", categoria := .regla_determinista, resumen := "Depósito en Cuenta Cuota de Compensación Militar y afectación exclusiva a cinco destinos legales.", funcionesAsociadas := ["destinoAutorizadoFondoCompensacionArt102"] }
  , { unidadId := "art-103", categoria := .regla_determinista, resumen := "Convocatoria al servicio activo de estudiantes de educación superior conforme a Ley y Reglamento.", funcionesAsociadas := ["convocatoriaEstudianteSuperiorArt103"] }
  , { unidadId := "art-104", categoria := .regla_determinista, resumen := "Remisión obligatoria de información por Registro Civil hasta el último día laborable de noviembre (mes 11).", funcionesAsociadas := ["envioRegistroCivilEnPlazoArt104"] }
  , { unidadId := "art-105", categoria := .regla_determinista, resumen := "Reclamos ante Centro cercano y recurso de apelación en plazo de 30 días ante Director de Movilización.", funcionesAsociadas := ["plazoApelacionDiasArt105", "apelacionEnPlazoArt105"] }
  , { unidadId := "art-106", categoria := .regla_determinista, resumen := "Obligación de medios de comunicación de proporcionar espacios gratuitos a solicitud de Dirección de Movilización.", funcionesAsociadas := ["obligadoEspacioGratuitoMediosArt106"] }
  , { unidadId := "art-107", categoria := .regla_determinista, resumen := "Obligación de dependencias, empresas, institutos y fuerza pública de difundir publicaciones oficiales.", funcionesAsociadas := ["obligadoDifundirPublicacionesSMOArt107"] }
  , { unidadId := "art-108", categoria := .no_operativa, resumen := "Artículo declarado inconstitucional en el corpus vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-109", categoria := .regla_determinista, resumen := "Derogatoria expresa del D.S. 1758 (1977) y D.E. 63 (1981) y vigencia desde su publicación en el Registro Oficial.", funcionesAsociadas := ["vigenciaLeyDesdeROArt109"] }
  ]

-- ============================================================================
-- 6. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 :
    clasificacion.map (·.unidadId) = unidadesOficiales := by
  rfl

theorem thm_edad_militar_acotada_18_a_55_art5 :
    ∀ (e : Anios),
      estaEnEdadMilitarArt5 e = true → 18 ≤ e.valor ∧ e.valor ≤ 55 := by
  intro e he
  unfold estaEnEdadMilitarArt5 edadMilitarMinimaArt5 edadMilitarMaximaArt5 at he
  simp only [Bool.and_eq_true, decide_eq_true_eq] at he
  exact he

theorem thm_exclusiones_sorteo_art24 :
    ∀ (vol exc ant dif : Bool),
      (vol = true ∨ exc = true ∨ ant = true ∨ dif = true) →
      excluidoDeSorteoArt24 vol exc ant dif = true := by
  intro vol exc ant dif h
  unfold excluidoDeSorteoArt24
  rcases h with rfl | rfl | rfl | rfl <;> simp

theorem thm_pago_multa_no_exime_convocatoria_art90 :
    ∀ (p : Bool), eximeConvocatoriaPorPagoMultaArt90 p = false := by
  intro p
  rfl

theorem thm_no_idoneo_exento_cuota_art97 :
    calcularCuotaCompensacionPctSMVGArt97 .noIdoneo = 0 := by
  rfl

theorem thm_justificacion_salud_exime_multa_reentrenamiento_art89 :
    ∀ (m c : Nat),
      calcularMultaPorcentajeSMVGArt89 .noAsistirReentrenamiento m c true = 0 := by
  intro m c
  rfl

theorem thm_licencia_temporal_termina_a_los_5_anios_art53_art59 :
    ∀ (a : Anios),
      5 ≤ a.valor →
      permaneceEnDisposicionLicenciaTemporalArt53 a = false ∧
      bajaAlTerminoLicenciaTemporalArt59 a true = true := by
  intro a ha
  unfold permaneceEnDisposicionLicenciaTemporalArt53 bajaAlTerminoLicenciaTemporalArt59
    duracionDisposicionLicenciaTemporalAniosArt53
  have hnot : ¬ (a.valor < 5) := by omega
  simp [hnot, ha]

theorem thm_sueldo_llamamiento_decreciente_art81 :
    (porcentajeSueldoLlamamientoBpsArt81 ⟨1⟩).valor >
      (porcentajeSueldoLlamamientoBpsArt81 ⟨2⟩).valor ∧
    (porcentajeSueldoLlamamientoBpsArt81 ⟨2⟩).valor >
      (porcentajeSueldoLlamamientoBpsArt81 ⟨3⟩).valor := by
  decide

-- ============================================================================
-- 7. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 2, 5, 6, 7, 8, 9 (edad militar 17/18/19 y 54/55/56)
    deberCivicoServicioMilitarArt2 true true = true ∧
    estaEnEdadMilitarArt5 ⟨17⟩ = false ∧
    estaEnEdadMilitarArt5 ⟨18⟩ = true ∧
    estaEnEdadMilitarArt5 ⟨19⟩ = true ∧
    estaEnEdadMilitarArt5 ⟨54⟩ = true ∧
    estaEnEdadMilitarArt5 ⟨55⟩ = true ∧
    estaEnEdadMilitarArt5 ⟨56⟩ = false ∧
    perteneceALevaArt6 2008 2008 = true ∧
    incorporacionMujeresHabilitadaArt7 true true = true ∧
    obligadoVaronEdadMilitarArt8 true ⟨18⟩ = true ∧
    obligadoNaturalizadoArt9 ⟨25⟩ true = true ∧
    -- Art. 10 - 16 (licenciados 1/2/3 años)
    esAutoridadSMOArt10 .presidenteRepublica = true ∧
    esAutoridadSMOArt10 .otraAutoridad = false ∧
    esOrganismoAplicacionSMOArt11 .centrosReclutamientoYReservas = true ∧
    esOrganismoAplicacionSMOArt11 .otroOrganismo = false ∧
    esMaximoOrganismoResponsableArt12 .direccionMovilizacion = true ∧
    ejerceCompetenciaDirMovilizacionArt13 .direccionMovilizacion true = true ∧
    centroReclutamientoEnJurisdiccionArt14 true = true ∧
    mantieneContactoLicenciadosArt15 ⟨1⟩ = false ∧
    mantieneContactoLicenciadosArt15 ⟨2⟩ = true ∧
    mantieneContactoLicenciadosArt15 ⟨3⟩ = true ∧
    ejerceResponsabilidadComandoDivisionArt16 .comandosDivisionBrigada true = true ∧
    -- Art. 17 - 23 (registro meses 0/1/2 y 4/5/6; retorno exterior 29/30/31 días)
    participaEnSorteoPorRegistroArt17 true false = true ∧
    enPeriodoRegistroArt18 ⟨0⟩ true = false ∧
    enPeriodoRegistroArt18 ⟨1⟩ true = true ∧
    enPeriodoRegistroArt18 ⟨2⟩ true = true ∧
    enPeriodoRegistroArt18 ⟨4⟩ true = true ∧
    enPeriodoRegistroArt18 ⟨5⟩ true = true ∧
    enPeriodoRegistroArt18 ⟨6⟩ true = false ∧
    puedeInformarPorTercerosArt19 false false true ⟨3⟩ = true ∧
    legalizaSituacionEnPlazoExteriorArt20 true ⟨29⟩ = true ∧
    legalizaSituacionEnPlazoExteriorArt20 true ⟨30⟩ = true ∧
    legalizaSituacionEnPlazoExteriorArt20 true ⟨31⟩ = false ∧
    solicitudExencionJustificadaArt21 true = true ∧
    integraListadoDefinitivoArt22 true false false false = true ∧
    pasaAutomaticamenteASorteoArt23 true false = true := by
  decide

example :
    -- Art. 24 - 42 (sorteo junio = 6, segundo viernes = 2; calificación meses 6/7/8 y 10/11/12)
    excluidoDeSorteoArt24 false false false false = false ∧
    determinaCuposSorteoArt25 1000 300 = 700 ∧
    esFechaSorteoLegalArt26 ⟨5⟩ 2 = false ∧
    esFechaSorteoLegalArt26 ⟨6⟩ 2 = true ∧
    esFechaSorteoLegalArt26 ⟨7⟩ 2 = false ∧
    esFechaSorteoLegalArt26 ⟨6⟩ 1 = false ∧
    esFechaSorteoLegalArt26 ⟨6⟩ 3 = false ∧
    actaSorteoValidaArt27 true true = true ∧
    publicacionSorteoEnPlazoArt28 ⟨5⟩ true true = false ∧
    publicacionSorteoEnPlazoArt28 ⟨6⟩ true true = true ∧
    publicacionSorteoEnPlazoArt28 ⟨7⟩ true true = false ∧
    tramitePostSorteoArt29 false true = true ∧
    -- Art. 30 - 42 (calificación meses 6/7/8 y 10/11/12)
    sometidoACalificacionYSeleccionArt30 true false = true ∧
    citacionPublicaValidaArt31 true true = true ∧
    destinacionValidaArt32 true true = true ∧
    ejecutaCalificacionCentroArt33 true = true ∧
    documentoClasificacionIdoneidadArt34 true = .ordenPresentacionAcuartelamiento ∧
    puedeAbandonarPaisFavorecidoArt35 true false = false ∧
    enPeriodoCalificacionSeleccionArt36 ⟨6⟩ = false ∧
    enPeriodoCalificacionSeleccionArt36 ⟨7⟩ = true ∧
    enPeriodoCalificacionSeleccionArt36 ⟨8⟩ = true ∧
    enPeriodoCalificacionSeleccionArt36 ⟨10⟩ = true ∧
    enPeriodoCalificacionSeleccionArt36 ⟨11⟩ = true ∧
    enPeriodoCalificacionSeleccionArt36 ⟨12⟩ = false ∧
    esRemisoPorNoPresentarseCalificacionArt37 true false = true ∧
    incorporadoPorAcuartelamientoArt38 true true = true ∧
    acuartelamientoConformeReglamentoArt39 true = true ∧
    excluidoAcuartelamientoArt40 true false false true = true ∧
    documentoNoDadoDeAltaArt41 true false = some .comprobanteNoFavorecido ∧
    esRemisoPorNoAcuartelarseArt42 true false false false false false = true := by
  decide

example :
    -- Art. 43 - 59 (servicio activo 11/12/13 meses; escuela 0/1/2; colegio 2/3/4; licencia temporal 4/5/6 años)
    esServicioActivoArt43 true true = true ∧
    sujetoALeyesMilitaresPorAltaArt44 true = true ∧
    cumplioTiempoServicioActivoArt45 ⟨11⟩ false false = false ∧
    cumplioTiempoServicioActivoArt45 ⟨12⟩ false false = true ∧
    cumplioTiempoServicioActivoArt45 ⟨13⟩ false false = true ∧
    unidadServicioActivoValidaArt46 true false = true ∧
    seleccionadoCursoOficialesReservaArt47 true true = true ∧
    puedeLlenarVacanteConscriptoArt48 true = false ∧
    tieneDerechoExentoInstruidoArt49 ⟨0⟩ ⟨0⟩ false true true = false ∧
    tieneDerechoExentoInstruidoArt49 ⟨1⟩ ⟨0⟩ false true true = true ∧
    tieneDerechoExentoInstruidoArt49 ⟨2⟩ ⟨0⟩ false true true = true ∧
    tieneDerechoExentoInstruidoArt49 ⟨0⟩ ⟨2⟩ true true false = false ∧
    tieneDerechoExentoInstruidoArt49 ⟨0⟩ ⟨3⟩ true true false = true ∧
    tieneDerechoExentoInstruidoArt49 ⟨0⟩ ⟨4⟩ true true false = true ∧
    interrumpeServicioActivoArt50 .fallecimiento = true ∧
    pasaADisposicionLicenciaTemporalArt51 true = .disposicionLicenciaTemporal ∧
    recibeCedulaReservistaAlFinalizarArt52 true = some .cedulaReservista ∧
    permaneceEnDisposicionLicenciaTemporalArt53 ⟨4⟩ = true ∧
    permaneceEnDisposicionLicenciaTemporalArt53 ⟨5⟩ = false ∧
    permaneceEnDisposicionLicenciaTemporalArt53 ⟨6⟩ = false ∧
    exentoInstruidoEnLicenciaTemporalArt54 true = true ∧
    responsabilidadControlReservistaArt55 true = true ∧
    controlCentroNoAsignadosArt56 true false = true ∧
    procedenciaLlamamientoLicenciaTemporalArt57 .reentrenamientoMilitar true = true ∧
    obligadoRetornarExteriorLicenciaTemporalArt58 true true true = true ∧
    bajaAlTerminoLicenciaTemporalArt59 ⟨4⟩ true = false ∧
    bajaAlTerminoLicenciaTemporalArt59 ⟨5⟩ true = true := by
  decide

example :
    -- Art. 60 - 87 (licencia final 54/55/56 años; anticipo 0/1/2; diferimiento 1/2/3; sueldo 10000/5000/2500/0)
    estaEnServicioReservasArt60 ⟨30⟩ false false = true ∧
    clasificacionReservaConInstruccionArt61 true = .reservaConInstruccion ∧
    controlReservasPorDirMovilizacionArt62 true = true ∧
    instrumentoLlamamientoReservaArt63 .agresionExternaGuerraConmocion true false = true ∧
    incorporacionReservaEfectivaArt64 true = true ∧
    obligadoRetornarExteriorReservaArt65 true true true = true ∧
    reintegraAutomaticamenteAReservasArt66 true true = true ∧
    obtieneCedulaLicenciaFinalArt67 true ⟨54⟩ = none ∧
    obtieneCedulaLicenciaFinalArt67 true ⟨55⟩ = some .cedulaLicenciaFinal ∧
    obtieneCedulaLicenciaFinalArt67 true ⟨56⟩ = some .cedulaLicenciaFinal ∧
    solicitudVoluntarioEnPlazoArt68 true ⟨3⟩ = true ∧
    jefeCentroAceptaVoluntarioArt69 true = true ∧
    ejerceDerechoAnticipoODiferimientoArt70 true = true ∧
    plazoAnticipoValidoArt71 ⟨0⟩ = true ∧
    plazoAnticipoValidoArt71 ⟨1⟩ = true ∧
    plazoAnticipoValidoArt71 ⟨2⟩ = false ∧
    plazoDiferimientoValidoArt71 ⟨1⟩ = true ∧
    plazoDiferimientoValidoArt71 ⟨2⟩ = true ∧
    plazoDiferimientoValidoArt71 ⟨3⟩ = false ∧
    solicitudAnticipoODiferimientoValidaArt72 true true ⟨2⟩ = true ∧
    remisoPorIncumplirDiferimientoArt73 true false = true ∧
    exencionEfectivaEnPazArt74 true true = true ∧
    exentoServicioActivoArt75 .hijoVaronSostenFamilia true = true ∧
    -- Art. 76 - 87 (sueldo meses 1/2/3/4 -> 10000/5000/2500/0)
    derechoDocumentoMilitarArt76 true = true ∧
    prioridadIngresoFuerzasArt77 true = true ∧
    coberturaISSFFAAPorActoServicioArt78 true true = true ∧
    cedulaReservistaPorBajaEnfermedadArt79 true true = some .cedulaReservista ∧
    derechoRetornoTrabajoArt80 true true = true ∧
    porcentajeSueldoLlamamientoBpsArt81 ⟨1⟩ = ⟨10000⟩ ∧
    porcentajeSueldoLlamamientoBpsArt81 ⟨2⟩ = ⟨5000⟩ ∧
    porcentajeSueldoLlamamientoBpsArt81 ⟨3⟩ = ⟨2500⟩ ∧
    porcentajeSueldoLlamamientoBpsArt81 ⟨4⟩ = ⟨0⟩ ∧
    exoneradoCuotaCompensacionAlSalirArt82 true = true ∧
    empleadorPagaAportesIESSArt83 true true true = true ∧
    preferenciaCargosPublicosArt84 true = true ∧
    voluntarioEligeFuerzaArmaLugarArt85 true = true ∧
    esInfraccionSMOArt86 true = true ∧
    tipificaInfraccionArt87 .noConcurrirCalificacion = true := by
  decide

example :
    -- Art. 89 - 109 (multas, coactiva 7/8/9, cuotas, inmigrante 17/18/19 y 54/55/56, nov 10/11/12, apelación 29/30/31)
    calcularMultaPorcentajeSMVGArt89 .noPresentarseCalificacion 2 1 false = 90 ∧
    calcularMultaPorcentajeSMVGArt89 .noPresentarseAcuartelamiento 1 1 false = 120 ∧
    calcularMultaPorcentajeSMVGArt89 .empleadorOEducadorIncumplidor 0 2 false = 600 ∧
    calcularMultaPorcentajeSMVGArt89 .incumplirDiferimientoAcuartelamiento 0 1 false = 500 ∧
    calcularMultaPorcentajeSMVGArt89 .noAsistirReentrenamiento 0 1 false = 300 ∧
    esDesertorPorMovilizacionArt91 true true false = true ∧
    sancionFalsedadDocumentosArt92 true = true ∧
    sancionAutoridadOEmpleadoMilitarArt93 true true = true ∧
    puedeTramitarCedulaRemisoArt94 true = true ∧
    sancionInfraccionMilitarEnServicioActivoArt95 true true = true ∧
    procedeAccionCoactivaArt96 ⟨7⟩ false = false ∧
    procedeAccionCoactivaArt96 ⟨8⟩ false = false ∧
    procedeAccionCoactivaArt96 ⟨9⟩ false = true ∧
    calcularCuotaCompensacionPctSMVGArt97 .noRealizaServicioActivo = 20 ∧
    calcularCuotaCompensacionPctSMVGArt97 .sinInstruccionSalePais = 200 ∧
    calcularCuotaCompensacionPctSMVGArt97 .remisoSalePais = 500 ∧
    calcularCuotaCompensacionPctSMVGArt97 .extranjeroInmigranteEdadMilitar = 500 ∧
    obligadoObtenerDocumentoMilitarArt98 ⟨20⟩ = true := by
  decide

example :
    -- Art. 99 - 109 (inmigrante 17/18/19 y 54/55/56, nov 10/11/12, apelación 29/30/31)
    documentoMilitarValidoArt99 .cedulaReservista = true ∧
    reemplazaDocumentosConTIMArt100 true true = true ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨17⟩ = false ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨18⟩ = true ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨19⟩ = true ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨54⟩ = true ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨55⟩ = true ∧
    obligadoPortarCedulaInmigranteArt101 true ⟨56⟩ = false ∧
    destinoAutorizadoFondoCompensacionArt102 .fondoEmergenciaMovilizacion = true ∧
    destinoAutorizadoFondoCompensacionArt102 .otroDestinoAjeno = false ∧
    convocatoriaEstudianteSuperiorArt103 true true = true ∧
    envioRegistroCivilEnPlazoArt104 ⟨10⟩ false = true ∧
    envioRegistroCivilEnPlazoArt104 ⟨11⟩ true = true ∧
    envioRegistroCivilEnPlazoArt104 ⟨11⟩ false = false ∧
    envioRegistroCivilEnPlazoArt104 ⟨12⟩ true = false ∧
    apelacionEnPlazoArt105 ⟨29⟩ = true ∧
    apelacionEnPlazoArt105 ⟨30⟩ = true ∧
    apelacionEnPlazoArt105 ⟨31⟩ = false ∧
    obligadoEspacioGratuitoMediosArt106 true = true ∧
    obligadoDifundirPublicacionesSMOArt107 true = true ∧
    vigenciaLeyDesdeROArt109 true ⟨100⟩ ⟨100⟩ = true ∧
    vigenciaLeyDesdeROArt109 true ⟨99⟩ ⟨100⟩ = false := by
  decide

end LeyesEc.Fase7D.NivelB.L4_ServicioMilitarObligatorioEnLasFuerzasArmadasNacion
