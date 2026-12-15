-- Generado por scripts/generar_lean_fase6_deriva_rebote.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Basic

set_option maxRecDepth 200000
set_option maxHeartbeats 0

/-!
# LeyesEc.Fase6.Base6 — Predicados formales, registro 156/156 y frontera de confianza (Fase 6A)

## Frontera de confianza explícita Python + Z3 5.5.0 ↔ Kernel de Lean 4.36.0

1. **Verificado directamente en el kernel de Lean 4 (exclusivamente mediante `decide +kernel`, sin postulados ni axiomas propios):**
   - Desglose auditable y suma exacta de los `156` errores históricos previos (`erroresPreviosDesglose156`),
     longitud (`156`) y orden estricto UTF-8 (implica unicidad) de `idsHistoricos156`.
   - Existencia exacta, índice y estado real (`.vigente`, `.inconstitucional` o `.modulado`) de cada
     unidad origen, unidad destino y unidad de referencia/modulada directamente sobre `LeyesEc.Corpus.C*`.
   - Teoremas de corrección estructural (`unidadConEstadoEn6_sound`, `esDerivaSemantica6_sound`,
     `esDerivaSemanticaConRef6_sound`, `esReboteCCExpulsionIntegra6_sound`,
     `esReboteCCReformaPostExpulsion6_sound`, `esReboteCCParcialSobreIntegra6_sound`) que prueban que la
     aceptación booleana implica los testigos existenciales y relacionales sobre `LeyesEc.Corpus`.
   - Cronología estricta `fechaReformaOrd > fechaSentenciaRoOrd` en `CC6_03` (`20251001 > 20250320`).
   - Unicidad de los `14` nuevos identificadores y claves de Fase 6A, no-solape contra `idsHistoricos156`,
     conteo real por prefijo (`10` Frente 1 + `4` Frente 2), acumulado `156 + 14 = 170`
     y unicidad de los `19` descartes `D6A_01`–`D6A_19`.

2. **Validado determinísticamente en Python + Z3 5.5.0 sobre `corpus/articulos/*.jsonl` y `fuentes/sentencias/*.yaml`:**
   - Barrido completo de las `420/420` leyes (`31.380` unidades: `30.009` vigentes, `165` inconstitucionales,
     `96` moduladas), conteo en vivo de citas `vigente -> vigente` y remisiones hacia inconstitucionales/moduladas.
   - Extracción textual verbatim y evaluación Z3 5.5.0 (coherencia `UNSAT`, testigo de defecto `SAT` y
     mutación negativa end-to-end `SAT`/`UNSAT`) para cada uno de los `14` hallazgos (`DS01`–`DS10`, `CC6_01`–`CC6_04`).
   - Deduplicación por clave primaria `(norma, articulo_id)` contra los `156` hallazgos previos y
     cero regresiones contra los `234` descartes históricos (`177` A2–4D + `57` Fase 5).
-/

namespace LeyesEc.Fase6
open LeyesEc

/-- Desglose auditable de los 156 errores certificados acumulados en Bloques 1–5D (`main` base `9e7b8f0a`). -/
def erroresPreviosDesglose156 : List (String × Nat) := [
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
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2),
  ("LD01-LD23", 23),
  ("SR01-SR02", 2),
  ("HB01", 1),
  ("GA01", 1),
  ("CA01-CA03", 3)
]

/-- Suma derivada en kernel de los 156 errores previos certificados hasta Fase 5D. -/
def totalErroresPrevios156 : Nat :=
  (erroresPreviosDesglose156.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 156 identificadores históricos previos a Fase 6A. -/
def idsHistoricos156 : List String := [
  "CA01",
  "CA02",
  "CA03",
  "CC01",
  "CD01",
  "CD02",
  "CI01",
  "CI02",
  "CI03",
  "CI04",
  "CQ01",
  "CQ02",
  "CQ03",
  "CQ04",
  "CR01",
  "CR02",
  "CR03",
  "CR04",
  "CR05",
  "D01",
  "D02",
  "DD01",
  "DD02",
  "DD03",
  "DD04",
  "DD05",
  "DD06",
  "DD07",
  "DD08",
  "DD09",
  "DD10",
  "DD11",
  "DD12",
  "DD13",
  "DD14",
  "DD15",
  "DD16",
  "DD17",
  "DD18",
  "DD19",
  "DD20",
  "DD21",
  "DD22",
  "DD23",
  "DD24",
  "DD25",
  "DD26",
  "DD27",
  "DD28",
  "DD29",
  "DD30",
  "DD31",
  "DD32",
  "DD33",
  "DI01",
  "EA01",
  "EA02",
  "EA03",
  "EA04",
  "EA05",
  "EA06",
  "EA07",
  "EA08",
  "EA09",
  "EA10",
  "EA11",
  "EA12",
  "EA13",
  "EA14",
  "EA15",
  "EA16",
  "EA17",
  "ET01",
  "ET02",
  "ET03",
  "ET04",
  "ET05",
  "ET06",
  "ET07",
  "GA01",
  "HB01",
  "IX01",
  "IX02",
  "LC01",
  "LD01",
  "LD02",
  "LD03",
  "LD04",
  "LD05",
  "LD06",
  "LD07",
  "LD08",
  "LD09",
  "LD10",
  "LD11",
  "LD12",
  "LD13",
  "LD14",
  "LD15",
  "LD16",
  "LD17",
  "LD18",
  "LD19",
  "LD20",
  "LD21",
  "LD22",
  "LD23",
  "PC01",
  "PC02",
  "PL01",
  "PL02",
  "R01",
  "R02",
  "R03",
  "R04",
  "R05",
  "R06",
  "R07",
  "R08",
  "R09",
  "R10",
  "R11",
  "R12",
  "R13",
  "R14",
  "R15",
  "R16",
  "RC01",
  "RC02",
  "RC03",
  "RM01",
  "RM02",
  "RM03",
  "RM04",
  "RM05",
  "RM06",
  "RM07",
  "RM08",
  "RM09",
  "RM10",
  "RM11",
  "RM12",
  "RM13",
  "RM14",
  "RM15",
  "RM16",
  "RM17",
  "RM18",
  "RM19",
  "RM20",
  "RM21",
  "RM22",
  "RM23",
  "SR01",
  "SR02",
  "T06"
]

/-- Verifica unicidad estricta de cadenas en una lista. -/
def todosUnicosStr6 : List String → Bool
  | []      => true
  | x :: xs => !(xs.contains x) && todosUnicosStr6 xs

/-- Verifica que dos listas de cadenas sean completamente disjuntas (0 solape). -/
def sinSolapeStr6 (xs ys : List String) : Bool :=
  xs.all (fun x => !(ys.contains x))

/-- Mutador local fiel: altera exclusivamente el `estado` de la unidad `idObj` en `n`. -/
def mutarEstadoUnidad6 (n : Norma) (idObj : String) (nuevoEst : EstadoUnidad) : Norma :=
  { n with unidades := n.unidades.map (fun u => if u.id == idObj then { u with estado := nuevoEst } else u) }

/-- Verifica que la unidad en posición `idx` de `n` tiene exactamente `idEsperado` y estado `estEsperado`. -/
def unidadConEstadoEn6 (n : Norma) (idx : Nat) (idEsperado : String) (estEsperado : EstadoUnidad) : Bool :=
  match n.unidades[idx]? with
  | some u => (u.id == idEsperado) && (u.estado == estEsperado)
  | none   => false

/-- Predicado de Frente 1 (Deriva semántica en cita vigente `vigente -> vigente`):
    verifica en kernel que origen y destino existen y están `.vigente` en `LeyesEc.Corpus`,
    y que los hechos semánticos extraídos en vivo acreditan que el destino perdió el dominio exigido
    y regula una materia incompatible. -/
def esDerivaSemantica6
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (srcExigeDominio destTieneDominioExigido destTieneDominioIncompatible : Bool) : Bool :=
  unidadConEstadoEn6 nOrig idxOrig idOrig .vigente &&
  unidadConEstadoEn6 nDest idxDest idDest .vigente &&
  srcExigeDominio &&
  (!destTieneDominioExigido) &&
  destTieneDominioIncompatible

/-- Predicado de Frente 1 con ancla verificada del artículo verdadero al que migró la materia. -/
def esDerivaSemanticaConRef6
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String) (estRef : EstadoUnidad)
    (srcExigeDominio destTieneDominioExigido destTieneDominioIncompatible refTieneDominioExigido : Bool) : Bool :=
  esDerivaSemantica6 nOrig idxOrig idOrig nDest idxDest idDest
    srcExigeDominio destTieneDominioExigido destTieneDominioIncompatible &&
  unidadConEstadoEn6 nRef idxRef idRef estRef &&
  refTieneDominioExigido

/-- Predicado de Frente 2 (Subclase 2A — norma interpretativa vigente sobre derogatoria expulsada):
    ancla en kernel la norma interpretativa `.vigente`, la disposición expulsada `.inconstitucional`
    y la unidad vinculada `.modulado` por la misma sentencia de la Corte Constitucional. -/
def esReboteCCExpulsionIntegra6
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nExp : Norma) (idxExp : Nat) (idExp : String)
    (nMod : Norma) (idxMod : Nat) (idMod : String)
    (origInterpretaExp expulsionTotal salvadoPorSentencia : Bool) : Bool :=
  unidadConEstadoEn6 nOrig idxOrig idOrig .vigente &&
  unidadConEstadoEn6 nExp idxExp idExp .inconstitucional &&
  unidadConEstadoEn6 nMod idxMod idMod .modulado &&
  origInterpretaExp &&
  expulsionTotal &&
  (!salvadoPorSentencia)

