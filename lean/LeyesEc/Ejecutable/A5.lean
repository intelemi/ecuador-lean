-- Archivo generado automáticamente por scripts/generar_ejecutable.py
-- Huella corpus: 2f1dd56f5159 | Huella artículos (420): 37ee9ee329cc
-- NO EDITAR A MANO: se regenera con `scripts/build_lean.sh`.

import LeyesEc.Ejecutable.Motor
import LeyesEc.Ejecutable.Particion
import LeyesEc.Ejecutable.A3.CodigoCivil
import LeyesEc.Ejecutable.A5.ConstitucionLofl
import LeyesEc.Ejecutable.A5.LogjccGarantias
import LeyesEc.Ejecutable.A5.CootadTerritorial
import LeyesEc.Ejecutable.A5.ElectoralParticipacion
import LeyesEc.Ejecutable.A5.DerechosGruposPrioritarios
import LeyesEc.Ejecutable.A5.Normas01
import LeyesEc.Ejecutable.A5.Normas02
import LeyesEc.Ejecutable.A5.Normas03
import LeyesEc.Ejecutable.A5.Normas04
import LeyesEc.Ejecutable.A5.Normas05
import LeyesEc.Ejecutable.A5.Normas06
import LeyesEc.Ejecutable.A5.Normas07
import LeyesEc.Ejecutable.A5.Normas08

set_option maxRecDepth 200000
set_option maxHeartbeats 0

namespace LeyesEc.Ejecutable.A5

open LeyesEc.Ejecutable
open LeyesEc.Ejecutable.A3.CodigoCivil

def modelosA5 : List ModeloNorma :=
  Normas01.modelosShard01 ++
  Normas02.modelosShard02 ++
  Normas03.modelosShard03 ++
  Normas04.modelosShard04 ++
  Normas05.modelosShard05 ++
  Normas06.modelosShard06 ++
  Normas07.modelosShard07 ++
  Normas08.modelosShard08

def buscarModeloA5 (slug : String) : Option ModeloNorma :=
  modelosA5.find? (fun m => m.slug == slug)

def resumenUnidadesA5 : ResumenUnidadesArea :=
  resumenDeModelos modelosA5

/-- Despachador profundo endurecido de Área 5 (post-auditoría GPT-6.3-Astra):
    - Trazabilidad exacta por constructor (`art-15`/`art-247`/`art-22`/`art-26`, `art-138`/`art-139`, P1-16).
    - Sanciones pecuniarias en centavos USD reales multiplicando por `sbuCentavos` (P0-06).
    - Transferencias COOTAD parametrizadas por nivel GAD, fecha y clase de ingreso (P0-11, P1-17).
    - Gasto electoral LOEOP con régimen territorial y lectura monetaria explícitos (P1-04, P1-20). -/
inductive ConsultaProfundaA5 where
  | constObjecionPresidencial (caso : ConstitucionLofl.CasoObjecionPresidencial)
  | constEstadoExcepcion (caso : ConstitucionLofl.CasoEstadoExcepcion)
  | constJuicioPolitico (caso : ConstitucionLofl.CasoJuicioPolitico)
  | logjccAepCaso (caso : LogjccGarantias.CasoAEP)
  | lotaipAccesoInfo (caso : LogjccGarantias.CasoAccesoInfoLOTAIP)
  | cootadCreacion (sol : CootadTerritorial.SolicitudCreacionTerritorial)
  | cootadTransferencia (nivel : CootadTerritorial.NivelGAD) (clase : CootadTerritorial.ClaseIngresoTransferencia)
      (fechaEval : FechaCivil) (invCod egrNoFin : Nat)
  | cootadRemocion (caso : CootadTerritorial.CasoRemocionGAD336)
  | lopcRevocatoria (caso : ElectoralParticipacion.CasoRevocatoriaMandato)
  | loeopGastoAlcalde (lectura : ElectoralParticipacion.LecturaMonetariaArt209)
      (reg : ElectoralParticipacion.RegimenTerritorialGasto) (empadronados : Nat)
  | loeopArtistasInternacionales (caso : ElectoralParticipacion.CasoArtistasLOEOP) (sbuCentavos : Nat)
  | lomhPersonaRetornada (caso : DerechosGruposPrioritarios.CasoPersonaRetornadaLOMH)
  | lodJubilacionEspecial (afiliadoIESS : Bool) (aportaciones : Nat) (intelectual : Bool)
  | lopamExoneracionImpuestos (edad ingresosCtv patrimonioCtv sbuCtv : Nat)
  deriving Repr, DecidableEq, BEq

