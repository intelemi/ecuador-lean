/-!
# LeyesEc.Reglas.Base: núcleo formal del IR de reglas, frontera y conflictos (Paso 2B)

Solo núcleo puro de Lean 4 (sin Mathlib), pruebas completas verificadas por el kernel sin axiomas personalizados.
Modela cotas enteras escaladas con soporte explícito para estrictez de extremos y
regiones excluidas (`excluye = true`, complemento admisible), verificación de puntos
de frontera (`Caso`), auditoría de tablas de tramos (`Tramo`), calendario de plazos
frente a términos (`habil`, `venceTermino`) y resúmenes verificados del IR unificado.
-/

namespace LeyesEc.Reglas

/-- Cota numérica escalada a enteros sobre una variable normativa.
    Cuando `excluye = true`, el rango descrito es la región prohibida o inadmisible
    (p. ej. «inadmisibles las que ofrezcan menos de dos terceras partes»), de modo que
    el conjunto admisible es su complemento. -/
structure Cota where
  lo : Option Int
  hi : Option Int
  loEstricto : Bool := false
  hiEstricto : Bool := false
  excluye : Bool := false
  fuente : String
  deriving DecidableEq, Repr

/-- Condición interna de pertenencia al intervalo `(lo, hi)` antes de aplicar `excluye`. -/
def Cota.cumpleBase (c : Cota) (v : Int) : Prop :=
  (∀ a, c.lo = some a → if c.loEstricto then a < v else a ≤ v) ∧
  (∀ b, c.hi = some b → if c.hiEstricto then v < b else v ≤ b)

/-- Predicado de admisibilidad de `v` bajo la cota `c`. -/
def Cota.cumple (c : Cota) (v : Int) : Prop :=
  if c.excluye then ¬ c.cumpleBase v else c.cumpleBase v

/-- Versión booleana decidible de `Cota.cumpleBase`. -/
def Cota.cumpleBaseB (c : Cota) (v : Int) : Bool :=
  (match c.lo with
   | some a => if c.loEstricto then decide (a < v) else decide (a ≤ v)
   | none => true) &&
  (match c.hi with
   | some b => if c.hiEstricto then decide (v < b) else decide (v ≤ b)
   | none => true)

/-- Versión booleana decidible de `Cota.cumple`. -/
def Cota.cumpleB (c : Cota) (v : Int) : Bool :=
  if c.excluye then !c.cumpleBaseB v else c.cumpleBaseB v

theorem Cota.cumpleBaseB_iff (c : Cota) (v : Int) : c.cumpleBaseB v = true ↔ c.cumpleBase v := by
  unfold Cota.cumpleBaseB Cota.cumpleBase
  cases c.lo <;> cases c.hi <;> cases c.loEstricto <;> cases c.hiEstricto <;> simp

theorem Cota.cumpleB_iff (c : Cota) (v : Int) : c.cumpleB v = true ↔ c.cumple v := by
  unfold Cota.cumpleB Cota.cumple
  cases he : c.excluye with
  | false =>
    simp [Cota.cumpleBaseB_iff]
  | true =>
    simp [← Cota.cumpleBaseB_iff]

/-- Comprobación computable de contradicción directa entre cotas no excluidas:
    alguna cota inferior queda por encima de alguna cota superior, o la toca y una excluye el extremo. -/
def choca (l : List Cota) : Bool :=
  l.any fun a => l.any fun b =>
    !a.excluye && !b.excluye &&
    match a.lo, b.hi with
    | some x, some y => decide (y < x) || (decide (y = x) && (a.loEstricto || b.hiEstricto))
    | _, _ => false

/-- Teorema de corrección (`choca_sound`): si `choca l = true`, ningún entero satisface todas las cotas de `l`. -/
theorem choca_sound (l : List Cota) (h : choca l = true) : ¬ ∃ v : Int, ∀ c ∈ l, c.cumple v := by
  intro ⟨v, hv⟩
  simp only [choca, List.any_eq_true] at h
  obtain ⟨a, ha, b, hb, hab⟩ := h
  cases hea : a.excluye with
  | true => simp [hea] at hab
  | false =>
    cases heb : b.excluye with
    | true => simp [hea, heb] at hab
    | false =>
      cases hlo : a.lo with
      | none => simp [hea, heb, hlo] at hab
      | some x =>
        cases hhi : b.hi with
        | none => simp [hea, heb, hlo, hhi] at hab
        | some y =>
          simp [hea, heb, hlo, hhi] at hab
          have hva := hv a ha
          have hvb := hv b hb
          simp [Cota.cumple, hea] at hva
          simp [Cota.cumple, heb] at hvb
          have h1 := hva.1 x hlo
          have h2 := hvb.2 y hhi
          cases ea : a.loEstricto <;> cases eb : b.hiEstricto <;> simp [ea, eb] at h1 h2 hab <;> omega

-- ============================================================================
-- Verificación masiva de frontera (`Caso`)
-- ============================================================================

/-- Caso de prueba de frontera para una regla cuantitativa escalada. -/
structure Caso where
  cota : Cota
  puntos : List (Int × Bool)
  deriving DecidableEq, Repr

def Caso.ok (c : Caso) : Bool :=
  c.puntos.all fun p => c.cota.cumpleB p.1 == p.2

def casosOk (cs : List Caso) : Bool :=
  cs.all Caso.ok

