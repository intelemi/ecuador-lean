# Fase 5C — Cierre 100 % Grupo A (38 leyes sustantivas) + Auditoría Z3 5.5.0

## 1. Resumen ejecutivo y cierre del Grupo A

- **Huella corpus / artículos 420:** `2f1dd56f5159` / `513f8e116475` (huella 38 leyes: `ff1f7b2bc50b`).
- **Cierre estructural exacto del Grupo A:** **`43 (4D) + 38 (5C) = 81/81 (100,00 %)`**, verificado en el kernel de Lean 4 (`f5c_cierre_grupo_a_81_de_81`).
- **Leyes con motor profundo acumulado:** **`146 + 38 = 184`** (`91` A1–A6 + `55` 4D + `38` 5C; `0` solape con las 146 previas probado en kernel).
- **Nuevas anclas `.vigente` verificadas en kernel:** **`183`** (acumulado profundo: `1309`; `0` solape de anclas probado por teorema universal).
- **Funciones ejecutables de dominio nuevas:** **`84`** (0 definiciones o funciones huérfanas inalcanzables desde teoremas).
- **Hallazgos formales certificados (`GA01`):** **`+1`** → nuevo total acumulado del proyecto: **`152 + 1 = 153`** errores reales certificados (`0` duplicados de ID, `0` solapes sobre `285` claves históricas, `0` regresiones sobre `212` descartes históricos).
- **Propiedades limpias Z3 y descartes conservadores:** `10` propiedades limpias (`LP5C_01`–`LP5C_10`, extracción 100 % en vivo y mutación contextual) y `11` descartes conservadores (`D5C_01`–`D5C_11`, incluyendo el retiro prudencial de la discontinuidad descriptiva del Sistema C a `D5C_11`).
- **Rigor formal Lean 4 (`0 sorry`, `0 native_decide`, `0` axiomas custom):** `41` teoremas públicos nuevos (`141/141` en `#print axioms` de `LeyesEc.Fase5`, `4335` acumulados en el repositorio) y `24` pruebas sembradas negativas aisladas (`284` acumuladas).

## 2. Alcance epistémico y trazabilidad de la formalización

- **Verificado mecánicamente en vivo desde el corpus (`corpus/articulos/*.jsonl` y `LeyesEc.Corpus`):** cierre estructural `81/81` del Grupo A, disjunción contra las `146` leyes previas, existencia e índice exacto de las `183` anclas en estado `.vigente`, ausencia total de `art-64` en `ley-de-reforma-tributaria` (`GA01`), y extracción contextual en vivo de parámetros Z3 para `GA01`, `LP5C_01`–`LP5C_10` y `D5C_01`–`D5C_11`.
- **Formalización jurídica manual en Lean 4 con abstención explícita (`.indeterminadoL4`):** las funciones de dominio de `A1GrupoA`–`A6GrupoA` traducen las reglas sustantivas literales de las anclas verificadas y devuelven `.indeterminadoL4` ante remisiones reglamentarias, graduaciones discrecionales o cláusulas de mundo abierto.
- **Versionamiento y cruces normativos relevantes:** `incentivosTarifaSociedadesHistorica2014Art18` modela explícitamente el texto reformatorio de 2014 (mientras la LRTI consolidada vigente art. 37 elevó la tarifa general a `25 %`); `ley-de-seguridad-publica-y-del-estado` arts. 19 y 20 se anotan con la modulación constitucional `86-25-IN` referida en `ley-organica-de-inteligencia`; `ley-organica-de-hogares-de-proteccion-social` arts. 24/25/27 aplica abstención `.indeterminadoL4` en edades `17` y `18` (`D5C_11`).

## 3. Cobertura por área de las 38 leyes restantes del Grupo A

