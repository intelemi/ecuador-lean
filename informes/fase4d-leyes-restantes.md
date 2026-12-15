# Fase 4D — Profundización en Lean 4 de 55 Leyes Sustantivas Restantes, Triage 329 y Auditoría Z3

- **Huella `corpus/normas.jsonl`:** `2f1dd56f5159`
- **Huella `corpus/articulos/*.jsonl` (420 normas):** `513f8e116475`
- **Huella 55 leyes cubiertas en 4D:** `2cdae7aae570` (4.290 unidades)
- **Triage heurístico reproducible de las 329 leyes sin motor previo (`420 - 91`):** **Grupo A = 81**, **Grupo B = 128**, **Grupo C = 120** (suma = **329**; 2 exclusiones nominales documentadas)
- **Leyes sustantivas modeladas en Fase 4D:** **55** nuevas (**0 solape** con las 91 previas de A1–A6 → inventario acumulado de leyes con reglas ejecutables específicas: **91 + 55 = 146**)
- **Anclas de vigencia verificadas en kernel (ID, índice y estado `.vigente`):** **177** (con trazabilidad explícita artículo → función Lean en `lean/resultados/fase4d-leyes-restantes.json`)
- **Módulos y verificación formal Lean 4:** **8** módulos nuevos · **80** definiciones de dominio (68 funciones parametrizadas + 12 constantes normativas; **100 % ejercitadas en teoremas productivos, 0 huérfanas**) · **30** teoremas públicos nuevos (**129** en toda la Fase 4, 100 % auditados por `#print axioms`, **0 `sorry`**, **0 `native_decide`**, **0 axiomas custom**) · **19** pruebas sembradas negativas de condición aislada
- **Auditoría Z3 5.5.0:** **2** hallazgos reales nuevos certificados (`PL01`–`PL02`; candidato preliminar ex-PL03 de Violencia contra las Mujeres arts. 55–56 retirado a `D4D_16` por cumplimiento conjunto factible en ≤ 24 h) · **124 + 2 = 126** errores reales certificados acumulados · **18** propiedades limpias simbólicas parseadas en vivo (`LL01`–`LL18`) · **16** descartes verificados con ancla literal (`D4D_01`–`D4D_16`) · **0 falsos positivos** · **0 duplicados** (deduplicación **124/124** hallazgos previos y **161/161** descartados históricos)

---

## 1. Triage heurístico reproducible de las 329 leyes sin motor profundo en `A1`–`A6`

Clasificación heurística automática y reproducible (distinta de valoración jurídica sustantiva) basada en métricas de `ejecutable-a1..a6.json` y patrones de slug/título, con 2 exclusiones nominales documentadas.

- **Grupo A (81 leyes):** Leyes sustantivas con `ejecutables >= 10` o `reglas_directas >= 10` en `ejecutable-a1..a6.json`, excluidas del Grupo C.
- **Grupo B (128 leyes):** Leyes con `ejecutables < 10` y `reglas_directas < 10` fuera del Grupo C (baja densidad operativa / predominio L4).
- **Grupo C (120 leyes):** Heurística por coincidencia en `PAT_GRUPO_C_SLUG` o `PAT_GRUPO_C_TIT` y `ejecutables < 15`, registrando en `regla_coincidencia` el patrón exacto disparado.
- **Exclusiones nominales explícitas de Grupo C:**
  - `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos`: Ley orgánica de régimen especial sustantivo con 144 unidades vigentes, 71 artículos ejecutables y regímenes sancionatorios ambientales/migratorios/bioseguridad; contiene 'provincia' en el título pero no es creación territorial.
  - `ley-para-la-fijacion-de-limites-territoriales-internos`: Ley general procedimental nacional con 44 unidades vigentes y 14 artículos ejecutables que regula el CONALI y todos los procedimientos de resolución de límites internos; no es una ley de linderos de un cantón particular.

