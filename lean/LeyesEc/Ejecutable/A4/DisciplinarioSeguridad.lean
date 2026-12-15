-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil
import LeyesEc.Ejecutable.A4.Cogep

namespace LeyesEc.Ejecutable.A4.DisciplinarioSeguridad

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil
open LeyesEc.Ejecutable.A4.Cogep

def slugCOFJ : String := "codigo-organico-de-la-funcion-judicial"
def slugCOESCOP : String := "codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico"
def slugFFAA : String := "ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas"

-- =========================================================================
-- 1. COFJ: Prescripción disciplinaria en fechas civiles reales (P1-15, art. 106)
--    y participación estatal notarial exacta (P0-01, art. 304)
-- =========================================================================

inductive GravedadCOFJ where
  | leveAmonestacionOMulta
  | graveSuspension
  | gravisimaDestitucion
  | gravisimaVinculadaDelito
  deriving Repr, DecidableEq, BEq

inductive OrigenAccionCOFJ106 where
  | quejaODenunciaDesdeComision
  | deOficioDesdeConocimiento
  deriving Repr, DecidableEq, BEq

/-- Fecha de prescripción exacta de la acción disciplinaria COFJ art. 106 sobre calendario civil real
    (P1-15: respeta años civiles de 365 o 366 días conforme CC art. 33, e interrupción máx. 1 año civil). -/
def fechaVencimientoPrescripcionCOFJ106 (g : GravedadCOFJ) (fInicio : FechaCivil) : Option FechaCivil :=
  if !fechaCivilValida fInicio then none
  else
    match g with
    | .leveAmonestacionOMulta => some (sumarDiasCivil fInicio 30)
    | .graveSuspension => some (sumarDiasCivil fInicio 60)
    | .gravisimaDestitucion => some (sumarAniosCivil fInicio 1)
    | .gravisimaVinculadaDelito => some (sumarAniosCivil fInicio 5)

def accionDisciplinariaCOFJ106Prescrita (g : GravedadCOFJ) (fInicio fEval : FechaCivil)
    (interrumpidaInicioProceso : Option FechaCivil) : Option Bool :=
  if !fechaCivilValida fInicio || !fechaCivilValida fEval || fechaADias fEval < fechaADias fInicio then
    none
  else
    match interrumpidaInicioProceso with
    | some fProc =>
        if !fechaCivilValida fProc || fechaADias fProc < fechaADias fInicio then none
        else
          -- Si se inició el proceso antes de prescribir, interrumpe hasta por 1 año civil (prescripción definitiva)
          match fechaVencimientoPrescripcionCOFJ106 g fInicio with
          | none => none
          | some fVencBase =>
              if fechaADias fProc > fechaADias fVencBase then some true
              else
                let fDef := sumarAniosCivil fProc 1
                some (fechaADias fEval > fechaADias fDef)
    | none =>
        match fechaVencimientoPrescripcionCOFJ106 g fInicio with
        | none => none
        | some fVenc => some (fechaADias fEval > fechaADias fVenc)

/-- Participación estatal sobre ingreso bruto notarial (P0-01, COFJ art. 304, Sent. CCE 35-12-IN/20):
    - Cada banda aplica su porcentaje al excedente único `ingresoCtv - cat5Ctv` (no progresivo por tramos).
    - `tasaNotarialCOFJ304Pct`: porcentaje entero de la banda (0, 10, 20, 30, 51).
    - `participacionNotarialCOFJ304Racional`: importe exacto `((ingreso - cat5) * pct, 100)` en centavos racionales. -/
def tasaNotarialCOFJ304Pct (ingresoCtv cat5Ctv cat10Ctv : Nat) : Option Nat :=
  if cat5Ctv == 0 || cat10Ctv <= cat5Ctv then none
  else if ingresoCtv <= cat5Ctv then some 0
  else if ingresoCtv <= cat10Ctv then some 10
  else if ingresoCtv <= 2 * cat10Ctv then some 20
  else if ingresoCtv <= 4 * cat10Ctv then some 30
  else some 51

