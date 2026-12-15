-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A3.CodigoCivil
import LeyesEc.Ejecutable.A4.Coip
import LeyesEc.Ejecutable.A4.Cogep
import LeyesEc.Ejecutable.A4.Coa
import LeyesEc.Ejecutable.A4.DisciplinarioSeguridad
import LeyesEc.Ejecutable.A4.TransitoEspecialesA4
import LeyesEc.Ejecutable.A4.Normas01
import LeyesEc.Ejecutable.A4.Normas02
import LeyesEc.Ejecutable.A4.Normas03
import LeyesEc.Ejecutable.A4.Normas04
import LeyesEc.Ejecutable.A4.Normas05
import LeyesEc.Ejecutable.A4.Normas06

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A4

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def modelosA4 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05 ++
  Normas06.modelosShard06

def buscarModeloA4 (slug : String) : Option ModeloNorma :=
  modelosA4.find? (fun m => m.slug == slug)

def resumenUnidadesA4 : ResumenUnidadesArea :=
  resumenDeModelos modelosA4

/-- Despachador profundo endurecido de Área 4 (post-auditoría Astra):
    Evalúa casos tipados contra los 5 motores de dominio con unidades exactas (`.tasa` para tasas,
    `.monto` exclusivamente para centavos USD reales, abstención L4 en fracciones sin regla de
    redondeo o en divergencias decisorias reales de `EA08`–`EA11`). -/