| Área | Nombre | Total | Previas A1–A6 | Restantes (329) | Grupo A | Grupo B | Grupo C | Modeladas 4D | Total acumulado |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `A1` | Tributario, Financiero y Monetario | 58 | 5 | 53 | 22 | 22 | 9 | 10 | 15 |
| `A2` | Laboral y Seguridad Social | 49 | 15 | 34 | 3 | 31 | 0 | 8 | 23 |
| `A3` | Societario, Mercantil y Civil | 37 | 16 | 21 | 6 | 14 | 1 | 8 | 24 |
| `A4` | Procesal, Penal y Administrativo | 44 | 14 | 30 | 18 | 12 | 0 | 10 | 24 |
| `A5` | Constitucional, Territorial y Derechos | 137 | 16 | 121 | 12 | 12 | 97 | 9 | 25 |
| `A6` | Sectorial Económico y Social | 95 | 25 | 70 | 20 | 37 | 13 | 10 | 35 |
| **Total** | **6 áreas disjuntas** | **420** | **91** | **329** | **81** | **128** | **120** | **55** | **146** |

---

## 2. Cobertura en Lean 4 de las 55 leyes sustantivas por área (anclas de vigencia y trazabilidad a funciones)

Nota de alcance: las anclas certifican en el kernel la existencia exacta (ID, índice y estado `.vigente`) de los artículos referenciados en `LeyesEc.Corpus`; la semántica normativa modelada reside en las funciones parametrizadas y constantes de dominio de cada módulo, todas ejercitadas en teoremas productivos.

| Área | Módulo Lean 4 | Leyes nuevas | Anclas `.vigente` | Funciones param. / Constantes | Teoremas públicos |
|---|---|---:|---:|---:|---:|
| `A1` | `LeyesEc.Fase4.LeyesRestantes.A1Restantes` | 10 | 37 | 19 / 1 | 5 |
| `A2` | `LeyesEc.Fase4.LeyesRestantes.A2Restantes` | 8 | 24 | 7 / 4 | 4 |
| `A3` | `LeyesEc.Fase4.LeyesRestantes.A3Restantes` | 8 | 21 | 12 / 0 | 3 |
| `A4` | `LeyesEc.Fase4.LeyesRestantes.A4Restantes` | 10 | 37 | 9 / 2 | 4 |
| `A5` | `LeyesEc.Fase4.LeyesRestantes.A5Restantes` | 9 | 32 | 11 / 1 | 4 |
| `A6` | `LeyesEc.Fase4.LeyesRestantes.A6Restantes` | 10 | 26 | 10 / 4 | 4 |
| **Base + Consolidación** | `Base4D` + `LeyesRestantes` | — | — | 11 aux | 6 |
| **Total Fase 4D** | **8 módulos nuevos** | **55** | **177** | **68 / 12** | **30** |

### Trazabilidad de las 55 leyes sustantivas (anclas `.vigente` → funciones Lean 4)

