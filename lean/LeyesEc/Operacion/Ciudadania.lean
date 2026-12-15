import LeyesEc.Instituciones
import LeyesEc.Fase7B.NivelA.CodigoDemocracia

/-!
# LeyesEc.Operacion.Ciudadania — Motores Ciudadanos Calculables IESS, SRI, CNE y LOEP (Pilar 4)

Especificación formal pura en Lean 4.36.0 (sin Mathlib, aritmética entera exacta) de los
4 sistemas ciudadanos calculables del Estado ecuatoriano, alineados con
`datos/operacion/parametros_ciudadania.json` y `LeyesEc.Fase7B.NivelA.CodigoDemocracia`:

1. **IESS (Seguridad Social):** tasas de aportación personal/patronal (privado `9,45 % + 11,15 %`,
   público `11,45 % + 9,15 %`, voluntario `17,60 %`), fondo de reserva (`8,33 %` desde mes 13),
   requisitos de jubilación ordinaria por vejez (Art. 185 y Art. 188 LSS + Res. C.D. 100 y C.D. 554
   IESS) y tabla exacta de coeficientes (`5..40` años: `0,4375..1,0000`, salto `+0,1375` al año 40).
2. **SRI (Impuesto a la Renta):** tabla progresiva 2026 (`Res. NAC-DGERCGC25-00000043`, en centavos
   exactos, fracción exenta `USD 12.208,00`, tarifa máxima `37 %`), rebaja por gastos personales
   según cargas familiares (**Art. 10-innum-2 LRTI** vigente; ex-Art. 10 num. 16 derogado: `7..20`
   CFB × `18 %`) y tarifa societaria Art. 37 LRTI (`25 %` general, `28 %` paraíso fiscal, `22 %`
   micro/pequeña). Documenta asimismo las micro-discontinuidades sub-dólar en fronteras `$26.700`
   y `$46.575` inducidas por el redondeo al dólar entero en `impuestoFraccionBasicaUSD` de la
   Resolución del SRI.
3. **CNE (Asignación de Escaños):** motores ejecutables exactos **D'Hondt** (divisores `1, 2, 3, ...`,
   método **vigente** en Art. 164 del Código de la Democracia desde la reforma del `24-07-2025`,
   R.O. 2S 88) y **Webster** (divisores impares `1, 3, 5, ...`, método aplicado entre 2020 y julio
   2025, incluidas las elecciones generales de febrero 2025), con **teorema universal de conservación
   exacta de escaños** probado por inducción sobre `k`, manejo limpio de `0` votos, validación cruzada
   contra `CodigoDemocracia.lean` (`151` vs `149`, Santo Domingo = `4` escaños) y verificación de la
   discrepancia aritmética del portal de la Asamblea Nacional (`68/151 = 45,03 % ≠ 43,71 %`).
4. **LOEP (Empresas Públicas):** validación de creación legal (Art. 5 LOEP: Decreto Ejecutivo,
   Ordenanza GAD, Resolución Universitaria o Escritura Pública conjunta), control CGE (Art. 47 LOEP),
   prohibición tributaria y respeto estricto `< USD 5.072,00` (Disposición General Séptima LOSEP).
-/

namespace LeyesEc.Operacion.Ciudadania

open LeyesEc.Jerarquia
open LeyesEc.Instituciones
open LeyesEc.Fase7B.NivelA.CodigoDemocracia

-- ============================================================================
-- 1. IESS — Aportes, Jubilación Ordinaria por Vejez y Coeficientes Exactos
-- ============================================================================

inductive RegimenAfiliacionIESS where
  | privadoDependencia
  | publicoLOSEPLOEP
  | voluntarioIndependiente
  deriving DecidableEq, Repr, BEq

/-- Tasas IESS `(personalBps, patronalBps)` en puntos básicos (`10000 = 100 %`). -/
def tasasAporteIESSBps : RegimenAfiliacionIESS → Nat × Nat
  | .privadoDependencia => (945, 1115)
  | .publicoLOSEPLOEP => (1145, 915)
  | .voluntarioIndependiente => (1760, 0)

