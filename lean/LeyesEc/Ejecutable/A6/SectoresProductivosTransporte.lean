-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

namespace LeyesEc.Ejecutable.A6.SectoresProductivosTransporte

open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

def slugInfraVial : String := "ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra"
def slugAcuicultura : String := "ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca"
def slugAviacion : String := "ley-organica-de-aviacion-civil"
def slugNavegacion : String := "ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos"
def slugSanidadAgro : String := "ley-organica-de-sanidad-agropecuaria"
def slugAgrobio : String := "ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable"
def slugPuertoBolivar : String := "ley-de-desarrollo-de-puerto-bolivar"

-- 1. Infraestructura Vial del Transporte Terrestre (arts. 49, 51–53 — P0-02 y P0-03 corregidos)
structure CasoDispositivosCargaPesada where
  causaPerjuicioODanioArt49 : Bool
  reglamentoGeneralAcreditaSupuesto : Bool
  cuentaConDispositivos : Bool
  portaEnCirculacion : Bool
  circulaEnRedVial : Bool
  deriving Repr, DecidableEq, BEq

inductive VeredictoDispositivosVial where
  | entradaFisicamenteImposible
  | sinInfraccionPorArt49
  | requiereReglamentoGeneralL4
  | sinInfraccion
  | leveArt51fHastaUnSBU
  | graveArt52fDe2a4SBU
  | concurrenciaPendienteReglamentoL4
  deriving Repr, DecidableEq, BEq

/-- Evalúa dispositivos de carga pesada bajo Infraestructura Vial arts. 49, 51.f y 52.f:
    exige perjuicio o daño a la infraestructura (art. 49), requiere determinación por el
    Reglamento General (fuera del corpus), representa art. 51 como techo «hasta un SBU»
    (nunca 1 SBU fijo) y abstiene L4 ante concurrencia sujeta a desarrollo reglamentario
    (candidato retirado de anomalías certificadas como `DESCARTE_A6_20`). -/
def evaluarDispositivosVial (c : CasoDispositivosCargaPesada) : VeredictoDispositivosVial :=
  if !c.cuentaConDispositivos && c.portaEnCirculacion then .entradaFisicamenteImposible
  else if !c.causaPerjuicioODanioArt49 then .sinInfraccionPorArt49
  else if !c.reglamentoGeneralAcreditaSupuesto then .requiereReglamentoGeneralL4
  else
    let tip51f := c.circulaEnRedVial && !c.portaEnCirculacion
    let tip52f := !c.cuentaConDispositivos
    if tip51f && tip52f then .concurrenciaPendienteReglamentoL4
    else if tip51f then .leveArt51fHastaUnSBU
    else if tip52f then .graveArt52fDe2a4SBU
    else .sinInfraccion

/-- Art. 51: multa de «hasta un salario básico unificado» (`0 < mCtv ≤ sbuCtv`). -/
def multaValidaArt51Ctv (mCtv sbuCtv : Nat) : Bool :=
  sbuCtv > 0 && 0 < mCtv && mCtv ≤ sbuCtv

-- 2. Acuicultura y Pesca (arts. 207, 215, 216, 229 — P1-11 corregido)
def rangoMultaAcuicolaRBU : (Nat × Nat) := (1, 100)
def rangoMultaPesqueraSBU : (Nat × Nat) := (1, 1500)

/-- Art. 207: 3 o más infracciones graves concurren como muy grave; 4 muy graves en 365 d -> revocatoria. -/
def concurrenciaEscalaMuyGraveAcuicultura (numGraves : Nat) : Bool := numGraves ≥ 3
def procedeRevocatoriaAcuicultura (numMuyGravesEn365d : Nat) : Bool := numMuyGravesEn365d ≥ 4

/-- Art. 229: reducción por pago voluntario en infracciones leves no impugnadas y sin resolución
    firme en 2 años previos. Lit. b (50 %) exige cumulativamente reconocimiento por escrito de
    responsabilidad Y manifestar acuerdo con la propuesta de sanción antes de la resolución. -/