def evaluarProfundoA5 : ConsultaProfundaA5 → Veredicto
  | .constObjecionPresidencial c =>
      let tr := ⟨ConstitucionLofl.slugConstitucion, if c.tipo == .inconstitucionalidad then "art-139" else "art-138"⟩
      match ConstitucionLofl.evaluarObjecionPresidencial c with
      | .entradaInvalida => .indeterminadoL4 tr "entrada_objecion_invalida"
      | .sinQuorumLOFLArt7 => .incumple ⟨ConstitucionLofl.slugLOFL, "art-7"⟩ "lofl_art7_sesion_sin_quorum_mayoria_absoluta"
      | .suspendidoPendienteDictamenCCE => .indeterminadoL4 ⟨ConstitucionLofl.slugLOFL, "art-64"⟩ "plazo_suspendido_pendiente_dictamen_cce"
      | .archivarPorInconstitucionalidadTotal => .incumple tr "const_art139_archivar_inconstitucionalidad_total"
      | .enmendarPorInconstitucionalidadParcial => .indeterminadoL4 tr "const_art139_requiere_enmiendas_inconstitucionalidad_parcial"
      | .promulgarSinInconstitucionalidad => .cumple tr "const_art139_promulgar_sin_inconstitucionalidad"
      | .plazoIncumplidoTotalAntesDeUnAnio => .incumple tr "const_art138_objecion_total_antes_de_un_anio"
      | .pendienteEnPlazo30Dias => .indeterminadoL4 tr "const_art138_plazo_30_dias_en_curso"
      | .allanamientoTacitoPorPlazo30d => .cumple tr "const_art138_allanamiento_tacito_por_plazo_30d"
      | .allanadoEnmendado => .cumple tr "const_art138_allanamiento_expreso_enmendado"
      | .fronteraInterpretativaMayoriaAsistentes => .indeterminadoL4 tr "frontera_mayoria_asistentes_estricta_vs_lofl8"
      | .ratificadoConsensuado => .cumple tr "const_art138_lofl_art64_ratificado_consensuado"
      | .noAlcanzaMayoria => .incumple tr "const_art138_no_alcanza_mayoria_requerida"
      | .divergenciaEA12ConstAbsolutaVsLOFLCalificada =>
          .indeterminadoL4 tr "EA12_divergencia_textual_const_art138_absoluta_vs_lofl_art64_calificada"
  | .constEstadoExcepcion c =>
      let tr := ⟨ConstitucionLofl.slugConstitucion, "art-166"⟩
      match ConstitucionLofl.evaluarEstadoExcepcion c with
      | .entradaInvalida => .indeterminadoL4 tr "entrada_estado_excepcion_invalida"
      | .notificacionExtemporanea => .incumple tr "const_art166_notificacion_excede_48h"
      | .vigenciaExcedida => .incumple tr "const_art166_vigencia_o_prorroga_excedida"
      | .caducadoSinNotificacionOJustificacionRenovacion => .incumple tr "const_art166_renovacion_sin_notificacion_o_persistencia"
      | .revocadoPorAsamblea => .cumple ⟨ConstitucionLofl.slugLOFL, "art-46"⟩ "lofl_art46_estado_excepcion_revocado"
      | .conformeConstitucion => .cumple tr "const_art166_estado_excepcion_conforme"
  | .constJuicioPolitico c =>
      let tr := ⟨ConstitucionLofl.slugConstitucion, if c.cargo == .presidenteOVicepresidente then "art-129" else "art-131"⟩
      match ConstitucionLofl.evaluarJuicioPolitico c with
      | .entradaInvalida => .indeterminadoL4 tr "entrada_juicio_politico_invalida"
      | .extemporaneoMasDeUnAnio => .incumple tr "const_art131_fuera_de_plazo_un_anio_pos_cargo"
      | .sinFirmasSuficientes => .incumple tr "const_juicio_politico_firmas_insuficientes"
      | .faltaDictamenCCE => .incumple tr "const_art129_falta_dictamen_admisibilidad_cce"
      | .censuradoYDestituido => .cumple tr "const_lofl_censura_y_destitucion_inmediata"
      | .censuradoExAutoridadInhabilitacion2Anios =>
          .cumple ⟨ConstitucionLofl.slugLOFL, "art-85"⟩ "lofl_art85_censura_exautoridad_inhabilitacion_2_anios"
      | .noAlcanzaMayoriaCensura => .incumple tr "const_lofl_no_alcanza_mayoria_censura"
  | .logjccAepCaso c =>
      let tr := ⟨LogjccGarantias.slugLOGJCC, "art-60"⟩
      match LogjccGarantias.aepTempestivaCaso c with
      | some true => .cumple tr "logjcc_art60_aep_dentro_20_dias_habiles"
      | some false => .incumple tr "logjcc_art60_aep_extemporanea"
      | none => .indeterminadoL4 tr "origen_o_fechas_aep_invalidas"
  | .lotaipAccesoInfo c =>
      let tr := ⟨LogjccGarantias.slugLOTAIP, "art-34"⟩
      match LogjccGarantias.evaluarAccesoInfoLOTAIP c with
      | .respondidoCompletaEnPlazo => .cumple tr "lotaip_art34_entrega_completa_en_plazo"
      | .respuestaInsuficienteOIncompleta => .incumple ⟨LogjccGarantias.slugLOTAIP, "art-38"⟩ "lotaip_art38_respuesta_incompleta_o_solo_url"
      | .denegadoOExtemporaneoHabilitaAccion => .incumple ⟨LogjccGarantias.slugLOTAIP, "art-36"⟩ "lotaip_art36_habilita_accion_acceso_info"
  | .cootadCreacion sol =>
      let tr : Trazabilidad := match sol with
        | .region .. => ⟨CootadTerritorial.slugCOOTAD, "art-15"⟩
        | .distritoMetropolitano .. => ⟨CootadTerritorial.slugConstitucionCOOTAD, "art-247"⟩
        | .canton .. => ⟨CootadTerritorial.slugCOOTAD, "art-22"⟩
        | .parroquiaRural .. => ⟨CootadTerritorial.slugCOOTAD, "art-26"⟩
      match CootadTerritorial.cumpleCreacionTerritorial sol with
      | some true => .cumple tr "cootad_requisitos_creacion_territorial_cumplidos"
      | some false => .incumple tr "cootad_requisitos_creacion_territorial_incumplidos"
      | none => .indeterminadoL4 tr "parametros_territoriales_invalidos"
  | .cootadTransferencia niv clase f inv egr =>
      let tr := ⟨CootadTerritorial.slugCOOTAD, "art-192"⟩
      match CootadTerritorial.porcentajesTransferenciaGAD niv f inv egr with
      | some (perm, noPerm) =>
          let pct := match clase with | .permanentes => perm | .noPermanentes => noPerm
          .tasa tr (Int.ofNat (pct * 100)) 1
      | none => .indeterminadoL4 tr "parametros_transferencia_invalidos"
  | .cootadRemocion c =>
      let tr := ⟨CootadTerritorial.slugCOOTAD, "art-336"⟩
      match CootadTerritorial.apruebaRemocionGAD336 c with
      | some true => .cumple tr "cootad_art336_remocion_aprobada_2_3"
      | some false => .incumple tr "cootad_art336_remocion_no_aprobada_o_voto_prohibido"
      | none => .indeterminadoL4 tr "integrantes_habiles_invalidos"
  | .lopcRevocatoria c =>
      let tr := ⟨ConstitucionLofl.slugConstitucion, "art-105"⟩
      match ElectoralParticipacion.evaluarRevocatoriaMandato c with
      | .entradaInvalida => .indeterminadoL4 tr "entrada_revocatoria_invalida"
      | .fueraDeVentanaOProcesoPrevio => .incumple tr "const_art105_fuera_de_ventana_o_segundo_proceso"
      | .firmasInsuficientes => .incumple tr "revocatoria_firmas_insuficientes_minimo_acumulativo"
      | .firmasSuficientes => .cumple tr "revocatoria_firmas_suficientes_minimo_acumulativo"
  | .loeopGastoAlcalde lect reg emp =>
      let tr := ⟨ElectoralParticipacion.slugLOEOP, "art-209"⟩
      if emp == 0 then .indeterminadoL4 tr "empadronados_cero"
      else if emp < 15000 then
        .indeterminadoL4 tr "EA13_clausula_5000_subsumida_por_menor_35000_en_loeop_art209_num5"
      else if lect == .administrativa40Ctv && 35000 ≤ emp && emp ≤ 49999 then
        .indeterminadoL4 tr "EA13_inversion_monotonicidad_loeop_art209_num5_35000_a_49999"
      else if lect == .literalDimensional4DecimasCtv && 35000 ≤ emp && emp ≤ 4999999 then
        .indeterminadoL4 tr "EA13_inversion_monotonicidad_lectura_dimensional_35000_a_4999999"
      else
        let (num, den) := ElectoralParticipacion.limiteGastoAlcaldeExactoCtv lect reg emp
        if num % den == 0 then .monto tr (Int.ofNat (num / den))
        else .indeterminadoL4 tr "monto_con_fraccion_de_centavo"
  | .loeopArtistasInternacionales c sbuCtv =>
      let tr := ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩
      if sbuCtv == 0 then .indeterminadoL4 tr "sbu_cero_invalido"
      else match ElectoralParticipacion.evaluarInfraccionArtistasLOEOP c with
      | .cronologiaInvalida => .indeterminadoL4 tr "campana_fuera_de_periodo_electoral_invalida"
      | .sinNormaExpresaInfringida => .noAplica tr
      | .sinInfraccion => .noAplica tr
      | .soloGraveArt278 lo hi => .sancion tr (Int.ofNat (lo * sbuCtv)) (Int.ofNat (hi * sbuCtv))
      | .soloMuyGraveArt279 lo hi =>
          .sancion ⟨ElectoralParticipacion.slugLOEOP, "art-279"⟩ (Int.ofNat (lo * sbuCtv)) (Int.ofNat (hi * sbuCtv))
      | .concursoDosHechosIndependientes =>
          .indeterminadoL4 tr "concurso_dos_hechos_independientes_obra_y_artistas"
      | .solapamientoEA14ConcurrenciaFavorabilidad =>
          .indeterminadoL4 tr "EA14_solapamiento_tipificador_art278_vs_art279_sujeto_a_favorabilidad_art76_5"
  | .lomhPersonaRetornada c =>
      let tr := ⟨DerechosGruposPrioritarios.slugMovilidad, "art-38"⟩
      match DerechosGruposPrioritarios.evaluarPersonaRetornadaLOMH c with
      | .excluidoArt25 => .noAplica ⟨DerechosGruposPrioritarios.slugMovilidad, "art-25"⟩
      | .faltaAcreditacionOContinuidadArt38 => .incumple tr "lomh_art38_falta_continuidad_o_acreditacion"
      | .calificaPorVulnerabilidad => .cumple ⟨DerechosGruposPrioritarios.slugMovilidad, "art-25"⟩ "lomh_art25_retornado_por_vulnerabilidad"
      | .noCalificaMenorDosAnios => .incumple tr "lomh_menor_dos_anios_exterior"
      | .fronteraAbiertaA01ExactoDosAnios => .indeterminadoL4 tr "A01_frontera_abierta_lomh_art25_gt2_vs_art38_ge2"
      | .calificaConsensuadoMasDosAnios => .cumple tr "lomh_retornado_consensuado_mas_dos_anios"
  | .lodJubilacionEspecial afil aport intel =>
      let tr := ⟨DerechosGruposPrioritarios.slugDiscapacidades, "art-103"⟩
      if DerechosGruposPrioritarios.cumpleRequisitoContributivoJubilacionLOD afil aport intel then
        .tasa tr 6875 1
      else
        .incumple tr "lod_art103_afiliacion_o_aportaciones_insuficientes"
  | .lopamExoneracionImpuestos edad ing pat sbu =>
      let tr := ⟨DerechosGruposPrioritarios.slugAdultoMayor, "art-14"⟩
      match DerechosGruposPrioritarios.evaluarExoneracionAdultoMayor edad ing pat sbu with
      | .entradaInvalida => .indeterminadoL4 tr "sbu_cero_invalido"
      | .noEsAdultoMayor => .incumple ⟨DerechosGruposPrioritarios.slugAdultoMayor, "art-5"⟩ "lopam_art5_menor_de_65_anios"
      | .exoneracionTotal => .cumple tr "lopam_art14_exoneracion_total_dentro_de_umbrales"
      | .tributaSoloPorExcedente => .indeterminadoL4 tr "lopam_art14_tributa_por_excedente_o_limites_sri"

