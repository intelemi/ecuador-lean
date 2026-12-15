-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A2.CodigoTrabajo
import LeyesEc.Ejecutable.A2.Losep
import LeyesEc.Ejecutable.A2.SeguridadSocialIess
import LeyesEc.Ejecutable.A2.IssfaIsspol
import LeyesEc.Ejecutable.A2.LeyesEspecialesA2
import LeyesEc.Ejecutable.A2.Normas01
import LeyesEc.Ejecutable.A2.Normas02
import LeyesEc.Ejecutable.A2.Normas03
import LeyesEc.Ejecutable.A2.Normas04
import LeyesEc.Ejecutable.A2.Normas05

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A2

open LeyesEc.Ejecutable

def modelosA2 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05

def buscarModeloA2 (slug : String) : Option ModeloNorma :=
  modelosA2.find? (fun m => m.slug == slug)

def resumenUnidadesA2 : ResumenUnidadesArea :=
  resumenDeModelos modelosA2

/-- Despachador profundo de Área 2: evalúa casos tipados contra los 5 motores de dominio
    con trazabilidad explícita al `(slug, articulo_id)` y abstención L4 cuando existen
    presupuestos desconocidos o tensiones normativas documentadas (`EA02`-`EA04`). -/
inductive ConsultaProfundaA2 where
  | ctRetencionMultaArt44b (retencionCentavos remuneracionCentavos : Nat)
  | ctJornadaSemanalArt50 (jornadasSemana horasSemana : Nat)
  | ctDespidoMinimoLegal (remBaseMensualCentavos aniosCompletos : Nat) (tieneFraccion : Bool)
  | ctPaternidad (caso : CodigoTrabajo.CasoPaternidadCT)
  | losepFinalidadMulta (multaCentavos : Nat) (tieneComite : Bool)
  | losepLicenciaSinRemuneracion (mesesAdicionales diasLicenciaRemunerada topeVidaDias : Nat)
  | iessPensionMinima (aniosAportados sbuCentavos : Nat)
  | iessDesempleoAcceso (impDep impCont diasCesante diaSolicitud : Nat) (esJubilado : Bool)
  | issfaCuantiaMontepio (cohorte : IssfaIsspol.CohorteFuerzaPublica) (d : IssfaIsspol.DuracionServicio)
  | isspolCuantiaMontepio (cohorte : IssfaIsspol.CohorteFuerzaPublica) (d : IssfaIsspol.DuracionServicio)
  | ahRemuneracionReducida (remOriginalCentavos porcReduccionPB : Nat)
  | pasantiaArts6y7 (caso : LeyesEspecialesA2.CasoPasantia)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA2 : ConsultaProfundaA2 → Veredicto
  | .ctRetencionMultaArt44b ret rem =>
      let tr := ⟨CodigoTrabajo.slugCT, "art-44"⟩
      if CodigoTrabajo.retencionMultaCTPermitida ret rem then
        .cumple tr "ct_art44b_retencion_dentro_de_10pct"
      else
        .incumple tr "ct_art44b_prohibicion_retener_mas_10pct"
  | .ctJornadaSemanalArt50 j h =>
      let tr := ⟨CodigoTrabajo.slugCT, "art-50"⟩
      if CodigoTrabajo.jornadaSemanalArt50Valida j h then
        .cumple tr "ct_art50_dentro_5_jornadas_40_horas"
      else
        .incumple tr "ct_art50_excede_5_jornadas_o_40_horas"
  | .ctDespidoMinimoLegal rem anios frac =>
      .monto ⟨CodigoTrabajo.slugCT, "art-188"⟩
        (Int.ofNat (CodigoTrabajo.indemnizacionDespidoMinimoLegalCT rem anios frac))
  | .ctPaternidad c =>
      let tr := ⟨CodigoTrabajo.slugCT, "art-152"⟩
      match CodigoTrabajo.diasPaternidadCT c with
      | some d => .plazo tr d .calendario .dias
      | none => .indeterminadoL4 tr "concurrencia_paternidad_sin_regla_expresa_prioridad"
  | .losepFinalidadMulta m tieneComite =>
      let tr := ⟨Losep.slugLosep, "art-43-innum-1"⟩
      if m == 0 then .noAplica tr
      else if tieneComite then
        .indeterminadoL4 tr "EA02_discordancia_finalidad_art43i1_50_50_vs_DG11_100_0"
      else
        .monto ⟨Losep.slugLosep, "disposicion-general-decima-primera"⟩ (Int.ofNat m)
  | .losepLicenciaSinRemuneracion m diasRem topeVida =>
      let tr := ⟨Losep.slugLosep, "art-28"⟩
      let okLoch := Losep.licenciaSinRemuneracionPermitidaLOCH m
      let okLosep := Losep.licenciaSinRemuneracionPermitidaLOSEP m diasRem topeVida
      if okLoch && okLosep then .cumple tr "licencia_sin_remuneracion_armonica"
      else if okLoch && !okLosep then
        .indeterminadoL4 tr "EA03_inconsistencia_LOCH_15m_vs_LOSEP_12m_resolver_DG9_DG10"
      else
        .incumple tr "excede_tope_legal_licencia_sin_remuneracion"
  | .iessPensionMinima anios sbu =>
      let tr := ⟨SeguridadSocialIess.slugIess, "art-234"⟩
      match SeguridadSocialIess.pensionMinimaMensualCentavosTecho anios sbu with
      | some v => .monto tr (Int.ofNat v)
      | none => .indeterminadoL4 tr "tramo_art234_no_encontrado"
  | .iessDesempleoAcceso impDep impCont diasCes diaSol esJub =>
      let tr := ⟨SeguridadSocialIess.slugIess, "art-275-innum-2"⟩
      if SeguridadSocialIess.cumpleRequisitosAccesoDesempleoIESS impDep impCont diasCes diaSol esJub then
        .cumple tr "iess_art275i2_requisitos_acceso_desempleo"
      else
        .incumple tr "iess_art275i2_incumple_requisitos_o_cronologia_desempleo"
  | .issfaCuantiaMontepio coh d =>
      let tr := ⟨IssfaIsspol.slugIssfa, "art-38"⟩
      if !IssfaIsspol.duracionValida d then
        .indeterminadoL4 tr "duracion_invalida_dias_ge_365"
      else match IssfaIsspol.clasificarCuantiaMontepioIssfa coh d with
      | .regimenTransitorioPre2016 =>
          .indeterminadoL4 ⟨IssfaIsspol.slugIssfa, "disposicion-transitoria-decima-cuarta"⟩ "remision_regimen_anterior_DT14"
      | .sinDerechoMenosDe5Anios => .noAplica tr
      | .montepioBaseInvalidez => .cumple tr "issfa_art38_base_invalidez"
      | .montepioBaseRetiro => .cumple ⟨IssfaIsspol.slugIssfa, "art-21"⟩ "issfa_art21d_base_retiro"
      | .discontinuidadCuantiaEA04 => .indeterminadoL4 tr "EA04_discontinuidad_literal_cuantia_5_anios_0_dias"
  | .isspolCuantiaMontepio coh d =>
      let tr := ⟨IssfaIsspol.slugIsspol, "art-39"⟩
      if !IssfaIsspol.duracionValida d then
        .indeterminadoL4 tr "duracion_invalida_dias_ge_365"
      else match IssfaIsspol.clasificarCuantiaMontepioIsspol coh d with
      | .regimenTransitorioPre2016 =>
          .indeterminadoL4 ⟨IssfaIsspol.slugIsspol, "disposicion-transitoria-decima-sexta"⟩ "remision_regimen_anterior_DT16"
      | .sinDerechoMenosDe5Anios => .noAplica tr
      | .montepioBaseInvalidez => .cumple tr "isspol_art39_base_invalidez"
      | .montepioBaseRetiro => .cumple ⟨IssfaIsspol.slugIsspol, "art-24"⟩ "isspol_art24d_base_retiro"
      | .discontinuidadCuantiaEA04 => .indeterminadoL4 tr "EA04_discontinuidad_literal_cuantia_5_anios_0_dias"
  | .ahRemuneracionReducida rem red =>
      let tr := ⟨LeyesEspecialesA2.slugApoyoHumanitario, "art-20"⟩
      match LeyesEspecialesA2.remuneracionReduccionAHCentavos rem red with
      | some v => .monto tr (Int.ofNat v)
      | none => .incumple tr "reduccion_excede_maximo_50pct_art20"
  | .pasantiaArts6y7 c =>
      let tr := ⟨LeyesEspecialesA2.slugPasantias, "art-7"⟩
      match LeyesEspecialesA2.evaluarPasantiaArts6y7 c with
      | some true => .cumple tr "pasantia_conforme_arts_6_7_completo"
      | some false => .incumple tr "pasantia_incumple_arts_6_7"
      | none => .indeterminadoL4 tr "faltan_presupuestos_no_cuantitativos_clases_o_afiliacion_iess"