def porcentajeReduccionPagoVoluntarioPesca (esLeve noImpugnada sinFirme2Anios : Bool)
    (reconocePorEscrito aceptaPropuestaSancion pagoDentro5Dias : Bool) : Nat :=
  if !esLeve || !noImpugnada || !sinFirme2Anios then 0
  else if reconocePorEscrito && aceptaPropuestaSancion then 50
  else if pagoDentro5Dias then 25
  else 0

-- 3. Aviación Civil (arts. 161–171)
inductive SujetoAviacion where
  | explotador | comandante | tripulacion | tecnicoTierra
  deriving Repr, DecidableEq, BEq

def rangoMultaAviacionLeveSBU : SujetoAviacion → (Nat × Nat)
  | .explotador => (3, 6)
  | .comandante => (1, 5)
  | .tripulacion => (1, 5)
  | .tecnicoTierra => (2, 6)

def rangoMultaAviacionGraveSBU : SujetoAviacion → (Nat × Nat)
  | .explotador => (11, 20)
  | .comandante => (6, 20)
  | .tripulacion => (6, 22)
  | .tecnicoTierra => (4, 11)

-- 4. Navegación Marítima y Fluvial (arts. 129, 131, 132, 141)
def multasTerceraClaseNavegacionSBU : List Nat := [10, 15, 20, 25, 100]

def todasDentroRangoNavegacion129 : Bool :=
  multasTerceraClaseNavegacionSBU.all (fun m => 10 ≤ m && m ≤ 100)

-- 5. Sanidad Agropecuaria (arts. 76–78), Agrobiodiversidad (art. 60) y Puerto Bolívar (arts. 1–2)
def escalaSanidadAgroSBU : List (Nat × Nat) := [(1, 2), (3, 4), (5, 6)]
def escalaAgrobioSBU : List (Nat × Nat) := [(1, 3), (4, 20), (21, 50)]
def repartoPuertoBolivarArt1 : List Nat := [50, 50]
def repartoPuertoBolivarElOro : List Nat := [70, 10, 10, 10]
def repartoPuertoBolivarMachala : List Nat := [90, 10]

-- TEOREMAS VERIFICADOS EN KERNEL
theorem vial_art49_reglamento_y_techo_art51 :
    evaluarDispositivosVial ⟨false, true, false, false, false⟩ = .sinInfraccionPorArt49 ∧
    evaluarDispositivosVial ⟨true, false, false, false, true⟩ = .requiereReglamentoGeneralL4 ∧
    evaluarDispositivosVial ⟨true, true, true, false, true⟩ = .leveArt51fHastaUnSBU ∧
    evaluarDispositivosVial ⟨true, true, false, false, false⟩ = .graveArt52fDe2a4SBU ∧
    evaluarDispositivosVial ⟨true, true, false, false, true⟩ = .concurrenciaPendienteReglamentoL4 ∧
    evaluarDispositivosVial ⟨true, true, false, true, true⟩ = .entradaFisicamenteImposible ∧
    multaValidaArt51Ctv 23000 46000 = true ∧
    multaValidaArt51Ctv 46001 46000 = false := by
  decide +kernel

theorem sanidad_agrobio_navegacion_puerto_bolivar_y_pesca :
    esParticionExactaEntera escalaSanidadAgroSBU 1 6 = true ∧
    esParticionExactaEntera escalaAgrobioSBU 1 50 = true ∧
    todasDentroRangoNavegacion129 = true ∧
    repartoPuertoBolivarArt1.foldl (· + ·) 0 = 100 ∧
    repartoPuertoBolivarElOro.foldl (· + ·) 0 = 100 ∧
    repartoPuertoBolivarMachala.foldl (· + ·) 0 = 100 ∧
    porcentajeReduccionPagoVoluntarioPesca true true true true true false = 50 ∧
    porcentajeReduccionPagoVoluntarioPesca true true true true false false = 0 ∧
    porcentajeReduccionPagoVoluntarioPesca true true true false false true = 25 ∧
    rangoMultaAviacionLeveSBU .explotador = (3, 6) ∧
    rangoMultaAviacionGraveSBU .explotador = (11, 20) := by
  decide +kernel

end LeyesEc.Ejecutable.A6.SectoresProductivosTransporte
