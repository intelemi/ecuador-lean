-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A4.TransitoEspecialesA4

open LeyesEc.Ejecutable

def slugLOTTTSV : String := "ley-organica-de-transporte-terrestre-transito-y-seguridad-vial"
def slugLavado : String := "ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos"
def slugExtradicion : String := "ley-organica-de-extradicion"
def slugArmas : String := "ley-de-armas-municiones-explosivos-y-materiales-relacionados"
def slugSegPrivada : String := "ley-organica-de-vigilancia-y-seguridad-privada"
def slugDrogas : String := "ley-organica-de-prevencion-integral-del-fenomeno-socio-economico"

-- =========================================================================
-- 1. LOTTTSV: Licencia de conducir y EA08 con cronología completa (P1-01, arts. 97, 98, 98-a, 100)
-- =========================================================================

def puntosInicialesLicenciaLOTT : Nat := 30
def vigenciaLicenciaDiasLOTT : Nat := 1825
def topeAbsolutoRecuperacionArt98 : Nat := 30

def puntosRecuperacionVoluntariaArt98 : Nat → Nat
  | 1 => 15
  | 2 => 10
  | 3 => 5
  | _ => 0

def totalRecuperableVoluntariaArt98 : Nat :=
  puntosRecuperacionVoluntariaArt98 1 +
  puntosRecuperacionVoluntariaArt98 2 +
  puntosRecuperacionVoluntariaArt98 3

def cicloObligatorioArt98a : Nat → Nat × Nat
  | 1 => (60, 15)
  | 2 => (120, 15)
  | 3 => (365, 10)
  | _ => (1825, 0)

def totalRecuperableObligatoriaArt98a : Nat :=
  (cicloObligatorioArt98a 1).2 +
  (cicloObligatorioArt98a 2).2 +
  (cicloObligatorioArt98a 3).2

/-- Cronología completa de tres ciclos obligatorios del art. 98-a desde la emisión (día 0, P1-01):
    Verifica explícitamente:
      - `1 <= l1`, `r1 >= l1 + 60`
      - `l2 > r1`, `r2 >= l2 + 120`, `r2 >= r1 + 365` (máx. 1/año)
      - `l3 > r2`, `r3 >= l3 + 365`, `r3 >= r2 + 365` (máx. 1/año)
      - `r3 <= 1825` (dentro del plazo regular quinquenal de art. 97)
      - Subsistencia de licencia frente al art. 100 (`!art100RevocaEnSegundaSuspension`). -/
structure Cronologia3CiclosArt98a where
  diaPerdida1 : Nat
  diaRec1 : Nat
  diaPerdida2 : Nat
  diaRec2 : Nat
  diaPerdida3 : Nat
  diaRec3 : Nat
  art100RevocaEnSegundaSuspension : Bool
  deriving Repr, DecidableEq, BEq

def cronologia3CiclosArt98aValida (c : Cronologia3CiclosArt98a) : Bool :=
  (!c.art100RevocaEnSegundaSuspension) &&
  c.diaPerdida1 >= 1 &&
  c.diaRec1 >= c.diaPerdida1 + 60 &&
  c.diaPerdida2 > c.diaRec1 &&
  c.diaRec2 >= c.diaPerdida2 + 120 &&
  c.diaRec2 >= c.diaRec1 + 365 &&
  c.diaPerdida3 > c.diaRec2 &&
  c.diaRec3 >= c.diaPerdida3 + 365 &&
  c.diaRec3 >= c.diaRec2 + 365 &&
  c.diaRec3 <= vigenciaLicenciaDiasLOTT

def art98aRespetaTopeArt98 (nCiclos : Nat) : Bool :=
  let recAcum :=
    if nCiclos == 0 then 0
    else if nCiclos == 1 then (cicloObligatorioArt98a 1).2
    else if nCiclos == 2 then (cicloObligatorioArt98a 1).2 + (cicloObligatorioArt98a 2).2
    else totalRecuperableObligatoriaArt98a
  recAcum <= topeAbsolutoRecuperacionArt98

inductive GravedadOperadoraLOTT where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

def multaOperadoraLOTTSbu : GravedadOperadoraLOTT → Nat
  | .leve => 4
  | .grave => 6
  | .muyGrave => 8

-- =========================================================================
-- 2. Lavado de Activos (P0-09, arts. 79–81, 84, 87 y 88):
--    Separa valor total transportado (umbral USD 10.000) de valor omitido/falso (base 30%/50%)
--    y conserva representación racional exacta sin truncar centavos.
-- =========================================================================

inductive GravedadLavado where
  | leve
  | grave
  | muyGrave
  deriving Repr, DecidableEq, BEq

def rangoMultaLavadoSbu : GravedadLavado → Nat × Nat
  | .leve => (1, 10)
  | .grave => (11, 20)
  | .muyGrave => (21, 40)

def requiereDeclaracionAduaneraLavado (valorTotalTransportadoCtv : Nat) : Bool :=
  valorTotalTransportadoCtv >= 1000000