theorem a5_total_normas : modelosA5.length = 137 := by
  decide +kernel

theorem a5_cobertura_100 :
    modelosA5.map ModeloNorma.slug = slugsDeArea .a5ConstitucionalTerritorialDerechos := by
  decide +kernel

theorem a5_fidelidad_corpus_todas :
    Normas01.shard01FielAlCorpus = true ∧
    Normas02.shard02FielAlCorpus = true ∧
    Normas03.shard03FielAlCorpus = true ∧
    Normas04.shard04FielAlCorpus = true ∧
    Normas05.shard05FielAlCorpus = true ∧
    Normas06.shard06FielAlCorpus = true ∧
    Normas07.shard07FielAlCorpus = true ∧
    Normas08.shard08FielAlCorpus = true := by
  exact ⟨Normas01.shard01_fiel_al_corpus, Normas02.shard02_fiel_al_corpus, Normas03.shard03_fiel_al_corpus, Normas04.shard04_fiel_al_corpus, Normas05.shard05_fiel_al_corpus, Normas06.shard06_fiel_al_corpus, Normas07.shard07_fiel_al_corpus, Normas08.shard08_fiel_al_corpus⟩

theorem a5_balance_unidades_global :
    resumenUnidadesA5 =
      { totalCorpus := 5521
        totalVigentes := 5364
        ejecutables := 1861
        l4 := 2855
        estructurales := 648
        totalReglas := 2922
        reglasDirectas := 772
        reglasContextuales := 2150 } := by
  decide +kernel

