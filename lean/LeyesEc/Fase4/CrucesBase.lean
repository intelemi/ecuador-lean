-- Generado por scripts/generar_lean_fase4_cruces.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Base

/-!
# LeyesEc.Fase4.CrucesBase — Predicados formales y lemas de corrección (Fase 4B)

## Frontera de confianza explícita Python + Z3 ↔ Kernel de Lean 4

1. **Verificado directamente en el kernel de Lean 4 (`decide +kernel`, sin pruebas incompletas ni axiomas adicionales):**
   - Existencia exacta, índice y estado `.vigente` de todas las unidades primarias y auxiliares
     implicadas en `IX01`–`IX02` directamente sobre `LeyesEc.Corpus.<shard>` (el tipo `Unidad` almacena
     `(id, estado)`, no el texto en prosa).
   - Carácter estrictamente inter-ley (`nA.slug ≠ nB.slug`) de cada par certificado.
   - Incompatibilidad deóntica de `IX01` sobre el supuesto familiar delimitado (`CasoExpulsionFamiliar`
     y `esContradiccionExpulsionFamiliar_sound`: `coipOrdenaExpulsion = true ∧ lomhProhibeExpulsion = true`).
   - Exclusión de recurso en catálogo cerrado y exclusión de unidad temporal en `IX02`
     (`esConflictoExclusividadYUnidadCOA_sound`).
   - Derivación de IDs, pares, claves y conteos por frente desde un único catálogo estructurado
     (`catalogoFase4B`), verificación de los 120 IDs y 67 pares inter-ley históricos previos
     (`noSolapaPrevios120`) y suma exacta `120 + 2 = 122`.

2. **Validado determinísticamente en Python (`-O`) + Z3 5.5.0 sobre `corpus/articulos/*.jsonl`:**
   - Barrido de señales sobre las 420 leyes (31.380 unidades, huella de artículos `huella_articulos_420`)
     con exigencia de trazabilidad bilateral.
   - Parseo exhaustivo en vivo del texto literal en prosa (incluyendo detección de cláusulas adicionales
     en `COA art. 219` y `art. 42`), verificación byte a byte de citas y pruebas de mutación en memoria.
   - Mutaciones y contramutaciones independientes en Z3 5.5.0 con fórmulas distintas de la base.
   - Filtrado jurídico conservador de 37 candidatos descartados (incluyendo 14 retiradas tras revisión).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Desglose auditable de los 120 errores certificados acumulados antes de Fase 4B (`97 + 23`). -/
def erroresPreviosDesglosePre4B : List (String × Nat) :=
  erroresPreviosDesgloseA1A6 ++ [("RM01-RM23", 23)]

/-- Suma derivada en kernel de los 120 errores previos certificados (Bloques 1–3F + Fase 4A). -/
def erroresCertificadosPreviosPre4B : Nat :=
  (erroresPreviosDesglosePre4B.map (fun p => p.2)).foldl (· + ·) 0

/-- Certifica que el desglose histórico acumulado pre-Fase 4B suma exactamente 120. -/
theorem previos_pre4b_suma_120 : erroresCertificadosPreviosPre4B = 120 := by
  decide

/-- Frentes temáticos de Fase 4B representados como tipo inductivo cerrado. -/
inductive FrenteFase4B where
  | f1CoipSectoriales
  | f2CogepCoaEspeciales
  | f3LosepCtRegimenes
  | f4DefinicionesSanciones
  deriving Repr, DecidableEq

/-- Operadores relacionales de umbral representados como tipo inductivo cerrado (sin cadenas inválidas). -/
inductive OpUmbral where
  | le
  | lt
  | ge
  | gt
  deriving Repr, DecidableEq

/-- Evaluación total y exhaustiva de un operador de umbral sobre naturales. -/
def evaluarOpUmbral : OpUmbral → Nat → Nat → Bool
  | .le, u, x => decide (x ≤ u)
  | .lt, u, x => decide (x < u)
  | .ge, u, x => decide (x ≥ u)
  | .gt, u, x => decide (x > u)

/-- Registro canónico de un hallazgo certificado en Fase 4B (fuente única para IDs, pares y conteos). -/
structure RegistroIX where
  id     : String
  frente : FrenteFase4B
  normaA : String
  artA   : String
  normaB : String
  artB   : String
  deriving Repr, DecidableEq

/-- Extrae el par inter-ley canónico de un `RegistroIX`. -/
def RegistroIX.par (r : RegistroIX) : String × String × String × String :=
  (r.normaA, r.artA, r.normaB, r.artB)

/-- Extrae la clave textual única derivada directamente de un `RegistroIX`. -/
def RegistroIX.clave (r : RegistroIX) : String :=
  r.normaA ++ ":" ++ r.artA ++ "|" ++ r.normaB ++ ":" ++ r.artB

