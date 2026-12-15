-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A3.LeyCompanias

open LeyesEc.Ejecutable

def slugLC : String := "ley-de-companias"
def slugEURL : String := "ley-de-empresas-unipersonales-de-responsabilidad-limitada"

/-- Tipos societarios principales modelados con anclas literales vigentes (LC y EURL). -/
inductive TipoSociedadA3 where
  | ciaLtda
  | sociedadAnonima
  | sas
  | eurl
  deriving Repr, DecidableEq, BEq

def numeroSociosValido (tipo : TipoSociedadA3) (n : Nat) : Bool :=
  match tipo with
  | .ciaLtda => 1 ≤ n && n ≤ 15
  | .sociedadAnonima => 1 ≤ n
  | .sas => 1 ≤ n
  | .eurl => n == 1

/-- Desembolso mínimo inicial del capital suscrito al constituirse (P0-03 y P1-07):
    - Cía. Ltda. (art. 102): exige >= 50 % de CADA participación (no compensable en agregado).
    - S.A. (art. 147): >= 25 % pagado del capital suscrito.
    - S.A.S. (arts. 317-innum-15/17/18): valor nominal múltiplo de USD 1 (`% 100 == 0`), plazo `<= 24` meses
      en numerario, o 100 % inmediato en especie.
    - EURL (arts. 20, 21 y 25): SOLO efectivo/numerario (`enEspecie = false`), `sbuCtv > 0`,
      capital `>= 10 * SBU` y `100 %` pagado. -/
structure CasoCapitalInicialA3 where
  tipo : TipoSociedadA3
  suscritoCtv : Nat
  pagadoCtv : Nat
  sbuCtv : Nat
  enEspecie : Bool
  cadaParticipacionAlMenos50Pct : Bool := true
  plazoPagoMesesSAS : Nat := 24
  deriving Repr, DecidableEq, BEq

def capitalInicialValido (c : CasoCapitalInicialA3) : Bool :=
  if c.pagadoCtv > c.suscritoCtv then false
  else match c.tipo with
  | .ciaLtda =>
      c.suscritoCtv > 0 &&
      c.pagadoCtv * 100 ≥ c.suscritoCtv * 50 &&
      c.cadaParticipacionAlMenos50Pct
  | .sociedadAnonima =>
      c.suscritoCtv > 0 && c.pagadoCtv * 100 ≥ c.suscritoCtv * 25
  | .sas =>
      (c.suscritoCtv % 100 == 0) &&
      if c.enEspecie then c.pagadoCtv == c.suscritoCtv
      else c.plazoPagoMesesSAS ≤ 24
  | .eurl =>
      (!c.enEspecie) &&
      c.sbuCtv > 0 &&
      c.suscritoCtv ≥ 10 * c.sbuCtv &&
      c.pagadoCtv == c.suscritoCtv

/-- Parámetros de reserva legal obligatoria `(tasaAnualPct, topeCapitalPct)` (P0-02 corregido):
    - Cía. Ltda. (LC art. 109): 5 % anual hasta 20 % del capital social.
    - S.A. (LC art. 297): 10 % anual hasta 50 % del capital social.
    - S.A.S. (LC art. 317-innum-70): 0 % (facultativa).
    - EURL (Ley EURL art. 47): 10 % anual hasta 50 % del capital empresarial. -/
def parametrosReservaLegal : TipoSociedadA3 → Nat × Nat
  | .ciaLtda => (5, 20)
  | .sociedadAnonima => (10, 50)
  | .sas => (0, 0)
  | .eurl => (10, 50)

def aporteMinimoReservaAnualCtv (tipo : TipoSociedadA3) (utilidadLiquidaCtv capitalSocialCtv reservaActualCtv : Nat) : Nat :=
  let (tasa, tope) := parametrosReservaLegal tipo
  if tasa == 0 then 0
  else
    let metaCtv := (capitalSocialCtv * tope + 99) / 100
    if reservaActualCtv ≥ metaCtv then 0
    else
      let faltante := metaCtv - reservaActualCtv
      let cuotaAnual := (utilidadLiquidaCtv * tasa + 99) / 100
      Nat.min cuotaAnual faltante

/-- Quórum de instalación legal supletorio (sin refuerzo estatutario, P1-08):
    distingue explícitamente la base legal (`capitalSocial` Cía. Ltda., `capitalPagado` S.A.,
    `capitalConDerechoVoto` S.A.S.) y abstiene (`none`) si se desconoce refuerzo estatutario. -/