def aporteDesglosadoIESSCentavos (sueldoCentavos : Nat) (reg : RegimenAfiliacionIESS) : Nat × Nat :=
  let (tp, tpat) := tasasAporteIESSBps reg
  ((sueldoCentavos * tp) / 10000, (sueldoCentavos * tpat) / 10000)

/-- Fondo de reserva mensual (`8,33 % = 833 bps`) aplicable a partir del mes 13 con el empleador. -/
def fondoReservaMensualCentavos (sueldoCentavos mesesConEmpleador : Nat) : Nat :=
  if mesesConEmpleador ≥ 13 then (sueldoCentavos * 833) / 10000 else 0

/-- Requisitos de jubilación ordinaria por vejez IESS (Arts. 185 y 188 LSS + Res. C.D. 100 / C.D. 554):
    - Sin límite de edad: `≥ 480` imposiciones (`40` años, Art. 185 LSS)
    - `≥ 60` años: `≥ 360` imposiciones (`30` años, Art. 185 LSS)
    - `≥ 65` años: `≥ 180` imposiciones (`15` años, Art. 188 LSS / Res. C.D. 100)
    - `≥ 70` años: `≥ 120` imposiciones (`10` años, Res. C.D. 100 / C.D. 554) -/
def cumpleJubilacionOrdinariaVejezIESS (edadAnios imposicionesMensuales : Nat) : Bool :=
  imposicionesMensuales ≥ 480 ||
  (edadAnios ≥ 60 && imposicionesMensuales ≥ 360) ||
  (edadAnios ≥ 65 && imposicionesMensuales ≥ 180) ||
  (edadAnios ≥ 70 && imposicionesMensuales ≥ 120)

/-- Coeficiente oficial IESS de jubilación por vejez en diezmilésimos (`10000 = 1,0000`).
    - `< 5` años: `0` (sin coeficiente)
    - `5..39` años: `4375 + 125 * (anios - 5)` (crece `+0,0125/año` hasta `0,8625` en 39 años)
    - `≥ 40` años: `10000` (`1,0000 = 100 %`, salto discreto `+0,1375`). -/
def coeficienteJubilacionIESSDiezmilesimos (aniosAportacion : Nat) : Nat :=
  if aniosAportacion < 5 then 0
  else if aniosAportacion ≥ 40 then 10000
  else 4375 + 125 * (aniosAportacion - 5)

/-- Pensión mensual estimada IESS en centavos a partir del promedio de los 5 mejores años. -/
def pensionMensualIESSCentavos (promedio5MejoresAniosCentavos aniosAportacion : Nat) : Nat :=
  (promedio5MejoresAniosCentavos * coeficienteJubilacionIESSDiezmilesimos aniosAportacion) / 10000

-- ============================================================================
-- 2. SRI — Impuesto a la Renta 2026 (en centavos exactos), Cargas Familiares y Sociedades
-- ============================================================================

structure TramoIR where
  fraccionBasicaCentavos : Nat
  excesoHastaCentavos : Option Nat
  impuestoFraccionBasicaCentavos : Nat
  pctExcedente : Nat
  deriving DecidableEq, Repr, BEq