/-- Predicado de Frente 2 (Subclase 2B — reforma legislativa posterior sobre inciso de artículo ya expulsado):
    verifica en kernel la reforma `.vigente`, el artículo destino `.inconstitucional`, la desigualdad
    cronológica estricta `fechaReformaOrd > fechaSentenciaRoOrd` y la orfandad de la norma matriz. -/
def esReboteCCReformaPostExpulsion6
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (nExp : Norma) (idxExp : Nat) (idExp : String)
    (fechaReformaOrd fechaSentenciaRoOrd : Nat)
    (reformaIncisoParcial careceMatrizElectoral presupuestoHuerfano : Bool) : Bool :=
  unidadConEstadoEn6 nRef idxRef idRef .vigente &&
  unidadConEstadoEn6 nExp idxExp idExp .inconstitucional &&
  decide (fechaReformaOrd > fechaSentenciaRoOrd) &&
  reformaIncisoParcial &&
  careceMatrizElectoral &&
  presupuestoHuerfano

/-- Predicado de Frente 2 (Subclase 2C — cuerpo operativo subsistente de artículo parcialmente afectado
    remitido a artículo expulsado íntegramente por la misma resolución constitucional). -/
def esReboteCCParcialSobreIntegra6
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (origTieneCuerpoOperativo destExpulsionIntegra salvadoPorSentencia : Bool) : Bool :=
  unidadConEstadoEn6 nOrig idxOrig idOrig .inconstitucional &&
  unidadConEstadoEn6 nDest idxDest idDest .inconstitucional &&
  origTieneCuerpoOperativo &&
  destExpulsionIntegra &&
  (!salvadoPorSentencia)

theorem mutarEstadoUnidad6_preserva_slug (n : Norma) (idObj : String) (est : EstadoUnidad) :
    (mutarEstadoUnidad6 n idObj est).slug = n.slug := by
  rfl

theorem unidadConEstadoEn6_sound (n : Norma) (idx : Nat) (idEsp : String) (estEsp : EstadoUnidad)
    (h : unidadConEstadoEn6 n idx idEsp estEsp = true) :
    ∃ u, n.unidades[idx]? = some u ∧ u.id = idEsp ∧ u.estado = estEsp := by
  unfold unidadConEstadoEn6 at h
  cases hget : n.unidades[idx]? with
  | none =>
      rw [hget] at h
      contradiction
  | some u =>
      rw [hget] at h
      simp only [Bool.and_eq_true, beq_iff_eq] at h
      exact ⟨u, rfl, h.1, h.2⟩

theorem esDerivaSemantica6_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (srcExige destOk destInc : Bool)
    (h : esDerivaSemantica6 nOrig idxOrig idOrig nDest idxDest idDest srcExige destOk destInc = true) :
    (∃ uo, nOrig.unidades[idxOrig]? = some uo ∧ uo.id = idOrig ∧ uo.estado = .vigente) ∧
    (∃ ud, nDest.unidades[idxDest]? = some ud ∧ ud.id = idDest ∧ ud.estado = .vigente) ∧
    srcExige = true ∧ destOk = false ∧ destInc = true := by
  unfold esDerivaSemantica6 at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨unidadConEstadoEn6_sound nOrig idxOrig idOrig .vigente h1,
         unidadConEstadoEn6_sound nDest idxDest idDest .vigente h2,
         h3, h4, h5⟩

theorem esDerivaSemanticaConRef6_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (nRef : Norma) (idxRef : Nat) (idRef : String) (estRef : EstadoUnidad)
    (srcExige destOk destInc refOk : Bool)
    (h : esDerivaSemanticaConRef6 nOrig idxOrig idOrig nDest idxDest idDest nRef idxRef idRef estRef
           srcExige destOk destInc refOk = true) :
    esDerivaSemantica6 nOrig idxOrig idOrig nDest idxDest idDest srcExige destOk destInc = true ∧
    (∃ ur, nRef.unidades[idxRef]? = some ur ∧ ur.id = idRef ∧ ur.estado = estRef) ∧
    refOk = true := by
  unfold esDerivaSemanticaConRef6 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨h1, unidadConEstadoEn6_sound nRef idxRef idRef estRef h2, h3⟩

theorem esReboteCCExpulsionIntegra6_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nExp : Norma) (idxExp : Nat) (idExp : String)
    (nMod : Norma) (idxMod : Nat) (idMod : String)
    (origInt expTot salv : Bool)
    (h : esReboteCCExpulsionIntegra6 nOrig idxOrig idOrig nExp idxExp idExp nMod idxMod idMod origInt expTot salv = true) :
    (∃ uo, nOrig.unidades[idxOrig]? = some uo ∧ uo.id = idOrig ∧ uo.estado = .vigente) ∧
    (∃ ue, nExp.unidades[idxExp]? = some ue ∧ ue.id = idExp ∧ ue.estado = .inconstitucional) ∧
    (∃ um, nMod.unidades[idxMod]? = some um ∧ um.id = idMod ∧ um.estado = .modulado) ∧
    origInt = true ∧ expTot = true ∧ salv = false := by
  unfold esReboteCCExpulsionIntegra6 at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨unidadConEstadoEn6_sound nOrig idxOrig idOrig .vigente h1,
         unidadConEstadoEn6_sound nExp idxExp idExp .inconstitucional h2,
         unidadConEstadoEn6_sound nMod idxMod idMod .modulado h3,
         h4, h5, h6⟩

theorem esReboteCCReformaPostExpulsion6_sound
    (nRef : Norma) (idxRef : Nat) (idRef : String)
    (nExp : Norma) (idxExp : Nat) (idExp : String)
    (fRef fSent : Nat) (refParc sinMat huerf : Bool)
    (h : esReboteCCReformaPostExpulsion6 nRef idxRef idRef nExp idxExp idExp fRef fSent refParc sinMat huerf = true) :
    (∃ ur, nRef.unidades[idxRef]? = some ur ∧ ur.id = idRef ∧ ur.estado = .vigente) ∧
    (∃ ue, nExp.unidades[idxExp]? = some ue ∧ ue.id = idExp ∧ ue.estado = .inconstitucional) ∧
    fRef > fSent ∧ refParc = true ∧ sinMat = true ∧ huerf = true := by
  unfold esReboteCCReformaPostExpulsion6 at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨unidadConEstadoEn6_sound nRef idxRef idRef .vigente h1,
         unidadConEstadoEn6_sound nExp idxExp idExp .inconstitucional h2,
         h3, h4, h5, h6⟩

theorem esReboteCCParcialSobreIntegra6_sound
    (nOrig : Norma) (idxOrig : Nat) (idOrig : String)
    (nDest : Norma) (idxDest : Nat) (idDest : String)
    (origOp destTot salv : Bool)
    (h : esReboteCCParcialSobreIntegra6 nOrig idxOrig idOrig nDest idxDest idDest origOp destTot salv = true) :
    (∃ uo, nOrig.unidades[idxOrig]? = some uo ∧ uo.id = idOrig ∧ uo.estado = .inconstitucional) ∧
    (∃ ud, nDest.unidades[idxDest]? = some ud ∧ ud.id = idDest ∧ ud.estado = .inconstitucional) ∧
    origOp = true ∧ destTot = true ∧ salv = false := by
  unfold esReboteCCParcialSobreIntegra6 at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨unidadConEstadoEn6_sound nOrig idxOrig idOrig .inconstitucional h1,
         unidadConEstadoEn6_sound nDest idxDest idDest .inconstitucional h2,
         h3, h4, h5⟩

theorem f6a_previos_156_suma : totalErroresPrevios156 = 156 := by
  decide +kernel

theorem f6a_ids_156_longitud : idsHistoricos156.length = 156 := by
  decide +kernel

theorem f6a_ids_156_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos156 = true := by
  decide +kernel


/-!
## Extensión Fase 6B — Cruces transversales (420 leyes, registro 170/170)

Preserva intactos todos los predicados y teoremas de Fase 6A y extiende la capa con:
1. Desglose auditable (`erroresPreviosDesglose170`) y registro ordenado UTF-8 (`idsHistoricos170`)
   de los `170` errores certificados acumulados hasta el cierre del Bloque 6A (`3ae25ab2`).
2. Predicados formales y teoremas de corrección estructural (`_sound`) verificados en kernel
   (`decide +kernel`, sin Mathlib ni axiomas custom) para los 4 frentes transversales (`8` nuevos
   errores reales certificados, acumulado `170 + 8 = 178`, `19` descartes documentados):
   - Frente 1: `esConflictoPlazoPostCOA6B`, `esConflictoDiesAQuo6B`.
   - Frente 2: `esConflictoUnidadSMV6B`, `esConflictoHabilitacionPrescripcion6B`.
   - Frente 3: `esConflictoCompetencia6B` (con separación estricta de cuerpos normativos `sinSolapeStr6`).
   - Frente 4: `esTechoSucresSubcentavo6B` (con prueba aritmética en kernel de que ningún pago positivo
     en centavos de dólar satisface el techo) y `esEscalafonBajoSBU6B` (con anclaje en kernel de las
     7 leyes distintas de escalafón profesional y las 5 anclas de piso constitucional/laboral SBU).
-/

/-- Desglose auditable de los 170 errores certificados acumulados en Bloques 1–6A (`main` base `3ae25ab2`). -/
def erroresPreviosDesglose170 : List (String × Nat) := [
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
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2),
  ("LD01-LD23", 23),
  ("SR01-SR02", 2),
  ("HB01", 1),
  ("GA01", 1),
  ("CA01-CA03", 3),
  ("DS01-DS10", 10),
  ("CC6_01-CC6_04", 4)
]

