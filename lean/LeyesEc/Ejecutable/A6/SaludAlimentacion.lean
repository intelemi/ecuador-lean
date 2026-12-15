-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

namespace LeyesEc.Ejecutable.A6.SaludAlimentacion

open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

def slugLOS : String := "ley-organica-de-salud"
def slugSaludMental : String := "ley-organica-de-salud-mental"
def slugDonacion : String := "ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas"
def slugTabaco : String := "ley-organica-para-la-regulacion-y-control-del-tabaco"
def slugLeche : String := "ley-organica-para-fomentar-la-produccion-comercializacion-indust"

-- 1. Ley Orgánica de Salud (arts. 239, 241–254)
inductive NivelMultaLOS where
  | art241o242_1SBU
  | art243a245o254_5SBU
  | art246a248_10SBU
  | art249a251_20SBU
  | art253_100SBU
  deriving Repr, DecidableEq, BEq

def multaLOSSBU (n : NivelMultaLOS) (reincidente : Bool) : Nat :=
  let base := match n with
    | .art241o242_1SBU => 1
    | .art243a245o254_5SBU => 5
    | .art246a248_10SBU => 10
    | .art249a251_20SBU => 20
    | .art253_100SBU => 100
  if reincidente then 2 * base else base

-- 2. Ley Orgánica de Salud Mental (arts. 70, 72, 74)
inductive GravedadSaludMental where
  | leve | grave | muyGrave
  deriving Repr, DecidableEq, BEq

inductive ModalidadSancionSaludMental where
  | soloMulta
  | soloSuspension
  | multaYSuspension
  | clausuraDefinitivaMuyGrave
  deriving Repr, DecidableEq, BEq

def escalaMultaSaludMentalSBU : List (Nat × Nat) := [(5, 10), (10, 20), (20, 40)]

def rangoMultaSaludMentalSBU : GravedadSaludMental → (Nat × Nat)
  | .leve => (5, 10)
  | .grave => (10, 20)
  | .muyGrave => (20, 40)

def escalaSuspensionSaludMentalDias : List (Nat × Nat) := [(1, 30), (31, 90), (91, 180)]

def rangoSuspensionEstabSaludMentalDias : GravedadSaludMental → (Nat × Nat)
  | .leve => (1, 30)
  | .grave => (31, 90)
  | .muyGrave => (91, 180)

/-- Arts. 70, 72 y 74 inc. final: el órgano administrativo puede aplicar multa, suspensión o ambas
    según proporcionalidad; la clausura definitiva aplica únicamente a faltas muy graves (art. 74.f). -/
def modalidadPermitidaSaludMental (g : GravedadSaludMental) (m : ModalidadSancionSaludMental) : Bool :=
  match g, m with
  | .muyGrave, _ => true
  | _, .clausuraDefinitivaMuyGrave => false
  | _, _ => true

-- 3. Ley Orgánica de Donación y Trasplante (arts. 76–80, 82, 84)
inductive TipoMultaDonacion where
  | art76Establecimiento200RBU
  | art77MaximaAutoridad50RBU
  | art79ListaEspera20RBU
  | art80DisposicionGeneral100RBU
  deriving Repr, DecidableEq, BEq

def prescripcionDonacionAnios : Nat := 3

/-- Art. 82: la reincidencia se reprime con el doble de la sanción máxima establecida para cada caso. -/
def multaDonacionRBU (t : TipoMultaDonacion) (reincidente : Bool) : Nat :=
  let maxBase := match t with
    | .art76Establecimiento200RBU => 200
    | .art77MaximaAutoridad50RBU => 50
    | .art79ListaEspera20RBU => 20
    | .art80DisposicionGeneral100RBU => 100
  if reincidente then 2 * maxBase else maxBase

-- 4. Ley Orgánica para la Regulación y Control del Tabaco (arts. 32–36) — P0-08 corregido
inductive TipoInfraccionTabaco where
  | consumoEspacioLibreHumoArt32
  | ventaProhibidaArt33
  | publicidadMedioArt34
  | publicidadNoMedioArt35
  | empaquetadoProductorArt36
  deriving Repr, DecidableEq, BEq

