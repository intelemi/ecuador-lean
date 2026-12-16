import LeyesEc.Fase7B.Comun

/-!
# LeyesEc.Fase7D.NivelB.L4_FutbolistaProfesional

Formalización pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
de la **Ley del Futbolista Profesional**
(Suplemento del R.O. No. 325, 14-05-2001; 46/46 unidades).

- `tier`: `autoformalizado-hydrogen-auditado`
- Notas de fidelidad normativa:
  - Arts. 3–7 regulan el contrato escrito obligatorio (plazo mínimo de `1` año cuando el pase
    pertenece al club, renovación tácita por una sola vez, preaviso de `1` mes para no renovar,
    autorización parental bajo `18` años e inscripción en la FEF dentro de `15` días).
  - Art. 13 fija primas mínimas de transferencia del `10 %` (provisional) y `15 %` (definitiva).
  - Arts. 18, 22, 24, 28, 32–37 regulan pago en primeros `10` días, mora de `2` meses y exhorto
    de `15` días, vacaciones de `15` días, descanso de `1` día, protección por lesión de `1` año,
    inactividad de `> 2` años para carta de libertad y plazos de `30` y `15` días en FEF.
-/

namespace LeyesEc.Fase7D.NivelB.L4_FutbolistaProfesional

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

-- ============================================================================
-- 1. Metadatos auditables y catálogo oficial (46/46 unidades)
-- ============================================================================

def slugNorma : String :=
  "ley-del-futbolista-profesional"

def jerarquiaNorma : Peldano425 := .leyOrdinaria

def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def metadatosLey : MetadatosLey7B :=
  { slug := slugNorma
  , peldano := jerarquiaNorma
  , tier := tierFormalizacion
  , totalUnidades := 46
  , fechaVigenciaDesde := 20010514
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
  , "disposicion-transitoria-primera"
  , "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera"
  , "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta"
  , "disposicion-final-unica"
  ]

-- ============================================================================
-- 2. Tipos de dominio jurídico
-- ============================================================================

inductive ModalidadContratoArt3 where
  | tiempoFijo
  | tiempoIndefinido
  | temporada
  | evento
  deriving DecidableEq, Repr, BEq

inductive TitularPaseArt10 where
  | clubLegalmenteConstituido
  | propioFutbolista
  | terceroAjeno
  deriving DecidableEq, Repr, BEq

inductive TipoTransferenciaArt13 where
  | provisional
  | definitiva
  deriving DecidableEq, Repr, BEq

inductive RubroEconomicoArt20 where
  | sueldoMensual
  | primaTransferencia
  | premioPartidoOCertamen
  deriving DecidableEq, Repr, BEq

inductive CausalTerminacionContratoArt30 where
  | muerteFutbolista
  | perdidaCategoriaODisolucionClub
  | mutuoAcuerdoEscritoInscrito
  | transferenciaAOtroClub
  | vencimientoPlazo
  | indisciplinaGraveORepetida
  | desahucioOVistoBueno
  deriving DecidableEq, Repr, BEq

inductive ResultadoControversiaArt37 where
  | pendienteArbitralFEF
  | resueltoEnTribunalFEF
  | habilitadoViaJudicialTrasFaltaAcuerdo
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 3. Constantes y funciones ejecutables por unidad normativa
-- ============================================================================

-- Art. 1 a Art. 8 (Contrato e inscripción)
def esFutbolistaProfesionalArt1
    (contratoEscrito clubAfiliadoFEF reposicionGastos remuneracionPeriodica : Bool) : Bool :=
  contratoEscrito && clubAfiliadoFEF && reposicionGastos && remuneracionPeriodica

def contratoFormaValidaArt2 (esPorEscrito : Bool) : Bool :=
  esPorEscrito

def duracionMinContratoConPaseAniosArt3 : Anios := ⟨1⟩

def modalidadPorDefectoArt3 (tieneEstipulacionExpresa : Bool) (elegida : ModalidadContratoArt3) :
    ModalidadContratoArt3 :=
  if tieneEstipulacionExpresa then elegida else .tiempoIndefinido

def contratoConPaseValidoArt3 (modalidad : ModalidadContratoArt3) (aniosPlazo : Anios) : Bool :=
  match modalidad with
  | .tiempoFijo => decide (aniosPlazo.valor ≥ duracionMinContratoConPaseAniosArt3.valor)
  | .tiempoIndefinido => decide (aniosPlazo.valor ≥ duracionMinContratoConPaseAniosArt3.valor)
  | .temporada => false
  | .evento => false

def contratoSinPasePermitidoArt4 (m : ModalidadContratoArt3) : Bool :=
  match m with
  | .tiempoIndefinido => true
  | .tiempoFijo => true
  | .temporada => true
  | .evento => true

def mesesPreavisoNoRenovacionArt5 : Meses := ⟨1⟩

def renovacionTacitaOperaArt5
    (vencidoPlazo sinNuevoContrato continuaServicios renovacionesPrevias : Bool) : Bool :=
  vencidoPlazo && sinNuevoContrato && continuaServicios && !renovacionesPrevias