def participacionNotarialCOFJ304Racional (ingresoCtv cat5Ctv cat10Ctv : Nat) : Option (Nat × Nat) :=
  match tasaNotarialCOFJ304Pct ingresoCtv cat5Ctv cat10Ctv with
  | none => none
  | some pct =>
      if ingresoCtv <= cat5Ctv then some (0, 100)
      else some ((ingresoCtv - cat5Ctv) * pct, 100)

-- =========================================================================
-- 2. COESCOP: Prescripción/caducidad (arts. 56–57) y EA10 con excepción CSVP art. 293 (P1-02, P1-03)
-- =========================================================================

inductive GravedadCOESCOP where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

def prescripcionCOESCOPDias : GravedadCOESCOP → Nat
  | .leve => 30
  | .grave => 120
  | .muyGrave => 180

def prescripcionSancionFirmeCOESCOPDias : Nat := 30
def caducidadSumarioCOESCOP57Dias : Nat := 90
def archivoTrasCaducidadCOESCOP57Dias : Nat := 60

inductive SancionCOESCOP where
  | suspensionHasta30DiasArt47
  | destitucionDefinitivaArt48
  | destitucionViaFaltaMuyGraveCSVPArt293
  deriving Repr, DecidableEq, BEq

/-- Evento estrictamente para la 2.ª falta grave (P1-03: exige `faltasGravesAcumuladas == 2`
    y distingue el régimen especial penitenciario CSVP del art. 293). -/
structure EventoSegundaGraveCOESCOP where
  fechaPrimeraGrave : FechaCivil
  fechaSegundaGrave : FechaCivil
  faltasGravesAcumuladas : Nat
  esCuerpoVigilanciaPenitenciaria : Bool
  deriving Repr, DecidableEq, BEq

def dentroVentana365DiasCOESCOP (f1 f2 : FechaCivil) : Bool :=
  fechaCivilValida f1 && fechaCivilValida f2 &&
  fechaADias f1 <= fechaADias f2 &&
  (fechaADias f2 - fechaADias f1) <= 365

inductive ResultadoSegundaGraveCOESCOP where
  | entradaInvalida
  | fueraDeVentana365dNoActivaArts47_48
  | destitucionRegimenEspecialCSVPArt293
  | conflictoEA10Arts47Vs48
  deriving Repr, DecidableEq, BEq

def evaluarSegundaFaltaGraveCOESCOP (ev : EventoSegundaGraveCOESCOP) : ResultadoSegundaGraveCOESCOP :=
  if ev.faltasGravesAcumuladas != 2 || !fechaCivilValida ev.fechaPrimeraGrave ||
     !fechaCivilValida ev.fechaSegundaGrave || fechaADias ev.fechaSegundaGrave < fechaADias ev.fechaPrimeraGrave then
    .entradaInvalida
  else if !dentroVentana365DiasCOESCOP ev.fechaPrimeraGrave ev.fechaSegundaGrave then
    .fueraDeVentana365dNoActivaArts47_48
  else if ev.esCuerpoVigilanciaPenitenciaria then
    .destitucionRegimenEspecialCSVPArt293
  else
    .conflictoEA10Arts47Vs48

-- =========================================================================
-- 3. FFAA: Calificaciones mínimas de ascenso (art. 125 parseado del corpus, P2-09)
--    y prescripción disciplinaria con descubrimiento/concurrencia (P2-10, arts. 262 y 264)
-- =========================================================================

structure FilaNotaAscensoFFAA where
  grado : String
  notaMinMilesimas : Nat
  deriving Repr, DecidableEq, BEq

def tablaAscensoOficialesFFAA : List FilaNotaAscensoFFAA :=
  [ ⟨"De General de División o su equivalente a General de Ejército o su equivalente", 19000⟩,
    ⟨"De General de Brigada o su equivalente a General de División o su equivalente", 18500⟩,
    ⟨"De Coronel o su equivalente a General de Brigada o su equivalente", 18500⟩,
    ⟨"De Teniente Coronel o su equivalente a Coronel o su equivalente", 18500⟩,
    ⟨"De Mayor o su equivalente a Teniente Coronel o su equivalente", 18000⟩,
    ⟨"De Capitán o su equivalente a Mayor o su equivalente", 18000⟩,
    ⟨"De Teniente a Capitán o su equivalente", 18000⟩,
    ⟨"De Subteniente o su equivalente a Teniente", 17500⟩ ]