/-- Supuesto fáctico-jurídico delimitado para evaluar la excepción familiar ante expulsión penal (`IX01`). -/
structure CasoExpulsionFamiliar where
  esExtranjeroCondenado      : Bool
  casadoConEcuatoriano       : Bool
  sinHijosEcuatorianos       : Bool
  sinProteccionInternacional : Bool
  delitoNoExcluidoArt61      : Bool
  sinConmocionInterna        : Bool
  mesesPreviosMatrimonio     : Nat
  deriving Repr, DecidableEq

/-- Bajo `COIP art. 61 num. 2`, la expulsión es obligatoria si no opera protección internacional,
    no existen hijos ecuatorianos y el matrimonio no alcanza `minMesesCoip` (24 meses = 2 años). -/
def coipOrdenaExpulsion (c : CasoExpulsionFamiliar) (minMesesCoip : Nat) : Bool :=
  c.esExtranjeroCondenado &&
  c.sinProteccionInternacional &&
  c.delitoNoExcluidoArt61 &&
  c.sinConmocionInterna &&
  c.sinHijosEcuatorianos &&
  !(c.casadoConEcuatoriano && evaluarOpUmbral .ge minMesesCoip c.mesesPreviosMatrimonio)

/-- Bajo `LOMH art. 147 inc. 2`, la expulsión está prohibida fuera de conmoción interna cuando existe
    matrimonio con persona ecuatoriana anterior al delito (`mesesPreviosMatrimonio > minMesesLomh`). -/
def lomhProhibeExpulsion (c : CasoExpulsionFamiliar) (minMesesLomh : Nat) : Bool :=
  c.esExtranjeroCondenado &&
  c.sinConmocionInterna &&
  ((!c.sinHijosEcuatorianos) ||
    (c.casadoConEcuatoriano &&
      (if minMesesLomh == 0 then evaluarOpUmbral .gt 0 c.mesesPreviosMatrimonio
       else evaluarOpUmbral .ge minMesesLomh c.mesesPreviosMatrimonio)))

/-- Certifica la contradicción deóntica de `IX01` vinculada directamente al corpus Lean 4. -/
def esContradiccionExpulsionFamiliar
    (catalogo : List RegistroIX)
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (c : CasoExpulsionFamiliar) (minMesesCoip minMesesLomh : Nat) : Bool :=
  (catalogo.map RegistroIX.par).contains (nA.slug, idA, nB.slug, idB) &&
  !(nA.slug == nB.slug) &&
  unidadVigenteEn nA idxA idA &&
  unidadVigenteEn nB idxB idB &&
  coipOrdenaExpulsion c minMesesCoip &&
  lomhProhibeExpulsion c minMesesLomh

/-- Lema de corrección: si `esContradiccionExpulsionFamiliar` es verdadero, dos leyes distintas imponen
    mandatos opuestos (`coipOrdenaExpulsion = true ∧ lomhProhibeExpulsion = true`) sobre el mismo caso `c`. -/
theorem esContradiccionExpulsionFamiliar_sound
    (catalogo : List RegistroIX)
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (c : CasoExpulsionFamiliar) (minMesesCoip minMesesLomh : Nat)
    (h : esContradiccionExpulsionFamiliar catalogo nA idxA idA nB idxB idB c minMesesCoip minMesesLomh = true) :
    nA.slug ≠ nB.slug ∧ coipOrdenaExpulsion c minMesesCoip = true ∧ lomhProhibeExpulsion c minMesesLomh = true := by
  unfold esContradiccionExpulsionFamiliar at h
  simp only [Bool.and_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne] at h
  exact ⟨h.1.1.1.1.2, h.1.2, h.2⟩

/-- Certifica el conflicto textual de exclusividad impugnatoria y tipado de términos (`IX02`),
    vinculando todas las unidades primarias y auxiliares de COA y LOPD en `LeyesEc.Corpus`. -/
def esConflictoExclusividadYUnidadCOA
    (catalogo : List RegistroIX)
    (nCOA : Norma) (idx219 : Nat) (id219 : String)
    (idx42 : Nat) (id42 : String)
    (idx158 : Nat) (id158 : String)
    (nLOPD : Norma) (idx138 : Nat) (id138 : String)
    (idx131 : Nat) (id131 : String)
    (idx137 : Nat) (id137 : String)
    (idxDD2 : Nat) (idDD2 : String)
    (exclusivaCOA : Bool)
    (permitidosCOA : List String) (recursoLOPD : String)
    (unidadesTerminoCOA : List String) (unidadResLOPD : String)
    (diasInterp valorRes : Nat) : Bool :=
  (catalogo.map RegistroIX.par).contains (nCOA.slug, id219, nLOPD.slug, id138) &&
  !(nCOA.slug == nLOPD.slug) &&
  unidadVigenteEn nCOA idx219 id219 &&
  unidadVigenteEn nCOA idx42 id42 &&
  unidadVigenteEn nCOA idx158 id158 &&
  unidadVigenteEn nLOPD idx138 id138 &&
  unidadVigenteEn nLOPD idx131 id131 &&
  unidadVigenteEn nLOPD idx137 id137 &&
  unidadVigenteEn nLOPD idxDD2 idDD2 &&
  exclusivaCOA &&
  !(permitidosCOA.isEmpty) && !(permitidosCOA.contains recursoLOPD) &&
  !(unidadesTerminoCOA.isEmpty) && !(unidadesTerminoCOA.contains unidadResLOPD) &&
  decide (diasInterp > 0) && decide (valorRes > 0)

