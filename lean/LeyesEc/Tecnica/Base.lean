-- Generado por scripts/generar_lean_tecnica.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

namespace LeyesEc.Tecnica
open LeyesEc

/-- Tramo aritmético escalado a enteros (`Int`) con cotas opcionales inclusivas o estrictas. -/
structure TramoTabla where
  lo    : Option Int := none
  hi    : Option Int := none
  loEst : Bool := false
  hiEst : Bool := false
  deriving Repr, DecidableEq

/-- Tramo de incremento plano (usado en tablas de incremento previsional como ET03). -/
structure TramoIncremento where
  lo  : Int
  hi  : Option Int := none
  inc : Int
  deriving Repr, DecidableEq

/-- Pertenencia booleana de un valor entero escalado `x` a un tramo. -/
def TramoTabla.contiene (t : TramoTabla) (x : Int) : Bool :=
  let okLo := match t.lo with
    | none   => true
    | some a => if t.loEst then decide (a < x) else decide (a ≤ x)
  let okHi := match t.hi with
    | none   => true
    | some b => if t.hiEst then decide (x < b) else decide (x ≤ b)
  okLo && okHi

/-- Pertenencia a un tramo de incremento plano. -/
def TramoIncremento.contiene (t : TramoIncremento) (x : Int) : Bool :=
  decide (t.lo ≤ x) && match t.hi with
    | none   => true
    | some b => decide (x ≤ b)

/-- Calcula `p + incremento(p)` directamente a partir de la tabla `ts`. -/
def pensionResultante (ts : List TramoIncremento) (p : Int) : Option Int :=
  match ts.find? (fun t => t.contiene p) with
  | some t => some (p + t.inc)
  | none   => none

/-- Inversión de monto resultante calculada directamente sobre la tabla `ts`:
    `p1 < p2` pero `pensionResultante ts p1 > pensionResultante ts p2`. -/
def esInversionEnTabla (ts : List TramoIncremento) (p1 p2 : Int) : Bool :=
  match pensionResultante ts p1, pensionResultante ts p2 with
  | some r1, some r2 => decide (p1 < p2) && decide (r1 > r2)
  | _, _             => false

/-- `x` es un hueco de la tabla `ts` si ningún tramo contiene a `x`. -/
def esHueco (ts : List TramoTabla) (x : Int) : Bool :=
  ts.all (fun t => !t.contiene x)

/-- Cantidad de tramos de `ts` que contienen simultáneamente a `x`. -/
def conteoCobertura (ts : List TramoTabla) (x : Int) : Nat :=
  (ts.filter (fun t => t.contiene x)).length

/-- `x` exhibe solape si al menos 2 tramos de `ts` lo cubren simultáneamente. -/
def esSolapeEn (ts : List TramoTabla) (x : Int) : Bool :=
  decide (conteoCobertura ts x ≥ 2)

/-- Verifica que la suma de porcentajes escalados de un reparto iguale el objetivo (`100 * escala`). -/
def repartoCuadra100 (partes : List Int) (objetivo : Int) : Bool :=
  decide (partes.foldl (· + ·) 0 = objetivo)

/-- Verifica si una lista de aristas `[(a1,b1), ..., (ak,bk)]` forma un ciclo cerrado no vacío. -/
def esCicloCerrado (aristas : List (String × String)) : Bool :=
  match aristas with
  | [] => false
  | (ini, _) :: _ =>
    let rec encadena : List (String × String) → Bool
      | [] => false
      | [(_, fin)] => decide (fin = ini)
      | (_, b) :: (c, d) :: rest => decide (b = c) && encadena ((c, d) :: rest)
    encadena aristas

/-- Verifica unicidad de una lista de cadenas (ningún identificador repetido). -/
def todosUnicos : List String → Bool
  | [] => true
  | x :: xs => !(xs.contains x) && todosUnicos xs

/-- Estado operativo activo (vigente o modulado). -/
def esActivo : EstadoUnidad → Bool
  | .vigente  => true
  | .modulado => true
  | _         => false

/-- Estado normativo inactivo (derogado o inconstitucional). -/
def esInactivo : EstadoUnidad → Bool
  | .derogado         => true
  | .inconstitucional => true
  | _                 => false

/-- Búsqueda indexada exacta en la lista de unidades de una norma de `LeyesEc.Corpus`. -/
def unidadEn (n : Norma) (idx : Nat) : Option Unidad :=
  n.unidades[idx]?

/-- Certifica que la unidad en `idx` de `n` tiene `id = idArt` y estado activo. -/
def unidadActivaEn (n : Norma) (idx : Nat) (idArt : String) : Bool :=
  match unidadEn n idx with
  | some u => decide (u.id = idArt) && esActivo u.estado
  | none   => false

/-- Certifica que la unidad en `idx` de `n` tiene `id = idArt` y estado inactivo exacto `est`. -/
def unidadInactivaEn (n : Norma) (idx : Nat) (idArt : String) (est : EstadoUnidad) : Bool :=
  match unidadEn n idx with
  | some u => decide (u.id = idArt) && decide (u.estado = est) && esInactivo u.estado
  | none   => false

