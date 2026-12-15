# Formalización lógica ejecutable en Lean 4 — Bloque 3F (Área 6: Sectorial Económico y Social + Cierre Maestro 420/420)

- **Huella `corpus/normas.jsonl`:** `2f1dd56f5159` (420 normas vigentes respaldadas)
- **Huella artículos (420):** `37ee9ee329cc`
- **Motor formal:** Lean 4.36.0 puro (sin Mathlib, 0 `sorry`, 0 `native_decide`, 0 axiomas personalizados) + Z3 5.5.0
- **Módulos generados de Área 6 (`LeyesEc/Ejecutable/A6/` + `A6.lean`):** 12 archivos Lean (5 motores profundos + 6 shards `Normas01`–`Normas06` + raíz `A6.lean`)
- **Teoremas públicos nuevos:** 29 en Área 6 + 6 teoremas de cierre global 420/420 en `LeyesEc/Ejecutable.lean` (acumulado global en `lean/LeyesEc/`: 4065)
- **Pruebas sembradas negativas nuevas:** 25 de Área 6 + 3 de cierre global 420/420 (todas rechazadas por el kernel)
- **Anclas literales verificadas contra `corpus/articulos/`:** 106/106 (105 en artículos `vigente` + 1 en `LOES art-60` con estado `modulado` documentado)
- **Cacería Z3 Área 6 (`lean/resultados/z3-a6-anomalias.json`):** 3 anomalías reales certificadas (`EA15`–`EA17`), 3 mutaciones + contramutaciones Z3, 6 escalas/repartos limpios verificados con mutación y restauración completa por componente, 20 candidatos descartados (0 falsos positivos) y no duplicación verificada sobre los 94/94 IDs históricos previos.

## 1. Cinco motores ejecutables profundos de Área 6 (distinguiendo calculadoras, tablas parseadas y anclas literales)

- **Extracción numérica por parseo regex directo desde `corpus/articulos/` (verificando `estado=vigente`):** COA arts. 324–326 (bases por Grupo A–D), LORHUAA art. 162 (3 tramos SBU), LOTEL arts. 121–122 (porcentajes y supletoria SBU), Puerto Bolívar arts. 1–2 (repartos %), Salud Mental arts. 70/72/74 (multas y suspensiones) y Navegación art. 129 (5 sanciones tasadas).
- **Constantes y reglas verificadas contra ancla literal:** Minería arts. 34/57/93/133-innum-3/134/138-innum-1, Hidrocarburos art. 78-innum-3, LOSPEE arts. 66–68, LOS arts. 239/241–254, Donación arts. 76–80/82/84, Tabaco arts. 32–36, Ley de la Leche arts. 43/45–47, LOEI arts. 62/192/207–213, LOES arts. 60/62/63/64-1/77/80, Cultura arts. 170/171/173, Deporte arts. 77/80/81, LOC arts. 97/106, Servicios Postales arts. 42/45–47, Transformación Digital arts. 20-s/t/u y 29, Infraestructura Vial arts. 49/51–53, Acuicultura y Pesca arts. 207/215/216/229, Aviación Civil arts. 161–171, Sanidad Agropecuaria arts. 76–78 y Agrobiodiversidad art. 60.

1. **Ambiente, Recursos Hídricos, Minería, Hidrocarburos y Energía Eléctrica (`LeyesEc.Ejecutable.A6.AmbienteRecursosEnergia`)**:
   - **COA** (`arts. 323–328, 331`): calculadora de grupo económico A–D con abstención `.fronteraAmbiguaET06` en 1, 5 y 10 FB, cálculo exacto en fracción racional sin truncar (±50 % atenuante/agravante, -10 % pronto pago ≤ 15 d, abstención en concurrencia) y verificador de reincidencia en 3 años calendario exactos (`esReincidenciaCOA3Anios`).
   - **LORHUAA** (`arts. 160–162`): tabla `[1,10]∪[11,50]∪[51,150]` SBU verificada como partición entera exacta, absorción por la más grave (`absorcionConcurrenciaLORHUAA`) y recargo máximo de remediación 20 % (`montoMaximoRepeticionRemediacionLORHUAA`).
   - **Ley de Minería** (`arts. 34, 57, 93, 133-innum-3, 134, 138-innum-1`): patentes diferenciadas por etapa y régimen (`0 %` artesanal, `2 %` pequeña minería simultánea, `2,5 % / 5 % / 10 %`), regalías por régimen (`0 %` artesanal, `3 %` fija pequeña minería, `[3 %, 8 %]` general), rango de minería ilegal `[200, 500]` RBU y clasificación de producción metálica subterránea.
   - **Ley de Hidrocarburos** (`art-78-innum-3`, incl. revocatoria definitiva en 3.ª infracción) y **LOSPEE** (`arts. 66–68`, con modo explícito `conjuntivaArt66y68` `{2}` / `[2,4]` SBU y `especialidadArt68` techo `≤ 2` / `≤ 4` SBU consistente con `DESCARTE_A6_01`).
