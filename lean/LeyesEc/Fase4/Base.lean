-- Generado por scripts/generar_lean_fase4_remisiones.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159). No editar a mano.

import LeyesEc.Basic

/-!
# LeyesEc.Fase4.Base — Predicados formales y frontera de confianza (Fase 4A)

## Frontera de confianza explícita Python + Z3 ↔ Kernel de Lean 4

1. **Verificado directamente en el kernel de Lean 4 (`decide +kernel`, sin pruebas incompletas ni axiomas adicionales):**
   - Existencia exacta y estado `.vigente` de cada unidad origen en `LeyesEc.Corpus.<shard>`.
   - Ausencia total (`unidadAusenteEn` + `unidadAusenteEn_sound`) o estado inactivo (`.derogado` /
     `.inconstitucional`) de la unidad destino directamente sobre `nDest.unidades` en `LeyesEc.Corpus`.
   - Adyacencia exacta (`idxAdj + 1 = idxOrig`) y desplazamiento estricto (`idxHist < idxAdj`, con
     `esRelativaDesfasada_desplaza`) sobre índices reales de `n.unidades` en `LeyesEc.Corpus`.
   - Ausencia de las subunidades solicitadas en `activasDest` (`esRemisionSubunidadRota_sound`) y,
     cuando `exigeDerogada = true`, pertenencia obligatoria en `derogadasDest`.
   - Unicidad estricta de identificadores (`todosUnicosStr`), unicidad de aristas, correspondencia
     1-a-1 entre el catálogo certificado y las tablas de aristas, y suma exacta `97 + 23 = 120`.

2. **Validado determinísticamente en Python + Z3 5.5.0 sobre `corpus/articulos/*.jsonl` (externo al kernel):**
   - Extracción literal verbatim de las citas en el texto completo de cada artículo y construcción de
     las tablas `aristas*` directamente desde el barrido de las 420 leyes (`scripts/auditar_remisiones_420.py`).
   - Parseo jerárquico de subunidades (`activasDest`, `derogadasDest`, y ámbito jerárquico `ambito`,
     p. ej. numeral 1 vs. numeral 2 en LORCPM `art-78`).
   - Contraste de anclas temáticas en texto literal (`anclaEnAdj`, `anclaEnHist`) para remisiones relativas.
   - Calificación jurídica de operatividad (exclusión de transitorias agotadas, derogaciones parciales
     y desfases interpretativos disputables).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Desglose auditable de los 97 errores certificados acumulados en Bloques 1–3F (`main` base `53a77c2f`). -/
def erroresPreviosDesgloseA1A6 : List (String × Nat) := [
  ("R01-R16", 16),
  ("D01-D02", 2),
  ("T06", 1),
  ("ET01-ET07", 7),
  ("LC01", 1),
  ("RC01-RC03", 3),
  ("CR01-CR05", 5),
  ("CI01-CI04", 4),
  ("DI01", 1),
  ("DD01-DD33", 33),
  ("CQ01-CQ04", 4),
  ("CD01-CD02", 2),
  ("CC01", 1),
  ("EA01-EA17", 17)
]

/-- Suma derivada en kernel de los 97 errores previos certificados en Bloques 1–3F. -/
def erroresCertificadosPreviosA1A6 : Nat :=
  (erroresPreviosDesgloseA1A6.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico de Bloques 1–3F suma exactamente 97. -/
theorem previos_a1_a6_suma_97 : erroresCertificadosPreviosA1A6 = 97 := by
  decide

/-- Verifica que la unidad en posición `idx` de `n` tiene exactamente `idEsperado` y estado `.vigente`. -/
def unidadVigenteEn (n : Norma) (idx : Nat) (idEsperado : String) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == idEsperado) && (u.estado == .vigente)
  | none   => false

/-- Verifica que la unidad en posición `idx` de `n` tiene exactamente `idEsperado` y estado inactivo `est`. -/
def unidadInactivaEn (n : Norma) (idx : Nat) (idEsperado : String) (est : EstadoUnidad) : Bool :=
  match n.unidades[idx]? with
  | some u =>
      (u.id == idEsperado) && (u.estado == est) &&
      ((est == .derogado) || (est == .inconstitucional))
  | none   => false

