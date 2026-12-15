-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A3.CodigoCivil

namespace LeyesEc.Ejecutable.A5.CootadTerritorial

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def slugCOOTAD : String := "codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion"
def slugConstitucionCOOTAD : String := "constitucion-de-la-republica-del-ecuador"
def slugAmazonia : String := "ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica"

/-- Tabla HISTÓRICA transitoria 2010 de ponderación de los 7 criterios constitucionales
    (COOTAD Disposición Transitoria Octava: «se aplicará durante los siguientes dos años a partir
    de la promulgación», P2-07), parseada directamente desde el corpus. -/
structure FilaPonderacionDT8 where
  nivel : String
  pesosPct : List Nat
  deriving Repr, DecidableEq, BEq

def tablaHistoricaPonderacionDT8COOTAD2010 : List FilaPonderacionDT8 := [
  ⟨"Provincia", [10, 14, 53, 5, 2, 6, 10]⟩,
  ⟨"Cantón", [10, 13, 50, 5, 6, 6, 10]⟩,
  ⟨"Parroquia", [15, 15, 50, 5, 0, 5, 10]⟩
]

def sumaListaNat (xs : List Nat) : Nat :=
  xs.foldl (· + ·) 0

/-- Regímenes poblacionales de creación cantonal (COOTAD art. 22, P0-10). -/
inductive RegimenCantonCOOTAD22 where
  | general50k
  | amazonicoOFronterizo10k
  | historicoAncestral20k (aniosParroquia : Nat) (anterior13Mayo1830 : Bool) (continuidadAncestralValidada : Bool)
  deriving Repr, DecidableEq, BEq

/-- Regímenes poblacionales de creación parroquial rural (COOTAD art. 26, P0-10). -/
inductive RegimenParroquiaCOOTAD26 where
  | general10k
  | amazonicoOFronterizoJustificado2k (interesNacionalJustificado : Bool)
  | indigenaAfroMontubia5k
  | zonaNoDelimitadaConsulta5k
  deriving Repr, DecidableEq, BEq

/-- Creación territorial completa incluyendo excepciones, límites de superficie (≤ 20 % territorio
    nacional), conurbación/contigüidad e informes técnicos (Const. arts. 244, 247; COOTAD arts. 15, 22, 26; P0-10). -/
inductive SolicitudCreacionTerritorial where
  | region (provincias : Nat) (continuidad : Bool) (superficieKm2 superficieNacionalKm2 : Nat)
      (pobRegional pobNacional : Nat) (equilibrioYCondicionesArt15 : Bool)
  | distritoMetropolitano (pobDistrito pobNacional : Nat) (contiguidadYConurbacion : Bool)
  | canton (regimen : RegimenCantonCOOTAD22) (pobTotal pobCabecera aniosParroquia : Nat)
      (delimitacionEInformesTecnicos consultaFavorable : Bool)
  | parroquiaRural (regimen : RegimenParroquiaCOOTAD26) (pobTotal pobCabecera : Nat)
      (iniciativaCiudadana : Bool) (firmasMayores18 totalMayores18 : Nat) (informesTecnicos : Bool)
  deriving Repr, DecidableEq, BEq

def cumpleCreacionTerritorial : SolicitudCreacionTerritorial → Option Bool
  | .region prov cont sup supNac pobR pobN eqArt15 =>
      if pobN == 0 || supNac == 0 || pobR > pobN || sup > supNac then none
      else some (prov ≥ 2 && cont && sup > 20000 && sup * 100 ≤ 20 * supNac && pobR * 100 > 5 * pobN && eqArt15)
  | .distritoMetropolitano pobD pobN contigConurb =>
      if pobN == 0 || pobD > pobN then none
      else some (contigConurb && pobD * 100 > 7 * pobN)
  | .canton reg pobT pobC aniosP infTec consFav =>
      if pobC > pobT then none
      else
        let okPob := match reg with
          | .general50k => pobT ≥ 50000 && pobC ≥ 12000
          | .amazonicoOFronterizo10k => pobT ≥ 10000
          | .historicoAncestral20k aniosHist pre1830 contAnc =>
              pobT ≥ 20000 && aniosHist ≥ 200 && pre1830 && contAnc
        some (okPob && aniosP ≥ 10 && infTec && consFav)
  | .parroquiaRural reg pobT pobC inic firmas totMay18 infTec =>
      if pobC > pobT || (inic && (totMay18 == 0 || firmas > totMay18)) then none
      else
        let okPob := match reg with
          | .general10k => pobT ≥ 10000 && pobC ≥ 2000
          | .amazonicoOFronterizoJustificado2k just => just && pobT ≥ 2000
          | .indigenaAfroMontubia5k => pobT ≥ 5000
          | .zonaNoDelimitadaConsulta5k => pobT ≥ 5000
        let okFirmas := if inic then firmas * 100 ≥ 10 * totMay18 else true
        some (okPob && okFirmas && infTec)