inductive ReincidenciaTabaco where
  | primeraVez
  | primeraReincidencia
  | segundaReincidencia
  | reincidenciaUlterior
  deriving Repr, DecidableEq, BEq

inductive SancionTabaco where
  | multaRBU (lo hi : Nat)
  | clausuraTemporalDias (lo hi : Nat)
  | clausuraNoAplicableInstitucionExenta
  | multaYClausuraTemporalDias (loRbu hiRbu loDias hiDias : Nat)
  deriving Repr, DecidableEq, BEq

/-- Sanciones literales de Tabaco arts. 32–36:
    - Arts. 32–33: 1.ª vez 1–5 RBU; 1.ª reincidencia 6–10 RBU; 2.ª reincidencia clausura 1–8 días;
      ulterior clausura 15 días; la clausura no aplica a salud, educación ni sector público.
    - Art. 34 (medios): 10–100 RBU -> 20–200 RBU -> 20–200 RBU + clausura 1–8 d -> + clausura 15 d.
    - Art. 35 (no medios): 100–200 RBU -> 200–400 RBU + clausura 1–8 d -> + clausura 15 d.
    - Art. 36 (productores/comercializadores): 50–100 RBU -> 100–200 RBU + clausura hasta 8 d -> + 15 d. -/
def evaluarSancionTabaco (t : TipoInfraccionTabaco) (r : ReincidenciaTabaco)
    (esInstitucionExentaClausura : Bool) : SancionTabaco :=
  match t, r with
  | .consumoEspacioLibreHumoArt32, .primeraVez => .multaRBU 1 5
  | .consumoEspacioLibreHumoArt32, .primeraReincidencia => .multaRBU 6 10
  | .consumoEspacioLibreHumoArt32, .segundaReincidencia =>
      if esInstitucionExentaClausura then .clausuraNoAplicableInstitucionExenta else .clausuraTemporalDias 1 8
  | .consumoEspacioLibreHumoArt32, .reincidenciaUlterior =>
      if esInstitucionExentaClausura then .clausuraNoAplicableInstitucionExenta else .clausuraTemporalDias 15 15
  | .ventaProhibidaArt33, .primeraVez => .multaRBU 1 5
  | .ventaProhibidaArt33, .primeraReincidencia => .multaRBU 6 10
  | .ventaProhibidaArt33, .segundaReincidencia =>
      if esInstitucionExentaClausura then .clausuraNoAplicableInstitucionExenta else .clausuraTemporalDias 1 8
  | .ventaProhibidaArt33, .reincidenciaUlterior =>
      if esInstitucionExentaClausura then .clausuraNoAplicableInstitucionExenta else .clausuraTemporalDias 15 15
  | .publicidadMedioArt34, .primeraVez => .multaRBU 10 100
  | .publicidadMedioArt34, .primeraReincidencia => .multaRBU 20 200
  | .publicidadMedioArt34, .segundaReincidencia => .multaYClausuraTemporalDias 20 200 1 8
  | .publicidadMedioArt34, .reincidenciaUlterior => .multaYClausuraTemporalDias 20 200 15 15
  | .publicidadNoMedioArt35, .primeraVez => .multaRBU 100 200
  | .publicidadNoMedioArt35, .primeraReincidencia => .multaYClausuraTemporalDias 200 400 1 8
  | .publicidadNoMedioArt35, .segundaReincidencia => .multaYClausuraTemporalDias 200 400 15 15
  | .publicidadNoMedioArt35, .reincidenciaUlterior => .multaYClausuraTemporalDias 200 400 15 15
  | .empaquetadoProductorArt36, .primeraVez => .multaRBU 50 100
  | .empaquetadoProductorArt36, .primeraReincidencia => .multaYClausuraTemporalDias 100 200 1 8
  | .empaquetadoProductorArt36, .segundaReincidencia => .multaYClausuraTemporalDias 100 200 15 15
  | .empaquetadoProductorArt36, .reincidenciaUlterior => .multaYClausuraTemporalDias 100 200 15 15

