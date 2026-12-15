-- Generado por scripts/generar_lean_fase6_auditoria_ro.py desde corpus/, reglamentos/ y auditoria-ro-187.json (sha256 normas.jsonl: 2f1dd56f5159, articulos420: 513f8e116475, reglamentos16: 34ce49d414f0). No editar a mano.

import LeyesEc.Fase6
import LeyesEc.Corpus.C01
import LeyesEc.Corpus.C02
import LeyesEc.Corpus.C04
import LeyesEc.Corpus.C05
import LeyesEc.Corpus.C06
import LeyesEc.Corpus.C11
import LeyesEc.Corpus.C12
import LeyesEc.Corpus.C13
import LeyesEc.Corpus.C15
import LeyesEc.Corpus.C16
import LeyesEc.Corpus.C17
import LeyesEc.Corpus.C18
import LeyesEc.Corpus.C19

set_option maxRecDepth 200000
set_option maxHeartbeats 0

open LeyesEc LeyesEc.Corpus LeyesEc.Fase6

#check LeyesEc.Fase6.mutarEstadoUnidad6_preserva_slug
#check LeyesEc.Fase6.unidadConEstadoEn6_sound
#check LeyesEc.Fase6.esDerivaSemantica6_sound
#check LeyesEc.Fase6.esDerivaSemanticaConRef6_sound
#check LeyesEc.Fase6.esReboteCCExpulsionIntegra6_sound
#check LeyesEc.Fase6.esReboteCCReformaPostExpulsion6_sound
#check LeyesEc.Fase6.esReboteCCParcialSobreIntegra6_sound
#check LeyesEc.Fase6.f6a_previos_156_suma
#check LeyesEc.Fase6.f6a_ids_156_longitud
#check LeyesEc.Fase6.f6a_ids_156_ordenados_y_unicos
#check LeyesEc.Fase6.todasUnidadesVigentes6B_sound
#check LeyesEc.Fase6.esConflictoPlazoPostCOA6B_sound
#check LeyesEc.Fase6.esConflictoDiesAQuo6B_sound
#check LeyesEc.Fase6.esConflictoUnidadSMV6B_sound
#check LeyesEc.Fase6.esConflictoHabilitacionPrescripcion6B_sound
#check LeyesEc.Fase6.esConflictoCompetencia6B_sound
#check LeyesEc.Fase6.esTechoSucresSubcentavo6B_sound
#check LeyesEc.Fase6.esEscalafonBajoSBU6B_sound
#check LeyesEc.Fase6.f6b_previos_170_suma
#check LeyesEc.Fase6.f6b_ids_170_longitud
#check LeyesEc.Fase6.f6b_ids_170_ordenados_y_unicos
#check LeyesEc.Fase6.esUltraViresDispensaClausulas6C_sound
#check LeyesEc.Fase6.esUltraViresSancionTerminoPlazo6C_sound
#check LeyesEc.Fase6.esUltraViresPermisionProhibido6C_sound
#check LeyesEc.Fase6.esDesfaseOrganoSancionador6C_sound
#check LeyesEc.Fase6.esDesfaseTarifaConRemDerogadas6C_sound
#check LeyesEc.Fase6.esRemisionReglamentariaDerogada6C_sound
#check LeyesEc.Fase6.esRemisionReglamentariaLeyDerogada6C_sound
#check LeyesEc.Fase6.esRemisionPenalDesplazada6C_sound
#check LeyesEc.Fase6.f6c_previos_178_suma
#check LeyesEc.Fase6.f6c_ids_178_longitud
#check LeyesEc.Fase6.f6c_ids_178_ordenados_y_unicos
#check LeyesEc.Fase6.registroContrasteValido6D_sound
#check LeyesEc.Fase6.particionExhaustiva187Ok6D_sound
#check LeyesEc.Fase6.balanceCategorias6D_sound
#check LeyesEc.Fase6.f6d_previos_187_suma
#check LeyesEc.Fase6.f6d_ids_187_longitud
#check LeyesEc.Fase6.f6d_ids_187_ordenados_y_unicos
#check LeyesEc.Fase6.f6a_DS01_certificado
#check LeyesEc.Fase6.f6a_DS02_certificado
#check LeyesEc.Fase6.f6a_DS03_certificado
#check LeyesEc.Fase6.f6a_DS04_certificado
#check LeyesEc.Fase6.f6a_DS05_certificado
#check LeyesEc.Fase6.f6a_DS06_certificado
#check LeyesEc.Fase6.f6a_DS07_certificado
#check LeyesEc.Fase6.f6a_DS08_certificado
#check LeyesEc.Fase6.f6a_DS09_certificado
#check LeyesEc.Fase6.f6a_DS10_certificado
#check LeyesEc.Fase6.f6a_CC6_01_certificado
#check LeyesEc.Fase6.f6a_CC6_02_certificado
#check LeyesEc.Fase6.f6a_CC6_03_certificado
#check LeyesEc.Fase6.f6a_CC6_04_certificado
#check LeyesEc.Fase6.f6a_ids_nuevos_14_longitud
#check LeyesEc.Fase6.f6a_ids_nuevos_14_unicos
#check LeyesEc.Fase6.f6a_claves_nuevas_14_unicas
#check LeyesEc.Fase6.f6a_sin_solape_ids_156
#check LeyesEc.Fase6.f6a_desglose_frentes_10_y_4
#check LeyesEc.Fase6.f6a_total_acumulado_170
#check LeyesEc.Fase6.f6a_descartes_19_unicos
#check LeyesEc.Fase6.f6b_PR6_01_certificado
#check LeyesEc.Fase6.f6b_PR6_02_certificado
#check LeyesEc.Fase6.f6b_DF6_01_certificado
#check LeyesEc.Fase6.f6b_DF6_02_certificado
#check LeyesEc.Fase6.f6b_CM6_01_certificado
#check LeyesEc.Fase6.f6b_MN6_01_certificado
#check LeyesEc.Fase6.f6b_MN6_02_certificado
#check LeyesEc.Fase6.f6b_MN6_03_certificado
#check LeyesEc.Fase6.f6b_ids_nuevos_8_longitud
#check LeyesEc.Fase6.f6b_ids_nuevos_8_unicos
#check LeyesEc.Fase6.f6b_claves_nuevas_8_unicas
#check LeyesEc.Fase6.f6b_sin_solape_ids_170
#check LeyesEc.Fase6.f6b_desglose_frentes_2_2_1_3
#check LeyesEc.Fase6.f6b_total_acumulado_178
#check LeyesEc.Fase6.f6b_descartes_19_unicos
#check LeyesEc.Fase6.f6c_UV6_01_certificado
#check LeyesEc.Fase6.f6c_UV6_02_certificado
#check LeyesEc.Fase6.f6c_UV6_03_certificado
#check LeyesEc.Fase6.f6c_DR6_01_certificado
#check LeyesEc.Fase6.f6c_DR6_02_certificado
#check LeyesEc.Fase6.f6c_RR6_01_certificado
#check LeyesEc.Fase6.f6c_RR6_02_certificado
#check LeyesEc.Fase6.f6c_RR6_03_certificado
#check LeyesEc.Fase6.f6c_RR6_04_certificado
#check LeyesEc.Fase6.f6c_ids_nuevos_9_longitud
#check LeyesEc.Fase6.f6c_ids_nuevos_9_unicos
#check LeyesEc.Fase6.f6c_claves_nuevas_9_unicas
#check LeyesEc.Fase6.f6c_sin_solape_ids_178
#check LeyesEc.Fase6.f6c_desglose_frentes_3_2_4
#check LeyesEc.Fase6.f6c_total_acumulado_187
#check LeyesEc.Fase6.f6c_descartes_18_unicos
#check LeyesEc.Fase6.f6d_particion_exhaustiva_187
#check LeyesEc.Fase6.f6d_todos_registros_validos
#check LeyesEc.Fase6.f6d_sin_duplicados_ni_omisiones_187
#check LeyesEc.Fase6.f6d_balance_exacto_categorias_y_neto
#check LeyesEc.Fase6.f6d_verificados_oficiales_total
#check LeyesEc.Fase6.f6d_desglose_bloques_suma_187
#check LeyesEc.Fase6.f6d_sin_depurados_preserva_neto
#check LeyesEc.Fase6.f6d_descartes_historicos_290