inductive ConsultaProfundaA4 where
  | coipAcumulacionPenas (penasMeses : List Nat) (concursoRealAutonomo todosDolosos : Bool)
  | coipAbreviado (caso : Coip.CasoAbreviadoCOIP)
  | coipMultaArt70 (tramo : Coip.TramoPenaArt70COIP)
  | coipPrisionPreventivaNominal (penaMaxMeses : Nat)
  | cogepAbandono (esc : Cogep.EscenarioAbandonoCOGEP)
  | cogepApremioPersonal (caso : Cogep.CasoApremioPersonalCOGEP)
  | cogepMonitorio (caso : Cogep.CasoMonitorioCOGEP)
  | cogepBaseCuantitativaRemate (senalamiento posturaCtv avaluoCtv : Nat)
  | coaTipadoLapsoArt158 (articuloId : String) (clase : Coa.ClaseLapsoCOA) (unidad : Coa.UnidadTiempoCOA)
  | coaSilencioAdministrativo (caso : Coa.CasoSilencioCOA)
  | coescopSegundaFaltaGrave (ev : DisciplinarioSeguridad.EventoSegundaGraveCOESCOP)
  | cofjTasaNotarial (ingresoCtv cat5Ctv cat10Ctv : Nat)
  | cofjParticipacionNotarial (ingresoCtv cat5Ctv cat10Ctv : Nat)
  | lottRecuperacionObligatoriaPuntos (nCiclos : Nat) (art100RevocaEnSegunda : Bool)
  | lavadoMultaAduanera (caso : TransitoEspecialesA4.CasoAduanaLavado)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA4 : ConsultaProfundaA4 → Veredicto
  | .coipAcumulacionPenas penas auto dol =>
      let tr := ⟨Coip.slugCOIP, "art-55"⟩
      match Coip.penaAcumuladaCOIPMeses penas auto dol with
      | some m => .plazo tr m .calendario .meses
      | none => .indeterminadoL4 tr "concurso_o_lista_penas_invalida"
  | .coipAbreviado c =>
      let tr := ⟨Coip.slugCOIP, "art-635"⟩
      match Coip.evaluarAbreviadoCOIP c with
      | some true => .cumple tr "coip_arts635_636_abreviado_valido"
      | some false => .incumple tr "coip_arts635_636_abreviado_invalido"
      | none => .indeterminadoL4 tr "coip_art636_requiere_calculo_agravantes_o_reincidencia"
  | .coipMultaArt70 tramo =>
      let tr := ⟨Coip.slugCOIP, "art-70"⟩
      match Coip.rangoMultaArt70COIP tramo with
      | .multaEspecificaDelTipo => .noAplica tr
      | .rangoSbuCentesimas lo hi => .sancion tr (Int.ofNat lo) (Int.ofNat hi)
      | .indeterminadoSinTramoArt70 => .indeterminadoL4 tr "coip_art70_tramo_no_cubierto_o_ET07"
  | .coipPrisionPreventivaNominal pMax =>
      let tr := ⟨Coip.slugCOIP, "art-541"⟩
      match Coip.caducidadPrisionPreventivaNominalMeses pMax with
      | some m => .plazo tr m .calendario .meses
      | none => .indeterminadoL4 tr "pena_maxima_cero_invalida"
  | .cogepAbandono esc =>
      let tr := ⟨Cogep.slugCOGEP, "art-245"⟩
      if !Cogep.cronologiaAbandonoValida esc then
        .indeterminadoL4 tr "cronologia_expediente_invalida"
      else if !Cogep.cabeAbandonoCOGEP esc.materia then
        .noAplica ⟨Cogep.slugCOGEP, "art-247"⟩
      else if esc.huboActoOPeticionPosteriorArt248 then
        .cumple ⟨Cogep.slugCOGEP, "art-248"⟩ "cogep_art248_proscrito_abandono_retroactivo"
      else if esc.escritosPendientesDespacho || !esc.todasPartesCesaron then
        .cumple tr "cogep_art245_no_cabe_abandono_por_escritos_o_actividad"
      else
        match Cogep.abandonoDeclarableArt245 esc, Cogep.abandonoDeclarableDiesAQuoArt246 esc with
        | some d245, some d246 =>
            if d245 != d246 then
              .indeterminadoL4 tr "EA11_divergencia_decisoria_art245_gestion_util_vs_art246"
            else if d245 then
              .incumple tr "cogep_art245_abandono_declarable_consensuado"
            else
              .cumple tr "cogep_art245_proceso_vigente_consensuado"
        | _, _ => .indeterminadoL4 tr "cronologia_invalida"
  | .cogepApremioPersonal c =>
      let tr := ⟨Cogep.slugCOGEP, "art-137"⟩
      match Cogep.evaluarApremioPersonalCOGEP c with
      | .prohibidoSujetoExcluidoArt137 => .incumple tr "cogep_art137_prohibido_subsidiario_garante_o_discapacidad"
      | .noProcedeMenosDeDosPensiones => .noAplica tr
      | .aprobarCompromisoPago => .cumple tr "cogep_art137_aprobar_compromiso_de_pago"
      | .apremioParcial30Dias => .plazo tr 30 .calendario .dias
      | .apremioTotalHastaDias d => .plazo tr d .calendario .dias
  | .cogepMonitorio c =>
      let tr := ⟨Cogep.slugCOGEP, "art-356"⟩
      match Cogep.monitorioAdmisibleCOGEP c with
      | some true => .cumple tr "cogep_art356_monitorio_admisible"
      | some false => .incumple tr "cogep_art356_monitorio_inadmisible"
      | none => .indeterminadoL4 tr "parametro_sbu_o_monto_cero"
  | .cogepBaseCuantitativaRemate sen post aval =>
      let tr := ⟨Cogep.slugCOGEP, "art-400"⟩
      match Cogep.cumpleBaseCuantitativaPosturaCOGEP sen post aval with
      | some true => .cumple tr "cogep_art400_cumple_base_cuantitativa_postura"
      | some false => .incumple tr "cogep_art400_postura_inferior_al_minimo"
      | none => .indeterminadoL4 tr "senalamiento_o_avaluo_cero"
  | .coaTipadoLapsoArt158 aid cl un =>
      let tr := ⟨Coa.slugCOA, aid⟩
      match Coa.buscarEnCatalogoCOA aid cl un with
      | none => .indeterminadoL4 tr "articulo_no_catalogado_en_coa"
      | some _ =>
          if Coa.esValidoArt158COA cl un then
            .cumple tr "coa_art158_tipado_unidad_conforme_o_no_calificado"
          else
            .indeterminadoL4 tr "EA09_inconsistencia_tipado_unidades_coa_art158"
  | .coaSilencioAdministrativo c =>
      let tr := ⟨Coa.slugCOA, "art-207"⟩
      match Coa.evaluarSilencioAdministrativoCOA c with
      | .noAplicaAccesoInfoPublica => .noAplica tr
      | .resueltoTempestivamente => .cumple tr "coa_art207_resuelto_dentro_30_dias_habiles"
      | .enCursoSinSilencio => .cumple tr "coa_art207_termino_en_curso_sin_acto_presunto"
      | .inejecutableVicioNulidad => .incumple tr "coa_art207_acto_presunto_nulo_inejecutable"
      | .silencioPositivoEjecutable => .cumple tr "coa_art207_silencio_administrativo_positivo"
      | .silencioPositivoConNotifTardiaSoloConfirmatoriaArt210 =>
          .cumple ⟨Coa.slugCOA, "art-210"⟩ "coa_art210_notificacion_tardia_solo_confirmatoria"
  | .coescopSegundaFaltaGrave ev =>
      let tr := ⟨DisciplinarioSeguridad.slugCOESCOP, "art-47"⟩
      match DisciplinarioSeguridad.evaluarSegundaFaltaGraveCOESCOP ev with
      | .entradaInvalida => .indeterminadoL4 tr "entrada_segunda_falta_grave_invalida"
      | .fueraDeVentana365dNoActivaArts47_48 => .noAplica tr
      | .destitucionRegimenEspecialCSVPArt293 =>
          .incumple ⟨DisciplinarioSeguridad.slugCOESCOP, "art-293"⟩ "coescop_art293_csvp_falta_muy_grave_destitucion"
      | .conflictoEA10Arts47Vs48 =>
          .indeterminadoL4 tr "EA10_solapamiento_condicionado_art47_suspension_vs_art48_destitucion"
  | .cofjTasaNotarial ing c5 c10 =>
      let tr := ⟨DisciplinarioSeguridad.slugCOFJ, "art-304"⟩
      match DisciplinarioSeguridad.tasaNotarialCOFJ304Pct ing c5 c10 with
      | some pct => .tasa tr (Int.ofNat (pct * 100)) 1
      | none => .indeterminadoL4 tr "categorias_carrera_judicial_invalidas"
  | .cofjParticipacionNotarial ing c5 c10 =>
      let tr := ⟨DisciplinarioSeguridad.slugCOFJ, "art-304"⟩
      match DisciplinarioSeguridad.participacionNotarialCOFJ304Racional ing c5 c10 with
      | some (num, den) =>
          if num % den == 0 then .monto tr (Int.ofNat (num / den))
          else .indeterminadoL4 tr "participacion_con_fraccion_de_centavo"
      | none => .indeterminadoL4 tr "categorias_carrera_judicial_invalidas"
  | .lottRecuperacionObligatoriaPuntos nCiclos art100Rev =>
      let tr := ⟨TransitoEspecialesA4.slugLOTTTSV, "art-98-a"⟩
      if nCiclos == 0 || nCiclos > 3 then
        .noAplica tr
      else if nCiclos == 3 && art100Rev then
        .incumple ⟨TransitoEspecialesA4.slugLOTTTSV, "art-100"⟩ "lott_art100_licencia_revocada_en_segunda_suspension"
      else if TransitoEspecialesA4.art98aRespetaTopeArt98 nCiclos then
        .cumple tr "lott_art98a_dentro_tope_30_puntos"
      else
        .indeterminadoL4 tr "EA08_contradiccion_condicionada_tope_30pts_art98_vs_40pts_art98a"
  | .lavadoMultaAduanera c =>
      let tr := ⟨TransitoEspecialesA4.slugLavado, if c.esReincidente then "art-88" else "art-87"⟩
      match TransitoEspecialesA4.multaAduaneraLavadoRacional c with
      | none => .noAplica ⟨TransitoEspecialesA4.slugLavado, "art-84"⟩
      | some (0, _) => .noAplica tr
      | some (num, den) =>
          if num % den == 0 then
            let m := Int.ofNat (num / den)
            .sancion tr m m
          else
            .indeterminadoL4 tr "multa_aduanera_con_fraccion_de_centavo"