/-- Verdadero si ninguna unidad del corpus de `n` posee el identificador `idBuscado`. -/
def unidadAusenteEn (n : Norma) (idBuscado : String) : Bool :=
  n.unidades.all (fun u => !(u.id == idBuscado))

/-- Verifica unicidad estricta de cadenas en una lista. -/
def todosUnicosStr : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && todosUnicosStr xs

/-- Certifica una remisión (interna o externa) hacia un artículo inexistente en el corpus:
    1) arista `(nOrig.slug, idOrig, nDest.slug, idDest)` presente en `aristas` extraídas del corpus,
    2) origen `vigente` en `nOrig` (`idxOrig`), y
    3) `idDest` ausente de todas las unidades de `nDest`. -/
def esRemisionInexistente
    (aristas : List (String × String × String × String))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idDest : String) : Bool :=
  aristas.contains (nOrig.slug, idOrig, nDest.slug, idDest) &&
  unidadVigenteEn nOrig idxOrig idOrig &&
  unidadAusenteEn nDest idDest

/-- Certifica una remisión interna hacia un artículo íntegramente derogado o inconstitucional:
    1) arista presente en `aristas`,
    2) origen `vigente` en `idxOrig`, y
    3) destino inactivo (`estDest`) en `idxDest`. -/
def esRemisionDerogada
    (aristas : List (String × String × String × String))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String) (estDest : EstadoUnidad) : Bool :=
  aristas.contains (nOrig.slug, idOrig, nDest.slug, idDest) &&
  unidadVigenteEn nOrig idxOrig idOrig &&
  unidadInactivaEn nDest idxDest idDest estDest

/-- Certifica una remisión (interna o externa) hacia subunidad(es) ausentes del conjunto real de
    subunidades activas del artículo destino dentro del ámbito jerárquico `ambito` (y, si
    `exigeDerogada = true`, presentes en el conjunto real de subunidades expresamente derogadas).
    Frontera de confianza: `activasDest`, `derogadasDest` y `ambito` son extraídos determinísticamente
    del texto literal JSONL por `scripts/auditar_remisiones_420.py`. -/
def esRemisionSubunidadRota
    (aristas : List (String × String × String × String × String × List Nat))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (ambito : String)
    (solicitadas : List Nat) (activasDest : List Nat)
    (derogadasDest : List Nat) (exigeDerogada : Bool) : Bool :=
  aristas.contains (nOrig.slug, idOrig, nDest.slug, idDest, ambito, solicitadas) &&
  unidadVigenteEn nOrig idxOrig idOrig &&
  unidadVigenteEn nDest idxDest idDest &&
  !(solicitadas.isEmpty) &&
  solicitadas.all (fun s => !(activasDest.contains s)) &&
  (!exigeDerogada || solicitadas.all (fun s => derogadasDest.contains s))

/-- Certifica una remisión relativa hacia atrás (`artículo anterior/precedente`) desfasada por
    inserción de uno o más artículos entre el referente histórico (`idxHist`) y el origen (`idxOrig`):
    1) arista registrada en `aristas`,
    2) origen, adyacente real y referente histórico todos `vigente` en `n`,
    3) adyacencia exacta `idxAdj + 1 = idxOrig` con desplazamiento estricto `idxHist < idxAdj`, y
    4) ancla temática ausente en el adyacente real y presente en el referente histórico.
    Frontera de confianza: `anclaEnAdj` y `anclaEnHist` se evalúan determinísticamente sobre el texto
    literal JSONL en `scripts/auditar_remisiones_420.py`. -/