def avisoNoRenovacionOportunoArt5 (escrito : Bool) (mesesAnticipacion : Meses) : Bool :=
  escrito && decide (mesesAnticipacion.valor ≥ mesesPreavisoNoRenovacionArt5.valor)

def edadMayoriaArt6 : Anios := ⟨18⟩

def autorizacionContratoMenorArt6 (edad : Anios) (autorizacionEscritaPadres : Bool) : Bool :=
  if edad.valor < edadMayoriaArt6.valor then autorizacionEscritaPadres else true

def plazoInscripcionContratoDiasArt7 : Dias := ⟨15⟩

def inscripcionContratoValidaArt7
    (diasDesdeSuscripcion : Dias) (entregadaCopiaConRazonAlJugador : Bool) : Bool :=
  decide (diasDesdeSuscripcion.valor ≤ plazoInscripcionContratoDiasArt7.valor) &&
  entregadaCopiaConRazonAlJugador

def habilitadoPartidoOficialArt8 (contratoInscritoSecretariaFEF : Bool) : Bool :=
  contratoInscritoSecretariaFEF

-- Art. 9 a Art. 16 (Propiedad de pases y transferencias)
def propietarioPasePermitidoSoloClubArt9 (t : TitularPaseArt10) : Bool :=
  match t with
  | .clubLegalmenteConstituido => true
  | .propioFutbolista => false
  | .terceroAjeno => false

def propietarioPaseValidoArt10 (t : TitularPaseArt10) : Bool :=
  match t with
  | .clubLegalmenteConstituido => true
  | .propioFutbolista => true
  | .terceroAjeno => false

def sancionDirigenteYPaseTerceroArt11
    (titular : TitularPaseArt10) (esDirigente : Bool) : Bool × Bool :=
  match titular with
  | .terceroAjeno => (esDirigente, true)
  | _ => (false, false)

def transferenciaConsentidaArt12 (consentimientoExpresoJugador : Bool) : Bool :=
  consentimientoExpresoJugador

def primaMinimaProvisionalBpsArt13 : PuntosBase := ⟨1000⟩
def primaMinimaDefinitivaBpsArt13 : PuntosBase := ⟨1500⟩

def porcentajeMinimoPrimaArt13 (tipo : TipoTransferenciaArt13) : PuntosBase :=
  match tipo with
  | .provisional => primaMinimaProvisionalBpsArt13
  | .definitiva => primaMinimaDefinitivaBpsArt13

def primaTransferenciaValidaArt13
    (tipo : TipoTransferenciaArt13) (porcentajePactado : PuntosBase) (pagaClubVendedor : Bool) : Bool :=
  pagaClubVendedor && decide (porcentajePactado.valor ≥ (porcentajeMinimoPrimaArt13 tipo).valor)

def contratoTransferenciaValidoArt14
    (escrito inscritoFEF intervieneIntermediario : Bool) : Bool :=
  escrito && inscritoFEF && !intervieneIntermediario

def baseCalculoTransferenciaConCanjeArt15
    (valorEfectivo valorJugadorEnPago : DolaresUSD) : DolaresUSD :=
  ⟨valorEfectivo.valor + valorJugadorEnPago.valor⟩

def autorizaTransferenciaExteriorArt16
    (esEcuatoriano clausulaSeleccionNacional : Bool) : Bool :=
  if esEcuatoriano then clausulaSeleccionNacional else true

-- Art. 17 a Art. 23 (Remuneraciones, mora y Selección Nacional)
def sueldoMinimoValidoArt17 (sueldoMensual salarioMinimoVital : CentavosUSD) : Bool :=
  decide (sueldoMensual.valor ≥ salarioMinimoVital.valor)

def diaLimitePagoMensualArt18 : Dias := ⟨10⟩

def pagoSueldoOportunoArt18 (estipuladoPorMeses : Bool) (diaDelMesPago : Dias) : Bool :=
  estipuladoPorMeses && decide (diaDelMesPago.valor ≥ 1) &&
  decide (diaDelMesPago.valor ≤ diaLimitePagoMensualArt18.valor)

def desgloseContractualCompletoArt19
    (prima sueldoMensual adicionales premioPunto premioClasificacion : Bool) : Bool :=
  prima && sueldoMensual && adicionales && premioPunto && premioClasificacion

def cuentaComoRemuneracionImponibleArt20 (r : RubroEconomicoArt20) : Bool :=
  match r with
  | .sueldoMensual => true
  | .primaTransferencia => false
  | .premioPartidoOCertamen => false

def esAgenteRetencionRentaArt21 (esClubOFef : Bool) : Bool :=
  esClubOFef

def mesesMoraMinimosReclamoArt22 : Meses := ⟨2⟩
def plazoExhortoPagoMoraDiasArt22 : Dias := ⟨15⟩

def procedeReclamoMoraFEFArt22 (mesesMora : Meses) (reclamoEscrito : Bool) : Bool :=
  reclamoEscrito && decide (mesesMora.valor ≥ mesesMoraMinimosReclamoArt22.valor)

def procedeRetencionTaquillaArt22 (clubPagoEnPlazo : Bool) (diasDesdeExhorto : Dias) : Bool :=
  !clubPagoEnPlazo && decide (diasDesdeExhorto.valor ≥ plazoExhortoPagoMoraDiasArt22.valor)