-- Contrapruebas positivas exactas (1-a-1) de las 19 pruebas sembradas negativas de Fase 6A
example : unidadConEstadoEn6 «codigo-tributario» 73 "art-56-7" .vigente = true := by
  decide +kernel

example : unidadConEstadoEn6 «codigo-tributario» 379 "art-354" .derogado = true := by
  decide +kernel

example : sinSolapeStr6 idsNuevos6A idsHistoricos156 = true := by
  decide +kernel

example : todosUnicosStr6 clavesNuevas6A = true := by
  decide +kernel

example : esDerivaSemanticaConRef6 «codigo-tributario» 73 "art-56-7" «codigo-tributario» 72 "art-56-6" «codigo-tributario» 68 "art-56-2" .vigente true false true true = true := by
  decide +kernel

example : esDerivaSemantica6 «ley-de-los-corredores-de-bienes-raices» 2 "art-3" «codigo-de-comercio» 76 "art-77" true false true = true := by
  decide +kernel

example : esDerivaSemanticaConRef6 «ley-organica-del-servicio-exterior» 169 "art-169" «ley-organica-del-servicio-publico» 55 "art-49" «ley-organica-del-servicio-publico» 54 "art-48" .modulado true false true true = true := by
  decide +kernel

example : esDerivaSemantica6 «ley-de-hidrocarburos» 14 "art-12-a" «constitucion-de-la-republica-del-ecuador» 45 "art-46" true false true = true := by
  decide +kernel

example : esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 57 "art-58" «ley-organica-de-las-personas-adultas-mayores» 106 "disposicion-derogatoria-novena" «ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud» 46 "art-47" true true false = true := by
  decide +kernel

example : esReboteCCExpulsionIntegra6 «ley-organica-de-simplificacion-y-progresividad-tributaria» 58 "art-59" «ley-organica-de-las-personas-adultas-mayores» 107 "disposicion-derogatoria-decima" «ley-organica-para-el-equilibrio-de-las-finanzas-publicas» 4 "art-5" true true false = true := by
  decide +kernel

example : esReboteCCReformaPostExpulsion6 «ley-de-fortalecimiento-y-sostenibilidad-crediticia» 4 "disposicion-reformatoria-segunda" «ley-de-seguridad-social» 30 "art-28-1" 20251001 20250320 true true true = true := by
  decide +kernel

example : esReboteCCParcialSobreIntegra6 «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» 2 "art-3" «ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional» 3 "art-4" true true false = true := by
  decide +kernel

example : totalErroresPrevios156 + idsNuevos6A.length = 170 := by
  decide +kernel

-- Contrapruebas positivas base que cubren las 22 pruebas sembradas negativas de Fase 6B
example : unidadConEstadoEn6 «ley-organica-de-educacion-intercultural» 176 "art-175" .vigente = true := by
  decide +kernel

example : sinSolapeStr6 idsNuevos6B idsHistoricos170 = true := by
  decide +kernel

example : todosUnicosStr6 clavesNuevas6B = true := by
  decide +kernel

example : esConflictoPlazoPostCOA6B «ley-organica-de-educacion-intercultural» 176 "art-175" «codigo-organico-administrativo» 41 "art-42" «codigo-organico-administrativo» 223 "art-224" «codigo-organico-administrativo» 157 "art-158" 2024 2017 30 10 true true true = true := by
  decide +kernel

example : esConflictoDiesAQuo6B «ley-organica-del-servicio-publico» 126 "art-91" «ley-organica-del-servicio-publico» 125 "art-90" «ley-organica-del-servicio-publico» 127 "art-92" «codigo-organico-general-de-procesos» 309 "art-306" 90 90 90 90 1 91 true = true := by
  decide +kernel

example : esConflictoUnidadSMV6B «ley-de-companias» 715 "disposicion-general-decima-primera" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" «codigo-del-trabajo» 149 "art-133" 400 400 46000 true true true true = true := by
  decide +kernel

example : esConflictoHabilitacionPrescripcion6B «ley-organica-de-salud-mental» 51 "art-49" «ley-organica-de-salud-mental» 46 "art-45" «ley-organica-de-salud-mental» 73 "art-71" «ley-organica-de-salud» 172 "art-168" true true true true true = true := by
  decide +kernel

example : esConflictoCompetencia6B [(«ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 33, "art-34"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 62, "art-63"), («ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion», 229, "art-229")] [(«ley-organica-de-transparencia-social», 3, "art-4"), («ley-organica-de-transparencia-social», 5, "art-6"), («ley-organica-de-transparencia-social», 25, "disposicion-general-octava"), («ley-organica-de-transparencia-social», 26, "disposicion-general-novena"), («ley-organica-de-transparencia-social», 37, "disposicion-reformatoria-primera"), («ley-organica-de-transparencia-social», 38, "disposicion-reformatoria-segunda")] true true true true = true := by
  decide +kernel

example : esTechoSucresSubcentavo6B «ley-de-inquilinato» 10 "art-11" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 5 25000 true = true := by
  decide +kernel

example : esTechoSucresSubcentavo6B «ley-de-camaras-de-comercio» 22 "art-23" «codigo-organico-monetario-y-financiero» 581 "disposicion-general-tercera" 30 25000 true = true := by
  decide +kernel

example : esEscalafonBajoSBU6B [(«ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-administradores-profesionales-d», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-arquitectos-del-ecuador», 13, "art-14"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador», 10, "art-11"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-en-geologia-minas-y», 7, "art-8"), («ley-de-escalafon-y-sueldos-de-los-ingenieros-quimicos-del-ecuador», 7, "art-8"), («ley-de-escalafon-y-sueldos-del-periodista-profesional», 6, "art-7")] [(«constitucion-de-la-republica-del-ecuador», 327, "art-328"), («codigo-del-trabajo», 94, "art-81"), («codigo-del-trabajo», 133, "art-117"), («codigo-del-trabajo», 149, "art-133"), («codigo-organico-monetario-y-financiero», 581, "disposicion-general-tercera")] 12 400 46000 true true true = true := by
  decide +kernel

