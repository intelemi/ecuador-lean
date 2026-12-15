# Formalización lógica ejecutable en Lean 4 — Bloque 3A (Base 420/420 + Área 1 Tributario/Financiero)

- **Huella `corpus/normas.jsonl`:** `2f1dd56f5159` (420 normas vigentes respaldadas)
- **Huella artículos (420):** `37ee9ee329cc`
- **Motor formal:** Lean 4.36.0 puro (sin Mathlib, 0 `sorry`, 0 `native_decide`, 0 axiomas personalizados)
- **Módulos generados (`LeyesEc/Ejecutable/`):** 15 archivos Lean
- **Teoremas públicos nuevos (Bloque 3A):** 70 (acumulado global en `lean/LeyesEc/`: 3855)
- **Pruebas sembradas negativas de A1:** 13 (todas rechazadas por el kernel)
- **Anclas literales verificadas contra `corpus/articulos/`:** 117/117 (107 en artículos vigentes + 10 filas literales de `art-36` LRTI con estado `inconstitucional` documentado)

## 1. Partición exhaustiva 420/420 en 6 áreas temáticas

Verificada en el kernel (`LeyesEc.Ejecutable.Particion`) con correspondencia exacta 1-a-1 frente a `LeyesEc.Corpus.catalogoNormas` (`particion_total_420`, `particion_sin_duplicados`, `particion_correspondencia_corpus`, `particion_suma_420`).

| Área | Nombre | Normas | Unidades en corpus | Estado ejecutable |
|---|---|---:|---:|---|
| `A1_tributario_financiero` | Tributario. Financiero y Monetario | 58 | 4.431 | Completa (Bloque 3A) |
| `A2_laboral_seguridad_social` | Laboral y Seguridad Social | 49 | 2.772 | Particionada (próximos bloques) |
| `A3_societario_mercantil_civil` | Societario. Mercantil y Civil | 37 | 7.033 | Particionada (próximos bloques) |
| `A4_procesal_penal_administrativo` | Procesal. Penal y Administrativo | 44 | 5.619 | Particionada (próximos bloques) |
| `A5_constitucional_territorial_derechos` | Constitucional. Territorial y Derechos | 137 | 5.521 | Particionada (próximos bloques) |
| `A6_sectorial_economico_social` | Sectorial Económico y Social | 95 | 6.004 | Particionada (próximos bloques) |
| **Total** | **6 áreas disjuntas y exhaustivas** | **420** | **31.380** | **Base 420/420 + A1 completa** |

## 2. Motor común ejecutable (`LeyesEc/Ejecutable/Motor.lean`)

Núcleo decidible compartido para las 6 áreas con aritmética racional exacta (`CotaRacional` con numerador/denominador sin truncamiento de decimales pequeños como `0,005 %` o `0,001 %`), centavos USD `Int`, días calendario vs días hábiles estrictos, SBU/FB y evaluador determinista `evaluarNorma` sobre `ContextoCaso` con trazabilidad a `(slug, articulo_id)`.

- **Distinción entre regla autónoma y fragmento contextual:** toda regla cuantitativa extraída que comparte artículo con múltiples fragmentos del mismo tipo o carece de base monetaria/condición reconstruida se marca `evaluacionDirecta := false` y devuelve `.indeterminadoL4` en lugar de emitir veredictos parciales contradictorios; los artículos troncales se despachan a los motores profundos mediante `evaluarProfundoA1`.
- **Fidelidad fuerte al corpus (`modeloFielAlCorpus`):** cada una de las 58 normas de A1 se verifica en el kernel directamente contra `LeyesEc.Corpus.<slug>`, probando que la partición interna `(articulosEjecutables, articulosL4, articulosEstructurales)` coincide 1-a-1 en orden e identidad con todos los IDs vigentes del corpus y que cada artículo ejecutable tiene al menos una regla compilada (0 sustituciones, 0 omisiones).

## 3. Motores profundos de Área 1 (5 normas troncales)