def sueldoSeleccionNacionalValidoArt23
    (pagaFEF sueldoSeleccion sueldoClub generaVinculoLaboralFEF : Bool) : Bool :=
  pagaFEF && sueldoSeleccion && sueldoClub && !generaVinculoLaboralFEF

-- Art. 24 a Art. 29 (Vacaciones, IESS, obligaciones y sanciones)
def mesesMinContratoVacacionesArt24 : Meses := ⟨6⟩
def diasMinVacacionesAnualesArt24 : Dias := ⟨15⟩

def tieneDerechoVacacionesArt24
    (contratoParaEvento : Bool) (mesesContrato : Meses) (diasConcedidos : Dias) : Bool :=
  if contratoParaEvento || mesesContrato.valor < mesesMinContratoVacacionesArt24.valor then true
  else decide (diasConcedidos.valor ≥ diasMinVacacionesAnualesArt24.valor)

def afiliacionIESSObligatoriaArt25 (afiliadoPorClub : Bool) : Bool :=
  afiliadoPorClub

def afiliacionVoluntariaRetiroArt26 (abandonoDefinitivo asumeAportes : Bool) : Bool :=
  abandonoDefinitivo && asumeAportes

def obligacionFutbolistaCumplidaArt27
    (actuaSoloEnClubOAutorizado acudePracticas antidoping cobraHorasExtras : Bool) : Bool :=
  actuaSoloEnClubOAutorizado && acudePracticas && antidoping && !cobraHorasExtras

def diasDescansoSemanalMinArt28 : Dias := ⟨1⟩

def obligacionClubCumplidaArt28
    (servicioMedico cubreLesionCuandoNoIESS concentracionPermanente : Bool)
    (diasDescansoSemanal : Dias) : Bool :=
  servicioMedico && cubreLesionCuandoNoIESS &&
  (concentracionPermanente || decide (diasDescansoSemanal.valor ≥ diasDescansoSemanalMinArt28.valor))

def sancionValidaArt29 (conformeEstatutosYReglamentos : Bool) : Bool :=
  conformeEstatutosYReglamentos

-- Art. 30 a Art. 37 (Terminación, carta de libertad y controversias)
def causalTerminacionValidaArt30 (c : CausalTerminacionContratoArt30) (acuerdoEscritoInscrito : Bool) : Bool :=
  match c with
  | .mutuoAcuerdoEscritoInscrito => acuerdoEscritoInscrito
  | _ => true

def procedeVistoBuenoIndisciplinaArt31
    (vistoBuenoTribunalFEF clubAlDiaSueldos clubAlDiaIESS : Bool) : Bool :=
  vistoBuenoTribunalFEF && clubAlDiaSueldos && clubAlDiaIESS

def esperaMinimaLesionAniosArt32 : Anios := ⟨1⟩

def puedeTerminarContratoLesionadoArt32
    (lesionDeportivaActiva contratoIndefinido : Bool) (aniosDesdeLesion : Anios) : Bool :=
  if !lesionDeportivaActiva then true
  else contratoIndefinido && decide (aniosDesdeLesion.valor ≥ esperaMinimaLesionAniosArt32.valor)

def aniosMinimosInactividadArt33 : Anios := ⟨2⟩

def elegibleCartaLibertadArt33 (aniosInactividadEfectiva : Anios) : Bool :=
  decide (aniosInactividadEfectiva.valor > aniosMinimosInactividadArt33.valor)

def aniosInactividadComputablesArt34 (aniosTotales aniosSuspensionOficial : Anios) : Anios :=
  ⟨aniosTotales.valor - aniosSuspensionOficial.valor⟩

def presidenteOtorgaCartaLibertadArt35 (certificadaInactividadPorSecretaria : Bool) : Bool :=
  certificadaInactividadPorSecretaria

def plazoApelacionDirectorioDiasArt36 : Dias := ⟨30⟩

def resolucionApelacionValidaArt36
    (presidenteSeAbstuvo : Bool) (diasResolucionDirectorio : Dias) : Bool :=
  presidenteSeAbstuvo && decide (diasResolucionDirectorio.valor ≤ plazoApelacionDirectorioDiasArt36.valor)

def plazoTribunalArbitralDiasArt37 : Dias := ⟨15⟩

def viaControversiaArt37
    (recurrioTribunalFEF acuerdoEnTribunal : Bool) (diasTramiteFEF : Dias) :
    ResultadoControversiaArt37 :=
  if !recurrioTribunalFEF then .pendienteArbitralFEF
  else if acuerdoEnTribunal && diasTramiteFEF.valor ≤ plazoTribunalArbitralDiasArt37.valor then
    .resueltoEnTribunalFEF
  else .habilitadoViaJudicialTrasFaltaAcuerdo

-- Art. 38 a Art. 40 (AFE) y Disposiciones Transitorias y Final
def estructuraAFEValidaArt38 (entidadPrivada sedeQuito jurisdiccionNacional : Bool) : Bool :=
  entidadPrivada && sedeQuito && jurisdiccionNacional

