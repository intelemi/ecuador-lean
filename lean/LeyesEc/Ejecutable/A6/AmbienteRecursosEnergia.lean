-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor

namespace LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

def slugCOA : String := "codigo-organico-del-ambiente"
def slugLORHUAA : String := "ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua"
def slugMineria : String := "ley-de-mineria"
def slugHidrocarburos : String := "ley-de-hidrocarburos"
def slugLOSPEE : String := "ley-organica-del-servicio-publico-de-energia-electrica"

-- 1. Código Orgánico del Ambiente (arts. 323–328, 331) con manejo explícito de ET06
inductive GrupoCapacidadCOA where
  | grupoA | grupoB | grupoC | grupoD
  deriving Repr, DecidableEq, BEq

inductive GravedadCOA where
  | leve | grave | muyGrave
  deriving Repr, DecidableEq, BEq

inductive ResultadoGrupoCOA where
  | determinado (g : GrupoCapacidadCOA)
  | fronteraAmbiguaET06 (multiploFB : Nat)
  | entradaInvalida
  deriving Repr, DecidableEq, BEq

/-- Clasificación de capacidad económica (COA art. 323) a partir de ingresos brutos en centavos
    y fracción básica gravada tarifa 0 % (`fbCentavos > 0`). En las fronteras exactas 1, 5 y 10 FB
    abstiene explícitamente por ambigüedad cerrada-cerrada certificada en Bloque 1 (`ET06`). -/
def clasificarGrupoCOA (noObligadoDeclararIR : Bool) (ingresosCtv fbCtv : Nat) : ResultadoGrupoCOA :=
  if noObligadoDeclararIR then .determinado .grupoA
  else if fbCtv == 0 then .entradaInvalida
  else if ingresosCtv == fbCtv then .fronteraAmbiguaET06 1
  else if ingresosCtv == 5 * fbCtv then .fronteraAmbiguaET06 5
  else if ingresosCtv == 10 * fbCtv then .fronteraAmbiguaET06 10
  else if ingresosCtv < fbCtv then .determinado .grupoA
  else if ingresosCtv < 5 * fbCtv then .determinado .grupoB
  else if ingresosCtv < 10 * fbCtv then .determinado .grupoC
  else .determinado .grupoD

/-- Tablas COA arts. 324–326 parseadas del corpus en décimas de SBU (10 = 1 SBU, 15 = 1,5 SBU). -/
def basesCOADecimasSBU : GravedadCOA → List Nat
  | .leve => [10, 15, 20, 25]
  | .grave => [50, 150, 350, 750]
  | .muyGrave => [100, 500, 1000, 2000]

def indiceGrupoCOA : GrupoCapacidadCOA → Nat
  | .grupoA => 0
  | .grupoB => 1
  | .grupoC => 2
  | .grupoD => 3

def baseMultaCOADecimasSBU (grav : GravedadCOA) (g : GrupoCapacidadCOA) : Nat :=
  (basesCOADecimasSBU grav).getD (indiceGrupoCOA g) 0

/-- Cálculo exacto de multa COA arts. 324–328 en fracción `(numCentavos, den)` sin truncar:
    atenuantes -50 % (`× 1/2`), agravantes +50 % (`× 3/2`), pronto pago <= 15 días -10 % (`× 9/10`).
    Si concurren atenuantes y agravantes a la vez, devuelve `none` (requiere ponderación L4). -/
def calcularMultaCOAExactaCtv (grav : GravedadCOA) (g : GrupoCapacidadCOA)
    (sbuCtv : Nat) (conAtenuante conAgravante : Bool) (diasPago : Option Nat) : Option (Nat × Nat) :=
  if sbuCtv == 0 then none
  else if conAtenuante && conAgravante then none
  else
    let baseDec := baseMultaCOADecimasSBU grav g
    let (num1, den1) :=
      if conAtenuante then (baseDec * sbuCtv * 1, 20)
      else if conAgravante then (baseDec * sbuCtv * 3, 20)
      else (baseDec * sbuCtv, 10)
    match diasPago with
    | some d => if d ≤ 15 then some (num1 * 9, den1 * 10) else some (num1, den1)
    | none => some (num1, den1)