inductive TipoJuntaLC where
  | ciaLtda              -- base: capital social (art. 116)
  | saOrdinaria          -- base: capital pagado (art. 237)
  | saEspecialArt240     -- base: capital pagado (art. 240)
  | sasOrdinaria         -- base: capital social con derecho a voto (art. 317-innum-37)
  deriving Repr, DecidableEq, BEq

def quorumInstalacionLegalSupletorio
    (tj : TipoJuntaLC)
    (convocatoria : Nat)
    (presenteBaseLegal totalBaseLegal : Nat)
    (habilitadoVotar : Bool)
    (sinRefuerzoEstatutario : Option Bool) : Option Bool :=
  match sinRefuerzoEstatutario with
  | none => none
  | some false => none
  | some true =>
      if totalBaseLegal == 0 || presenteBaseLegal > totalBaseLegal || !habilitadoVotar then
        some false
      else match tj, convocatoria with
      | .ciaLtda, 1 => some (2 * presenteBaseLegal > totalBaseLegal)
      | .ciaLtda, 2 => some (presenteBaseLegal > 0)
      | .saOrdinaria, 1 => some (2 * presenteBaseLegal ≥ totalBaseLegal)
      | .saOrdinaria, 2 => some (presenteBaseLegal > 0)
      | .saEspecialArt240, 1 => some (2 * presenteBaseLegal ≥ totalBaseLegal)
      | .saEspecialArt240, 2 => some (3 * presenteBaseLegal ≥ totalBaseLegal)
      | .saEspecialArt240, 3 => some (presenteBaseLegal > 0)
      | .sasOrdinaria, 1 => some (2 * presenteBaseLegal ≥ totalBaseLegal)
      | .sasOrdinaria, 2 => some (presenteBaseLegal > 0)
      | _, _ => some false

def anticipacionConvocatoriaValidaLC (esEmisorBolsa : Bool) (diasAnticipacion : Nat) : Bool :=
  if esEmisorBolsa then diasAnticipacion ≥ 21 else diasAnticipacion ≥ 5

def segundaConvocatoriaSASValida (diasHabilesDesdePrimera : Nat) : Bool :=
  10 ≤ diasHabilesDesdePrimera && diasHabilesDesdePrimera ≤ 30

/-- Diferenciación terminológica expresa entre prescripción y caducidad societaria (P2-02). -/
inductive NaturalezaPlazoExtintivo where
  | prescripcion
  | caducidad
  deriving Repr, DecidableEq, BEq

inductive AccionSocietariaA3 where
  | remocionGerenteLtda     -- LC art. 134: 3 meses (prescripción)
  | impugnacionOrdinaria    -- LC art. 215: 12 meses (caducidad expresa en inc. 3)
  | opresionMinoritarios    -- LC art. 249-2: 12 meses (prescripción)
  | eurlDisolucionOrdinaria -- EURL art. 62: 36 meses (prescripción)
  | impugnacionOrdenPublico -- LC art. 215: 60 meses (prescripción)
  | responsabilidadCancel   -- LC art. 420: 60 meses (prescripción)
  | eurlDisolucionQuiebra   -- EURL art. 63: 60 meses (prescripción)
  | levantamientoVelo       -- LC art. 17-b: 72 meses (prescripción)
  deriving Repr, DecidableEq, BEq

def plazoAccionSocietariaMeses : AccionSocietariaA3 → Nat × NaturalezaPlazoExtintivo
  | .remocionGerenteLtda => (3, .prescripcion)
  | .impugnacionOrdinaria => (12, .caducidad)
  | .opresionMinoritarios => (12, .prescripcion)
  | .eurlDisolucionOrdinaria => (36, .prescripcion)
  | .impugnacionOrdenPublico => (60, .prescripcion)
  | .responsabilidadCancel => (60, .prescripcion)
  | .eurlDisolucionQuiebra => (60, .prescripcion)
  | .levantamientoVelo => (72, .prescripcion)

/-- Reparto de utilidades de emisores inscritos en el Catastro Público del Mercado de Valores
    (LC art. 297 — P1-09): incorpora estado de reserva legal (completa vs. en formación)
    y límite acumulado de reservas facultativas (`<= 50 %` del capital social salvo 70 % junta). -/
structure CasoEmisorBolsaArt297 where
  resLegalPct : Nat
  divPct : Nat
  resFacPct : Nat
  capPct : Nat
  reservaLegalYaCompleta50Pct : Bool
  reservaFacAcumuladaPostCtv : Nat
  capitalSocialCtv : Nat
  autorizacionJunta70Pct : Bool
  deriving Repr, DecidableEq, BEq

