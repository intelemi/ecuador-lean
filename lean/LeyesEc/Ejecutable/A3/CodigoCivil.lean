-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A3.CodigoCivil

open LeyesEc.Ejecutable

def slugCC : String := "codigo-civil"

/-! ### Calendario gregoriano exacto conforme al art. 33 del Código Civil (años bisiestos y aniversarios) -/

structure FechaCivil where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving Repr, DecidableEq, BEq

def esBisiesto (y : Nat) : Bool :=
  (y % 4 == 0 && y % 100 != 0) || (y % 400 == 0)

def diasEnMes (y m : Nat) : Nat :=
  match m with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if esBisiesto y then 29 else 28
  | _ => 0

def fechaCivilValida (f : FechaCivil) : Bool :=
  f.anio ≥ 1900 && 1 ≤ f.mes && f.mes ≤ 12 && 1 ≤ f.dia && f.dia ≤ diasEnMes f.anio f.mes

def fechaLe (a b : FechaCivil) : Bool :=
  a.anio < b.anio ||
  (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia ≤ b.dia)))

def fechaLt (a b : FechaCivil) : Bool :=
  a.anio < b.anio ||
  (a.anio == b.anio && (a.mes < b.mes || (a.mes == b.mes && a.dia < b.dia)))

/-- Suma exacta de `k` meses calendario conforme al art. 33 CC (ajusta al último día del mes
    destino cuando el mes inicial tiene más días que el final, p. ej. 31-ene + 1 mes = 28/29-feb). -/
def sumarMesesCivil (f : FechaCivil) (k : Nat) : FechaCivil :=
  let totalMeses0 := (f.mes - 1) + k
  let anioDest := f.anio + totalMeses0 / 12
  let mesDest := (totalMeses0 % 12) + 1
  let diaDest := Nat.min f.dia (diasEnMes anioDest mesDest)
  ⟨anioDest, mesDest, diaDest⟩

def sumarAniosCivil (f : FechaCivil) (k : Nat) : FechaCivil :=
  sumarMesesCivil f (k * 12)

def diasAntesDeMes (y m : Nat) : Nat :=
  let base := match m with
    | 1 => 0 | 2 => 31 | 3 => 59 | 4 => 90 | 5 => 120 | 6 => 151
    | 7 => 181 | 8 => 212 | 9 => 243 | 10 => 273 | 11 => 304 | 12 => 334
    | _ => 0
  if m > 2 && esBisiesto y then base + 1 else base

def bisiestosAntesDe (y : Nat) : Nat :=
  if y == 0 then 0
  else
    let p := y - 1
    p / 4 - p / 100 + p / 400

/-- Número ordinal exacto de días calendario (respeta bisiestos gregorianos reales). -/
def fechaADias (f : FechaCivil) : Nat :=
  f.anio * 365 + bisiestosAntesDe f.anio + diasAntesDeMes f.anio f.mes + f.dia

def diasEntreFechas (inicio fin : FechaCivil) : Nat :=
  if fechaLe inicio fin then fechaADias fin - fechaADias inicio else 0

/-! ### Capacidad, matrimonio y sucesiones (arts. 21, 83, 1031, 1032, 1207 CC) -/

inductive CategoriaEtariaCC where
  | infante
  | impuber
  | adolescente
  | mayorEdad
  deriving Repr, DecidableEq, BEq

def clasificarEdadCC (edadAnios : Nat) : CategoriaEtariaCC :=
  if edadAnios ≤ 7 then .infante
  else if edadAnios ≤ 12 then .impuber
  else if edadAnios < 18 then .adolescente
  else .mayorEdad

def puedeContraerMatrimonioCC (edadAnios : Nat) : Bool :=
  edadAnios ≥ 18

/-- Situación de legitimarios conforme a los arts. 1205 y 1207 CC (P1-04). -/
inductive SituacionLegitimariosCC where
  | conDescendientes
  | soloPadresSinDescendientes
  | sinLegitimarios
  deriving Repr, DecidableEq, BEq

structure RepartoSucesorioCuartos where
  legitimaCuartos : Nat
  mejorasCuartos : Nat
  libreDisposicionCuartos : Nat
  deriving Repr, DecidableEq, BEq

def repartoSucesorioArt1207 : SituacionLegitimariosCC → RepartoSucesorioCuartos
  | .conDescendientes => ⟨2, 1, 1⟩
  | .soloPadresSinDescendientes => ⟨2, 0, 2⟩
  | .sinLegitimarios => ⟨0, 0, 4⟩

def cuotaEstadoConSobrinosQ (numSobrinos : Nat) : Option (Nat × Nat) :=
  match numSobrinos with
  | 0 => none
  | 1 => some (1, 2)
  | 2 => some (1, 3)
  | _ => some (1, 4)

