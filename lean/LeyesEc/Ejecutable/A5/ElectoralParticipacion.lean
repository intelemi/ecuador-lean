-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A5.ElectoralParticipacion

open LeyesEc.Ejecutable

def slugLOEOP : String := "ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador"
def slugLOPC : String := "ley-organica-de-participacion-ciudadana"

/-- Tramos de respaldo ciudadano para revocatoria (LOPC art. 26), capturados y convertidos
    directamente del texto literal del corpus (P2-06). `porcentajePorMil` expresa décimas de %. -/
structure TramoRevocatoriaLOPC26 where
  minElectores : Nat
  maxElectores : Option Nat
  porcentajePorMil : Nat
  deriving Repr, DecidableEq, BEq

def tablaRevocatoriaLOPC26 : List TramoRevocatoriaLOPC26 := [
  ⟨1, some 5000, 250⟩,
  ⟨5001, some 10000, 200⟩,
  ⟨10001, some 50000, 175⟩,
  ⟨50001, some 150000, 150⟩,
  ⟨150001, some 300000, 125⟩,
  ⟨300001, none, 100⟩
]

def porcentajePorMilLOPC26 (electores : Nat) : Option Nat :=
  if electores == 0 then none
  else
    match tablaRevocatoriaLOPC26.find? (fun t =>
      electores ≥ t.minElectores && match t.maxElectores with | none => true | some hi => electores ≤ hi) with
    | some t => some t.porcentajePorMil
    | none => none

/-- Evaluación armónica acumulativa de revocatoria del mandato (Const. art. 105, LOPC art. 26 y
    LOEOP arts. 199–200 «cumplidos los demás requisitos»; P0-02):
    aplica el mínimo acumulativo `max(p_LOPC(E), p_Const(esPresidente))`, de modo que para
    Presidencia rige ≥ 15 % (1.950.000 firmas en E=13M; 12 % incumple). -/
structure CasoRevocatoriaMandato where
  esPresidente : Bool
  electoresPadron : Nat
  firmasValidas : Nat
  aniosGestionCumplidos : Nat
  duracionPeriodoAnios : Nat
  procesosPreviosEnPeriodo : Nat
  deriving Repr, DecidableEq, BEq

inductive ResultadoRevocatoriaMandato where
  | entradaInvalida
  | fueraDeVentanaOProcesoPrevio
  | firmasInsuficientes
  | firmasSuficientes
  deriving Repr, DecidableEq, BEq

def evaluarRevocatoriaMandato (c : CasoRevocatoriaMandato) : ResultadoRevocatoriaMandato :=
  if c.electoresPadron == 0 || c.firmasValidas > c.electoresPadron || c.duracionPeriodoAnios < 3 then
    .entradaInvalida
  else if c.aniosGestionCumplidos < 1 || c.aniosGestionCumplidos ≥ c.duracionPeriodoAnios - 1 ||
          c.procesosPreviosEnPeriodo > 0 then
    .fueraDeVentanaOProcesoPrevio
  else
    match porcentajePorMilLOPC26 c.electoresPadron with
    | none => .entradaInvalida
    | some pctLopcPM =>
        let pctConstPM := if c.esPresidente then 150 else 100
        let reqPM := if pctLopcPM ≥ pctConstPM then pctLopcPM else pctConstPM
        if c.firmasValidas * 1000 ≥ reqPM * c.electoresPadron then .firmasSuficientes
        else .firmasInsuficientes

/-- EA13 — Límite máximo de gasto electoral (otros gastos distintos a publicidad, sin IVA)
    para alcaldías (LOEOP art. 209 nums. 5 y 9; P1-04, P1-20):
    soporta expresamente régimen territorial (`general` vs. `amazoniaOGalapagos` +30 %) y ambas
    lecturas monetarias (`administrativa40Ctv` = USD 0,40/elector y `literalDimensional4DecimasCtv`
    = USD 0,004/elector), devolviendo fracción exacta de centavos USD `(num, den)`. -/
inductive RegimenTerritorialGasto where
  | general
  | amazoniaOGalapagos
  deriving Repr, DecidableEq, BEq

inductive LecturaMonetariaArt209 where
  | administrativa40Ctv
  | literalDimensional4DecimasCtv
  deriving Repr, DecidableEq, BEq

def limiteGastoAlcaldeDisjuntoDecimasCtv (lectura : LecturaMonetariaArt209) (empadronados : Nat) : Nat :=
  let tarifa := match lectura with | .administrativa40Ctv => 400 | .literalDimensional4DecimasCtv => 4
  let base := tarifa * empadronados
  if empadronados < 15000 then
    if base < 5000000 then 5000000 else base
  else if empadronados < 35000 then
    if base < 20000000 then 20000000 else base
  else
    base

