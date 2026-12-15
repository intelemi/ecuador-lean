-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia
import LeyesEc.Ejecutable.A6.SaludAlimentacion
import LeyesEc.Ejecutable.A6.EducacionCulturaDeporte
import LeyesEc.Ejecutable.A6.TelecomComunicacionPostal
import LeyesEc.Ejecutable.A6.SectoresProductivosTransporte
import LeyesEc.Ejecutable.A6.Normas01
import LeyesEc.Ejecutable.A6.Normas02
import LeyesEc.Ejecutable.A6.Normas03
import LeyesEc.Ejecutable.A6.Normas04
import LeyesEc.Ejecutable.A6.Normas05
import LeyesEc.Ejecutable.A6.Normas06

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A6

open LeyesEc.Ejecutable

def modelosA6 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05 ++
  Normas06.modelosShard06

def buscarModeloA6 (slug : String) : Option ModeloNorma :=
  modelosA6.find? (fun m => m.slug == slug)

def resumenUnidadesA6 : ResumenUnidadesArea :=
  resumenDeModelos modelosA6

/-- Despachador profundo de Área 6 (Sectorial Económico y Social: 95 normas, 5 motores). -/
inductive ConsultaProfundaA6 where
  | coaClasificarGrupo (noObligadoIR : Bool) (ingresosCtv fbCtv : Nat)
  | lorhuaaMulta (grav : AmbienteRecursosEnergia.GravedadCOA) (sbuCtv : Nat)
  | mineriaRegalia (reg : AmbienteRecursosEnergia.RegimenMineroRegalia) (tasaPB : Nat)
  | lospeeSancion (modo : AmbienteRecursosEnergia.ModoLecturaLOSPEE) (suj : AmbienteRecursosEnergia.SujetoLOSPEE) (grav : AmbienteRecursosEnergia.GravedadLOSPEE) (reinc : Bool) (sbuCtv : Nat)
  | saludMentalMulta (grav : SaludAlimentacion.GravedadSaludMental) (sbuCtv : Nat)
  | lecheConcurrencia (f1 f2 : SaludAlimentacion.TipoFaltaLeche) (reinc : Bool) (ultimaDec : Option Nat) (sbuCtv : Nat)
  | loeiFaltaEstudiantil (ctx : EducacionCulturaDeporte.ContextoFaltaEstudiantilLOEI)
  | loeiRetencionDocumentos (c : EducacionCulturaDeporte.CasoRetencionDocumentosLOEI)
  | loesCogobierno (docentes autExcl estudiantes servidores : Nat)
  | lotelSancion (clase : TelecomComunicacionPostal.ClaseInfraccionLOTEL) (montoRefCtv : Option Nat) (esRegRadio : Bool) (sbuCtv : Nat)
  | locEspectro (pctCom pctPub pctPriv : Nat)
  | vialDispositivosCarga (c : SectoresProductivosTransporte.CasoDispositivosCargaPesada) (sbuCtv : Nat)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA6 : ConsultaProfundaA6 → Veredicto
  | .coaClasificarGrupo noObl ing fb =>
      let tr := ⟨AmbienteRecursosEnergia.slugCOA, "art-323"⟩
      match AmbienteRecursosEnergia.clasificarGrupoCOA noObl ing fb with
      | .determinado _ => .cumple tr "coa_art323_grupo_economico_determinado"
      | .fronteraAmbiguaET06 _ => .indeterminadoL4 tr "ET06_frontera_ambigua_coa_art323_cerrada_cerrada"
      | .entradaInvalida => .indeterminadoL4 tr "coa_art323_fb_cero_invalido"
  | .lorhuaaMulta grav sbuCtv =>
      let tr := ⟨AmbienteRecursosEnergia.slugLORHUAA, "art-162"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else
        let (lo, hi) := AmbienteRecursosEnergia.rangoMultaLORHUAASBU grav
        .sancion tr (Int.ofNat (lo * sbuCtv)) (Int.ofNat (hi * sbuCtv))
  | .mineriaRegalia reg pb =>
      let tr := ⟨AmbienteRecursosEnergia.slugMineria,
        match reg with | .mineriaArtesanalArt134 => "art-134" | _ => "art-93"⟩
      if AmbienteRecursosEnergia.regaliaMineraValidaPB reg pb then
        .cumple tr "mineria_regalia_conforme_regimen"
      else .incumple tr "mineria_regalia_fuera_de_regimen"
  | .lospeeSancion modo suj grav reinc sbuCtv =>
      let tr := ⟨AmbienteRecursosEnergia.slugLOSPEE, if grav == .leve then "art-67" else "art-68"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else match AmbienteRecursosEnergia.sancionLOSPEE modo suj grav reinc with
      | .rangoSBU lo hi => .sancion tr (Int.ofNat (lo * sbuCtv)) (Int.ofNat (hi * sbuCtv))
      | .techoHastaSBU techo => .sancion tr 1 (Int.ofNat (techo * sbuCtv))
      | .noTipificado => .noAplica tr
  | .saludMentalMulta grav sbuCtv =>
      let tr := ⟨SaludAlimentacion.slugSaludMental,
        match grav with | .leve => "art-70" | .grave => "art-72" | .muyGrave => "art-74"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else
        let (lo, hi) := SaludAlimentacion.rangoMultaSaludMentalSBU grav
        .sancion tr (Int.ofNat (lo * sbuCtv)) (Int.ofNat (hi * sbuCtv))
  | .lecheConcurrencia f1 f2 reinc ult sbuCtv =>
      let tr := ⟨SaludAlimentacion.slugLeche, "art-46"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else match SaludAlimentacion.evaluarConcurrenciaLeche43 f1 f2 reinc ult with
      | .contradiccionEA17ClasificacionArt46Num3 =>
          .indeterminadoL4 tr "EA17_contradiccion_clasificacion_ley_leche_art46_num3_grave_vs_leve"
      | .indeterminadoL4FaltaUltimaResolucion =>
          .indeterminadoL4 ⟨SaludAlimentacion.slugLeche, "art-43"⟩ "leche_art43_reincidencia_requiere_ultima_resolucion"
      | .indeterminadoL4EmpateMismaClase =>
          .indeterminadoL4 ⟨SaludAlimentacion.slugLeche, "art-43"⟩ "leche_art43_empate_misma_clase_sin_regla_desempate"
      | .reincidenciaDobleUltimaResolucion dec =>
          if (dec * sbuCtv) % 10 == 0 then
            let m := Int.ofNat ((dec * sbuCtv) / 10)
            .sancion ⟨SaludAlimentacion.slugLeche, "art-43"⟩ m m
          else .indeterminadoL4 tr "monto_con_fraccion_de_centavo"
      | .sancionUnicaDecimasSBU dec =>
          if (dec * sbuCtv) % 10 == 0 then
            let m := Int.ofNat ((dec * sbuCtv) / 10)
            .sancion ⟨SaludAlimentacion.slugLeche, "art-43"⟩ m m
          else .indeterminadoL4 tr "monto_con_fraccion_de_centavo"
  | .loeiFaltaEstudiantil ctx =>
      let tr := ⟨EducacionCulturaDeporte.slugLOEI, "art-212"⟩
      match EducacionCulturaDeporte.evaluarSancionEstudiantilLOEI212 ctx with
      | .fueraCompetenciaJuntaArt211 => .noAplica ⟨EducacionCulturaDeporte.slugLOEI, "art-211"⟩
      | .sinFaltaPorEjercicioDerechoLitF => .noAplica ⟨EducacionCulturaDeporte.slugLOEI, "art-211"⟩
      | .sancionAsignada _ => .incumple tr "loei_art212_falta_estudiantil_sancionable"
      | .huecoEA15SinCorrespondenciaDirectaArt212 =>
          .indeterminadoL4 ⟨EducacionCulturaDeporte.slugLOEI, "art-211"⟩
            "EA15_hueco_correspondencia_directa_loei_art211_lit_d_en_art212"
  | .loeiRetencionDocumentos c =>
      let tr := ⟨EducacionCulturaDeporte.slugLOEI, "art-210"⟩
      match EducacionCulturaDeporte.evaluarRetencionDocumentosLOEI c with
      | .sinInfraccion => .noAplica tr
      | .procedimientoInvalidoSinSumario => .indeterminadoL4 tr "loei_art210_requiere_sumario_administrativo_previo"
      | .soloLeveArt207cMulta10PctPublica => .tasa ⟨EducacionCulturaDeporte.slugLOEI, "art-207"⟩ 1000 1
      | .soloLeveArt207cReincidenciaSuspension30dPublica => .plazo tr 30 .calendario .dias
      | .soloLeveArt207cNoListadaEnArt213Particular => .noAplica ⟨EducacionCulturaDeporte.slugLOEI, "art-213"⟩
      | .solapamientoTextualEA16Publico =>
          .indeterminadoL4 tr "EA16_remision_rota_art210a_y_solapamiento_textual_207c_209b"
      | .solapamientoTextualEA16Particular =>
          .indeterminadoL4 ⟨EducacionCulturaDeporte.slugLOEI, "art-213"⟩
            "EA16_solapamiento_textual_207c_209b_particular_art213"
  | .loesCogobierno doc autExcl est serv =>
      let tr := ⟨EducacionCulturaDeporte.slugLOES, "art-60"⟩
      match EducacionCulturaDeporte.cumpleCogobiernoLOES doc autExcl est serv with
      | some true => .cumple tr "loes_arts60_62_cogobierno_conforme"
      | some false => .incumple tr "loes_arts60_62_cogobierno_fuera_de_rango"
      | none => .indeterminadoL4 tr "loes_cogobierno_denominador_invalido"
  | .lotelSancion clase montoRefOpt esReg sbuCtv =>
      let tieneRef := montoRefOpt.isSome
      let tr := ⟨TelecomComunicacionPostal.slugLOTEL, if tieneRef || clase == .cuartaDirecta then "art-121" else "art-122"⟩
      match TelecomComunicacionPostal.evaluarSancionLOTEL clase tieneRef esReg sbuCtv with
      | .revocatoriaTituloHabilitante => .incumple tr "lotel_art121_revocatoria_titulo_habilitante"
      | .porcentajeFijoCienmilesimas v => .tasa tr (Int.ofNat v) 10
      | .rangoPorcentajeCienmilesimas lo hi =>
          match montoRefOpt with
          | some mRef =>
              if mRef == 0 then .indeterminadoL4 tr "lotel_monto_referencia_cero"
              else if (lo * mRef) % 100000 == 0 && (hi * mRef) % 100000 == 0 then
                .sancion tr (Int.ofNat ((lo * mRef) / 100000)) (Int.ofNat ((hi * mRef) / 100000))
              else .indeterminadoL4 tr "lotel_rango_porcentual_con_fraccion_de_centavo"
          | none => .indeterminadoL4 tr "lotel_falta_monto_referencia"
      | .rangoSupletorioSBUCentavos lo hi => .sancion tr (Int.ofNat lo) (Int.ofNat hi)
      | .rangoSupletorioFraccionExacta _ _ _ => .indeterminadoL4 tr "lotel_art122_5pct_con_fraccion_de_centavo"
      | .entradaInvalida => .indeterminadoL4 tr "sbu_cero_invalido"
  | .locEspectro com pub priv =>
      let tr := ⟨TelecomComunicacionPostal.slugLOC, "art-106"⟩
      if TelecomComunicacionPostal.cumpleEspectroLOC106 com pub priv then
        .cumple tr "loc_art106_reparto_espectro_conforme"
      else .incumple tr "loc_art106_reparto_espectro_incumple_limites"
  | .vialDispositivosCarga c sbuCtv =>
      let tr := ⟨SectoresProductivosTransporte.slugInfraVial, "art-51"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else match SectoresProductivosTransporte.evaluarDispositivosVial c with
      | .entradaFisicamenteImposible => .indeterminadoL4 tr "estado_fisicamente_imposible_sin_dispositivos_y_portando"
      | .sinInfraccionPorArt49 => .noAplica ⟨SectoresProductivosTransporte.slugInfraVial, "art-49"⟩
      | .requiereReglamentoGeneralL4 => .indeterminadoL4 tr "vial_remision_reglamento_general_fuera_de_corpus"
      | .sinInfraccion => .noAplica tr
      | .leveArt51fHastaUnSBU => .sancion tr 1 (Int.ofNat sbuCtv)
      | .graveArt52fDe2a4SBU =>
          .sancion ⟨SectoresProductivosTransporte.slugInfraVial, "art-52"⟩ (Int.ofNat (2 * sbuCtv)) (Int.ofNat (4 * sbuCtv))
      | .concurrenciaPendienteReglamentoL4 =>
          .indeterminadoL4 tr "vial_concurrencia_51f_52f_pendiente_reglamento_general"