| Área | Módulo Lean 4 | Leyes 5C | Anclas `.vigente` | Cierre Grupo A área |
|---|---|---:|---:|---|
| A1 (Tributario, Financiero y Monetario) | `LeyesEc.Fase5.GrupoACierre.A1GrupoA` | 12 | 57 | 10 (4D) + 12 (5C) = 22/22 (100 %) |
| A3 (Societario, Mercantil y Civil) | `LeyesEc.Fase5.GrupoACierre.A3GrupoA` | 1 | 5 | 5 (4D) + 1 (5C) = 6/6 (100 %) |
| A4 (Procesal, Penal y Administrativo) | `LeyesEc.Fase5.GrupoACierre.A4GrupoA` | 11 | 53 | 7 (4D) + 11 (5C) = 18/18 (100 %) |
| A5 (Constitucional, Territorial y Derechos) | `LeyesEc.Fase5.GrupoACierre.A5GrupoA` | 4 | 21 | 8 (4D) + 4 (5C) = 12/12 (100 %) |
| A6 (Sectorial Económico y Social) | `LeyesEc.Fase5.GrupoACierre.A6GrupoA` | 10 | 47 | 10 (4D) + 10 (5C) = 20/20 (100 %) |
| A2 (Laboral y Seguridad Social) | *(cerrada en Fase 4D)* | 0 | 0 | 3 (4D) + 0 (5C) = 3/3 (100 %) |
| **Total Grupo A** | **7 módulos (`Base5C`, 5 áreas, `GrupoACierre`)** | **38** | **183** | **43 + 38 = 81/81 (100 %)** |

## 4. Detalle de las 38 leyes modeladas, anclas y funciones de dominio

### A1 — Tributario, Financiero y Monetario (`12` leyes, `57` anclas)

| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |
|---|---|---|
| `ley-de-reforma-tributaria` | `art-6`, `art-7`, `art-9`, `art-61`, `art-62` | `reformaTributariaVehiculoExencionYRebaja`, `reformaTributariaEsRemisionRotaArt62`, `reformaTributariaTopeCompensacionArt62` |
| `ley-de-regulacion-del-costo-maximo-efectivo-del-credito` | `art-5`, `art-12`, `disposicion-transitoria-segunda`, `disposicion-transitoria-tercera` | `costoMaximoCreditoReposicionYPlazos`, `costoMaximoCreditoTasaValida` |
| `ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud` | `art-4`, `art-7`, `art-12`, `art-18`, `disposicion-transitoria-segunda` | `incentivosResidenciaFiscalArt4`, `incentivosExoneracionIndustriaBasicaAnios`, `incentivosTarifaSociedadesHistorica2014Art18` |
| `ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2` | `art-3`, `art-4`, `art-5`, `art-6`, `art-7`, `art-16` | `solidaridadMesesRemuneracionArt3`, `solidaridadMultaMoraMensualQ`, `solidaridadCuotaManoObra75` |
| `ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador` | `art-3`, `disposicion-transitoria-segunda`, `disposicion-transitoria-octava`, `disposicion-transitoria-decima-quinta`, `disposicion-transitoria-vigesima-tercera` | `alivioSeguroDesempleoElegible`, `alivioPlanPagosSriValido` |
| `ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999` | `art-9`, `art-13`, `art-14`, `disposicion-general-quinta` | `crisisBancariaPagoAcreenciaTope75k`, `crisisBancariaSancionFiduciaria` |
| `ley-organica-para-el-equilibrio-de-las-finanzas-publicas` | `disposicion-transitoria-segunda`, `disposicion-transitoria-quinta`, `disposicion-transitoria-sexta`, `disposicion-transitoria-duodecima` | `equilibrioRemisionInteresesCgePct`, `equilibrioRebajaIceVehiculo30k` |
| `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones` | `art-2`, `art-5`, `art-14`, `disposicion-general-novena` | `fomentoReduccionIessPct`, `fomentoFacilidadesSubsistentes` |
| `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento` | `disposicion-general-decima`, `disposicion-transitoria-octava`, `disposicion-transitoria-novena`, `disposicion-transitoria-decima-cuarta` | `reactivacionPlanPagosRangoSbu`, `reactivacionRebajaTierrasRuralesTope` |
| `ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p` | `art-3`, `art-5`, `art-6`, `art-7`, `art-11`, `art-15`, `art-16` | `reestructuracionPlazoYTasa5Pct`, `reestructuracionReactivaCoactiva6m`, `reestructuracionVinculado25k` |
| `ley-para-la-reforma-de-las-finanzas-publicas` | `art-41`, `art-46`, `art-48`, `disposicion-general-quinta`, `disposicion-transitoria-sexta` | `finanzasPublicasMultaPatrimonio3Pct`, `finanzasPublicasTransferencia10Pct` |
| `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `disposicion-general-sexta`, `disposicion-general-decima-tercera`, `disposicion-general-decima-quinta`, `disposicion-transitoria-decima-quinta` | `troleLimiteVentaSectorPrivado51`, `troleTasasInteresDolarYNoCongelacion` |

### A3 — Societario, Mercantil y Civil (`1` leyes, `5` anclas)

| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |
|---|---|---|
| `ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador` | `art-7`, `disposicion-reformatoria-sexta`, `disposicion-transitoria-primera`, `disposicion-transitoria-quinta`, `disposicion-transitoria-novena` | `mujeresEmprendedorasReporteCrediticioValido`, `mujeresEmprendedorasPlazosImplementacion` |

### A4 — Procesal, Penal y Administrativo (`11` leyes, `53` anclas)

| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |
|---|---|---|
| `ley-de-la-comision-de-control-civico-de-la-corrupcion` | `art-10`, `art-15`, `art-16`, `art-19`, `art-20`, `art-21` | `ccccSuspensionPorCausalDestitucion`, `ccccTerminosHabilesProcesoDisciplinario` |
| `ley-de-seguridad-publica-y-del-estado` | `art-19`, `art-20`, `art-31`, `art-40` | `seguridadPublicaDesclasificacionAnios`, `seguridadPublicaOperacionEncubiertaPlazo`, `seguridadPublicaNotificacionExcepcion48h` |
| `ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion` | `art-18`, `art-20`, `art-67`, `art-71`, `art-81`, `art-96`, `art-101` | `servicioMilitarAnticipoYDiferimiento`, `servicioMilitarSueldoReservaPct`, `servicioMilitarLicenciaFinal55`, `servicioMilitarRetornoExterior30d` |
| `ley-de-situacion-militar-y-ascenso` | `art-22`, `art-31`, `art-36`, `art-37`, `art-97` | `situacionMilitarDisponibilidadYVacante`, `situacionMilitarSeleccionMerito` |
| `ley-de-situacion-policial-y-ascensos-de-la-policia-civil-nacional` | `art-27`, `art-31`, `art-73` | `situacionPolicialVacanteYTransitoria`, `situacionPolicialGarantiaPermitida` |
| `ley-organica-contra-la-trata-de-personas-y-el-trafico-ilicito-de-migrantes` | `art-40`, `art-42`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda`, `disposicion-transitoria-tercera` | `trataAcogimientoVoluntarioAdultos`, `trataPlazosReglamentoYPlan` |
| `ley-organica-de-actuacion-en-casos-de-personas-desaparecidas-y-ex` | `art-22`, `art-23`, `art-47`, `disposicion-transitoria-primera`, `disposicion-transitoria-tercera` | `desaparecidasBusquedaNoConcluye`, `desaparecidasEntregaInformacion5d` |
| `ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional` | `art-11`, `art-14`, `art-15`, `art-17`, `art-20` | `cpiDetencionYEntregaPlazos`, `cpiAterrizajeImprevistoDetencionValida` |
| `ley-organica-de-inteligencia` | `art-12`, `art-17`, `art-39`, `art-57`, `disposicion-transitoria-unica` | `inteligenciaRequisitosMaximaAutoridad`, `inteligenciaInterrupcionPrescripcion` |
| `ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport` | `art-5`, `art-12`, `disposicion-general-segunda`, `disposicion-transitoria-primera` | `violenciaDeporteClasificarAsistencia`, `violenciaDeporteAutoridadPlan` |
| `ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional` | `art-9`, `art-10`, `art-12`, `art-16` | `apoyoFfaaRenovacionValida`, `apoyoFfaaPlazosCosepeYCese` |

