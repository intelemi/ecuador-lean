import LeyesEc.Jerarquia

/-!
# LeyesEc.Fase7B.Comun — Tipos base puros para Fase 7B (Peldaño 2 + Peldaño 3 + CC + L4)

Base común pura en Lean 4.36.0 (sin Mathlib, sin pruebas pendientes, sin postulados externos, sin evaluación nativa externa)
compartida por:
- Peldaño 2 (`tier: artesanal-neon`, sub-catálogos `2A`–`2E`)
- Peldaño 3 Nivel A (`tier: artesanal-neon`, 20 códigos y leyes orgánicas estructurales)
- Peldaño 3 Nivel B (`tier: autoformalizado-hydrogen-auditado`, 125 leyes orgánicas auditadas)
- Precedencia contextual bitemporal de sentencias CC moduladas/diferidas
- Auditoría de las 2.148 abstenciones L4 y benchmark semántico
-/

namespace LeyesEc.Fase7B

open LeyesEc.Jerarquia

-- ============================================================================
-- 1. Etiquetado epistemológico honesto de formalización
-- ============================================================================

/-- Origen y nivel de rigor verificable de cada módulo de Fase 7B. -/
inductive TierFormalizacion where
  | artesanalNeon
  | autoformalizadoHydrogenAuditado
  | pendiente
  deriving DecidableEq, Repr, BEq

def etiquetaTier : TierFormalizacion → String
  | .artesanalNeon => "artesanal-neon"
  | .autoformalizadoHydrogenAuditado => "autoformalizado-hydrogen-auditado"
  | .pendiente => "pendiente"

-- ============================================================================
-- 2. Unidades físicas, temporales y monetarias tipadas
-- ============================================================================

structure Dias where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure Horas where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure Meses where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

structure Anios where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Montos en centavos de dólar estadounidense (`100` = USD `1.00`). -/
structure CentavosUSD where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Montos enteros en dólares estadounidenses. -/
structure DolaresUSD where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Puntos base (`100` bps = `1.00 %`, `10000` bps = `100.00 %`). -/
structure PuntosBase where
  valor : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Cantidad en Salarios Básicos Unificados (SBU). -/
structure SBU where
  cantidad : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Fecha calendario exacta `(anio, mes, dia)` para cómputos bitemporales y ventanas legales. -/
structure FechaCalendario where
  anio : Nat
  mes : Nat
  dia : Nat
  deriving DecidableEq, Repr, BEq, Ord

/-- Conversión a entero compacto `YYYYMMDD` compatible con `LeyesEc.Jerarquia.IntervaloBitemporal`. -/
def fechaAEntero (f : FechaCalendario) : Nat :=
  f.anio * 10000 + f.mes * 100 + f.dia

/-- Comparación cronológica exacta `a ≤ b`. -/
def fechaLe (a b : FechaCalendario) : Bool :=
  decide (fechaAEntero a ≤ fechaAEntero b)

/-- Comparación cronológica estricta `a < b`. -/
def fechaLt (a b : FechaCalendario) : Bool :=
  decide (fechaAEntero a < fechaAEntero b)

/-- Verifica que `f` pertenezca al intervalo cerrado `[inicio, fin]`. -/
def fechaEnVentana (f inicio fin : FechaCalendario) : Bool :=
  fechaLe inicio f && fechaLe f fin

-- ============================================================================
-- 3. Frontera honesta de formalización y taxonomía exhaustiva por unidad
-- ============================================================================

/-- Frontera explícita de abstención cuando una unidad normativa contiene un estándar
    jurídico abierto o concepto jurídico indeterminado genuino que no debe fabricarse
    como constante numérica artificial. -/
structure FormalisationBoundary where
  unidadId : String
  conceptoIndeterminado : String
  motivoAbstencion : String
  autoridadInterprete : String
  deriving DecidableEq, Repr, BEq

/-- Taxonomía obligatoria para clasificar el 100 % de las unidades de cada ley. -/
inductive CategoriaNormativa where
  | definicion
  | regla_determinista
  | regla_derrotable
  | regla_mixta
  | estandar_abierto (frontera : FormalisationBoundary)
  | no_operativa
  | pendiente_granular
  deriving DecidableEq, Repr, BEq

/-- Registro auditable por unidad normativa (artículo o disposición). -/
structure EntradaClasificacion where
  unidadId : String
  categoria : CategoriaNormativa
  resumen : String
  funcionesAsociadas : List String
  deriving DecidableEq, Repr, BEq

/-- Verifica que cada unidad oficial del corpus aparezca exactamente una vez en la clasificación. -/
def verificarCoberturaExacta (unidadesOficiales : List String)
    (clasificacion : List EntradaClasificacion) : Bool :=
  let ids := clasificacion.map (·.unidadId)
  ids.length == unidadesOficiales.length &&
  unidadesOficiales.all (fun u => ids.count u == 1)

/-- Metadatos auditables por módulo normativo de Peldaño 3. -/
structure MetadatosLey7B where
  slug : String
  peldano : Peldano425
  tier : TierFormalizacion
  totalUnidades : Nat
  fechaVigenciaDesde : Nat
  fechaConocimiento : Nat
  deriving DecidableEq, Repr, BEq

