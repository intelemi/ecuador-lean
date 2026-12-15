import LeyesEc.Fase7B.Peldano2.Inventario2A

/-!
# LeyesEc.Fase7B.Peldano2.ComunidadAndina2C — Sub-catálogo 2C (Derecho Comunitario Andino)

`tier`: `artesanal-neon`.
Formaliza el ordenamiento jurídico supranacional de la Comunidad Andina (Acuerdo de Cartagena,
Decisiones 486 Propiedad Industrial, 578 Doble Tributación, 584 Seguridad y Salud en el Trabajo,
571 Valor en Aduana y 848 Armonización de Regímenes Aduaneros), con los principios jurídicos
verificados en kernel de **aplicación directa**, **preeminencia (desplazamiento sin derogación)**
y **complemento indispensable** frente a leyes internas de Peldaños 3–8.
-/

namespace LeyesEc.Fase7B.Peldano2.ComunidadAndina2C

open LeyesEc.Jerarquia
open LeyesEc.Fase7B

/-- Efecto jurídico exacto de la primacía comunitaria andina frente a una norma interna
    incompatible (Peldaños 3 a 8): la norma interna queda INAPPLICADA/DESPLAZADA en el caso
    concreto, sin ser formalmente derogada del ordenamiento interno. -/
inductive EfectoPrimaciaCAN where
  | aplicaDecisionCANDesplazaInterna
  | aplicaNormaInternaComplementoIndispensable
  | sujetaAControlConstitucionalCRE
  deriving DecidableEq, Repr, BEq

def resolverColisionCANvsInterna (peldanoInterna : Peldano425)
    (materiaReguladaPorDecisionCAN contradiceDecisionCAN : Bool) : EfectoPrimaciaCAN :=
  if peldanoInterna == .constitucion then
    .sujetaAControlConstitucionalCRE
  else if materiaReguladaPorDecisionCAN && contradiceDecisionCAN then
    .aplicaDecisionCANDesplazaInterna
  else
    .aplicaNormaInternaComplementoIndispensable

-- ============================================================================
-- Decisión 486 CAN — Régimen Común sobre Propiedad Industrial
-- ============================================================================

def duracionPatenteInvencionD486 : Anios := ⟨20⟩
def duracionModeloUtilidadD486 : Anios := ⟨10⟩
def duracionDisenoIndustrialD486 : Anios := ⟨10⟩
def duracionRegistroMarcaD486 : Anios := ⟨10⟩
def plazoCancelacionFaltaUsoMarcaD486 : Anios := ⟨3⟩
def plazoOposicionMarcaD486 : Dias := ⟨30⟩

/-- Art. 50 Decisión 486 CAN: toda patente de invención tiene un plazo improrrogable de 20 años
    contados desde la fecha de presentación de la solicitud. -/
def patenteVigenteD486 (aniosDesdeSolicitud : Anios) : Bool :=
  decide (aniosDesdeSolicitud.valor ≤ duracionPatenteInvencionD486.valor)

/-- Art. 165 Decisión 486 CAN: procede cancelación de marca por falta de uso cuando no se ha
    usado en ningún País Miembro durante los 3 años consecutivos precedentes sin motivo justificado. -/
def procedeCancelacionMarcaFaltaUsoD486 (aniosSinUsoEnCAN : Anios) (motivoJustificado : Bool) : Bool :=
  decide (aniosSinUsoEnCAN.valor ≥ plazoCancelacionFaltaUsoMarcaD486.valor) && !motivoJustificado

/-- Art. 146 Decisión 486 CAN: oposición marcaria dentro de los 30 días siguientes a la publicación. -/
def oposicionMarcaOportunaD486 (diasDesdePublicacion : Dias) : Bool :=
  decide (diasDesdePublicacion.valor ≤ plazoOposicionMarcaD486.valor)

-- ============================================================================
-- Decisión 578 CAN — Régimen para Evitar la Doble Tributación (Principio de Fuente)
-- ============================================================================

inductive PaisMiembroCAN where
  | ecuador
  | colombia
  | peru
  | bolivia
  | terceroNoCAN
  deriving DecidableEq, Repr, BEq

def esPaisMiembroCAN : PaisMiembroCAN → Bool
  | .terceroNoCAN => false
  | _ => true

/-- Art. 3 Decisión 578 CAN: las rentas de cualquier naturaleza solo son gravables en el País
    Miembro en que tengan su fuente productora; los demás Países Miembros deben considerarlas
    EXONERADAS (desplazando el principio de renta mundial de la LRTI en operaciones intra-CAN). -/
def gravableEnPaisDomicilioD578 (paisFuente paisDomicilio : PaisMiembroCAN)
    (esExcepcionArt3D578 : Bool) : Bool :=
  if esPaisMiembroCAN paisFuente && esPaisMiembroCAN paisDomicilio &&
     paisFuente != paisDomicilio && !esExcepcionArt3D578 then
    false
  else
    true

-- ============================================================================
-- Decisión 584 CAN — Seguridad y Salud en el Trabajo + Decisión 571 Valor en Aduana
-- ============================================================================

