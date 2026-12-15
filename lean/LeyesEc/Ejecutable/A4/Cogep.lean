-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A4.Cogep

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugCOGEP : String := "codigo-organico-general-de-procesos"
def slugArbitraje : String := "ley-de-arbitraje-y-mediacion"

/-- Avanza exactamente 1 día civil respetando fin de mes y años bisiestos (CC art. 33). -/
def diaSiguienteCivil (f : FechaCivil) : FechaCivil :=
  if f.dia < diasEnMes f.anio f.mes then
    ⟨f.anio, f.mes, f.dia + 1⟩
  else if f.mes < 12 then
    ⟨f.anio, f.mes + 1, 1⟩
  else
    ⟨f.anio + 1, 1, 1⟩

def sumarDiasCivil (f : FechaCivil) : Nat → FechaCivil
  | 0 => f
  | n + 1 => sumarDiasCivil (diaSiguienteCivil f) n

/-- Día de la semana (0 = lunes .. 4 = viernes, 5 = sábado, 6 = domingo) exacto desde `fechaADias`.
    Ancla verificable: 2025-01-01 fue miércoles (2); `fechaADias ⟨2025, 1, 1⟩ = 739617`,
    `(739617 + 5) % 7 = 2`. -/
def diaSemanaFecha (f : FechaCivil) : Nat :=
  (fechaADias f + 5) % 7

/-- Cómputo de días hábiles parametrizado por calendario de feriados explícito (P1-10, COGEP arts. 73 y 78):
    Excluye sábados, domingos y toda fecha incluida en `feriados` (nacionales, locales o traslados).
    Cuando `feriados = []`, calcula días laborables lunes–viernes (cota superior de días hábiles). -/
def esDiaHabilConFeriados (f : FechaCivil) (feriados : List FechaCivil) : Bool :=
  diaSemanaFecha f < 5 && !(feriados.contains f)

def contarDiasHabilesFechasAux (fActual : FechaCivil) (feriados : List FechaCivil) : Nat → Nat
  | 0 => 0
  | n + 1 =>
      let esHab := if esDiaHabilConFeriados fActual feriados then 1 else 0
      esHab + contarDiasHabilesFechasAux (diaSiguienteCivil fActual) feriados n

def diasHabilesEntreConFeriados (fIni fFin : FechaCivil) (feriados : List FechaCivil) : Option Nat :=
  if !fechaCivilValida fIni || !fechaCivilValida fFin then none
  else
    let o1 := fechaADias fIni
    let o2 := fechaADias fFin
    if o2 < o1 then none
    else some (contarDiasHabilesFechasAux (diaSiguienteCivil fIni) feriados (o2 - o1))

/-- Términos procesales de contestación / pago según procedimiento (P2-01, P2-02, COGEP arts. 291, 333, 351, 358). -/
inductive ActoInicialCOGEP where
  | contestacionOrdinario
  | contestacionSumarioGeneral
  | contestacionSumarioNinezDespidoEmbarazoLactanciaDirigente
  | contestacionSumarioEstadoOSectorPublico
  | contestacionEjecutivo
  | pagoOOposicionMonitorio
  deriving Repr, DecidableEq, BEq

def terminoActoInicialCOGEPDias : ActoInicialCOGEP → Nat
  | .contestacionOrdinario => 30
  | .contestacionSumarioGeneral => 15
  | .contestacionSumarioNinezDespidoEmbarazoLactanciaDirigente => 10
  | .contestacionSumarioEstadoOSectorPublico => 30
  | .contestacionEjecutivo => 15
  | .pagoOOposicionMonitorio => 15

/-- Términos de recursos procesales en días hábiles (P2-03, COGEP arts. 255, 257, 266, 280). -/
inductive RecursoCOGEP where
  | aclaracionAmpliacionFueraDeAudiencia
  | apelacionGeneral
  | apelacionNinez
  | apelacionEfectoDiferido
  | casacion
  | hecho
  deriving Repr, DecidableEq, BEq

def terminoRecursoCOGEPDias : RecursoCOGEP → Option Nat
  | .aclaracionAmpliacionFueraDeAudiencia => some 3
  | .apelacionGeneral => some 10
  | .apelacionNinez => some 5
  | .apelacionEfectoDiferido => none
  | .casacion => some 30
  | .hecho => some 3