### A5 — Constitucional, Territorial y Derechos (`4` leyes, `21` anclas)

| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |
|---|---|---|
| `ley-organica-de-acompanamiento-y-reparacion-transformadora-e-integral-a-familiares-de-victimas-de-femicidio-y-otras-muertes-violentas-por-razones-de-genero` | `art-4`, `art-15`, `disposicion-transitoria-tercera`, `disposicion-transitoria-decima-segunda` | `femicidioExencionTasasArt4`, `femicidioCreditoPreferenteArt15`, `femicidioPlazosRegistroYReglamento` |
| `ley-organica-de-hogares-de-proteccion-social` | `art-8`, `art-11`, `art-24`, `art-25`, `art-27`, `art-40` | `hogaresEnDominioSistemaC`, `hogaresEnRangoDescritoArts25y27`, `hogaresSistemaCEstablecimiento`, `hogaresDirectorGeneralRequisitos` |
| `ley-organica-para-la-accion-voluntaria` | `art-9`, `art-17`, `art-20`, `disposicion-transitoria-unica` | `voluntariadoEdadAdolescenteArt9`, `voluntariadoPermisoCapacitacion4d` |
| `ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co` | `art-22`, `art-24`, `art-25`, `art-27`, `art-33`, `art-63`, `art-69` | `inmunidadesTopeVehiculoUsd`, `inmunidadesFraccionDerechosVenta`, `inmunidadesPrimeraInstalacion120d` |

### A6 — Sectorial Económico y Social (`10` leyes, `47` anclas)

| Norma (`slug`) | Anclas `.vigente` verificadas | Funciones de dominio Lean 4 |
|---|---|---|
| `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | `art-14`, `art-16`, `art-21`, `art-23`, `art-24`, `art-26` | `medicamentosGenericosExpiracionSectorPublico`, `medicamentosGenericosSancionArt23` |
| `ley-organica-de-extincion-de-universidades-y-escuelas-politecnica` | `art-3`, `art-4`, `art-12`, `disposicion-transitoria-primera` | `extincionUniversidadesPlazosFideicomiso`, `extincionUniversidadesAcreenciaExtinguible` |
| `ley-organica-para-el-fortalecimiento-de-las-actividades-turistica` | `art-13`, `disposicion-general-primera`, `disposicion-transitoria-segunda`, `disposicion-transitoria-sexta`, `disposicion-transitoria-novena` | `fortalecimientoTurismoTasaCombustibleAviacion`, `fortalecimientoTurismoIvaFeriado8Pct` |
| `ley-organica-para-el-fortalecimiento-de-las-areas-protegidas` | `art-4`, `disposicion-general-primera`, `disposicion-transitoria-segunda`, `disposicion-transitoria-tercera`, `disposicion-transitoria-cuarta` | `areasProtegidasNoPrivatizacionYPlazos` |
| `ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia` | `art-5`, `art-7`, `art-10`, `art-14` | `mineriaPatenteConservacion`, `mineriaExploracion15AniosYRegalia` |
| `ley-organica-para-la-atencion-integral-del-cancer` | `art-5`, `art-6`, `art-51`, `disposicion-transitoria-primera` | `cancerDerechoOlvidoOncologico`, `cancerRegistroCondicionalValido` |
| `ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion` | `art-11`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda`, `disposicion-transitoria-cuarta`, `disposicion-transitoria-decima-segunda` | `formacionDualRegimenAcademicoYPlazos` |
| `ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador` | `art-11`, `art-13`, `disposicion-general-primera`, `disposicion-transitoria-unica` | `malnutricionPaquetePriorizadoElegible` |
| `ley-para-formulacion-fabricacion-importacion-comercializacion` | `art-14`, `art-15`, `art-16`, `art-31`, `art-33` | `plaguicidasRequisitosYTasasSbu`, `plaguicidasMultaSbuValida` |
| `ley-para-la-concesion-de-la-loteria-del-futbol` | `art-12`, `art-14`, `art-15`, `art-16`, `art-17` | `loteriaFutbolComisionYPremiosMinimos`, `loteriaFutbolRepartoExacto100` |