/-- Certifica una autorreferencia circular activa exigiendo que la arista `(n.slug, idArt)`
    conste efectivamente en las aristas de autocita extraídas del corpus. -/
def esAutorreferenciaActiva
    (aristas : List (String × String)) (n : Norma) (idx : Nat) (idArt : String) : Bool :=
  aristas.contains (n.slug, idArt) &&
  unidadActivaEn n idx idArt &&
  esCicloCerrado [(idArt, idArt)]

/-- Certifica una cita relativa rota (`anterior` = `false`, `siguiente` = `true`) exigiendo:
    1) evidencia de expresión relativa extraída en `aristas`,
    2) adyacencia exacta ±1 en `n.unidades`, y
    3) origen activo y destino totalmente inactivo. -/
def esCitaRelativaRota
    (aristas : List (String × String × Bool))
    (n : Norma) (idxOrig : Nat) (esSiguiente : Bool)
    (idOrig idDest : String) (estDest : EstadoUnidad) : Bool :=
  let idxDest := if esSiguiente then idxOrig + 1 else idxOrig - 1
  let okAdyac := if esSiguiente then true else decide (idxOrig > 0)
  aristas.contains (n.slug, idOrig, esSiguiente) &&
  okAdyac &&
  unidadActivaEn n idxOrig idOrig &&
  unidadInactivaEn n idxDest idDest estDest

/-- Certifica una cita específica a numeral/literal ausente exigiendo:
    1) arista de subreferencia extraída en `aristas`,
    2) origen y destino activos en `LeyesEc.Corpus`, y
    3) no pertenencia de `subOrd` al conjunto real `subunidadesDest` extraído del destino. -/
def esSubrefRotaActiva
    (aristas : List (String × String × String × Nat))
    (n : Norma) (idxOrig : Nat) (idOrig : String)
    (idxDest : Nat) (idDest : String) (subOrd : Nat) (subunidadesDest : List Nat) : Bool :=
  aristas.contains (n.slug, idOrig, idDest, subOrd) &&
  unidadActivaEn n idxOrig idOrig &&
  unidadActivaEn n idxDest idDest &&
  !(subunidadesDest.contains subOrd)

/-- Certifica una dependencia operativa viva hacia un artículo totalmente inactivo exigiendo:
    1) arista de cita `(nOrig.slug, idOrig, nDest.slug, idDest)` efectivamente extraída en `aristas`,
    2) origen activo en `LeyesEc.Corpus`, y
    3) destino inactivo con estado `estDest` en `LeyesEc.Corpus`. -/
def esDependenciaMuerta
    (aristas : List (String × String × String × String))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String) (estDest : EstadoUnidad) : Bool :=
  aristas.contains (nOrig.slug, idOrig, nDest.slug, idDest) &&
  unidadActivaEn nOrig idxOrig idOrig &&
  unidadInactivaEn nDest idxDest idDest estDest

/-- Resumen agregado de los hallazgos nuevos de técnica legislativa y tablas (Bloque 1). -/
structure ResumenTecnica where
  tablasEscalasDefectos  : Nat
  tablasEscalasLimpias   : Nat
  repartosOk             : Nat
  repartosRotos          : Nat
  letrasCifrasNuevas     : Nat
  referenciasCirculares  : Nat
  citasRelativasRotas    : Nat
  citasSubunidadRotas    : Nat
  depsInconstitucional   : Nat
  depsDerogado           : Nat
  totalHallazgosNuevos   : Nat
  deriving Repr, DecidableEq

/-- Lema de corrección: si `esHueco ts x = true`, ningún tramo de `ts` contiene a `x`. -/
theorem esHueco_sound (ts : List TramoTabla) (x : Int)
    (h : esHueco ts x = true) : ∀ t ∈ ts, t.contiene x = false := by
  intro t ht
  unfold esHueco at h
  have h1 := List.all_eq_true.mp h t ht
  simpa [Bool.not_eq_true'] using h1

/-- Lema de corrección: si `esInversionEnTabla ts p1 p2 = true`, existen resultados `r1 > r2` con `p1 < p2`. -/
theorem esInversionEnTabla_sound (ts : List TramoIncremento) (p1 p2 : Int)
    (h : esInversionEnTabla ts p1 p2 = true) :
    ∃ r1 r2, pensionResultante ts p1 = some r1 ∧ pensionResultante ts p2 = some r2 ∧ p1 < p2 ∧ r1 > r2 := by
  unfold esInversionEnTabla at h
  cases h1 : pensionResultante ts p1 <;> cases h2 : pensionResultante ts p2
  · simp [h1, h2] at h
  · simp [h1, h2] at h
  · simp [h1, h2] at h
  · rename_i r1 r2
    simp [h1, h2, Bool.and_eq_true] at h
    exact ⟨r1, r2, rfl, rfl, h.1, h.2⟩

/-- Lema de corrección: si `repartoCuadra100 partes obj = true`, la suma es exactamente `obj`. -/
theorem repartoCuadra100_sound (partes : List Int) (obj : Int)
    (h : repartoCuadra100 partes obj = true) : partes.foldl (· + ·) 0 = obj :=
  of_decide_eq_true h

end LeyesEc.Tecnica