structure ResumenFrontera where
  reglas : Nat
  puntos : Nat
  conExcluye : Nat
  deriving DecidableEq, Repr

def analizaFrontera (cs : List Caso) : ResumenFrontera :=
  cs.foldl (fun acc c => {
    reglas := acc.reglas + 1
    puntos := acc.puntos + c.puntos.length
    conExcluye := acc.conExcluye + (if c.cota.excluye then 1 else 0)
  }) ⟨0, 0, 0⟩

def sumarResumenFrontera (xs : List ResumenFrontera) : ResumenFrontera :=
  xs.foldl (fun a b => {
    reglas := a.reglas + b.reglas
    puntos := a.puntos + b.puntos
    conExcluye := a.conExcluye + b.conExcluye
  }) ⟨0, 0, 0⟩

-- ============================================================================
-- Tablas de tramos progresivos (`Tramo`) y calendario (`venceTermino`)
-- ============================================================================

/-- Tramo de una tabla progresiva expresado en centavos (`hasta = none` significa «en adelante»). -/
structure Tramo where
  desde : Int
  hasta : Option Int
  deriving DecidableEq, Repr

def Tramo.cubre (t : Tramo) (x : Int) : Bool :=
  decide (t.desde ≤ x) && (match t.hasta with | some h => decide (x ≤ h) | none => true)

/-- Pertenencia estrictamente interior al tramo (compartir un extremo exacto no cuenta como solape). -/
def Tramo.dentro (t : Tramo) (x : Int) : Bool :=
  decide (t.desde < x) && (match t.hasta with | some h => decide (x < h) | none => true)

/-- Verifica que entre tramos consecutivos no exista ningún hueco de centavos (`desde_next ≤ hasta + 1`). -/
def sinHuecosCentavos : List Tramo → Bool
  | a :: b :: rest =>
    (match a.hasta with
     | some h => decide (b.desde ≤ h + 1)
     | none => false) && sinHuecosCentavos (b :: rest)
  | _ => true

/-- Verifica que dos tramos consecutivos no se solapen en su interior (`hasta ≤ desde_next`). -/
def sinSolapeEstricto : List Tramo → Bool
  | a :: b :: rest =>
    (match a.hasta with
     | some h => decide (h ≤ b.desde)
     | none => false) && sinSolapeEstricto (b :: rest)
  | _ => true

/-- Calendario estándar para contrastar plazo (días calendario) vs. término (días hábiles):
    el día 0 es lunes y los días hábiles son `0..4 mod 7`. -/
def habil (d : Nat) : Bool := d % 7 < 5

/-- Día de vencimiento de un término de `n` días hábiles contado desde el día `d`. -/
def venceTermino : (combustible d n : Nat) → Nat
  | 0, d, _ => d
  | combustible + 1, d, n =>
    if n = 0 then d
    else venceTermino combustible (d + 1) (if habil (d + 1) then n - 1 else n)

-- ============================================================================
-- Resúmenes globales del IR unificado (`reglas/`) y de conflictos
-- ============================================================================

structure EntradaIndiceReglas where
  slug : String
  totalUnidades : Nat
  totalReglas : Nat
  cuantitativas : Nat
  deonticas : Nat
  indeterminadoL4 : Nat
  deriving DecidableEq, Repr

def entradaReglasValida (e : EntradaIndiceReglas) : Bool :=
  !(e.slug == "") &&
  Nat.ble 1 e.totalUnidades &&
  Nat.ble e.totalUnidades e.totalReglas &&
  Nat.beq (e.cuantitativas + e.deonticas + e.indeterminadoL4) e.totalReglas

structure DistClasesReglas where
  plazo : Nat
  porcentajeTarifa : Nat
  sancion : Nat
  umbral : Nat
  obligacion : Nat
  prohibicion : Nat
  competencia : Nat
  definicion : Nat
  vigencia : Nat
  indeterminadoL4 : Nat
  deriving DecidableEq, Repr

def DistClasesReglas.total (d : DistClasesReglas) : Nat :=
  d.plazo + d.porcentajeTarifa + d.sancion + d.umbral +
  d.obligacion + d.prohibicion + d.competencia + d.definicion + d.vigencia +
  d.indeterminadoL4

structure ResumenIndiceReglas where
  normas : Nat
  unidades : Nat
  reglas : Nat
  cuantitativas : Nat
  deonticas : Nat
  indeterminadoL4 : Nat
  todasValidas : Bool
  deriving DecidableEq, Repr

def analizaIndiceReglas (xs : List EntradaIndiceReglas) : ResumenIndiceReglas :=
  xs.foldl (fun acc e => {
    normas := acc.normas + 1
    unidades := acc.unidades + e.totalUnidades
    reglas := acc.reglas + e.totalReglas
    cuantitativas := acc.cuantitativas + e.cuantitativas
    deonticas := acc.deonticas + e.deonticas
    indeterminadoL4 := acc.indeterminadoL4 + e.indeterminadoL4
    todasValidas := acc.todasValidas && entradaReglasValida e
  }) ⟨0, 0, 0, 0, 0, 0, true⟩

structure ResumenConflictos where
  paresReales : Nat
  letrasCifras : Nat
  rangosInvertidos : Nat
  tablasDiscontinuidades : Nat
  totalReales : Nat
  abiertosFrontera : Nat
  tablasAuditadas : Nat
  tablasSinHuecosNiSolapes : Nat
  deriving DecidableEq, Repr

end LeyesEc.Reglas