/-- COA art. 331: reincidencia por infracción de la misma naturaleza con resolución firme y
    ejecutoriada previa, dentro del plazo de tres años calendario exactos. -/
def esReincidenciaCOA3Anios (mismaNaturaleza resolucionFirmePrev : Bool)
    (a1 m1 d1 a2 m2 d2 : Nat) : Bool :=
  if !mismaNaturaleza || !resolucionFirmePrev then false
  else
    let posterior := (a2 > a1) || (a2 == a1 && (m2 > m1 || (m2 == m1 && d2 ≥ d1)))
    let dentro3Anios := (a2 < a1 + 3) || (a2 == a1 + 3 && (m2 < m1 || (m2 == m1 && d2 ≤ d1)))
    posterior && dentro3Anios

-- 2. LORHUAA (arts. 152, 160–162)
def escalaLORHUAASBU : List (Nat × Nat) := [(1, 10), (11, 50), (51, 150)]

def rangoMultaLORHUAASBU : GravedadCOA → (Nat × Nat)
  | .leve => (1, 10)
  | .grave => (11, 50)
  | .muyGrave => (51, 150)

/-- LORHUAA art. 160: absorción en concurrencia por la infracción más grave. -/
def absorcionConcurrenciaLORHUAA (g1 g2 : GravedadCOA) : GravedadCOA :=
  match g1, g2 with
  | .muyGrave, _ => .muyGrave
  | _, .muyGrave => .muyGrave
  | .grave, _ => .grave
  | _, .grave => .grave
  | .leve, .leve => .leve

/-- LORHUAA art. 161: repetición del valor asumido en remediación con recargo máximo del 20 %
    (fracción exacta `(numCentavos, den)` sin truncar: `valor * 120 / 100 = valor * 6 / 5`). -/
def montoMaximoRepeticionRemediacionLORHUAA (valorAsumidoCtv : Nat) : Option (Nat × Nat) :=
  if valorAsumidoCtv == 0 then none
  else some (valorAsumidoCtv * 6, 5)

def esParticionExactaEntera (tramos : List (Nat × Nat)) (lo hi : Nat) : Bool :=
  (List.range (hi - lo + 1)).all (fun off =>
    let x := lo + off
    (tramos.filter (fun p => p.1 ≤ x && x ≤ p.2)).length == 1)

-- 3. Ley de Minería (arts. 34, 57, 93, 133-innum-3, 134, 134-innum-1, 138-innum-1)
inductive EtapaMineraPatente where
  | artesanalExentaArt134
  | pequenaMineriaSimultaneaArt34
  | exploracionAnios1a4
  | exploracionPosterior
  | explotacion
  deriving Repr, DecidableEq, BEq

/-- Patente anual de conservación (Ley de Minería arts. 34 y 134) en décimas de punto porcentual de
    RBU/ha (`0` = exenta artesanal art. 134; `20` = 2 % pequeña minería simultánea art. 34 inc. final;
    `25` = 2,5 %, `50` = 5 %, `100` = 10 %). -/
def tasaPatenteMineraDecimasPct : EtapaMineraPatente → Nat
  | .artesanalExentaArt134 => 0
  | .pequenaMineriaSimultaneaArt34 => 20
  | .exploracionAnios1a4 => 25
  | .exploracionPosterior => 50
  | .explotacion => 100

inductive RegimenMineroRegalia where
  | generalArt93
  | pequenaMineriaArt93
  | mineriaArtesanalArt134
  deriving Repr, DecidableEq, BEq

/-- Regalía minera en puntos base (Ley de Minería arts. 93 y 134):
    - `mineriaArtesanalArt134`: exenta (`0` pb, art. 134);
    - `pequenaMineriaArt93`: exactamente `3 %` (`300` pb, art. 93);
    - `generalArt93`: entre `3 %` y `8 %` (`300 ≤ pb ≤ 800`, art. 93). -/
def regaliaMineraValidaPB (reg : RegimenMineroRegalia) (pb : Nat) : Bool :=
  match reg with
  | .mineriaArtesanalArt134 => pb == 0
  | .pequenaMineriaArt93 => pb == 300
  | .generalArt93 => 300 ≤ pb && pb ≤ 800