theorem a4_total_normas : modelosA4.length = 44 := by
  decide +kernel

theorem a4_cobertura_100 :
    modelosA4.map ModeloNorma.slug = slugsDeArea .a4ProcesalPenalAdministrativo := by
  decide +kernel

theorem a4_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true ∧
    Normas06.shard06FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus, Normas06.shard06_fiel_al_corpus⟩

theorem a4_balance_unidades_global :
    resumenUnidadesA4 =
      { totalCorpus := 5619
        totalVigentes := 5369
        ejecutables := 2034
        l4 := 2845
        estructurales := 490
        totalReglas := 3066
        reglasDirectas := 815
        reglasContextuales := 2251 } := by
  decide +kernel

theorem a4_troncales_presentes :
    (buscarModeloA4 Coip.slugCOIP).isSome = true ∧
    (buscarModeloA4 Cogep.slugCOGEP).isSome = true ∧
    (buscarModeloA4 Coa.slugCOA).isSome = true ∧
    (buscarModeloA4 DisciplinarioSeguridad.slugCOFJ).isSome = true ∧
    (buscarModeloA4 DisciplinarioSeguridad.slugCOESCOP).isSome = true ∧
    (buscarModeloA4 DisciplinarioSeguridad.slugFFAA).isSome = true ∧
    (buscarModeloA4 TransitoEspecialesA4.slugLOTTTSV).isSome = true ∧
    (buscarModeloA4 TransitoEspecialesA4.slugLavado).isSome = true := by
  decide +kernel