/-- Devuelve el límite en centavos USD como fracción exacta `(num, den)` (`den > 0`),
    aplicando `+30 %` para Amazonía y Galápagos (num. 9) sin truncamiento (P1-20). -/
def limiteGastoAlcaldeExactoCtv (lectura : LecturaMonetariaArt209) (reg : RegimenTerritorialGasto)
    (empadronados : Nat) : (Nat × Nat) :=
  let baseDecimas := limiteGastoAlcaldeDisjuntoDecimasCtv lectura empadronados
  match reg with
  | .general => (baseDecimas, 10)
  | .amazoniaOGalapagos => (13 * baseDecimas, 100)

def cumplePisosLiteralesAlcalde (empadronados limiteCtv : Nat) : Bool :=
  let ok35 := if empadronados < 35000 then limiteCtv ≥ 2000000 else true
  let ok15 := if empadronados < 15000 then limiteCtv ≥ 500000 else true
  ok35 && ok15

/-- EA14 — Solapamiento tipificador de eventos con artistas internacionales
    (LOEOP art. 278 num. 9 grave `[6, 10]` SBU vs. art. 279 num. 16 muy grave `[11, 50]` SBU,
    exigiendo norma expresa infringida en art. 207 inc. 4 `modulado` o art. 330 num. 4 `vigente`,
    separando hecho único, evento mixto de dos hechos y favorabilidad del art. 76.5 CRE; P0-03, P0-04). -/
structure CasoArtistasLOEOP where
  esCandidato : Bool
  esPrecandidato : Bool
  realizaEventoArtistas : Bool
  participaConFinesProselitistas : Bool
  participaInauguracionObras : Bool
  enPeriodoElectoral : Bool
  enCampanaElectoral : Bool
  infringeNormaExpresaArt207O330 : Bool
  deriving Repr, DecidableEq, BEq

inductive CalificacionArtistasLOEOP where
  | cronologiaInvalida
  | sinNormaExpresaInfringida
  | sinInfraccion
  | soloGraveArt278 (minSbu maxSbu : Nat)
  | soloMuyGraveArt279 (minSbu maxSbu : Nat)
  | concursoDosHechosIndependientes
  | solapamientoEA14ConcurrenciaFavorabilidad
  deriving Repr, DecidableEq, BEq

def evaluarInfraccionArtistasLOEOP (c : CasoArtistasLOEOP) : CalificacionArtistasLOEOP :=
  if c.enCampanaElectoral && !c.enPeriodoElectoral then
    .cronologiaInvalida
  else if !c.infringeNormaExpresaArt207O330 then
    .sinNormaExpresaInfringida
  else
    let disp278Obra := c.esCandidato && c.enCampanaElectoral && c.participaInauguracionObras
    let disp278Art := c.esCandidato && c.enCampanaElectoral && c.realizaEventoArtistas
    let disp279Art := (c.esCandidato || c.esPrecandidato) && c.enPeriodoElectoral &&
      (c.realizaEventoArtistas || c.participaConFinesProselitistas)
    if disp278Obra && disp279Art && !disp278Art then
      .concursoDosHechosIndependientes
    else if disp278Obra && disp278Art then
      .concursoDosHechosIndependientes
    else if disp278Art && disp279Art then
      .solapamientoEA14ConcurrenciaFavorabilidad
    else if disp278Obra then
      .soloGraveArt278 6 10
    else if disp279Art then
      .soloMuyGraveArt279 11 50
    else
      .sinInfraccion

def cumpleEdadCandidatura (esPresOVice : Bool) (edad : Nat) : Bool :=
  if esPresOVice then edad ≥ 35 else edad ≥ 18

def esJovenLOEOP (edad : Nat) : Bool :=
  18 ≤ edad && edad ≤ 29

/-- Fondo Partidario Permanente (LOEOP art. 355, P1-21): incluye publicaciones, investigaciones,
    funcionamiento institucional (≤ 30 %) y destino de requisitos de partidos para movimientos. -/
def cumpleDestinoFondoPartidario355 (esMovimientoPolitico : Bool)
    (pctFormacion pctPublicaciones pctInvestigaciones pctFuncionamiento pctRequisitosMovimiento : Nat) : Bool :=
  (esMovimientoPolitico || pctRequisitosMovimiento == 0) &&
  pctFormacion + pctPublicaciones + pctInvestigaciones + pctFuncionamiento + pctRequisitosMovimiento == 100 &&
  pctFormacion ≥ 50 &&
  pctFuncionamiento ≤ 30

/-- Regresión P0-02: modelo armónico acumulativo de revocatoria (12 % incumple Presidencia,
    15 % exacto cumple Presidencia, frontera 300.000 -> 12,5 % vs. 300.001 -> 10 %). -/