/-- Ley de Minería art. 57: multa por actividad minera ilegal (200 a 500 RBU). -/
def rangoMultaMineriaIlegalRBU : Nat × Nat := (200, 500)

inductive RegimenMineriaMetalicaSubterranea where
  | artesanalHasta10
  | pequenaHasta300
  | mediana301a1000
  | granEscalaMayor1000
  deriving Repr, DecidableEq, BEq

def clasificarProduccionMetalicaSubterranea (tDia : Nat) (conPermisoArtesanal : Bool) : Option RegimenMineriaMetalicaSubterranea :=
  if tDia == 0 then none
  else if conPermisoArtesanal && tDia ≤ 10 then some .artesanalHasta10
  else if tDia ≤ 300 then some .pequenaHasta300
  else if tDia ≤ 1000 then some .mediana301a1000
  else some .granEscalaMayor1000

-- 4. Ley de Hidrocarburos (art. 78-innum-3)
inductive SancionHidrocarburos78i3 where
  | multaRBU (lo hi : Nat)
  | maximoYRevocatoriaDefinitiva (multaMaxRBU : Nat)
  | entradaInvalida
  deriving Repr, DecidableEq, BEq

/-- Hidrocarburos art. 78-innum-3: 1.ª vez 15–25 RBU; 2.ª vez 25–50 RBU; 3.ª vez máximo (50 RBU)
    y revocatoria definitiva del permiso de operación correspondiente. -/
def evaluarSancionHidrocarburos78i3 (vez : Nat) : SancionHidrocarburos78i3 :=
  match vez with
  | 1 => .multaRBU 15 25
  | 2 => .multaRBU 25 50
  | 3 => .maximoYRevocatoriaDefinitiva 50
  | _ => .entradaInvalida

-- 5. LOSPEE (arts. 66–68) — consistente 100 % con DESCARTE_A6_01 en Z3 (P0-07)
inductive SujetoLOSPEE where
  | empresaElectrica
  | consumidorFinal
  | tercero
  deriving Repr, DecidableEq, BEq

inductive GravedadLOSPEE where
  | leve
  | grave
  deriving Repr, DecidableEq, BEq

inductive ModoLecturaLOSPEE where
  | conjuntivaArt66y68
  | especialidadArt68
  deriving Repr, DecidableEq, BEq

inductive SancionLOSPEE where
  | rangoSBU (lo hi : Nat)
  | techoHastaSBU (techo : Nat)
  | noTipificado
  deriving Repr, DecidableEq, BEq

/-- Sanción pecuniaria LOSPEE arts. 66–68:
    - Bajo `conjuntivaArt66y68` (piso general art. 66 = 2 SBU ∧ art. 68): consumidor final no
      reincidente colapsa a `[2, 2]` SBU y reincidente a `[2, 4]` SBU (exactamente igual que Z3).
    - Bajo `especialidadArt68`: consumidor final tiene cota superior `hasta 2 SBU` / `hasta 4 SBU`
      (`0 < m ≤ techo`, sin inventar un piso mínimo de 1 SBU). -/
def sancionLOSPEE (modo : ModoLecturaLOSPEE) (suj : SujetoLOSPEE) (grav : GravedadLOSPEE) (reincidente : Bool) : SancionLOSPEE :=
  match suj, grav, reincidente with
  | .empresaElectrica, .leve, false => .rangoSBU 20 20
  | .empresaElectrica, .leve, true => .rangoSBU 30 30
  | .empresaElectrica, .grave, false => .rangoSBU 30 30
  | .empresaElectrica, .grave, true => .rangoSBU 40 40
  | .consumidorFinal, .grave, false =>
      match modo with
      | .conjuntivaArt66y68 => .rangoSBU 2 2
      | .especialidadArt68 => .techoHastaSBU 2
  | .consumidorFinal, .grave, true =>
      match modo with
      | .conjuntivaArt66y68 => .rangoSBU 2 4
      | .especialidadArt68 => .techoHastaSBU 4
  | .tercero, .grave, false => .rangoSBU 20 20
  | .tercero, .grave, true => .rangoSBU 30 30
  | _, .leve, _ => .noTipificado

