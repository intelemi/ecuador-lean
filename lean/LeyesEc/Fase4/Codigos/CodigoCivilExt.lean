-- Generado por scripts/generar_lean_fase4_codigos.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase4.Codigos.Base4C
import LeyesEc.Corpus.C00

/-!
# LeyesEc.Fase4.Codigos.CodigoCivilExt — Profundización ejecutable del Código Civil (17 artículos nuevos)

Fidelidad literal al texto vigente (`corpus/articulos/codigo-civil.jsonl`):
- Arts. 62, 233 y 233-a: ventana de concepción `[180, 300]` días, presunción de paternidad e impugnación sucesoria (180 días).
- Arts. 67–69: muerte presunta exigiendo justificación y citación (`≥ 3 meses` desde última citación), y abstención L4
  para la concesión facultativa a los 10 años (`art. 68`: «Podrá asimismo, concederla»).
- Art. 310: emancipación legal por mayoría de edad (18 años).
- Arts. 1001, 1194, 1201 y 1208: asignaciones forzosas, acervo imaginario y porción conyugal exacta (`Q4C`) con
  imputación de bienes propios, mitad de gananciales no renunciada y elección del cónyuge.
- Art. 1560: techo del duplo en cláusula penal y abstención L4 en mutuo o valor indeterminado.
- Arts. 1708, 1806, 1820, 1825 y 2423: plazos exactos (pacto comisorio respetando plazo pactado `≤ 48 meses`;
  aviso anticipado de retroventa en unidades literales exactas `6 meses` vs `15 días`).
-/

namespace LeyesEc.Fase4
open LeyesEc

/-- Fases legales de la presunción de muerte por desaparecimiento (CC arts. 67–69). -/
inductive FaseMuertePresuntaCC where
  | requisitosProcesalesPendientes
  | sinDeclaracion
  | declarableMeraAusencia
  | posesionProvisional
  | posesionDefinitiva
  deriving DecidableEq, Repr

/-- Acciones civiles especiales con plazos legales de extinción (CC arts. 1708, 1806, 1820, 1825). -/
inductive AccionEspecialCC where
  | rescisionGeneral
  | redhibitoriaMueble
  | redhibitoriaInmueble
  | pactoComisorio
  | retroventa
  deriving DecidableEq, Repr

/-- Unidad exacta de aviso previo en retroventa sin aproximar meses a días (CC art. 1825 inc. 2). -/
inductive AvisoRetroventaCC where
  | mesesCalendario (n : Nat)
  | diasCalendario (n : Nat)
  deriving DecidableEq, Repr

/-- Art. 62 CC: presunción de derecho de la época de concepción (`180 ≤ d ≤ 300` días antes del nacimiento). -/
def ventanaConcepcionArt62CC (diasAntesNacimiento : Nat) : Bool :=
  (180 ≤ diasAntesNacimiento) && (diasAntesNacimiento ≤ 300)

/-- Art. 233 CC: presunción de paternidad para hijo nacido expirados 180 días del matrimonio, impugnable por ADN. -/
def presuncionPaternidadArt233CC (diasDesdeMatrimonio : Nat) (adnExcluyente : Bool) : Bool :=
  (diasDesdeMatrimonio > 180) && (!adnExcluyente)

/-- Art. 233-a num. 4 CC: plazo de impugnación de paternidad para perjudicados sucesorios (`180 días`). -/
def plazoImpugnacionSucesoriaArt233aCC : Nat := 180

/-- Arts. 67–69 CC: fase aplicable verificando justificación, citación y `≥ 3 meses` desde última citación.
    En el supuesto de 10 años sin edad ≥ 80 (`art. 68`: «Podrá asimismo, concederla») se abstiene en L4. -/
def faseMuertePresuntaArt67_69CC
    (aniosUltimasNoticias mesesUltimasNoticias edadSiViviere mesesDesdeUltimaCitacion : Nat)
    (justificacionYCitacionCumplidas esGuerraNaufragioOPeligro : Bool) : Eval4C FaseMuertePresuntaCC :=
  if !(justificacionYCitacionCumplidas && mesesDesdeUltimaCitacion ≥ 3) then
    .determinado .requisitosProcesalesPendientes
  else if esGuerraNaufragioOPeligro && mesesUltimasNoticias ≥ 6 then
    .determinado .posesionDefinitiva
  else if aniosUltimasNoticias ≥ 3 && edadSiViviere ≥ 80 then
    .determinado .posesionDefinitiva
  else if aniosUltimasNoticias ≥ 10 then
    .indeterminadoL4 "CC art. 68: transcurridos 10 años el juez 'podrá asimismo concederla' (facultad judicial)."
  else if aniosUltimasNoticias ≥ 3 then
    .determinado .posesionProvisional
  else if aniosUltimasNoticias ≥ 2 then
    .determinado .declarableMeraAusencia
  else
    .determinado .sinDeclaracion