theorem a6_total_normas : modelosA6.length = 95 := by
  decide +kernel

theorem a6_cobertura_100 :
    modelosA6.map ModeloNorma.slug = slugsDeArea .a6SectorialEconomicoSocial := by
  decide +kernel

theorem a6_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true ∧
    Normas06.shard06FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus, Normas06.shard06_fiel_al_corpus⟩

theorem a6_balance_unidades_global :
    resumenUnidadesA6 =
      { totalCorpus := 6004
        totalVigentes := 5872
        ejecutables := 2170
        l4 := 3080
        estructurales := 622
        totalReglas := 2683
        reglasDirectas := 1255
        reglasContextuales := 1428 } := by
  decide +kernel

theorem a6_troncales_presentes :
    (buscarModeloA6 AmbienteRecursosEnergia.slugCOA).isSome = true ∧
    (buscarModeloA6 SaludAlimentacion.slugLOS).isSome = true ∧
    (buscarModeloA6 EducacionCulturaDeporte.slugLOEI).isSome = true ∧
    (buscarModeloA6 EducacionCulturaDeporte.slugLOES).isSome = true ∧
    (buscarModeloA6 AmbienteRecursosEnergia.slugMineria).isSome = true ∧
    (buscarModeloA6 AmbienteRecursosEnergia.slugHidrocarburos).isSome = true ∧
    (buscarModeloA6 TelecomComunicacionPostal.slugLOTEL).isSome = true := by
  decide +kernel

