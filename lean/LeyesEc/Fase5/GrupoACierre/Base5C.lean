-- Generado por scripts/generar_lean_fase5_grupo_a.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.LeyesRestantes
import LeyesEc.Fase5.MotorHibrido.MotorHibrido

/-!
# LeyesEc.Fase5.GrupoACierre.Base5C — Tipos exactos, abstención L4 y guardas de kernel (Fase 5C)

Define los tipos exactos (`Eval5C`, `Q5C` con invariante `den > 0`), los registros de hallazgos
(`RegistroGA`) y los predicados verificados en kernel para el cierre al 100 % del Grupo A
(`81/81` leyes sustantivas, `146 + 38 = 184` leyes con motor profundo).
-/

namespace LeyesEc.Fase5.GrupoACierre

open LeyesEc
open LeyesEc.Fase4
open LeyesEc.Fase5
open LeyesEc.Fase5.MotorHibrido

/-- Resultado de evaluación normativa ejecutable en Fase 5C (con abstención explícita L4). -/
inductive Eval5C (α : Type) where
  | determinado (valor : α)
  | entradaInvalida (motivo : String)
  | indeterminadoL4 (motivo : String)
  deriving DecidableEq, Repr

/-- Racional exacto no negativo `num / den` con invariante de tipo `den > 0` (prohíbe denominador cero). -/
structure Q5C where
  num    : Nat
  den    : Nat
  denPos : den > 0 := by decide
  deriving DecidableEq

instance : Repr Q5C where
  reprPrec q _ := s!"{q.num}/{q.den}"

/-- Equivalencia matemática exacta entre racionales no negativos (`a.num * b.den = b.num * a.den`). -/
def Q5C.equiv (a b : Q5C) : Bool :=
  a.num * b.den == b.num * a.den

/-- Comparación exacta `a ≤ b` entre racionales no negativos (`a.num * b.den ≤ b.num * a.den`). -/
def Q5C.le (a b : Q5C) : Bool :=
  a.num * b.den ≤ b.num * a.den

/-- Reflexividad universal de la equivalencia racional exacta `Q5C.equiv`. -/
theorem f5c_q5c_equiv_refl : ∀ q : Q5C, Q5C.equiv q q = true := by
  intro q
  simp [Q5C.equiv]

/-- Reflexividad universal del orden racional exacto `Q5C.le`. -/
theorem f5c_q5c_le_refl : ∀ q : Q5C, Q5C.le q q = true := by
  intro q
  simp [Q5C.le]

/-- Áreas temáticas con leyes sustantivas pendientes del Grupo A cubiertas en Fase 5C. -/
inductive Area5C where
  | a1 | a3 | a4 | a5 | a6
  deriving DecidableEq, Repr

/-- Familia cerrada de defectos formales certificados en Fase 5C (`GA01`). -/
inductive FamiliaDefecto5C where
  | remisionInternaInexistente
  deriving DecidableEq, Repr

/-- Registro estructurado de cada hallazgo certificado en Fase 5C. -/
structure RegistroGA where
  id        : String
  area      : Area5C
  familia   : FamiliaDefecto5C
  norma     : String
  articulos : List String
  deriving DecidableEq, Repr

/-- Resumen cuantitativo consolidado del Bloque 5C derivado de catálogos formales. -/
structure ResumenFase5C where
  grupoATotal              : Nat
  grupoA4D                 : Nat
  grupoA5C                 : Nat
  leyesProfundasPrevias    : Nat
  leyesProfundasAcumuladas : Nat
  totalAnclasNuevas5C      : Nat
  totalPrevios             : Nat
  totalNuevosGA            : Nat
  totalAcumulado           : Nat
  deriving DecidableEq, Repr

/-- Verifica en kernel que todas las anclas `(id, idx)` existen en `n` en su índice exacto y estado `.vigente`. -/
def todasAnclasVigentesEn5C (n : Norma) (anclas : List (String × Nat)) : Bool :=
  anclas.all (fun p =>
    match n.unidades[p.2]? with
    | some u => (u.id == p.1) && (u.estado == .vigente)
    | none   => false)

/-- Corrección estructural de `todasAnclasVigentesEn5C`. -/
theorem f5c_todasAnclasVigentesEn5C_sound (n : Norma) (anclas : List (String × Nat))
    (h : todasAnclasVigentesEn5C n anclas = true) :
    ∀ p, p ∈ anclas → ∃ u, n.unidades[p.2]? = some u ∧ u.id = p.1 ∧ u.estado = .vigente := by
  intro p hp
  unfold todasAnclasVigentesEn5C at h
  have hmem := List.all_eq_true.mp h p hp
  cases hget : n.unidades[p.2]? with
  | none =>
      simp [hget] at hmem
  | some u =>
      simp [hget, Bool.and_eq_true] at hmem
      exact ⟨u, rfl, hmem.1, hmem.2⟩