-- TEOREMAS VERIFICADOS EN KERNEL
theorem coa_et06_fronteras_1_5_10_abstienen :
    clasificarGrupoCOA false 1172200 1172200 = .fronteraAmbiguaET06 1 ∧
    clasificarGrupoCOA false 5861000 1172200 = .fronteraAmbiguaET06 5 ∧
    clasificarGrupoCOA false 11722000 1172200 = .fronteraAmbiguaET06 10 ∧
    clasificarGrupoCOA true 99999999 0 = .determinado .grupoA ∧
    clasificarGrupoCOA false 500000 0 = .entradaInvalida := by
  decide +kernel

theorem coa_bases_monotonas_pronto_pago_y_reincidencia_3a :
    baseMultaCOADecimasSBU .leve .grupoA < baseMultaCOADecimasSBU .leve .grupoB ∧
    baseMultaCOADecimasSBU .leve .grupoB < baseMultaCOADecimasSBU .leve .grupoC ∧
    baseMultaCOADecimasSBU .leve .grupoC < baseMultaCOADecimasSBU .leve .grupoD ∧
    baseMultaCOADecimasSBU .grave .grupoD < baseMultaCOADecimasSBU .muyGrave .grupoD ∧
    calcularMultaCOAExactaCtv .leve .grupoB 46000 false false (some 15) = some (6210000, 100) ∧
    calcularMultaCOAExactaCtv .grave .grupoA 46000 true true (some 10) = none ∧
    esReincidenciaCOA3Anios true true 2023 3 15 2026 3 15 = true ∧
    esReincidenciaCOA3Anios true true 2023 3 15 2026 3 16 = false := by
  decide +kernel

theorem lorhuaa_art160_162_particion_absorcion_y_recargo :
    esParticionExactaEntera escalaLORHUAASBU 1 150 = true ∧
    absorcionConcurrenciaLORHUAA .leve .muyGrave = .muyGrave ∧
    montoMaximoRepeticionRemediacionLORHUAA 100000 = some (600000, 5) := by
  decide +kernel

theorem mineria_patente_regimenes_y_regalias :
    tasaPatenteMineraDecimasPct .artesanalExentaArt134 = 0 ∧
    tasaPatenteMineraDecimasPct .pequenaMineriaSimultaneaArt34 = 20 ∧
    tasaPatenteMineraDecimasPct .exploracionAnios1a4 < tasaPatenteMineraDecimasPct .exploracionPosterior ∧
    tasaPatenteMineraDecimasPct .exploracionPosterior < tasaPatenteMineraDecimasPct .explotacion ∧
    regaliaMineraValidaPB .generalArt93 300 = true ∧
    regaliaMineraValidaPB .generalArt93 800 = true ∧
    regaliaMineraValidaPB .generalArt93 801 = false ∧
    regaliaMineraValidaPB .pequenaMineriaArt93 300 = true ∧
    regaliaMineraValidaPB .pequenaMineriaArt93 800 = false ∧
    regaliaMineraValidaPB .mineriaArtesanalArt134 0 = true ∧
    regaliaMineraValidaPB .mineriaArtesanalArt134 300 = false ∧
    rangoMultaMineriaIlegalRBU = (200, 500) ∧
    clasificarProduccionMetalicaSubterranea 300 false = some .pequenaHasta300 ∧
    clasificarProduccionMetalicaSubterranea 301 false = some .mediana301a1000 := by
  decide +kernel

theorem lospee_y_hidrocarburos_escalas :
    sancionLOSPEE .conjuntivaArt66y68 .empresaElectrica .grave true = .rangoSBU 40 40 ∧
    sancionLOSPEE .conjuntivaArt66y68 .consumidorFinal .grave false = .rangoSBU 2 2 ∧
    sancionLOSPEE .especialidadArt68 .consumidorFinal .grave false = .techoHastaSBU 2 ∧
    sancionLOSPEE .especialidadArt68 .consumidorFinal .grave true = .techoHastaSBU 4 ∧
    evaluarSancionHidrocarburos78i3 1 = .multaRBU 15 25 ∧
    evaluarSancionHidrocarburos78i3 2 = .multaRBU 25 50 ∧
    evaluarSancionHidrocarburos78i3 3 = .maximoYRevocatoriaDefinitiva 50 := by
  decide +kernel

end LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