def esRelativaDesfasada
    (aristas : List (String × String × String × String))
    (n : Norma) (idxOrig : Nat) (idOrig : String)
    (idxAdj : Nat) (idAdj : String)
    (idxHist : Nat) (idHist : String)
    (anclaEnAdj : Bool) (anclaEnHist : Bool) : Bool :=
  aristas.contains (n.slug, idOrig, idAdj, idHist) &&
  unidadVigenteEn n idxOrig idOrig &&
  unidadVigenteEn n idxAdj idAdj &&
  unidadVigenteEn n idxHist idHist &&
  decide (idxAdj + 1 = idxOrig) &&
  decide (idxHist < idxAdj) &&
  !anclaEnAdj && anclaEnHist

/-- Resumen certificado de los hallazgos de Fase 4A (remisiones 420/420). -/
structure ResumenFase4A where
  intInexistente      : Nat
  intDerogado         : Nat
  intSubunidadHueco   : Nat
  relDesfasada        : Nat
  extRotaODerogada    : Nat
  totalNuevosRM       : Nat
  previosCertificados : Nat
  totalAcumulado      : Nat
  deriving Repr, DecidableEq

/-- Lema de corrección: si `unidadAusenteEn n idBuscado = true`, ninguna unidad de `n` tiene `u.id = idBuscado`. -/
theorem unidadAusenteEn_sound (n : Norma) (idBuscado : String)
    (h : unidadAusenteEn n idBuscado = true) : ∀ u ∈ n.unidades, u.id ≠ idBuscado := by
  intro u hu heq
  unfold unidadAusenteEn at h
  have hall := List.all_eq_true.mp h u hu
  simp [heq] at hall

/-- Lema de corrección: si `esRemisionInexistente` es verdadero, `idDest` no pertenece a ninguna unidad de `nDest`. -/
theorem esRemisionInexistente_sound
    (aristas : List (String × String × String × String))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idDest : String)
    (h : esRemisionInexistente aristas nOrig idxOrig idOrig nDest idDest = true) :
    ∀ u ∈ nDest.unidades, u.id ≠ idDest := by
  unfold esRemisionInexistente at h
  simp only [Bool.and_eq_true] at h
  exact unidadAusenteEn_sound nDest idDest h.2

/-- Lema de corrección: si `esRemisionSubunidadRota` es verdadero, ninguna subunidad solicitada figura en `activasDest`. -/
theorem esRemisionSubunidadRota_sound
    (aristas : List (String × String × String × String × String × List Nat))
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (ambito : String)
    (solicitadas : List Nat) (activasDest : List Nat)
    (derogadasDest : List Nat) (exigeDerogada : Bool)
    (h : esRemisionSubunidadRota aristas nOrig idxOrig idOrig nDest idxDest idDest ambito solicitadas activasDest derogadasDest exigeDerogada = true) :
    ∀ s ∈ solicitadas, activasDest.contains s = false := by
  intro s hs
  unfold esRemisionSubunidadRota at h
  simp only [Bool.and_eq_true] at h
  have hall := List.all_eq_true.mp h.1.2 s hs
  simpa [Bool.not_eq_true'] using hall

/-- Lema de corrección: si `esRelativaDesfasada` es verdadero, el referente histórico difiere estrictamente del adyacente inmediato. -/
theorem esRelativaDesfasada_desplaza
    (aristas : List (String × String × String × String))
    (n : Norma) (idxOrig : Nat) (idOrig : String)
    (idxAdj : Nat) (idAdj : String)
    (idxHist : Nat) (idHist : String)
    (anclaEnAdj : Bool) (anclaEnHist : Bool)
    (h : esRelativaDesfasada aristas n idxOrig idOrig idxAdj idAdj idxHist idHist anclaEnAdj anclaEnHist = true) :
    idxHist < idxAdj ∧ idxAdj + 1 = idxOrig ∧ idxHist ≠ idxAdj := by
  unfold esRelativaDesfasada at h
  simp only [Bool.and_eq_true] at h
  have hlt : idxHist < idxAdj := of_decide_eq_true h.1.1.2
  have hadj : idxAdj + 1 = idxOrig := of_decide_eq_true h.1.1.1.2
  exact ⟨hlt, hadj, Nat.ne_of_lt hlt⟩

end LeyesEc.Fase4