| Área | Slug de la ley | Anclas `.vigente` (ID/índice/estado) | Funciones/definiciones Lean 4 |
|---|---|---|---|
| `A1` | `codigo-organico-de-la-produccion-comercio-e-inversiones` | `art-50-3`, `art-50-26`, `art-50-27`, `art-143`, `art-191`, `art-194`, `art-229` | `copciTarifaIrZonaFranca`, `copciZonaFrancaRangoSbu`, `copciAbandonoDefinitivoDias`, `copciMultaAduanaSbu`, `copciAgenteAduanaSuspension` |
| `A1` | `ley-organica-de-la-contraloria-general-del-estado` | `art-26`, `art-46`, `art-56`, `art-71` | `locgeDentroPlazoPorActuacion`, `locgeMultaResponsabilidadAdminSbu` |
| `A1` | `ley-organica-que-regula-a-las-companias-que-financien-servicios-d` | `art-9`, `art-31`, `art-51`, `art-52`, `art-53`, `art-54`, `art-59` | `saludPrepagadaMultaSbu`, `saludPrepagadaPlazosClave` |
| `A1` | `ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social` | `art-4-1`, `art-6`, `art-8` | `biessExigeAumentoCapital`, `biessPlazosYDirectorio` |
| `A1` | `ley-del-registro-unico-de-contribuyentes` | `art-14`, `art-15`, `art-19` | `rucDentroPlazo30d` |
| `A1` | `ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete` | `art-159`, `art-187` | `lreteExencionEfectivoSbu`, `lreteTarifaActivosExterior` |
| `A1` | `ley-organica-de-eficiencia-economica-y-generacion-de-empleo` | `art-5`, `art-6` | `eficienciaEmpleoDeduccionPct` |
| `A1` | `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal` | `art-39`, `art-46`, `art-204`, `art-205` | `desarrolloCalidadFactorRebaja`, `desarrolloCalidadTopeMultaSbu` |
| `A1` | `ley-organica-de-simplificacion-y-progresividad-tributaria` | `art-28`, `art-30`, `art-35` | `simplificacionCreditoIvaVigente`, `simplificacionIceBebidaAdValorem10` |
| `A1` | `ley-de-control-tributario-y-financiero` | `art-56`, `art-62` | `controlTributarioRetencionArt56` |
| `A2` | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj` | `art-35`, `art-68`, `art-69` | `justiciaLaboralPensionMinimaPct` |
| `A2` | `ley-organica-del-servicio-exterior` | `art-101`, `art-140`, `art-142` | `servicioExteriorRetiroPorEdad` |
| `A2` | `ley-organica-de-carrera-sanitaria` | `art-17`, `art-18`, `art-35` | `carreraSanitariaJornadaValida` |
| `A2` | `ley-de-defensa-y-desarrollo-del-trabajador-autonomo-y-del-comerci` | `art-14`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda` | `trabajadorAutonomoPlazoGadMeses`, `trabajadorAutonomoPlazoProgramaEstatalMeses`, `trabajadorAutonomoSancionRemisionLosep` |
| `A2` | `ley-de-extension-del-seguro-social-campesino` | `art-3`, `art-4`, `art-6` | `seguroCampesinoAportesMinimosVejez`, `seguroCampesinoSumaProrrateoPb` |
| `A2` | `ley-para-el-pago-mensual-del-fondo-de-reserva-y-regimen-solidario` | `art-2`, `disposicion-transitoria-primera`, `disposicion-transitoria-tercera` | `cesantiaRequisitosCumplidos` |
| `A2` | `ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral` | `art-2`, `art-3`, `art-11` | `discriminacionEdadMultaEnBanda` |
| `A2` | `ley-de-escalafon-y-sueldos-de-los-ingenieros-civiles-del-ecuador` | `art-8`, `art-11`, `art-15` | `escalafonIngCivilesConInvestigacion` |
| `A3` | `ley-organica-de-emprendimiento-e-innovacion` | `art-43`, `art-55` | `emprendimientoAcuerdoValido`, `emprendimientoPlazoFondosHabiles` |
| `A3` | `ley-organica-de-empresas-publicas` | `art-7`, `art-10`, `art-23` | `loepRetiroVoluntarioMaxSbu` |
| `A3` | `ley-organica-de-vivienda-de-interes-social` | `art-52`, `art-60` | `visMultaDemoraPorcentaje`, `visFaseSimplificadaDentroTermino` |
| `A3` | `ley-de-regimen-de-maquila` | `art-7`, `art-33`, `art-40` | `maquilaPlazoImportacion`, `maquilaTerminosReinicioArt40` |
| `A3` | `ley-de-registro` | `art-13`, `art-15` | `registroAnotacionVigente` |
| `A3` | `ley-de-camaras-de-comercio` | `art-12`, `art-26` | `camaraComercioPierdeAfiliacion` |
| `A3` | `ley-de-ventas-por-sorteo` | `art-4`, `art-10`, `art-11` | `ventasSorteoLimitesCumplidos` |
| `A3` | `ley-de-facilitacion-de-las-exportaciones-y-del-transporte-acuatic` | `art-15`, `art-21`, `art-22`, `art-23` | `facilitacionExportacionesHidrocarburos`, `facilitacionExportacionesSilencio72h` |
| `A4` | `ley-organica-de-la-defensoria-publica` | `art-25`, `art-26`, `art-27`, `art-28` | `esLagunaPunitivaPL01` |
| `A4` | `ley-organica-de-extincion-de-dominio` | `art-42`, `art-44`, `art-46`, `art-48`, `art-51`, `art-55`, `art-56`, `art-75` | `extincionDominioPlazo` |
| `A4` | `ley-organica-de-gestion-de-la-identidad-y-datos-civiles` | `art-19`, `art-89`, `art-90`, `art-102` | `digercicMultaDilacionSbu` |
| `A4` | `ley-notarial` | `art-20`, `art-44`, `art-45`, `art-46` | `notarialProhibidoEfectivo` |
| `A4` | `ley-del-sistema-nacional-de-registro-de-datos-publicos` | `art-12`, `art-19`, `disposicion-transitoria-sexta` | `sinardapPlazoDigitalizacionAnios` |
| `A4` | `ley-organica-de-la-procuraduria-general-del-estado` | `art-9`, `art-10` | `pgeTerminoDias` |
| `A4` | `ley-organica-para-el-fortalecimiento-de-la-ciberseguridad` | `art-6`, `disposicion-transitoria-primera`, `disposicion-transitoria-segunda` | `ciberseguridadRangoPublicoSbu` |
| `A4` | `ley-organica-para-la-gestion-del-riesgo-de-desastres` | `art-77`, `art-78`, `art-80` | `gestionRiesgosRangoPjSbu` |
| `A4` | `ley-organica-que-regula-el-uso-legitimo-de-la-fuerza` | `art-13`, `art-51`, `art-55` | `usoFuerzaPlazoRemisionHoras` |
| `A4` | `ley-de-defensa-contra-incendios` | `art-25`, `art-26`, `art-32` | `incendiosContribucionRbu`, `incendiosSumaRepartoPct` |
| `A5` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos` | `art-29`, `art-91`, `art-92`, `art-93`, `art-95`, `art-98`, `art-105`, `art-106`, `art-107`, `art-108`, `art-109`, `art-110` | `esAntinomiaDeonticaPL02`, `galapagosRangoAmbientalRbu`, `galapagosImpedimentoMigratorioMeses`, `galapagosTerminoProcesalDias` |
| `A5` | `ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo` | `art-103`, `art-104`, `art-108`, `art-109`, `art-114` | `lootugsRangoSotSbu` |
| `A5` | `ley-organica-del-consejo-de-participacion-ciudadana-y-control-social` | `art-24`, `art-39`, `art-56`, `art-59` | `cpccsComisionTotalIntegrantes` |
| `A5` | `ley-organica-de-la-defensoria-del-pueblo` | `art-17`, `art-18` | `defensoriaPuebloCumpleTrayectoria` |
| `A5` | `ley-organica-de-la-funcion-de-transparencia-y-control-social` | `art-8` | `ftcsQuorumMinimo` |
| `A5` | `ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres` | `art-51`, `art-55`, `art-56` | `violenciaMujeresCumpleAmbosPlazos` |
| `A5` | `ley-organica-de-desarrollo-fronterizo` | `art-6` | `desarrolloFronterizoPonderacionValida` |
| `A5` | `ley-organica-de-transparencia-social` | `art-14`, `disposicion-transitoria-quinta` | `transparenciaSocialExigeResponsable` |
| `A5` | `ley-para-la-fijacion-de-limites-territoriales-internos` | `art-15`, `art-16` | `limitesInternosApruebaInforme` |
| `A6` | `ley-organica-de-tierras-rurales-y-territorios-ancestrales` | `art-63`, `art-103` | `tierrasRuralesAdjudicableExtranjero`, `tierrasRuralesPlazoCorrectivoMeses` |
| `A6` | `ley-organica-del-regimen-de-la-soberania-alimentaria` | `art-6`, `art-16` | `soberaniaCamaroneraRegularizable` |
| `A6` | `ley-de-turismo` | `art-26`, `art-31`, `art-52` | `turismoMultaRangoUsd` |
| `A6` | `ley-organica-de-eficiencia-energetica` | `art-10`, `art-15` | `eficienciaPlaneeHorizonteYActualizacion`, `eficienciaCategoriaConsumidor` |
| `A6` | `ley-organica-de-competitividad-energetica` | `art-18`, `disposicion-general-segunda` | `competitividadUtilidadesTotalPct`, `competitividadMedidorUnicoErnc` |
| `A6` | `ley-organica-de-economia-circular-inclusiva` | `art-27`, `art-53` | `economiaCircularPlazoSubsanacionDias`, `economiaCircularMultaGravePct` |
| `A6` | `ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d` | `art-9`, `art-12`, `art-21`, `art-22` | `plasticosProhibicionVigentePorFase` |
| `A6` | `ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc` | `art-17`, `art-18`, `art-22` | `palmaAceiteraRangoSbu` |
| `A6` | `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen` | `art-24`, `art-25`, `art-26`, `art-27` | `desperdicioAlimentosMultaSbu` |
| `A6` | `ley-organica-de-alimentacion-escolar` | `art-21`, `art-24` | `alimentacionEscolarCumpleCuota35` |

---

## 3. Hallazgos nuevos certificados (`PL01`–`PL02` · 124 + 2 = 126 acumulados)

| ID | Área | Norma y artículos | Familia | Veredicto Z3 (base / mutaciones / invariancia) | Teorema Lean 4 |
|---|---|---|---|---|---|
| `PL01` | `A4` | `ley-organica-de-la-defensoria-publica` (`art-25`, `art-26`, `art-27`) | `laguna_punitiva_intraley` | base=`unsat` / con_sancion=`sat` / sin_legalidad=`sat` / inv=`unsat` | `f4d_PL01_defensoria_publica_laguna_punitiva_leves` |
| `PL02` | `A5` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos` (`art-92`, `art-108`, `art-109`) | `inversion_polaridad_deontica` | base=`unsat` / incumpl=`sat` / sin_obed=`sat` / inv=`unsat` | `f4d_PL02_galapagos_art92c_inversion_polaridad_cautelar` |