/-- Escenarios EA08–EA11 y controles P0-01..P0-11 en el despachador profundo de Área 4. -/
theorem a4_despachador_ea08_a_ea11_y_p0 :
    evaluarProfundoA4 (.cofjTasaNotarial 300000 100000 200000) =
      .tasa ⟨DisciplinarioSeguridad.slugCOFJ, "art-304"⟩ 2000 1 ∧
    evaluarProfundoA4 (.cofjParticipacionNotarial 300000 100000 200000) =
      .monto ⟨DisciplinarioSeguridad.slugCOFJ, "art-304"⟩ 40000 ∧
    evaluarProfundoA4 (.coipAbreviado ⟨36, 60, false, true, true, some false, 24, 0⟩) =
      .incumple ⟨Coip.slugCOIP, "art-635"⟩ "coip_arts635_636_abreviado_invalido" ∧
    evaluarProfundoA4 (.coaSilencioAdministrativo ⟨true, some 40, false, false⟩) =
      .cumple ⟨Coa.slugCOA, "art-210"⟩ "coa_art210_notificacion_tardia_solo_confirmatoria" ∧
    evaluarProfundoA4 (.coaTipadoLapsoArt158 "art-297" .plazo .dias) =
      .indeterminadoL4 ⟨Coa.slugCOA, "art-297"⟩ "EA09_inconsistencia_tipado_unidades_coa_art158" ∧
    evaluarProfundoA4 (.coaTipadoLapsoArt158 "art-306" .lapsoSinCalificar .horas) =
      .cumple ⟨Coa.slugCOA, "art-306"⟩ "coa_art158_tipado_unidad_conforme_o_no_calificado" ∧
    evaluarProfundoA4 (.coaTipadoLapsoArt158 "art-999" .plazo .dias) =
      .indeterminadoL4 ⟨Coa.slugCOA, "art-999"⟩ "articulo_no_catalogado_en_coa" ∧
    evaluarProfundoA4 (.lottRecuperacionObligatoriaPuntos 3 false) =
      .indeterminadoL4 ⟨TransitoEspecialesA4.slugLOTTTSV, "art-98-a"⟩
        "EA08_contradiccion_condicionada_tope_30pts_art98_vs_40pts_art98a" ∧
    evaluarProfundoA4 (.coescopSegundaFaltaGrave ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 2, false⟩) =
      .indeterminadoL4 ⟨DisciplinarioSeguridad.slugCOESCOP, "art-47"⟩
        "EA10_solapamiento_condicionado_art47_suspension_vs_art48_destitucion" ∧
    evaluarProfundoA4 (.coescopSegundaFaltaGrave ⟨⟨2025, 3, 1⟩, ⟨2025, 9, 1⟩, 2, true⟩) =
      .incumple ⟨DisciplinarioSeguridad.slugCOESCOP, "art-293"⟩
        "coescop_art293_csvp_falta_muy_grave_destitucion" ∧
    evaluarProfundoA4 (.cogepAbandono ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 5, 10⟩, ⟨2025, 7, 17⟩, true, false, false⟩) =
      .indeterminadoL4 ⟨Cogep.slugCOGEP, "art-245"⟩
        "EA11_divergencia_decisoria_art245_gestion_util_vs_art246" ∧
    evaluarProfundoA4 (.cogepAbandono ⟨.ordinariaCivilOMercantil, ⟨2025, 1, 15⟩, none, some ⟨2025, 2, 10⟩, ⟨2025, 3, 15⟩, true, false, false⟩) =
      .cumple ⟨Cogep.slugCOGEP, "art-245"⟩ "cogep_art245_proceso_vigente_consensuado" ∧
    evaluarProfundoA4 (.lavadoMultaAduanera ⟨1200000, 300000, false, true⟩) =
      .sancion ⟨TransitoEspecialesA4.slugLavado, "art-87"⟩ 90000 90000 := by
  decide +kernel

