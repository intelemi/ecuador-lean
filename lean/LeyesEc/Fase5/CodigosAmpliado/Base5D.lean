-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.CodigosProfundo
import LeyesEc.Fase5.GrupoACierre.GrupoACierre

/-!
# LeyesEc.Fase5.CodigosAmpliado.Base5D — Tipos exactos, abstención L4 y guardas de kernel (Fase 5D)

Define el tipo de evaluación `Eval5D`, el racional exacto no negativo `Q5D` (con invariante
`den > 0`), la familia cerrada de defectos literales internos `CA01`–`CA03` y las guardas verificadas
en kernel para las 208 nuevas anclas `.vigente` de los 8 grandes códigos troncales (`0` solape frente
a las 145 anclas de `A1`–`A6` y a las 157 anclas de `Fase 4C`).
-/

namespace LeyesEc.Fase5.CodigosAmpliado

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.GrupoACierre

/-- Resultado de evaluación normativa ejecutable en Fase 5D (con abstención explícita L4). -/
inductive Eval5D (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` con invariante de tipo `den > 0`. -/
structure Q5D where
  num    : Nat
  den    : Nat
  denPos : den > 0 := by decide
  deriving DecidableEq

instance : Repr Q5D where
  reprPrec q _ := s!"{q.num}/{q.den}"

/-- Equivalencia matemática exacta entre racionales no negativos (`a.num * b.den = b.num * a.den`). -/
def Q5D.equiv (a b : Q5D) : Bool :=
  a.num * b.den == b.num * a.den

/-- Comparación exacta `a ≤ b` entre racionales no negativos (`a.num * b.den ≤ b.num * a.den`). -/
def Q5D.le (a b : Q5D) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Mínimo exacto de dos racionales no negativos `Q5D`. -/
def Q5D.min (a b : Q5D) : Q5D :=
  if Q5D.le a b then a else b

/-- Reflexividad universal de la equivalencia racional `Q5D.equiv`. -/
theorem f5d_q5d_equiv_refl : ∀ q : Q5D, Q5D.equiv q q = true := by
  intro q
  simp [Q5D.equiv]

/-- Reflexividad universal del orden racional `Q5D.le`. -/
theorem f5d_q5d_le_refl : ∀ q : Q5D, Q5D.le q q = true := by
  intro q
  simp [Q5D.le]

/-- El mínimo `Q5D.min a b` es siempre menor o igual que `a`. -/
theorem f5d_q5d_min_le_left : ∀ a b : Q5D, Q5D.le (Q5D.min a b) a = true := by
  intro a b
  unfold Q5D.min
  cases h : Q5D.le a b with
  | true =>
      simp [Q5D.le]
  | false =>
      simp only [Q5D.le, decide_eq_false_iff_not, Nat.not_le] at h
      simp only [Q5D.le, decide_eq_true_eq]
      exact Nat.le_of_lt h

/-- Los 8 grandes códigos troncales ampliados en Fase 5D. -/
inductive CodigoTroncal5D where
  | codigoCivil
  | coip
  | cogep
  | cootad
  | comf
  | lrti
  | codigoTrabajo
  | coa
  deriving DecidableEq, Repr

/-- Familia cerrada de defectos literales internos certificados en Fase 5D (`CA01`–`CA03`). -/
inductive FamiliaDefecto5D where
  | remisionInternaDerogadaLibroII
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo interno certificado en Fase 5D. -/
structure RegistroCA where
  id        : String
  codigo    : CodigoTroncal5D
  familia   : FamiliaDefecto5D
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Resumen cuantitativo consolidado del Bloque 5D derivado en kernel. -/
structure ResumenFase5D where
  codigosAmpliados          : Nat
  anclasPrevias8A1A6        : Nat
  anclasPrevias8F4C         : Nat
  anclasNuevas5D            : Nat
  anclasProfundasPrevias    : Nat
  anclasProfundasAcumuladas : Nat
  totalPrevios              : Nat
  totalNuevosCA             : Nat
  totalAcumulado            : Nat
  deriving DecidableEq, Repr

/-- Verifica en kernel que todas las anclas `(id, idx)` existen en `n` en su índice exacto y estado `.vigente`. -/
def todasAnclasVigentesEn5D (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p =>
    match n.unidades[p.2]? with
    | some u => (u.id == p.1) && (u.estado == .vigente)
    | none   => false)

/-- Corrección estructural de `todasAnclasVigentesEn5D`. -/
theorem f5d_todasAnclasVigentesEn5D_sound (n : Norma) (anclas : List (String × Nat))
    (h : todasAnclasVigentesEn5D n anclas = true) :
    ∀ p, p ∈ anclas → ∃ u, n.unidades[p.2]? = some u ∧ u.id = p.1 ∧ u.estado = .vigente := by
  intro p hp
  unfold todasAnclasVigentesEn5D at h
  have hmem := List.all_eq_true.mp h p hp
  cases hget : n.unidades[p.2]? with
  | none =>
      simp [hget] at hmem
  | some u =>
      simp [hget, Bool.and_eq_true] at hmem
      exact ⟨u, rfl, hmem.1, hmem.2⟩

/-- Verifica en kernel que una unidad en índice `idx` de `n` tiene exactamente id `targetId` y estado `.derogado`. -/
def unidadDerogadaEn5D (n : Norma) (idx : Nat) (targetId : String) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == targetId) && (u.estado == .derogado)
  | none   => false

/-- Corrección estructural de `unidadDerogadaEn5D`. -/
theorem f5d_unidadDerogadaEn5D_sound (n : Norma) (idx : Nat) (targetId : String)
    (h : unidadDerogadaEn5D n idx targetId = true) :
    ∃ u, n.unidades[idx]? = some u ∧ u.id = targetId ∧ u.estado = .derogado := by
  unfold unidadDerogadaEn5D at h
  cases hget : n.unidades[idx]? with
  | none =>
      simp [hget] at h
  | some u =>
      simp [hget, Bool.and_eq_true] at h
      exact ⟨u, rfl, h.1, h.2⟩

/-- Verifica en kernel que ningún identificador de `nuevas` pertenece a `previas`. -/
def sinSolapeAnclas5D (nuevas previas : List String) : Bool :=
  nuevas.all (fun x => !(previas.contains x))

/-- Corrección universal de `sinSolapeAnclas5D`: ningún elemento nuevo pertenece a `previas`. -/
theorem f5d_sinSolapeAnclas5D_sound (nuevas previas : List String)
    (h : sinSolapeAnclas5D nuevas previas = true) :
    ∀ x, x ∈ nuevas → previas.contains x = false := by
  intro x hx
  unfold sinSolapeAnclas5D at h
  have hmem := List.all_eq_true.mp h x hx
  simpa using hmem

/-- Verifica en kernel que una lista de cadenas no tiene elementos repetidos. -/
def sinDuplicadosStr5D : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && sinDuplicadosStr5D xs

/-- Desglose auditable de los 153 errores certificados previos a Fase 5D (`152 + 1`). -/
def erroresPreviosDesglosePre5D : List (String × Nat) :=
  erroresPreviosDesglosePre5C ++ [("GA01", 1)]

/-- Suma derivada en kernel de los 153 errores certificados previos a Fase 5D. -/
def erroresCertificadosPreviosPre5D : Nat :=
  (erroresPreviosDesglosePre5D.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica en kernel que los errores previos suman exactamente 153 y valida `Q5D`. -/
theorem f5d_base_previos_153_y_q5d :
    erroresCertificadosPreviosPre5D = 153 ∧
    Q5D.le { num := 7, den := 1000 } { num := 8, den := 1000 } = true ∧
    Q5D.equiv { num := 40, den := 100 } { num := 2, den := 5 } = true ∧
    sinDuplicadosStr5D ["a", "b", "c"] = true := by
  decide +kernel

end LeyesEc.Fase5.CodigosAmpliado