### PL01 — Ley Orgánica de la Defensoría Pública (`ley-organica-de-la-defensoria-publica`)

- **Resumen:** Laguna sancionadora intraley acreditada: el art. 25 dispone que el incumplimiento de los consultorios jurídicos gratuitos «será sancionado por faltas leves y graves» y el art. 26 tipifica 5 infracciones leves (literales a–e), pero ninguna unidad vigente de esta ley (0/38, incluyendo remisiones a art. 26 o artículo anterior) fija consecuencia punitiva para las infracciones leves (solo el art. 27 sanciona las 4 graves con suspensión de hasta 30 días y revocatoria por reincidencia).
- **Parámetros literales extraídos en vivo:** `{"mandato_sancionar_leves_art25": true, "conductas_leves_art26": ["a", "b", "c", "d", "e"], "sanciones_leves_directas": 0, "referencias_art26_con_pena": 0, "unidades_con_pena_en_ley": [{"articulo_id": "art-27", "menciona_leves": false, "menciona_art26": false}, {"articulo_id": "art-28", "menciona_leves": false, "menciona_art26": false}], "unidades_vigentes_escaneadas": 38, "sancion_graves_susp_max_dias_art27": 30}`
- **Hipótesis normativas explícitas:**
  - Principio constitucional de legalidad y tipicidad sancionadora (Art. 76 num. 3 CRE y Art. 29 COA): no cabe imponer sanción administrativa sin consecuencia punitiva previamente establecida en ley.
  - Alcance intraley: el escaneo acredita ausencia total de sanción para faltas leves dentro del texto vigente de la Ley Orgánica de la Defensoría Pública (sin perjuicio de una eventual reforma legal posterior).