/-- Art. 310 num. 4 CC: emancipación legal por cumplir 18 años de edad. -/
def emancipacionLegalEdadArt310CC (edad : Nat) : Bool :=
  edad ≥ 18

/-- Arts. 1194 y 1208 CC: acervo imaginario para computar las cuartas (acervo líquido + donaciones + deducciones). -/
def acervoImaginarioArt1208CC (acervoLiquido donacionesAcumulables deduccionesPorcionConyugal : Nat) : Nat :=
  acervoLiquido + donacionesAcumulables + deduccionesPorcionConyugal

/-- Arts. 1001 num. 4 y 1201 CC: porción conyugal teórica exacta (`masa / 4` en `Q4C`) y complemento imputando
    bienes propios, mitad de gananciales no renunciada y otros derechos sucesorios (salvo abandono del cónyuge). -/
def porcionConyugalExactaArt1001_1201CC
    (masaTrasBajasPrevias bienesPropios mitadGanancialesNoRenunciada otrosDerechos : Nat)
    (abandonaOtrosBienes : Bool) : Q4C :=
  let imputables := if abandonaOtrosBienes then 0 else bienesPropios + mitadGanancialesNoRenunciada + otrosDerechos
  if 4 * imputables ≥ masaTrasBajasPrevias then
    { num := 0, den := 4 }
  else
    { num := masaTrasBajasPrevias - 4 * imputables, den := 4 }

/-- Art. 1560 CC: monto exigible tras rebaja de cláusula penal enorme (tope = duplo `2 * P`).
    Se abstiene en L4 en mutuo (interés máximo externo) o valor inapreciable/indeterminado (prudencia judicial). -/
def evaluarClausulaPenalArt1560CC
    (obligacionPrincipal totalExigido : Nat)
    (esMutuo esValorIndeterminado : Bool) : Eval4C Nat :=
  if esMutuo then
    .indeterminadoL4 "CC art. 1560 inc. 3: mutuo remite al máximo de interés permitido estipular."
  else if esValorIndeterminado then
    .indeterminadoL4 "CC art. 1560 inc. 4: obligaciones de valor inapreciable o indeterminado quedan a prudencia del juez."
  else
    let duplo := 2 * obligacionPrincipal
    .determinado (if totalExigido > duplo then duplo else totalExigido)

/-- Arts. 1708, 1806, 1820 y 1825 CC: plazo legal en meses, respetando el plazo prefijado por las partes en pacto
    comisorio siempre que no exceda de 48 meses (`art. 1820`). -/
def plazoAccionEspecialMesesCC (accion : AccionEspecialCC) (plazoPactadoMeses : Option Nat) : Nat :=
  match accion with
  | .rescisionGeneral     => 48
  | .redhibitoriaMueble   => 6
  | .redhibitoriaInmueble => 12
  | .pactoComisorio       => match plazoPactadoMeses with | some m => Nat.min m 48 | none => 48
  | .retroventa           => 48

/-- Art. 1825 inc. 2 CC: noticia anticipada mínima en retroventa en sus unidades literales exactas
    (`6 meses` para bienes raíces, `15 días` para cosas muebles). -/
def avisoAnticipadoRetroventaArt1825CC (esInmueble : Bool) : AvisoRetroventaCC :=
  if esInmueble then .mesesCalendario 6 else .diasCalendario 15

/-- Art. 2423 CC: las prescripciones de corto tiempo (arts. 2421–2422) no admiten suspensión alguna. -/
def admiteSuspensionCortoTiempoArt2423CC : Bool := false

/-- Certifica la exactitud de la ventana de concepción `[180, 300]` del art. 62 CC. -/
theorem f4c_cc_art62_ventana_concepcion :
    ventanaConcepcionArt62CC 179 = false ∧
    ventanaConcepcionArt62CC 180 = true ∧
    ventanaConcepcionArt62CC 300 = true ∧
    ventanaConcepcionArt62CC 301 = false := by
  decide