def puedeIntegrarAFEArt39 (esFutbolistaEnActividad : Bool) : Bool :=
  esFutbolistaEnActividad

def afiliacionAFEVoluntariaArt40 (caracterVoluntario : Bool) : Bool :=
  caracterVoluntario

def plazoConvocatoriaAFEDiasDT1 : Dias := ⟨90⟩
def miembrosDirectorioProvisionalDT1 : Nat := 7

def convocatoriaAFEDT1Valida (diasDesdeVigencia : Dias) (miembrosDirectorio : Nat) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoConvocatoriaAFEDiasDT1.valor) &&
  decide (miembrosDirectorio == miembrosDirectorioProvisionalDT1)

def delegadosPorClubDT2 : Nat := 2

def asambleaAFEDT2Valida (delegadosPorClubPrimera : Nat) : Bool :=
  decide (delegadosPorClubPrimera == delegadosPorClubDT2)

def plazoNuevaAsambleaAFEDiasDT3 : Dias := ⟨90⟩

def nuevaAsambleaAFEDT3Valida (elaboroEstatuto : Bool) (diasDesdeIntegracion : Dias) : Bool :=
  elaboroEstatuto && decide (diasDesdeIntegracion.valor ≤ plazoNuevaAsambleaAFEDiasDT3.valor)

def plazoAdaptacionEstatutosAniosDT4 : Anios := ⟨1⟩

def adaptacionEstatutosDT4Valida (aniosDesdePublicacion : Anios) : Bool :=
  decide (aniosDesdePublicacion.valor ≤ plazoAdaptacionEstatutosAniosDT4.valor)

def plazoNormasIESSDiasDT5 : Dias := ⟨60⟩

def normasIESSDT5EnPlazo (diasDesdeVigencia : Dias) : Bool :=
  decide (diasDesdeVigencia.valor ≤ plazoNormasIESSDiasDT5.valor)

def leyVigenteDesdeRO (publicadaEnRO : Bool) (fechaActual fechaPublicacion : FechaCalendario) : Bool :=
  publicadaEnRO && fechaLe fechaPublicacion fechaActual

-- ============================================================================
-- 4. Clasificación exhaustiva 46/46
-- ============================================================================

