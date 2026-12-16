import LeyesEc.Fase7B.Comun

set_option maxRecDepth 200000

/-!
# LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque07

Formalización granular integral de las 77 unidades del Bloque07 del
**Código del Trabajo** (`codigo-del-trabajo`, Arts. 581–637, Disposiciones
Generales y Disposiciones Transitorias):
- Artículos derogados sin texto vigente clasificados honestamente como `.no_operativa`
  (`art-581`..`587`, `art-590`..`593`, `art-596`..`605`, `art-607`..`614`, `art-616`,
  `art-618`..`620`, y `disposicion-general-unica`)
- Reglas procesales laborales: temeridad/mala fe (5–20 RBMU) y costas (Art. 588),
  informe/citación del inspector (Art. 589), medidas cautelares (Art. 594), impugnación
  de finiquito (Art. 595), comparecencia de derechohabientes (Art. 606), cuantía determinada
  (Art. 615) y prohibición de cesión de derechos litigiosos (Art. 617)
- Visto bueno y desahucio: 24h notificación / 2d contestación / 3d resolución (Art. 621),
  suspensión con consignación de 1 mes (Art. 622), cuerpos de bomberos 4 días improrrogables
  (Art. 623), desahucio escrito/electrónico (Art. 624), suplencia de jueces (Art. 625) y
  acumulación por otros conceptos (Art. 626)
- Régimen sancionatorio y coactivo: acta motivada y audiencia previa (Art. 627), multas
  hasta 200 USD (Director Regional) / 50 USD (Juez/Inspector) (Art. 628), apelación (Art. 629),
  coactiva ministerial (Art. 630), competencia (Art. 631), reincidencia (Art. 632), cuenta-multas
  (Art. 633) y remisión al COGEP para abandono (Art. 634)
- Prescripción: general 3 años (Art. 635), corto tiempo 1 mes (Art. 636) y tope absoluto
  de 5 años con suspensión civil (Art. 637)
- Disposiciones Generales (traslado de feriados continuos, servicios básicos mínimos,
  compensación en descanso obligatorio, cronograma anual y suspensión por decreto) y
  Disposiciones Transitorias (conservación de personería pre-1991, contratos colectivos
  pre-1994, subrogación de jueces cantonales, transición procesal y plazos de 6 meses,
  90 días y 180 días).

- Peldaño Art. 425 CRE: `4` (`leyOrdinaria`)
- `tier`: `autoformalizado-hydrogen-auditado`
-/

namespace LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque07

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

def slugNorma : String := "codigo-del-trabajo"
def codigoPadre : String := "CodigoTrabajo"
def bloqueId : String := "Bloque07"
def jerarquiaNorma : Peldano425 := .leyOrdinaria
def tierFormalizacion : TierFormalizacion := .autoformalizadoHydrogenAuditado

def unidadesBloque : List String :=
  [ "art-581", "art-582", "art-583", "art-584", "art-585", "art-586", "art-587"
  , "art-588", "art-589", "art-590", "art-591", "art-592", "art-593", "art-594"
  , "art-595", "art-596", "art-597", "art-598", "art-599", "art-600", "art-601"
  , "art-602", "art-603", "art-604", "art-605", "art-606", "art-607", "art-608"
  , "art-609", "art-610", "art-611", "art-612", "art-613", "art-614", "art-615"
  , "art-616", "art-617", "art-618", "art-619", "art-620", "art-621", "art-622"
  , "art-623", "art-624", "art-625", "art-626", "art-627", "art-628", "art-629"
  , "art-630", "art-631", "art-632", "art-633", "art-634", "art-635", "art-636"
  , "art-637"
  , "disposicion-general-unica", "disposicion-general-primera"
  , "disposicion-general-segunda", "disposicion-general-tercera"
  , "disposicion-general-cuarta", "disposicion-general-quinta"
  , "disposicion-transitoria-primera", "disposicion-transitoria-segunda"
  , "disposicion-transitoria-tercera", "disposicion-transitoria-cuarta"
  , "disposicion-transitoria-quinta", "disposicion-transitoria-sexta"
  , "disposicion-transitoria-septima", "disposicion-transitoria-octava"
  , "disposicion-transitoria-novena", "disposicion-transitoria-decima"
  , "disposicion-transitoria-unica", "disposicion-transitoria-primera-2"
  , "disposicion-transitoria-segunda-2", "disposicion-transitoria-unica-2"
  ]

-- ============================================================================
-- 1. Tipos inductivos y estructuras de dominio jurídico
-- ============================================================================

inductive MedidaCautelarLaboralArt594 where
  | prohibicionEnajenar
  | secuestro
  | retencion
  | arraigo
  deriving DecidableEq, Repr, BEq

inductive ProvinciaVistoBuenoBomberosArt623 where
  | pichincha
  | guayas
  | azuay
  | tungurahua
  | otraProvincia
  deriving DecidableEq, Repr, BEq

inductive AutoridadVistoBuenoBomberosArt623 where
  | directorRegionalTrabajo
  | inspectorTrabajo
  deriving DecidableEq, Repr, BEq

inductive AutoridadSancionadoraArt628 where
  | directorRegionalTrabajo
  | juezTrabajo
  | inspectorTrabajo
  deriving DecidableEq, Repr, BEq

inductive CausalPrescripcionCortaArt636 where
  | reincorporacionPuestoProvisional
  | despidoOTerminacionPorEmpleador
  | indemnizacionObraDefectuosaConcluida
  deriving DecidableEq, Repr, BEq

inductive DiaSemanaDG1 where
  | lunes
  | martes
  | miercoles
  | jueves
  | viernes
  | sabado
  | domingo
  deriving DecidableEq, Repr, BEq

structure ReglaTrasladoFeriadoDG1 where
  hayTraslado : Bool
  diaTrasladado : Option DiaSemanaDG1
  nuevoDiaDescanso : Option DiaSemanaDG1
  deriving DecidableEq, Repr, BEq

inductive ServicioPublicoBasicoDG2 where
  | aguaPotable
  | energiaElectrica
  | salud
  | bomberos
  | aeropuertos
  | terminalesTransporte
  | serviciosBancarios
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 2. Reglas ejecutables puras y totales
-- ============================================================================

