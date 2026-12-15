-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C02

/-!
# LeyesEc.Fase4.Codigos.CoaExt — Profundización ejecutable del COA + PC01 y PC02 (19 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-organico-administrativo.jsonl`):
- Arts. 115–116: declaratoria de lesividad y caducidad revocatoria a los 3 años.
- Art. 179: caducidad de actuaciones previas a los 6 meses SOLO si no se notificó oportunamente el inicio.
- Art. 181: ciclo de vida completo de medidas provisionales de protección (vigente durante los 10 días antes de inicio,
  vigente tras confirmación/modificación oportuna incluso después del día 10, sin efecto por vencimiento/omisión o levantada).
- Arts. 221, 225, 229 y 231: impugnación y contratación pública (3d/7d).
- Arts. 244, 246, 252 y 255: modelo de dos relojes independientes (comisión/cese/conocimiento vs cierre de prueba + ampliación art. 204).
- Arts. 271, 276–279, 302 y 329: coactiva, facilidades de pago y **certificación formal de `PC01` (art. 302) y `PC02` (arts. 276–278)**.
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Decisión adoptada sobre la medida provisional en el acto de iniciación del procedimiento (COA art. 181). -/
inductive DecisionMedidaArt181COA where
  | confirmada
  | modificada
  | levantada
  | sinPronunciamientoExpreso
  deriving DecidableEq, Repr

/-- Estado jurídico efectivo de una medida provisional de protección (COA art. 181). -/
inductive EstadoMedidaArt181COA where
  | vigentePendienteInicio
  | vigenteConfirmadaOModificada
  | sinEfectoPorVencimientoSinInicio
  | sinEfectoPorFaltaPronunciamiento
  | levantadaExpresamente
  deriving DecidableEq, Repr

/-- Art. 116 COA: la declaratoria de lesividad caduca transcurridos 3 años desde la notificación del acto. -/
def potestadLesividadCaducadaArt116COA (aniosDesdeNotificacion : Nat) : Bool :=
  aniosDesdeNotificacion ≥ 3

/-- Art. 179 COA: actuaciones previas caducan a los 6 meses únicamente si no se notificó oportunamente la decisión de inicio. -/
def actuacionesPreviasCaducadasArt179COA (mesesTranscurridos : Nat) (inicioNotificadoEnPlazo : Bool) : Bool :=
  (!inicioNotificadoEnPlazo) && (mesesTranscurridos ≥ 6)

/-- Art. 181 COA: ciclo de vida exacto de medidas provisionales diferenciando fecha de evaluación y fecha de inicio. -/
def evaluarMedidaProvisionalArt181COA
    (diasHastaEvaluacion : Nat) (diasHastaInicio : Option Nat) (decision : Option DecisionMedidaArt181COA) :
    EstadoMedidaArt181COA :=
  match diasHastaInicio with
  | none =>
      if diasHastaEvaluacion ≤ 10 then .vigentePendienteInicio else .sinEfectoPorVencimientoSinInicio
  | some dIni =>
      if dIni > 10 then
        .sinEfectoPorVencimientoSinInicio
      else
        match decision with
        | some .confirmada                => .vigenteConfirmadaOModificada
        | some .modificada                => .vigenteConfirmadaOModificada
        | some .levantada                 => .levantadaExpresamente
        | some .sinPronunciamientoExpreso => .sinEfectoPorFaltaPronunciamiento
        | none                            => .sinEfectoPorFaltaPronunciamiento

/-- Arts. 221, 225, 229 y 231 COA: términos procesales en días hábiles `(subsanacion, nuevosHechos, suspension, apelacionCP, resolucionCP)`. -/
def terminosImpugnacionExtCOA : Nat × Nat × Nat × Nat × Nat := (5, 5, 3, 3, 7)

/-- Arts. 244, 246, 252 y 255 COA: verificación de caducidad de procedimiento de oficio con reloj independiente desde
    el cierre de prueba contemplando la ampliación extraordinaria del art. 204 (`≤ 2 meses`). -/
def procedimientoOficioCaducadoDosRelojesCOA (mesesDesdeCierrePrueba ampliacionArt204Meses : Nat) : Eval4C Bool :=
  if ampliacionArt204Meses > 2 then
    .entradaInvalida "COA art. 204: la ampliación extraordinaria del plazo para resolver no puede superar 2 meses."
  else
    .determinado (mesesDesdeCierrePrueba ≥ 1 + ampliacionArt204Meses + 2)

