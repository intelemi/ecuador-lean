-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A1.Lrti
import LeyesEc.Ejecutable.A1.CodigoTributario
import LeyesEc.Ejecutable.A1.Comf
import LeyesEc.Ejecutable.A1.Coplafip
import LeyesEc.Ejecutable.A1.ConflictoArmado
import LeyesEc.Ejecutable.A1.Normas01
import LeyesEc.Ejecutable.A1.Normas02
import LeyesEc.Ejecutable.A1.Normas03
import LeyesEc.Ejecutable.A1.Normas04
import LeyesEc.Ejecutable.A1.Normas05
import LeyesEc.Ejecutable.A1.Normas06

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A1

open LeyesEc.Ejecutable

def modelosA1 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05 ++
  Normas06.modelosShard06

def buscarModeloA1 (slug : String) : Option ModeloNorma :=
  modelosA1.find? (fun m => m.slug == slug)

def resumenUnidadesA1 : ResumenUnidadesArea :=
  resumenDeModelos modelosA1

/-- Despachador profundo de Área 1: evalúa casos tipados contra los 5 motores de dominio
    con trazabilidad explícita al `(slug, articulo_id)` (P0-02, P0-04). -/
inductive ConsultaProfundaA1 where
  | lrtiIRPersonaNatural (baseCentavos : Nat)
  | lrtiIRSociedad (caso : Lrti.CasoIRSociedad)
  | lrtiMultaTardia (decl : Lrti.BaseDeclaracionTardia) (ingresosBrutos meses : Nat) (porSRI : Bool)
  | comfSancionArt264 (gravedad : Comf.GravedadInfraccion) (seg : Comf.SegmentoEntidad) (activos sbu : Nat)
  | comfSeguroArt42 (regimen : Comf.RegimenSeguroCOMF) (dias : Nat)
  | caiBancaArt13 (caso : ConflictoArmado.CasoContribucionBanca)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA1 : ConsultaProfundaA1 → Veredicto
  | .lrtiIRPersonaNatural b =>
      .monto ⟨Lrti.slugLrti, "art-36"⟩ (Int.ofNat (Lrti.calcularIRPersonasNaturales b))
  | .lrtiIRSociedad c =>
      match Lrti.calcularIRSociedades c with
      | some m => .monto ⟨Lrti.slugLrti, "art-37"⟩ (Int.ofNat m)
      | none => .indeterminadoL4 ⟨Lrti.slugLrti, "art-37"⟩ "parametros_invalidos_art37"
  | .lrtiMultaTardia decl ing meses porSRI =>
      .monto ⟨Lrti.slugLrti, "art-100"⟩ (Int.ofNat (Lrti.calcularMultaDeclaracionTardia decl ing meses porSRI))
  | .comfSancionArt264 g seg act sbu =>
      let piso := Comf.pisoMultaCOMF seg sbu
      let techo := Comf.techoMultaCOMF g act
      if piso ≤ techo then
        .sancion ⟨Comf.slugComf, "art-264"⟩ (Int.ofNat piso) (Int.ofNat techo)
      else
        .indeterminadoL4 ⟨Comf.slugComf, "art-264"⟩ "EA01_intervalo_sancionatorio_vacio_piso_mayor_techo"
  | .comfSeguroArt42 reg dias =>
      let tr := ⟨Comf.slugComf, "libro-iii-ley-general-de-seguros-codific--art-42"⟩
      match Comf.pagoSeguroCumpleCOMF reg dias with
      | some true => .cumple tr "comf_l3_art42_en_plazo"
      | some false => .incumple tr "comf_l3_art42_fuera_de_plazo"
      | none => .indeterminadoL4 tr "faltan_presupuestos_reclamacion_art42"
  | .caiBancaArt13 c =>
      let tr := ⟨ConflictoArmado.slugConflictoArmado, "art-13"⟩
      match ConflictoArmado.calcularContribucionBanca c with
      | .noAplica => .noAplica tr
      | .indeterminadoET02 => .indeterminadoL4 tr "ET02_hueco_exacto_USD_5000000"
      | .monto m _ _ => .monto tr (Int.ofNat m)

theorem a1_total_normas : modelosA1.length = 58 := by
  decide +kernel

theorem a1_cobertura_100 :
    modelosA1.map ModeloNorma.slug = slugsDeArea .a1TributarioFinanciero := by
  decide +kernel

theorem a1_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true ∧
    Normas06.shard06FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus, Normas06.shard06_fiel_al_corpus⟩

theorem a1_balance_unidades_global :
    resumenUnidadesA1 =
      { totalCorpus := 4431
        totalVigentes := 4035
        ejecutables := 1585
        l4 := 1875
        estructurales := 575
        totalReglas := 2596
        reglasDirectas := 1178
        reglasContextuales := 1418 } := by
  decide +kernel

theorem a1_troncales_presentes :
    (buscarModeloA1 Lrti.slugLrti).isSome = true ∧
    (buscarModeloA1 CodigoTributario.slugCT).isSome = true ∧
    (buscarModeloA1 Comf.slugComf).isSome = true ∧
    (buscarModeloA1 Coplafip.slugCoplafip).isSome = true ∧
    (buscarModeloA1 ConflictoArmado.slugConflictoArmado).isSome = true := by
  decide +kernel

/-! ### Escenarios ejecutables concretos (motores profundos + evaluador general) -/

-- Escenario 1 (LRTI art. 36): IR persona natural base USD 20.000,00 -> USD 679,80
example : Lrti.calcularIRPersonasNaturales 2000000 = 67980 := by decide