Las tablas progresivas y de tarifas se parsean directamente desde `corpus/articulos/<slug>.jsonl` y se contrastan junto a las anclas literales y los artefactos en disco en cada ejecución de `--verificar`.

1. **LRTI (`LeyesEc.Ejecutable.A1.Lrti` — `ley-de-regimen-tributario-interno`)**:
   - Tabla progresiva de IR personas naturales de 10 tramos (`art-36` lit. a, fuente única `tablaIRPersonasNaturales`; se documenta que `art-36` porta marca `estado=inconstitucional` en el corpus por afectación parcial) con acotación `≤ 37 %`, crecimiento estricto de tasas y cuasi-monotonicidad exacta por redondeos al dólar (`≤ +54` centavos, testigo de 40 centavos en USD 14.930,00 vs USD 14.930,01).
   - Régimen RIMPE vigente (`art-97-6`, fuente única parseada del corpus: 5 filas Negocios Populares y 5 filas Emprendedores, evidenciando el salto de 2 centavos en USD 200.000).
   - Tarifa IR sociedades (`art-37` vigente): 25 % general; recargo +3 pp sobre la **base imponible completa** (total si `≥ 50 %`, proporcional si `< 50 %`) únicamente cuando se acredita incumplimiento de deber de informar o paraíso fiscal con beneficiario efectivo residente fiscal ecuatoriano; descuento de 10 pp por reinversión elegible por decreto (excluyendo hidrocarburos).
   - IVA (`art-65` y `art-55-innum-1` vigentes): 13 % legal, rango presidencial `[13 %, 15 %]` con dictamen favorable de Finanzas, 5 % materiales de construcción y 0 %.
   - Deducción adicional por contratación de mujeres (`art-10` num. 9.1 vigente): brecha `ET01` en el mes 9 consecutivo (`deduccionContratacionMujeresPB 9 = none`), validación de `porcNominaPB ≤ 100 %`, elegibilidad (nueva plaza con aporte IESS, sin acumulación num. 9, sin dependencia previa ni parentesco) y vigencia 12/24/36 meses.
   - Retenciones y multas (`arts. 45, 50 y 100` vigentes): tope SRI 10 %, interbancaria 1 %, entrega comprobante 5 días, multa 5 % por falta de entrega; multa por declaración tardía diferenciando IR vs IVA (`ivaCausado - creditoTributario`), 3 %/mes o fracción (tope 100 %) o 0,1 %/mes (tope 5 %) y aumento del 20 % si cobra el SRI.
2. **Código Tributario (`LeyesEc.Ejecutable.A1.CodigoTributario` — `codigo-tributario`)**:
   - Cómputo de plazos (`art-12` vigente): días siempre hábiles (propagado también al compilador general para normas tributarias), meses/años continuos y prórroga al primer día hábil siguiente.
   - Prescripción de cobro (`art-55` vigente): 5 años según origen del cómputo (exigibilidad, fecha en que debió declarar, determinación firme/ejecutoriada o cuota de facilidad), nunca de oficio.
   - Caducidad determinadora (`art-94` vigente): 4 años con declaración, 6 años sin declaración y 1 año en verificación de determinación activa/mixta.
   - Reclamo administrativo y suspensiones (`arts. 115 y 132` vigentes): 20 días hábiles, remisión 48 h, resolución 120 días hábiles (30 aduaneros), requerimiento máximo al día 60, suspensión única por aclaración con tope acumulado de 90 días desde la presentación y suspensión separada por determinación complementaria.
   - Recargo 20 % sobre principal neto tras pagos imputados al principal (`art-90`), interés de mora exacto en fracción `(num, den)` (`1,0x` / `1,3x` tasa activa BCE sin truncamiento, `art-21`), multas con piso exacto por techo entero `(sbu * 6 + 99) / 100` (`art-349` salvo sanción específica y `art-351-innum-1`).
