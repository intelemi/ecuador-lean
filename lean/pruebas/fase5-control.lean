-- Generado por scripts/generar_lean_fase5_codigos_ampliado.py desde corpus/ (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475). No editar a mano.

import LeyesEc.Fase5
import LeyesEc.Corpus.C04

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Ejecutable LeyesEc.Ejecutable.A1 LeyesEc.Fase5 LeyesEc.Fase5.MotorHibrido

-- Controles positivos Fase 5A
#check f5_previos_126_suma
#check f5_ids_126_unicos
#check f5_titulos_420_longitud
#check f5_titulos_420_unicos
#check f5_cogep_techo_articulos_439
#check f5_LD01_certificado
#check f5_LD07_certificado
#check f5_LD08_certificado
#check f5_SR01_certificado
#check f5_SR02_certificado
#check f5_sin_solape_ids_126
#check f5_total_acumulado_151
#check f5_cola_172_claves_longitud
#check f5_cola_172_claves_unicas
#check f5_cola_172_depurada_completa

example : esCitaLeyDerogadaSinSust5 titulosNormalizados420 «codigo-tributario» 134 "art-104" «codigo-organico-administrativo» 370 "disposicion-derogatoria-segunda" "ley de modernizacion del estado privatizaciones y prestacion de servicios publicos por parte de la iniciativa privada" false = true := by
  decide +kernel

example : esCitaDerogadaArtInexistenteSucesor5 «ley-organica-de-salud» 237 "art-233" «codigo-organico-general-de-procesos» 472 "disposicion-derogatoria-primera" "codigo de procedimiento civil" «codigo-organico-general-de-procesos» "art-941" 941 = true := by
  decide +kernel

example : esCitaDerogadaCoip296y257_5 «ley-organica-de-la-contraloria-general-del-estado» 70 "art-65" «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" "codigo penal" «codigo-organico-integral-penal» 327 "art-296" "art-296-" 285 "art-257" true true = true := by
  decide +kernel

-- Controles positivos Fase 5B (Motor Híbrido + HB01 + Oráculo independiente en kernel)
#check f5b_sound_irreductibleL4_siempre_indeterminado
#check f5b_sound_premisa_none_abstiene
#check f5b_sound_premisa_false_noAplica
#check f5b_sound_excepcion_activa_nunca_sanciona
#check f5b_sound_unidad_incompatible_nunca_concluye
#check f5b_sound_bandaValida_min_le_max
#check f5b_sound_bandaValida_existe_testigo
#check f5b_conservacion_global_15230
#check f5b_cobertura_global_articulos_10466
#check f5b_correspondencia_420_normas
#check f5b_desglose_causas_l4_exacto
#check f5b_todas_desbloqueadas_validas_global
#check f5b_HB01_hueco_unico_400_sbu
#check f5b_HB01_saneado_sin_hueco
#check f5b_HB01_certificado
#check f5b_HB01_reglas_hibridoA4_exactas
#check f5b_HB01_equivalencia_universal_motor_hibrido
#check f5b_HB01_seis_fronteras_motor_hibrido
#check f5b_dedup_151_y_acumulado_152

-- Contrapruebas positivas exactas de las sembradas negativas de Fase 5B
example : bandaValida (some ⟨.ge, 400, 1⟩) (some ⟨.le, 500, 1⟩) = true := by
  decide +kernel

example : bandaValida (some ⟨.eq, 2, 1⟩) (some ⟨.eq, 2, 1⟩) = true := by
  decide +kernel

example : bandaValida (some ⟨.eq, 1, 1⟩) (some ⟨.eq, 2, 1⟩) = false := by
  decide +kernel

example :
    evaluarReglaHibrida
      ⟨"test:prem", "art-1", .conservaCotasYUnidad, .desbloqueada .plazo .cumplimientoCota .diasCalendario none (some ⟨.le, 15, 1⟩) (.requierePremisa "p_esperada") .sinExcepcion⟩
      { valorNum := some 10, valorDen := 1, unidadValor := .diasCalendario, premisas := [("p_esperada", true)], excepciones := [] }
    = .cumple "test:prem" := by
  decide +kernel