2. **Salud y Alimentación (`LeyesEc.Ejecutable.A6.SaludAlimentacion`)**:
   - **LOS** (`arts. 239, 241–254`), **Salud Mental** (`arts. 70, 72, 74`: multas y suspensiones `[1,30]∪[31,90]∪[91,180]` días + modalidades combinadas/clausura definitiva), **Donación y Trasplante** (`arts. 76–80, 82, 84`: tipificación cerrada de máximos en RBU), **Tabaco** (`arts. 32–36`: 4 niveles de reincidencia, clausura temporal 1–8 d / 15 d y exención de clausura para instituciones de salud, educativas y sector público) y **Ley Orgánica de la Leche** (`arts. 43, 45–47`, con `art-46.2`, reincidencia al doble de última resolución, abstención en empate de igual clase y certificación en kernel de **`EA17`**).
3. **Educación, Cultura y Deporte (`LeyesEc.Ejecutable.A6.EducacionCulturaDeporte`)**:
   - **LOEI** (`arts. 62, 192, 207–213`): evaluador de jornada docente exacta (`40 h` / `≤ 8 h` ordinaria, horas extra `> 8 h` y abstención L4 en modalidades especiales), evaluador estudiantil con competencia de Junta, excepción lit. f, reincidencia y certificación en kernel de **`EA15`** (hueco de correspondencia directa para lit. d en `art-212`), y evaluador disciplinario docente con sumario previo, reincidencia 30 d, ámbito institucional completo y certificación de **`EA16`** (remisión desfasada `art-210.a → art-209` + solapamiento textual `art-207.c` vs. `art-209.b`).
   - **LOES** (`arts. 60 [modulado], 62, 63, 64-1, 77, 80`: cogobierno con denominadores diferenciados excluyendo rector y vicerrectores en art. 60, y criterios parciales `80.a`/`80.h` de gratuidad), **Cultura** (`arts. 170–173`) y **Deporte** (`arts. 77, 80–81`).
4. **Telecomunicaciones, Comunicación, Servicios Postales y Transformación Digital (`LeyesEc.Ejecutable.A6.TelecomComunicacionPostal`)**:
   - **LOTEL** (`arts. 121–122`): revocatoria del título habilitante para `cuartaDirecta` (siempre `.incumple`, nunca `.cumple`), preservación completa de `[lo, hi]` sobre `montoRefCtv` y fracción exacta sin truncamiento para el 5 % supletorio de art. 122 inc. final.
   - **LOC** (`arts. 97, 106`: reserva progresiva `com ≤ 34 %`, `pub ≤ 10 %`, `pub+priv ≥ 66 %`, `suma = 100 %`; cuotas de pantalla con bases separadas horario apto vs. programación total sin publicidad/televenta), **Servicios Postales** (`arts. 42, 45–47`) y **Transformación Digital** (`arts. 20-s/t/u, 29`).
5. **Sectores Productivos, Acuicultura, Transporte e Infraestructura Vial (`LeyesEc.Ejecutable.A6.SectoresProductivosTransporte`)**:
   - **Infraestructura Vial** (`arts. 49, 51–53`): exige perjuicio/daño a la infraestructura (`art-49`), remisión al Reglamento General (abstención L4) y techo «hasta 1 SBU» (`0 < m ≤ sbu`), reflejando el retiro del candidato a `DESCARTE_A6_20`.
   - **Acuicultura y Pesca** (`arts. 207, 215, 216, 229`, exigiendo reconocimiento escrito Y acuerdo con propuesta de sanción para el 50 %), **Aviación Civil** (`arts. 161–171`), **Navegación** (`arts. 129, 131, 141`), **Sanidad Agropecuaria** (`arts. 76–78`), **Agrobiodiversidad** (`art. 60`) y **Puerto Bolívar** (`arts. 1–2`).

## 2. Nuevas anomalías formales certificadas en Área 6 (`EA15`–`EA17`)

| ID | Norma(s) y artículos | Categoría | Veredicto Z3 + Lean 4 |
|---|---|---|---|
| `EA15` | `ley-organica-de-educacion-intercultural:art-211`, `ley-organica-de-educacion-intercultural:art-212` | `hueco_correspondencia_sancionatoria` | Hueco de correspondencia directa en LOEI art. 212: la falta estudiantil art. 211 lit. d no recibe sanción en el catálogo sancionatorio del art. 212 |
| `EA16` | `ley-organica-de-educacion-intercultural:art-207`, `ley-organica-de-educacion-intercultural:art-209`, `ley-organica-de-educacion-intercultural:art-210`, `ley-organica-de-educacion-intercultural:art-213` | `remision_relativa_rota_y_solapamiento_tipificador` | Remisión relativa desfasada en LOEI art. 210.a hacia art. 209 (muy graves) y solapamiento textual en retención deliberada de documentos académicos (art. 207.c vs. art. 209.b) |
| `EA17` | `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-43`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-45`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47` | `contradiccion_clasificacion_interna` | Contradicción normativa interna de clasificación en Ley de la Leche: art. 46 encabeza 'faltas graves' pero su numeral 3 tipifica expresamente 'infracción leve' (3 SBU) |

## 3. Escalas limpias verificadas y candidatos descartados (0 falsos positivos)