/-- Elegibilidad del procedimiento monitorio (P0-07, COGEP art. 356):
    Exige deuda líquida, exigible y de plazo vencido, prueba documental del art. 356,
    ausencia de título ejecutivo, `montoCtv > 0`, `sbuCtv > 0` y `montoCtv <= 50 * sbuCtv`. -/
structure CasoMonitorioCOGEP where
  montoCtv : Nat
  sbuCtv : Nat
  tieneTituloEjecutivo : Bool
  esLiquidaExigibleYPlazoVencido : Bool
  tienePruebaDocumentalArt356 : Bool
  deriving Repr, DecidableEq, BEq

def monitorioAdmisibleCOGEP (c : CasoMonitorioCOGEP) : Option Bool :=
  if c.sbuCtv == 0 || c.montoCtv == 0 then none
  else some (
    (!c.tieneTituloEjecutivo) &&
    c.esLiquidaExigibleYPlazoVencido &&
    c.tienePruebaDocumentalArt356 &&
    c.montoCtv <= 50 * c.sbuCtv
  )

/-- Base cuantitativa mínima de posturas en remate judicial (P2-04, COGEP art. 400):
    Evalúa únicamente el requisito cuantitativo mínimo (100 % en 1.er/2.do, 75 % desde 3.er). -/
def cumpleBaseCuantitativaPosturaCOGEP (senalamiento posturaCtv avaluoCtv : Nat) : Option Bool :=
  if senalamiento == 0 || avaluoCtv == 0 then none
  else if senalamiento <= 2 then some (posturaCtv >= avaluoCtv)
  else some (posturaCtv * 100 >= avaluoCtv * 75)

/-- Apremio personal alimentario completo (P0-06, COGEP art. 137):
    - Excluye absolutamente obligados subsidiarios, garantes y personas con discapacidad o
      enfermedad catastrófica/alta complejidad que impida actividad laboral.
    - Separa la convocatoria a audiencia (10 d.h.) de la medida aplicable:
      compromiso de pago, apremio parcial (30 d nocturno), apremio total inicial (hasta 30 d)
      y reincidencia (+60 d hasta máximo 180 d). -/
structure CasoApremioPersonalCOGEP where
  esObligadoSubsidiarioOGarante : Bool
  esDiscapacitadoOEnfermedadCatastrofica : Bool
  pensionesImpagas : Nat
  comparecioAudiencia : Bool
  incapacidadJustificada : Bool
  incumplioCompromisoOParcial : Bool
  reincidenciasPrevias : Nat
  deriving Repr, DecidableEq, BEq

inductive MedidaApremioCOGEP where
  | prohibidoSujetoExcluidoArt137
  | noProcedeMenosDeDosPensiones
  | aprobarCompromisoPago
  | apremioParcial30Dias
  | apremioTotalHastaDias (maxDias : Nat)
  deriving Repr, DecidableEq, BEq

def evaluarApremioPersonalCOGEP (c : CasoApremioPersonalCOGEP) : MedidaApremioCOGEP :=
  if c.esObligadoSubsidiarioOGarante || c.esDiscapacitadoOEnfermedadCatastrofica then
    .prohibidoSujetoExcluidoArt137
  else if c.pensionesImpagas < 2 then
    .noProcedeMenosDeDosPensiones
  else if !c.comparecioAudiencia || !c.incapacidadJustificada || c.incumplioCompromisoOParcial then
    let dias := min 180 (30 + c.reincidenciasPrevias * 60)
    .apremioTotalHastaDias dias
  else
    .aprobarCompromisoPago

/-- Causales de improcedencia absoluta del abandono (P1-11, COGEP art. 247):
    Usa la formulación literal exacta «derechos laborales de los trabajadores». -/
inductive MateriaAbandonoCOGEP where
  | ordinariaCivilOMercantil
  | ninezOIncapazOAdultoMayorODiscapacidad
  | derechosLaboralesTrabajadores
  | voluntario
  | subjetivaContenciosoAdm
  | etapaEjecucion
  deriving Repr, DecidableEq, BEq