theorem a2_total_normas : modelosA2.length = 49 := by
  decide +kernel

theorem a2_cobertura_100 :
    modelosA2.map ModeloNorma.slug = slugsDeArea .a2LaboralSeguridadSocial := by
  decide +kernel

/-- Fidelidad estructural y de inventario 1-a-1 de las 49 normas de A2 frente a `LeyesEc.Corpus`
    (no sustituye la verificación semántica de los motores profundos, P1-11). -/
theorem a2_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus⟩

theorem a2_balance_unidades_global :
    resumenUnidadesA2 =
      { totalCorpus := 2772
        totalVigentes := 2529
        ejecutables := 880
        l4 := 1395
        estructurales := 254
        totalReglas := 1507
        reglasDirectas := 353
        reglasContextuales := 1154 } := by
  decide +kernel

theorem a2_troncales_presentes :
    (buscarModeloA2 CodigoTrabajo.slugCT).isSome = true ∧
    (buscarModeloA2 Losep.slugLosep).isSome = true ∧
    (buscarModeloA2 Losep.slugLoch).isSome = true ∧
    (buscarModeloA2 SeguridadSocialIess.slugIess).isSome = true ∧
    (buscarModeloA2 IssfaIsspol.slugIssfa).isSome = true ∧
    (buscarModeloA2 IssfaIsspol.slugIsspol).isSome = true ∧
    (buscarModeloA2 LeyesEspecialesA2.slugApoyoHumanitario).isSome = true ∧
    (buscarModeloA2 LeyesEspecialesA2.slugPasantias).isSome = true := by
  decide +kernel