def clasificacion : List EntradaClasificacion :=
  [ { unidadId := "art-1"
    , categoria := .definicion
    , resumen := "Definición legal de futbolista profesional: contrato escrito con club afiliado a FEF y remuneración periódica."
    , funcionesAsociadas := ["esFutbolistaProfesionalArt1"] }
  , { unidadId := "art-2"
    , categoria := .regla_determinista
    , resumen := "Obligatoriedad de celebración escrita del contrato entre club y futbolista."
    , funcionesAsociadas := ["contratoFormaValidaArt2"] }
  , { unidadId := "art-3"
    , categoria := .regla_determinista
    , resumen := "Contrato con pase del club: plazo mínimo de 1 año y presunción supletoria de tiempo indefinido."
    , funcionesAsociadas := ["modalidadPorDefectoArt3", "contratoConPaseValidoArt3"] }
  , { unidadId := "art-4"
    , categoria := .regla_determinista
    , resumen := "Modalidades contractuales permitidas cuando el pase no pertenece al club."
    , funcionesAsociadas := ["contratoSinPasePermitidoArt4"] }
  , { unidadId := "art-5"
    , categoria := .regla_determinista
    , resumen := "Renovación tácita por una sola vez y preaviso escrito mínimo de 1 mes para no renovar."
    , funcionesAsociadas := ["renovacionTacitaOperaArt5", "avisoNoRenovacionOportunoArt5"] }
  , { unidadId := "art-6"
    , categoria := .regla_determinista
    , resumen := "Autorización escrita de padres o representantes legales para futbolistas menores de 18 años."
    , funcionesAsociadas := ["autorizacionContratoMenorArt6"] }
  , { unidadId := "art-7"
    , categoria := .regla_determinista
    , resumen := "Inscripción obligatoria del contrato en la FEF dentro de 15 días y entrega de copia al futbolista."
    , funcionesAsociadas := ["inscripcionContratoValidaArt7"] }
  , { unidadId := "art-8"
    , categoria := .regla_determinista
    , resumen := "Prohibición de actuar en partidos oficiales sin contrato inscrito en la Secretaría de la FEF."
    , funcionesAsociadas := ["habilitadoPartidoOficialArt8"] }
  , { unidadId := "art-9"
    , categoria := .regla_derrotable
    , resumen := "Regla general de propiedad exclusiva del pase por un club profesional legalmente constituido."
    , funcionesAsociadas := ["propietarioPasePermitidoSoloClubArt9"] }
  , { unidadId := "art-10"
    , categoria := .regla_derrotable
    , resumen := "Excepción habilitante: el futbolista profesional también puede ser propietario de su propio pase."
    , funcionesAsociadas := ["propietarioPaseValidoArt10"] }
  , { unidadId := "art-11"
    , categoria := .regla_determinista
    , resumen := "Sanción de pérdida e inhabilitación a dirigentes y adjudicación del pase al club cuando pertenece a tercero."
    , funcionesAsociadas := ["sancionDirigenteYPaseTerceroArt11"] }
  , { unidadId := "art-12"
    , categoria := .regla_determinista
    , resumen := "Exigencia de consentimiento expreso del futbolista para toda transferencia de club."
    , funcionesAsociadas := ["transferenciaConsentidaArt12"] }
  , { unidadId := "art-13"
    , categoria := .regla_determinista
    , resumen := "Prima mínima por transferencia: 10 % provisional y 15 % definitiva a cargo del club vendedor."
    , funcionesAsociadas := ["porcentajeMinimoPrimaArt13", "primaTransferenciaValidaArt13"] }
  , { unidadId := "art-14"
    , categoria := .regla_determinista
    , resumen := "Contrato escrito inscrito en FEF para transferencias y prohibición expresa de intermediarios."
    , funcionesAsociadas := ["contratoTransferenciaValidoArt14"] }
  , { unidadId := "art-15"
    , categoria := .regla_determinista
    , resumen := "Valoración del pase de otro futbolista dado en parte de pago para calcular la prima del Art. 13."
    , funcionesAsociadas := ["baseCalculoTransferenciaConCanjeArt15"] }
  , { unidadId := "art-16"
    , categoria := .regla_determinista
    , resumen := "Cláusula obligatoria de cesión a Selección Nacional para transferencias de ecuatorianos al exterior."
    , funcionesAsociadas := ["autorizaTransferenciaExteriorArt16"] }
  , { unidadId := "art-17"
    , categoria := .regla_determinista
    , resumen := "Garantía de sueldo mínimo no inferior al salario mínimo vital general vigente."
    , funcionesAsociadas := ["sueldoMinimoValidoArt17"] }
  , { unidadId := "art-18"
    , categoria := .regla_determinista
    , resumen := "Estipulación mensual del sueldo y pago dentro de los primeros 10 días de cada mes."
    , funcionesAsociadas := ["pagoSueldoOportunoArt18"] }
  , { unidadId := "art-19"
    , categoria := .regla_determinista
    , resumen := "Desglose contractual expreso de prima, sueldo, adicionales y premios."
    , funcionesAsociadas := ["desgloseContractualCompletoArt19"] }
  , { unidadId := "art-20"
    , categoria := .regla_determinista
    , resumen := "Exclusión de primas y premios de la base remunerativa para renta, IESS, indemnizaciones y bonificaciones."
    , funcionesAsociadas := ["cuentaComoRemuneracionImponibleArt20"] }
  , { unidadId := "art-21"
    , categoria := .regla_determinista
    , resumen := "Calidad de agente de retención del impuesto a la renta de la FEF y los clubes."
    , funcionesAsociadas := ["esAgenteRetencionRentaArt21"] }
  , { unidadId := "art-22"
    , categoria := .regla_determinista
    , resumen := "Reclamo por mora de 2 o más meses, exhorto de pago en 15 días y retención de taquilla por la FEF."
    , funcionesAsociadas := ["procedeReclamoMoraFEFArt22", "procedeRetencionTaquillaArt22"] }
  , { unidadId := "art-23"
    , categoria := .regla_determinista
    , resumen := "Sustitución del sueldo mensual por la FEF durante convocatoria a Selección sin vínculo laboral sustitutivo."
    , funcionesAsociadas := ["sueldoSeleccionNacionalValidoArt23"] }
  , { unidadId := "art-24"
    , categoria := .regla_derrotable
    , resumen := "Derecho a vacaciones remuneradas de al menos 15 días/año, salvo contratos menores a 6 meses o por evento."
    , funcionesAsociadas := ["tieneDerechoVacacionesArt24"] }
  , { unidadId := "art-25"
    , categoria := .regla_determinista
    , resumen := "Afiliación obligatoria del futbolista profesional al IESS por parte del club."
    , funcionesAsociadas := ["afiliacionIESSObligatoriaArt25"] }
  , { unidadId := "art-26"
    , categoria := .regla_determinista
    , resumen := "Facultad de afiliación voluntaria al IESS tras el retiro definitivo de la actividad deportiva."
    , funcionesAsociadas := ["afiliacionVoluntariaRetiroArt26"] }
  , { unidadId := "art-27"
    , categoria := .regla_mixta
    , resumen := "Obligaciones del futbolista, sometimiento antidoping y exclusión de recargos por horas extras y descanso."
    , funcionesAsociadas := ["obligacionFutbolistaCumplidaArt27"] }
  , { unidadId := "art-28"
    , categoria := .regla_derrotable
    , resumen := "Obligaciones del club: remuneración, servicio médico, cobertura de lesiones y al menos 1 día de descanso semanal."
    , funcionesAsociadas := ["obligacionClubCumplidaArt28"] }
  , { unidadId := "art-29"
    , categoria := .regla_determinista
    , resumen := "Régimen sancionatorio sujeto a estatutos y reglamentos nacionales e internacionales."
    , funcionesAsociadas := ["sancionValidaArt29"] }
  , { unidadId := "art-30"
    , categoria := .regla_determinista
    , resumen := "Causales taxativas de terminación del contrato de trabajo del futbolista profesional."
    , funcionesAsociadas := ["causalTerminacionValidaArt30"] }
  , { unidadId := "art-31"
    , categoria := .regla_determinista
    , resumen := "Requisito de visto bueno del Tribunal Arbitral Especial de FEF y estar al día en sueldos e IESS por indisciplina."
    , funcionesAsociadas := ["procedeVistoBuenoIndisciplinaArt31"] }
  , { unidadId := "art-32"
    , categoria := .regla_derrotable
    , resumen := "Prohibición de terminación unilateral al futbolista lesionado, salvo tras 1 año en contrato indefinido."
    , funcionesAsociadas := ["puedeTerminarContratoLesionadoArt32"] }
  , { unidadId := "art-33"
    , categoria := .regla_determinista
    , resumen := "Carta de libertad por inactividad oficial superior a 2 años consecutivos e ininterrumpidos."
    , funcionesAsociadas := ["elegibleCartaLibertadArt33"] }
  , { unidadId := "art-34"
    , categoria := .regla_determinista
    , resumen := "Exclusión del tiempo de suspensión oficial en el cómputo de los 2 años de inactividad."
    , funcionesAsociadas := ["aniosInactividadComputablesArt34"] }
  , { unidadId := "art-35"
    , categoria := .regla_determinista
    , resumen := "Otorgamiento inmediato de la carta de libertad por el Presidente de la FEF tras certificación."
    , funcionesAsociadas := ["presidenteOtorgaCartaLibertadArt35"] }
  , { unidadId := "art-36"
    , categoria := .regla_determinista
    , resumen := "Apelación ante el Directorio de FEF en máximo 30 días con exclusión de voto del Presidente."
    , funcionesAsociadas := ["resolucionApelacionValidaArt36"] }
  , { unidadId := "art-37"
    , categoria := .regla_determinista
    , resumen := "Arbitraje previo obligatorio ante Tribunal Arbitral Especial FEF (15 días) y vía judicial subsidiaria."
    , funcionesAsociadas := ["viaControversiaArt37"] }
  , { unidadId := "art-38"
    , categoria := .regla_determinista
    , resumen := "Creación de la Asociación de Futbolistas del Ecuador (AFE) con sede en Quito y jurisdicción nacional."
    , funcionesAsociadas := ["estructuraAFEValidaArt38"] }
  , { unidadId := "art-39"
    , categoria := .regla_determinista
    , resumen := "Integración de la AFE por futbolistas profesionales en actividad conforme al Art. 1."
    , funcionesAsociadas := ["puedeIntegrarAFEArt39"] }
  , { unidadId := "art-40"
    , categoria := .regla_determinista
    , resumen := "Carácter voluntario de la afiliación de los futbolistas a la AFE."
    , funcionesAsociadas := ["afiliacionAFEVoluntariaArt40"] }
  , { unidadId := "disposicion-transitoria-primera"
    , categoria := .regla_determinista
    , resumen := "Convocatoria en 90 días a Asamblea de futbolistas para Directorio provisional de 7 miembros."
    , funcionesAsociadas := ["convocatoriaAFEDT1Valida"] }
  , { unidadId := "disposicion-transitoria-segunda"
    , categoria := .regla_determinista
    , resumen := "Integración de la Asamblea con 2 delegados por cada club de Primera Categoría."
    , funcionesAsociadas := ["asambleaAFEDT2Valida"] }
  , { unidadId := "disposicion-transitoria-tercera"
    , categoria := .regla_determinista
    , resumen := "Elaboración del Estatuto de AFE y convocatoria a nueva Asamblea en máximo 90 días."
    , funcionesAsociadas := ["nuevaAsambleaAFEDT3Valida"] }
  , { unidadId := "disposicion-transitoria-cuarta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 1 año para adaptación de estatutos de FEF y asociaciones provinciales."
    , funcionesAsociadas := ["adaptacionEstatutosDT4Valida"] }
  , { unidadId := "disposicion-transitoria-quinta"
    , categoria := .regla_determinista
    , resumen := "Plazo máximo de 60 días para que el Consejo Superior del IESS dicte normas de afiliación."
    , funcionesAsociadas := ["normasIESSDT5EnPlazo"] }
  , { unidadId := "disposicion-final-unica"
    , categoria := .regla_determinista
    , resumen := "Vigencia de la Ley a partir de su publicación en el Registro Oficial."
    , funcionesAsociadas := ["leyVigenteDesdeRO"] }
  ]