structure CasoAduanaLavado where
  valorTotalTransportadoCtv : Nat
  valorOmitidoOFalsoCtv : Nat
  esReincidente : Bool
  autoridadImponeSancion : Bool
  deriving Repr, DecidableEq, BEq

/-- Devuelve la multa potestativa exacta en fracción de centavos `(num, 100)` solo si el total
    transportado >= USD 10.000, `0 < omitido <= total` y la autoridad decide imponerla. -/
def multaAduaneraLavadoRacional (c : CasoAduanaLavado) : Option (Nat × Nat) :=
  if !requiereDeclaracionAduaneraLavado c.valorTotalTransportadoCtv then none
  else if c.valorOmitidoOFalsoCtv == 0 || c.valorOmitidoOFalsoCtv > c.valorTotalTransportadoCtv then none
  else if !c.autoridadImponeSancion then some (0, 100)
  else
    let pct := if c.esReincidente then 50 else 30
    some (c.valorOmitidoOFalsoCtv * pct, 100)

-- =========================================================================
-- 3. Extradición (P2-12, art. 37 con prórroga +15d y suspensión), Armas (arts. 83–85),
--    Seguridad Privada (P2-13, arts. 82, 84, 86) y Drogas (P2-14, art. 43)
-- =========================================================================

def caducidadPrisionExtradicionMeses (penaMaxEcuatorianaMeses : Nat) : Option Nat :=
  if penaMaxEcuatorianaMeses == 0 then none
  else if penaMaxEcuatorianaMeses <= 60 then some 6
  else some 12

def plazoTrasladoExtradicionDias (prorrogaConcedidaDias : Nat) (suspendidoCasoFortuito : Bool) : Option Nat :=
  if suspendidoCasoFortuito then none
  else if prorrogaConcedidaDias > 15 then none
  else some (30 + prorrogaConcedidaDias)

def sancionArmasClase : Nat → Option (Nat × Nat)
  | 1 => some (50, 1)
  | 2 => some (75, 2)
  | 3 => some (100, 3)
  | _ => none

inductive SancionSeguridadPrivada where
  | multaSbu (minSbu maxSbu : Nat)
  | suspension15a30Dias
  | cancelacionDefinitiva
  deriving Repr, DecidableEq, BEq

def sancionGraveSeguridadPrivadaArt84 (ocurrenciaEn365d : Nat) (esNumeral5Laboral : Bool) :
    Option SancionSeguridadPrivada :=
  if ocurrenciaEn365d == 0 then none
  else if esNumeral5Laboral then
    if ocurrenciaEn365d == 1 then some .suspension15a30Dias
    else some .cancelacionDefinitiva
  else if ocurrenciaEn365d == 1 then some (.multaSbu 6 6)
  else if ocurrenciaEn365d == 2 then some .suspension15a30Dias
  else some .cancelacionDefinitiva

def multaOperarCanceladoSegPrivadaArt86 : SancionSeguridadPrivada := .multaSbu 15 20
def prescripcionFaltasDrogasDias : Nat := 180

-- Teoremas verificados en el kernel de Lean 4 (LOTTTSV + Especiales A4 + EA08)

theorem lott_ea08_contradiccion_y_cronologia_completa :
    totalRecuperableVoluntariaArt98 = 30 ∧
    totalRecuperableObligatoriaArt98a = 40 ∧
    totalRecuperableObligatoriaArt98a > topeAbsolutoRecuperacionArt98 ∧
    art98aRespetaTopeArt98 2 = true ∧
    art98aRespetaTopeArt98 3 = false ∧
    cronologia3CiclosArt98aValida ⟨1, 61, 62, 426, 427, 792, false⟩ = true ∧
    cronologia3CiclosArt98aValida ⟨1, 61, 62, 426, 427, 792, true⟩ = false ∧
    cronologia3CiclosArt98aValida ⟨1, 61, 62, 426, 500, 790, false⟩ = false := by
  decide +kernel

theorem lavado_p0_09_separa_total_de_omitido :
    multaAduaneraLavadoRacional ⟨1200000, 300000, false, true⟩ = some (9000000, 100) ∧
    multaAduaneraLavadoRacional ⟨1200000, 300000, true, true⟩ = some (15000000, 100) ∧
    multaAduaneraLavadoRacional ⟨999999, 300000, false, true⟩ = none ∧
    multaAduaneraLavadoRacional ⟨1200000, 300000, false, false⟩ = some (0, 100) := by
  decide +kernel

theorem extradicion_armas_y_seguridad_privada :
    plazoTrasladoExtradicionDias 0 false = some 30 ∧
    plazoTrasladoExtradicionDias 15 false = some 45 ∧
    plazoTrasladoExtradicionDias 16 false = none ∧
    plazoTrasladoExtradicionDias 0 true = none ∧
    sancionArmasClase 1 = some (50, 1) ∧
    sancionArmasClase 3 = some (100, 3) ∧
    sancionGraveSeguridadPrivadaArt84 1 false = some (.multaSbu 6 6) ∧
    sancionGraveSeguridadPrivadaArt84 2 true = some .cancelacionDefinitiva := by
  decide +kernel

end LeyesEc.Ejecutable.A4.TransitoEspecialesA4