/-- Lema de corrección: `esConflictoExclusividadYUnidadCOA` garantiza leyes distintas, exclusividad activa,
    recurso ausente del catálogo permitido y unidad resolutiva ausente de las unidades permitidas. -/
theorem esConflictoExclusividadYUnidadCOA_sound
    (catalogo : List RegistroIX)
    (nCOA : Norma) (idx219 : Nat) (id219 : String)
    (idx42 : Nat) (id42 : String)
    (idx158 : Nat) (id158 : String)
    (nLOPD : Norma) (idx138 : Nat) (id138 : String)
    (idx131 : Nat) (id131 : String)
    (idx137 : Nat) (id137 : String)
    (idxDD2 : Nat) (idDD2 : String)
    (exclusivaCOA : Bool)
    (permitidosCOA : List String) (recursoLOPD : String)
    (unidadesTerminoCOA : List String) (unidadResLOPD : String)
    (diasInterp valorRes : Nat)
    (h : esConflictoExclusividadYUnidadCOA catalogo nCOA idx219 id219 idx42 id42 idx158 id158
         nLOPD idx138 id138 idx131 id131 idx137 id137 idxDD2 idDD2
         exclusivaCOA permitidosCOA recursoLOPD unidadesTerminoCOA unidadResLOPD diasInterp valorRes = true) :
    nCOA.slug ≠ nLOPD.slug ∧
    (∀ r ∈ permitidosCOA, r ≠ recursoLOPD) ∧
    (∀ u ∈ unidadesTerminoCOA, u ≠ unidadResLOPD) := by
  unfold esConflictoExclusividadYUnidadCOA at h
  simp only [Bool.and_eq_true, Bool.not_eq_true', beq_eq_false_iff_ne] at h
  refine ⟨h.1.1.1.1.1.1.1.1.1.1.1.1.1.1.2, ?_, ?_⟩
  · intro r hr heq
    have hnc : permitidosCOA.contains recursoLOPD = false := h.1.1.1.1.2
    subst heq
    have hmem : permitidosCOA.contains r = true := List.elem_eq_true_of_mem hr
    rw [hmem] at hnc
    cases hnc
  · intro u hu heq
    have hnc : unidadesTerminoCOA.contains unidadResLOPD = false := h.1.1.2
    subst heq
    have hmem : unidadesTerminoCOA.contains u = true := List.elem_eq_true_of_mem hu
    rw [hmem] at hnc
    cases hnc

/-- Verifica que ningún par inter-ley de Fase 4B colisione (en orden directo o inverso) con los 120 previos. -/
def noSolapaPrevios120
    (pares4B : List (String × String × String × String))
    (paresPrev120 : List (String × String × String × String)) : Bool :=
  pares4B.all (fun p =>
    let (nA, aA, nB, aB) := p
    !(paresPrev120.contains (nA, aA, nB, aB)) &&
    !(paresPrev120.contains (nB, aB, nA, aA)))

/-- Resumen certificado de los hallazgos de Fase 4B derivado directamente desde `catalogoFase4B`. -/
structure ResumenFase4B where
  f1CoipSectoriales       : Nat
  f2CogepCoaEspeciales    : Nat
  f3LosepCtRegimenes      : Nat
  f4DefinicionesSanciones : Nat
  totalNuevosIX           : Nat
  previosCertificados     : Nat
  totalAcumulado          : Nat
  deriving Repr, DecidableEq

/-- Construye `ResumenFase4B` directamente filtrando el catálogo único `cat` (cero conteos manuales). -/
def construirResumenFase4B (cat : List RegistroIX) : ResumenFase4B := {
  f1CoipSectoriales       := (cat.filter (fun r => r.frente == .f1CoipSectoriales)).length,
  f2CogepCoaEspeciales    := (cat.filter (fun r => r.frente == .f2CogepCoaEspeciales)).length,
  f3LosepCtRegimenes      := (cat.filter (fun r => r.frente == .f3LosepCtRegimenes)).length,
  f4DefinicionesSanciones := (cat.filter (fun r => r.frente == .f4DefinicionesSanciones)).length,
  totalNuevosIX           := cat.length,
  previosCertificados     := erroresCertificadosPreviosPre4B,
  totalAcumulado          := erroresCertificadosPreviosPre4B + cat.length
}

end LeyesEc.Fase4