## 5. Hallazgo formal certificado (`GA01`)

### GA01 — `ley-de-reforma-tributaria` (`art-62`, Área A1)

- **Familia:** `remision_interna_inexistente`
- **Anclas verificadas:** `art-61`, `art-62`
- **Teorema Lean 4:** `LeyesEc.Fase5.GrupoACierre.f5c_GA01_certificado`
- **Cita literal:** En el Presupuesto General del Estado se harán constar las correspondientes asignaciones que compensen hasta por el 110% de los valores percibidos en el año 2001 por los beneficiarios de los impuestos que se derogan mediante el artículo 64 de esta ley, con excepción de los previstos en los numerales: 2, 4, 6, 7, 8, 9 y 10.
- **Análisis formal:** Defecto objetivo demostrado: el art. 62 (vigente) remite a los impuestos derogados «mediante el artículo 64 de esta ley, con excepción de los previstos en los numerales: 2, 4, 6, 7, 8, 9 y 10», pero la Ley de Reforma Tributaria concluye en el art. 62 y carece por completo de art. 64. Corrección material propuesta (separada de la inexistencia formal): el único artículo derogatorio vigente en la norma que contiene los 12 numerales compatibles con esas exclusiones es el art. 61.
- **Verificación Z3 5.5.0 (en vivo + mutación + contramutación):** `{"modelo": "pertenencia_articulo_en_ley_y_candidato_derogatorio_unico", "tope_compensacion_pct_extraido": 110, "articulo_citado_extraido": 64, "numerales_excluidos_extraidos": [2, 4, 6, 7, 8, 9, 10], "articulos_numerados_existentes_max": 62, "candidatos_derogatorios_compatibles": [61], "numerales_art61_extraidos": [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], "base_existencia_art64": "UNSAT", "candidato_material_art61": "SAT", "unicidad_candidato_derogatorio": "UNSAT", "mutacion_textual_art61_saneada": "SAT", "contramutacion_textual_art63_sigue_roto": "UNSAT"}`

## 6. Propiedades limpias verificadas en Z3 (`LP5C_01`–`LP5C_10`)