-- 5. Ley Orgánica de la Leche (arts. 43, 45, 46, 47) — CERTIFICACIÓN KERNEL DE EA17 (P1-03, P1-04)
inductive ClaseFaltaLeche where
  | leve | grave | muyGrave
  deriving Repr, DecidableEq, BEq

def rangoOrdenClaseLeche : ClaseFaltaLeche → Nat
  | .leve => 1
  | .grave => 2
  | .muyGrave => 3

inductive TipoFaltaLeche where
  | art45Num2_10PctSBU
  | art45Num3_20PctSBU
  | art46Num1_Grave2SBU
  | art46Num2_Grave3SBU
  | art46Num3_EncabezadoGraveTextoLeve3SBU
  | art46Num4_Grave5SBUPorProducto (productos : Nat)
  | art47Num2_MuyGrave5SBU
  | art47Num1_MuyGrave10SBU
  deriving Repr, DecidableEq, BEq

/-- Calificación estructural según el encabezado del artículo (`art-45` leve, `art-46` grave, `art-47` muy grave). -/
def claseSegunEncabezadoLeche : TipoFaltaLeche → ClaseFaltaLeche
  | .art45Num2_10PctSBU => .leve
  | .art45Num3_20PctSBU => .leve
  | .art46Num1_Grave2SBU => .grave
  | .art46Num2_Grave3SBU => .grave
  | .art46Num3_EncabezadoGraveTextoLeve3SBU => .grave
  | .art46Num4_Grave5SBUPorProducto _ => .grave
  | .art47Num2_MuyGrave5SBU => .muyGrave
  | .art47Num1_MuyGrave10SBU => .muyGrave

/-- Calificación literal según el texto interno del numeral (`art-46` num. 3 dice expresamente «infracción leve»). -/
def claseSegunTextoNumeralLeche : TipoFaltaLeche → ClaseFaltaLeche
  | .art46Num3_EncabezadoGraveTextoLeve3SBU => .leve
  | f => claseSegunEncabezadoLeche f

/-- Multa en décimas de SBU (`10` = 1 SBU, `2` = 20 % SBU). -/
def multaLecheDecimasSBU : TipoFaltaLeche → Nat
  | .art45Num2_10PctSBU => 1
  | .art45Num3_20PctSBU => 2
  | .art46Num1_Grave2SBU => 20
  | .art46Num2_Grave3SBU => 30
  | .art46Num3_EncabezadoGraveTextoLeve3SBU => 30
  | .art46Num4_Grave5SBUPorProducto p => 50 * p
  | .art47Num2_MuyGrave5SBU => 50
  | .art47Num1_MuyGrave10SBU => 100

inductive VeredictoConcurrenciaLecheEA17 where
  | contradiccionEA17ClasificacionArt46Num3
  | reincidenciaDobleUltimaResolucion (decimas : Nat)
  | indeterminadoL4FaltaUltimaResolucion
  | indeterminadoL4EmpateMismaClase
  | sancionUnicaDecimasSBU (decimas : Nat)
  deriving Repr, DecidableEq, BEq

/-- Evalúa art. 43 Ley de la Leche (concurrencia por falta más grave + reincidencia al doble de
    la última resolución): detecta la contradicción textual `EA17` si interviene `art-46` num. 3,
    y abstiene (`.indeterminadoL4EmpateMismaClase`) si concurren dos faltas distintas de igual
    clase sin regla legal de desempate (sin inventar `Nat.max`). -/