/-- Art. 588 CT: multa por litigar con temeridad o mala fe entre `5` y `20` RBMU, y condena en
    costas/honorarios al empleador si la sentencia favorece total o parcialmente al trabajador. -/
def minMultaTemeridadRBMUArt588 : Nat := 5
def maxMultaTemeridadRBMUArt588 : Nat := 20

def multaTemeridadEnRangoArt588 (litigaConTemeridadOMalaFe : Bool) (multaRBMU : Nat) : Bool :=
  if litigaConTemeridadOMalaFe then
    decide (multaRBMU ≥ minMultaTemeridadRBMUArt588 && multaRBMU ≤ maxMultaTemeridadRBMUArt588)
  else
    decide (multaRBMU == 0)

def costasACargoEmpleadorArt588 (sentenciaFavoreceTrabajadorTotalOParcial : Bool) : Bool :=
  sentenciaFavoreceTrabajadorTotalOParcial

/-- Art. 589 CT: la resolución previa del inspector en visto bueno (Art. 621) vale como informe,
    y su omisión o falta de citación de la demanda al inspector no vicia de nulidad el proceso. -/
def resolucionPreviaValeComoInformeArt589 (conocioSegunArt621 : Bool) : Bool :=
  conocioSegunArt621

def procesoValidoRespectoInspectorArt589
    (faltaInformeInspector faltaCitacionInspector otroVicioNulidad : Bool) : Bool :=
  let _ := faltaInformeInspector
  let _ := faltaCitacionInspector
  !otroVicioNulidad

/-- Art. 594 CT: prohibición, secuestro, retención y arraigo proceden con sentencia condenatoria,
    aun cuando no estuviere ejecutoriada. -/
def procedeMedidaCautelarArt594
    (medida : MedidaCautelarLaboralArt594) (sentenciaCondenatoria estaEjecutoriada : Bool) : Bool :=
  let _ := medida
  let _ := estaEjecutoriada
  sentenciaCondenatoria

/-- Art. 595 CT: el documento de finiquito suscrito por el trabajador puede ser impugnado si la
    liquidación no fue practicada ante el inspector del trabajo o no fue pormenorizada. -/
def finiquitoImpugnableArt595
    (suscritoPorTrabajador practicadaAnteInspector liquidacionPormenorizada : Bool) : Bool :=
  suscritoPorTrabajador && (!practicadaAnteInspector || !liquidacionPormenorizada)

/-- Art. 606 CT: la comparecencia ulterior de otros derechohabientes no produce nulidad ni admite
    incidente del demandado; consignado el monto, el juez resuelve distribución en vía sumaria. -/
def procedimientoDerechohabientesValidoArt606
    (planteaIncidenteDemandado montoConsignado resuelveEnSumario : Bool) : Bool :=
  !planteaIncidenteDemandado && (!montoConsignado || resuelveEnSumario)

/-- Art. 615 CT: no se admitirán a trámite las demandas cuya cuantía no estuviere determinada. -/
def demandaAdmisiblePorCuantiaArt615 (cuantiaDeterminada : Bool) : Bool :=
  cuantiaDeterminada

/-- Art. 617 CT: en los juicios de trabajo se prohíbe al trabajador la cesión de derechos litigiosos. -/
def cesionDerechosLitigiososPermitidaArt617 (cedenteEsTrabajador : Bool) : Bool :=
  !cedenteEsTrabajador

/-- Art. 621 CT: trámite de visto bueno: notificación en `24` horas, contestación en `2` días,
    investigación y resolución motivada dentro del `3`er día. -/
def maxHorasNotificacionVistoBuenoArt621 : Horas := ⟨24⟩
def maxDiasContestacionVistoBuenoArt621 : Dias := ⟨2⟩
def maxDiasResolucionVistoBuenoArt621 : Dias := ⟨3⟩

def tramiteVistoBuenoEnPlazoArt621
    (horasNotif : Horas) (diasContestacion diasResolucion : Dias) (contieneDatosYMotivos : Bool) : Bool :=
  decide (horasNotif.valor ≤ maxHorasNotificacionVistoBuenoArt621.valor) &&
  decide (diasContestacion.valor ≤ maxDiasContestacionVistoBuenoArt621.valor) &&
  decide (diasResolucion.valor ≤ maxDiasResolucionVistoBuenoArt621.valor) &&
  contieneDatosYMotivos

/-- Art. 622 CT: suspensión inmediata en visto bueno exige solicitud del empleador y consignación
    de remuneración equivalente a `1` mes; si es negado, entrega al trabajador y reintegro obligatorio. -/
def mesesConsignacionSuspensionArt622 : Meses := ⟨1⟩

def suspensionVistoBuenoValidaArt622
    (solicitudEmpleador : Bool) (mesesConsignados : Meses) : Bool :=
  solicitudEmpleador && decide (mesesConsignados.valor == mesesConsignacionSuspensionArt622.valor)

def cumplimientoPostVistoBuenoNegadoArt622
    (vistoBuenoNegado entregoConsignacion reintegroTrabajador : Bool) : Bool :=
  !vistoBuenoNegado || (entregoConsignacion && reintegroTrabajador)

/-- Art. 623 CT: separación provisional en cuerpos de bomberos; autoridad competente según
    provincia y resolución en término máximo de `4` días improrrogables; haberes devengados si falla negativo. -/
def maxDiasResolucionBomberosArt623 : Dias := ⟨4⟩

def autoridadCompetenteBomberosArt623 (prov : ProvinciaVistoBuenoBomberosArt623) : AutoridadVistoBuenoBomberosArt623 :=
  match prov with
  | .pichincha | .guayas | .azuay | .tungurahua => .directorRegionalTrabajo
  | .otraProvincia => .inspectorTrabajo

def tramiteBomberosValidoArt623
    (prov : ProvinciaVistoBuenoBomberosArt623) (aut : AutoridadVistoBuenoBomberosArt623)
    (diasResolucion : Dias) (vistoBuenoConcedido pagaHaberesSeparacion : Bool) : Bool :=
  decide (aut == autoridadCompetenteBomberosArt623 prov) &&
  decide (diasResolucion.valor ≤ maxDiasResolucionBomberosArt623.valor) &&
  (if vistoBuenoConcedido then !pagaHaberesSeparacion else pagaHaberesSeparacion)

/-- Art. 624 CT: el desahucio del trabajador se cumple mediante comunicación escrita al empleador,
    y si es por medios electrónicos precautelando el conocimiento oportuno del empleador. -/