| ID | Área | Norma | Anclas | Garantía | Resultado Z3 (en vivo / mutación / contramutación) |
|---|---|---|---|---|---|
| `LP5C_01` | A1 | `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones` | `art-14` | `particion_entera_exacta_y_monotonicidad` | base_sin_hueco_ni_solape=UNSAT, mutacion_hueco_dia91=SAT, contramutacion_solape_dia91=SAT |
| `LP5C_02` | A1 | `ley-organica-para-el-equilibrio-de-las-finanzas-publicas` | `disposicion-transitoria-quinta` | `particion_entera_exacta_y_monotonicidad` | base_sin_hueco_ni_solape=UNSAT, mutacion_hueco_dia61=SAT, contramutacion_solape_dia61=SAT |
| `LP5C_03` | A1 | `ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2` | `art-3` | `particion_real_continua_y_monotonicidad_meses_z3` | base_particion_y_meses=UNSAT, mutacion_hueco_corte5=SAT, contramutacion_meses_no_crecientes=SAT |
| `LP5C_04` | A3 | `ley-organica-para-impulsar-la-economia-de-las-mujeres-emprendedoras-del-ecuador` | `disposicion-reformatoria-sexta` | `ventanas_temporales_independientes_consistentes` | base_ventanas_viables=SAT, mutacion_reporte_mayor_que_conservacion=UNSAT, contramutacion_tope_cero=UNSAT |
| `LP5C_05` | A4 | `ley-organica-de-prevencion-y-sancion-de-la-violencia-en-el-deport` | `art-5`, `art-12` | `particion_entera_exacta_y_particion_competencial` | base_particion_y_competencia=UNSAT, mutacion_hueco_5001=SAT, contramutacion_corte_gad_4999=SAT |
| `LP5C_06` | A4 | `ley-organica-que-regula-el-apoyo-complementario-y-subsidiario-de-las-fuerzas-armadas-a-la-policia-nacional` | `art-9`, `art-16` | `viabilidad_temporal_dos_periodos_y_renovacion_unica` | base_ventana_viable=SAT, invariante_techo_unsat=UNSAT, mutacion_antelacion_imposible=UNSAT, contramutacion_renovacion_cero=UNSAT |
| `LP5C_07` | A4 | `ley-organica-de-cooperacion-entre-el-estado-ecuatoriano-y-la-corte-penal-internacional` | `art-11`, `art-17`, `art-20` | `consistencia_fases_temporales_separadas_en_vivo` | base_regimenes_consistentes=SAT, mutacion_envio_2000h=UNSAT, contramutacion_apelacion_61d=UNSAT |
| `LP5C_08` | A5 | `ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co` | `art-22`, `art-24`, `art-25` | `monotonicidad_jerarquica_y_prorrata_exacta_en_vivo` | base_sin_violacion=UNSAT, mutacion_inversion_cat3_cat4=SAT, contramutacion_prorrata_1_25=SAT |
| `LP5C_09` | A6 | `ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia` | `art-7`, `art-10` | `conservacion_plazos_reparto_100_y_banda_regalia_en_vivo` | base_consistente=SAT, mutacion_exploracion_16a=UNSAT, contramutacion_banda_invertida=UNSAT |
| `LP5C_10` | A6 | `ley-para-formulacion-fabricacion-importacion-comercializacion` | `art-33` | `correspondencia_literal_bandas_sancionatorias_en_vivo` | base_7_bandas_satisfacibles=SAT, mutacion_banda_invertida=UNSAT, contramutacion_piso_cero=UNSAT |

## 7. Candidatos descartados conservadoramente (`D5C_01`–`D5C_11`)