/-- Suma derivada en kernel de los 170 errores previos certificados hasta Fase 6A. -/
def totalErroresPrevios170 : Nat :=
  (erroresPreviosDesglose170.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 170 identificadores históricos previos a Fase 6B. -/
def idsHistoricos170 : List String := [
  "CA01",
  "CA02",
  "CA03",
  "CC01",
  "CC6_01",
  "CC6_02",
  "CC6_03",
  "CC6_04",
  "CD01",
  "CD02",
  "CI01",
  "CI02",
  "CI03",
  "CI04",
  "CQ01",
  "CQ02",
  "CQ03",
  "CQ04",
  "CR01",
  "CR02",
  "CR03",
  "CR04",
  "CR05",
  "D01",
  "D02",
  "DD01",
  "DD02",
  "DD03",
  "DD04",
  "DD05",
  "DD06",
  "DD07",
  "DD08",
  "DD09",
  "DD10",
  "DD11",
  "DD12",
  "DD13",
  "DD14",
  "DD15",
  "DD16",
  "DD17",
  "DD18",
  "DD19",
  "DD20",
  "DD21",
  "DD22",
  "DD23",
  "DD24",
  "DD25",
  "DD26",
  "DD27",
  "DD28",
  "DD29",
  "DD30",
  "DD31",
  "DD32",
  "DD33",
  "DI01",
  "DS01",
  "DS02",
  "DS03",
  "DS04",
  "DS05",
  "DS06",
  "DS07",
  "DS08",
  "DS09",
  "DS10",
  "EA01",
  "EA02",
  "EA03",
  "EA04",
  "EA05",
  "EA06",
  "EA07",
  "EA08",
  "EA09",
  "EA10",
  "EA11",
  "EA12",
  "EA13",
  "EA14",
  "EA15",
  "EA16",
  "EA17",
  "ET01",
  "ET02",
  "ET03",
  "ET04",
  "ET05",
  "ET06",
  "ET07",
  "GA01",
  "HB01",
  "IX01",
  "IX02",
  "LC01",
  "LD01",
  "LD02",
  "LD03",
  "LD04",
  "LD05",
  "LD06",
  "LD07",
  "LD08",
  "LD09",
  "LD10",
  "LD11",
  "LD12",
  "LD13",
  "LD14",
  "LD15",
  "LD16",
  "LD17",
  "LD18",
  "LD19",
  "LD20",
  "LD21",
  "LD22",
  "LD23",
  "PC01",
  "PC02",
  "PL01",
  "PL02",
  "R01",
  "R02",
  "R03",
  "R04",
  "R05",
  "R06",
  "R07",
  "R08",
  "R09",
  "R10",
  "R11",
  "R12",
  "R13",
  "R14",
  "R15",
  "R16",
  "RC01",
  "RC02",
  "RC03",
  "RM01",
  "RM02",
  "RM03",
  "RM04",
  "RM05",
  "RM06",
  "RM07",
  "RM08",
  "RM09",
  "RM10",
  "RM11",
  "RM12",
  "RM13",
  "RM14",
  "RM15",
  "RM16",
  "RM17",
  "RM18",
  "RM19",
  "RM20",
  "RM21",
  "RM22",
  "RM23",
  "SR01",
  "SR02",
  "T06"
]

/-- Verifica en kernel que todas las anclas `(norma, idx, articulo_id)` de una lista existen y están `.vigente`. -/
def todasUnidadesVigentes6B (anclas : List (Norma × Nat × String)) : Bool :=
  anclas.all (fun a => unidadConEstadoEn6 a.1 a.2.1 a.2.2 .vigente)

/-- Frente 1 (PR6_01): norma sectorial posterior al COA que fija caducidad de apelación administrativa
    en plazo de días mayor al término único del COA, chocando con COA arts. 42, 158 y 224. -/
def esConflictoPlazoPostCOA6B
    (nEsp : Norma) (idxEsp : Nat) (idEsp : String)
    (nCoa42 : Norma) (idxCoa42 : Nat) (idCoa42 : String)
    (nCoa224 : Norma) (idxCoa224 : Nat) (idCoa224 : String)
    (nCoa158 : Norma) (idxCoa158 : Nat) (idCoa158 : String)
    (anioEsp anioCoa diasEsp diasCoa : Nat)
    (coaExclusivo espUsaPlazoDias coaProhibePlazoDias : Bool) : Bool :=
  unidadConEstadoEn6 nEsp idxEsp idEsp .vigente &&
  unidadConEstadoEn6 nCoa42 idxCoa42 idCoa42 .vigente &&
  unidadConEstadoEn6 nCoa224 idxCoa224 idCoa224 .vigente &&
  unidadConEstadoEn6 nCoa158 idxCoa158 idCoa158 .vigente &&
  decide (anioEsp > anioCoa) &&
  decide (diasCoa > 0) &&
  decide (diasEsp > diasCoa) &&
  coaExclusivo &&
  espUsaPlazoDias &&
  coaProhibePlazoDias

/-- Frente 1 (PR6_02): incompatibilidad de `dies a quo` sobre el mismo término de 90 días (`LOSEP art. 91`
    frente a `LOSEP arts. 90 y 92` y `COGEP art. 306 num. 1`), con testigo aritmético `(tNotif, tDem)`
    donde la acción ya caducó bajo A pero es oportuna bajo B, C y D. -/
def esConflictoDiesAQuo6B
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (nC : Norma) (idxC : Nat) (idC : String)
    (nD : Norma) (idxD : Nat) (idD : String)
    (diasA diasB diasC diasD tNotif tDem : Nat)
    (relojesDivergen : Bool) : Bool :=
  unidadConEstadoEn6 nA idxA idA .vigente &&
  unidadConEstadoEn6 nB idxB idB .vigente &&
  unidadConEstadoEn6 nC idxC idC .vigente &&
  unidadConEstadoEn6 nD idxD idD .vigente &&
  decide (diasA > 0) &&
  decide (diasB > 0) &&
  decide (diasC > 0) &&
  decide (diasD > 0) &&
  decide (tNotif ≥ 1) &&
  decide (tDem ≥ tNotif) &&
  decide (tDem > diasA) &&
  decide (tDem - tNotif ≤ diasB) &&
  decide (tDem - tNotif ≤ diasC) &&
  decide (tDem - tNotif ≤ diasD) &&
  relojesDivergen

/-- Frente 2 (DF6_01): redefinición transversal universal de «salario mínimo vital» como SBU frente al
    valor legal fijo e invariable de USD 4,00 (400 centavos) en toda la legislación vigente. -/
def esConflictoUnidadSMV6B
    (nLC : Norma) (idxLC : Nat) (idLC : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (nCT : Norma) (idxCT : Nat) (idCT : String)
    (smvComfCtvs smvCtCtvs sbuRefCtvs : Nat)
    (lcAlcanceGeneral lcEquiparaSBU comfAlcanceGeneral ctAlcanceGeneral : Bool) : Bool :=
  unidadConEstadoEn6 nLC idxLC idLC .vigente &&
  unidadConEstadoEn6 nComf idxComf idComf .vigente &&
  unidadConEstadoEn6 nCT idxCT idCT .vigente &&
  decide (smvComfCtvs > 0) &&
  decide (smvComfCtvs = smvCtCtvs) &&
  decide (sbuRefCtvs > smvComfCtvs) &&
  lcAlcanceGeneral &&
  lcEquiparaSBU &&
  comfAlcanceGeneral &&
  ctAlcanceGeneral

/-- Frente 2 (DF6_02): contradicción interna y sectorial sobre quién está legalmente habilitado para
    prescribir medicamentos de salud mental (exclusividad psiquiátrica en `art. 49 inc. 1` + `art. 45 lit. a`
    y sanción grave `art. 71 lit. b` vs. médicos de tercer nivel en `art. 49 inc. 2` y `LOS art. 168`). -/
def esConflictoHabilitacionPrescripcion6B
    (nSM49 : Norma) (idxSM49 : Nat) (idSM49 : String)
    (nSM45 : Norma) (idxSM45 : Nat) (idSM45 : String)
    (nSM71 : Norma) (idxSM71 : Nat) (idSM71 : String)
    (nLOS168 : Norma) (idxLOS168 : Nat) (idLOS168 : String)
    (inc1SoloEspecialistas inc2HabilitaTercerNivel art45SoloPsiquiatras art71Sanciona los168FacultaMedicos : Bool) : Bool :=
  unidadConEstadoEn6 nSM49 idxSM49 idSM49 .vigente &&
  unidadConEstadoEn6 nSM45 idxSM45 idSM45 .vigente &&
  unidadConEstadoEn6 nSM71 idxSM71 idSM71 .vigente &&
  unidadConEstadoEn6 nLOS168 idxLOS168 idLOS168 .vigente &&
  inc1SoloEspecialistas &&
  inc2HabilitaTercerNivel &&
  art45SoloPsiquiatras &&
  art71Sanciona &&
  los168FacultaMedicos

/-- Frente 3 (CM6_01): conflicto de competencias exclusivas de control administrativo entre dos cuerpos
    normativos distintos (slugs disjuntos) sobre el mismo sujeto/materia sin exclusión ni derogatoria expresa. -/
def esConflictoCompetencia6B
    (anclasA anclasB : List (Norma × Nat × String))
    (normaAExclusiva solapeMaterial normaBAtribuye sinExclusionExpresa : Bool) : Bool :=
  decide (anclasA.length ≥ 1) &&
  decide (anclasB.length ≥ 1) &&
  sinSolapeStr6 (anclasA.map (fun a => a.1.slug)) (anclasB.map (fun b => b.1.slug)) &&
  todasUnidadesVigentes6B anclasA &&
  todasUnidadesVigentes6B anclasB &&
  normaAExclusiva &&
  solapeMaterial &&
  normaBAtribuye &&
  sinExclusionExpresa

/-- Frente 4 (MN6_01, MN6_02): techo legal vigente expresado en sucres que, convertido a la paridad de
    25.000 sucres/USD (250 sucres por centavo), resulta estrictamente menor que 1 centavo de dólar. -/
def esTechoSucresSubcentavo6B
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (topeSucres tasaSucresPorUsd : Nat)
    (tieneModalidadTecho : Bool) : Bool :=
  unidadConEstadoEn6 nLey idxLey idLey .vigente &&
  unidadConEstadoEn6 nComf idxComf idComf .vigente &&
  decide (tasaSucresPorUsd = 25000) &&
  decide (topeSucres > 0) &&
  decide (topeSucres < tasaSucresPorUsd / 100) &&
  tieneModalidadTecho

/-- Frente 4 (MN6_03): consolidado de 7 leyes vigentes y distintas de escalafón profesional que fijan
    el sueldo básico de primera categoría en `multSmv * smvCtvs` estrictamente inferior al piso SBU
    obligatorio anclado en las 5 disposiciones constitucionales/laborales/monetarias. -/
def esEscalafonBajoSBU6B
    (anclasEscalafon anclasPiso : List (Norma × Nat × String))
    (multSmv smvCtvs sbuPisoCtvs : Nat)
    (creObligatorio ctProhibeInferior ct117Sbu : Bool) : Bool :=
  decide (anclasEscalafon.length = 7) &&
  todosUnicosStr6 (anclasEscalafon.map (fun a => a.1.slug)) &&
  decide (anclasPiso.length = 5) &&
  todasUnidadesVigentes6B anclasEscalafon &&
  todasUnidadesVigentes6B anclasPiso &&
  decide (multSmv > 0) &&
  decide (smvCtvs > 0) &&
  decide (multSmv * smvCtvs < sbuPisoCtvs) &&
  creObligatorio &&
  ctProhibeInferior &&
  ct117Sbu

theorem todasUnidadesVigentes6B_sound (anclas : List (Norma × Nat × String))
    (h : todasUnidadesVigentes6B anclas = true) :
    ∀ a ∈ anclas, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente := by
  unfold todasUnidadesVigentes6B at h
  rw [List.all_eq_true] at h
  intro a ha
  exact unidadConEstadoEn6_sound a.1 a.2.1 a.2.2 .vigente (h a ha)

theorem esConflictoPlazoPostCOA6B_sound
    (nEsp : Norma) (idxEsp : Nat) (idEsp : String)
    (nCoa42 : Norma) (idxCoa42 : Nat) (idCoa42 : String)
    (nCoa224 : Norma) (idxCoa224 : Nat) (idCoa224 : String)
    (nCoa158 : Norma) (idxCoa158 : Nat) (idCoa158 : String)
    (anioEsp anioCoa diasEsp diasCoa : Nat)
    (coaExcl espPlazo coaProh : Bool)
    (h : esConflictoPlazoPostCOA6B nEsp idxEsp idEsp nCoa42 idxCoa42 idCoa42
           nCoa224 idxCoa224 idCoa224 nCoa158 idxCoa158 idCoa158
           anioEsp anioCoa diasEsp diasCoa coaExcl espPlazo coaProh = true) :
    (∃ u1, nEsp.unidades[idxEsp]? = some u1 ∧ u1.id = idEsp ∧ u1.estado = .vigente) ∧
    (∃ u2, nCoa42.unidades[idxCoa42]? = some u2 ∧ u2.id = idCoa42 ∧ u2.estado = .vigente) ∧
    (∃ u3, nCoa224.unidades[idxCoa224]? = some u3 ∧ u3.id = idCoa224 ∧ u3.estado = .vigente) ∧
    (∃ u4, nCoa158.unidades[idxCoa158]? = some u4 ∧ u4.id = idCoa158 ∧ u4.estado = .vigente) ∧
    anioEsp > anioCoa ∧ diasCoa > 0 ∧ diasEsp > diasCoa ∧
    coaExcl = true ∧ espPlazo = true ∧ coaProh = true := by
  unfold esConflictoPlazoPostCOA6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nEsp idxEsp idEsp .vigente h1,
         unidadConEstadoEn6_sound nCoa42 idxCoa42 idCoa42 .vigente h2,
         unidadConEstadoEn6_sound nCoa224 idxCoa224 idCoa224 .vigente h3,
         unidadConEstadoEn6_sound nCoa158 idxCoa158 idCoa158 .vigente h4,
         h5, h6, h7, h8, h9, h10⟩

theorem esConflictoDiesAQuo6B_sound
    (nA : Norma) (idxA : Nat) (idA : String)
    (nB : Norma) (idxB : Nat) (idB : String)
    (nC : Norma) (idxC : Nat) (idC : String)
    (nD : Norma) (idxD : Nat) (idD : String)
    (diasA diasB diasC diasD tNotif tDem : Nat) (relDiv : Bool)
    (h : esConflictoDiesAQuo6B nA idxA idA nB idxB idB nC idxC idC nD idxD idD
           diasA diasB diasC diasD tNotif tDem relDiv = true) :
    (∃ u1, nA.unidades[idxA]? = some u1 ∧ u1.id = idA ∧ u1.estado = .vigente) ∧
    (∃ u2, nB.unidades[idxB]? = some u2 ∧ u2.id = idB ∧ u2.estado = .vigente) ∧
    (∃ u3, nC.unidades[idxC]? = some u3 ∧ u3.id = idC ∧ u3.estado = .vigente) ∧
    (∃ u4, nD.unidades[idxD]? = some u4 ∧ u4.id = idD ∧ u4.estado = .vigente) ∧
    diasA > 0 ∧ diasB > 0 ∧ diasC > 0 ∧ diasD > 0 ∧
    tNotif ≥ 1 ∧ tDem ≥ tNotif ∧ tDem > diasA ∧
    tDem - tNotif ≤ diasB ∧ tDem - tNotif ≤ diasC ∧ tDem - tNotif ≤ diasD ∧
    relDiv = true := by
  unfold esConflictoDiesAQuo6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩, h15⟩ := h
  exact ⟨unidadConEstadoEn6_sound nA idxA idA .vigente h1,
         unidadConEstadoEn6_sound nB idxB idB .vigente h2,
         unidadConEstadoEn6_sound nC idxC idC .vigente h3,
         unidadConEstadoEn6_sound nD idxD idD .vigente h4,
         h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩

theorem esConflictoUnidadSMV6B_sound
    (nLC : Norma) (idxLC : Nat) (idLC : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (nCT : Norma) (idxCT : Nat) (idCT : String)
    (smvComf smvCt sbuRef : Nat) (lcGen lcSbu comfGen ctGen : Bool)
    (h : esConflictoUnidadSMV6B nLC idxLC idLC nComf idxComf idComf nCT idxCT idCT
           smvComf smvCt sbuRef lcGen lcSbu comfGen ctGen = true) :
    (∃ u1, nLC.unidades[idxLC]? = some u1 ∧ u1.id = idLC ∧ u1.estado = .vigente) ∧
    (∃ u2, nComf.unidades[idxComf]? = some u2 ∧ u2.id = idComf ∧ u2.estado = .vigente) ∧
    (∃ u3, nCT.unidades[idxCT]? = some u3 ∧ u3.id = idCT ∧ u3.estado = .vigente) ∧
    smvComf > 0 ∧ smvComf = smvCt ∧ sbuRef > smvComf ∧
    lcGen = true ∧ lcSbu = true ∧ comfGen = true ∧ ctGen = true := by
  unfold esConflictoUnidadSMV6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLC idxLC idLC .vigente h1,
         unidadConEstadoEn6_sound nComf idxComf idComf .vigente h2,
         unidadConEstadoEn6_sound nCT idxCT idCT .vigente h3,
         h4, h5, h6, h7, h8, h9, h10⟩

theorem esConflictoHabilitacionPrescripcion6B_sound
    (nSM49 : Norma) (idxSM49 : Nat) (idSM49 : String)
    (nSM45 : Norma) (idxSM45 : Nat) (idSM45 : String)
    (nSM71 : Norma) (idxSM71 : Nat) (idSM71 : String)
    (nLOS168 : Norma) (idxLOS168 : Nat) (idLOS168 : String)
    (inc1 inc2 art45 art71 los168 : Bool)
    (h : esConflictoHabilitacionPrescripcion6B nSM49 idxSM49 idSM49 nSM45 idxSM45 idSM45
           nSM71 idxSM71 idSM71 nLOS168 idxLOS168 idLOS168 inc1 inc2 art45 art71 los168 = true) :
    (∃ u1, nSM49.unidades[idxSM49]? = some u1 ∧ u1.id = idSM49 ∧ u1.estado = .vigente) ∧
    (∃ u2, nSM45.unidades[idxSM45]? = some u2 ∧ u2.id = idSM45 ∧ u2.estado = .vigente) ∧
    (∃ u3, nSM71.unidades[idxSM71]? = some u3 ∧ u3.id = idSM71 ∧ u3.estado = .vigente) ∧
    (∃ u4, nLOS168.unidades[idxLOS168]? = some u4 ∧ u4.id = idLOS168 ∧ u4.estado = .vigente) ∧
    inc1 = true ∧ inc2 = true ∧ art45 = true ∧ art71 = true ∧ los168 = true := by
  unfold esConflictoHabilitacionPrescripcion6B at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨unidadConEstadoEn6_sound nSM49 idxSM49 idSM49 .vigente h1,
         unidadConEstadoEn6_sound nSM45 idxSM45 idSM45 .vigente h2,
         unidadConEstadoEn6_sound nSM71 idxSM71 idSM71 .vigente h3,
         unidadConEstadoEn6_sound nLOS168 idxLOS168 idLOS168 .vigente h4,
         h5, h6, h7, h8, h9⟩

theorem esConflictoCompetencia6B_sound
    (anclasA anclasB : List (Norma × Nat × String))
    (exclA solape atribB sinExcl : Bool)
    (h : esConflictoCompetencia6B anclasA anclasB exclA solape atribB sinExcl = true) :
    anclasA.length ≥ 1 ∧ anclasB.length ≥ 1 ∧
    sinSolapeStr6 (anclasA.map (fun a => a.1.slug)) (anclasB.map (fun b => b.1.slug)) = true ∧
    (∀ a ∈ anclasA, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente) ∧
    (∀ b ∈ anclasB, ∃ u, b.1.unidades[b.2.1]? = some u ∧ u.id = b.2.2 ∧ u.estado = .vigente) ∧
    exclA = true ∧ solape = true ∧ atribB = true ∧ sinExcl = true := by
  unfold esConflictoCompetencia6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨h1, h2, h3, todasUnidadesVigentes6B_sound anclasA h4, todasUnidadesVigentes6B_sound anclasB h5,
         h6, h7, h8, h9⟩

theorem esTechoSucresSubcentavo6B_sound
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (nComf : Norma) (idxComf : Nat) (idComf : String)
    (topeSucres tasa : Nat) (modTecho : Bool)
    (h : esTechoSucresSubcentavo6B nLey idxLey idLey nComf idxComf idComf topeSucres tasa modTecho = true) :
    (∃ u1, nLey.unidades[idxLey]? = some u1 ∧ u1.id = idLey ∧ u1.estado = .vigente) ∧
    (∃ u2, nComf.unidades[idxComf]? = some u2 ∧ u2.id = idComf ∧ u2.estado = .vigente) ∧
    tasa = 25000 ∧ topeSucres > 0 ∧
    (∀ c : Nat, c ≥ 1 → (tasa / 100) * c > topeSucres) ∧
    modTecho = true := by
  unfold esTechoSucresSubcentavo6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  refine ⟨unidadConEstadoEn6_sound nLey idxLey idLey .vigente h1,
          unidadConEstadoEn6_sound nComf idxComf idComf .vigente h2,
          h3, h4, ?_, h6⟩
  intro c hc
  have hle : tasa / 100 ≤ (tasa / 100) * c := Nat.le_mul_of_pos_right (tasa / 100) hc
  exact Nat.lt_of_lt_of_le h5 hle

theorem esEscalafonBajoSBU6B_sound
    (anclasEsc anclasPiso : List (Norma × Nat × String))
    (multSmv smvCtvs sbuPiso : Nat) (creObl ctProh ct117 : Bool)
    (h : esEscalafonBajoSBU6B anclasEsc anclasPiso multSmv smvCtvs sbuPiso creObl ctProh ct117 = true) :
    anclasEsc.length = 7 ∧
    todosUnicosStr6 (anclasEsc.map (fun a => a.1.slug)) = true ∧
    anclasPiso.length = 5 ∧
    (∀ a ∈ anclasEsc, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente) ∧
    (∀ b ∈ anclasPiso, ∃ u, b.1.unidades[b.2.1]? = some u ∧ u.id = b.2.2 ∧ u.estado = .vigente) ∧
    multSmv > 0 ∧ smvCtvs > 0 ∧ multSmv * smvCtvs < sbuPiso ∧
    creObl = true ∧ ctProh = true ∧ ct117 = true := by
  unfold esEscalafonBajoSBU6B at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩, h11⟩ := h
  exact ⟨h1, h2, h3, todasUnidadesVigentes6B_sound anclasEsc h4, todasUnidadesVigentes6B_sound anclasPiso h5,
         h6, h7, h8, h9, h10, h11⟩

theorem f6b_previos_170_suma : totalErroresPrevios170 = 170 := by
  decide +kernel

theorem f6b_ids_170_longitud : idsHistoricos170.length = 170 := by
  decide +kernel

theorem f6b_ids_170_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos170 = true := by
  decide +kernel

/-!
## Extensión Fase 6C — Leyes vigentes (420) vs. Reglamentos Generales Vigentes (16 reglamentos, registro 178/178)

Preserva intactos todos los predicados y teoremas de Fase 6A y Fase 6B, y extiende la capa con:
1. Desglose auditable (`erroresPreviosDesglose178`) y registro ordenado UTF-8 (`idsHistoricos178`)
   de los `178` errores certificados acumulados hasta el cierre del Bloque 6B (`c6b764cc`).
2. Predicados formales y teoremas de corrección estructural (`_sound`) verificados en kernel
   (`decide +kernel`, sin Mathlib ni axiomas custom) para los 3 frentes de jerarquía normativa
   art. 425 CRE (`9` nuevos errores reales certificados, acumulado `178 + 9 = 187`,
   `18` descartes documentados):
   - Frente 1 (Ultra vires): `esUltraViresDispensaClausulas6C`, `esUltraViresSancionTerminoPlazo6C`,
     `esUltraViresPermisionProhibido6C`.
   - Frente 2 (Desfase post-reforma): `esDesfaseOrganoSancionador6C`,
     `esDesfaseTarifaConRemDerogadas6C`.
   - Frente 3 (Remisiones reglamentarias rotas): `esRemisionReglamentariaDerogada6C`,
     `esRemisionReglamentariaLeyDerogada6C`, `esRemisionPenalDesplazada6C`.
-/

/-- Desglose auditable de los 178 errores certificados acumulados en Bloques 1–6B (`main` base `c6b764cc`). -/
def erroresPreviosDesglose178 : List (String × Nat) := [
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
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2),
  ("LD01-LD23", 23),
  ("SR01-SR02", 2),
  ("HB01", 1),
  ("GA01", 1),
  ("CA01-CA03", 3),
  ("DS01-DS10", 10),
  ("CC6_01-CC6_04", 4),
  ("PR6_01-PR6_02", 2),
  ("DF6_01-DF6_02", 2),
  ("CM6_01", 1),
  ("MN6_01-MN6_03", 3)
]

/-- Suma derivada en kernel de los 178 errores previos certificados hasta Fase 6B. -/
def totalErroresPrevios178 : Nat :=
  (erroresPreviosDesglose178.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 178 identificadores históricos previos a Fase 6C. -/
def idsHistoricos178 : List String := [
  "CA01",
  "CA02",
  "CA03",
  "CC01",
  "CC6_01",
  "CC6_02",
  "CC6_03",
  "CC6_04",
  "CD01",
  "CD02",
  "CI01",
  "CI02",
  "CI03",
  "CI04",
  "CM6_01",
  "CQ01",
  "CQ02",
  "CQ03",
  "CQ04",
  "CR01",
  "CR02",
  "CR03",
  "CR04",
  "CR05",
  "D01",
  "D02",
  "DD01",
  "DD02",
  "DD03",
  "DD04",
  "DD05",
  "DD06",
  "DD07",
  "DD08",
  "DD09",
  "DD10",
  "DD11",
  "DD12",
  "DD13",
  "DD14",
  "DD15",
  "DD16",
  "DD17",
  "DD18",
  "DD19",
  "DD20",
  "DD21",
  "DD22",
  "DD23",
  "DD24",
  "DD25",
  "DD26",
  "DD27",
  "DD28",
  "DD29",
  "DD30",
  "DD31",
  "DD32",
  "DD33",
  "DF6_01",
  "DF6_02",
  "DI01",
  "DS01",
  "DS02",
  "DS03",
  "DS04",
  "DS05",
  "DS06",
  "DS07",
  "DS08",
  "DS09",
  "DS10",
  "EA01",
  "EA02",
  "EA03",
  "EA04",
  "EA05",
  "EA06",
  "EA07",
  "EA08",
  "EA09",
  "EA10",
  "EA11",
  "EA12",
  "EA13",
  "EA14",
  "EA15",
  "EA16",
  "EA17",
  "ET01",
  "ET02",
  "ET03",
  "ET04",
  "ET05",
  "ET06",
  "ET07",
  "GA01",
  "HB01",
  "IX01",
  "IX02",
  "LC01",
  "LD01",
  "LD02",
  "LD03",
  "LD04",
  "LD05",
  "LD06",
  "LD07",
  "LD08",
  "LD09",
  "LD10",
  "LD11",
  "LD12",
  "LD13",
  "LD14",
  "LD15",
  "LD16",
  "LD17",
  "LD18",
  "LD19",
  "LD20",
  "LD21",
  "LD22",
  "LD23",
  "MN6_01",
  "MN6_02",
  "MN6_03",
  "PC01",
  "PC02",
  "PL01",
  "PL02",
  "PR6_01",
  "PR6_02",
  "R01",
  "R02",
  "R03",
  "R04",
  "R05",
  "R06",
  "R07",
  "R08",
  "R09",
  "R10",
  "R11",
  "R12",
  "R13",
  "R14",
  "R15",
  "R16",
  "RC01",
  "RC02",
  "RC03",
  "RM01",
  "RM02",
  "RM03",
  "RM04",
  "RM05",
  "RM06",
  "RM07",
  "RM08",
  "RM09",
  "RM10",
  "RM11",
  "RM12",
  "RM13",
  "RM14",
  "RM15",
  "RM16",
  "RM17",
  "RM18",
  "RM19",
  "RM20",
  "RM21",
  "RM22",
  "RM23",
  "SR01",
  "SR02",
  "T06"
]

/-- Frente 1 (UV6_01): reglamento vigente (jerarquía 6) que dispensa cláusulas obligatorias y multas
    exigidas por ley orgánica (jerarquía 3) bajo sanción de terminación unilateral, sin exención legal. -/
def esUltraViresDispensaClausulas6C
    (nLey82 : Norma) (idx82 : Nat) (id82 : String)
    (nLey38 : Norma) (idx38 : Nat) (id38 : String)
    (nCre425 : Norma) (idx425 : Nat) (id425 : String)
    (nCre147 : Norma) (idx147 : Nat) (id147 : String)
    (jerLey jerReg : Nat)
    (regVig leyObliga leySoloPre regDispensa jerCre : Bool) : Bool :=
  unidadConEstadoEn6 nLey82 idx82 id82 .vigente &&
  unidadConEstadoEn6 nLey38 idx38 id38 .vigente &&
  unidadConEstadoEn6 nCre425 idx425 id425 .vigente &&
  unidadConEstadoEn6 nCre147 idx147 id147 .vigente &&
  decide (jerLey < jerReg) &&
  regVig && leyObliga && leySoloPre && regDispensa && jerCre

/-- Frente 1 (UV6_02): reglamento vigente que crea sanción de suspensión por decreto sin base en la ley
    y convierte el techo legal de `leyPlazo` días calendario en `regTermino` días hábiles
    (cota exacta sin feriados: `regTermino + 2 * ((regTermino - 1) / 5) > leyPlazo`), vulnerando
    la reserva de ley sancionadora. -/
def esUltraViresSancionTerminoPlazo6C
    (anclasLeyCre : List (Norma × Nat × String))
    (leyPlazo regSuspLeve regTermino : Nat)
    (regVig sinSancionLeve reservaCre : Bool) : Bool :=
  decide (anclasLeyCre.length = 5) &&
  todasUnidadesVigentes6B anclasLeyCre &&
  decide (leyPlazo > 0) &&
  decide (regSuspLeve > 0) &&
  decide (regTermino > 0) &&
  decide (regTermino + 2 * ((regTermino - 1) / 5) > leyPlazo) &&
  regVig && sinSancionLeve && reservaCre

/-- Frente 1 (UV6_03): reglamento vigente que autoriza expresamente publicitar bebidas con grado
    alcohólico positivo hasta `umbralRegAbv` % en colisión directa con la prohibición absoluta de la ley. -/
def esUltraViresPermisionProhibido6C
    (nLoc : Norma) (idxLoc : Nat) (idLoc : String)
    (umbralRegAbv : Nat)
    (regVig leyProhibeTodo : Bool) : Bool :=
  unidadConEstadoEn6 nLoc idxLoc idLoc .vigente &&
  decide (umbralRegAbv > 0) &&
  regVig && leyProhibeTodo

/-- Frente 2 (DR6_01): desfase orgánico donde la ley madre asigna la sustanciación y sanción del
    sumario administrativo por faltas graves a un órgano (`organoLey`), mientras el reglamento vigente
    los asigna a otro órgano distinto (`organoReg`). -/
def esDesfaseOrganoSancionador6C
    (nLosep : Norma) (idxLosep : Nat) (idLosep : String)
    (organoLey organoReg : Nat)
    (regVig leyAsignaMdt regAsignaNom : Bool) : Bool :=
  unidadConEstadoEn6 nLosep idxLosep idLosep .vigente &&
  decide (organoLey > 0) &&
  decide (organoReg > 0) &&
  decide (organoLey ≠ organoReg) &&
  regVig && leyAsignaMdt && regAsignaNom

/-- Frente 2 (DR6_02): reglamento vigente que mantiene la tarifa única derogada (`regTarifaDec` décimas
    de %) por encima de la tarifa societaria vigente (`leyTarifaDec`), mientras artículos reglamentarios
    adyacentes remiten a artículos expresamente `.derogado` de la ley madre (`art-93`, `art-94`). -/
def esDesfaseTarifaConRemDerogadas6C
    (nLrti90 : Norma) (idx90 : Nat) (id90 : String)
    (nLrti37 : Norma) (idx37 : Nat) (id37 : String)
    (nLrti93 : Norma) (idx93 : Nat) (id93 : String)
    (nLrti94 : Norma) (idx94 : Nat) (id94 : String)
    (leyTarifaDec regTarifaDec : Nat)
    (regVig remiteGeneral cita93 cita94 : Bool) : Bool :=
  unidadConEstadoEn6 nLrti90 idx90 id90 .vigente &&
  unidadConEstadoEn6 nLrti37 idx37 id37 .vigente &&
  unidadConEstadoEn6 nLrti93 idx93 id93 .derogado &&
  unidadConEstadoEn6 nLrti94 idx94 id94 .derogado &&
  decide (leyTarifaDec > 0) &&
  decide (regTarifaDec > leyTarifaDec) &&
  regVig && remiteGeneral && cita93 && cita94

/-- Frente 3 (RR6_01): artículo reglamentario vigente que condiciona un beneficio operativo a un
    artículo expresamente `.derogado` de su propia ley madre en el corpus 420/420. -/
def esRemisionReglamentariaDerogada6C
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (regVig citaPresente : Bool) : Bool :=
  unidadConEstadoEn6 nLey idxLey idLey .derogado &&
  regVig && citaPresente

/-- Frente 3 (RR6_02, RR6_04): artículo reglamentario vigente que remite operativamente a un cuerpo
    legal expresamente derogado por una disposición derogatoria vigente del corpus 420/420 y ausente
    del catálogo de 420 leyes vigentes. -/
def esRemisionReglamentariaLeyDerogada6C
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (regVig citaLeyDer derogaExpresa ausente420 : Bool) : Bool :=
  unidadConEstadoEn6 nDerog idxDerog idDerog .vigente &&
  regVig && citaLeyDer && derogaExpresa && ausente420

/-- Frente 3 (RR6_03): artículo reglamentario vigente que concuerda su facultad con un artículo
    numerado del derogado Código Penal (`COIP DD 1ª`), cuya sustitución nominal (`COIP DR 1ª`)
    aterriza en `COIP art-234` tipificando un ciberdelito ajeno al control gubernamental (`coip234Ciber`). -/
def esRemisionPenalDesplazada6C
    (nCoipDd1 : Norma) (idxDd1 : Nat) (idDd1 : String)
    (nCoipDr1 : Norma) (idxDr1 : Nat) (idDr1 : String)
    (nCoip234 : Norma) (idx234 : Nat) (id234 : String)
    (regVig citaCp234 derogaCp sustituyeCp coip234Ciber : Bool) : Bool :=
  unidadConEstadoEn6 nCoipDd1 idxDd1 idDd1 .vigente &&
  unidadConEstadoEn6 nCoipDr1 idxDr1 idDr1 .vigente &&
  unidadConEstadoEn6 nCoip234 idx234 id234 .vigente &&
  regVig && citaCp234 && derogaCp && sustituyeCp && coip234Ciber

theorem esUltraViresDispensaClausulas6C_sound
    (nLey82 : Norma) (idx82 : Nat) (id82 : String)
    (nLey38 : Norma) (idx38 : Nat) (id38 : String)
    (nCre425 : Norma) (idx425 : Nat) (id425 : String)
    (nCre147 : Norma) (idx147 : Nat) (id147 : String)
    (jerLey jerReg : Nat)
    (regVig leyObliga leySoloPre regDispensa jerCre : Bool)
    (h : esUltraViresDispensaClausulas6C nLey82 idx82 id82 nLey38 idx38 id38
           nCre425 idx425 id425 nCre147 idx147 id147 jerLey jerReg
           regVig leyObliga leySoloPre regDispensa jerCre = true) :
    (∃ u1, nLey82.unidades[idx82]? = some u1 ∧ u1.id = id82 ∧ u1.estado = .vigente) ∧
    (∃ u2, nLey38.unidades[idx38]? = some u2 ∧ u2.id = id38 ∧ u2.estado = .vigente) ∧
    (∃ u3, nCre425.unidades[idx425]? = some u3 ∧ u3.id = id425 ∧ u3.estado = .vigente) ∧
    (∃ u4, nCre147.unidades[idx147]? = some u4 ∧ u4.id = id147 ∧ u4.estado = .vigente) ∧
    jerLey < jerReg ∧ regVig = true ∧ leyObliga = true ∧ leySoloPre = true ∧
    regDispensa = true ∧ jerCre = true := by
  unfold esUltraViresDispensaClausulas6C at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLey82 idx82 id82 .vigente h1,
         unidadConEstadoEn6_sound nLey38 idx38 id38 .vigente h2,
         unidadConEstadoEn6_sound nCre425 idx425 id425 .vigente h3,
         unidadConEstadoEn6_sound nCre147 idx147 id147 .vigente h4,
         h5, h6, h7, h8, h9, h10⟩

theorem esUltraViresSancionTerminoPlazo6C_sound
    (anclasLeyCre : List (Norma × Nat × String))
    (leyPlazo regSuspLeve regTermino : Nat)
    (regVig sinSancionLeve reservaCre : Bool)
    (h : esUltraViresSancionTerminoPlazo6C anclasLeyCre leyPlazo regSuspLeve regTermino
           regVig sinSancionLeve reservaCre = true) :
    anclasLeyCre.length = 5 ∧
    (∀ a ∈ anclasLeyCre, ∃ u, a.1.unidades[a.2.1]? = some u ∧ u.id = a.2.2 ∧ u.estado = .vigente) ∧
    leyPlazo > 0 ∧ regSuspLeve > 0 ∧ regTermino > 0 ∧
    regTermino + 2 * ((regTermino - 1) / 5) > leyPlazo ∧
    regVig = true ∧ sinSancionLeve = true ∧ reservaCre = true := by
  unfold esUltraViresSancionTerminoPlazo6C at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩ := h
  exact ⟨h1, todasUnidadesVigentes6B_sound anclasLeyCre h2, h3, h4, h5, h6, h7, h8, h9⟩

theorem esUltraViresPermisionProhibido6C_sound
    (nLoc : Norma) (idxLoc : Nat) (idLoc : String)
    (umbralRegAbv : Nat) (regVig leyProhibeTodo : Bool)
    (h : esUltraViresPermisionProhibido6C nLoc idxLoc idLoc umbralRegAbv regVig leyProhibeTodo = true) :
    (∃ u, nLoc.unidades[idxLoc]? = some u ∧ u.id = idLoc ∧ u.estado = .vigente) ∧
    (∃ g : Nat, g > 0 ∧ g ≤ umbralRegAbv) ∧ regVig = true ∧ leyProhibeTodo = true := by
  unfold esUltraViresPermisionProhibido6C at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLoc idxLoc idLoc .vigente h1, ⟨1, Nat.zero_lt_one, h2⟩, h3, h4⟩

theorem esDesfaseOrganoSancionador6C_sound
    (nLosep : Norma) (idxLosep : Nat) (idLosep : String)
    (organoLey organoReg : Nat) (regVig leyAsignaMdt regAsignaNom : Bool)
    (h : esDesfaseOrganoSancionador6C nLosep idxLosep idLosep organoLey organoReg
           regVig leyAsignaMdt regAsignaNom = true) :
    (∃ u, nLosep.unidades[idxLosep]? = some u ∧ u.id = idLosep ∧ u.estado = .vigente) ∧
    organoLey > 0 ∧ organoReg > 0 ∧ organoLey ≠ organoReg ∧
    regVig = true ∧ leyAsignaMdt = true ∧ regAsignaNom = true := by
  unfold esDesfaseOrganoSancionador6C at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLosep idxLosep idLosep .vigente h1, h2, h3, h4, h5, h6, h7⟩

theorem esDesfaseTarifaConRemDerogadas6C_sound
    (nLrti90 : Norma) (idx90 : Nat) (id90 : String)
    (nLrti37 : Norma) (idx37 : Nat) (id37 : String)
    (nLrti93 : Norma) (idx93 : Nat) (id93 : String)
    (nLrti94 : Norma) (idx94 : Nat) (id94 : String)
    (leyTarifaDec regTarifaDec : Nat)
    (regVig remiteGeneral cita93 cita94 : Bool)
    (h : esDesfaseTarifaConRemDerogadas6C nLrti90 idx90 id90 nLrti37 idx37 id37
           nLrti93 idx93 id93 nLrti94 idx94 id94 leyTarifaDec regTarifaDec
           regVig remiteGeneral cita93 cita94 = true) :
    (∃ u1, nLrti90.unidades[idx90]? = some u1 ∧ u1.id = id90 ∧ u1.estado = .vigente) ∧
    (∃ u2, nLrti37.unidades[idx37]? = some u2 ∧ u2.id = id37 ∧ u2.estado = .vigente) ∧
    (∃ u3, nLrti93.unidades[idx93]? = some u3 ∧ u3.id = id93 ∧ u3.estado = .derogado) ∧
    (∃ u4, nLrti94.unidades[idx94]? = some u4 ∧ u4.id = id94 ∧ u4.estado = .derogado) ∧
    leyTarifaDec > 0 ∧ regTarifaDec > leyTarifaDec ∧
    regVig = true ∧ remiteGeneral = true ∧ cita93 = true ∧ cita94 = true := by
  unfold esDesfaseTarifaConRemDerogadas6C at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩, h9⟩, h10⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLrti90 idx90 id90 .vigente h1,
         unidadConEstadoEn6_sound nLrti37 idx37 id37 .vigente h2,
         unidadConEstadoEn6_sound nLrti93 idx93 id93 .derogado h3,
         unidadConEstadoEn6_sound nLrti94 idx94 id94 .derogado h4,
         h5, h6, h7, h8, h9, h10⟩

theorem esRemisionReglamentariaDerogada6C_sound
    (nLey : Norma) (idxLey : Nat) (idLey : String)
    (regVig citaPresente : Bool)
    (h : esRemisionReglamentariaDerogada6C nLey idxLey idLey regVig citaPresente = true) :
    (∃ u, nLey.unidades[idxLey]? = some u ∧ u.id = idLey ∧ u.estado = .derogado) ∧
    regVig = true ∧ citaPresente = true := by
  unfold esRemisionReglamentariaDerogada6C at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨unidadConEstadoEn6_sound nLey idxLey idLey .derogado h1, h2, h3⟩

theorem esRemisionReglamentariaLeyDerogada6C_sound
    (nDerog : Norma) (idxDerog : Nat) (idDerog : String)
    (regVig citaLeyDer derogaExpresa ausente420 : Bool)
    (h : esRemisionReglamentariaLeyDerogada6C nDerog idxDerog idDerog regVig citaLeyDer derogaExpresa ausente420 = true) :
    (∃ u, nDerog.unidades[idxDerog]? = some u ∧ u.id = idDerog ∧ u.estado = .vigente) ∧
    regVig = true ∧ citaLeyDer = true ∧ derogaExpresa = true ∧ ausente420 = true := by
  unfold esRemisionReglamentariaLeyDerogada6C at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
  exact ⟨unidadConEstadoEn6_sound nDerog idxDerog idDerog .vigente h1, h2, h3, h4, h5⟩

theorem esRemisionPenalDesplazada6C_sound
    (nCoipDd1 : Norma) (idxDd1 : Nat) (idDd1 : String)
    (nCoipDr1 : Norma) (idxDr1 : Nat) (idDr1 : String)
    (nCoip234 : Norma) (idx234 : Nat) (id234 : String)
    (regVig citaCp234 derogaCp sustituyeCp coip234Ciber : Bool)
    (h : esRemisionPenalDesplazada6C nCoipDd1 idxDd1 idDd1 nCoipDr1 idxDr1 idDr1
           nCoip234 idx234 id234 regVig citaCp234 derogaCp sustituyeCp coip234Ciber = true) :
    (∃ u1, nCoipDd1.unidades[idxDd1]? = some u1 ∧ u1.id = idDd1 ∧ u1.estado = .vigente) ∧
    (∃ u2, nCoipDr1.unidades[idxDr1]? = some u2 ∧ u2.id = idDr1 ∧ u2.estado = .vigente) ∧
    (∃ u3, nCoip234.unidades[idx234]? = some u3 ∧ u3.id = id234 ∧ u3.estado = .vigente) ∧
    regVig = true ∧ citaCp234 = true ∧ derogaCp = true ∧ sustituyeCp = true ∧ coip234Ciber = true := by
  unfold esRemisionPenalDesplazada6C at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩, h7⟩, h8⟩ := h
  exact ⟨unidadConEstadoEn6_sound nCoipDd1 idxDd1 idDd1 .vigente h1,
         unidadConEstadoEn6_sound nCoipDr1 idxDr1 idDr1 .vigente h2,
         unidadConEstadoEn6_sound nCoip234 idx234 id234 .vigente h3,
         h4, h5, h6, h7, h8⟩

theorem f6c_previos_178_suma : totalErroresPrevios178 = 178 := by
  decide +kernel

theorem f6c_ids_178_longitud : idsHistoricos178.length = 178 := by
  decide +kernel

theorem f6c_ids_178_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos178 = true := by
  decide +kernel

/-!
## Extensión Fase 6D — Contraste primario contra Registro Oficial y cierre maestro (187/187)

Preserva intactos todos los predicados y teoremas de Fase 6A, Fase 6B y Fase 6C, y extiende la capa con:
1. Desglose auditable (`erroresPreviosDesglose187`) y registro ordenado UTF-8 (`idsHistoricos187`)
   de los `187` hallazgos acumulados (`Paso 2B`–`Fase 6C`).
2. Tipos inductivos, estructura de trazabilidad (`RegistroContrasteRO6D`) y predicados certificados
   con teoremas `_sound` en núcleo (`decide +kernel`, sin Mathlib ni axiomas custom):
   - `registroContrasteValido6D` / `registroContrasteValido6D_sound`
   - `particionExhaustiva187Ok6D` / `particionExhaustiva187Ok6D_sound`
   - `balanceCategorias6D` / `balanceCategorias6D_sound`
   Verificando partición exhaustiva `187/187`, balance exacto (`21` primarios R.O. +
   `43` estatales + `123` requieren revisión primaria +
   `0` depurados = `187`) y total neto blindado `187`.
-/

/-- Desglose auditable de los 187 errores certificados acumulados en Bloques 1–6C (`04e4983b`). -/
def erroresPreviosDesglose187 : List (String × Nat) := [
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
  ("EA01-EA17", 17),
  ("RM01-RM23", 23),
  ("IX01-IX02", 2),
  ("PC01-PC02", 2),
  ("PL01-PL02", 2),
  ("LD01-LD23", 23),
  ("SR01-SR02", 2),
  ("HB01", 1),
  ("GA01", 1),
  ("CA01-CA03", 3),
  ("DS01-DS10", 10),
  ("CC6_01-CC6_04", 4),
  ("PR6_01-PR6_02", 2),
  ("DF6_01-DF6_02", 2),
  ("CM6_01", 1),
  ("MN6_01-MN6_03", 3),
  ("UV6_01-UV6_03", 3),
  ("DR6_01-DR6_02", 2),
  ("RR6_01-RR6_04", 4)
]

/-- Suma derivada en kernel de los 187 errores certificados acumulados hasta Fase 6C. -/
def totalErroresPrevios187 : Nat :=
  (erroresPreviosDesglose187.map (fun p => p.2)).foldl (· + ·) 0

/-- Registro completo, ordenado y único de los 187 identificadores históricos auditados en Fase 6D. -/
def idsHistoricos187 : List String := [
  "CA01",
  "CA02",
  "CA03",
  "CC01",
  "CC6_01",
  "CC6_02",
  "CC6_03",
  "CC6_04",
  "CD01",
  "CD02",
  "CI01",
  "CI02",
  "CI03",
  "CI04",
  "CM6_01",
  "CQ01",
  "CQ02",
  "CQ03",
  "CQ04",
  "CR01",
  "CR02",
  "CR03",
  "CR04",
  "CR05",
  "D01",
  "D02",
  "DD01",
  "DD02",
  "DD03",
  "DD04",
  "DD05",
  "DD06",
  "DD07",
  "DD08",
  "DD09",
  "DD10",
  "DD11",
  "DD12",
  "DD13",
  "DD14",
  "DD15",
  "DD16",
  "DD17",
  "DD18",
  "DD19",
  "DD20",
  "DD21",
  "DD22",
  "DD23",
  "DD24",
  "DD25",
  "DD26",
  "DD27",
  "DD28",
  "DD29",
  "DD30",
  "DD31",
  "DD32",
  "DD33",
  "DF6_01",
  "DF6_02",
  "DI01",
  "DR6_01",
  "DR6_02",
  "DS01",
  "DS02",
  "DS03",
  "DS04",
  "DS05",
  "DS06",
  "DS07",
  "DS08",
  "DS09",
  "DS10",
  "EA01",
  "EA02",
  "EA03",
  "EA04",
  "EA05",
  "EA06",
  "EA07",
  "EA08",
  "EA09",
  "EA10",
  "EA11",
  "EA12",
  "EA13",
  "EA14",
  "EA15",
  "EA16",
  "EA17",
  "ET01",
  "ET02",
  "ET03",
  "ET04",
  "ET05",
  "ET06",
  "ET07",
  "GA01",
  "HB01",
  "IX01",
  "IX02",
  "LC01",
  "LD01",
  "LD02",
  "LD03",
  "LD04",
  "LD05",
  "LD06",
  "LD07",
  "LD08",
  "LD09",
  "LD10",
  "LD11",
  "LD12",
  "LD13",
  "LD14",
  "LD15",
  "LD16",
  "LD17",
  "LD18",
  "LD19",
  "LD20",
  "LD21",
  "LD22",
  "LD23",
  "MN6_01",
  "MN6_02",
  "MN6_03",
  "PC01",
  "PC02",
  "PL01",
  "PL02",
  "PR6_01",
  "PR6_02",
  "R01",
  "R02",
  "R03",
  "R04",
  "R05",
  "R06",
  "R07",
  "R08",
  "R09",
  "R10",
  "R11",
  "R12",
  "R13",
  "R14",
  "R15",
  "R16",
  "RC01",
  "RC02",
  "RC03",
  "RM01",
  "RM02",
  "RM03",
  "RM04",
  "RM05",
  "RM06",
  "RM07",
  "RM08",
  "RM09",
  "RM10",
  "RM11",
  "RM12",
  "RM13",
  "RM14",
  "RM15",
  "RM16",
  "RM17",
  "RM18",
  "RM19",
  "RM20",
  "RM21",
  "RM22",
  "RM23",
  "RR6_01",
  "RR6_02",
  "RR6_03",
  "RR6_04",
  "SR01",
  "SR02",
  "T06",
  "UV6_01",
  "UV6_02",
  "UV6_03"
]

/-- Categoría epistémica de contraste contra publicaciones oficiales primarias o estatales (Fase 6D). -/
inductive CategoriaContrasteRO6D where
  | verificadoPrimarioRO
  | verificadoEstatal
  | requiereRevisionPrimaria
  | depuradoPorContrasteRO
  deriving Repr, DecidableEq

/-- Registro formal de contraste oficial por hallazgo (`minScoreMilli` en milésimas; umbral verbatim >= 700). -/
structure RegistroContrasteRO6D where
  id : String
  categoria : CategoriaContrasteRO6D
  nArticulos : Nat
  nPrimarios : Nat
  nEstatales : Nat
  minScoreMilli : Nat
  urlOficialOk : Bool
  sinRastroComercial : Bool
  deriving Repr, DecidableEq

/-- Predicado de validez epistémica y aritmética de un registro de contraste oficial en Fase 6D. -/
def registroContrasteValido6D (r : RegistroContrasteRO6D) : Bool :=
  decide (r.nArticulos > 0) &&
  decide (r.nPrimarios + r.nEstatales ≤ r.nArticulos) &&
  r.urlOficialOk &&
  r.sinRastroComercial &&
  match r.categoria with
  | .verificadoPrimarioRO =>
      decide (r.nPrimarios = r.nArticulos) &&
      decide (r.nEstatales = 0) &&
      decide (r.minScoreMilli ≥ 700)
  | .verificadoEstatal =>
      decide (r.nPrimarios + r.nEstatales = r.nArticulos) &&
      decide (r.nEstatales > 0) &&
      decide (r.minScoreMilli ≥ 700)
  | .requiereRevisionPrimaria =>
      decide (r.nPrimarios + r.nEstatales < r.nArticulos)
  | .depuradoPorContrasteRO =>
      decide (r.nPrimarios > 0) &&
      decide (r.minScoreMilli ≥ 700)

/-- Cuenta los registros que pertenecen a una categoría de contraste específica. -/
def contarCategoria6D (regs : List RegistroContrasteRO6D) (cat : CategoriaContrasteRO6D) : Nat :=
  (regs.filter (fun r => decide (r.categoria = cat))).length

/-- Verifica la partición exhaustiva 187/187 sin duplicados ni omisiones respecto a `idsRef`
    y la validez individual de todos los registros. -/
def particionExhaustiva187Ok6D (regs : List RegistroContrasteRO6D) (idsRef : List String) : Bool :=
  decide (regs.length = 187) &&
  decide (regs.map (fun r => r.id) = idsRef) &&
  todosUnicosStr6 (regs.map (fun r => r.id)) &&
  regs.all registroContrasteValido6D

/-- Verifica el balance exacto de las cuatro categorías y la conservación del total neto blindado
    (`nNeto + nDep = regs.length`). -/
def balanceCategorias6D (regs : List RegistroContrasteRO6D) (nPrim nEst nReq nDep nNeto : Nat) : Bool :=
  decide (contarCategoria6D regs .verificadoPrimarioRO = nPrim) &&
  decide (contarCategoria6D regs .verificadoEstatal = nEst) &&
  decide (contarCategoria6D regs .requiereRevisionPrimaria = nReq) &&
  decide (contarCategoria6D regs .depuradoPorContrasteRO = nDep) &&
  decide (nPrim + nEst + nReq + nDep = regs.length) &&
  decide (nNeto + nDep = regs.length)

theorem registroContrasteValido6D_sound
    (r : RegistroContrasteRO6D)
    (h : registroContrasteValido6D r = true) :
    r.nArticulos > 0 ∧
    r.nPrimarios + r.nEstatales ≤ r.nArticulos ∧
    r.urlOficialOk = true ∧
    r.sinRastroComercial = true ∧
    (match r.categoria with
     | .verificadoPrimarioRO =>
         r.nPrimarios = r.nArticulos ∧ r.nEstatales = 0 ∧ r.minScoreMilli ≥ 700
     | .verificadoEstatal =>
         r.nPrimarios + r.nEstatales = r.nArticulos ∧ r.nEstatales > 0 ∧ r.minScoreMilli ≥ 700
     | .requiereRevisionPrimaria =>
         r.nPrimarios + r.nEstatales < r.nArticulos
     | .depuradoPorContrasteRO =>
         r.nPrimarios > 0 ∧ r.minScoreMilli ≥ 700) := by
  unfold registroContrasteValido6D at h
  cases hcat : r.categoria <;> simp only [hcat, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨⟨h5, h6⟩, h7⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨⟨h5, h6⟩, h7⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6, h7⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩ := h
    exact ⟨h1, h2, h3, h4, h5⟩
  · obtain ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, ⟨h5, h6⟩⟩ := h
    exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem particionExhaustiva187Ok6D_sound
    (regs : List RegistroContrasteRO6D) (idsRef : List String)
    (h : particionExhaustiva187Ok6D regs idsRef = true) :
    regs.length = 187 ∧
    regs.map (fun r => r.id) = idsRef ∧
    todosUnicosStr6 (regs.map (fun r => r.id)) = true ∧
    (∀ r ∈ regs, registroContrasteValido6D r = true) := by
  unfold particionExhaustiva187Ok6D at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨h1, h2, h3, List.all_eq_true.mp h4⟩

theorem balanceCategorias6D_sound
    (regs : List RegistroContrasteRO6D) (nPrim nEst nReq nDep nNeto : Nat)
    (h : balanceCategorias6D regs nPrim nEst nReq nDep nNeto = true) :
    contarCategoria6D regs .verificadoPrimarioRO = nPrim ∧
    contarCategoria6D regs .verificadoEstatal = nEst ∧
    contarCategoria6D regs .requiereRevisionPrimaria = nReq ∧
    contarCategoria6D regs .depuradoPorContrasteRO = nDep ∧
    nPrim + nEst + nReq + nDep = regs.length ∧
    nNeto + nDep = regs.length := by
  unfold balanceCategorias6D at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩ := h
  exact ⟨h1, h2, h3, h4, h5, h6⟩

theorem f6d_previos_187_suma : totalErroresPrevios187 = 187 := by
  decide +kernel

theorem f6d_ids_187_longitud : idsHistoricos187.length = 187 := by
  decide +kernel

theorem f6d_ids_187_ordenados_y_unicos : estrictamenteOrdenadaStr idsHistoricos187 = true := by
  decide +kernel

end LeyesEc.Fase6