def desahucioTrabajadorValidoArt624
    (comunicacionEscritaAlEmpleador porMedioElectronico conocimientoOportunoPrecautelado : Bool) : Bool :=
  comunicacionEscritaAlEmpleador && (!porMedioElectronico || conocimientoOportunoPrecautelado)

/-- Art. 625 CT: donde no hubiere inspectores provinciales, harán sus veces los jueces de trabajo. -/
def autoridadSupleInspectorArt625 (existeInspectorProvincial actuaJuezTrabajo : Bool) : Bool :=
  existeInspectorProvincial || actuaJuezTrabajo

/-- Art. 626 CT: la demanda del trabajador no le impide deducir demandas individuales por otros conceptos. -/
def puedeDeducirNuevaDemandaArt626 (tieneDemandaPrevia nuevoConceptoDistinto : Bool) : Bool :=
  !tieneDemandaPrevia || nuevoConceptoDistinto

/-- Art. 627 CT: las sanciones y multas laborales constarán en acta motivada previa audiencia al infractor. -/
def sancionLaboralFormalmenteValidaArt627
    (constaEnActa indicaMotivos seOyoAlInfractor : Bool) : Bool :=
  constaEnActa && indicaMotivos && seOyoAlInfractor

/-- Art. 628 CT: multa general sin sanción especial: hasta `200` USD por Director Regional del Trabajo
    y hasta `50` USD por Jueces o Inspectores del Trabajo, considerando gravedad y capacidad económica. -/
def maxMultaDirectorRegionalUSDArt628 : DolaresUSD := ⟨200⟩
def maxMultaJuezOInspectorUSDArt628 : DolaresUSD := ⟨50⟩

def topeMultaGeneralUSDArt628 (aut : AutoridadSancionadoraArt628) : DolaresUSD :=
  match aut with
  | .directorRegionalTrabajo => maxMultaDirectorRegionalUSDArt628
  | .juezTrabajo | .inspectorTrabajo => maxMultaJuezOInspectorUSDArt628

def multaGeneralValidaArt628
    (aut : AutoridadSancionadoraArt628) (monto : DolaresUSD)
    (ponderaGravedadYCapacidadEconomica : Bool) : Bool :=
  ponderaGravedadYCapacidadEconomica &&
  decide (monto.valor ≤ (topeMultaGeneralUSDArt628 aut).valor)

/-- Art. 629 CT: irrecurribilidad de multa impuesta por la Dirección Regional del Trabajo y
    apelación ante el Director Regional cuando sea impuesta por otra autoridad. -/
def apelacionMultaPermitidaArt629 (impuestaPorDireccionRegional interpuestaAnteDirectorRegional : Bool) : Bool :=
  !impuestaPorDireccionRegional && interpuestaAnteDirectorRegional

/-- Art. 630 CT: jurisdicción coactiva del Ministerio de Trabajo para recaudar multas y utilidades del Art. 104. -/
def procedeCoactivaMinisterioTrabajoArt630
    (objetoEsMultaOUtilidadesArt104 ejercidaPorMinisterioTrabajo : Bool) : Bool :=
  objetoEsMultaOUtilidadesArt104 && ejercidaPorMinisterioTrabajo

/-- Art. 631 CT: competencia sancionadora condicionada a jurisdicción territorial y funciones legales. -/
def autoridadCompetenteSancionArt631
    (esAutoridadTrabajo dentroJurisdiccion dentroFuncionesCodigo : Bool) : Bool :=
  esAutoridadTrabajo && dentroJurisdiccion && dentroFuncionesCodigo

/-- Art. 632 CT: agravación de multa en reincidencia de misma infracción o concurrencia de infracciones,
    aumentando en tanto por ciento prudencial o imponiendo el máximo legal. -/
def agravacionMultaValidaArt632
    (reincidenciaMismaInfraccion concurrenciaInfracciones aumentoPrudencialOMaximo : Bool) : Bool :=
  !(reincidenciaMismaInfraccion || concurrenciaInfracciones) || aumentoPrudencialOMaximo

/-- Art. 633 CT: depósito obligatorio del producto de multas en la cuenta-multas del Ministerio de Trabajo,
    salvo destino especialmente determinado por ley. -/
def gestionRecaudacionMultaValidaArt633
    (tieneDestinoEspecialLegal depositadaEnCuentaMultas : Bool) : Bool :=
  tieneDestinoEspecialLegal || depositadaEnCuentaMultas

/-- Art. 635 CT: prescripción general de acciones provenientes de actos y contratos de trabajo en `3` años
    desde la terminación de la relación laboral (salvo prescripciones de corto tiempo). -/
def plazoPrescripcionGeneralAniosArt635 : Anios := ⟨3⟩

def accionLaboralEnPlazoGeneralArt635
    (aniosDesdeTerminacion : Anios) (aplicaPrescripcionEspecialCorta : Bool) : Bool :=
  !aplicaPrescripcionEspecialCorta &&
  decide (aniosDesdeTerminacion.valor ≤ plazoPrescripcionGeneralAniosArt635.valor)

/-- Art. 636 CT: prescripción especial de `1` mes para reincorporación por causa legal, despido por
    empleador y reclamo por ejecución defectuosa de obra concluida y entregada. -/
def plazoPrescripcionCortaMesesArt636 : Meses := ⟨1⟩

def accionCortaEnPlazoArt636
    (causal : CausalPrescripcionCortaArt636) (mesesTranscurridos : Meses) : Bool :=
  let _ := causal
  decide (mesesTranscurridos.valor ≤ plazoPrescripcionCortaMesesArt636.valor)

/-- Art. 637 CT: la prescripción de `3` años o más admite suspensión/interrupción civil, pero transcurridos
    `5` años desde la exigibilidad prescribe absolutamente sin admitir suspensión. -/
def plazoPrescripcionMinimoSuspensionAniosArt637 : Anios := ⟨3⟩
def limiteAbsolutoPrescripcionAniosArt637 : Anios := ⟨5⟩