/-- Escenarios EA15–EA17, ET06 y controles corregidos en el despachador profundo de Área 6. -/
theorem a6_despachador_ea15_a_ea17_y_controles :
    evaluarProfundoA6 (.loeiFaltaEstudiantil ⟨.litD_DeteriorarODestruirBienes, true, false, none⟩) =
      .indeterminadoL4 ⟨EducacionCulturaDeporte.slugLOEI, "art-211"⟩
        "EA15_hueco_correspondencia_directa_loei_art211_lit_d_en_art212" ∧
    evaluarProfundoA6 (.loeiRetencionDocumentos ⟨true, true, .publica, true, false⟩) =
      .indeterminadoL4 ⟨EducacionCulturaDeporte.slugLOEI, "art-210"⟩
        "EA16_remision_rota_art210a_y_solapamiento_textual_207c_209b" ∧
    evaluarProfundoA6 (.lecheConcurrencia .art46Num1_Grave2SBU .art46Num3_EncabezadoGraveTextoLeve3SBU false none 46000) =
      .indeterminadoL4 ⟨SaludAlimentacion.slugLeche, "art-46"⟩
        "EA17_contradiccion_clasificacion_ley_leche_art46_num3_grave_vs_leve" ∧
    evaluarProfundoA6 (.coaClasificarGrupo false 1172200 1172200) =
      .indeterminadoL4 ⟨AmbienteRecursosEnergia.slugCOA, "art-323"⟩
        "ET06_frontera_ambigua_coa_art323_cerrada_cerrada" ∧
    evaluarProfundoA6 (.lotelSancion .cuartaDirecta (some 100000000) false 46000) =
      .incumple ⟨TelecomComunicacionPostal.slugLOTEL, "art-121"⟩ "lotel_art121_revocatoria_titulo_habilitante" ∧
    evaluarProfundoA6 (.lotelSancion .primera (some 100000000) false 46000) =
      .sancion ⟨TelecomComunicacionPostal.slugLOTEL, "art-121"⟩ 1000 30000 ∧
    evaluarProfundoA6 (.loesCogobierno 100 4 24 3) =
      .cumple ⟨EducacionCulturaDeporte.slugLOES, "art-60"⟩ "loes_arts60_62_cogobierno_conforme" ∧
    evaluarProfundoA6 (.locEspectro 20 10 70) =
      .cumple ⟨TelecomComunicacionPostal.slugLOC, "art-106"⟩ "loc_art106_reparto_espectro_conforme" := by
  decide +kernel