/-- Verifica en kernel que ninguna unidad del corpus de `n` tiene identificador `targetId`. -/
def articuloAusenteEnNorma5C (n : Norma) (targetId : String) : Bool :=
  n.unidades.all (fun u => !(u.id == targetId))

/-- Corrección estructural de `articuloAusenteEnNorma5C`. -/
theorem f5c_articuloAusenteEnNorma5C_sound (n : Norma) (targetId : String)
    (h : articuloAusenteEnNorma5C n targetId = true) :
    ∀ u, u ∈ n.unidades → u.id ≠ targetId := by
  intro u hu heq
  unfold articuloAusenteEnNorma5C at h
  have hmem := List.all_eq_true.mp h u hu
  simp [heq] at hmem

/-- Verifica que ningún slug de `nuevos` pertenece a `previos`. -/
def sinSolapeSlugs5C (nuevos previos : List String) : Bool :=
  nuevos.all (fun s => !(previos.contains s))

/-- Corrección estructural de `sinSolapeSlugs5C`. -/
theorem f5c_sinSolapeSlugs5C_sound (nuevos previos : List String)
    (h : sinSolapeSlugs5C nuevos previos = true) :
    ∀ s, s ∈ nuevos → previos.contains s = false := by
  intro s hs
  unfold sinSolapeSlugs5C at h
  have hmem := List.all_eq_true.mp h s hs
  simpa using hmem

/-- Si los slugs de `nuevos` no solapan con `previos`, ningún par de ancla `(s, a)` de `nuevos` puede coincidir con un par de `previos`. -/
theorem f5c_sinSolapeSlugs_implica_sinSolapeAnclas
    (nuevos previos : List String) (h : sinSolapeSlugs5C nuevos previos = true) :
    ∀ (s1 s2 a1 a2 : String), s1 ∈ nuevos → s2 ∈ previos → (s1, a1) ≠ (s2, a2) := by
  intro s1 s2 a1 a2 hs1 hs2 heq
  have h1 := f5c_sinSolapeSlugs5C_sound nuevos previos h s1 hs1
  have hseq : s1 = s2 := (Prod.mk.inj heq).1
  rw [hseq] at h1
  have hcon : previos.contains s2 = true := List.elem_eq_true_of_mem hs2
  rw [h1] at hcon
  cases hcon

/-- Verifica igualdad de conjuntos de cadenas mediante inclusión mutua. -/
def mismoConjuntoStr5C (a b : List String) : Bool :=
  a.all (fun x => b.contains x) && b.all (fun x => a.contains x)

/-- Corrección estructural de `mismoConjuntoStr5C`. -/
theorem f5c_mismoConjuntoStr5C_sound (a b : List String)
    (h : mismoConjuntoStr5C a b = true) :
    ∀ x, x ∈ a ↔ x ∈ b := by
  unfold mismoConjuntoStr5C at h
  rw [Bool.and_eq_true] at h
  intro x
  constructor
  · intro hx
    have hc := List.all_eq_true.mp h.1 x hx
    exact List.mem_of_elem_eq_true hc
  · intro hx
    have hc := List.all_eq_true.mp h.2 x hx
    exact List.mem_of_elem_eq_true hc

/-- Desglose auditable de los 152 errores certificados previos a Fase 5C (`126 + 25 + 1`). -/
def erroresPreviosDesglosePre5C : List (String × Nat) :=
  erroresPreviosDesglosePre4D ++ [("PL01-PL02", 2), ("LD01-LD23/SR01-SR02", 25), ("HB01", 1)]

/-- Suma derivada en kernel de los 152 errores certificados previos a Fase 5C. -/
def erroresCertificadosPreviosPre5C : Nat :=
  (erroresPreviosDesglosePre5C.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica en kernel que los errores previos suman exactamente 152 y valida `Q5C.le` y `Q5C.equiv`. -/
theorem f5c_base_previos_152_y_q5c :
    erroresCertificadosPreviosPre5C = 152 ∧
    Q5C.le { num := 1, den := 24 } { num := 1, den := 12 } = true ∧
    Q5C.le { num := 1, den := 12 } { num := 1, den := 24 } = false ∧
    Q5C.equiv { num := 1, den := 2 } { num := 50, den := 100 } = true := by
  decide +kernel

end LeyesEc.Fase5.GrupoACierre