- **Citas literales verbatim (`corpus/articulos/`):**
  - `art-25`: «El incumplimiento de las disposiciones previstas en esta Ley por parte de los consultorios jurídicos gratuitos que integran la Red Complementaria a la Defensa Jurídica Pública será sancionado por faltas leves y graves.»
  - `art-26`: «Se considerarán infracciones leves cometidas por los consultorios jurídicos de las universidades y de otras organizaciones que integran la Red Complementaria a la Defensa Jurídica Pública, las siguientes:»
  - `art-27`: «Constituyen infracciones graves cometidas por los consultorios jurídicos de las universidades y de otras organizaciones que integran la Red Complementaria a la Defensa Jurídica Pública y serán sancionadas con suspensión del funcionamiento del consultorio jurídico hasta por el plazo de treinta (30) días, las siguientes:»

### PL02 — Ley Orgánica de Régimen Especial de la Provincia de Galápagos (`ley-organica-de-regimen-especial-de-la-provincia-de-galapagos`)

- **Resumen:** Inversión literal de polaridad en el tipo sancionador: el art. 92 literal c) tipifica como infracción administrativa ambiental grave (multa de 6 a 15 RBU Galápagos y, en los casos que sea aplicable, suspensión de 1 a 180 días, decomiso y remediación) «El cumplimiento de las medidas cautelares previstas en la presente Ley» (en lugar de su incumplimiento). Cuando la autoridad adopta válidamente una medida cautelar facultativa (arts. 108–109) obligatoria para el destinatario, acatarla satisface literalmente el tipo sancionador (incompatibilidad deóntica condicionada a medida vigente y obligatoria).
- **Parámetros literales extraídos en vivo:** `{"medida_cautelar_facultativa_arts108_109": true, "polaridad_literal_art92_c": "cumplimiento", "multa_min_rbu_galapagos": 6, "multa_max_rbu_galapagos": 15, "suspension_accesoria_si_aplicable_dias": [1, 180]}`
- **Hipótesis normativas explícitas:**
  - Adopción válida y obligatoriedad: el art. 108 faculta («podrá adoptar») medidas cautelares (art. 109); una vez válidamente adoptada y notificada una medida cautelar, el destinatario queda jurídicamente obligado a acatarla (O(cumplir)).
  - Tipicidad estricta (Art. 76 num. 3 CRE): lectura literal del art. 92 lit. c) sin sustitución analógica in malam partem; las sanciones accesorias (suspensión, decomiso, remediación) rigen «en los casos que sea aplicable».