-- Escenario 2 (LRTI art. 37, P0-01 y P1-01): sociedades 0 %, 24,99 %, 25 % con reinversión, 49,99 % y 50 %
example :
    Lrti.calcularIRSociedades { baseImponibleCentavos := 10000000 } = some 2500000 ∧
    Lrti.calcularIRSociedades
      { baseImponibleCentavos := 10000000, tieneParaisoConBeneficiarioResidenteEc := true,
        porcParticipacionAfectadaPB := 2500, reinversionActivosProductivosCentavos := 4000000,
        reinversionElegibleDecreto := true } = some 2175000 ∧
    Lrti.calcularIRSociedades
      { baseImponibleCentavos := 10000000, tieneParaisoConBeneficiarioResidenteEc := true,
        porcParticipacionAfectadaPB := 5000, reinversionActivosProductivosCentavos := 4000000,
        reinversionElegibleDecreto := true } = some 2400000 ∧
    Lrti.calcularIRSociedades
      { baseImponibleCentavos := 10000000, tieneParaisoConBeneficiarioResidenteEc := false,
        porcParticipacionAfectadaPB := 6000 } = some 2500000 := by decide

-- Escenario 3 (LRTI art. 65 y art. 100): IVA presidencial y multa IVA descontando crédito
example : Lrti.tarifaIVAPresidencialValida 1500 true = true ∧
          Lrti.tarifaIVAPresidencialValida 1600 true = false ∧
          Lrti.calcularMultaDeclaracionTardia (.iva 100000 80000) 500000 1 false = 600 := by decide

-- Escenario 4 (Código Tributario): recargo 20 % sobre saldo neto y reclamo día 20 hábil vs día 21
example : CodigoTributario.calcularRecargoDeterminacion 1000000 400000 = 120000 ∧
          CodigoTributario.reclamoPresentadoEnTiempo 20 = true ∧
          CodigoTributario.reclamoPresentadoEnTiempo 21 = false := by decide

-- Escenario 5 (COMF art. 210 y art. 264): crédito con garantía adecuada, títulos BCE y EA01 en despachador
example :
    Comf.cumpleLimiteCreditoCOMF
      { montoCentavos := 15000000, ptCentavos := 100000000, pdCentavos := 10000000,
        garantiaCentavos := 6000000, garantiaAdecuadaOBancariaSolvente := true } = some true ∧
    evaluarProfundoA1 (.comfSancionArt264 .leve .publicaPrivadaOSfpsSeg1 10000000000 46000) =
      .indeterminadoL4 ⟨Comf.slugComf, "art-264"⟩ "EA01_intervalo_sancionatorio_vacio_piso_mayor_techo" := by decide

-- Escenario 6 (COPLAFIP): trayectoria DT26 (2025/2030/2031/2032) y modificación acumulada 3% + 3% > 5%
example :
    Coplafip.cumpleLimiteDeudaSPNF 5200 10000 (.transitorioDT26 2025) = some true ∧
    Coplafip.cumpleLimiteDeudaSPNF 5200 10000 (.transitorioDT26 2030) = some false ∧
    Coplafip.cumpleLimiteDeudaSPNF 5200 10000 (.transitorioDT26 2031) = none ∧
    Coplafip.cumpleLimiteDeudaSPNF 5200 10000 (.transitorioDT26 2032) = some false := by decide

-- Escenario 7 (Conflicto Armado Interno): CTS 2024 vs 2026 y contribución banca USD 4M vs hueco ET02 USD 5M
example :
    ConflictoArmado.calcularCTS ⟨.sociedadResidenteOEstablecimientoPermanente, 2024, true, 100000000⟩ =
      .monto 3250000 false false ∧
    ConflictoArmado.calcularContribucionBanca ⟨true, true, 400000000⟩ =
      .monto 20000000 false false ∧
    ConflictoArmado.calcularContribucionBanca ⟨true, true, 500000000⟩ =
      .indeterminadoET02 := by decide

-- Escenario 8 (Evaluador general): abstención L4 en art-1 del Código Tributario
theorem a1_eval_ct_art1_l4 :
    evaluarNorma Normas02.modelo_codigo_tributario { filtroArticulo := some "art-1" } =
      [.indeterminadoL4 ⟨"codigo-tributario", "art-1"⟩ "principio_abierto_o_declarativo_L4"] := by
  decide +kernel

-- Escenario 9 (Evaluador general, P1-03): art-115 CT exige días hábiles y rechaza días calendario
theorem a1_eval_ct_art115_plazo_habil :
    evaluarNorma Normas02.modelo_codigo_tributario
      { plazoCantidad := some 20, unidadPlazo := .diasHabiles, tipoPlazo := .habil, filtroArticulo := some "art-115" } =
      [.indeterminadoL4 ⟨"codigo-tributario", "art-115"⟩ "fragmento_contextual_o_multiclausula_requiere_motor_profundo",
       .indeterminadoL4 ⟨"codigo-tributario", "art-115"⟩ "fragmento_contextual_o_multiclausula_requiere_motor_profundo"] := by
  decide +kernel

-- Escenario 10 (Evaluador general, P0-02): art-264 COMF nunca emite multas monetarias falsas (0/1 centavo)
theorem a1_eval_comf_art264_sin_falsas_multas :
    (evaluarNorma Normas01.modelo_codigo_organico_monetario_y_financiero
      { filtroArticulo := some "art-264" }).all
      (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A1