-- ============================================================================
-- 5. Teoremas universales y cobertura 100 %
-- ============================================================================

theorem cobertura_100 : clasificacion.map (·.unidadId) = unidadesOficiales := by rfl

theorem thm_menor_18_sin_autorizacion_invalido_art6 :
    ∀ (edad : Anios),
      edad.valor < 18 →
      autorizacionContratoMenorArt6 edad false = false := by
  intro edad h
  unfold autorizacionContratoMenorArt6 edadMayoriaArt6
  simp [h]

theorem thm_sin_inscripcion_no_actua_oficial_art8 :
    habilitadoPartidoOficialArt8 false = false := by
  rfl

theorem thm_prima_definitiva_superior_provisional_art13 :
    primaMinimaProvisionalBpsArt13.valor < primaMinimaDefinitivaBpsArt13.valor := by
  decide

theorem thm_club_moroso_no_puede_terminar_indisciplina_art31 :
    ∀ (vb iess : Bool),
      procedeVistoBuenoIndisciplinaArt31 vb false iess = false := by
  intro vb iess
  cases vb <;> rfl

theorem thm_lesionado_tiempo_fijo_protegido_art32 :
    ∀ (anios : Anios),
      puedeTerminarContratoLesionadoArt32 true false anios = false := by
  intro anios
  rfl