/-! ### Escenarios ejecutables y regresiones semánticas (P0-01 a P0-04, P2-03) -/

-- Regresión P0-01: art. 44 lit. b CT se abstiene en evaluador genérico (nunca declara conforme 11 %)
-- y el motor profundo resuelve exactamente 9 % (cumple) vs 11 % (incumple).
theorem a2_regresion_p0_01_ct_art44b :
    let resGen := evaluarNorma Normas01.modelo_codigo_del_trabajo
      { filtroArticulo := some "art-44", tasaPuntosBaseNum := some 1100 }
    resGen.length > 0 ∧
    resGen.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    evaluarProfundoA2 (.ctRetencionMultaArt44b 9000 100000) =
      .cumple ⟨CodigoTrabajo.slugCT, "art-44"⟩ "ct_art44b_retencion_dentro_de_10pct" ∧
    evaluarProfundoA2 (.ctRetencionMultaArt44b 11000 100000) =
      .incumple ⟨CodigoTrabajo.slugCT, "art-44"⟩ "ct_art44b_prohibicion_retener_mas_10pct" := by
  decide +kernel

-- Regresión P0-02: art. 50 CT se abstiene en evaluador genérico (nunca rechaza 36 h por '=' espurio)
-- y el motor profundo resuelve 36 h y 40 h como conformes, 41 h como incumplimiento.
theorem a2_regresion_p0_02_ct_art50 :
    let resGen := evaluarNorma Normas01.modelo_codigo_del_trabajo
      { filtroArticulo := some "art-50", plazoCantidad := some 36, unidadPlazo := .horas }
    resGen.length > 0 ∧
    resGen.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    evaluarProfundoA2 (.ctJornadaSemanalArt50 5 36) =
      .cumple ⟨CodigoTrabajo.slugCT, "art-50"⟩ "ct_art50_dentro_5_jornadas_40_horas" ∧
    evaluarProfundoA2 (.ctJornadaSemanalArt50 5 41) =
      .incumple ⟨CodigoTrabajo.slugCT, "art-50"⟩ "ct_art50_excede_5_jornadas_o_40_horas" := by
  decide +kernel