def repartoEmisorBolsaValido (c : CasoEmisorBolsaArt297) : Bool :=
  c.resLegalPct + c.divPct + c.resFacPct + c.capPct == 100 &&
  (c.reservaLegalYaCompleta50Pct || c.resLegalPct ≥ 10) &&
  c.divPct ≥ 30 &&
  (c.autorizacionJunta70Pct || c.resFacPct ≤ 30) &&
  (c.autorizacionJunta70Pct || c.reservaFacAcumuladaPostCtv * 100 ≤ c.capitalSocialCtv * 50)

theorem lc_cia_ltda_tope_15_y_unipersonal :
    numeroSociosValido .ciaLtda 0 = false ∧
    numeroSociosValido .ciaLtda 1 = true ∧
    numeroSociosValido .ciaLtda 15 = true ∧
    numeroSociosValido .ciaLtda 16 = false := by
  decide

theorem lc_quorum_cia_ltda_estricto_vs_sa_inclusivo :
    quorumInstalacionLegalSupletorio .ciaLtda 1 50 100 true (some true) = some false ∧
    quorumInstalacionLegalSupletorio .ciaLtda 1 51 100 true (some true) = some true ∧
    quorumInstalacionLegalSupletorio .saOrdinaria 1 50 100 true (some true) = some true ∧
    quorumInstalacionLegalSupletorio .saEspecialArt240 2 34 100 true (some true) = some true ∧
    quorumInstalacionLegalSupletorio .saEspecialArt240 2 33 100 true (some true) = some false ∧
    quorumInstalacionLegalSupletorio .sasOrdinaria 1 60 100 true none = none := by
  decide

theorem lc_reservas_legales_especies_incluye_eurl_art47 :
    parametrosReservaLegal .ciaLtda = (5, 20) ∧
    parametrosReservaLegal .sociedadAnonima = (10, 50) ∧
    parametrosReservaLegal .sas = (0, 0) ∧
    parametrosReservaLegal .eurl = (10, 50) ∧
    aporteMinimoReservaAnualCtv .eurl 100000 500000 0 = 10000 ∧
    aporteMinimoReservaAnualCtv .eurl 100000 500000 245000 = 5000 ∧
    aporteMinimoReservaAnualCtv .eurl 100000 500000 250000 = 0 := by
  decide

theorem lc_eurl_capital_numerario_y_10_sbu :
    capitalInicialValido ⟨.eurl, 459999, 459999, 46000, false, true, 0⟩ = false ∧
    capitalInicialValido ⟨.eurl, 460000, 460000, 46000, false, true, 0⟩ = true ∧
    capitalInicialValido ⟨.eurl, 460000, 460000, 46000, true, true, 0⟩ = false ∧
    capitalInicialValido ⟨.eurl, 460000, 460000, 0, false, true, 0⟩ = false := by
  decide

theorem lc_cia_ltda_50pct_cada_participacion_y_sas_24m :
    capitalInicialValido ⟨.ciaLtda, 100000, 60000, 46000, false, false, 0⟩ = false ∧
    capitalInicialValido ⟨.ciaLtda, 100000, 50000, 46000, false, true, 0⟩ = true ∧
    capitalInicialValido ⟨.sas, 10050, 10050, 46000, false, true, 12⟩ = false ∧
    capitalInicialValido ⟨.sas, 10000, 0, 46000, false, true, 25⟩ = false ∧
    capitalInicialValido ⟨.sas, 10000, 0, 46000, false, true, 24⟩ = true := by
  decide

theorem lc_emisor_bolsa_reparto_con_tope_acumulado_50pct :
    repartoEmisorBolsaValido ⟨10, 30, 30, 30, false, 400000, 1000000, false⟩ = true ∧
    repartoEmisorBolsaValido ⟨10, 30, 30, 30, false, 500001, 1000000, false⟩ = false ∧
    repartoEmisorBolsaValido ⟨10, 30, 35, 25, false, 600000, 1000000, true⟩ = true ∧
    repartoEmisorBolsaValido ⟨0, 40, 30, 30, true, 400000, 1000000, false⟩ = true := by
  decide

theorem lc_eurl_art48_protocolizacion_primer_semestre_compatible :
    90 + 90 ≤ 181 ∧ 91 + 90 ≤ 182 := by
  decide

end LeyesEc.Ejecutable.A3.LeyCompanias