/-- Tabla oficial SRI IR Personas Naturales 2026 (`Res. NAC-DGERCGC25-00000043`), en centavos exactos. -/
def tablaIRPersonasNaturales2026 : List TramoIR := [
  { fraccionBasicaCentavos := 0,        excesoHastaCentavos := some 1220800,  impuestoFraccionBasicaCentavos := 0,       pctExcedente := 0 },
  { fraccionBasicaCentavos := 1220800,  excesoHastaCentavos := some 1554900,  impuestoFraccionBasicaCentavos := 0,       pctExcedente := 5 },
  { fraccionBasicaCentavos := 1554900,  excesoHastaCentavos := some 2018800,  impuestoFraccionBasicaCentavos := 16700,   pctExcedente := 10 },
  { fraccionBasicaCentavos := 2018800,  excesoHastaCentavos := some 2670000,  impuestoFraccionBasicaCentavos := 63100,   pctExcedente := 12 },
  { fraccionBasicaCentavos := 2670000,  excesoHastaCentavos := some 3513600,  impuestoFraccionBasicaCentavos := 141200,  pctExcedente := 15 },
  { fraccionBasicaCentavos := 3513600,  excesoHastaCentavos := some 4657500,  impuestoFraccionBasicaCentavos := 267800,  pctExcedente := 20 },
  { fraccionBasicaCentavos := 4657500,  excesoHastaCentavos := some 6200500,  impuestoFraccionBasicaCentavos := 496500,  pctExcedente := 25 },
  { fraccionBasicaCentavos := 6200500,  excesoHastaCentavos := some 8267900,  impuestoFraccionBasicaCentavos := 882300,  pctExcedente := 30 },
  { fraccionBasicaCentavos := 8267900,  excesoHastaCentavos := some 10995600, impuestoFraccionBasicaCentavos := 1502500, pctExcedente := 35 },
  { fraccionBasicaCentavos := 10995600, excesoHastaCentavos := none,          impuestoFraccionBasicaCentavos := 2457200, pctExcedente := 37 }
]

/-- Evalúa el impuesto causado en centavos sobre una base imponible en centavos exactos. -/
def evaluarTablaIRCentavos : List TramoIR → Nat → Nat
  | [], _ => 0
  | t :: ts, baseCentavos =>
    let enTramo : Bool := match t.excesoHastaCentavos with
      | some sup => decide (baseCentavos ≤ sup)
      | none => true
    if enTramo then
      t.impuestoFraccionBasicaCentavos +
        ((baseCentavos - t.fraccionBasicaCentavos) * t.pctExcedente) / 100
    else
      evaluarTablaIRCentavos ts baseCentavos

def irCausado2026Centavos (baseImponibleCentavos : Nat) : Nat :=
  evaluarTablaIRCentavos tablaIRPersonasNaturales2026 baseImponibleCentavos

/-- Número máximo de Canastas Familiares Básicas (CFB) para rebaja de gastos personales
    según número de cargas familiares (Art. 10-innum-2 LRTI vigente). -/
def numeroCFBSoloCargas (cargasFamiliares : Nat) : Nat :=
  match cargasFamiliares with
  | 0 => 7
  | 1 => 9
  | 2 => 11
  | 3 => 14
  | 4 => 17
  | _ => 20

/-- Rebaja IR por gastos personales en centavos (`18 %` del menor entre gastos reales y tope CFB). -/
def rebajaGastosPersonalesCentavos (gastosPersonalesCentavos cfbCentavos cargasFamiliares : Nat) : Nat :=
  let tope := numeroCFBSoloCargas cargasFamiliares * cfbCentavos
  let baseRebaja := if gastosPersonalesCentavos ≤ tope then gastosPersonalesCentavos else tope
  (baseRebaja * 18) / 100

/-- Impuesto a la renta neto a pagar tras aplicar rebaja por cargas familiares (`max(0, causado - rebaja)`). -/
def irNeto2026Centavos (baseImponibleCentavos gastosPersonalesCentavos cfbCentavos cargasFamiliares : Nat) : Nat :=
  irCausado2026Centavos baseImponibleCentavos -
    rebajaGastosPersonalesCentavos gastosPersonalesCentavos cfbCentavos cargasFamiliares

/-- Régimen de tarifa societaria del Impuesto a la Renta (Art. 37 LRTI). -/
inductive RegimenSocietarioLRTI where
  | general25
  | paraisoFiscalOIncumplimiento28
  | microPequenaOExportadorHabitual22
  deriving DecidableEq, Repr, BEq

def tarifaSocietariaPct : RegimenSocietarioLRTI → Nat
  | .general25 => 25
  | .paraisoFiscalOIncumplimiento28 => 28
  | .microPequenaOExportadorHabitual22 => 22

def irSociedadesCentavos (utilidadGravableCentavos : Nat) (reg : RegimenSocietarioLRTI) : Nat :=
  (utilidadGravableCentavos * tarifaSocietariaPct reg) / 100

