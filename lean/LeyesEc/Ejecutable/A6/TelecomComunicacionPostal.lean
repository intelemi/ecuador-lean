-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

namespace LeyesEc.Ejecutable.A6.TelecomComunicacionPostal

open LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia

def slugLOTEL : String := "ley-organica-de-telecomunicaciones"
def slugLOC : String := "ley-organica-de-comunicacion"
def slugPostales : String := "ley-general-de-los-servicios-postales"
def slugTransfDigital : String := "ley-organica-para-la-transformacion-digital-y-audiovisual"

-- 1. LOTEL (arts. 121–122 — P0-09 y P1-11 corregidos)
inductive ClaseInfraccionLOTEL where
  | primera | segunda | tercera | cuartaDirecta | cuartaReincidenciaTercera
  deriving Repr, DecidableEq, BEq

/-- Escala porcentual LOTEL art. 121 (clases 1–3) en cienmilésimas (`1` = 0,001 %, `100` = 0,1 %). -/
def escalaLOTELCienmilesimas : List (Nat × Nat) := [(1, 30), (31, 70), (71, 100)]

/-- Escala supletoria SBU LOTEL art. 122 (clases 1–4). -/
def escalaLOTELSupletoriaSBU : List (Nat × Nat) := [(1, 100), (101, 300), (301, 1500), (1501, 2000)]

inductive SancionLOTEL where
  | rangoPorcentajeCienmilesimas (lo hi : Nat)
  | porcentajeFijoCienmilesimas (val : Nat)
  | revocatoriaTituloHabilitante
  | rangoSupletorioSBUCentavos (loCtv hiCtv : Nat)
  | rangoSupletorioFraccionExacta (loNum hiNum den : Nat)
  | entradaInvalida
  deriving Repr, DecidableEq, BEq

/-- Calcula la sanción LOTEL arts. 121–122:
    - `cuartaDirecta`: revocatoria del título habilitante (art. 121.4), con independencia de si
      existe monto de referencia.
    - Clases 1–3 y `cuartaReincidenciaTercera` con monto de referencia: escala porcentual art. 121.
    - Sin monto de referencia (`tieneMontoRef = false`): escala supletoria en SBU (art. 122); si
      aplica el 5 % (registro de actividades / radiodifusión) y resulta fracción de centavo,
      devuelve `.rangoSupletorioFraccionExacta` sin truncamiento entero. -/
def evaluarSancionLOTEL (clase : ClaseInfraccionLOTEL) (tieneMontoRef : Bool)
    (esRegistroORadiodifusion : Bool) (sbuCtv : Nat) : SancionLOTEL :=
  match clase with
  | .cuartaDirecta => .revocatoriaTituloHabilitante
  | _ =>
      if tieneMontoRef then
        match clase with
        | .primera => .rangoPorcentajeCienmilesimas 1 30
        | .segunda => .rangoPorcentajeCienmilesimas 31 70
        | .tercera => .rangoPorcentajeCienmilesimas 71 100
        | .cuartaReincidenciaTercera => .porcentajeFijoCienmilesimas 1000
        | .cuartaDirecta => .revocatoriaTituloHabilitante
      else if sbuCtv == 0 then .entradaInvalida
      else
        let (loSbu, hiSbu) := match clase with
          | .primera => (1, 100)
          | .segunda => (101, 300)
          | .tercera => (301, 1500)
          | .cuartaReincidenciaTercera => (1501, 2000)
          | .cuartaDirecta => (1501, 2000)
        if esRegistroORadiodifusion then
          let loNum := loSbu * sbuCtv * 5
          let hiNum := hiSbu * sbuCtv * 5
          if loNum % 100 == 0 && hiNum % 100 == 0 then
            .rangoSupletorioSBUCentavos (loNum / 100) (hiNum / 100)
          else
            .rangoSupletorioFraccionExacta loNum hiNum 100
        else
          .rangoSupletorioSBUCentavos (loSbu * sbuCtv) (hiSbu * sbuCtv)

-- 2. Ley Orgánica de Comunicación (arts. 97 y 106 — P1-10 corregido)
/-- Verifica cumplimiento progresivo de asignación del espectro radioeléctrico (LOC art. 106):
    comunitario <= 34 % (alcanzable progresivamente según demanda/disponibilidad), público <= 10 %,
    público + privado >= 66 % y suma total = 100 %. -/
def cumpleEspectroLOC106 (pctCom pctPub pctPriv : Nat) : Bool :=
  pctCom ≤ 34 && pctPub ≤ 10 && pctPub + pctPriv ≥ 66 && pctCom + pctPub + pctPriv == 100