def totalPartesHermanosArt1031 (hermanosCarnales mediosHermanos : Nat) : Nat :=
  2 * hermanosCarnales + mediosHermanos

/-! ### Lesión enorme (arts. 1829 y 1831 CC — P1-05) -/

inductive ResultadoLesionEnorme where
  | lesionVendedor
  | lesionComprador
  | sinLesionEnorme
  | noAplicaArt1831
  | justoPrecioInvalido
  deriving Repr, DecidableEq, BEq

/-- Desproporción económica pura del art. 1829 CC (aritmética entera exacta). -/
def desproporcionLesionArt1829 (precioCentavos justoPrecioCentavos : Nat) : ResultadoLesionEnorme :=
  if justoPrecioCentavos == 0 then
    .justoPrecioInvalido
  else if 2 * precioCentavos < justoPrecioCentavos then
    .lesionVendedor
  else if 2 * justoPrecioCentavos < precioCentavos then
    .lesionComprador
  else
    .sinLesionEnorme

/-- Procedencia jurídica completa de la acción rescisoria por lesión enorme (arts. 1829 y 1831 CC):
    excluye ventas de bienes muebles y ventas por ministerio de la justicia. -/
def evaluarLesionEnormeCC
    (precioCentavos justoPrecioCentavos : Nat)
    (esBienInmueble : Bool)
    (esVentaMinisterioJusticia : Bool) : ResultadoLesionEnorme :=
  if !esBienInmueble || esVentaMinisterioJusticia then
    .noAplicaArt1831
  else
    desproporcionLesionArt1829 precioCentavos justoPrecioCentavos

/-! ### Prueba testimonial (arts. 1725–1728 CC — P0-05) -/

/-- Umbral monetario del art. 1726 CC (principal sin frutos, intereses ni accesorios > USD 80,00). -/
def requiereEscrituraPorCuantiaArt1726 (valorPrincipalSinAccesoriosCtv : Nat) : Bool :=
  valorPrincipalSinAccesoriosCtv > 8000

structure CasoPruebaTestimonialCC where
  obligacionRequiereEscrituraPorLey : Bool
  adicionaOAlteraEscrito : Bool
  valorPrincipalSinAccesoriosCtv : Nat
  esParteDeCreditoMayor80 : Bool
  hayPrincipioPruebaEscrita : Bool
  imposibleObtenerEscrito : Bool
  excepcionCodigoEspecial : Option Bool
  deriving Repr, DecidableEq, BEq

/-- Evaluación completa de admisibilidad de prueba testimonial (arts. 1725–1728 CC):
    devuelve `none` (abstención L4) cuando la existencia de excepción legal especial es desconocida
    y el caso resultaría inadmisible bajo la regla general. -/
def evaluarPruebaTestimonialCC (c : CasoPruebaTestimonialCC) : Option Bool :=
  if c.adicionaOAlteraEscrito then
    if c.hayPrincipioPruebaEscrita || c.imposibleObtenerEscrito then some true
    else match c.excepcionCodigoEspecial with
      | some true => some true
      | some false => some false
      | none => none
  else
    let debeConstarPorEscrito :=
      c.obligacionRequiereEscrituraPorLey ||
      c.valorPrincipalSinAccesoriosCtv > 8000 ||
      c.esParteDeCreditoMayor80
    if !debeConstarPorEscrito then
      some true
    else if c.hayPrincipioPruebaEscrita || c.imposibleObtenerEscrito then
      some true
    else match c.excepcionCodigoEspecial with
      | some true => some true
      | some false => some false
      | none => none

/-! ### Prescripción adquisitiva con fechas civiles y bisiestos reales (arts. 33, 2408 y 2411 CC — P0-04) -/

inductive TipoPrescripcionAdqCC where
  | ordinariaMueble      -- 3 años
  | ordinariaInmueble    -- 5 años
  | extraordinaria       -- 15 años
  deriving Repr, DecidableEq, BEq

/-- Verifica prescripción adquisitiva usando aniversarios civiles reales del art. 33 CC
    (incluidos años bisiestos) y cómputo exacto `2:1` de ausentes (`2 * diasPres + diasAus >= 2 * diasAniv`). -/
def cumplePrescripcionAdqCivil
    (tipo : TipoPrescripcionAdqCC)
    (fechaInicio fechaActual : FechaCivil)
    (diasAusente : Nat) : Option Bool :=
  if !fechaCivilValida fechaInicio || !fechaCivilValida fechaActual || !fechaLe fechaInicio fechaActual then
    none
  else
    let aniosReq := match tipo with
      | .ordinariaMueble => 3
      | .ordinariaInmueble => 5
      | .extraordinaria => 15
    let fechaAniv := sumarAniosCivil fechaInicio aniosReq
    let diasTrans := diasEntreFechas fechaInicio fechaActual
    let diasReq := diasEntreFechas fechaInicio fechaAniv
    if diasAusente > diasTrans then
      none
    else match tipo with
    | .extraordinaria => some (fechaLe fechaAniv fechaActual)
    | _ =>
        let diasPres := diasTrans - diasAusente
        some (2 * diasPres + diasAusente ≥ 2 * diasReq)