/-- Art. 11 Decisión 584 CAN: obligación inexcusable del empleador de garantizar condiciones
    de seguridad y salud (evaluación de riesgos, equipo de protección gratuito y vigilancia). -/
def cumpleObligacionEmpleadorD584 (evaluacionRiesgos eppGratuito vigilanciaSalud : Bool) : Bool :=
  evaluacionRiesgos && eppGratuito && vigilanciaSalud

/-- Art. 3 Decisión 571 CAN: orden jerárquico estricto de los 6 métodos de valoración aduanera
    (1 = Valor de Transacción es obligatorio salvo descarte motivado). -/
inductive MetodoValoracionAduanaD571 where
  | m1ValorTransaccion
  | m2MercanciasIdenticas
  | m3MercanciasSimilares
  | m4ValorDeductivo
  | m5ValorReconstruido
  | m6UltimoRecurso
  deriving DecidableEq, Repr, BEq

def ordenMetodoD571 : MetodoValoracionAduanaD571 → Nat
  | .m1ValorTransaccion => 1
  | .m2MercanciasIdenticas => 2
  | .m3MercanciasSimilares => 3
  | .m4ValorDeductivo => 4
  | .m5ValorReconstruido => 5
  | .m6UltimoRecurso => 6

def valoracionAduaneraValidaD571 (metodoAplicado : MetodoValoracionAduanaD571)
    (valorTransaccionAceptable : Bool) : Bool :=
  if valorTransaccionAceptable then metodoAplicado == .m1ValorTransaccion
  else ordenMetodoD571 metodoAplicado ≥ 2

-- ============================================================================
-- Decisión 848 CAN — Actualización de Armonización de Regímenes Aduaneros
-- ============================================================================

/-- Art. 25 Decisión 848 CAN: depósito temporal de mercancías en zona primaria aduanera
    sujeto a plazo armonizado máximo de `30` días calendario (salvo prórroga motivada). -/
def plazoDepositoTemporalD848 : Dias := ⟨30⟩

def depositoTemporalEnPlazoD848 (diasEnDeposito : Dias) (prorrogaAutorizada : Bool) : Bool :=
  prorrogaAutorizada || decide (diasEnDeposito.valor ≤ plazoDepositoTemporalD848.valor)

-- ============================================================================
-- Teoremas kernel (Peldaño 2C)
-- ============================================================================

theorem thm_primacia_can_desplaza_ley_organica_u_ordinaria_incompatible :
    ∀ (p : Peldano425),
      p ≠ .constitucion →
      resolverColisionCANvsInterna p true true = .aplicaDecisionCANDesplazaInterna := by
  intro p hne
  cases p
  · exact False.elim (hne rfl)
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl

theorem thm_decision578_evita_doble_tributacion_intra_can :
    ∀ (fuente dom : PaisMiembroCAN),
      esPaisMiembroCAN fuente = true →
      esPaisMiembroCAN dom = true →
      fuente ≠ dom →
      gravableEnPaisDomicilioD578 fuente dom false = false := by
  intro fuente dom hf hd hne
  cases fuente <;> cases dom <;> first | exact False.elim (hne rfl) | rfl | simp [esPaisMiembroCAN] at hf hd

theorem thm_decision486_plazos_exactos :
    patenteVigenteD486 ⟨20⟩ = true ∧
    patenteVigenteD486 ⟨21⟩ = false ∧
    procedeCancelacionMarcaFaltaUsoD486 ⟨2⟩ false = false ∧
    procedeCancelacionMarcaFaltaUsoD486 ⟨3⟩ false = true ∧
    procedeCancelacionMarcaFaltaUsoD486 ⟨5⟩ true = false ∧
    oposicionMarcaOportunaD486 ⟨30⟩ = true ∧
    oposicionMarcaOportunaD486 ⟨31⟩ = false ∧
    duracionModeloUtilidadD486 = ⟨10⟩ ∧
    duracionDisenoIndustrialD486 = ⟨10⟩ ∧
    duracionRegistroMarcaD486 = ⟨10⟩ := by
  decide

theorem thm_decision571_valor_transaccion_prioritario :
    ∀ (m : MetodoValoracionAduanaD571),
      valoracionAduaneraValidaD571 m true = true → m = .m1ValorTransaccion := by
  intro m h
  cases m <;> first | rfl | exact False.elim (Bool.false_ne_true h)

theorem thm_decision584_exige_epp_gratuito :
    ∀ (ev vig : Bool),
      cumpleObligacionEmpleadorD584 ev false vig = false := by
  intro ev vig
  cases ev <;> cases vig <;> rfl

theorem thm_decision848_deposito_temporal_30_dias :
    depositoTemporalEnPlazoD848 ⟨30⟩ false = true ∧
    depositoTemporalEnPlazoD848 ⟨31⟩ false = false ∧
    depositoTemporalEnPlazoD848 ⟨45⟩ true = true := by
  decide

end LeyesEc.Fase7B.Peldano2.ComunidadAndina2C