3. **COMF (`LeyesEc.Ejecutable.A1.Comf` — `codigo-organico-monetario-y-financiero`)**:
   - Sectores del Sistema Financiero Nacional (`arts. 160–163` vigentes): distinción expresa de servicios auxiliares privados (`art. 162.3`) vs auxiliares SFPS (`art. 163.4`), cajas/bancos comunales, cajas de ahorro y mutualistas, con prueba de exhaustividad sobre todos los sectores.
   - Pago de siniestros de seguros (`Libro III art. 42` vigente): 30 días ordinario completo (testigo `CQ02`), pago inmediato con allanamiento, 10 días tras resolución SCVS y 10 días en pólizas especiales de fiel cumplimiento y buen uso de anticipo (LOSNCP).
   - Límites de crédito (`art-210` vigente): 10 % / 20 % patrimonio técnico (exigiendo garantía adecuada o bancaria solvente y respetando límites menores por riesgo), 200 % patrimonio del deudor con excepción de títulos Estado/BCE limitada estrictamente a este inciso (sin eximir el límite del patrimonio técnico), y abstención para otros segmentos SFPS.
   - Escala de sanciones (`arts. 260 y 264` vigentes) e integración en `evaluarProfundoA1`.
4. **COPLAFIP (`LeyesEc.Ejecutable.A1.Coplafip` — `codigo-organico-de-planificacion-y-finanzas-publicas`)**:
   - Regla de oro de egresos permanentes (`art-177-innum-2`) con excepciones tasadas (salud, educación o justicia debidamente calificadas).
   - Régimen cerrado de deuda consolidada (`art-177-innum-3` 40 % PIB y `DT 26ª`: 57 % hasta 2025, 45 % hasta 2030, año 2031 devuelto como `none` al no fijar techo puntual separado la DT 26ª, y 40 % desde 2032 en adelante), rechazando `PIB = 0`.
   - Freno preventivo (`art-177-innum-25`): activado por `> 95 %` del límite O por política de gestión de riesgos fiscales; solo tesorería ≤ 360 días sin incremento neto.
   - Límites GAD (`art-177-innum-4`): 200 % / 25 % general; ampliación potestativa 300 % / 40 % solo con destino agua potable/alcantarillado/desechos autorizado.
   - Modificaciones presupuestarias (`art-118`): tope **acumulado** del 5 % (salvo manejo de pasivos o estado de excepción), con financiamiento, respeto a reglas fiscales y límite de endeudamiento.
5. **Ley Orgánica para enfrentar el Conflicto Armado Interno (`LeyesEc.Ejecutable.A1.ConflictoArmado`)**:
   - CTS (`arts. 2–9` vigentes): filtrada por sujeto (excluye MYPES, bancos y cooperativas de ahorro y crédito), ejercicios 2024 y 2025, ingresos gravados 2022, fecha tope 31 de marzo, no deducible y sin facilidades; multa 3 %/mes o fracción.
   - Contribución temporal de bancos y cooperativas sobre utilidades 2023 (`arts. 10–16` vigentes): fecha tope 31 de mayo de 2024, no deducible, sin facilidades, y prueba de hueco exacto y único `ET02` en `500.000.000` centavos (USD 5.000.000,00) → `.indeterminadoET02`.
   - Reformas permanentes: IVA 13 % (rango `[13 %, 15 %]`), materiales de construcción 5 %, ISD tope 5 %, reglamento 30 días.

## 4. Nueva anomalía detectada al formalizar (`EA01`)

| ID | Norma y artículo | Descripción formalizada en Lean 4 | Testigo ejecutable |
|---|---|---|---|
| `EA01` | `codigo-organico-monetario-y-financiero` (`art-264`, vigente) | **Intervalo sancionatorio vacío (piso > techo):** el art. 264 fija techos de multa de 0,01 % (muy grave), 0,005 % (grave) y 0,001 % (leve) de los activos, pero exige un piso mínimo de 30 SBU para entidades públicas, privadas y SFPS segmento 1. Con `activos < 3.000.000 × SBU` (USD 1.380 millones con SBU = USD 460), la multa leve carece de valor legal posible (`comf_ea01_umbral_vacio_leve`). | Entidad con USD 100.000.000 en activos y SBU = USD 460: piso = USD 13.800 > techos de USD 10.000 (muy grave), USD 5.000 (grave) y USD 1.000 (leve) (`comf_ea01_testigo_100m_todos_niveles`). |