theorem a5_troncales_presentes :
    (buscarModeloA5 ConstitucionLofl.slugConstitucion).isSome = true ∧
    (buscarModeloA5 ConstitucionLofl.slugLOFL).isSome = true ∧
    (buscarModeloA5 LogjccGarantias.slugLOGJCC).isSome = true ∧
    (buscarModeloA5 CootadTerritorial.slugCOOTAD).isSome = true ∧
    (buscarModeloA5 ElectoralParticipacion.slugLOEOP).isSome = true ∧
    (buscarModeloA5 ElectoralParticipacion.slugLOPC).isSome = true ∧
    (buscarModeloA5 DerechosGruposPrioritarios.slugNinez).isSome = true ∧
    (buscarModeloA5 DerechosGruposPrioritarios.slugMovilidad).isSome = true ∧
    (buscarModeloA5 DerechosGruposPrioritarios.slugDiscapacidades).isSome = true ∧
    (buscarModeloA5 DerechosGruposPrioritarios.slugAdultoMayor).isSome = true := by
  decide +kernel

/-- Escenarios EA12–EA14, modelo armónico de revocatoria, unidades SBU en centavos USD reales
    y trazabilidad exacta por artículo en el despachador profundo de Área 5. -/
theorem a5_despachador_ea12_a_ea14_y_controles_astra :
    evaluarProfundoA5 (.constObjecionPresidencial ⟨.parcial, .ratificar, 137, 137, 80, ⟨2025, 3, 1⟩, ⟨2025, 3, 20⟩, false, .sinInconstitucionalidad, none⟩) =
      .indeterminadoL4 ⟨ConstitucionLofl.slugConstitucion, "art-138"⟩
        "EA12_divergencia_textual_const_art138_absoluta_vs_lofl_art64_calificada" ∧
    -- P0-02: revocatoria presidencial 12 % incumple, 15 % cumple
    evaluarProfundoA5 (.lopcRevocatoria ⟨true, 13000000, 1560000, 2, 4, 0⟩) =
      .incumple ⟨ConstitucionLofl.slugConstitucion, "art-105"⟩ "revocatoria_firmas_insuficientes_minimo_acumulativo" ∧
    evaluarProfundoA5 (.lopcRevocatoria ⟨true, 13000000, 1950000, 2, 4, 0⟩) =
      .cumple ⟨ConstitucionLofl.slugConstitucion, "art-105"⟩ "revocatoria_firmas_suficientes_minimo_acumulativo" ∧
    -- P1-20: EA13 con Amazonía/Galápagos +30 % exacto (50.000 -> USD 26.000; 50.001 -> USD 26.000,52)
    evaluarProfundoA5 (.loeopGastoAlcalde .administrativa40Ctv .amazoniaOGalapagos 50000) =
      .monto ⟨ElectoralParticipacion.slugLOEOP, "art-209"⟩ 2600000 ∧
    evaluarProfundoA5 (.loeopGastoAlcalde .administrativa40Ctv .amazoniaOGalapagos 50001) =
      .monto ⟨ElectoralParticipacion.slugLOEOP, "art-209"⟩ 2600052 ∧
    -- P0-06: sanción en centavos USD reales (6–10 SBU x USD 460 = 276.000–460.000 ctv) y SBU=0 abstiene
    evaluarProfundoA5 (.loeopArtistasInternacionales ⟨true, false, false, false, true, true, true, true⟩ 46000) =
      .sancion ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩ 276000 460000 ∧
    evaluarProfundoA5 (.loeopArtistasInternacionales ⟨true, false, false, false, true, true, true, true⟩ 0) =
      .indeterminadoL4 ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩ "sbu_cero_invalido" ∧
    evaluarProfundoA5 (.loeopArtistasInternacionales ⟨true, false, true, false, false, true, true, true⟩ 46000) =
      .indeterminadoL4 ⟨ElectoralParticipacion.slugLOEOP, "art-278"⟩
        "EA14_solapamiento_tipificador_art278_vs_art279_sujeto_a_favorabilidad_art76_5" ∧
    -- P1-16 y P1-17: trazabilidad por artículo y ambos porcentajes (permanentes y no permanentes)
    evaluarProfundoA5 (.cootadCreacion (.region 2 true 40000 250000 1000000 18000000 true)) =
      .cumple ⟨CootadTerritorial.slugCOOTAD, "art-15"⟩ "cootad_requisitos_creacion_territorial_cumplidos" ∧
    evaluarProfundoA5 (.cootadTransferencia .municipalODistrital .noPermanentes ⟨2026, 12, 1⟩ 64 100) =
      .tasa ⟨CootadTerritorial.slugCOOTAD, "art-192"⟩ 500 1 ∧
    evaluarProfundoA5 (.lomhPersonaRetornada ⟨24, true, true, false, false⟩) =
      .indeterminadoL4 ⟨DerechosGruposPrioritarios.slugMovilidad, "art-38"⟩
        "A01_frontera_abierta_lomh_art25_gt2_vs_art38_ge2" := by
  decide +kernel