-- ============================================================================
-- 4. Aritmética entera exacta sin doble truncamiento
-- ============================================================================

/-- Cálculo entero exacto de porcentaje en puntos base (`monto * bps / 10000`). -/
def aplicarPuntosBase (monto : Nat) (bps : PuntosBase) : Nat :=
  (monto * bps.valor) / 10000

/-- Prorrateo entero exacto en una sola división (`monto * bps * dias / (10000 * baseDias)`),
    evitando doble truncamiento; si `baseDias = 0` devuelve `0`. -/
def aplicarPuntosBaseProrrateo (monto : Nat) (bps : PuntosBase)
    (diasTranscurridos baseDiasAnuales : Nat) : Nat :=
  if baseDiasAnuales == 0 then 0
  else (monto * bps.valor * diasTranscurridos) / (10000 * baseDiasAnuales)

-- ============================================================================
-- 5. Primitivas de autómatas procesales (plazos, términos y caducidades)
-- ============================================================================

/-- Estado discreto de un plazo o término procesal en procedimientos judiciales/administrativos. -/
inductive EstadoPlazoProcesal where
  | pendiente
  | enTermino
  | vencidoExtemporaneo
  | suspendido
  | caducado
  deriving DecidableEq, Repr, BEq

/-- Evalúa un plazo procesal determinista con soporte explícito de suspensión. -/
def evaluarPlazoProcesal (diasTranscurridos diasSuspension plazoMaximo : Dias)
    (suspendido : Bool) : EstadoPlazoProcesal :=
  if suspendido then .suspendido
  else
    let efectivos := diasTranscurridos.valor - diasSuspension.valor
    if efectivos == 0 then .pendiente
    else if efectivos ≤ plazoMaximo.valor then .enTermino
    else .vencidoExtemporaneo

/-- Evalúa la caducidad de una potestad sancionadora, revisora o instancia procesal. -/
def evaluarCaducidadProcesal (diasInactividad limiteCaducidad : Dias)
    (interrumpida : Bool) : EstadoPlazoProcesal :=
  if interrumpida then .enTermino
  else if diasInactividad.valor ≥ limiteCaducidad.valor then .caducado
  else .enTermino

-- ============================================================================
-- 6. Propiedades kernel de la base común
-- ============================================================================

theorem aplicarPuntosBase_monotono :
    ∀ (m1 m2 : Nat) (bps : PuntosBase),
      m1 ≤ m2 → aplicarPuntosBase m1 bps ≤ aplicarPuntosBase m2 bps := by
  intro m1 m2 bps h
  unfold aplicarPuntosBase
  exact Nat.div_le_div_right (Nat.mul_le_mul_right bps.valor h)

theorem aplicarPuntosBaseProrrateo_sin_doble_truncamiento :
    ∀ (monto : Nat) (bps : PuntosBase) (dias base : Nat),
      base > 0 →
      (aplicarPuntosBase monto bps * dias) / base ≤
      aplicarPuntosBaseProrrateo monto bps dias base := by
  intro monto bps dias base hbase
  unfold aplicarPuntosBase aplicarPuntosBaseProrrateo
  have hne : (base == 0) = false := by
    cases base with
    | zero => omega
    | succ _ => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [Nat.le_div_iff_mul_le (by omega : 0 < 10000 * base)]
  have h1 : (monto * bps.valor / 10000) * 10000 ≤ monto * bps.valor :=
    Nat.div_mul_le_self (monto * bps.valor) 10000
  have h2 : ((monto * bps.valor / 10000) * dias / base) * base ≤ (monto * bps.valor / 10000) * dias :=
    Nat.div_mul_le_self _ base
  have h3 : ((monto * bps.valor / 10000) * dias / base) * (10000 * base) =
      (((monto * bps.valor / 10000) * dias / base) * base) * 10000 := by
    rw [Nat.mul_comm 10000 base, Nat.mul_assoc]
  have h4 : ((monto * bps.valor / 10000) * dias) * 10000 =
      ((monto * bps.valor / 10000) * 10000) * dias := by
    rw [Nat.mul_assoc, Nat.mul_comm dias 10000, ← Nat.mul_assoc]
  have h5 : (((monto * bps.valor / 10000) * dias / base) * base) * 10000 ≤
      ((monto * bps.valor / 10000) * dias) * 10000 :=
    Nat.mul_le_mul_right 10000 h2
  have h6 : ((monto * bps.valor / 10000) * 10000) * dias ≤ (monto * bps.valor) * dias :=
    Nat.mul_le_mul_right dias h1
  omega

theorem evaluarCaducidadProcesal_interrumpida_no_caduca :
    ∀ (d lim : Dias), evaluarCaducidadProcesal d lim true = .enTermino := by
  intro d lim
  rfl

theorem fechaLe_reflexiva :
    ∀ (f : FechaCalendario), fechaLe f f = true := by
  intro f
  unfold fechaLe
  simp

end LeyesEc.Fase7B