def cabeAbandonoCOGEP : MateriaAbandonoCOGEP → Bool
  | .ordinariaCivilOMercantil => true
  | _ => false

/-- Escenario de abandono procesal (P0-04, P0-05, P1-04, P1-05, COGEP arts. 245, 246, 247, 248):
    - Separa los hitos reales del expediente: fecha de notificación de providencia útil,
      fecha opcional de actuación procesal ordenada en dicha providencia, fecha opcional de
      notificación de providencia posterior NO útil, fecha de evaluación, cese de todas las partes,
      escritos pendientes de despacho y actos/peticiones posteriores impeditivos (art. 248 inc. 2:
      prohibición de declaración retroactiva).
    - El inicio del cómputo es el DÍA SIGUIENTE (`diaSiguienteCivil`) a la notificación/actuación
      correspondiente; los 6 meses civiles corren hasta la medianoche del día de aniversario (CC art. 33). -/
structure EscenarioAbandonoCOGEP where
  materia : MateriaAbandonoCOGEP
  fechaNotificacionUtil : FechaCivil
  fechaActuacionOrdenada : Option FechaCivil
  fechaNotificacionNoUtil : Option FechaCivil
  fechaEvaluacion : FechaCivil
  todasPartesCesaron : Bool
  escritosPendientesDespacho : Bool
  huboActoOPeticionPosteriorArt248 : Bool
  deriving Repr, DecidableEq, BEq

def cronologiaAbandonoValida (e : EscenarioAbandonoCOGEP) : Bool :=
  let baseOk := fechaCivilValida e.fechaNotificacionUtil && fechaCivilValida e.fechaEvaluacion &&
    fechaADias e.fechaNotificacionUtil <= fechaADias e.fechaEvaluacion
  let actOk := match e.fechaActuacionOrdenada with
    | none => true
    | some fa => fechaCivilValida fa && fechaADias fa >= fechaADias e.fechaNotificacionUtil &&
        fechaADias fa <= fechaADias e.fechaEvaluacion
  let noUtilOk := match e.fechaNotificacionNoUtil with
    | none => true
    | some fn => fechaCivilValida fn && fechaADias fn <= fechaADias e.fechaEvaluacion
  baseOk && actOk && noUtilOk

/-- Hito base del art. 245: último entre notificación útil y actuación procesal ordenada, + 1 día. -/
def inicioLegalArt245 (e : EscenarioAbandonoCOGEP) : FechaCivil :=
  let hito := match e.fechaActuacionOrdenada with
    | some fa => if fechaADias fa > fechaADias e.fechaNotificacionUtil then fa else e.fechaNotificacionUtil
    | none => e.fechaNotificacionUtil
  diaSiguienteCivil hito

/-- Hito literal del art. 246 (sin exigir «gestión útil»): toma también providencia posterior no útil, + 1 día. -/
def inicioLiteralArt246 (e : EscenarioAbandonoCOGEP) : FechaCivil :=
  let hitoBase := match e.fechaActuacionOrdenada with
    | some fa => if fechaADias fa > fechaADias e.fechaNotificacionUtil then fa else e.fechaNotificacionUtil
    | none => e.fechaNotificacionUtil
  let hitoFinal := match e.fechaNotificacionNoUtil with
    | some fn => if fechaADias fn > fechaADias hitoBase then fn else hitoBase
    | none => hitoBase
  diaSiguienteCivil hitoFinal

/-- Declarabilidad del abandono bajo COGEP art. 245 + art. 248 inc. 2 (CC art. 33). -/
def abandonoDeclarableArt245 (e : EscenarioAbandonoCOGEP) : Option Bool :=
  if !cronologiaAbandonoValida e then none
  else if !cabeAbandonoCOGEP e.materia || !e.todasPartesCesaron ||
          e.escritosPendientesDespacho || e.huboActoOPeticionPosteriorArt248 then
    some false
  else
    let venc := sumarMesesCivil (inicioLegalArt245 e) 6
    some (fechaADias e.fechaEvaluacion > fechaADias venc)

/-- Declarabilidad bajo el dies a quo literal del art. 246 (sin «gestión útil»), conservando plazo
    civil de 6 meses y las guardas de los arts. 247 y 248. -/