/-- Certifica que en toda obligación determinada no mutuo el techo de cláusula penal nunca excede el duplo `2 * P`. -/
theorem f4c_cc_art1560_tope_duplo (p total : Nat) :
    match evaluarClausulaPenalArt1560CC p total false false with
    | .determinado v => v ≤ 2 * p
    | _ => False := by
  simp only [evaluarClausulaPenalArt1560CC, Bool.false_eq_true, ↓reduceIte]
  split <;> omega

/-- Certifica la abstención L4 en muerte presunta facultativa a los 10 años (art. 68 CC) y exigencia de citación (art. 67 CC). -/
theorem f4c_cc_art67_69_fases_y_facultad :
    faseMuertePresuntaArt67_69CC 5 60 40 2 true false = .determinado .requisitosProcesalesPendientes ∧
    faseMuertePresuntaArt67_69CC 2 24 40 3 true false = .determinado .declarableMeraAusencia ∧
    faseMuertePresuntaArt67_69CC 3 36 40 3 true false = .determinado .posesionProvisional ∧
    faseMuertePresuntaArt67_69CC 3 36 80 3 true false = .determinado .posesionDefinitiva ∧
    (match faseMuertePresuntaArt67_69CC 10 120 40 3 true false with | .indeterminadoL4 _ => true | _ => false) = true ∧
    faseMuertePresuntaArt67_69CC 0 6 30 3 true true = .determinado .posesionDefinitiva := by
  decide

/-- Certifica la cota exacta en racionales `Q4C` de la porción conyugal (`≤ masa / 4`) y el pacto comisorio (art. 1820). -/
theorem f4c_cc_porcion_conyugal_y_pacto_comisorio (masa bp gan otros : Nat) (ab : Bool) :
    Q4C.le (porcionConyugalExactaArt1001_1201CC masa bp gan otros ab) { num := masa, den := 4 } = true ∧
    plazoAccionEspecialMesesCC .pactoComisorio (some 24) = 24 ∧
    plazoAccionEspecialMesesCC .pactoComisorio (some 60) = 48 ∧
    avisoAnticipadoRetroventaArt1825CC true = .mesesCalendario 6 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  cases ab <;> simp only [porcionConyugalExactaArt1001_1201CC, Q4C.le, Bool.false_eq_true, ↓reduceIte]
  · split <;> simp <;> omega
  · split <;> simp <;> omega

/-- Lista de 17 anclas literales NUEVAS (id, índice real en corpus) verificadas en `codigo-civil`. -/
def anclasNuevas_cc : List (String × Nat) := [
  ("art-62", 62),
  ("art-67", 67),
  ("art-68", 68),
  ("art-69", 69),
  ("art-233", 233),
  ("art-233-a", 234),
  ("art-310", 313),
  ("art-1001", 1004),
  ("art-1194", 1197),
  ("art-1201", 1204),
  ("art-1208", 1211),
  ("art-1560", 1563),
  ("art-1708", 1711),
  ("art-1806", 1809),
  ("art-1820", 1823),
  ("art-1825", 1828),
  ("art-2423", 2426)
]

/-- Anclas previas ya cubiertas en Bloques A1–A6 para `codigo-civil` (control de 0 solape). -/
def anclasPreviasA1A6_cc : List String := ["art-1028", "art-1030", "art-1031", "art-1032", "art-1205", "art-1207", "art-1709", "art-1725", "art-1726", "art-1728", "art-1829", "art-1831", "art-1836", "art-1855", "art-1971", "art-21", "art-2109", "art-2408", "art-2411", "art-2415", "art-2421", "art-2422", "art-33", "art-34", "art-37", "art-38", "art-83"]

/-- Certifica en kernel que las 17 anclas nuevas de `codigo-civil` existen en sus índices exactos y están en estado `.vigente`. -/
theorem f4c_cc_anclas_vigentes :
    todasAnclasVigentesEn LeyesEc.Corpus.«codigo-civil» anclasNuevas_cc = true := by
  decide +kernel

/-- Certifica en kernel que las 17 anclas nuevas de `codigo-civil` son únicas y 100 % disjuntas de las anclas previas A1–A6. -/
theorem f4c_cc_anclas_disjuntas_a1a6 :
    todosUnicosStr (anclasNuevas_cc.map Prod.fst) = true ∧
    sinSolapeAnclas (anclasNuevas_cc.map Prod.fst) anclasPreviasA1A6_cc = true ∧
    anclasNuevas_cc.length = 17 := by
  decide +kernel

end LeyesEc.Fase4