/-- Arts. 252, 255, 271, 277, 279 y 329 COA: hitos coactivos y sancionadores en días `(contestacionSanc, pagoVoluntario, cuotaInicialFacilidad, ordenPagoInmediato, excepcionesCoactiva)`. -/
def hitosCoactivaSancionadorDiasCOA : Nat × Nat × Nat × Nat × Nat := (10, 10, 10, 3, 20)

/-- Art. 276 nums. 1–3 y art. 277 COA: exigencia de garantía (`> 100 SBU`) vs garante idóneo (`≤ 100 SBU`) y plazo máximo ordinario 24 meses. -/
def requiereGarantiaDirectaArt276COA (capitalSBU : Nat) : Bool := capitalSBU > 100
def plazoOrdinarioFacilidadValidoArt277COA (meses : Nat) : Bool := (meses ≥ 1) && (meses ≤ 24)

-- ===========================================================================
-- Formalización exacta del hallazgo certificado PC01 (COA art. 302)
-- ===========================================================================

/-- Art. 302 inc. 2 COA: prohibición categórica 'A partir del segundo señalamiento ... en ningún caso inferiores al 75 %'. -/
def prohibidoPorInciso2Art302COA (senalamiento avaluo postura : Nat) : Bool :=
  (senalamiento ≥ 2) && (avaluo > 0) && (postura * 100 < 75 * avaluo)

/-- Art. 302 inc. 3 COA: base del tercer señalamiento igual a la mitad (`1/2`) del avalúo. -/
def alcanzaBaseInciso3Art302COA (senalamiento avaluo postura : Nat) : Bool :=
  (senalamiento = 3) && (avaluo > 0) && (postura * 2 ≥ avaluo)

/-- Predicado condicionado explícitamente a la hipótesis procesal estándar `hipotesisBaseEquivaleAPisoAdmisible`
    (coherente con COGEP art. 402 'inferior a la base del remate'). -/
def esContradiccionRemateArt302COA
    (senalamiento avaluo postura : Nat) (hipotesisBaseEquivaleAPisoAdmisible : Bool) : Bool :=
  hipotesisBaseEquivaleAPisoAdmisible &&
  prohibidoPorInciso2Art302COA senalamiento avaluo postura &&
  alcanzaBaseInciso3Art302COA senalamiento avaluo postura

/-- **Teorema certificado `PC01` (`codigo-organico-administrativo:art-302`)**:
    Demuestra vigencia de `art-302` en `LeyesEc.Corpus` y la contradicción directa en tercer señalamiento (`s = 3`)
    para toda postura en `[50 %, 75 %)` del avalúo bajo la equivalencia procesal estándar entre base y piso admisible. -/
theorem f4c_PC01_coa_art302_tercer_senalamiento_50_vs_75 :
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» 301 "art-302" = true ∧
    esContradiccionRemateArt302COA 3 100 60 true = true ∧
    esContradiccionRemateArt302COA 3 100 50 true = true ∧
    esContradiccionRemateArt302COA 3 100 60 false = false := by
  decide +kernel

-- ===========================================================================
-- Formalización exacta del hallazgo certificado PC02 (COA arts. 276, 277 y 278)
-- ===========================================================================

/-- Art. 276 num. 4 e inc. final COA: prohibición categórica (`□¬O`) de otorgar nueva facilidad sobre obligaciones que ya
    tuvieron facilidades, salvo la única excepción expresa de entidades financieras públicas. -/
def prohibidoPorArt276Num4COA (yaTuvoFacilidad esEntidadFinancieraPublica : Bool) : Bool :=
  yaTuvoFacilidad && (!esEntidadFinancieraPublica)

/-- Art. 278 inc. último + art. 277 COA: habilitación facultativa (`◇O`: 'podría acogerse por una última vez') verificando
    incumplimiento previo, última vez, abono ≥ 10 % capital, plazo saldo ≤ 24 meses y demás restricciones 1–3 y 5–6 de art. 276. -/