-- Regresiones P0-12, P0-13 y P1-16: D01, FFAA art. 120, COIP art. 436 y guardas de polaridad A4
theorem a4_regresion_polaridad_d01_ffaa120_y_ea :
    let rD01 := evaluarNorma Normas04.modelo_ley_organica_de_transporte_terrestre_transito_y_seguridad_vial
      { filtroArticulo := some "disposicion-transitoria-cuadragesima-octava", plazoCantidad := some 150, unidadPlazo := .diasHabiles, tipoPlazo := .habil }
    let rFfaa120 := evaluarNorma Normas04.modelo_ley_organica_de_personal_y_disciplina_de_las_fuerzas_armadas
      { filtroArticulo := some "art-120", plazoCantidad := some 2, unidadPlazo := .meses }
    let rCoip436 := evaluarNorma Normas02.modelo_codigo_organico_integral_penal
      { filtroArticulo := some "art-436", plazoCantidad := some 24, unidadPlazo := .horas }
    let rCoa306 := evaluarNorma Normas01.modelo_codigo_organico_administrativo
      { filtroArticulo := some "art-306", plazoCantidad := some 48, unidadPlazo := .horas }
    let rCoes43 := evaluarNorma Normas01.modelo_codigo_organico_de_las_entidades_de_seguridad_ciudadana_y_orden_publico
      { filtroArticulo := some "art-43", plazoCantidad := some 365, unidadPlazo := .dias }
    rD01.length > 0 ∧ rD01.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rFfaa120.length > 0 ∧ rFfaa120.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rCoip436.length > 0 ∧ rCoip436.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rCoa306.length > 0 ∧ rCoa306.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rCoes43.length > 0 ∧ rCoes43.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A4