theorem thm_inactividad_no_mayor_2_anios_sin_carta_art33 :
    ∀ (a : Anios),
      a.valor ≤ 2 →
      elegibleCartaLibertadArt33 a = false := by
  intro a ha
  unfold elegibleCartaLibertadArt33 aniosMinimosInactividadArt33
  simp [Nat.not_lt_of_ge ha]

theorem thm_sin_tribunal_fef_no_habilita_via_judicial_art37 :
    ∀ (ac : Bool) (d : Dias),
      viaControversiaArt37 false ac d = .pendienteArbitralFEF := by
  intro ac d
  rfl

-- ============================================================================
-- 6. Pruebas de fronteras exactas (x-1, x, x+1) sobre TODA constante/umbral
-- ============================================================================

example :
    -- Art. 1, 2, 3 (frontera 0/1/2), 4, 5 (frontera 0/1/2)
    esFutbolistaProfesionalArt1 true true true true = true ∧
    contratoFormaValidaArt2 true = true ∧
    modalidadPorDefectoArt3 false .tiempoFijo = .tiempoIndefinido ∧
    contratoConPaseValidoArt3 .tiempoFijo ⟨0⟩ = false ∧
    contratoConPaseValidoArt3 .tiempoFijo ⟨1⟩ = true ∧
    contratoConPaseValidoArt3 .tiempoFijo ⟨2⟩ = true ∧
    contratoSinPasePermitidoArt4 .temporada = true ∧
    renovacionTacitaOperaArt5 true true true false = true ∧
    avisoNoRenovacionOportunoArt5 true ⟨0⟩ = false ∧
    avisoNoRenovacionOportunoArt5 true ⟨1⟩ = true ∧
    avisoNoRenovacionOportunoArt5 true ⟨2⟩ = true ∧
    -- Art. 6 (frontera 17/18/19), 7 (14/15/16), 8, 9, 10, 11, 12
    autorizacionContratoMenorArt6 ⟨17⟩ false = false ∧
    autorizacionContratoMenorArt6 ⟨18⟩ false = true ∧
    autorizacionContratoMenorArt6 ⟨19⟩ false = true ∧
    inscripcionContratoValidaArt7 ⟨14⟩ true = true ∧
    inscripcionContratoValidaArt7 ⟨15⟩ true = true ∧
    inscripcionContratoValidaArt7 ⟨16⟩ true = false ∧
    habilitadoPartidoOficialArt8 true = true ∧
    propietarioPasePermitidoSoloClubArt9 .propioFutbolista = false ∧
    propietarioPaseValidoArt10 .propioFutbolista = true ∧
    sancionDirigenteYPaseTerceroArt11 .terceroAjeno true = (true, true) ∧
    transferenciaConsentidaArt12 true = true := by
  decide

example :
    -- Art. 13 (fronteras 999/1000/1001 y 1499/1500/1501), 14, 15, 16, 17, 18 (9/10/11)
    primaTransferenciaValidaArt13 .provisional ⟨999⟩ true = false ∧
    primaTransferenciaValidaArt13 .provisional ⟨1000⟩ true = true ∧
    primaTransferenciaValidaArt13 .provisional ⟨1001⟩ true = true ∧
    primaTransferenciaValidaArt13 .definitiva ⟨1499⟩ true = false ∧
    primaTransferenciaValidaArt13 .definitiva ⟨1500⟩ true = true ∧
    primaTransferenciaValidaArt13 .definitiva ⟨1501⟩ true = true ∧
    contratoTransferenciaValidoArt14 true true false = true ∧
    baseCalculoTransferenciaConCanjeArt15 ⟨10000⟩ ⟨5000⟩ = ⟨15000⟩ ∧
    autorizaTransferenciaExteriorArt16 true true = true ∧
    sueldoMinimoValidoArt17 ⟨46000⟩ ⟨46000⟩ = true ∧
    pagoSueldoOportunoArt18 true ⟨0⟩ = false ∧
    pagoSueldoOportunoArt18 true ⟨1⟩ = true ∧
    pagoSueldoOportunoArt18 true ⟨9⟩ = true ∧
    pagoSueldoOportunoArt18 true ⟨10⟩ = true ∧
    pagoSueldoOportunoArt18 true ⟨11⟩ = false ∧
    -- Art. 19, 20, 21, 22 (fronteras 1/2/3 y 14/15/16), 23
    desgloseContractualCompletoArt19 true true true true true = true ∧
    cuentaComoRemuneracionImponibleArt20 .primaTransferencia = false ∧
    esAgenteRetencionRentaArt21 true = true ∧
    procedeReclamoMoraFEFArt22 ⟨1⟩ true = false ∧
    procedeReclamoMoraFEFArt22 ⟨2⟩ true = true ∧
    procedeReclamoMoraFEFArt22 ⟨3⟩ true = true ∧
    procedeRetencionTaquillaArt22 false ⟨14⟩ = false ∧
    procedeRetencionTaquillaArt22 false ⟨15⟩ = true ∧
    procedeRetencionTaquillaArt22 false ⟨16⟩ = true ∧
    sueldoSeleccionNacionalValidoArt23 true true true false = true := by
  decide