/-- Regresiones de polaridad en A6: artículos EA15–EA17, quórum «mitad más uno» (Eficiencia
    Energética art. 7, P0-01) y DT4 universidades abstienen `.indeterminadoL4` en el evaluador genérico. -/
theorem a6_regresion_polaridad_ea15_a_ea17_y_guardas :
    let rLoei210 := evaluarNorma Normas03.modelo_ley_organica_de_educacion_intercultural
      { filtroArticulo := some "art-210", plazoCantidad := some 30, unidadPlazo := .dias }
    let rVial51 := evaluarNorma Normas05.modelo_ley_organica_del_sistema_nacional_de_infraestructura_vial_del_tra
      { filtroArticulo := some "art-51", montoCentavos := some 46000 }
    let rLeche46 := evaluarNorma Normas05.modelo_ley_organica_para_fomentar_la_produccion_comercializacion_indust
      { filtroArticulo := some "art-46", montoCentavos := some 138000 }
    let rUnaeDt4 := evaluarNorma Normas01.modelo_ley_de_creacion_de_la_universidad_nacional_de_educacion_unae
      { filtroArticulo := some "disposicion-transitoria-cuarta", plazoCantidad := some 180, unidadPlazo := .dias }
    let rEficArt7 := evaluarNorma Normas03.modelo_ley_organica_de_eficiencia_energetica
      { filtroArticulo := some "art-7", tasaPuntosBaseNum := some 5000, tasaPuntosBaseDen := 1 }
    rLoei210.length > 0 ∧ rLoei210.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rVial51.length > 0 ∧ rVial51.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLeche46.length > 0 ∧ rLeche46.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rUnaeDt4.length > 0 ∧ rUnaeDt4.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rEficArt7.length > 0 ∧ rEficArt7.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A6