/-- Verifica cuotas de pantalla LOC art. 97 separando explícitamente las dos bases legales
    (excluyendo publicidad/televenta): >= 60 % producción nacional sobre horario apto para todo
    público y >= 10 % producción nacional independiente sobre la programación total diaria,
    incluida dentro de la producción nacional. -/
def cumpleCuotaPantallaLOC97 (minAptoTodoPublico minNacional minTotalSinPubli minIndep : Nat) : Option Bool :=
  if minAptoTodoPublico == 0 || minTotalSinPubli < minAptoTodoPublico then none
  else
    let okNac := 100 * minNacional ≥ 60 * minAptoTodoPublico && minNacional ≤ minTotalSinPubli
    let okInd := 100 * minIndep ≥ 10 * minTotalSinPubli && minIndep ≤ minNacional
    some (okNac && okInd)

-- 3. Ley General de los Servicios Postales (arts. 42, 45–47)
def escalaPostalesSBU : List (Nat × Nat) := [(1, 3), (4, 6), (7, 9)]

def escalaAMuyGravePorGravesPostales42 (gravesFirmesEnUnAnio : Nat) : Bool :=
  gravesFirmesEnUnAnio ≥ 3

-- 4. Ley Orgánica para la Transformación Digital y Audiovisual (arts. 20-s, 20-t, 20-u, 29)
inductive GravedadTransfDigital where
  | leve | grave | muyGrave
  deriving Repr, DecidableEq, BEq

def rangoMultaTransfDigitalPublicoSBU : GravedadTransfDigital → (Nat × Nat)
  | .leve => (1, 10)
  | .grave => (10, 20)
  | .muyGrave => (20, 40)

/-- Rango de multa para entidades privadas o empresas públicas en décimas de punto porcentual
    del volumen de negocio (`1` = 0,1 %, `7` = 0,7 %, `10` = 1,0 %, `15` = 1,5 %). -/
def rangoMultaTransfDigitalPrivadoDecimasPct : GravedadTransfDigital → (Nat × Nat)
  | .leve => (1, 7)
  | .grave => (7, 10)
  | .muyGrave => (10, 15)

def porcentajeCIATransfDigitalArt29 : Nat := 37

-- TEOREMAS VERIFICADOS EN KERNEL
theorem lotel_escalas_particion_exacta_y_fraccion :
    esParticionExactaEntera escalaLOTELCienmilesimas 1 100 = true ∧
    esParticionExactaEntera escalaLOTELSupletoriaSBU 1 2000 = true ∧
    evaluarSancionLOTEL .cuartaDirecta true false 46000 = .revocatoriaTituloHabilitante ∧
    evaluarSancionLOTEL .cuartaDirecta false false 46000 = .revocatoriaTituloHabilitante ∧
    evaluarSancionLOTEL .cuartaReincidenciaTercera true false 46000 = .porcentajeFijoCienmilesimas 1000 ∧
    evaluarSancionLOTEL .primera false true 46000 = .rangoSupletorioSBUCentavos 2300 230000 ∧
    evaluarSancionLOTEL .primera false true 46001 = .rangoSupletorioFraccionExacta 230005 23000500 100 := by
  decide +kernel

theorem loc_art106_espectro_progresivo_y_art97_bases :
    cumpleEspectroLOC106 34 10 56 = true ∧
    cumpleEspectroLOC106 20 10 70 = true ∧
    cumpleEspectroLOC106 34 11 55 = false ∧
    cumpleEspectroLOC106 35 10 55 = false ∧
    cumpleCuotaPantallaLOC97 900 540 1200 120 = some true ∧
    cumpleCuotaPantallaLOC97 900 539 1200 120 = some false ∧
    cumpleCuotaPantallaLOC97 900 540 1200 119 = some false := by
  decide +kernel

theorem postales_y_transf_digital_escalas :
    esParticionExactaEntera escalaPostalesSBU 1 9 = true ∧
    escalaAMuyGravePorGravesPostales42 3 = true ∧
    escalaAMuyGravePorGravesPostales42 2 = false ∧
    rangoMultaTransfDigitalPublicoSBU .muyGrave = (20, 40) ∧
    rangoMultaTransfDigitalPrivadoDecimasPct .muyGrave = (10, 15) ∧
    porcentajeCIATransfDigitalArt29 = 37 := by
  decide +kernel

end LeyesEc.Ejecutable.A6.TelecomComunicacionPostal