example :
    evaluarReglaHibrida
      ⟨"test:exc", "art-1", .conservaCotasYUnidad, .desbloqueada .plazo .cumplimientoCota .diasCalendario none (some ⟨.le, 15, 1⟩) .incondicional (.excepcionAcotada "e")⟩
      { valorNum := some 30, valorDen := 1, unidadValor := .diasCalendario, premisas := [], excepciones := [("e", false)] }
    = .incumple "test:exc" := by
  decide +kernel

example :
    transformacionCompatible
      ⟨"x:1", "art-1", .umbral, "general", .sbu, (some ⟨.gt, 40000, 1⟩), none, false, false, "superior"⟩
      ⟨"x:1", "art-1", .conservaCotasYUnidad, .desbloqueada .umbralCuantitativo .activacionSupuesto .sbu (some ⟨.gt, 40000, 1⟩) none .incondicional .sinExcepcion⟩
    = true := by
  decide +kernel

example : esHuecoCoip279Certificado «codigo-organico-integral-penal» 309 12 40000 = true := by
  decide +kernel

-- Oráculo humano independiente sobre reglas reales compiladas en HibridoA1..A6 (P1-06)
example :
    (reglasHibridasA1.find? (fun r => r.id == "codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002")).map
      (fun r => evaluarReglaHibrida r { valorNum := some 15, valorDen := 1, unidadValor := .diasHabiles, premisas := [("clausula:codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002", true)], excepciones := [] })
    = some (.cumple "codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002") ∧
    (reglasHibridasA1.find? (fun r => r.id == "codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002")).map
      (fun r => evaluarReglaHibrida r { valorNum := some 16, valorDen := 1, unidadValor := .diasHabiles, premisas := [("clausula:codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002", true)], excepciones := [] })
    = some (.incumple "codigo-organico-de-la-produccion-comercio-e-inversiones:art-25:002") ∧
    (reglasHibridasA1.find? (fun r => r.id == "ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete:art-189:001")).map esDesbloqueada = some false ∧
    (reglasHibridasA3.find? (fun r => r.id == "codigo-civil:art-843:001")).map esDesbloqueada = some false ∧
    (reglasHibridasA3.find? (fun r => r.id == "codigo-civil:art-62:001")).map esDesbloqueada = some false ∧
    (reglasHibridasA3.find? (fun r => r.id == "ley-de-centros-agricolas-camaras-de-agricultura-y-asociaciones-de-productores:art-5:001")).map esDesbloqueada = some false ∧
    (reglasHibridasA5.find? (fun r => r.id == "codigo-de-la-ninez-y-adolescencia:art-5:001")).map esDesbloqueada = some false ∧
    (reglasHibridasA6.find? (fun r => r.id == "ley-de-turismo:art-24:002")).map esDesbloqueada = some false := by
  decide +kernel

-- Controles positivos Fase 5C (Cierre 100 % Grupo A + GA01)
section ControlesFase5C
open LeyesEc.Fase5.GrupoACierre
#check f5c_q5c_equiv_refl
#check f5c_q5c_le_refl
#check f5c_todasAnclasVigentesEn5C_sound
#check f5c_articuloAusenteEnNorma5C_sound
#check f5c_sinSolapeSlugs5C_sound
#check f5c_sinSolapeSlugs_implica_sinSolapeAnclas
#check f5c_mismoConjuntoStr5C_sound
#check f5c_base_previos_152_y_q5c
#check f5c_a1_anclas_vigentes
#check f5c_a1_GA01_lrt62_kernel
#check f5c_a1_solidaridad_universal_max_8_meses
#check f5c_a1_alivio_universal_guardas
#check f5c_a1_trole_universal_limite_51
#check f5c_a3_anclas_vigentes
#check f5c_a3_universal_cotas_independientes
#check f5c_a4_anclas_vigentes
#check f5c_a4_desaparecidas_muerte_presunta_irrelevante
#check f5c_a4_deporte_alineacion_universal
#check f5c_a4_apoyo_ffaa_techo_210
#check f5c_a5_anclas_vigentes
#check f5c_a5_D5C11_discontinuidad_descriptiva_sistema_c
#check f5c_a5_D5C11_abstencion_prudencial_17_18
#check f5c_a6_anclas_vigentes
#check f5c_a6_extincion_sin_prorroga_max_3_anios
#check f5c_a6_mineria_renovacion_vs_primer_pago
#check f5c_a6_cancer_olvido_adulto_piso_5
#check f5c_cierre_grupo_a_81_de_81
#check f5c_cero_solape_38_con_146_previas
#check f5c_cero_solape_anclas_con_146_previas
#check f5c_todas_anclas_vigentes_y_totales
#check f5c_GA01_certificado
#check f5c_dedup_152_y_acumulado_153

