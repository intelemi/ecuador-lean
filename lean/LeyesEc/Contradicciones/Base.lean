-- Archivo generado automáticamente por scripts/generar_lean_contradicciones.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc | Z3: 5.5.0
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.
import LeyesEc.Basic
import LeyesEc.Reglas.Base

namespace LeyesEc.Contradicciones
open LeyesEc LeyesEc.Reglas

/-- Estado operativo activo (vigente o modulado). -/
def esActivo : EstadoUnidad → Bool
  | .vigente  => true
  | .modulado => true
  | _         => false

/-- Búsqueda indexada exacta en la lista de unidades de una norma de `LeyesEc.Corpus`. -/
def unidadEn (n : Norma) (idx : Nat) : Option Unidad :=
  n.unidades[idx]?

/-- Certifica que la unidad en `idx` de `n` tiene `id = idArt` y estado activo. -/
def unidadActivaEn (n : Norma) (idx : Nat) (idArt : String) : Bool :=
  match unidadEn n idx with
  | some u => decide (u.id = idArt) && esActivo u.estado
  | none   => false

/-- Verifica unicidad de una lista de identificadores. -/
def todosUnicos : List String → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && todosUnicos xs

-- ============================================================================
-- Núcleo temporal de seguros (3 variables: formalización = 0, tAcept, tPago)
-- ============================================================================

/-- Evalúa si `(tAcept, tPago)` satisface el plazo bifurcado de A (`0 ≤ tAcept ≤ pAcept`,
    `tAcept ≤ tPago ≤ tAcept + pPost`) e incumple el plazo directo de B (`tPago ≤ pComf`). -/
def asimetriaSeguros (pAcept pPost pComf tAcept tPago : Int) : Bool :=
  decide (0 ≤ tAcept) &&
  decide (tAcept ≤ pAcept) &&
  decide (tAcept ≤ tPago) &&
  decide (tPago ≤ tAcept + pPost) &&
  decide (¬ (tPago ≤ pComf))

/-- Corrección del verificador temporal de seguros. -/
theorem asimetriaSeguros_sound (pAcept pPost pComf tAcept tPago : Int)
    (h : asimetriaSeguros pAcept pPost pComf tAcept tPago = true) :
    0 ≤ tAcept ∧ tAcept ≤ pAcept ∧ tAcept ≤ tPago ∧ tPago ≤ tAcept + pPost ∧ ¬ (tPago ≤ pComf) := by
  unfold asimetriaSeguros at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1.1.1, h.1.1.1.2, h.1.1.2, h.1.2, h.2⟩

-- ============================================================================
-- Núcleo deóntico (Lógica Deóntica Estándar: `obligatorio → permitido`)
-- ============================================================================

/-- Modalidad deóntica elemental extraída del texto legal. -/
inductive ModalidadDeontica where
  | prohibido
  | obligatorio
  | permitido
  deriving DecidableEq, Repr

/-- Axioma deóntico estándar (SDL): lo obligatorio debe ser permitido (`O(p) → P(p)`). -/
def modeloSDL (perm oblig : Bool) : Bool :=
  (!oblig) || perm

/-- Evaluación de una modalidad deóntica en un modelo `(perm, oblig)`. -/
def interpretaDeontica : ModalidadDeontica → Bool → Bool → Bool
  | .prohibido,   perm, _     => !perm
  | .permitido,   perm, _     => perm
  | .obligatorio, _,    oblig => oblig

/-- Comprobación computable de choque deóntico (`prohibido` frente a `permitido`/`obligatorio`). -/
def deonticamenteIncompatibles (m1 m2 : ModalidadDeontica) : Bool :=
  match m1, m2 with
  | .prohibido, .permitido   => true
  | .prohibido, .obligatorio => true
  | .permitido, .prohibido   => true
  | .obligatorio, .prohibido => true
  | _, _                     => false

/-- Corrección del verificador deóntico: si dos modalidades son incompatibles,
    ningún modelo SDL puede satisfacerlas simultáneamente. -/
theorem deonticamenteIncompatibles_sound (m1 m2 : ModalidadDeontica)
    (h : deonticamenteIncompatibles m1 m2 = true) :
    ∀ perm oblig : Bool, modeloSDL perm oblig = true →
      ¬ (interpretaDeontica m1 perm oblig = true ∧ interpretaDeontica m2 perm oblig = true) := by
  cases m1 <;> cases m2 <;> simp [deonticamenteIncompatibles] at h <;>
    intro perm oblig hmdl <;> cases perm <;> cases oblig <;>
    simp [modeloSDL, interpretaDeontica] at hmdl ⊢