| ID | Clase | Norma | Artículo | Motivo técnico-jurídico |
|---|---|---|---|---|
| `D5C_01` | `refutacion_estructural` | `ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999` | `art-15` | Aunque la extracción en vivo del art. 15 num. 3 (umbral 2000000, 50 % vs. 35 %) exhibe en Z3 (SAT) una brecha e inversión de monotonicidad histórica, el art. 3 de la Ley Orgánica para la Reestructuración de las Deudas de la Banca Pública (2017, lex posterior vigente) excluye expresamente para los deudores no vinculados la aplicación de los numerales 1, 2 y 3 del art. 15. |
| `D5C_02` | `descarte_prudencial_por_incertidumbre_interpretativa` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `disposicion-transitoria-decima-novena` | La DT 19.ª refiere la diferencia entre 12 % y 12 % igual a 5,78 %, pero es una disposición transitoria agotada del año 2000 en consolidado_depurado sin facsímil PDF oficial en el manifiesto local para descartar error tipográfico histórico. |
| `D5C_03` | `deduplicacion_clave_existente` | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | `art-22` | La remisión sancionatoria del art. 22 al art. 10 derogado ya está certificada históricamente como DD20. |
| `D5C_04` | `deduplicacion_clave_existente` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `disposicion-general-decima-septima` | La remisión de la DG 17.ª al literal i) del art. 27 derogado ya está certificada históricamente como DD33. |
| `D5C_05` | `deduplicacion_clave_existente` | `ley-para-la-concesion-de-la-loteria-del-futbol` | `disposicion-transitoria-sexta` | Las remisiones erróneas de DT 5.ª y DT 6.ª al art. 18 (por art. 17) ya están certificadas como RM12 y CI04. |
| `D5C_06` | `deduplicacion_clave_existente` | `ley-de-regulacion-del-costo-maximo-efectivo-del-credito` | `disposicion-general-segunda` | La remisión al art. 583 del derogado Código Penal ya está certificada históricamente en Fase 5A como LD06. |
| `D5C_07` | `descarte_prudencial_por_incertidumbre_interpretativa` | `ley-de-servicio-militar-obligatorio-en-las-fuerzas-armadas-nacion` | `art-87` | El art. 87 lit. c) tipifica incumplir anticipo o diferimiento mientras el art. 89 lit. d) fija 5 SMVG solo para diferimiento; se descarta prudencialmente porque el incumplimiento de presentación al acuartelamiento admite lectura residual bajo el art. 89 lit. b), impidiendo afirmar laguna absoluta indiscutible. |
| `D5C_08` | `refutacion_estructural` | `ley-sobre-inmunidades-privilegios-y-franquicias-diplomaticas-co` | `art-81` | Los plazos de 3 años (artefactos domésticos, art. 27), 4 años (vehículos oficiales, art. 63) y la regla especial de 2 años (automóviles personales, art. 24) coexisten por objeto diferenciado con el art. 81. |
| `D5C_09` | `descarte_prudencial_por_incertidumbre_interpretativa` | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | `art-16` | Verificado en vivo que ninguno de los arts. 19–27 sanciona expresamente el art. 16 (cuota 20 % genéricos); no obstante, al carecer de tipificación expresa como falta huérfana de pena (a diferencia de PL01), se descarta prudencialmente. |
| `D5C_10` | `descarte_prudencial_por_incertidumbre_interpretativa` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `disposicion-transitoria-2000-10--primera` | Las DT 2000-10 1.ª y 4.ª remiten a los arts. 10 y 15 (derogados por el COMF en 2014), pero regulaban plazos transitorios de 30–60 días del año 2000; se descartan conservadoramente por agotamiento temporal. |
| `D5C_11` | `descarte_prudencial_por_incertidumbre_interpretativa` | `ley-organica-de-hogares-de-proteccion-social` | `art-24` | Retiro conservador tras auditoría independiente (P0-01): aunque existe una discontinuidad descriptiva verificada en Z3 y Lean entre el rango del art. 24 (10–18 años) y los dos capítulos expresos del Sistema C (arts. 25 y 27: 10–14 y 14–16 años), el art. 24 incluye «los establecimientos de carácter reeducativo existentes o que se crearen» y el art. 3 deja abierta su creación; además, arts. 25 y 27 enuncian finalidades sin prohibición cerrada. En Lean el tramo 17–18 se modela con `.indeterminadoL4`. |

## 8. Remediación integral de auditoría independiente de solo lectura

- Se retiró conservadoramente la discontinuidad descriptiva del Sistema C de `ley-organica-de-hogares-de-proteccion-social` al descarte `D5C_11` (con abstención `.indeterminadoL4` en edades `17` y `18`, manteniendo únicamente `GA01` certificado → `152 + 1 = 153`).
- Se corrigieron los modelos Lean 4 de exenciones vehiculares (separando exención total, porcentaje sobre impuesto causado y rebaja sobre fracción básica), tope presupuestario art. 62 (diferenciando detector `GA01`, tope «hasta 110 %» y régimen municipal), residencia fiscal art. 4 (4 literales completos), seguro de desempleo (causa involuntaria, ventana temporal y coherencia cronológica), rebaja ICE 2016, tierras rurales 2017 con abstención reglamentaria, patente minera (distinguiendo primer pago de 30 días vs renovación hasta marzo y simultaneidad en pequeña minería), prescripción tras desclasificación en Inteligencia, certificación en desapariciones, alcance de garantías policiales, edad 14 en Hogares y prórrogas en Extinción de Universidades.
- Se reforzó `Q5C` con invariante de tipo `den > 0` y equivalencia racional `Q5C.equiv`, se ampliaron los teoremas universales (`∀`) y las pruebas sembradas negativas aisladas a `24`, se pasó a extracción 100 % en vivo y mutación contextual en las 10 `LP5C` y 11 `D5C`, y se endureció la expansión de artículos secundarios contra los 212 descartes históricos y el grafo de alcanzabilidad de definiciones.