example : totalErroresPrevios170 + idsNuevos6B.length = 178 := by
  decide +kernel

-- Contrapruebas positivas base que cubren las 26 pruebas sembradas negativas de Fase 6C

example : unidadConEstadoEn6 «ley-organica-del-sistema-nacional-de-contratacion-publica» 82 "art-82" .vigente = true := by
  decide +kernel

example : unidadConEstadoEn6 «ley-de-regimen-tributario-interno» 18 "art-9-1" .derogado = true := by
  decide +kernel

example : sinSolapeStr6 idsNuevos6C idsHistoricos178 = true := by
  decide +kernel

example : todosUnicosStr6 clavesNuevas6C = true := by
  decide +kernel

example : esUltraViresDispensaClausulas6C «ley-organica-del-sistema-nacional-de-contratacion-publica» 82 "art-82" «ley-organica-del-sistema-nacional-de-contratacion-publica» 38 "art-38" «constitucion-de-la-republica-del-ecuador» 424 "art-425" «constitucion-de-la-republica-del-ecuador» 146 "art-147" 3 6 true true true true true = true := by
  decide +kernel

example : esUltraViresSancionTerminoPlazo6C [(«ley-organica-de-la-defensoria-publica», 24, "art-25"), («ley-organica-de-la-defensoria-publica», 25, "art-26"), («ley-organica-de-la-defensoria-publica», 26, "art-27"), («constitucion-de-la-republica-del-ecuador», 75, "art-76"), («constitucion-de-la-republica-del-ecuador», 131, "art-132")] 30 15 30 true true true = true := by
  decide +kernel

example : esUltraViresPermisionProhibido6C «ley-organica-de-comunicacion» 110 "art-94" 5 true true = true := by
  decide +kernel

example : esDesfaseOrganoSancionador6C «ley-organica-del-servicio-publico» 50 "art-44" 1 2 true true true = true := by
  decide +kernel

example : esDesfaseTarifaConRemDerogadas6C «ley-de-regimen-tributario-interno» 181 "art-90" «ley-de-regimen-tributario-interno» 74 "art-37" «ley-de-regimen-tributario-interno» 184 "art-93" «ley-de-regimen-tributario-interno» 185 "art-94" 250 444 true true true true = true := by
  decide +kernel

example : esRemisionReglamentariaDerogada6C «ley-de-regimen-tributario-interno» 18 "art-9-1" true true = true := by
  decide +kernel

example : esRemisionReglamentariaLeyDerogada6C «codigo-organico-monetario-y-financiero» 647 "disposicion-derogatoria-unica" true true true true = true := by
  decide +kernel

example : esRemisionPenalDesplazada6C «codigo-organico-integral-penal» 871 "disposicion-derogatoria-primera" «codigo-organico-integral-penal» 857 "disposicion-reformatoria-primera" «codigo-organico-integral-penal» 255 "art-234" true true true true true = true := by
  decide +kernel

example : esRemisionReglamentariaLeyDerogada6C «codigo-organico-administrativo» 370 "disposicion-derogatoria-segunda" true true true true = true := by
  decide +kernel

example : totalErroresPrevios178 + idsNuevos6C.length = 187 := by
  decide +kernel

-- Contrapruebas positivas exactas que cubren las 15 pruebas sembradas negativas de Fase 6D
example : particionExhaustiva187Ok6D registrosAuditoriaRO187 idsHistoricos187 = true := by
  decide +kernel

example : balanceCategorias6D registrosAuditoriaRO187 21 43 123 0 187 = true := by
  decide +kernel

example : registroContrasteValido6D { id := "R03", categoria := .verificadoPrimarioRO, nArticulos := 2, nPrimarios := 2, nEstatales := 0, minScoreMilli := 1000, urlOficialOk := true, sinRastroComercial := true } = true := by
  decide +kernel

example : registroContrasteValido6D { id := "R05", categoria := .verificadoEstatal, nArticulos := 2, nPrimarios := 1, nEstatales := 1, minScoreMilli := 917, urlOficialOk := true, sinRastroComercial := true } = true := by
  decide +kernel

example : registroContrasteValido6D { id := "R04", categoria := .requiereRevisionPrimaria, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 0, urlOficialOk := true, sinRastroComercial := true } = true := by
  decide +kernel

example : registroContrasteValido6D { id := "R03", categoria := .depuradoPorContrasteRO, nArticulos := 2, nPrimarios := 1, nEstatales := 0, minScoreMilli := 850, urlOficialOk := true, sinRastroComercial := true } = true := by
  decide +kernel