- **Escalas y repartos limpios verificados con Z3 + mutación y restauración completa por componente:** 6 (`ESCALA_A6_01`–`ESCALA_A6_06`).
- **Candidatos descartados y clasificados por método:** 20 (`DESCARTE_A6_01`–`DESCARTE_A6_20`, incluyendo el retiro de Infraestructura Vial arts. 51.f/52.f tras revisión independiente).

| ID | Norma | Artículos | Método | Motivo de descarte |
|---|---|---|---|---|
| `DESCARTE_A6_01` | `ley-organica-del-servicio-publico-de-energia-electrica` | `art-66, art-68` | `z3_sat` | Art. 66 fija rango general [2, 40] SBU y art. 68 fija «hasta 2 SBU» para consumidor final no reincidente (hasta 4 SBU en reincidencia): bajo lectura conjuntiva art. 66∧68 la intersección es {2 SBU} (SAT en Z3); bajo especialidad de art. 68 rige el techo <= 2 SBU sin piso inventado. |
| `DESCARTE_A6_02` | `ley-organica-de-educacion-superior` | `art-60, art-62` | `z3_sat` | Los porcentajes de cogobierno se calculan sobre denominadores diferenciados y no como partición de 100 %: art. 60 (modulado) fija 25–50 % excluyendo rector y vicerrectores del padrón académico; art. 62 fija 1–5 % sobre el total del personal académico con voto (SAT en Z3, ej. 100 académicos, 4 autoridades excluidas, 24 estudiantes = 25 % de 96, 3 servidores = 3 % de 100). |
| `DESCARTE_A6_03` | `ley-de-mineria` | `art-133-innum-3, art-134-innum-1, art-138-innum-1` | `z3_particion_entera_unsat` | Las 6 subcategorías de producción entre pequeña y mediana minería (300/301, 1000/1001 cielo abierto, 1500/1501 aluvial, 1000/1001 no metálicos, 800/801 terrazas, 500/501 cantera) son particiones enteras contiguas sin huecos ni solapes (UNSAT en Z3); minería artesanal es régimen habilitante diferenciado. |
| `DESCARTE_A6_04` | `ley-organica-de-comunicacion` | `art-97` | `z3_sat` | El 60 % de producción nacional se mide sobre el horario apto para todo público y el 10 % independiente (incluido dentro de la producción nacional) sobre la programación total diaria excluyendo publicidad/televenta: sistema de bases diferenciadas factible (SAT en Z3). |
| `DESCARTE_A6_05` | `ley-organica-para-la-transformacion-digital-y-audiovisual` | `art-20-s, art-20-t, art-20-u` | `z3_monotonia_debil_unsat` | Ambas escalas (1–10, 10–20, 20–40 SBU en sector público; 0,1–0,7 %, 0,7–1,0 %, 1,0–1,5 % volumen de negocio en privado/EP) son no decrecientes (monotonía débil con extremos compartidos 10/20 SBU y 0,7 %/1,0 %), sin huecos ni inversiones (UNSAT en Z3). |
| `DESCARTE_A6_06` | `ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos` | `art-129, art-131` | `z3_inclusion_rango_unsat` | Las 5 multas tasadas de tercera clase (10, 15, 20, 25, 100 SBU) caen todas dentro del rango [10, 100] SBU (UNSAT en Z3 para existencia fuera de rango) y art. 131 consagra absorción expresa por la más grave. |
| `DESCARTE_A6_07` | `ley-organica-de-telecomunicaciones` | `art-118, art-119` | `sujetos_disjuntos` | Incumplir disposiciones de compartición de infraestructura en art. 118 lit. b num. 27 (2.ª clase) aplica a poseedores de títulos habilitantes, mientras art. 119 lit. a num. 2 (3.ª clase) aplica a no poseedores. |
| `DESCARTE_A6_08` | `ley-organica-de-aviacion-civil` | `art-161, art-162, art-164, art-165, art-167, art-170` | `sujetos_disjuntos` | Conductas análogas (búsqueda y salvamento, registros, inspección) tipifican sujetos distintos: explotadores (arts. 161–163), comandante (164–166), tripulación (167–169) y personal técnico de tierra (170–172). |
| `DESCARTE_A6_09` | `ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca` | `art-207, art-215` | `ambitos_distintos` | Art. 207 (1–100 RBU) rige sanciones acuícolas y art. 215 (1–1500 SBU) rige sanciones pesqueras; ámbitos sectoriales separados. |
| `DESCARTE_A6_10` | `ley-organica-de-salud` | `art-241, art-243, art-246, art-249` | `subunidades_disjuntas` | Las citas repetidas a art. 74 (inc. 1 vs. inc. 2) y art. 202 (literales a, b, c, d) recaen sobre subunidades distintas; las remisiones a derogados ya están certificadas en DD24–DD30. |
| `DESCARTE_A6_11` | `ley-general-de-los-servicios-postales` | `art-42, art-43, art-47, art-48` | `consecuencias_distintas` | Art. 43 (1 año desde cometimiento) agrava la multa pecuniaria al máximo de la clase, mientras art. 47 (mismo año calendario) cancela el título habilitante por reincidencia muy grave: consecuencias jurídicas distintas. |
| `DESCARTE_A6_12` | `codigo-organico-del-ambiente` | `art-323, art-324, art-325, art-326, art-327, art-328` | `ya_certificado_historico` | La ambigüedad de fronteras 1, 5 y 10 FB del art. 323 ya fue certificada en Bloque 1 como ET06 (se integra en motor A6 con abstención, sin duplicar hallazgo); atenuantes/agravantes ±50 % y pronto pago -10 % son consistentes. |
| `DESCARTE_A6_13` | `ley-organica-para-la-regulacion-y-control-del-tabaco` | `art-32, art-33, art-34, art-35, art-36, disposicion-transitoria-tercera` | `ya_certificado_historico` | Arts. 32–36 diferencian regímenes por sujeto/conducta con escalamiento de multa a clausura temporal (1–8 d / 15 d) y exención expresa de clausura para instituciones de salud, educativas y sector público (sin contradicción lógica); la discrepancia letras/cifras de DT Tercera ya está certificada como D02. |
| `DESCARTE_A6_14` | `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen` | `art-26` | `ya_certificado_historico` | La autorreferencia circular en art. 26 («literal b) del artículo 26») ya fue certificada en Bloque 1 como RC03. |
| `DESCARTE_A6_15` | `ley-organica-de-comunicacion` | `art-106` | `escala_limpia_verificada` | Reparto progresivo del espectro radioeléctrico verificado limpio en Z3 (ESCALA_A6_03: comunitario <= 34 %, público <= 10 %, público+privado >= 66 %, cierre 100 %). |
| `DESCARTE_A6_16` | `ley-de-desarrollo-de-puerto-bolivar` | `art-1, art-2` | `escala_limpia_verificada` | Repartos de ingresos portuarios verificados exactos al 100 % en Z3 con mutación y restauración de los 3 repartos (ESCALA_A6_04). |
| `DESCARTE_A6_17` | `ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua` | `art-160, art-162` | `escala_limpia_verificada` | Escala [1,10], [11,50], [51,150] SBU verificada limpia en Z3 (ESCALA_A6_01) con regla de absorción expresa en art. 160. |
| `DESCARTE_A6_18` | `ley-organica-de-salud-mental` | `art-70, art-72, art-74` | `escala_limpia_verificada` | Tanto las multas no decrecientes [5,10], [10,20], [20,40] SBU como las suspensiones [1,30], [31,90], [91,180] días están verificadas limpias en Z3 con mutación y restauración (ESCALA_A6_05). |
| `DESCARTE_A6_19` | `ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra` | `art-52, art-53` | `lex_specialis` | Art. 53 lit. a (destruir elementos de orientación y seguridad de la circulación, 5–10 SBU) especializa expresamente a art. 52 lit. b (destruir obra o instalación general, 2–4 SBU). |
| `DESCARTE_A6_20` | `ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra` | `art-49, art-51, art-52` | `remision_reglamentaria_y_condicion_art49` | Retirado de anomalías certificadas tras revisión independiente: art. 49 condiciona las infracciones a acciones u omisiones que causen perjuicio o daño a la infraestructura vial, ambos literales 51.f y 52.f remiten expresamente al Reglamento General (fuera del corpus) y art. 51 fija techo «hasta un SBU» (cota superior, no multa fija de 1 SBU). |