def accionPrescritaConSuspensionArt637
    (plazoOriginalAnios aniosDesdeExigibilidad : Anios) (huboSuspensionCivil : Bool) : Bool :=
  if aniosDesdeExigibilidad.valor ≥ limiteAbsolutoPrescripcionAniosArt637.valor then true
  else if plazoOriginalAnios.valor ≥ plazoPrescripcionMinimoSuspensionAniosArt637.valor && huboSuspensionCivil then false
  else decide (aniosDesdeExigibilidad.valor ≥ plazoOriginalAnios.valor)

/-- Disposición General Primera CT: reglas exactas de traslado de feriados coincidentes en días continuos. -/
def trasladoFeriadosContinuosDG1 (primerDia segundoDia : DiaSemanaDG1) : ReglaTrasladoFeriadoDG1 :=
  match primerDia, segundoDia with
  | .lunes, .martes => ⟨false, none, none⟩
  | .jueves, .viernes => ⟨false, none, none⟩
  | .martes, .miercoles => ⟨true, some .miercoles, some .lunes⟩
  | .miercoles, .jueves => ⟨true, some .miercoles, some .viernes⟩
  | .viernes, .sabado => ⟨true, some .sabado, some .jueves⟩
  | .domingo, .lunes => ⟨true, some .domingo, some .martes⟩
  | _, _ => ⟨false, none, none⟩

/-- Disposición General Segunda CT: garantía de provisión continua de servicios públicos básicos
    durante días de descanso obligatorio con personal mínimo. -/
def servicioBasicoGarantizadoEnFeriadoDG2
    (servicio : ServicioPublicoBasicoDG2) (cuentaConPersonalMinimo : Bool) : Bool :=
  let _ := servicio
  cuentaConPersonalMinimo

/-- Disposición General Tercera CT: en labores privadas ininterrumpibles durante descanso obligatorio,
    se debe acordar otro descanso semanal equivalente o pagar remuneración con recargo extraordinario. -/
def compensacionTrabajoFeriadoValidaDG3
    (laborIninterrumpible descansoCompensatorioAcordado pagoRecargoExtraordinario : Bool) : Bool :=
  !laborIninterrumpible || descansoCompensatorioAcordado || pagoRecargoExtraordinario

/-- Disposición General Cuarta CT: el Presidente de la República expide mediante decreto ejecutivo
    el cronograma anual (al menos `1` vez al año) de días de descanso obligatorio y traslados. -/
def minExpedicionesAnualesCronogramaDG4 : Nat := 1

def cronogramaFeriadosValidoDG4
    (expedidoPorDecretoEjecutivo expedicionesEnAnio : Nat) : Bool :=
  decide (expedidoPorDecretoEjecutivo == 1) &&
  decide (expedicionesEnAnio ≥ minExpedicionesAnualesCronogramaDG4)

/-- Disposición General Quinta CT: suspensión presidencial de jornada en días no feriados sujeta a
    compensación conforme al decreto ejecutivo. -/
def suspensionJornadaPorDecretoValidaDG5
    (medianteDecretoEjecutivo esDiaDescansoObligatorio compensadaSegunDecreto : Bool) : Bool :=
  medianteDecretoEjecutivo && !esDiaDescansoObligatorio && compensadaSegunDecreto

/-- Disposición Transitoria Primera CT: organizaciones laborales constituidas antes de la Ley 133
    (R.O. 817 de 21-11-1991) conservan su personería jurídica aunque tengan número inferior al mínimo. -/
def fechaVigenciaLey133DT1 : FechaCalendario := ⟨1991, 11, 21⟩

def conservaPersoneriaOrganizacionDT1 (fechaConstitucion : FechaCalendario) : Bool :=
  fechaLt fechaConstitucion fechaVigenciaLey133DT1

/-- Disposición Transitoria Segunda CT: se respetan días de descanso obligatorio pactados en contratos
    colectivos vigentes al 15 de junio de 1994 (Ley 55, R.O. 462). -/
def fechaPublicacionLey55DT2 : FechaCalendario := ⟨1994, 6, 15⟩

def respetaDescansoContratoColectivoDT2
    (esContratoColectivo : Bool) (fechaVigenciaContrato : FechaCalendario) : Bool :=
  esContratoColectivo && fechaLe fechaVigenciaContrato fechaPublicacionLey55DT2

/-- Disposición Transitoria Quinta CT: en cantones sin jueces de Trabajo, conocen en primera instancia
    los jueces de lo Civil o se aplican reglas de subrogación si están impedidos. -/
def juezCompetenteCantonSinLaboralDT5
    (existenJuecesTrabajo juezTrabajoImpedido actuaJuezCivil actuaSubrogante : Bool) : Bool :=
  if !existenJuecesTrabajo then actuaJuezCivil
  else if juezTrabajoImpedido then actuaSubrogante
  else true

/-- Disposición Transitoria Única (Ley 2006-28 / Ley 2006-39) CT: adecuación física/laboral para personas
    con discapacidad en plazo máximo de `6` meses y reglamento de trabajo adolescente peligroso en `90` días. -/
def maxMesesAdecuacionDiscapacidadDTU : Meses := ⟨6⟩
def maxDiasReglamentoTrabajoPeligrosoDTU : Dias := ⟨90⟩

def cumplimientoTransitoriaUnicaDTU
    (mesesAdecuacionDiscapacidad : Meses) (diasReglamentoTrabajoPeligroso : Dias) : Bool :=
  decide (mesesAdecuacionDiscapacidad.valor ≤ maxMesesAdecuacionDiscapacidadDTU.valor) &&
  decide (diasReglamentoTrabajoPeligroso.valor ≤ maxDiasReglamentoTrabajoPeligrosoDTU.valor)

/-- Disposición Transitoria Primera (2) CT: reglamento, políticas e inspectoría especializada en género
    y violencia en un término no mayor de `90` días. -/
def maxDiasReglamentoEInspectoriaGeneroDTP2 : Dias := ⟨90⟩

def cumplimientoTransitoriaGeneroDTP2
    (diasExpedicionReglamento : Dias) (creoInspectoriaGenero : Bool) : Bool :=
  decide (diasExpedicionReglamento.valor ≤ maxDiasReglamentoEInspectoriaGeneroDTP2.valor) &&
  creoInspectoriaGenero

/-- Disposición Transitoria Segunda (2) CT: normativa de seguimiento para el Consejo Nacional de
    Trabajo y Salarios y mecanismos de participación y denuncia en un plazo no mayor de `180` días. -/
def maxDiasNormativaMonitoreoDTS2 : Dias := ⟨180⟩