- **Citas literales verbatim (`corpus/articulos/`):**
  - `art-92`: «c) El cumplimiento de las medidas cautelares previstas en la presente Ley.»
  - `art-92`: «La comisión de estas infracciones será sancionada con multa de entre seis a quince remuneraciones básicas unificadas que se pagan en la provincia de Galápagos y, en los casos que sea aplicable, con la suspensión del permiso de operación de uno a ciento ochenta días;»
  - `art-108`: «La autoridad pública competente, una vez iniciado el procedimiento administrativo, podrá adoptar, de oficio o a petición de parte, las medidas cautelares que considere necesarias para impedir la provocación de daños o cesarlos, según sea el caso.»
  - `art-109`: «Son medidas cautelares administrativas, entre otras: la suspensión de actividades, la clausura temporal, el secuestro o la retención temporal de los bienes con los que se cometió la presunta infracción y la prohibición de enajenar bienes.»

---

## 4. Propiedades limpias simbólicas certificadas en Z3 5.5.0 (18 propiedades parseadas en vivo)

| ID | Área | Norma | Artículos | Descripción | Veredicto Z3 |
|---|---|---|---|---|---|
| `LL01_COPCI_art50_26_27_zonas_francas` | `A1` | `codigo-organico-de-la-produccion-comercio-e-inversiones` | `art-50-26`, `art-50-27` | Escala simbólica de Zonas Francas: ∀ sbu > 0, toda multa leve [10,50] SBU ≤ toda multa grave [50,200] SBU. | `unsat` |
| `LL02_LOCGE_art26_56_71_caducidades` | `A1` | `ley-organica-de-la-contraloria-general-del-estado` | `art-26`, `art-56`, `art-71` | Inclusión simbólica de plazos LOCGE: ∀ t ≥ 0, t ≤ 30 d ⇒ t ≤ 180 d < 7 años (2.555 d). | `unsat` |
| `LL03_SaludPrepagada_art51_54_escala` | `A1` | `ley-organica-que-regula-a-las-companias-que-financien-servicios-d` | `art-51`, `art-52`, `art-53`, `art-54` | Escala simbólica Salud Prepagada: ∀ sbu > 0, 0 < 20·sbu < 40·sbu < 60·sbu y 2·20·sbu < 2·40·sbu. | `unsat` |
| `LL04_JusticiaLaboral_art69_tabla_pensiones` | `A2` | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj` | `art-69` | Partición exacta simbólica de años ≥ 0 en 6 tramos disjuntos y exhaustivos (0 huecos, 0 solapes) con pensiones estrictamente crecientes 50 %→100 % SBU. | `unsat` |
| `LL05_CarreraSanitaria_art17_18_jornada` | `A2` | `ley-organica-de-carrera-sanitaria` | `art-17`, `art-18` | Consistencia simbólica sanitaria: jornada ordinaria 8×5 = 40 h/sem (descanso ≥ 30 min) y toda jornada especial válida (1..120 h/mes) < 160 h/mes. | `unsat` |
| `LL06_SeguroCampesino_art4_6_escala_y_aporte` | `A2` | `ley-de-extension-del-seguro-social-campesino` | `art-4`, `art-6` | Partición exacta simbólica de edad ≥ 65 en 6 escalones disjuntos/exhaustivos (65–70, 71, 72, 73, 74, 75+) con aportes decrecientes (10→5) y prorrateo exacto 0,30+0,35+0,35 = 1,00 %. | `unsat` |
| `LL07_LOEP_art23_tope_retiro` | `A3` | `ley-organica-de-empresas-publicas` | `art-23` | Función simbólica de retiro LOEP (min(7·a, 210)): acotada en [0, 210], monótona y con saturación exacta en 30 años. | `unsat` |
| `LL08_Vivienda_art60_multas_demora` | `A3` | `ley-organica-de-vivienda-de-interes-social` | `art-60` | Multas simbólicas VIS: ∀ valor > 0, 0 < 10 %·valor < 90 %·valor ≤ 100 %·valor. | `unsat` |
| `LL09_VentasSorteo_art11_tope_utilidad_gastos` | `A3` | `ley-de-ventas-por-sorteo` | `art-11` | Consistencia simbólica Ventas por Sorteo: ∀ valor > 0, utilidades ≤ 50 % y gastos ≤ 50 % implican suma ≤ valor del bien. | `unsat` |
| `LL10_Ciberseguridad_art6_escala_doble` | `A4` | `ley-organica-para-el-fortalecimiento-de-la-ciberseguridad` | `art-6` | Doble escala simbólica de ciberseguridad (20-S/T/U): continua y monótona ∀ sbu > 0, ∀ vol > 0. | `unsat` |
| `LL11_GestionRiesgos_art80_escala` | `A4` | `ley-organica-para-la-gestion-del-riesgo-de-desastres` | `art-80` | Escalas simbólicas PN/PJ Gestión de Riesgos: toda multa/suspensión leve ≤ toda multa/suspensión grave ∀ sbu > 0. | `unsat` |
| `LL12_DefensaIncendios_art32_escala_y_reparto` | `A4` | `ley-de-defensa-contra-incendios` | `art-32` | Escala simbólica bomberil estrictamente creciente (0,50<1,5<3<6 % RBU) y conservación exacta 30+10+50+10 = 100 % ∀ recaudación > 0. | `unsat` |
| `LL13_Galapagos_art91_93_escala_ambiental` | `A5` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos` | `art-91`, `art-92`, `art-93` | Partición entera simbólica exacta de [1,30] RBU en [1,5]/[6,15]/[16,30] y [1,365] d en [1,180]/[181,365] (0 huecos, 0 solapes). | `unsat` |
| `LL14_LOOTUGS_art109_114_multas` | `A5` | `ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo` | `art-109`, `art-114` | Escalas simbólicas SOT y GAD continuas y monótonas ∀ sbu > 0 (fronteras 20 y 50 SBU sin inversión). | `unsat` |
| `LL15_FTCS_art8_quorum_y_desempate` | `A5` | `ley-organica-de-la-funcion-de-transparencia-y-control-social` | `art-8` | Quórum mitad más uno (⌊n/2⌋ + 1 > n/2) y voto dirimente simbólico sobre (n, presentes, favor, contra, abstenciones); retirar voto dirimente produce empate SAT. | `unsat` |
| `LL16_TierrasRurales_art103_plazos_productividad` | `A6` | `ley-organica-de-tierras-rurales-y-territorios-ancestrales` | `art-103` | Invarianza simbólica art. 103 Tierras Rurales: ∀ m0 ≥ 0, (m0 + 12) + 6 = m0 + 18 meses. | `unsat` |
| `LL17_CompetitividadEnergetica_art18_utilidades` | `A6` | `ley-organica-de-competitividad-energetica` | `art-18` | Conservación simbólica de participación laboral art. 18: ∀ utilidades > 0, 3 %·u + 12 %·u = 15 %·u. | `unsat` |
| `LL18_PalmaAceitera_art18_escala_sanciones` | `A6` | `ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc` | `art-18` | Partición entera simbólica exacta de [1,9] SBU en [1,3]/[4,6]/[7,9] (0 huecos, 0 solapes). | `unsat` |