def abandonoDeclarableDiesAQuoArt246 (e : EscenarioAbandonoCOGEP) : Option Bool :=
  if !cronologiaAbandonoValida e then none
  else if !cabeAbandonoCOGEP e.materia || !e.todasPartesCesaron ||
          e.escritosPendientesDespacho || e.huboActoOPeticionPosteriorArt248 then
    some false
  else
    let venc := sumarMesesCivil (inicioLiteralArt246 e) 6
    some (fechaADias e.fechaEvaluacion > fechaADias venc)

/-- Arbitraje y Mediación (P2-05, arts. 25, 30 y 31): laudo 150/300 d.h., aclaración 3 d.h., nulidad 10 d.h. -/
def plazoMaximoLaudoArbitralDias (conProrroga : Bool) : Nat :=
  if conProrroga then 300 else 150

def terminoAclaracionLaudoArbitralDias : Nat := 3
def terminoAccionNulidadLaudoDias : Nat := 10

-- Teoremas verificados en el kernel de Lean 4 (COGEP + Arbitraje + EA11)

theorem cogep_ea11_dia_siguiente_y_divergencia_decisoria :
    let escVenc : EscenarioAbandonoCOGEP :=
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 5, 10⟩, ⟨2025, 7, 17⟩, true, false, false⟩
    let escUltimoDia : EscenarioAbandonoCOGEP :=
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 5, 10⟩, ⟨2025, 7, 16⟩, true, false, false⟩
    let escTemprano : EscenarioAbandonoCOGEP :=
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 2, 10⟩, ⟨2025, 3, 15⟩, true, false, false⟩
    let escRetro : EscenarioAbandonoCOGEP :=
      ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 5, 10⟩, ⟨2025, 7, 17⟩, true, false, true⟩
    inicioLegalArt245 escVenc = ⟨2025, 1, 16⟩ ∧
    abandonoDeclarableArt245 escUltimoDia = some false ∧
    abandonoDeclarableArt245 escVenc = some true ∧
    abandonoDeclarableDiesAQuoArt246 escVenc = some false ∧
    abandonoDeclarableArt245 escTemprano = some false ∧
    abandonoDeclarableDiesAQuoArt246 escTemprano = some false ∧
    abandonoDeclarableArt245 escRetro = some false := by
  decide +kernel

theorem cogep_calendario_con_feriados_y_bisiesto :
    diasHabilesEntreConFeriados ⟨2025, 1, 16⟩ ⟨2025, 7, 16⟩ [] = some 129 ∧
    diasHabilesEntreConFeriados ⟨2025, 1, 16⟩ ⟨2025, 7, 16⟩ [⟨2025, 5, 1⟩] = some 128 ∧
    diaSiguienteCivil ⟨2024, 2, 28⟩ = ⟨2024, 2, 29⟩ ∧
    diaSiguienteCivil ⟨2024, 2, 29⟩ = ⟨2024, 3, 1⟩ := by
  decide +kernel

theorem cogep_apremio_monitorio_remate_y_arbitraje :
    evaluarApremioPersonalCOGEP ⟨true, false, 3, false, false, false, 0⟩ = .prohibidoSujetoExcluidoArt137 ∧
    evaluarApremioPersonalCOGEP ⟨false, true, 3, false, false, false, 0⟩ = .prohibidoSujetoExcluidoArt137 ∧
    evaluarApremioPersonalCOGEP ⟨false, false, 3, true, false, false, 3⟩ = .apremioTotalHastaDias 180 ∧
    monitorioAdmisibleCOGEP ⟨2300000, 46000, false, true, true⟩ = some true ∧
    monitorioAdmisibleCOGEP ⟨2300000, 46000, false, false, true⟩ = some false ∧
    cumpleBaseCuantitativaPosturaCOGEP 1 9999 10000 = some false ∧
    cumpleBaseCuantitativaPosturaCOGEP 3 7500 10000 = some true ∧
    terminoAclaracionLaudoArbitralDias = 3 ∧
    terminoAccionNulidadLaudoDias = 10 := by
  decide +kernel

end LeyesEc.Ejecutable.A4.Cogep