def cumplimientoTransitoriaMonitoreoDTS2
    (diasEmisionNormativa : Dias) (garantizaParticipacionYDenuncia : Bool) : Bool :=
  decide (diasEmisionNormativa.valor ≤ maxDiasNormativaMonitoreoDTS2.valor) &&
  garantizaParticipacionYDenuncia

-- ============================================================================
-- 3. Clasificación 100 % exhaustiva del Bloque07 (77/77 unidades, 0 pendientes)
-- ============================================================================

def clasificacionBloque : List EntradaClasificacion :=
  [ { unidadId := "art-581", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-582", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-583", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-584", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-585", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-586", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-587", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-588", categoria := .regla_mixta, resumen := "Multa de 5 a 20 RBMU por temeridad o mala fe y condena en costas al empleador si favorece al trabajador.", funcionesAsociadas := ["minMultaTemeridadRBMUArt588", "maxMultaTemeridadRBMUArt588", "multaTemeridadEnRangoArt588", "costasACargoEmpleadorArt588"] }
  , { unidadId := "art-589", categoria := .regla_determinista, resumen := "Resolución previa de visto bueno vale como informe y su omisión o falta de citación no anula el proceso.", funcionesAsociadas := ["resolucionPreviaValeComoInformeArt589", "procesoValidoRespectoInspectorArt589"] }
  , { unidadId := "art-590", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-591", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-592", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-593", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-594", categoria := .regla_determinista, resumen := "Medidas cautelares (prohibición, secuestro, retención, arraigo) proceden con sentencia condenatoria aun no ejecutoriada.", funcionesAsociadas := ["MedidaCautelarLaboralArt594", "procedeMedidaCautelarArt594"] }
  , { unidadId := "art-595", categoria := .regla_derrotable, resumen := "Impugnabilidad del finiquito suscrito si la liquidación no fue practicada ante inspector del trabajo o no es pormenorizada.", funcionesAsociadas := ["finiquitoImpugnableArt595"] }
  , { unidadId := "art-596", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-597", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-598", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-599", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-600", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-601", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-602", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-603", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-604", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-605", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-606", categoria := .regla_determinista, resumen := "Comparecencia de otros derechohabientes no produce nulidad ni incidente; distribución se resuelve en sumario tras consignación.", funcionesAsociadas := ["procedimientoDerechohabientesValidoArt606"] }
  , { unidadId := "art-607", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-608", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-609", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-610", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-611", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-612", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-613", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-614", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-615", categoria := .regla_determinista, resumen := "Inadmisibilidad de demandas laborales cuya cuantía no estuviere determinada.", funcionesAsociadas := ["demandaAdmisiblePorCuantiaArt615"] }
  , { unidadId := "art-616", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-617", categoria := .regla_determinista, resumen := "Prohibición absoluta al trabajador de ceder derechos litigiosos en juicios de trabajo.", funcionesAsociadas := ["cesionDerechosLitigiososPermitidaArt617"] }
  , { unidadId := "art-618", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-619", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-620", categoria := .no_operativa, resumen := "Artículo derogado sin texto vigente.", funcionesAsociadas := [] }
  , { unidadId := "art-621", categoria := .regla_determinista, resumen := "Plazos perentorios del trámite de visto bueno: 24 horas notificación, 2 días contestación y 3er día resolución motivada.", funcionesAsociadas := ["maxHorasNotificacionVistoBuenoArt621", "maxDiasContestacionVistoBuenoArt621", "maxDiasResolucionVistoBuenoArt621", "tramiteVistoBuenoEnPlazoArt621"] }
  , { unidadId := "art-622", categoria := .regla_determinista, resumen := "Suspensión inmediata en visto bueno con consignación de 1 mes de remuneración; entrega y reintegro si es negado.", funcionesAsociadas := ["mesesConsignacionSuspensionArt622", "suspensionVistoBuenoValidaArt622", "cumplimientoPostVistoBuenoNegadoArt622"] }
  , { unidadId := "art-623", categoria := .regla_determinista, resumen := "Separación provisional de bomberos ante Director Regional o Inspector según provincia y resolución en 4 días improrrogables.", funcionesAsociadas := ["maxDiasResolucionBomberosArt623", "autoridadCompetenteBomberosArt623", "tramiteBomberosValidoArt623"] }
  , { unidadId := "art-624", categoria := .regla_determinista, resumen := "Desahucio mediante comunicación escrita al empleador, precautelando conocimiento oportuno si es por medios electrónicos.", funcionesAsociadas := ["desahucioTrabajadorValidoArt624"] }
  , { unidadId := "art-625", categoria := .regla_determinista, resumen := "Subrogación de funciones del inspector por jueces de trabajo donde no existan inspectores provinciales.", funcionesAsociadas := ["autoridadSupleInspectorArt625"] }
  , { unidadId := "art-626", categoria := .regla_determinista, resumen := "Demanda previa del trabajador no impide deducir demandas individuales por otros conceptos.", funcionesAsociadas := ["puedeDeducirNuevaDemandaArt626"] }
  , { unidadId := "art-627", categoria := .regla_determinista, resumen := "Exigencia formal de acta motivada y audiencia previa al infractor para imponer sanciones y multas.", funcionesAsociadas := ["sancionLaboralFormalmenteValidaArt627"] }
  , { unidadId := "art-628", categoria := .regla_mixta, resumen := "Multa general hasta 200 USD (Director Regional) o hasta 50 USD (Juez/Inspector) ponderando gravedad y capacidad económica.", funcionesAsociadas := ["maxMultaDirectorRegionalUSDArt628", "maxMultaJuezOInspectorUSDArt628", "topeMultaGeneralUSDArt628", "multaGeneralValidaArt628"] }
  , { unidadId := "art-629", categoria := .regla_determinista, resumen := "Irrecurribilidad de multas de la Dirección Regional y apelación ante ella si fueron impuestas por otra autoridad.", funcionesAsociadas := ["apelacionMultaPermitidaArt629"] }
  , { unidadId := "art-630", categoria := .regla_determinista, resumen := "Jurisdicción coactiva del Ministerio de Trabajo para recaudación de multas y utilidades del Art. 104.", funcionesAsociadas := ["procedeCoactivaMinisterioTrabajoArt630"] }
  , { unidadId := "art-631", categoria := .regla_determinista, resumen := "Competencia sancionadora de autoridades del trabajo circunscrita a su jurisdicción y funciones.", funcionesAsociadas := ["autoridadCompetenteSancionArt631"] }
  , { unidadId := "art-632", categoria := .regla_mixta, resumen := "Aumento prudencial o imposición del máximo de multa ante reincidencia en misma infracción o concurrencia.", funcionesAsociadas := ["agravacionMultaValidaArt632"] }
  , { unidadId := "art-633", categoria := .regla_determinista, resumen := "Depósito obligatorio del producto de multas sin destino especial en la cuenta-multas ministerial.", funcionesAsociadas := ["gestionRecaudacionMultaValidaArt633"] }
  , { unidadId := "art-634", categoria := .no_operativa, resumen := "Remisión normativa pura al Código Orgánico General de Procesos para el término de abandono.", funcionesAsociadas := [] }
  , { unidadId := "art-635", categoria := .regla_derrotable, resumen := "Prescripción general de acciones laborales en 3 años desde terminación, salvo prescripciones de corto tiempo.", funcionesAsociadas := ["plazoPrescripcionGeneralAniosArt635", "accionLaboralEnPlazoGeneralArt635"] }
  , { unidadId := "art-636", categoria := .regla_determinista, resumen := "Prescripción especial de 1 mes para reincorporación, despido por empleador y reclamo por obra defectuosa.", funcionesAsociadas := ["plazoPrescripcionCortaMesesArt636", "accionCortaEnPlazoArt636"] }
  , { unidadId := "art-637", categoria := .regla_determinista, resumen := "Suspensión civil de prescripción >=3 años con límite absoluto de 5 años desde exigibilidad sin admitir suspensión.", funcionesAsociadas := ["plazoPrescripcionMinimoSuspensionAniosArt637", "limiteAbsolutoPrescripcionAniosArt637", "accionPrescritaConSuspensionArt637"] }
  , { unidadId := "disposicion-general-unica", categoria := .no_operativa, resumen := "Disposición sin texto vigente operativo en el corpus.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-general-primera", categoria := .regla_determinista, resumen := "Reglas exactas de traslado obligatorio de días feriados coincidentes en días continuos.", funcionesAsociadas := ["DiaSemanaDG1", "ReglaTrasladoFeriadoDG1", "trasladoFeriadosContinuosDG1"] }
  , { unidadId := "disposicion-general-segunda", categoria := .regla_determinista, resumen := "Garantía de provisión continua de servicios públicos básicos con personal mínimo en descanso obligatorio.", funcionesAsociadas := ["ServicioPublicoBasicoDG2", "servicioBasicoGarantizadoEnFeriadoDG2"] }
  , { unidadId := "disposicion-general-tercera", categoria := .regla_determinista, resumen := "Descanso compensatorio acordado o recargo extraordinario en labores privadas ininterrumpibles en feriado.", funcionesAsociadas := ["compensacionTrabajoFeriadoValidaDG3"] }
  , { unidadId := "disposicion-general-cuarta", categoria := .regla_determinista, resumen := "Expedición presidencial anual por decreto ejecutivo del cronograma de días de descanso obligatorio y puentes.", funcionesAsociadas := ["minExpedicionesAnualesCronogramaDG4", "cronogramaFeriadosValidoDG4"] }
  , { unidadId := "disposicion-general-quinta", categoria := .regla_determinista, resumen := "Suspensión presidencial de jornada en días no feriados sujeta a compensación conforme al decreto.", funcionesAsociadas := ["suspensionJornadaPorDecretoValidaDG5"] }
  , { unidadId := "disposicion-transitoria-primera", categoria := .regla_determinista, resumen := "Conservación de personería jurídica para organizaciones laborales constituidas antes de la Ley 133 (21-11-1991).", funcionesAsociadas := ["fechaVigenciaLey133DT1", "conservaPersoneriaOrganizacionDT1"] }
  , { unidadId := "disposicion-transitoria-segunda", categoria := .regla_determinista, resumen := "Respeto a días de descanso pactados en contratos colectivos vigentes a la Ley 55 (15-06-1994).", funcionesAsociadas := ["fechaPublicacionLey55DT2", "respetaDescansoContratoColectivoDT2"] }
  , { unidadId := "disposicion-transitoria-tercera", categoria := .no_operativa, resumen := "Mandato institucional histórico de difusión, capacitación e infraestructura para la Ley 2003-13.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-cuarta", categoria := .no_operativa, resumen := "Facultad transitoria histórica de nombramiento de jueces ocasionales y citadores para causas acumuladas de 2004.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-quinta", categoria := .regla_determinista, resumen := "Competencia de jueces de lo Civil en cantones sin jueces de Trabajo y subrogación por impedimento.", funcionesAsociadas := ["juezCompetenteCantonSinLaboralDT5"] }
  , { unidadId := "disposicion-transitoria-sexta", categoria := .no_operativa, resumen := "Cronograma histórico de entrada en vigencia del procedimiento oral laboral (2004-2006).", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-septima", categoria := .no_operativa, resumen := "Regla histórica de reparto entre jueces orales y ocasionales en la transición de la Ley 2003-13.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-octava", categoria := .no_operativa, resumen := "Regla histórica de trámite verbal sumario para causas entre inicio de 2004 y vigencia de la Ley 2004-29.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-novena", categoria := .no_operativa, resumen := "Regla histórica de competencia precautelatoria entre jueces ocasionales y titulares antes/después de julio 2004.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-decima", categoria := .no_operativa, resumen := "Mandato institucional histórico de capacitación judicial en sistema oral hasta julio de 2006.", funcionesAsociadas := [] }
  , { unidadId := "disposicion-transitoria-unica", categoria := .regla_determinista, resumen := "Plazo de 6 meses para adecuación laboral por discapacidad y 90 días para reglamento de trabajo peligroso adolescente.", funcionesAsociadas := ["maxMesesAdecuacionDiscapacidadDTU", "maxDiasReglamentoTrabajoPeligrosoDTU", "cumplimientoTransitoriaUnicaDTU"] }
  , { unidadId := "disposicion-transitoria-primera-2", categoria := .regla_determinista, resumen := "Término máximo de 90 días para reglamento y creación de inspectoría especializada en género y violencia.", funcionesAsociadas := ["maxDiasReglamentoEInspectoriaGeneroDTP2", "cumplimientoTransitoriaGeneroDTP2"] }
  , { unidadId := "disposicion-transitoria-segunda-2", categoria := .regla_determinista, resumen := "Plazo máximo de 180 días para normativa de monitoreo del CNTS y vías de participación y denuncia.", funcionesAsociadas := ["maxDiasNormativaMonitoreoDTS2", "cumplimientoTransitoriaMonitoreoDTS2"] }
  , { unidadId := "disposicion-transitoria-unica-2", categoria := .no_operativa, resumen := "Cláusula de vigencia desde la publicación en el Registro Oficial de la reforma del trabajo del hogar.", funcionesAsociadas := [] }
  ]

-- ============================================================================
-- 4. Teoremas de cobertura y propiedades jurídicas universales
-- ============================================================================

theorem cobertura_bloque_100 :
    clasificacionBloque.map (·.unidadId) = unidadesBloque := by
  rfl

theorem thm_ct_b7_trabajador_nunca_puede_ceder_derechos_litigiosos_art617 :
    cesionDerechosLitigiososPermitidaArt617 true = false := by
  rfl

theorem thm_ct_b7_demanda_sin_cuantia_inadmisible_art615 :
    demandaAdmisiblePorCuantiaArt615 false = false := by
  rfl

theorem thm_ct_b7_multa_temeridad_siempre_acotada_5_a_20_art588 :
    ∀ (m : Nat),
      multaTemeridadEnRangoArt588 true m = true →
      5 ≤ m ∧ m ≤ 20 := by
  intro m hm
  unfold multaTemeridadEnRangoArt588 minMultaTemeridadRBMUArt588 maxMultaTemeridadRBMUArt588 at hm
  simp only [↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at hm
  exact hm

theorem thm_ct_b7_cinco_anios_prescribe_absolutamente_art637 :
    ∀ (plazoOrig a : Anios) (susp : Bool),
      a.valor ≥ 5 →
      accionPrescritaConSuspensionArt637 plazoOrig a susp = true := by
  intro plazoOrig a susp ha
  unfold accionPrescritaConSuspensionArt637 limiteAbsolutoPrescripcionAniosArt637
  simp [ha]

theorem thm_ct_b7_direccion_regional_irrecurrible_art629 :
    ∀ (r : Bool), apelacionMultaPermitidaArt629 true r = false := by
  intro r
  rfl

theorem thm_ct_b7_tope_multa_general_juez_inspector_50_art628 :
    ∀ (m : DolaresUSD) (p : Bool),
      m.valor > 50 →
      multaGeneralValidaArt628 .juezTrabajo m p = false ∧
      multaGeneralValidaArt628 .inspectorTrabajo m p = false := by
  intro m p hm
  unfold multaGeneralValidaArt628 topeMultaGeneralUSDArt628 maxMultaJuezOInspectorUSDArt628
  constructor <;> (simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]; right; omega)

theorem thm_ct_b7_cautelares_proceden_sin_ejecutoria_art594 :
    ∀ (m : MedidaCautelarLaboralArt594) (ej : Bool),
      procedeMedidaCautelarArt594 m true ej = true := by
  intro m ej
  rfl

-- ============================================================================
-- 5. Batería exhaustiva de fronteras (x-1, x, x+1) y cobertura de funciones
-- ============================================================================

example :
    multaTemeridadEnRangoArt588 true 4 = false ∧
    multaTemeridadEnRangoArt588 true 5 = true ∧
    multaTemeridadEnRangoArt588 true 6 = true ∧
    multaTemeridadEnRangoArt588 true 19 = true ∧
    multaTemeridadEnRangoArt588 true 20 = true ∧
    multaTemeridadEnRangoArt588 true 21 = false ∧
    multaTemeridadEnRangoArt588 false 0 = true ∧
    multaTemeridadEnRangoArt588 false 1 = false ∧
    costasACargoEmpleadorArt588 true = true ∧
    costasACargoEmpleadorArt588 false = false ∧
    resolucionPreviaValeComoInformeArt589 true = true ∧
    resolucionPreviaValeComoInformeArt589 false = false ∧
    procesoValidoRespectoInspectorArt589 true true false = true ∧
    procesoValidoRespectoInspectorArt589 false false true = false ∧
    procedeMedidaCautelarArt594 .arraigo true false = true ∧
    procedeMedidaCautelarArt594 .secuestro false true = false ∧
    finiquitoImpugnableArt595 true false true = true ∧
    finiquitoImpugnableArt595 true true false = true ∧
    finiquitoImpugnableArt595 true true true = false ∧
    procedimientoDerechohabientesValidoArt606 false true true = true ∧
    procedimientoDerechohabientesValidoArt606 true true true = false ∧
    demandaAdmisiblePorCuantiaArt615 true = true ∧
    demandaAdmisiblePorCuantiaArt615 false = false ∧
    cesionDerechosLitigiososPermitidaArt617 false = true := by
  decide

example :
    tramiteVistoBuenoEnPlazoArt621 ⟨23⟩ ⟨2⟩ ⟨3⟩ true = true ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨24⟩ ⟨2⟩ ⟨3⟩ true = true ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨25⟩ ⟨2⟩ ⟨3⟩ true = false ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨24⟩ ⟨1⟩ ⟨3⟩ true = true ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨24⟩ ⟨3⟩ ⟨3⟩ true = false ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨24⟩ ⟨2⟩ ⟨2⟩ true = true ∧
    tramiteVistoBuenoEnPlazoArt621 ⟨24⟩ ⟨2⟩ ⟨4⟩ true = false ∧
    suspensionVistoBuenoValidaArt622 true ⟨0⟩ = false ∧
    suspensionVistoBuenoValidaArt622 true ⟨1⟩ = true ∧
    suspensionVistoBuenoValidaArt622 true ⟨2⟩ = false ∧
    cumplimientoPostVistoBuenoNegadoArt622 true true true = true ∧
    cumplimientoPostVistoBuenoNegadoArt622 true true false = false ∧
    tramiteBomberosValidoArt623 .pichincha .directorRegionalTrabajo ⟨3⟩ false true = true ∧
    tramiteBomberosValidoArt623 .guayas .directorRegionalTrabajo ⟨4⟩ false true = true ∧
    tramiteBomberosValidoArt623 .azuay .directorRegionalTrabajo ⟨5⟩ false true = false ∧
    tramiteBomberosValidoArt623 .otraProvincia .inspectorTrabajo ⟨4⟩ true false = true ∧
    desahucioTrabajadorValidoArt624 true true true = true ∧
    desahucioTrabajadorValidoArt624 true true false = false ∧
    autoridadSupleInspectorArt625 false true = true ∧
    autoridadSupleInspectorArt625 false false = false ∧
    puedeDeducirNuevaDemandaArt626 true true = true ∧
    puedeDeducirNuevaDemandaArt626 true false = false ∧
    sancionLaboralFormalmenteValidaArt627 true true true = true ∧
    sancionLaboralFormalmenteValidaArt627 true true false = false := by
  decide

example :
    multaGeneralValidaArt628 .directorRegionalTrabajo ⟨199⟩ true = true ∧
    multaGeneralValidaArt628 .directorRegionalTrabajo ⟨200⟩ true = true ∧
    multaGeneralValidaArt628 .directorRegionalTrabajo ⟨201⟩ true = false ∧
    multaGeneralValidaArt628 .juezTrabajo ⟨49⟩ true = true ∧
    multaGeneralValidaArt628 .juezTrabajo ⟨50⟩ true = true ∧
    multaGeneralValidaArt628 .inspectorTrabajo ⟨51⟩ true = false ∧
    apelacionMultaPermitidaArt629 false true = true ∧
    procedeCoactivaMinisterioTrabajoArt630 true true = true ∧
    procedeCoactivaMinisterioTrabajoArt630 true false = false ∧
    autoridadCompetenteSancionArt631 true true true = true ∧
    autoridadCompetenteSancionArt631 true false true = false ∧
    agravacionMultaValidaArt632 true false true = true ∧
    agravacionMultaValidaArt632 true false false = false ∧
    gestionRecaudacionMultaValidaArt633 false true = true ∧
    gestionRecaudacionMultaValidaArt633 false false = false ∧
    accionLaboralEnPlazoGeneralArt635 ⟨2⟩ false = true ∧
    accionLaboralEnPlazoGeneralArt635 ⟨3⟩ false = true ∧
    accionLaboralEnPlazoGeneralArt635 ⟨4⟩ false = false ∧
    accionCortaEnPlazoArt636 .reincorporacionPuestoProvisional ⟨0⟩ = true ∧
    accionCortaEnPlazoArt636 .despidoOTerminacionPorEmpleador ⟨1⟩ = true ∧
    accionCortaEnPlazoArt636 .indemnizacionObraDefectuosaConcluida ⟨2⟩ = false ∧
    accionPrescritaConSuspensionArt637 ⟨2⟩ ⟨2⟩ true = true ∧
    accionPrescritaConSuspensionArt637 ⟨3⟩ ⟨4⟩ true = false ∧
    accionPrescritaConSuspensionArt637 ⟨3⟩ ⟨5⟩ true = true ∧
    accionPrescritaConSuspensionArt637 ⟨3⟩ ⟨6⟩ true = true := by
  decide

example :
    trasladoFeriadosContinuosDG1 .lunes .martes = ⟨false, none, none⟩ ∧
    trasladoFeriadosContinuosDG1 .martes .miercoles = ⟨true, some .miercoles, some .lunes⟩ ∧
    trasladoFeriadosContinuosDG1 .miercoles .jueves = ⟨true, some .miercoles, some .viernes⟩ ∧
    trasladoFeriadosContinuosDG1 .viernes .sabado = ⟨true, some .sabado, some .jueves⟩ ∧
    trasladoFeriadosContinuosDG1 .domingo .lunes = ⟨true, some .domingo, some .martes⟩ ∧
    servicioBasicoGarantizadoEnFeriadoDG2 .aguaPotable true = true ∧
    servicioBasicoGarantizadoEnFeriadoDG2 .serviciosBancarios false = false ∧
    compensacionTrabajoFeriadoValidaDG3 true true false = true ∧
    compensacionTrabajoFeriadoValidaDG3 true false false = false ∧
    cronogramaFeriadosValidoDG4 1 0 = false ∧
    cronogramaFeriadosValidoDG4 1 1 = true ∧
    cronogramaFeriadosValidoDG4 1 2 = true ∧
    cronogramaFeriadosValidoDG4 2 1 = false ∧
    suspensionJornadaPorDecretoValidaDG5 true false true = true ∧
    suspensionJornadaPorDecretoValidaDG5 true true true = false ∧
    conservaPersoneriaOrganizacionDT1 ⟨1991, 11, 20⟩ = true ∧
    conservaPersoneriaOrganizacionDT1 ⟨1991, 11, 21⟩ = false ∧
    respetaDescansoContratoColectivoDT2 true ⟨1994, 6, 15⟩ = true ∧
    respetaDescansoContratoColectivoDT2 true ⟨1994, 6, 16⟩ = false ∧
    juezCompetenteCantonSinLaboralDT5 false false true false = true ∧
    juezCompetenteCantonSinLaboralDT5 false false false false = false ∧
    cumplimientoTransitoriaUnicaDTU ⟨5⟩ ⟨90⟩ = true ∧
    cumplimientoTransitoriaUnicaDTU ⟨6⟩ ⟨90⟩ = true ∧
    cumplimientoTransitoriaUnicaDTU ⟨7⟩ ⟨90⟩ = false ∧
    cumplimientoTransitoriaUnicaDTU ⟨6⟩ ⟨89⟩ = true ∧
    cumplimientoTransitoriaUnicaDTU ⟨6⟩ ⟨91⟩ = false ∧
    cumplimientoTransitoriaGeneroDTP2 ⟨89⟩ true = true ∧
    cumplimientoTransitoriaGeneroDTP2 ⟨90⟩ true = true ∧
    cumplimientoTransitoriaGeneroDTP2 ⟨91⟩ true = false ∧
    cumplimientoTransitoriaMonitoreoDTS2 ⟨179⟩ true = true ∧
    cumplimientoTransitoriaMonitoreoDTS2 ⟨180⟩ true = true ∧
    cumplimientoTransitoriaMonitoreoDTS2 ⟨181⟩ true = false := by
  decide

end LeyesEc.Fase7D.NivelA.CodigoTrabajo.Bloque07