inductive AccionExtintivaCC where
  | ejecutiva
  | ordinaria
  | lesionEnorme
  | honorariosProfesionales
  | ventasMenudeo
  deriving Repr, DecidableEq, BEq

def plazoPrescripcionExtintivaAniosCC : AccionExtintivaCC → Nat
  | .ejecutiva => 5
  | .ordinaria => 10
  | .lesionEnorme => 4
  | .honorariosProfesionales => 3
  | .ventasMenudeo => 2

theorem cc_reparto_sucesorio_suma_cuatro_cuartos (sit : SituacionLegitimariosCC) :
    let r := repartoSucesorioArt1207 sit
    r.legitimaCuartos + r.mejorasCuartos + r.libreDisposicionCuartos = 4 := by
  cases sit <;> decide

theorem cc_cuota_estado_sobrinos_estrictamente_decreciente :
    cuotaEstadoConSobrinosQ 1 = some (1, 2) ∧
    cuotaEstadoConSobrinosQ 2 = some (1, 3) ∧
    cuotaEstadoConSobrinosQ 3 = some (1, 4) ∧
    1 * 3 > 1 * 2 ∧ 1 * 4 > 1 * 3 := by
  decide

theorem cc_bisiesto_art33_1095_dias_no_completa_tres_anios :
    diasEntreFechas ⟨2023, 1, 1⟩ ⟨2025, 12, 31⟩ = 1095 ∧
    cumplePrescripcionAdqCivil .ordinariaMueble ⟨2023, 1, 1⟩ ⟨2025, 12, 31⟩ 0 = some false ∧
    cumplePrescripcionAdqCivil .ordinariaMueble ⟨2023, 1, 1⟩ ⟨2026, 1, 1⟩ 0 = some true := by
  decide

theorem cc_lesion_enorme_fronteras_exactas (jp : Nat) (h : jp > 0) :
    desproporcionLesionArt1829 jp jp = .sinLesionEnorme ∧
    desproporcionLesionArt1829 (2 * jp) jp = .sinLesionEnorme ∧
    desproporcionLesionArt1829 (2 * jp + 1) jp = .lesionComprador := by
  have h0 : (jp == 0) = false := by
    cases jp with
    | zero => omega
    | succ _ => rfl
  have h1 : ¬(2 * jp < jp) := by omega
  have h2 : ¬(2 * jp < 2 * jp) := by omega
  have h3 : ¬(2 * (2 * jp) < jp) := by omega
  have h4 : ¬(2 * (2 * jp + 1) < jp) := by omega
  have h5 : 2 * jp < 2 * jp + 1 := by omega
  simp [desproporcionLesionArt1829, h0, h1, h2, h3, h4, h5]

theorem cc_lesion_enorme_art1831_excluye_muebles_y_judiciales :
    evaluarLesionEnormeCC 4999 10000 true false = .lesionVendedor ∧
    evaluarLesionEnormeCC 4999 10000 false false = .noAplicaArt1831 ∧
    evaluarLesionEnormeCC 4999 10000 true true = .noAplicaArt1831 := by
  decide

theorem cc_prueba_testimonial_imposibilidad_y_adicion_art1726_1728 :
    evaluarPruebaTestimonialCC ⟨false, false, 50000, false, false, true, some false⟩ = some true ∧
    evaluarPruebaTestimonialCC ⟨false, true, 5000, false, false, false, some false⟩ = some false ∧
    evaluarPruebaTestimonialCC ⟨false, false, 8000, true, false, false, none⟩ = none ∧
    evaluarPruebaTestimonialCC ⟨false, false, 8000, false, false, false, some false⟩ = some true := by
  decide

theorem cc_prescripcion_jerarquia_extintiva :
    plazoPrescripcionExtintivaAniosCC .ventasMenudeo <
      plazoPrescripcionExtintivaAniosCC .honorariosProfesionales ∧
    plazoPrescripcionExtintivaAniosCC .honorariosProfesionales <
      plazoPrescripcionExtintivaAniosCC .lesionEnorme ∧
    plazoPrescripcionExtintivaAniosCC .lesionEnorme <
      plazoPrescripcionExtintivaAniosCC .ejecutiva ∧
    plazoPrescripcionExtintivaAniosCC .ejecutiva <
      plazoPrescripcionExtintivaAniosCC .ordinaria := by
  decide

theorem cc_matrimonio_prohibido_menores_18 (e : Nat) (h : e < 18) :
    puedeContraerMatrimonioCC e = false := by
  simp [puedeContraerMatrimonioCC]
  omega

end LeyesEc.Ejecutable.A3.CodigoCivil