## 4. Cobertura 100 % de las 95 normas de Área 6 (`Normas01`–`Normas06`)

Balance estructural verificado en el kernel (`a6_balance_unidades_global`. `a6_cobertura_100` y `a6_fidelidad_corpus_todas` — que certifican pertenencia 1-a-1 de slugs/IDs. orden canónico. clasificación y conservación exacta de unidades; la semántica sustantiva profunda reside en los 5 motores y se audita individualmente contra texto literal): **6.004** unidades en corpus. **5.872** unidades vigentes = **2.170** ejecutables + **3.080** L4 + **622** estructurales (**2.683** reglas compiladas: **1.255** directas y **1.428** contextuales; 0 unidades vigentes perdidas).

| # | Slug | Título | Corpus | Vigentes | Ejecutables | L4 | Estructurales | Reglas (Dir/Ctx) |
|---:|---|---|---:|---:|---:|---:|---:|---:|
| 1 | `codigo-organico-del-ambiente` | Código Orgánico del Ambiente | 402 | 399 | 155 | 215 | 29 | 170 (126/44) |
| 2 | `declarase-obligatoria-para-todo-el-pais-la-yodizacion-de-la-sal-p` | Declárase Obligatoria para Todo el País la Yodización de la Sal P | 5 | 5 | 1 | 3 | 1 | 1 (0/1) |
| 3 | `ley-constitutiva-de-la-direccion-de-industria-aeronautica-de-la-f` | Ley Constitutiva de la Dirección de Industria Aeronáutica de la F | 16 | 15 | 1 | 13 | 1 | 1 (0/1) |
| 4 | `ley-constitutiva-del-instituto-nacional-de-investigaciones-agrope` | Ley Constitutiva del Instituto Nacional de Investigaciones Agropecuarias | 17 | 15 | 3 | 10 | 2 | 3 (1/2) |
| 5 | `ley-de-aprovisionamiento-y-utilizacion-de-sangre-y-sus-derivados` | Ley de Aprovisionamiento y Utilización de Sangre y sus Derivados | 3 | 3 | 0 | 2 | 1 | 0 (0/0) |
| 6 | `ley-de-creacion-de-la-casa-de-montalvo` | Ley de Creación de la Casa de Montalvo | 14 | 14 | 3 | 10 | 1 | 3 (1/2) |
| 7 | `ley-de-creacion-de-la-universidad-bolivariana-del-ecuador` | Ley de Creación de la Universidad Bolivariana del Ecuador | 9 | 9 | 1 | 5 | 3 | 1 (1/0) |
| 8 | `ley-de-creacion-de-la-universidad-de-investigacion-de-tecnologia` | Ley de Creación de la Universidad de Investigación de Tecnología | 11 | 11 | 2 | 4 | 5 | 2 (1/1) |
| 9 | `ley-de-creacion-de-la-universidad-de-las-artes` | Ley de Creación de la Universidad de las Artes | 11 | 11 | 2 | 4 | 5 | 2 (1/1) |
| 10 | `ley-de-creacion-de-la-universidad-de-seguridad-ciudadana-y-cienci` | Ley de Creación de la Universidad de Seguridad Ciudadana y Cienci | 14 | 13 | 5 | 6 | 2 | 5 (3/2) |
| 11 | `ley-de-creacion-de-la-universidad-del-rio-udr` | Ley de Creación de la Universidad del Río-UDR | 8 | 8 | 0 | 4 | 4 | 0 (0/0) |
| 12 | `ley-de-creacion-de-la-universidad-estatal-amazonica` | Ley de Creación de la Universidad Estatal Amazónica | 6 | 6 | 1 | 4 | 1 | 1 (0/1) |
| 13 | `ley-de-creacion-de-la-universidad-intercultural-de-las-nacionalid` | Ley de Creación de la Universidad Intercultural de las Nacionalid | 15 | 13 | 5 | 5 | 3 | 5 (3/2) |
| 14 | `ley-de-creacion-de-la-universidad-nacional-de-educacion-unae` | Ley de Creación de la Universidad Nacional de Educación, UNAE | 12 | 12 | 3 | 4 | 5 | 3 (2/1) |
| 15 | `ley-de-creacion-de-la-universidad-publica-de-santo-domingo-de-los` | Ley de Creación de la Universidad Pública de Santo Domingo de los Tsáchilas | 15 | 15 | 3 | 9 | 3 | 4 (1/3) |
| 16 | `ley-de-creacion-de-la-universidad-regional-amazonica-ikiam` | Ley de Creación de la Universidad Regional Amazónica Ikiam | 11 | 11 | 2 | 4 | 5 | 2 (1/1) |
| 17 | `ley-de-creacion-del-comite-interinstitucional-de-lucha-antituberc` | Ley de Creación del Comité Interinstitucional de Lucha Antituberculosa | 5 | 5 | 0 | 3 | 2 | 0 (0/0) |
| 18 | `ley-de-creacion-del-instituto-ecuatoriano-forestal-y-de-areas-nat` | Ley de Creación del Instituto Ecuatoriano Forestal y de Áreas Naturales y de Vida Silvestre (INEFAN) | 21 | 21 | 2 | 15 | 4 | 2 (1/1) |
| 19 | `ley-de-derechos-y-amparo-al-paciente` | Ley de Derechos y Amparo al Paciente | 18 | 18 | 5 | 12 | 1 | 6 (4/2) |
| 20 | `ley-de-desarrollo-de-puerto-bolivar` | Ley de Desarrollo de Puerto Bolívar | 7 | 7 | 2 | 3 | 2 | 10 (0/10) |
| 21 | `ley-de-desarrollo-del-puerto-de-manta` | Ley de Desarrollo del Puerto de Manta | 7 | 4 | 3 | 1 | 0 | 6 (1/5) |
| 22 | `ley-de-donantes-voluntarios-de-sangre` | Ley de Donantes Voluntarios de Sangre | 5 | 5 | 1 | 3 | 1 | 1 (0/1) |
| 23 | `ley-de-fomento-apoyo-y-proteccion-a-la-lactancia-materna` | Ley de Fomento, Apoyo y Protección a la Lactancia Materna | 15 | 15 | 3 | 8 | 4 | 4 (1/3) |
| 24 | `ley-de-fomento-de-energias-no-convencionales` | Ley de Fomento de Energías No Convencionales | 8 | 7 | 2 | 4 | 1 | 2 (0/2) |
| 25 | `ley-de-fomento-del-libro` | Ley de Fomento del Libro | 23 | 10 | 3 | 7 | 0 | 3 (2/1) |
| 26 | `ley-de-forestacion-y-reforestacion-de-la-provincia-de-loja` | Ley de Forestación y Reforestación de la Provincia de Loja | 8 | 8 | 2 | 5 | 1 | 2 (2/0) |
| 27 | `ley-de-fortalecimiento-y-desarrollo-del-transporte-acuatico-y-act` | Ley de Fortalecimiento y Desarrollo del Transporte Acuático y Actividades Conexas | 13 | 13 | 5 | 6 | 2 | 6 (2/4) |
| 28 | `ley-de-hidrocarburos` | Ley de Hidrocarburos | 128 | 112 | 43 | 62 | 7 | 83 (15/68) |
| 29 | `ley-de-la-biblioteca-ecuatoriana-aurelio-espinosa-polit` | Ley de la Biblioteca Ecuatoriana Aurelio Espinosa Pólit | 5 | 5 | 2 | 2 | 1 | 2 (1/1) |
| 30 | `ley-de-la-bienal-internacional-de-pintura` | Ley de la Bienal Internacional de Pintura | 4 | 4 | 0 | 3 | 1 | 0 (0/0) |
| 31 | `ley-de-la-cartografia-nacional` | Ley de la Cartografía Nacional | 36 | 36 | 8 | 26 | 2 | 10 (4/6) |
| 32 | `ley-de-maternidad-gratuita-y-atencion-a-la-infancia` | Ley de Maternidad Gratuita y Atención a la Infancia | 14 | 13 | 3 | 7 | 3 | 5 (1/4) |
| 33 | `ley-de-mineria` | Ley de Minería | 197 | 195 | 84 | 102 | 9 | 128 (47/81) |
| 34 | `ley-de-prevencion-proteccion-y-atencion-integral-de-las-personas` | Ley de Prevención, Protección y Atención Integral de las Personas que Padecen Diabetes | 23 | 23 | 9 | 13 | 1 | 10 (6/4) |
| 35 | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | Ley de Producción, Importación, Comercialización y Expendio de Medicamentos Genéricos de Uso Humano | 32 | 26 | 15 | 7 | 4 | 24 (6/18) |
| 36 | `ley-de-promocion-y-auspicio-de-los-encuentros-sobre-literatura-ec` | Ley de Promoción y Auspicio de los Encuentros sobre Literatura Ecuatoriana | 4 | 4 | 2 | 1 | 1 | 2 (0/2) |
| 37 | `ley-de-proteccion-y-conservacion-del-camino-del-inca` | Ley de Protección y Conservación del Camino del Inca | 7 | 7 | 1 | 6 | 0 | 1 (1/0) |
| 38 | `ley-de-reconocimiento-publico-del-estado-en-las-areas-cultural-c` | Ley de Reconocimiento Público del Estado en las Áreas Cultural, Científica y Deportiva | 18 | 18 | 7 | 5 | 6 | 7 (3/4) |
| 39 | `ley-de-regulacion-de-la-produccion-y-comercializacion-de-combusti` | Ley de Regulación de la Producción y Comercialización de Combustibles en el Ecuador | 5 | 5 | 0 | 4 | 1 | 0 (0/0) |
| 40 | `ley-de-turismo` | Ley de Turismo | 71 | 66 | 21 | 38 | 7 | 28 (11/17) |
| 41 | `ley-del-instituto-nacional-de-meteorologia-e-hidrologia` | Ley del Instituto Nacional de Meteorología e Hidrología | 26 | 26 | 2 | 16 | 8 | 2 (1/1) |
| 42 | `ley-del-instituto-oceanografico-de-la-armada` | Ley del Instituto Oceanográfico de la Armada | 17 | 17 | 1 | 12 | 4 | 1 (0/1) |
| 43 | `ley-del-libro` | Ley del Libro | 25 | 19 | 4 | 14 | 1 | 4 (4/0) |
| 44 | `ley-en-beneficio-de-las-instituciones-educativas-fiscales-del-pai` | Ley en Beneficio de las Instituciones Educativas Fiscales del País | 6 | 6 | 0 | 3 | 3 | 0 (0/0) |
| 45 | `ley-especial-de-electrificacion-rural-y-urbano-marginal-leeryu` | Ley Especial de Electrificación Rural y Urbano-Marginal | 14 | 13 | 6 | 6 | 1 | 8 (2/6) |
| 46 | `ley-especial-para-la-construccion-del-museo-del-banco-central-del` | Ley Especial para la Construcción del Museo del Banco Central del Ecuador en la Ciudad de Guayaquil | 3 | 3 | 0 | 3 | 0 | 0 (0/0) |
| 47 | `ley-general-de-los-servicios-postales` | Ley General de los Servicios Postales | 61 | 61 | 18 | 32 | 11 | 23 (4/19) |
| 48 | `ley-organica-de-agrobiodiversidad-semillas-y-fomento-de-la-agricultura-sustentable` | Ley Orgánica de Agrobiodiversidad, Semillas y Fomento de la Agricultura Sustentable | 78 | 73 | 21 | 48 | 4 | 23 (11/12) |
| 49 | `ley-organica-de-alimentacion-escolar` | Ley Orgánica de Alimentación Escolar | 39 | 39 | 15 | 20 | 4 | 15 (7/8) |
| 50 | `ley-organica-de-aviacion-civil` | Ley Orgánica de Aviación Civil | 235 | 235 | 76 | 142 | 17 | 86 (45/41) |
| 51 | `ley-organica-de-competitividad-energetica` | Ley Orgánica de Competitividad Energética | 42 | 42 | 17 | 11 | 14 | 19 (12/7) |
| 52 | `ley-organica-de-comunicacion` | Ley Orgánica de Comunicación | 184 | 170 | 67 | 84 | 19 | 99 (23/76) |
| 53 | `ley-organica-de-cuidados-paliativos` | Ley Orgánica de Cuidados Paliativos | 30 | 30 | 8 | 18 | 4 | 8 (3/5) |
| 54 | `ley-organica-de-cultura` | Ley Orgánica de Cultura | 217 | 217 | 66 | 136 | 15 | 75 (27/48) |
| 55 | `ley-organica-de-donacion-y-trasplante-de-organos-tejidos-y-celulas` | Ley Orgánica de Donación y Trasplante de Órganos, Tejidos y Células | 101 | 94 | 29 | 53 | 12 | 34 (14/20) |
| 56 | `ley-organica-de-economia-circular-inclusiva` | Ley Orgánica de Economía Circular Inclusiva | 63 | 63 | 26 | 33 | 4 | 28 (21/7) |
| 57 | `ley-organica-de-educacion-intercultural` | Ley Orgánica de Educación Intercultural | 378 | 378 | 168 | 149 | 61 | 213 (64/149) |
| 58 | `ley-organica-de-educacion-superior` | Ley Orgánica de Educación Superior | 326 | 309 | 127 | 154 | 28 | 157 (54/103) |
| 59 | `ley-organica-de-eficiencia-energetica` | Ley Orgánica de Eficiencia Energética | 33 | 33 | 14 | 12 | 7 | 15 (7/8) |
| 60 | `ley-organica-de-extincion-de-universidades-y-escuelas-politecnica` | Ley Orgánica de Extinción de las Universidades y Escuelas Politécnicas Suspendidas por el Concejo de Evaluación, Acreditación y Aseguramiento de la Calidad de la Educación Superior (CEAACES) y Mecanismos para Asegurar la Eficiencia en la Distribución y Uso de Recursos Públicos en el Sistema de Educación Superior | 33 | 33 | 11 | 17 | 5 | 14 (5/9) |
| 61 | `ley-organica-de-gobernanza-del-espacio-marino-costero` | Ley Orgánica de Gobernanza del Espacio Marino-Costero | 28 | 28 | 9 | 13 | 6 | 9 (9/0) |
| 62 | `ley-organica-de-navegacion-gestion-de-la-seguridad-y-proteccion-maritima-y-fluvial-en-los-espacios-acuaticos` | Ley Orgánica de Navegación, Gestión de la Seguridad y Protección Marítima y Fluvial en los Espacios Acuáticos | 157 | 157 | 42 | 109 | 6 | 50 (34/16) |
| 63 | `ley-organica-de-recursos-hidricos-usos-y-aprovechamiento-del-agua` | Ley Orgánica de Recursos Hídricos, Usos y Aprovechamiento del Agua | 191 | 191 | 47 | 119 | 25 | 60 (30/30) |
| 64 | `ley-organica-de-salud` | Ley Orgánica de Salud | 275 | 264 | 80 | 175 | 9 | 83 (53/30) |
| 65 | `ley-organica-de-salud-mental` | Ley Orgánica de Salud Mental | 103 | 102 | 51 | 44 | 7 | 58 (38/20) |
| 66 | `ley-organica-de-sanidad-agropecuaria` | Ley Orgánica de Sanidad Agropecuaria | 106 | 106 | 30 | 64 | 12 | 33 (24/9) |
| 67 | `ley-organica-de-telecomunicaciones` | Ley Orgánica de Telecomunicaciones | 174 | 163 | 74 | 63 | 26 | 90 (47/43) |
| 68 | `ley-organica-de-tierras-rurales-y-territorios-ancestrales` | Ley Orgánica de Tierras Rurales y Territorios Ancestrales | 182 | 182 | 77 | 87 | 18 | 91 (27/64) |
| 69 | `ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion` | Ley Orgánica del Deporte, la Educación Física y la Recreación | 321 | 321 | 135 | 169 | 17 | 161 (91/70) |
| 70 | `ley-organica-del-regimen-de-la-soberania-alimentaria` | Ley Orgánica del Régimen de la Soberanía Alimentaria | 49 | 48 | 12 | 32 | 4 | 13 (10/3) |
| 71 | `ley-organica-del-servicio-publico-de-energia-electrica` | Ley Orgánica del Servicio Público de Energía Eléctrica | 128 | 127 | 61 | 44 | 22 | 82 (39/43) |
| 72 | `ley-organica-del-sistema-nacional-de-infraestructura-vial-del-tra` | Ley Orgánica del Sistema Nacional de Infraestructura Vial del Transporte Terrestre | 68 | 68 | 22 | 35 | 11 | 22 (15/7) |
| 73 | `ley-organica-del-sistema-nacional-de-salud` | Ley Orgánica del Sistema Nacional de Salud | 36 | 36 | 4 | 29 | 3 | 4 (4/0) |
| 74 | `ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca` | Ley Orgánica para el Desarrollo de la Acuicultura y Pesca | 255 | 255 | 110 | 137 | 8 | 123 (81/42) |
| 75 | `ley-organica-para-el-fortalecimiento-de-las-actividades-turistica` | Ley Orgánica para el Fortalecimiento de las Actividades Turísticas y Fomento del Empleo | 59 | 59 | 21 | 22 | 16 | 23 (15/8) |
| 76 | `ley-organica-para-el-fortalecimiento-de-las-areas-protegidas` | Ley Orgánica para el Fortalecimiento de las Áreas Protegidas | 24 | 24 | 10 | 6 | 8 | 15 (4/11) |
| 77 | `ley-organica-para-el-fortalecimiento-de-los-sectores-estrategicos-de-mineria-y-energia` | Ley Orgánica para el Fortalecimiento de los Sectores Estratégicos de Minería y Energía | 33 | 33 | 17 | 5 | 11 | 17 (17/0) |
| 78 | `ley-organica-para-fomentar-la-produccion-comercializacion-indust` | Ley Orgánica para Fomentar la Producción, Comercialización, Industrialización, Consumo y Fijación del Precio de la Leche y sus Derivados | 61 | 61 | 24 | 34 | 3 | 36 (14/22) |
| 79 | `ley-organica-para-impulsar-la-iniciativa-privada-en-la-generacion` | Ley Orgánica para Impulsar la Iniciativa Privada en la Generación de Energías Calificada como Urgente en Materia Económica | 18 | 18 | 8 | 6 | 4 | 8 (7/1) |
| 80 | `ley-organica-para-la-atencion-integral-del-cancer` | Ley Orgánica para la Atención Integral del Cáncer | 78 | 78 | 33 | 38 | 7 | 37 (23/14) |
| 81 | `ley-organica-para-la-institucionalizacion-del-festival-internacio` | Ley Orgánica para la Institucionalización del Festival Internacional de Artes Vivas de Loja como Espacio de Encuentro y Fomento de las Expresiones Culturales e Identidad del Ecuador | 12 | 12 | 2 | 9 | 1 | 2 (1/1) |
| 82 | `ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d` | Ley Orgánica para la Racionalización, Reutilización y Reducción de Plásticos de un Solo Uso | 35 | 35 | 14 | 16 | 5 | 18 (6/12) |
| 83 | `ley-organica-para-la-reactivacion-economica-vinculacion-sector-productivo-educacion` | Ley Orgánica para la Reactivación Económica a Través del Fortalecimiento de la Vinculación del Sector Económico Productivo con la Educación | 38 | 38 | 18 | 15 | 5 | 18 (8/10) |
| 84 | `ley-organica-para-la-regulacion-y-control-del-tabaco` | Ley Orgánica para la Regulación y Control del Tabaco | 59 | 59 | 28 | 23 | 8 | 50 (10/40) |
| 85 | `ley-organica-para-la-transformacion-digital-y-audiovisual` | Ley Orgánica para la Transformación Digital y Audiovisual | 129 | 128 | 55 | 61 | 12 | 60 (43/17) |
| 86 | `ley-organica-para-prevenir-y-erradicar-la-malnutricion-en-el-ecuador` | Ley Orgánica para Prevenir y Erradicar la Malnutrición en el Ecuador | 39 | 39 | 17 | 21 | 1 | 30 (7/23) |
| 87 | `ley-para-el-fortalecimiento-y-desarrollo-de-la-produccion-comerc` | Ley para el Fortalecimiento y Desarrollo de la Producción, Comercialización, Extracción, Exportación e Industrialización de la Palma Aceitera y sus Derivados | 36 | 36 | 21 | 12 | 3 | 23 (12/11) |
| 88 | `ley-para-el-manejo-integrado-del-sistema-poza-honda-y-de-la-cuenc` | Ley para el Manejo Integrado del Sistema Poza Honda y de la Cuenca del Río Portoviejo | 6 | 6 | 1 | 4 | 1 | 1 (1/0) |
| 89 | `ley-para-estimular-y-controlar-la-produccion-y-comercializacion-d` | Ley para Estimular y Controlar la Producción y Comercialización del Banano, Plátano (Barraganete) y otras Musáceas Afines, Destinadas a la Exportación | 14 | 14 | 8 | 5 | 1 | 17 (1/16) |
| 90 | `ley-para-formulacion-fabricacion-importacion-comercializacion` | Ley para Formulación, Fabricación, Importación, Comercialización y Empleo de Plaguicidas y Productos Afines de Uso Agrícola | 35 | 35 | 16 | 18 | 1 | 25 (12/13) |
| 91 | `ley-para-la-concesion-de-la-loteria-del-futbol` | Ley para la Concesión de la Lotería del Fútbol | 26 | 26 | 11 | 12 | 3 | 27 (5/22) |
| 92 | `ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob` | Ley para la Constitución de Gravámenes y Derechos Tendientes a Obras de Electrificación | 19 | 19 | 3 | 15 | 1 | 4 (1/3) |
| 93 | `ley-para-la-prevencion-y-asistencia-integral-del-vihsida` | Ley para la Prevención y Asistencia Integral del VIH/SIDA | 15 | 15 | 6 | 9 | 0 | 6 (6/0) |
| 94 | `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen` | Ley para Prevenir y Reducir la Pérdida y el Desperdicio de Alimentos y Mitigar el Hambre de las Personas en Situación de Vulnerabilidad Alimentaria | 37 | 37 | 15 | 20 | 2 | 15 (6/9) |
| 95 | `ley-que-garantiza-el-abastecimiento-permanente-de-vacunas-e-insum` | Ley que garantiza el abastecimiento permanente de vacunas e insumos para el Programa Ampliado de Inmunización (PAI) | 4 | 4 | 2 | 1 | 1 | 3 (1/2) |