def evaluarConcurrenciaLeche43 (f1 f2 : TipoFaltaLeche)
    (reincidente : Bool) (ultimaSancionDecimasSBU : Option Nat) : VeredictoConcurrenciaLecheEA17 :=
  if claseSegunEncabezadoLeche f1 != claseSegunTextoNumeralLeche f1 ||
     claseSegunEncabezadoLeche f2 != claseSegunTextoNumeralLeche f2 then
    .contradiccionEA17ClasificacionArt46Num3
  else if reincidente then
    match ultimaSancionDecimasSBU with
    | some u => if u == 0 then .indeterminadoL4FaltaUltimaResolucion else .reincidenciaDobleUltimaResolucion (2 * u)
    | none => .indeterminadoL4FaltaUltimaResolucion
  else
    let o1 := rangoOrdenClaseLeche (claseSegunEncabezadoLeche f1)
    let o2 := rangoOrdenClaseLeche (claseSegunEncabezadoLeche f2)
    if o1 > o2 then .sancionUnicaDecimasSBU (multaLecheDecimasSBU f1)
    else if o2 > o1 then .sancionUnicaDecimasSBU (multaLecheDecimasSBU f2)
    else if f1 == f2 then .sancionUnicaDecimasSBU (multaLecheDecimasSBU f1)
    else .indeterminadoL4EmpateMismaClase

-- TEOREMAS VERIFICADOS EN KERNEL
theorem salud_mental_suspensiones_y_modalidades :
    esParticionExactaEntera escalaSuspensionSaludMentalDias 1 180 = true ∧
    modalidadPermitidaSaludMental .leve .multaYSuspension = true ∧
    modalidadPermitidaSaludMental .grave .clausuraDefinitivaMuyGrave = false ∧
    modalidadPermitidaSaludMental .muyGrave .clausuraDefinitivaMuyGrave = true := by
  decide +kernel

theorem los_donacion_y_tabaco_escalas_reincidencia :
    multaLOSSBU .art253_100SBU false = 100 ∧
    multaLOSSBU .art253_100SBU true = 200 ∧
    multaDonacionRBU .art76Establecimiento200RBU true = 400 ∧
    evaluarSancionTabaco .consumoEspacioLibreHumoArt32 .segundaReincidencia false = .clausuraTemporalDias 1 8 ∧
    evaluarSancionTabaco .consumoEspacioLibreHumoArt32 .segundaReincidencia true = .clausuraNoAplicableInstitucionExenta ∧
    evaluarSancionTabaco .consumoEspacioLibreHumoArt32 .reincidenciaUlterior false = .clausuraTemporalDias 15 15 ∧
    evaluarSancionTabaco .publicidadNoMedioArt35 .primeraReincidencia false = .multaYClausuraTemporalDias 200 400 1 8 := by
  decide +kernel

/-- EA17: contradicción textual indiscutible en Ley de la Leche art. 46 num. 3 (encabezado grave
    vs. texto literal «infracción leve»), más abstención honesta en empate de misma clase y regla
    de reincidencia del art. 43 (doble de la última resolución). -/
theorem leche_ea17_contradiccion_clasificacion_y_art43 :
    claseSegunEncabezadoLeche .art46Num3_EncabezadoGraveTextoLeve3SBU = .grave ∧
    claseSegunTextoNumeralLeche .art46Num3_EncabezadoGraveTextoLeve3SBU = .leve ∧
    claseSegunEncabezadoLeche .art46Num3_EncabezadoGraveTextoLeve3SBU ≠
      claseSegunTextoNumeralLeche .art46Num3_EncabezadoGraveTextoLeve3SBU ∧
    multaLecheDecimasSBU .art46Num1_Grave2SBU <
      multaLecheDecimasSBU .art46Num3_EncabezadoGraveTextoLeve3SBU ∧
    evaluarConcurrenciaLeche43 .art46Num1_Grave2SBU .art46Num3_EncabezadoGraveTextoLeve3SBU false none =
      .contradiccionEA17ClasificacionArt46Num3 ∧
    evaluarConcurrenciaLeche43 .art46Num1_Grave2SBU .art46Num2_Grave3SBU false none =
      .indeterminadoL4EmpateMismaClase ∧
    evaluarConcurrenciaLeche43 .art46Num1_Grave2SBU .art45Num3_20PctSBU true (some 20) =
      .reincidenciaDobleUltimaResolucion 40 := by
  decide +kernel

end LeyesEc.Ejecutable.A6.SaludAlimentacion