-- ============================================================================
-- 3. CNE — Asignación Proporcional de Escaños (D'Hondt vigente vs. Webster 2020–jul. 2025)
-- ============================================================================

inductive MetodoAsignacionCNE where
  | dhondt   -- Divisores 1, 2, 3, 4... (Art. 164 Código Democracia VIGENTE desde reforma 24-07-2025, R.O. 2S 88)
  | webster  -- Divisores impares 1, 3, 5, 7... (vigente 2020–jul. 2025; aplicado en elecciones feb. 2025)
  deriving DecidableEq, Repr, BEq

def divisorSegunMetodo (metodo : MetodoAsignacionCNE) (escanosActuales : Nat) : Nat :=
  match metodo with
  | .webster => 2 * escanosActuales + 1
  | .dhondt => escanosActuales + 1

/-- Selecciona el índice ganador del siguiente escaño mediante comparación exacta por
    multiplicación cruzada (`votos_cand * div_mejor > votos_mejor * div_cand`), sin flotantes. -/
def indiceMejorCocienteAux (metodo : MetodoAsignacionCNE)
    (pares : List (Nat × Nat)) (idx bestIdx bestV bestD : Nat) : Nat :=
  match pares with
  | [] => bestIdx
  | (v, s) :: rest =>
    let d := divisorSegunMetodo metodo s
    if v * bestD > bestV * d then
      indiceMejorCocienteAux metodo rest (idx + 1) idx v d
    else
      indiceMejorCocienteAux metodo rest (idx + 1) bestIdx bestV bestD

def indiceMejorCociente (metodo : MetodoAsignacionCNE) (pares : List (Nat × Nat)) : Nat :=
  match pares with
  | [] => 0
  | (v0, s0) :: rest =>
    indiceMejorCocienteAux metodo rest 1 0 v0 (divisorSegunMetodo metodo s0)

def incrementarEnIndice : List (Nat × Nat) → Nat → List (Nat × Nat)
  | [], _ => []
  | (v, s) :: rest, 0 => (v, s + 1) :: rest
  | p :: rest, n + 1 => p :: incrementarEnIndice rest n

def asignarEscanosIter (metodo : MetodoAsignacionCNE)
    (pares : List (Nat × Nat)) : Nat → List (Nat × Nat)
  | 0 => pares
  | k + 1 =>
    let ganador := indiceMejorCociente metodo pares
    asignarEscanosIter metodo (incrementarEnIndice pares ganador) k

def sumaNatList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumaNatList xs

/-- Asigna `numEscanos` entre las listas con votos dados según `dhondt` o `webster`.
    Si ninguna lista tiene votos (`sumaNatList votos == 0`), no adjudica escaños (devuelve ceros). -/
def asignarEscanosCNE (metodo : MetodoAsignacionCNE) (votos : List Nat) (numEscanos : Nat) :
    List Nat :=
  if sumaNatList votos == 0 then
    votos.map (fun _ => 0)
  else
    let inicial := votos.map (fun v => (v, 0))
    (asignarEscanosIter metodo inicial numEscanos).map Prod.snd

/-- Porcentaje entero redondeado mitad-arriba en puntos básicos (`10000 = 100,00 %`):
    `(2 * parte * 10000 + total) / (2 * total)`. -/
def porcentajeBps (parte total : Nat) : Nat :=
  if total == 0 then 0 else (2 * parte * 10000 + total) / (2 * total)

-- Lemas auxiliares para el teorema universal de conservación exacta de escaños

private theorem indiceMejorCocienteAux_lt (metodo : MetodoAsignacionCNE) :
    ∀ (rest : List (Nat × Nat)) (idx bestIdx bestV bestD : Nat),
      bestIdx < idx →
      indiceMejorCocienteAux metodo rest idx bestIdx bestV bestD < idx + rest.length
  | [], _, _, _, _, h => by simpa [indiceMejorCocienteAux] using h
  | (v, s) :: rest, idx, bestIdx, bestV, bestD, h => by
    unfold indiceMejorCocienteAux
    dsimp only
    split
    · have ih := indiceMejorCocienteAux_lt metodo rest (idx + 1) idx v (divisorSegunMetodo metodo s) (by omega)
      simp only [List.length_cons] at *
      omega
    · have ih := indiceMejorCocienteAux_lt metodo rest (idx + 1) bestIdx bestV bestD (by omega)
      simp only [List.length_cons] at *
      omega

private theorem indiceMejorCociente_lt (metodo : MetodoAsignacionCNE)
    (pares : List (Nat × Nat)) (hne : pares ≠ []) :
    indiceMejorCociente metodo pares < pares.length := by
  cases pares with
  | nil => contradiction
  | cons hd tl =>
    rcases hd with ⟨v0, s0⟩
    have h := indiceMejorCocienteAux_lt metodo tl 1 0 v0 (divisorSegunMetodo metodo s0) (by omega)
    simp only [indiceMejorCociente, List.length_cons] at *
    omega

private theorem incrementarEnIndice_length :
    ∀ (l : List (Nat × Nat)) (i : Nat), (incrementarEnIndice l i).length = l.length
  | [], _ => rfl
  | _ :: _, 0 => rfl
  | _ :: rest, n + 1 => by
    simp [incrementarEnIndice, incrementarEnIndice_length rest n]

private theorem incrementarEnIndice_ne_nil :
    ∀ (l : List (Nat × Nat)) (i : Nat), l ≠ [] → incrementarEnIndice l i ≠ []
  | [], _, h => absurd rfl h
  | _ :: _, 0, _ => by simp [incrementarEnIndice]
  | _ :: _, _ + 1, _ => by simp [incrementarEnIndice]

private theorem suma_incrementarEnIndice :
    ∀ (l : List (Nat × Nat)) (i : Nat),
      i < l.length →
      sumaNatList ((incrementarEnIndice l i).map Prod.snd) = sumaNatList (l.map Prod.snd) + 1
  | [], _, h => by simp at h
  | (_, s) :: rest, 0, _ => by
    simp [incrementarEnIndice, sumaNatList]
    omega
  | (_, s) :: rest, n + 1, h => by
    simp only [List.length_cons] at h
    have ih := suma_incrementarEnIndice rest n (by omega)
    simp only [incrementarEnIndice, List.map_cons, sumaNatList]
    omega

private theorem suma_asignarEscanosIter (metodo : MetodoAsignacionCNE) :
    ∀ (k : Nat) (pares : List (Nat × Nat)),
      pares ≠ [] →
      sumaNatList ((asignarEscanosIter metodo pares k).map Prod.snd) =
        sumaNatList (pares.map Prod.snd) + k
  | 0, pares, _ => by simp [asignarEscanosIter]
  | k + 1, pares, hne => by
    unfold asignarEscanosIter
    dsimp only
    have hlt := indiceMejorCociente_lt metodo pares hne
    have hne' := incrementarEnIndice_ne_nil pares (indiceMejorCociente metodo pares) hne
    have ih := suma_asignarEscanosIter metodo k (incrementarEnIndice pares (indiceMejorCociente metodo pares)) hne'
    have hinc := suma_incrementarEnIndice pares (indiceMejorCociente metodo pares) hlt
    omega

private theorem suma_inicial_ceros :
    ∀ (votos : List Nat), sumaNatList ((votos.map (fun v => (v, 0))).map Prod.snd) = 0
  | [] => rfl
  | _ :: vs => by
    simp only [List.map_cons, sumaNatList, Nat.zero_add]
    exact suma_inicial_ceros vs

-- ============================================================================
-- 4. LOEP — Contrato Formal de Empresas Públicas (Art. 5 y Art. 47 LOEP + DG 7.ª LOSEP)
-- ============================================================================

inductive ActoCreacionLOEP where
  | decretoEjecutivo
  | ordenanzaGAD
  | resolucionUniversitaria
  | escrituraPublicaConjunta    -- Art. 5 num. 3 LOEP (Función Ejecutiva + GADs)
  | acuerdoMinisterialInvalido
  deriving DecidableEq, Repr, BEq

structure EmpresaPublicaLOEP where
  id : String
  tipoEP : TipoInstitucion
  actoCreacion : ActoCreacionLOEP
  sujetaControlCGE : Bool
  ejercePotestadTributaria : Bool
  rmuMaximaCentavos : Nat
  deriving DecidableEq, Repr, BEq

/-- Valida conformidad estructural de una Empresa Pública bajo LOEP Arts. 5 y 47 + CRE Art. 315
    + Disposición General Séptima LOSEP (`rmuMaxima < 507200`, estrictamente inferior al Presidente). -/
def empresaPublicaConformeLOEP (ep : EmpresaPublicaLOEP) : Bool :=
  let creacionValida := match ep.tipoEP, ep.actoCreacion with
    | .empresaPublicaEjecutiva, .decretoEjecutivo => true
    | .empresaPublicaEjecutiva, .escrituraPublicaConjunta => true
    | .empresaPublicaGAD, .ordenanzaGAD => true
    | .empresaPublicaGAD, .escrituraPublicaConjunta => true
    | .empresaPublicaUniversitaria, .resolucionUniversitaria => true
    | _, _ => false
  creacionValida &&
  ep.sujetaControlCGE &&
  !ep.ejercePotestadTributaria &&
  ep.rmuMaximaCentavos < 507200

-- ============================================================================
-- Teoremas formales del Pilar 4 Motores Ciudadanos (kernel Lean 4.36.0)
-- ============================================================================

/-- Teorema universal de conservación exacta de escaños: para cualquier método (`dhondt` o
    `webster`), cualquier lista no vacía con votos positivos y cualquier número `k` de escaños,
    la suma de escaños asignados es exactamente `k`. -/
theorem cne_conservacion_universal_escanos :
    ∀ (metodo : MetodoAsignacionCNE) (votos : List Nat) (k : Nat),
      votos ≠ [] →
      sumaNatList votos > 0 →
      sumaNatList (asignarEscanosCNE metodo votos k) = k := by
  intro metodo votos k hne hpos
  have hnz : (sumaNatList votos == 0) = false := by
    cases h : sumaNatList votos with
    | zero => omega
    | succ _ => rfl
  unfold asignarEscanosCNE
  simp only [hnz, Bool.false_eq_true, ↓reduceIte]
  have hmap_ne : votos.map (fun v => (v, 0)) ≠ [] := by
    cases votos with
    | nil => contradiction
    | cons _ _ => simp
  rw [suma_asignarEscanosIter metodo k _ hmap_ne, suma_inicial_ceros votos]
  omega

theorem iess_aportes_y_coeficientes_salto_40_anios :
    aporteDesglosadoIESSCentavos 100000 .privadoDependencia = (9450, 11150) ∧
    aporteDesglosadoIESSCentavos 100000 .publicoLOSEPLOEP = (11450, 9150) ∧
    aporteDesglosadoIESSCentavos 100000 .voluntarioIndependiente = (17600, 0) ∧
    fondoReservaMensualCentavos 100000 12 = 0 ∧
    fondoReservaMensualCentavos 100000 13 = 8330 ∧
    cumpleJubilacionOrdinariaVejezIESS 58 480 = true ∧
    cumpleJubilacionOrdinariaVejezIESS 59 360 = false ∧
    cumpleJubilacionOrdinariaVejezIESS 60 360 = true ∧
    cumpleJubilacionOrdinariaVejezIESS 65 180 = true ∧
    cumpleJubilacionOrdinariaVejezIESS 70 120 = true ∧
    coeficienteJubilacionIESSDiezmilesimos 5 = 4375 ∧
    coeficienteJubilacionIESSDiezmilesimos 30 = 7500 ∧
    coeficienteJubilacionIESSDiezmilesimos 39 = 8625 ∧
    coeficienteJubilacionIESSDiezmilesimos 40 = 10000 ∧
    coeficienteJubilacionIESSDiezmilesimos 40 - coeficienteJubilacionIESSDiezmilesimos 39 = 1375 ∧
    pensionMensualIESSCentavos 100000 30 = 75000 := by
  decide +kernel

theorem sri_ir_2026_cargas_familiares_y_sociedades :
    irCausado2026Centavos 1220800 = 0 ∧
    irCausado2026Centavos 1220850 = 2 ∧
    irCausado2026Centavos 1220900 = 5 ∧
    irCausado2026Centavos 2000000 = 61210 ∧
    irCausado2026Centavos 11000000 = 2458828 ∧
    -- Micro-discontinuidad sub-dólar oficial Res. NAC-DGERCGC25-00000043 por redondeo en tabla ($26.700 vs $26.701)
    irCausado2026Centavos 2670000 = 141244 ∧
    irCausado2026Centavos 2670100 = 141215 ∧
    rebajaGastosPersonalesCentavos 1000000 80000 0 = 100800 ∧
    rebajaGastosPersonalesCentavos 1000000 80000 2 = 158400 ∧
    irNeto2026Centavos 2000000 500000 80000 0 = 0 ∧
    irSociedadesCentavos 10000000 .general25 = 2500000 ∧
    irSociedadesCentavos 10000000 .paraisoFiscalOIncumplimiento28 = 2800000 ∧
    irSociedadesCentavos 10000000 .microPequenaOExportadorHabitual22 = 2200000 := by
  decide +kernel

theorem cne_webster_vs_dhondt_santo_domingo_y_anomalia_asamblea :
    -- Ejemplo 4 escaños de Santo Domingo: Webster (feb. 2025) vs. D'Hondt (vigente desde jul. 2025)
    let votosSD := [120000, 48000, 35000, 20000]
    let escW := asignarEscanosCNE .webster votosSD 4
    let escD := asignarEscanosCNE .dhondt votosSD 4
    escW = [2, 1, 1, 0] ∧
    escD = [3, 1, 0, 0] ∧
    asignarEscanosCNE .dhondt [0, 0] 4 = [0, 0] ∧
    -- Validación cruzada con CodigoDemocracia.lean: 151 (CNE 2025) vs. 149 (CRE Art. 118 literal)
    totalAsambleaCNE2025ConDMQ = 151 ∧
    totalAsambleaLiteralCRE118 = 149 ∧
    escanosPorCircunscripcionArt150 492969 = 4 ∧
    -- Discrepancia aritmética portal Asamblea Nacional (redondeo exacto mitad-arriba):
    -- 68/151 = 45,03 % (4503 bps), 83/151 = 54,97 % (5497 bps), suma = 100,00 %;
    -- el 43,71 % publicado en web corresponde a 66/151 (4371 bps).
    porcentajeBps 68 151 = 4503 ∧
    porcentajeBps 83 151 = 5497 ∧
    porcentajeBps 68 151 + porcentajeBps 83 151 = 10000 ∧
    porcentajeBps 66 151 = 4371 := by
  decide +kernel

theorem loep_empresas_publicas_creacion_y_limites :
    let epmapa : EmpresaPublicaLOEP := {
      id := "ep-emapa-sd", tipoEP := .empresaPublicaGAD, actoCreacion := .ordenanzaGAD,
      sujetaControlCGE := true, ejercePotestadTributaria := false, rmuMaximaCentavos := 324700
    }
    let epMixtaPublica : EmpresaPublicaLOEP := {
      epmapa with actoCreacion := .escrituraPublicaConjunta
    }
    let epTributariaIlegal : EmpresaPublicaLOEP := { epmapa with ejercePotestadTributaria := true }
    let epCreacionIlegal : EmpresaPublicaLOEP := { epmapa with actoCreacion := .acuerdoMinisterialInvalido }
    let epIgualPresidente : EmpresaPublicaLOEP := { epmapa with rmuMaximaCentavos := 507200 }
    empresaPublicaConformeLOEP epmapa = true ∧
    empresaPublicaConformeLOEP epMixtaPublica = true ∧
    empresaPublicaConformeLOEP epTributariaIlegal = false ∧
    empresaPublicaConformeLOEP epCreacionIlegal = false ∧
    empresaPublicaConformeLOEP epIgualPresidente = false := by
  decide +kernel

end LeyesEc.Operacion.Ciudadania