---

## 5. Candidatos evaluados y descartados (16 descartes con ancla literal · 0 falsos positivos)

| ID | Norma | Artículo | Categoría | Motivo exacto de descarte |
|---|---|---|---|---|
| `D4D_01` | `ley-organica-de-economia-circular-inclusiva` | `art-53` | `ya_certificado_bloque_previo` | Autorreferencia literal al art. 53 en el propio art. 53 num. 1 ya certificada en Bloque 1 (z3-tecnica-y-tablas.json); excluida por deduplicación. |
| `D4D_02` | `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen` | `art-26` | `ya_certificado_bloque_previo` | Autorreferencia al «literal b) del artículo 26» (en lugar del art. 25) ya certificada en Bloque 1 (z3-tecnica-y-tablas.json); excluida por deduplicación. |
| `D4D_03` | `ley-organica-reformatoria-discriminacion-por-edad-sistema-laboral` | `art-2` | `ya_certificado_bloque_previo` | Contradicción interna 1 % vs. piso ≥ 4 % del art. 42.3 del Código del Trabajo ya certificada en Paso 2B (z3-auditoria.json); excluida por deduplicación. |
| `D4D_04` | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj` | `art-68` | `ya_certificado_bloque_previo` | Discrepancia letras vs. cifras «sesenta (65) años» ya certificada en bloques previos; excluida por deduplicación. |
| `D4D_05` | `ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d` | `art-22` | `remision_sancionadora_valida` | El art. 21 tipifica infracciones leves, graves y muy graves sin monto propio, pero el art. 22 remite expresamente al régimen económico del COA (arts. 323–328). |
| `D4D_06` | `ley-organica-para-el-fortalecimiento-de-la-ciberseguridad` | `art-6` | `ambito_subjetivo_diferenciado` | El art. 20-A excluye personas naturales privadas mientras el art. 20-Q lit. a) distingue expresamente la responsabilidad de autoridades y servidores públicos (arts. 20-S/T/U). |
| `D4D_07` | `ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo` | `art-109` | `extremo_compartido_no_contradictorio` | Los rangos [1,20], [20,50] y [50,100] SBU (y [0,1,50], [50,100] en art. 114) comparten frontera en 20 y 50 SBU pero son no vacíos y monótonos (verificado en LL14). |
| `D4D_08` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos` | `art-106` | `bandas_solapadas_sin_vacio` | La clausura en bioseguridad (1–180 d grave en art. 106 vs. 90–365 d muy grave en art. 107) tiene intersección no vacía sin imposibilidad; art. 106.c y art. 107.f difieren en finalidad específica. |
| `D4D_09` | `codigo-organico-de-la-produccion-comercio-e-inversiones` | `art-190` | `literal_derogado_sin_texto` | El literal k) del art. 190 figura «Sin texto vigente», por lo que su omisión en la tabla sancionadora del art. 191 es consistente. |
| `D4D_10` | `ley-organica-para-la-gestion-del-riesgo-de-desastres` | `disposicion-transitoria-cuarta` | `variante_ortografica_mismo_valor` | «dos cientos cuarenta (240)» es separación ortográfica equivalente al mismo valor entero 240; no existe discrepancia numérica. |
| `D4D_11` | `ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador` | `disposicion-transitoria-primera` | `transitoria_temporal_agotada` | Disposición transitoria agotada respecto a la comparación octubre 2023–octubre 2024. |
| `D4D_12` | `ley-organica-de-extincion-de-dominio` | `art-56` | `lex_specialis_procesal` | El término de 5 días para casación en extinción de dominio responde a especialidad procesal frente a los 30 días generales del COGEP. |
| `D4D_13` | `ley-organica-de-la-contraloria-general-del-estado` | `art-71` | `relojes_procedimentales_distintos` | Los plazos de 30 d (aprobación art. 26), 180 d (informe art. 26 y resolución art. 56), 1 año (recursos art. 71), 3 años (declaración patrimonial elección popular art. 71) y 7 años (general art. 71) corresponden a actuaciones diferenciadas. |
| `D4D_14` | `ley-organica-de-gestion-de-la-identidad-y-datos-civiles` | `art-90` | `artefacto_consolidacion_sin_contradiccion` | Contiene marca textual de reforma en el inciso primero, pero la fórmula sancionatoria (1‰ SBU/día hasta 1 SBU, exención exterior) es consistente. |
| `D4D_15` | `ley-de-turismo` | `art-52` | `bandas_disjuntas_y_potestad_discrecional` | Las multas USD 100–200 y USD 1.000–5.000 regulan tipos distintos y la duplicación por reincidencia es facultativa («podrá duplicarse»). |
| `D4D_16` | `ley-organica-integral-para-prevenir-y-erradicar-la-violencia-contra-las-mujeres` | `art-56` | `divergencia_plazos_cumplibles_conjuntamente` | Candidato preliminar ex-PL03 retirado tras auditoría: art. 55 fija máximo de 24 horas (vulneración actual/consumada) y art. 56 fija máximo de 3 días (solicitud ante riesgo de vulneración). Incluso asumiendo concurrencia de ámbito, ambos límites máximos admiten cumplimiento conjunto no vacío (t ≤ 24 h cumple simultáneamente ambos artículos; verificado por contramodelo Z3 SAT). |