/-- Regresiones de polaridad en A5: artículos EA12–EA14, A01 y LOEOP art. 136 (inversión
    detectada en auditoría Astra) abstienen `.indeterminadoL4` en el evaluador genérico. -/
theorem a5_regresion_polaridad_ea12_a_ea14_y_loeop136 :
    let rConst138 := evaluarNorma Normas02.modelo_constitucion_de_la_republica_del_ecuador
      { filtroArticulo := some "art-138", plazoCantidad := some 30, unidadPlazo := .dias }
    let rLofl64 := evaluarNorma Normas04.modelo_ley_organica_de_la_funcion_legislativa
      { filtroArticulo := some "art-64", plazoCantidad := some 30, unidadPlazo := .dias }
    let rLoeop136 := evaluarNorma Normas06.modelo_ley_organica_electoral_y_de_organizaciones_politicas_de_la_republica_del_ecuador
      { filtroArticulo := some "art-136", plazoCantidad := some 1, unidadPlazo := .dias }
    let rLoeop209 := evaluarNorma Normas06.modelo_ley_organica_electoral_y_de_organizaciones_politicas_de_la_republica_del_ecuador
      { filtroArticulo := some "art-209", montoCentavos := some 1400000 }
    let rLoeop278 := evaluarNorma Normas06.modelo_ley_organica_electoral_y_de_organizaciones_politicas_de_la_republica_del_ecuador
      { filtroArticulo := some "art-278", montoCentavos := some 368000 }
    let rLomh38 := evaluarNorma Normas05.modelo_ley_organica_de_movilidad_humana
      { filtroArticulo := some "art-38", plazoCantidad := some 2, unidadPlazo := .anios }
    rConst138.length > 0 ∧ rConst138.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLofl64.length > 0 ∧ rLofl64.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLoeop136.length > 0 ∧ rLoeop136.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLoeop209.length > 0 ∧ rLoeop209.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLoeop278.length > 0 ∧ rLoeop278.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true ∧
    rLomh38.length > 0 ∧ rLomh38.all (fun v => match v with | .indeterminadoL4 _ _ => true | _ => false) = true := by
  decide +kernel

end LeyesEc.Ejecutable.A5