## 5. Cobertura 100 % de las 58 normas de Área 1 (`Normas01`–`Normas06`)

Balance verificado en el kernel (`a1_balance_unidades_global` y `a1_fidelidad_corpus_todas`): **4.431** unidades en corpus. **4.035** unidades vigentes = **1.585** ejecutables + **1.875** L4 + **575** estructurales (**2.596** reglas compiladas: **1.178** de evaluación directa y **1.418** contextuales/multicláusula que abstienen hacia motor profundo; 0 unidades vigentes perdidas).

| # | Slug | Título | Corpus | Vigentes | Ejecutables | L4 | Estructurales | Reglas (Dir/Ctx) |
|---:|---|---|---:|---:|---:|---:|---:|---:|
| 1 | `codigo-organico-de-la-produccion-comercio-e-inversiones` | Código Orgánico de la Producción, Comercio e Inversiones | 355 | 329 | 107 | 191 | 31 | 160 (81/79) |
| 2 | `codigo-organico-de-planificacion-y-finanzas-publicas` | Código Orgánico de Planificación y Finanzas Públicas | 301 | 297 | 106 | 163 | 28 | 139 (88/51) |
| 3 | `codigo-organico-monetario-y-financiero` | Código Orgánico Monetario y Financiero | 1116 | 1055 | 482 | 500 | 73 | 689 (372/317) |
| 4 | `codigo-tributario` | Código Orgánico Tributario | 392 | 305 | 104 | 198 | 3 | 138 (80/58) |
| 5 | `decreto-ley-de-urgencia-economica-de-creacion-del-impuesto-redimi` | Decreto-Ley de Urgencia Económica de Creación del Impuesto Redimible a las Botellas Plásticas No Retornables | 16 | 16 | 4 | 10 | 2 | 4 (4/0) |
| 6 | `ley-de-condonacion-de-tributos-intereses-de-mora-y-multas-por-ob` | Ley de Condonación de Tributos, Intereses de Mora y Multas por Ob | 9 | 9 | 3 | 5 | 1 | 8 (1/7) |
| 7 | `ley-de-condonacion-del-pago-de-los-intereses-normales-y-de-mora-d` | Ley de Condonación del Pago de los Intereses Normales y de Mora D | 2 | 2 | 0 | 2 | 0 | 0 (0/0) |
| 8 | `ley-de-control-tributario-y-financiero` | Ley de Control Tributario y Financiero | 92 | 92 | 24 | 47 | 21 | 46 (18/28) |
| 9 | `ley-de-creacion-de-fondos-de-desarrollo-gremial-agropecuario` | Ley de Creación de Fondos de Desarrollo Gremial Agropecuario | 11 | 11 | 4 | 6 | 1 | 5 (2/3) |
| 10 | `ley-de-creacion-de-fondos-para-el-desarrollo-de-la-infancia` | Ley de Creación de Fondos para el Desarrollo de la Infancia | 10 | 9 | 1 | 7 | 1 | 2 (0/2) |
| 11 | `ley-de-creacion-del-fondo-nacional-de-modernizacion-y-ampliacion` | Ley de Creación del Fondo Nacional de Modernización y Ampliación de los Ferrocarriles Ecuatorianos | 6 | 6 | 5 | 1 | 0 | 5 (5/0) |
| 12 | `ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion` | Ley de Creación del Fondo Nacional para la Nutrición y Protección de la Población Infantil Ecuatoriana | 6 | 6 | 1 | 4 | 1 | 1 (1/0) |
| 13 | `ley-de-creacion-del-impuesto-para-la-vivienda-rural-de-interes-so` | Ley de Creación del Impuesto para la Vivienda Rural de Interés Social | 5 | 5 | 3 | 1 | 1 | 11 (0/11) |
| 14 | `ley-de-creacion-del-servicio-de-rentas-internas` | Ley de Creación del Servicio de Rentas Internas | 31 | 28 | 9 | 12 | 7 | 10 (8/2) |
| 15 | `ley-de-derechos-consulares` | Ley de Derechos Consulares | 14 | 14 | 3 | 9 | 2 | 3 (3/0) |
| 16 | `ley-de-fortalecimiento-y-sostenibilidad-crediticia` | Ley de Fortalecimiento y Sostenibilidad Crediticia | 9 | 9 | 1 | 3 | 5 | 2 (0/2) |
| 17 | `ley-de-incentivos-tributarios-por-la-conservacion-de-las-areas-hi` | Ley de Incentivos Tributarios por la Conservación de las Áreas Históricas de Quito | 5 | 5 | 3 | 1 | 1 | 5 (1/4) |
| 18 | `ley-de-incremento-de-rentas-para-la-junta-de-recursos-hidraulicos` | Ley de Incremento de Rentas para la Junta de Recursos Hidráulicos de los Cantones Jipijapa, Paján y Puerto López | 2 | 2 | 1 | 0 | 1 | 2 (0/2) |
| 19 | `ley-de-reforma-tributaria` | Ley de Reforma Tributaria | 28 | 25 | 11 | 9 | 5 | 15 (8/7) |
| 20 | `ley-de-regimen-tributario-interno` | Ley de Régimen Tributario Interno | 252 | 210 | 112 | 90 | 8 | 355 (65/290) |
| 21 | `ley-de-regulacion-del-costo-maximo-efectivo-del-credito` | Ley de Regulación del Costo Máximo Efectivo del Crédito | 24 | 24 | 10 | 5 | 9 | 10 (10/0) |
| 22 | `ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social` | Ley del Banco del Instituto Ecuatoriano de Seguridad Social | 70 | 68 | 16 | 26 | 26 | 21 (12/9) |
| 23 | `ley-del-registro-unico-de-contribuyentes` | Ley del Registro Único de Contribuyentes | 25 | 24 | 13 | 10 | 1 | 14 (12/2) |
| 24 | `ley-especial-el-estado-ecuatoriano-asume-deudas-internas-y-extern` | Ley Especial mediante la cual el Estado Ecuatoriano asume las deudas internas y externas de la Empresa Cantonal de Agua Potable y Alcantarillado de Guayaquil -ECAPAG- y que regula las indemnizaciones que recibirán los trabajadores que no continúen sus relaciones laborales con la empresa | 5 | 5 | 0 | 5 | 0 | 0 (0/0) |
| 25 | `ley-especial-en-favor-de-los-damnificados-por-el-fenomeno-del-nin` | Ley Especial en Favor de los Damnificados por el Fenómeno del Niño | 4 | 4 | 1 | 2 | 1 | 1 (1/0) |
| 26 | `ley-especial-que-asigna-recursos-adicionales-al-fondo-de-desarrol` | Ley Especial que asigna recursos adicionales al Fondo de Desarrollo para la Infancia | 4 | 4 | 2 | 0 | 2 | 2 (2/0) |
| 27 | `ley-especial-que-reincorpora-al-personal-de-la-ex-policia-militar` | Ley Especial que reincorpora al personal de la ex-Policía Militar Aduanera al Servicio de Vigilancia Aduanera | 2 | 2 | 1 | 1 | 0 | 1 (1/0) |
| 28 | `ley-no-69-17` | Ley del Impuesto Adicional del Uno por Mil sobre los Predios Urbanos para el Fondo Nacional de Medicina Rural y para Construcción y Equipamiento de Hospitales (Ley No. 69-17) | 4 | 4 | 2 | 1 | 1 | 5 (1/4) |
| 29 | `ley-organica-de-educacion-financiera` | Ley Orgánica de Educación Financiera | 18 | 18 | 7 | 7 | 4 | 7 (7/0) |
| 30 | `ley-organica-de-eficiencia-economica-y-generacion-de-empleo` | Ley Orgánica de Eficiencia Económica y Generación de Empleo | 185 | 185 | 74 | 76 | 35 | 94 (65/29) |
| 31 | `ley-organica-de-incentivos-a-la-produccion-y-prevencion-del-fraud` | Ley Orgánica de Incentivos a la Producción y Prevención del Fraude Fiscal | 58 | 57 | 10 | 27 | 20 | 12 (9/3) |
| 32 | `ley-organica-de-incentivos-para-asociaciones-publico-privadas-y-la-inversion-extranjera` | Ley Orgánica de Incentivos para Asociaciones Público-Privadas y la Inversión Extranjera | 47 | 26 | 5 | 7 | 14 | 9 (3/6) |
| 33 | `ley-organica-de-la-contraloria-general-del-estado` | Ley Orgánica de la Contraloría General del Estado | 117 | 115 | 33 | 75 | 7 | 46 (24/22) |
| 34 | `ley-organica-de-redistribucion-de-los-ingresos-para-el-gasto-soci` | Ley Orgánica de Redistribución de los Ingresos para el Gasto Social | 11 | 11 | 4 | 4 | 3 | 4 (4/0) |
| 35 | `ley-organica-de-remision-de-intereses-multas-y-recargos` | Ley Orgánica de Remisión de Intereses, Multas y Recargos | 18 | 18 | 8 | 7 | 3 | 21 (4/17) |
| 36 | `ley-organica-de-simplificacion-y-progresividad-tributaria` | Ley Orgánica de Simplificación y Progresividad Tributaria | 88 | 88 | 40 | 29 | 19 | 65 (32/33) |
| 37 | `ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2` | Ley Orgánica de Solidaridad y de Corresponsabilidad Ciudadana para la Reconstrucción y Reactivación de las Zonas Afectadas por el Terremoto de 16 de Abril de 2016 | 57 | 56 | 26 | 20 | 10 | 58 (12/46) |
| 38 | `ley-organica-para-el-ahorro-y-la-monetizacion-de-recursos-economi` | Ley Orgánica para el Ahorro y la Monetización de Recursos Económicos para el Financiamiento de la Lucha contra la Corrupción | 17 | 17 | 3 | 4 | 10 | 7 (2/5) |
| 39 | `ley-organica-para-el-alivio-financiero-y-el-fortalecimiento-economico-de-las-generaciones-en-el-ecuador` | Ley Orgánica para el Alivio Financiero y el Fortalecimiento Económico de las Generaciones en el Ecuador | 39 | 39 | 18 | 7 | 14 | 55 (8/47) |
| 40 | `ley-organica-para-el-cierre-de-la-crisis-bancaria-de-1999` | Ley Orgánica para el Cierre de la Crisis Bancaria de 1999 | 54 | 54 | 28 | 20 | 6 | 58 (19/39) |
| 41 | `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal` | Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19 | 233 | 207 | 48 | 92 | 67 | 59 (43/16) |
| 42 | `ley-organica-para-el-desarrollo-regulacion-y-control-de-los-servicios-financieros-tecnologicos-ley-fintech` | Ley Orgánica para el Desarrollo, Regulación y Control de los Servicios Financieros Tecnológicos, Ley Fintech | 24 | 24 | 9 | 9 | 6 | 9 (9/0) |
| 43 | `ley-organica-para-el-equilibrio-de-las-finanzas-publicas` | Ley Orgánica para el Equilibrio de las Finanzas Públicas | 23 | 22 | 14 | 0 | 8 | 23 (9/14) |
| 44 | `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones` | Ley Orgánica para el Fomento Productivo, Atracción de Inversiones, Generación de Empleo, y Estabilidad y Equilibrio Fiscal | 105 | 94 | 44 | 27 | 23 | 90 (28/62) |
| 45 | `ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi` | Ley Orgánica para enfrentar el Conflicto Armado Interno, la Crisis Social y Económica | 22 | 22 | 8 | 10 | 4 | 18 (5/13) |
| 46 | `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento` | Ley Orgánica para la Reactivación de la Economía, Fortalecimiento de la Dolarización y Modernización de la Gestión Financiera | 47 | 46 | 31 | 9 | 6 | 44 (25/19) |
| 47 | `ley-organica-para-la-reactivacion-economica-de-las-provincias-de` | Ley Orgánica para la Reactivación Económica de las Provincias de Esmeraldas y Manabí | 18 | 18 | 5 | 11 | 2 | 5 (5/0) |
| 48 | `ley-organica-para-la-reestructuracion-de-las-deudas-de-la-banca-p` | Ley Orgánica para la Reestructuración de las Deudas de la Banca Pública, Banca Cerrada y Gestión del Sistema Financiero Nacional y Régimen de Valores | 37 | 37 | 21 | 9 | 7 | 37 (15/22) |
| 49 | `ley-organica-para-la-regulacion-de-los-creditos-para-vivienda-y-vehiculos` | Ley Orgánica para la Regulación de los Créditos para Vivienda y Vehículos | 15 | 15 | 1 | 9 | 5 | 2 (0/2) |
| 50 | `ley-organica-que-regula-a-las-companias-que-financien-servicios-d` | Ley Orgánica que Regula a las Compañías que Financien Servicios de Atención Integral de Salud Prepagada y a las de Seguros que Oferten Cobertura de Seguros de Asistencia Médica | 81 | 81 | 38 | 38 | 5 | 60 (28/32) |
| 51 | `ley-para-la-reforma-de-las-finanzas-publicas` | Ley para la Reforma de las Finanzas Públicas | 85 | 71 | 23 | 21 | 27 | 46 (14/32) |
| 52 | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | Ley para la Transformación Económica del Ecuador (Trole I) | 148 | 67 | 27 | 24 | 16 | 46 (17/29) |
| 53 | `ley-que-crea-el-fondo-de-ayuda-emergente-para-la-rehabilitacion-s` | Ley que Crea el Fondo de Ayuda Emergente para la Rehabilitación Socio-Económica y Reconstrucción de la Provincia de Cotopaxi | 10 | 10 | 4 | 5 | 1 | 11 (0/11) |
| 54 | `ley-que-crea-el-fondo-de-desarrollo-de-las-provincias-de-la-regio` | Ley que crea el Fondo de Desarrollo de las Provincias de la Región Amazónica | 6 | 3 | 1 | 1 | 1 | 2 (0/2) |
| 55 | `ley-que-crea-el-fondo-permanente-de-desarrollo-universitario-y-po` | Ley que Crea el Fondo Permanente de Desarrollo Universitario y Politécnico (FOPEDEUPO) | 3 | 3 | 2 | 0 | 1 | 12 (1/11) |
| 56 | `ley-que-favorece-a-la-poblacion-y-sectores-turistico-artesanal` | Ley que favorece a la población y sectores turístico, artesanal, comercial, agrícola, avícola, pecuario y ganadero de las zonas de influencia del volcán Tungurahua | 6 | 6 | 3 | 1 | 2 | 4 (2/2) |
| 57 | `ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete` | Ley Reformatoria para la Equidad Tributaria en el Ecuador | 51 | 49 | 18 | 14 | 17 | 34 (10/24) |
| 58 | `ley-sustitutiva-a-la-ley-de-creacion-del-fondo-de-vialidad-para-l` | Ley Sustitutiva a la Ley de Creación del Fondo de Vialidad para la Provincia de Loja, FONDVIAL | 8 | 6 | 3 | 3 | 0 | 4 (2/2) |