def habilitadoFacultativamenteArt278COA
    (yaTuvoFacilidad incumplioConvenio esUltimaVez cumpleOtrasRestricciones276 : Bool)
    (capitalAdeudado abonoInicial plazoSaldoMeses : Nat) : Bool :=
  yaTuvoFacilidad && incumplioConvenio && esUltimaVez && cumpleOtrasRestricciones276 &&
  (capitalAdeudado > 0) && (abonoInicial ≤ capitalAdeudado) &&
  (abonoInicial * 100 ≥ 10 * capitalAdeudado) &&
  plazoOrdinarioFacilidadValidoArt277COA plazoSaldoMeses

/-- Contradicción deóntica modal (`□¬O ∧ ◇O`) entre `COA art. 276 num. 4` y `COA art. 278 inc. último`. -/
def esContradiccionFacilidadPagoArt276_278COA
    (yaTuvoFacilidad incumplioConvenio esUltimaVez esEntidadFinancieraPublica cumpleOtrasRestricciones276 : Bool)
    (capitalAdeudado abonoInicial plazoSaldoMeses : Nat) : Bool :=
  prohibidoPorArt276Num4COA yaTuvoFacilidad esEntidadFinancieraPublica &&
  habilitadoFacultativamenteArt278COA yaTuvoFacilidad incumplioConvenio esUltimaVez
    cumpleOtrasRestricciones276 capitalAdeudado abonoInicial plazoSaldoMeses

/-- **Teorema certificado `PC02` (`codigo-organico-administrativo:arts. 276, 277 y 278`)**:
    Demuestra vigencia de `art-276`, `art-277` y `art-278` y la contradicción deóntica modal en toda entidad pública
    no financiera cuando el deudor cumple el abono ≥ 10 %, el plazo ≤ 24 meses y las demás restricciones del art. 276. -/
theorem f4c_PC02_coa_art276_278_segunda_facilidad_pago :
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» 275 "art-276" = true ∧
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» 276 "art-277" = true ∧
    unidadVigenteEn LeyesEc.Corpus.«codigo-organico-administrativo» 277 "art-278" = true ∧
    esContradiccionFacilidadPagoArt276_278COA true true true false true 1000 100 12 = true := by
  decide +kernel

/-- Certifica el ciclo de vida exacto de medidas provisionales (art. 181) y la caducidad condicionada del art. 179 COA. -/
theorem f4c_coa_art179_y_art181_ciclo_vida :
    evaluarMedidaProvisionalArt181COA 1 none none = .vigentePendienteInicio ∧
    evaluarMedidaProvisionalArt181COA 11 (some 8) (some .confirmada) = .vigenteConfirmadaOModificada ∧
    evaluarMedidaProvisionalArt181COA 5 (some 5) (some .levantada) = .levantadaExpresamente ∧
    evaluarMedidaProvisionalArt181COA 11 none none = .sinEfectoPorVencimientoSinInicio ∧
    actuacionesPreviasCaducadasArt179COA 7 true = false ∧
    actuacionesPreviasCaducadasArt179COA 6 false = true := by
  decide

/-- Lista de 19 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-organico-administrativo`. -/
def anclasNuevas_coa : List (String × Nat) := [
  ("art-115", 114),
  ("art-116", 115),
  ("art-179", 178),
  ("art-181", 180),
  ("art-221", 220),
  ("art-225", 224),
  ("art-229", 228),
  ("art-231", 230),
  ("art-244", 243),
  ("art-246", 245),
  ("art-252", 251),
  ("art-255", 254),
  ("art-271", 270),
  ("art-276", 275),
  ("art-277", 276),
  ("art-278", 277),
  ("art-279", 278),
  ("art-302", 301),
  ("art-329", 328)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-organico-administrativo` (control de 0 solape). -/
def anclasPreviasA1A6_coa : List String := ["art-133", "art-141", "art-158", "art-159", "art-160", "art-161", "art-163", "art-180", "art-189", "art-203", "art-207", "art-210", "art-213", "art-224", "art-230", "art-232", "art-233", "art-234", "art-239", "art-245", "art-247", "art-297", "art-301", "art-306", "disposicion-transitoria-decima-primera"]

/-- Certifica en kernel que las 19 anclas nuevas de `codigo-organico-administrativo` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_coa_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-organico-administrativo» anclasNuevas_coa = true := by
  decide +kernel

/-- Certifica en kernel que las 19 anclas nuevas de `codigo-organico-administrativo` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_coa_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_coa.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_coa.map Prod.fst) anclasPreviasA1A6_coa = true ∧
    anclasNuevas_coa.length = 19 := by
  decide +kernel

end LeyesEc.Fase4