theorem revocatoria_armonica_presidencia_y_frontera_300k :
    evaluarRevocatoriaMandato ⟨true, 13000000, 1560000, 2, 4, 0⟩ = .firmasInsuficientes ∧
    evaluarRevocatoriaMandato ⟨true, 13000000, 1950000, 2, 4, 0⟩ = .firmasSuficientes ∧
    porcentajePorMilLOPC26 300000 = some 125 ∧
    porcentajePorMilLOPC26 300001 = some 100 ∧
    tablaRevocatoriaLOPC26.all (fun t => t.porcentajePorMil ≥ 100) = true := by
  decide +kernel

/-- Teorema EA13 (cláusula subsumida, independiente de lectura monetaria). -/
theorem ea13_clausula_5000_subsumida_literal (E L : Nat) (hE : E < 15000) (hL : L < 2000000) :
    cumplePisosLiteralesAlcalde E L = false := by
  unfold cumplePisosLiteralesAlcalde
  have h35 : E < 35000 := by omega
  simp [h35, show ¬(L ≥ 2000000) by omega]

/-- Teorema EA13 (inversión universal en [35.000, 49.999] bajo lectura administrativa USD 0,40/elector). -/
theorem ea13_inversion_ventana_completa_040 (E : Nat) (hLo : 35000 ≤ E) (hHi : E ≤ 49999) :
    limiteGastoAlcaldeDisjuntoDecimasCtv .administrativa40Ctv E <
      limiteGastoAlcaldeDisjuntoDecimasCtv .administrativa40Ctv 34999 := by
  unfold limiteGastoAlcaldeDisjuntoDecimasCtv
  have h1 : ¬(E < 15000) := by omega
  have h2 : ¬(E < 35000) := by omega
  simp [h1, h2]
  omega

/-- Testigos EA13 bajo ambas lecturas monetarias y recargo exacto +30 % Amazonía/Galápagos (P1-04, P1-20). -/
theorem ea13_ambas_lecturas_y_amazonia_galapagos :
    limiteGastoAlcaldeExactoCtv .administrativa40Ctv .general 34999 = (20000000, 10) ∧
    limiteGastoAlcaldeExactoCtv .administrativa40Ctv .general 35000 = (14000000, 10) ∧
    limiteGastoAlcaldeExactoCtv .literalDimensional4DecimasCtv .general 35000 = (140000, 10) ∧
    limiteGastoAlcaldeExactoCtv .administrativa40Ctv .amazoniaOGalapagos 50000 = (260000000, 100) ∧
    limiteGastoAlcaldeExactoCtv .administrativa40Ctv .amazoniaOGalapagos 50001 = (260005200, 100) := by
  decide +kernel

/-- Teorema EA14: disjunción de rangos `[6,10]` vs `[11,50]` y separación de norma expresa,
    período electoral, evento mixto y hecho único (P0-03, P0-04). -/
theorem ea14_rangos_disjuntos_unsat (m : Nat) :
    ¬((6 ≤ m ∧ m ≤ 10) ∧ (11 ≤ m ∧ m ≤ 50)) := by
  omega

theorem ea14_solapamiento_norma_expresa_y_evento_mixto :
    evaluarInfraccionArtistasLOEOP ⟨true, false, true, false, false, true, true, true⟩ =
      .solapamientoEA14ConcurrenciaFavorabilidad ∧
    evaluarInfraccionArtistasLOEOP ⟨true, false, true, false, false, true, true, false⟩ =
      .sinNormaExpresaInfringida ∧
    -- Participación proselitista fuera de período electoral NO sanciona (P0-04)
    evaluarInfraccionArtistasLOEOP ⟨true, false, false, true, false, false, false, true⟩ =
      .sinInfraccion ∧
    -- Evento mixto (inauguración de obra + artistas): concurso de dos hechos independientes
    evaluarInfraccionArtistasLOEOP ⟨true, false, true, false, true, true, true, true⟩ =
      .concursoDosHechosIndependientes ∧
    evaluarInfraccionArtistasLOEOP ⟨true, false, false, false, true, true, true, true⟩ =
      .soloGraveArt278 6 10 ∧
    evaluarInfraccionArtistasLOEOP ⟨false, true, true, false, false, true, false, true⟩ =
      .soloMuyGraveArt279 11 50 := by
  decide +kernel

theorem loeop_edades_y_fondo_partidario_355 :
    cumpleEdadCandidatura true 35 = true ∧
    cumpleEdadCandidatura false 18 = true ∧
    esJovenLOEOP 29 = true ∧
    50 + 35 + 15 = 100 ∧
    cumpleDestinoFondoPartidario355 false 50 10 10 30 0 = true ∧
    cumpleDestinoFondoPartidario355 true 50 10 10 20 10 = true ∧
    cumpleDestinoFondoPartidario355 false 50 10 10 20 10 = false := by
  decide +kernel

end LeyesEc.Ejecutable.A5.ElectoralParticipacion