example :
    -- Art. 24 (fronteras 5/6/7 y 14/15/16), 25, 26, 27, 28 (0/1/2), 29, 30, 31
    tieneDerechoVacacionesArt24 false ⟨5⟩ ⟨0⟩ = true ∧
    tieneDerechoVacacionesArt24 false ⟨6⟩ ⟨14⟩ = false ∧
    tieneDerechoVacacionesArt24 false ⟨6⟩ ⟨15⟩ = true ∧
    tieneDerechoVacacionesArt24 false ⟨7⟩ ⟨16⟩ = true ∧
    afiliacionIESSObligatoriaArt25 true = true ∧
    afiliacionVoluntariaRetiroArt26 true true = true ∧
    obligacionFutbolistaCumplidaArt27 true true true false = true ∧
    obligacionClubCumplidaArt28 true true false ⟨0⟩ = false ∧
    obligacionClubCumplidaArt28 true true false ⟨1⟩ = true ∧
    obligacionClubCumplidaArt28 true true false ⟨2⟩ = true ∧
    sancionValidaArt29 true = true ∧
    causalTerminacionValidaArt30 .mutuoAcuerdoEscritoInscrito true = true ∧
    procedeVistoBuenoIndisciplinaArt31 true true true = true ∧
    -- Art. 32 (0/1/2), 33 (1/2/3), 34, 35, 36 (29/30/31), 37 (14/15/16)
    puedeTerminarContratoLesionadoArt32 true true ⟨0⟩ = false ∧
    puedeTerminarContratoLesionadoArt32 true true ⟨1⟩ = true ∧
    puedeTerminarContratoLesionadoArt32 true true ⟨2⟩ = true ∧
    elegibleCartaLibertadArt33 ⟨1⟩ = false ∧
    elegibleCartaLibertadArt33 ⟨2⟩ = false ∧
    elegibleCartaLibertadArt33 ⟨3⟩ = true ∧
    aniosInactividadComputablesArt34 ⟨3⟩ ⟨1⟩ = ⟨2⟩ ∧
    presidenteOtorgaCartaLibertadArt35 true = true ∧
    resolucionApelacionValidaArt36 true ⟨29⟩ = true ∧
    resolucionApelacionValidaArt36 true ⟨30⟩ = true ∧
    resolucionApelacionValidaArt36 true ⟨31⟩ = false ∧
    viaControversiaArt37 true true ⟨14⟩ = .resueltoEnTribunalFEF ∧
    viaControversiaArt37 true true ⟨15⟩ = .resueltoEnTribunalFEF ∧
    viaControversiaArt37 true true ⟨16⟩ = .habilitadoViaJudicialTrasFaltaAcuerdo := by
  decide

example :
    -- Art. 38-40 y Disposiciones (fronteras 89/90/91, 6/7/8, 1/2/3, 0/1/2, 59/60/61)
    estructuraAFEValidaArt38 true true true = true ∧
    puedeIntegrarAFEArt39 true = true ∧
    afiliacionAFEVoluntariaArt40 true = true ∧
    convocatoriaAFEDT1Valida ⟨89⟩ 7 = true ∧
    convocatoriaAFEDT1Valida ⟨90⟩ 7 = true ∧
    convocatoriaAFEDT1Valida ⟨91⟩ 7 = false ∧
    convocatoriaAFEDT1Valida ⟨90⟩ 6 = false ∧
    convocatoriaAFEDT1Valida ⟨90⟩ 8 = false ∧
    asambleaAFEDT2Valida 1 = false ∧
    asambleaAFEDT2Valida 2 = true ∧
    asambleaAFEDT2Valida 3 = false ∧
    nuevaAsambleaAFEDT3Valida true ⟨89⟩ = true ∧
    nuevaAsambleaAFEDT3Valida true ⟨90⟩ = true ∧
    nuevaAsambleaAFEDT3Valida true ⟨91⟩ = false ∧
    adaptacionEstatutosDT4Valida ⟨0⟩ = true ∧
    adaptacionEstatutosDT4Valida ⟨1⟩ = true ∧
    adaptacionEstatutosDT4Valida ⟨2⟩ = false ∧
    normasIESSDT5EnPlazo ⟨59⟩ = true ∧
    normasIESSDT5EnPlazo ⟨60⟩ = true ∧
    normasIESSDT5EnPlazo ⟨61⟩ = false ∧
    leyVigenteDesdeRO true ⟨2001, 5, 14⟩ ⟨2001, 5, 14⟩ = true := by
  decide

end LeyesEc.Fase7D.NivelB.L4_FutbolistaProfesional