def tablaAscensoTropaFFAA : List FilaNotaAscensoFFAA :=
  [ ⟨"De Suboficial Primero a Suboficial Mayor", 18500⟩,
    ⟨"De Suboficial Segundo a Suboficial Primero", 18500⟩,
    ⟨"De Sargento Primero a Suboficial Segundo", 18500⟩,
    ⟨"De Sargento Segundo a Sargento Primero", 17500⟩,
    ⟨"De Cabo Primero a Sargento Segundo", 17500⟩,
    ⟨"De Cabo Segundo a Cabo Primero", 17500⟩,
    ⟨"De Soldado o su equivalente a Cabo Segundo", 17500⟩ ]

inductive RegimenDisciplinarioFFAA where
  | profesionalLeve
  | profesionalGrave
  | profesionalAtentatoria
  | formacionLeve
  | formacionGrave
  | formacionMuyGrave
  | formacionAtentatoria
  deriving Repr, DecidableEq, BEq

/-- Prescripción FFAA arts. 262 (profesional: 1/2/3 meses, tope descubrimiento 6 m / 1 año)
    y 264 (formación: 5/10/20/30 días, tope descubrimiento 6 m). Devuelve `(cantidad, esMeses, topeDescMeses)`. -/
def prescripcionFFAA : RegimenDisciplinarioFFAA → Nat × Bool × Nat
  | .profesionalLeve => (1, true, 6)
  | .profesionalGrave => (2, true, 6)
  | .profesionalAtentatoria => (3, true, 12)
  | .formacionLeve => (5, false, 6)
  | .formacionGrave => (10, false, 6)
  | .formacionMuyGrave => (20, false, 6)
  | .formacionAtentatoria => (30, false, 6)

-- Teoremas verificados en el kernel de Lean 4

theorem cofj_p0_01_notarial_tasa_y_importe_exacto :
    tasaNotarialCOFJ304Pct 300000 100000 200000 = some 20 ∧
    participacionNotarialCOFJ304Racional 300000 100000 200000 = some (4000000, 100) ∧
    participacionNotarialCOFJ304Racional 100000 100000 200000 = some (0, 100) := by
  decide +kernel

theorem cofj_p1_15_prescripcion_anio_civil_bisiesto :
    fechaVencimientoPrescripcionCOFJ106 .gravisimaDestitucion ⟨2023, 3, 1⟩ = some ⟨2024, 3, 1⟩ ∧
    accionDisciplinariaCOFJ106Prescrita .gravisimaDestitucion ⟨2023, 3, 1⟩ ⟨2024, 3, 1⟩ none = some false ∧
    accionDisciplinariaCOFJ106Prescrita .gravisimaDestitucion ⟨2023, 3, 1⟩ ⟨2024, 3, 2⟩ none = some true := by
  decide +kernel

theorem coescop_ea10_regimen_general_penitenciario_y_extremos_365_366 :
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 2, false⟩ = .conflictoEA10Arts47Vs48 ∧
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 1, 1⟩, ⟨2026, 1, 1⟩, 2, false⟩ = .conflictoEA10Arts47Vs48 ∧
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2023, 3, 1⟩, ⟨2024, 3, 1⟩, 2, false⟩ = .fueraDeVentana365dNoActivaArts47_48 ∧
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 2, true⟩ = .destitucionRegimenEspecialCSVPArt293 ∧
    evaluarSegundaFaltaGraveCOESCOP ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 1, false⟩ = .entradaInvalida := by
  decide +kernel

theorem ffaa_tabla_art125_y_prescripciones :
    tablaAscensoOficialesFFAA.length = 8 ∧
    tablaAscensoTropaFFAA.length = 7 ∧
    (tablaAscensoOficialesFFAA.head?.map FilaNotaAscensoFFAA.notaMinMilesimas) = some 19000 ∧
    (tablaAscensoTropaFFAA.getLast?.map FilaNotaAscensoFFAA.notaMinMilesimas) = some 17500 ∧
    prescripcionFFAA .profesionalAtentatoria = (3, true, 12) ∧
    prescripcionFFAA .formacionAtentatoria = (30, false, 6) := by
  decide +kernel

end LeyesEc.Ejecutable.A4.DisciplinarioSeguridad