-- Contrapruebas positivas complementarias de las 24 sembradas negativas de Fase 5C
example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-reforma-tributaria» [("art-999", 0)] = false := by
  decide +kernel

example : todasAnclasVigentesEn5C LeyesEc.Corpus.«ley-de-produccion-importacion-comercializacion-y-expendio-de-me» [("art-10", 9)] = false := by
  decide +kernel

example : mismoConjuntoStr5C (slugsGrupoA43En4D ++ slugsNuevos38GrupoA5C) slugsGrupoA81Catalogo = true := by
  decide +kernel

example : sinSolapeSlugs5C slugsNuevos38GrupoA5C slugsPrevios146Profundos = true := by
  decide +kernel

example : sinSolapeStr5 idsHallazgos5C idsPrevios152 = true := by
  decide +kernel

example : ({ num := 1, den := 100 } : Q5C).den = 100 := by
  decide +kernel

example : articuloAusenteEnNorma5C LeyesEc.Corpus.«ley-de-reforma-tributaria» "art-64" = true := by
  decide +kernel

example : reformaTributariaTopeCompensacionArt62 61 1 1000 true =
    .determinado (.topePresupuestarioHasta { num := 110000, den := 100 }) := by
  decide +kernel

example : reformaTributariaVehiculoExencionYRebaja .cruzRojaSolcaOJbg =
    .determinado (.exentoTotal "art-6-d") := by
  decide +kernel

example : reformaTributariaVehiculoExencionYRebaja (.adultoMayorUnicoVehiculo false) =
    .determinado (.rebajaBaseFraccionBasica { num := 70, den := 100 }) := by
  decide +kernel

example : alivioSeguroDesempleoElegible 24 6 10 10 true true false true = .determinado true := by
  decide +kernel

example : inteligenciaInterrupcionPrescripcion false true true true = .determinado true := by
  decide +kernel

example : desaparecidasBusquedaNoConcluye false false true = .determinado true := by
  decide +kernel

example : situacionPolicialGarantiaPermitida .servicioActivo .otraGarantiaPrivada = .determinado true := by
  decide +kernel

example : violenciaDeporteAutoridadPlan 5000 = .determinado .gadMunicipal ∧
    violenciaDeporteAutoridadPlan 5001 = .determinado .enteRectorRiesgos := by
  decide +kernel

example : apoyoFfaaRenovacionValida 180 30 10 true false = .determinado true := by
  decide +kernel

example : cpiAterrizajeImprevistoDetencionValida 96 = .determinado true := by
  decide +kernel

example : hogaresSistemaCEstablecimiento 14 = .determinado .ambosCasaOEscuela14 ∧
    hogaresSistemaCEstablecimiento 17 =
      .indeterminadoL4 "Discontinuidad descriptiva D5C_11: arts. 25/27 cubren [10,16], pero art. 24 ('existentes o que se crearen') y art. 3 no establecen catálogo cerrado" := by
  decide +kernel

example : mineriaPatenteConservacion false 0 3 1 false false false = .determinado { num := 25, den := 1000 } ∧
    mineriaPatenteConservacion true 20 4 1 false false false =
      .indeterminadoL4 "Art. 5 (art. 34 LM): primer pago dentro de 30 días se liquida a prorrata del año calendario" := by
  decide +kernel

example : extincionUniversidadesPlazosFideicomiso 30 45 60 9 2 = .determinado true := by
  decide +kernel

example : cancerDerechoOlvidoOncologico 30 5 true true = .determinado true := by
  decide +kernel
end ControlesFase5C

-- Bloque 5D (Ampliación 8 códigos)
example : LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.anclasNuevas5D = 208 ∧
    LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.anclasProfundasAcumuladas = 1517 ∧
    LeyesEc.Fase5.CodigosAmpliado.resumenFase5D.totalAcumulado = 156 := by
  decide +kernel