-- Regresión P0-03 y P0-04 en despachador profundo: piso 55 % sin truncar (25301) y pasantía abstiene si faltan datos
example :
    evaluarProfundoA2 (.ahRemuneracionReducida 46001 5000) =
      .monto ⟨LeyesEspecialesA2.slugApoyoHumanitario, "art-20"⟩ 25301 ∧
    evaluarProfundoA2 (.pasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some true, none⟩) =
      .indeterminadoL4 ⟨LeyesEspecialesA2.slugPasantias, "art-7"⟩
        "faltan_presupuestos_no_cuantitativos_clases_o_afiliacion_iess" ∧
    evaluarProfundoA2 (.pasantiaArts6y7 ⟨6, 5, 6, 15334, 46000, some true, some true⟩) =
      .cumple ⟨LeyesEspecialesA2.slugPasantias, "art-7"⟩ "pasantia_conforme_arts_6_7_completo" := by decide

-- Escenario EA02, EA03, EA04 depurados en despachador profundo
example :
    evaluarProfundoA2 (.losepFinalidadMulta 10000 true) =
      .indeterminadoL4 ⟨Losep.slugLosep, "art-43-innum-1"⟩ "EA02_discordancia_finalidad_art43i1_50_50_vs_DG11_100_0" ∧
    evaluarProfundoA2 (.losepLicenciaSinRemuneracion 15 84 456) =
      .indeterminadoL4 ⟨Losep.slugLosep, "art-28"⟩ "EA03_inconsistencia_LOCH_15m_vs_LOSEP_12m_resolver_DG9_DG10" ∧
    evaluarProfundoA2 (.issfaCuantiaMontepio .ingresoPostOct2016 ⟨5, 0⟩) =
      .indeterminadoL4 ⟨IssfaIsspol.slugIssfa, "art-38"⟩ "EA04_discontinuidad_literal_cuantia_5_anios_0_dias" ∧
    evaluarProfundoA2 (.issfaCuantiaMontepio .ingresoPostOct2016 ⟨5, 10⟩) =
      .cumple ⟨IssfaIsspol.slugIssfa, "art-38"⟩ "issfa_art38_base_invalidez" ∧
    evaluarProfundoA2 (.isspolCuantiaMontepio .ingresoPostOct2016 ⟨5, 0⟩) =
      .indeterminadoL4 ⟨IssfaIsspol.slugIsspol, "art-39"⟩ "EA04_discontinuidad_literal_cuantia_5_anios_0_dias" := by decide

-- Evaluador general: abstención L4 en art-1 del Código del Trabajo
theorem a2_eval_ct_art1_l4 :
    evaluarNorma Normas01.modelo_codigo_del_trabajo { filtroArticulo := some "art-1" } =
      [.indeterminadoL4 ⟨"codigo-del-trabajo", "art-1"⟩ "principio_abierto_o_declarativo_L4"] := by
  decide +kernel

-- Evaluador general: norma con 0 unidades vigentes (Ley Jubilación Cemento)
theorem a2_eval_cemento_cero_vigentes :
    Normas02.modelo_ley_de_jubilacion_especial_de_los_trabajadores_de_la_industria_de.totalUnidadesVigentes = 0 ∧
    evaluarNorma Normas02.modelo_ley_de_jubilacion_especial_de_los_trabajadores_de_la_industria_de {} = [] := by
  decide +kernel

-- P2-03: LOSEP art-43-innum-1 devuelve veredictos contextuales NO vacíos con traza explícita
theorem a2_eval_losep_art43i1_contextual :
    let res := evaluarNorma Normas04.modelo_ley_organica_del_servicio_publico
      { filtroArticulo := some "art-43-innum-1" }
    res.length > 0 ∧
    res.all (fun v =>
      match v with
      | .indeterminadoL4 tr _ => tr == ⟨"ley-organica-del-servicio-publico", "art-43-innum-1"⟩
      | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A2