-- ============================================================================
-- Núcleo de duplicación de cobertura de supervisión (sin asumir exclusividad)
-- ============================================================================

/-- Intersección explícita de sectores asignados a dos entidades supervisoras. -/
def sectoresCompartidos (sA sB : List String) : List String :=
  sA.filter (fun s => sB.contains s)

/-- Verifica duplicación textual de cobertura entre dos entidades distintas sobre al menos
    un sector compartido, sin cláusula de deslinde/coordinación dentro del propio artículo. -/
def tieneSupervisionDuplicada
    (entA entB : String) (sA sB : List String) (coordEnArt : Bool) : Bool :=
  decide (entA ≠ entB) && !(sectoresCompartidos sA sB).isEmpty && !coordEnArt

private theorem mem_of_contains {a : String} : ∀ {l : List String}, l.contains a = true → a ∈ l
  | [], h => by simp at h
  | x :: xs, h => by
    simp only [List.contains, List.elem_cons] at h
    cases heq : (a == x)
    · rw [heq] at h
      exact List.Mem.tail _ (mem_of_contains h)
    · have hax : a = x := eq_of_beq heq
      subst hax
      exact List.Mem.head _

private theorem mem_of_mem_filter {p : String → Bool} {a : String} :
    ∀ {l : List String}, a ∈ l.filter p → a ∈ l ∧ p a = true
  | [], h => by cases h
  | x :: xs, h => by
    unfold List.filter at h
    cases hp : p x
    · rw [hp] at h
      have ⟨hmem, hpa⟩ := mem_of_mem_filter h
      exact ⟨List.Mem.tail _ hmem, hpa⟩
    · rw [hp] at h
      cases h with
      | head => exact ⟨List.Mem.head _, hp⟩
      | tail _ htail =>
        have ⟨hmem, hpa⟩ := mem_of_mem_filter htail
        exact ⟨List.Mem.tail _ hmem, hpa⟩

/-- Corrección del verificador de duplicación de cobertura: si `tieneSupervisionDuplicada`
    devuelve `true`, entonces las entidades difieren, no hay deslinde en el artículo y existe
    al menos un sector económico asignado simultáneamente a ambas. -/
theorem tieneSupervisionDuplicada_sound
    (entA entB : String) (sA sB : List String) (coordEnArt : Bool)
    (h : tieneSupervisionDuplicada entA entB sA sB coordEnArt = true) :
    entA ≠ entB ∧ coordEnArt = false ∧ ∃ sec : String, sec ∈ sA ∧ sec ∈ sB := by
  unfold tieneSupervisionDuplicada at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h
  rcases h with ⟨⟨hne, hneEmpty⟩, hncoord⟩
  refine ⟨hne, hncoord, ?_⟩
  cases hfilt : sectoresCompartidos sA sB with
  | nil => simp [hfilt] at hneEmpty
  | cons x xs =>
    have hx : x ∈ sectoresCompartidos sA sB := by simp [hfilt]
    unfold sectoresCompartidos at hx
    have ⟨hxA, hxB⟩ := mem_of_mem_filter hx
    exact ⟨x, hxA, mem_of_contains hxB⟩

-- ============================================================================
-- Registros unificados (metadatos + hashes + parámetros matemáticos/deónticos)
-- ============================================================================

structure HechoCuantitativo where
  id      : String
  slugA   : String
  artA    : String
  shaA    : String
  slugB   : String
  artB    : String
  shaB    : String
  cotaA   : Cota
  cotaB   : Cota
  pAceptA : Int
  pPostA  : Int
  pPagoB  : Int
  coefA   : Int
  coefB   : Int
  tarifaA : Int
  tarifaB : Int
  deriving DecidableEq, Repr

structure HechoDeontico where
  id       : String
  slugA    : String
  artA     : String
  shaA     : String
  slugA2   : Option String
  artA2    : Option String
  shaA2    : Option String
  slugB    : String
  artB     : String
  shaB     : String
  slugB2   : Option String
  artB2    : Option String
  shaB2    : Option String
  conducta : String
  modA     : ModalidadDeontica
  modB     : ModalidadDeontica
  deriving DecidableEq, Repr

structure HechoCompetencia where
  id              : String
  slugA           : String
  artA            : String
  shaA            : String
  slugB           : String
  artB            : String
  shaB            : String
  slugCoord       : String
  artCoord        : String
  shaCoord        : String
  objeto          : String
  entidadA        : String
  entidadB        : String
  sectoresA       : List String
  sectoresB       : List String
  coordinadaEnArt : Bool
  deriving DecidableEq, Repr

end LeyesEc.Contradicciones