/-- Nivel de GAD y clase de ingreso para transferencias (COOTAD arts. 192, 198.1, 198.6 y DT 1.ª-2; P0-11, P1-17).
    - Solo GAD provinciales y municipales están sujetos a la regla de asignación mínima prioritaria;
      los GAD parroquiales rurales NO sufren penalización por art. 198.1.
    - En 2026 el seguimiento rige desde el 1 de diciembre de 2026 (DT 1.ª-2 lit. a); fechas anteriores
      (p. ej. enero 2026) no sufren penalización. -/
inductive NivelGAD where
  | provincial
  | municipalODistrital
  | parroquialRural
  deriving Repr, DecidableEq, BEq

inductive ClaseIngresoTransferencia where
  | permanentes
  | noPermanentes
  deriving Repr, DecidableEq, BEq

def umbralInversionPrioritariaPorFecha (f : FechaCivil) : Option Nat :=
  if !fechaCivilValida f then none
  else if fechaLt f ⟨2026, 12, 1⟩ then none
  else if f.anio == 2026 then some 65
  else if f.anio == 2027 then some 68
  else some 70

def porcentajesTransferenciaGAD (nivel : NivelGAD) (fechaEval : FechaCivil)
    (gastoInversionComputable egresosNoFinancieros : Nat) : Option (Nat × Nat) :=
  if !fechaCivilValida fechaEval || egresosNoFinancieros == 0 || gastoInversionComputable > egresosNoFinancieros then
    none
  else match nivel with
  | .parroquialRural => some (21, 10)
  | .provincial | .municipalODistrital =>
      match umbralInversionPrioritariaPorFecha fechaEval with
      | none => some (21, 10)
      | some minPct =>
          if gastoInversionComputable * 100 ≥ minPct * egresosNoFinancieros then
            some (21, 10)
          else
            some (15, 5)

def distribucionNivelesGADCOOTAD : List Nat := [27, 67, 6]

/-- Regla de gasto permanente vs. no permanente (COOTAD art. 198, P1-18):
    separa recursos por origen (`transfPermanentesCtv` y `transfNoPermanentesCtv`) en centavos exactos,
    exigiendo que las transferencias del 10 % no permanente financien exclusivamente egresos no permanentes. -/
def cumpleReglaGastoCOOTAD198 (esParroquiaRural : Bool)
    (transfPermanentesCtv transfNoPermanentesCtv gastoPermanenteCtv gastoNoPermanenteCtv sbuCtv : Nat) : Option Bool :=
  let totalTransf := transfPermanentesCtv + transfNoPermanentesCtv
  if sbuCtv == 0 || totalTransf == 0 || gastoPermanenteCtv + gastoNoPermanenteCtv != totalTransf then
    none
  else if gastoNoPermanenteCtv < transfNoPermanentesCtv then
    -- Viola COOTAD art. 198 inc. 1 in fine: el 10 % de no permanentes debe financiar egresos no permanentes
    some false
  else if !esParroquiaRural || totalTransf ≥ 570 * sbuCtv then
    some (gastoPermanenteCtv * 100 ≤ 30 * totalTransf)
  else if totalTransf < 200 * sbuCtv then
    some (gastoPermanenteCtv ≤ 170 * sbuCtv && gastoNoPermanenteCtv * 100 ≥ 10 * totalTransf)
  else
    some (gastoPermanenteCtv ≤ 170 * sbuCtv)

/-- Remoción de autoridades de elección popular de los GAD (COOTAD art. 336, P1-19):
    separa explícitamente composición, denominador (excluye al ejecutivo si él es el denunciado;
    si el denunciado es legislador, el ejecutivo integra el cálculo y el legislador denunciado
    NO puede votar) y votos a favor. -/
structure CasoRemocionGAD336 where
  totalLegisladores : Nat
  incluyeEjecutivoEnOrgano : Bool
  denunciadoEsEjecutivo : Bool
  votosFavor : Nat
  votoDenunciado : Bool
  deriving Repr, DecidableEq, BEq

def apruebaRemocionGAD336 (c : CasoRemocionGAD336) : Option Bool :=
  if c.totalLegisladores == 0 then none
  else
    let denom :=
      if c.denunciadoEsEjecutivo then c.totalLegisladores
      else c.totalLegisladores + (if c.incluyeEjecutivoEnOrgano then 1 else 0)
    let maxVotantes :=
      if c.denunciadoEsEjecutivo then denom
      else denom - 1
    if denom == 0 || c.votosFavor > denom then none
    else if c.votoDenunciado || c.votosFavor > maxVotantes then some false
    else
      let req23 := (2 * denom + 2) / 3
      some (c.votosFavor ≥ req23)

def cumpleTarifaPredialCOOTAD (urbano : Bool) (centesimasPorMil : Nat) : Bool :=
  if urbano then 25 ≤ centesimasPorMil && centesimasPorMil ≤ 500
  else 25 ≤ centesimasPorMil && centesimasPorMil ≤ 300

def cumpleTarifaPatenteCOOTAD (centavosUsd : Nat) : Bool :=
  1000 ≤ centavosUsd && centavosUsd ≤ 2500000

def repartoAmazoniaArt60Anios1a5 : List Nat := [26, 55, 10, 1, 3, 5]
def repartoAmazoniaArt60DesdeAnio6 : List Nat := [28, 58, 13, 1]
def repartoAmazoniaArt65Influencia : List Nat := [45, 15, 40]
def repartoAmazoniaArt65Regional : List Nat := [50, 30, 20]

theorem cootad_dt8_historica_y_art192_cierre_exacto_100 :
    sumaListaNat distribucionNivelesGADCOOTAD = 100 ∧
    tablaHistoricaPonderacionDT8COOTAD2010.length = 3 ∧
    tablaHistoricaPonderacionDT8COOTAD2010.all (fun f => sumaListaNat f.pesosPct == 100) = true := by
  decide +kernel

theorem amazonia_arts60_y_65_cierre_exacto_100 :
    sumaListaNat repartoAmazoniaArt60Anios1a5 = 100 ∧
    sumaListaNat repartoAmazoniaArt60DesdeAnio6 = 100 ∧
    sumaListaNat repartoAmazoniaArt65Influencia = 100 ∧
    sumaListaNat repartoAmazoniaArt65Regional = 100 := by
  decide +kernel

theorem cootad_creacion_territorial_excepciones_y_limites :
    -- Región > 20 % territorio nacional rechazada (COOTAD art. 15, P0-10)
    cumpleCreacionTerritorial (.region 2 true 55000 250000 1000000 18000000 true) = some false ∧
    cumpleCreacionTerritorial (.region 2 true 40000 250000 1000000 18000000 true) = some true ∧
    -- Cantón amazónico/fronterizo 10k e histórico 20k/200a/pre-1830
    cumpleCreacionTerritorial (.canton .amazonicoOFronterizo10k 10000 3000 10 true true) = some true ∧
    cumpleCreacionTerritorial (.canton (.historicoAncestral20k 200 true true) 20000 5000 200 true true) = some true ∧
    -- Parroquia amazónica/fronteriza 2k y rechazo de firmas > padrón
    cumpleCreacionTerritorial (.parroquiaRural (.amazonicoOFronterizoJustificado2k true) 2000 500 false 0 0 true) = some true ∧
    cumpleCreacionTerritorial (.parroquiaRural .general10k 10000 2000 true 7000 6000 true) = none := by
  decide +kernel

theorem cootad_transferencias_sujeto_fecha_y_origen_198 :
    -- Parroquial rural nunca penalizado; enero 2026 sin penalización; dic 2026 aplica 65 % (P0-11)
    porcentajesTransferenciaGAD .parroquialRural ⟨2028, 6, 1⟩ 40 100 = some (21, 10) ∧
    porcentajesTransferenciaGAD .municipalODistrital ⟨2026, 1, 15⟩ 40 100 = some (21, 10) ∧
    porcentajesTransferenciaGAD .municipalODistrital ⟨2026, 12, 1⟩ 64 100 = some (15, 5) ∧
    porcentajesTransferenciaGAD .municipalODistrital ⟨2026, 12, 1⟩ 65 100 = some (21, 10) ∧
    -- Origen no permanente no puede financiar gasto permanente (P1-18)
    cumpleReglaGastoCOOTAD198 true 5000000 3000000 6000000 2000000 46000 = some false ∧
    cumpleReglaGastoCOOTAD198 false 80000000 20000000 30000000 70000000 46000 = some true := by
  decide +kernel

theorem cootad_remocion_denominador_y_tributos :
    -- Legislador denunciado: 9 legisladores + 1 ejecutivo = denom 10 (2/3 = 7); máximo 9 votantes
    apruebaRemocionGAD336 ⟨9, true, false, 7, false⟩ = some true ∧
    apruebaRemocionGAD336 ⟨9, true, false, 6, false⟩ = some false ∧
    apruebaRemocionGAD336 ⟨9, true, false, 10, false⟩ = some false ∧
    -- Ejecutivo denunciado: excluido del cálculo (denom = 9, 2/3 = 6)
    apruebaRemocionGAD336 ⟨9, true, true, 6, false⟩ = some true ∧
    cumpleTarifaPredialCOOTAD true 500 = true ∧
    cumpleTarifaPatenteCOOTAD 1000 = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5.CootadTerritorial
