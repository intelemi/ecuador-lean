# Fase 4A: Cacería masiva 420/420 de remisiones rotas, desfasadas y referencias a derogados

- **Huella determinista del corpus (`corpus/normas.jsonl`):** `2f1dd56f5159`
- **Cobertura del barrido:** **420 / 420** leyes vigentes (31.380 unidades totales; 30.105 unidades activas)
- **Verificación simbólica:** Z3 `5.5.0` (`scripts/auditar_remisiones_420.py` bajo `python3 -O`, 0 `assert`, control estricto de `z3.unknown`, inventarios diferenciados y mutaciones/contramutaciones aisladas por propiedad en el 100 % de los hallazgos)
- **Verificación formal en kernel:** Lean 4 (`LeyesEc.Fase4.Base` y `LeyesEc.Fase4.Remisiones`, **34** teoremas públicos auditados con `#print axioms`, **0 `sorry`**, **0 `native_decide`**, **0 axiomas custom**, **11** pruebas sembradas negativas de condición aislada)
- **Deduplicación certificada contra los 97/97 errores previos:** **0 duplicados** (`97` IDs únicos verificados; `48` hallazgos previos de remisión/correspondencia indexados en `48` aristas estructuradas; `49` defectos no-remisión contrastados por par `(norma, articulo_id)`; `colisiones_arista = 0`)
- **Nuevos errores reales certificados (`RM01`–`RM23`):** **23** (0 falsos positivos; 5 candidatos borderline retirados a descartados tras auditoría independiente GPT-6.3-Astra)
- **Total acumulado certificado del proyecto:** **97 + 23 = 120** errores reales

## 1. Resumen ejecutivo y estadística del barrido 420/420

| Métrica del barrido determinista | Cantidad |
| --- | ---: |
| Normas vigentes barridas | 420 |
| Unidades totales en `corpus/articulos/*.jsonl` | 31.380 |
| Unidades activas (`vigente` + `modulado`) inspeccionadas | 30.105 |
| Citas totales extraídas por `lean_citas` | 13.498 |
| Citas normativas resueltas con unidad explícita | 2.950 |
| Expresiones relativas escaneadas (`artículo anterior/precedente/siguiente`) | 614 |
| Citas de subunidad explícita escaneadas (`numeral/literal ...`) | 550 |
| Candidatos crudos `INT_INEXISTENTE` (artículos) | 23 |
| Candidatos crudos `INT_DEROGADO` / `inconstitucional` nuevos (excl. 97 previos) | 40 |
| Candidatos crudos `INT_DEROGADO` ya cubiertos en los 97 previos | 29 |
| Candidatos crudos `INT_SUBUNIDAD` incompatibles (ausentes o derogadas) | 87 |
| Candidatos crudos `EXT_INEXISTENTE` (artículos) | 3 |
| Candidatos crudos `EXT_DEROGADO` / `inconstitucional` nuevos (excl. 97 previos) | 9 |
| Candidatos crudos `EXT_DEROGADO` ya cubiertos en los 97 previos | 5 |
| Candidatos crudos `EXT_SUBUNIDAD` incompatibles | 85 |
| Candidatos crudos relativas desplazadas por artículo insertado (`-1`, `-a`, `-innum-*`) | 10 |
| Candidatos crudos relativas a adyacente inactivo (`derogado`/`inconstitucional`) | 11 |

### Trazabilidad determinista del inventario del barrido hacia hallazgos certificados

Cada hallazgo `RM01`–`RM23` exige obligatoriamente que su arista exacta haya sido descubierta por `ejecutar_barrido_420` (0 casos inyectados fuera del barrido):

| Canal de descubrimiento (`ejecutar_barrido_420`) | Candidatos descubiertos | Certificados desde este canal |
| --- | ---: | ---: |
| `ext_derogado_art` | 9 | 0 |
| `ext_inexistente` | 3 | 1 |
| `ext_subunidad` | 85 | 3 |
| `int_derogado_art` | 40 | 2 |
| `int_inexistente` | 23 | 7 |
| `int_subunidad` | 87 | 4 |
| `rel_insertado` | 10 | 6 |

### Distribución de nuevos hallazgos certificados por familia

| Familia | Rango ID | Certificados | Descripción formal |
| --- | --- | ---: | --- |
| `INT_INEXISTENTE` | `RM01`–`RM07` | 7 | Artículo vigente remite internamente a un artículo ausente del inventario real de la ley |
| `INT_DEROGADO` | `RM08`–`RM11` | 4 | Artículo vigente remite internamente a un artículo o literal expresamente derogado (sin duplicar `DI01`/`DD01`–`DD33`) |
| `INT_SUBUNIDAD_HUECO` | `RM12`–`RM13` | 2 | Artículo vigente remite internamente a un literal o numeral inexistente en el destino (sin duplicar `CI01`–`CI04`/`EA15`) |
| `REL_DESFASADA` | `RM14`–`RM19` | 6 | Remisión relativa («artículo anterior/precedente») desplazada por inserción de artículos sufijados/innumerados hacia un artículo temáticamente ajeno sin lectura compatible (sin duplicar `CR01`–`CR05`/`EA16`) |
| `EXT_ROTA_O_DEROGADA` | `RM20`–`RM23` | 4 | Remisión externa hacia artículo inexistente o subunidad desaparecida por recodificación/reforma en otra ley vigente (sin duplicar `DD` externos) |
| **Total Fase 4A** | **`RM01`–`RM23`** | **23** | **100 % trazables al barrido, verificados en Z3 5.5.0 y Lean 4 (`decide +kernel`)** |

## 2. Metodología y filtro de cero falsos positivos

1. **Barrido programático completo sobre las 420 leyes (`corpus/articulos/*.jsonl`):** `ejecutar_barrido_420` produce un inventario individualizado de candidatos en siete canales (`int_inexistente`, `int_derogado_art` incluyendo `interna-implicita`, `int_subunidad` incluyendo autorreferencias y ámbito jerárquico, `rel_insertado`, `ext_inexistente`, `ext_derogado_art` y `ext_subunidad`). La función `certificar_hallazgos_rm` consume dicho inventario y falla si cualquier `RMxx` no fue descubierto por el barrido.
2. **Deduplicación automática contra los 97/97 hallazgos previos:** se cargan todos los artefactos cerrados (`z3-auditoria.json`, `z3-tecnica-y-tablas.json`, `z3-contradicciones.json`, `ejecutable-a1.json` y `z3-a2..a6-anomalias.json`), indexando `48` aristas estructuradas de remisión/correspondencia (incluidos `RC01`–`RC03`, `CR01`–`CR05`, `CI01`–`CI04`, `DI01`, `DD01`–`DD33`, `EA15` y `EA16`) y contrastando los `49` defectos no-remisión por par `(norma, articulo_id)`, con **0 colisiones**.
3. **Verificación literal forense y poda conservadora:** se inspeccionó el texto literal completo de origen, destino y artículos colindantes para descartar artefactos de normalización del parser, textos reformatorios entrecomillados, cláusulas derogatorias expresas, inconstitucionalidades o derogaciones parciales, transitorias históricas agotadas o de condición no acreditable únicamente desde el corpus, desfases relativos con lectura literal razonable y posibles pérdidas de formato de lista ordenada (`LOC art-108`).
4. **Doble certificación formal (Z3 5.5.0 + Lean 4):** cada `RMxx` cuenta con modelo Z3 parametrizado parseado en vivo desde el corpus (inventarios distintos en ausencia para separar existencia y vigencia; contramutaciones aisladas por posición y ancla en relativas) y teorema público en `LeyesEc.Fase4.Remisiones` probado directamente contra `LeyesEc.Corpus.<shard>` mediante `decide +kernel`.

## 3. Catálogo verificado de hallazgos `RM01`–`RM23`

### 3.1 Familia 1: Remisiones internas a artículos inexistentes (`RM01`–`RM07`)

#### `RM01` — `codigo-de-la-ninez-y-adolescencia` (`art-149`)
- **Norma origen:** Código de la Niñez y Adolescencia (`codigo-de-la-ninez-y-adolescencia`, `art-149`, estado `vigente`, índice `177`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `codigo-de-la-ninez-y-adolescencia:art-129` — estado real: **`inexistente`**
- **Cita literal verificada:** «y las demás personas indicadas en el artículo 129.»
- **Análisis:** El art. 149 (alimentos a la mujer embarazada, vigente) remite operativamente a las personas obligadas del «artículo 129», pero los arts. 126–147 originales fueron sustituidos por la reforma de 2009 (R.O. 643-S) mediante 45 artículos innumerados (`art-125-innum-1`..`art-125-innum-45`); `art-129` no existe en el corpus vigente.
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM01_inexistente` (`decide +kernel`)

#### `RM02` — `codigo-de-la-ninez-y-adolescencia` (`art-149`)
- **Norma origen:** Código de la Niñez y Adolescencia (`codigo-de-la-ninez-y-adolescencia`, `art-149`, estado `vigente`, índice `177`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `codigo-de-la-ninez-y-adolescencia:art-131` — estado real: **`inexistente`**
- **Cita literal verificada:** «el presunto padre en el caso del artículo 131»
- **Análisis:** El art. 149 (vigente) remite en dos incisos a la presunción de paternidad y pruebas biológicas del «artículo 131» («las pruebas biológicas a que se refiere el artículo 131, con las consecuencias señaladas en el mismo artículo»), pero `art-131` desapareció al sustituirse el Título V del Libro II por los innumerados del art. 125.
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM02_inexistente` (`decide +kernel`)

#### `RM03` — `codigo-de-la-ninez-y-adolescencia` (`art-286`)
- **Norma origen:** Código de la Niñez y Adolescencia (`codigo-de-la-ninez-y-adolescencia`, `art-286`, estado `vigente`, índice `326`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `codigo-de-la-ninez-y-adolescencia:art-131` — estado real: **`inexistente`**
- **Cita literal verificada:** «se procederá en la forma prevista en la regla 4 del artículo 131 de este Código.»
- **Análisis:** El art. 286 (vigente, verificación de parentesco mediante prueba de ADN en adopción) ordena aplicar «la regla 4 del artículo 131 de este Código» ante falta de recursos económicos, pero `art-131` no existe en el Código vigente tras la reforma de 2009.
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM03_inexistente` (`decide +kernel`)

#### `RM04` — `codigo-organico-monetario-y-financiero` (`art-130`)
- **Norma origen:** Código Orgánico Monetario y Financiero (`codigo-organico-monetario-y-financiero`, `art-130`, estado `vigente`, índice `159`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `codigo-organico-monetario-y-financiero:art-14-1` — estado real: **`inexistente`**
- **Cita literal verificada:** «las mismas que deberán observar lo dispuesto en el artículo 14.1 número 26 de este Código.»
- **Análisis:** El art. 130 (vigente, sistema de tasas de interés) exige observar «el artículo 14.1 número 26 de este Código», pero la reestructuración de los arts. 13–24 del COMF eliminó `art-14-1` (hoy `art-14` pasa directamente a `art-15` y regula únicamente requisitos de los miembros de la Junta).
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM04_inexistente` (`decide +kernel`)

#### `RM05` — `codigo-tributario` (`art-279`)
- **Norma origen:** Código Orgánico Tributario (`codigo-tributario`, `art-279`, estado `vigente`, índice `308`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `codigo-tributario:art-215` — estado real: **`inexistente`**
- **Cita literal verificada:** «Presentadas las excepciones en el plazo señalado en el artículo 214 o notificada su recepción en los casos previstos en el artículo 215,»
- **Análisis:** El art. 279 (vigente, remisión del proceso coactivo al Tribunal Distrital) remite operativamente a los supuestos del «artículo 215», pero `art-215` fue derogado por el Art. 104 de la Ley s/n (R.O. 587-3S, 29-XI-2021) y suprimido del articulado vigente (`art-214` pasa directamente a `art-216`).
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM05_inexistente` (`decide +kernel`)

#### `RM06` — `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial` (`art-81`)
- **Norma origen:** Ley Orgánica de Transporte Terrestre, Tránsito y Seguridad Vial (`ley-organica-de-transporte-terrestre-transito-y-seguridad-vial`, `art-81`, estado `vigente`, índice `127`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-4-1` — estado real: **`inexistente`**
- **Cita literal verificada:** «9. Incurrir en la prohibición de difusión de contenidos conforme al artículo 4.1 de la presente Ley;»
- **Análisis:** El art. 81 num. 9 (vigente, infracción administrativa grave sancionada con multa de 6 RBU) tipifica el incumplimiento del «artículo 4.1 de la presente Ley», pero `art-4-1` no existe en la LOTTTSV: el precepto de contenidos audiovisuales está codificado como `art-4-a` (`Art. 4.a`, ratificado por reformas posteriores), mientras la propia ley distingue numeraciones `-a` y `-1` (p. ej., `art-79-a` y `art-79-1`).
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM06_inexistente` (`decide +kernel`)

#### `RM07` — `ley-organica-del-sistema-nacional-de-contratacion-publica` (`art-68`)
- **Norma origen:** Ley Orgánica del Sistema Nacional de Contratación Pública (`ley-organica-del-sistema-nacional-de-contratacion-publica`, `art-68`, estado `vigente`, índice `68`)
- **Canal de descubrimiento:** `int_inexistente`
- **Destino esperado vs. estado real:** `ley-organica-del-sistema-nacional-de-contratacion-publica:art-58-3` — estado real: **`inexistente`**
- **Cita literal verificada:** «podrán comparecer como terceros en el proceso judicial de expropiación, de conformidad a lo establecido en el artículo 58.3 de esta Ley.»
- **Análisis:** El art. 68 (vigente, terceros en expropiación) remite al «artículo 58.3 de esta Ley», pero la reforma y renumeración integral de la LOSNCP eliminó los antiguos `art-58-1`..`art-58-7` (expropiaciones pasó a `art-61`..`art-68` y `art-58` actual regula situaciones de emergencia, seguido directamente por `art-59`).
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM07_inexistente` (`decide +kernel`)

### 3.2 Familia 2: Remisiones internas a artículos o subunidades derogados (`RM08`–`RM11`)

#### `RM08` — `ley-organica-de-regulacion-y-control-del-poder-de-mercado` (`art-64-1`)
- **Norma origen:** Ley Orgánica de Regulación y Control del Poder de Mercado (`ley-organica-de-regulacion-y-control-del-poder-de-mercado`, `art-64-1`, estado `vigente`, índice `66`)
- **Canal de descubrimiento:** `int_derogado_art`
- **Destino esperado vs. estado real:** `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-27` — estado real: **`derogado`**
- **Cita literal verificada:** «Las infracciones administrativas que no se deriven del cometimiento de conductas anticompetitivas descritas en los artículos 9, 11 y 27,»
- **Análisis:** El art. 64.1 (vigente, delimitación del procedimiento administrativo sancionador bajo el COA) excluye las conductas descritas en los «artículos 9, 11 y 27», pero `art-27` (prácticas desleales) está íntegramente `derogado` (`(Derogado)`). No duplicado en Bloque 1 (`DD03` solo cubrió la cita externa desde COESCCI `art-508`).
- **Testigo Z3 5.5.0:** `vigencia_unidad_destino` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, contramutacion_inactivo_alterno=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM08_derogado` (`decide +kernel`)

#### `RM09` — `ley-de-seguridad-social` (`disposicion-transitoria-decimosegunda`)
- **Norma origen:** Ley de Seguridad Social (`ley-de-seguridad-social`, `disposicion-transitoria-decimosegunda`, estado `vigente`, índice `370`)
- **Canal de descubrimiento:** `int_derogado_art`
- **Destino esperado vs. estado real:** `ley-de-seguridad-social:art-277` — estado real: **`derogado`**
- **Cita literal verificada:** «En caso de cesantía, la prestación será la señalada en el artículo 277 y el afiliado no podrá invocar dicha contingencia para retirar los fondos depositados en su cuenta de ahorro individual obligatorio.»
- **Análisis:** La Disposición Transitoria Decimosegunda (vigente, regla permanente para afiliados del sistema mixto en caso de cesantía, sin plazo fijo vencido) fija la prestación de cesantía mediante remisión operativa directa al «artículo 277», pero `art-277` está íntegramente `derogado` (`Sin texto vigente.`).
- **Testigo Z3 5.5.0:** `vigencia_unidad_destino` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, contramutacion_inactivo_alterno=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM09_derogado` (`decide +kernel`)

#### `RM10` — `ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion` (`art-5`)
- **Norma origen:** Ley de Creación del Fondo Nacional para la Nutrición y Protección de la Población Infantil Ecuatoriana (`ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion`, `art-5`, estado `vigente`, índice `4`)
- **Canal de descubrimiento:** `int_subunidad`
- **Destino esperado vs. estado real:** `ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-1` (literal a)) — estado real: **`literal_derogado`**
- **Cita literal verificada:** «El impuesto adicional al que se refiere el literal a) del artículo 1 de esta Ley lo pagará el exportador y no podrá trasladarse al productor.»
- **Análisis:** El art. 5 (vigente) prohíbe trasladar al productor y sanciona con retiro del permiso de exportación el incumplimiento respecto del «impuesto adicional al que se refiere el literal a) del artículo 1 de esta Ley»; sin embargo, los literales a) y b) del art. 1 fueron expresamente derogados (solo subsiste el literal c)).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`, contramutacion_manteniendo_derogada=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM10_subunidad` (`decide +kernel`)

#### `RM11` — `ley-organica-de-regulacion-y-control-del-poder-de-mercado` (`art-64-1`)
- **Norma origen:** Ley Orgánica de Regulación y Control del Poder de Mercado (`ley-organica-de-regulacion-y-control-del-poder-de-mercado`, `art-64-1`, estado `vigente`, índice `66`)
- **Canal de descubrimiento:** `int_subunidad`
- **Destino esperado vs. estado real:** `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-78` (numeral 1, literal a)) [ámbito: `numeral 1 (infracciones leves)`] — estado real: **`literal_derogado`**
- **Cita literal verificada:** «a las tipificadas en el numeral 1, literales a), c), d), f), h); numeral 2, literales f), g), h); numeral 3, literal d) del artículo 78 de la Ley Orgánica de Regulación y Control del Poder de Mercado.»
- **Análisis:** El art. 64.1 (vigente) clasifica como infracciones administrativas sujetas al COA las tipificadas en el «numeral 1, literales a), c), d), f), h) ... del artículo 78», pero dentro del ámbito jerárquico del numeral 1 («1. Son infracciones leves:») del art. 78 los literales a. y b. constan expresamente como `(Derogada).` (a diferencia del literal a. activo del numeral 2).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`, contramutacion_manteniendo_derogada=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM11_subunidad` (`decide +kernel`)

### 3.3 Familia 3: Remisiones internas a literales o numerales inexistentes (`RM12`–`RM13`)

#### `RM12` — `ley-para-la-concesion-de-la-loteria-del-futbol` (`disposicion-transitoria-quinta`)
- **Norma origen:** Ley para la Concesión de la Lotería del Fútbol (`ley-para-la-concesion-de-la-loteria-del-futbol`, `disposicion-transitoria-quinta`, estado `vigente`, índice `23`)
- **Canal de descubrimiento:** `int_subunidad`
- **Destino esperado vs. estado real:** `ley-para-la-concesion-de-la-loteria-del-futbol:art-18` (literal b)) — estado real: **`subunidad_inexistente`**
- **Cita literal verificada:** «el porcentaje establecido en el literal b) del artículo 18 de esta Ley se sumará al porcentaje señalado a favor de los clubes de la Serie A de la Primera Categoría.»
- **Análisis:** La Disposición Transitoria Quinta (regla condicional permanente en caso de supresión de la Serie B) remite al «literal b) del artículo 18 de esta Ley», pero el art. 18 carece de literales (`∅`) y trata sobre el Consejo Nacional de Deportes. El referente material del porcentaje para la Serie B se encuentra literalmente en el art. 17: «b) El catorce por ciento (14%), en partes iguales, entre todos los clubes que intervengan en el Campeonato Nacional de Fútbol de la Serie B de la Primera Categoría;». Distinto de `CI04` (DT Sexta → literal g)).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM12_subunidad` (`decide +kernel`)

#### `RM13` — `ley-organica-de-las-personas-adultas-mayores` (`art-60`)
- **Norma origen:** Ley Orgánica de las Personas Adultas Mayores (`ley-organica-de-las-personas-adultas-mayores`, `art-60`, estado `vigente`, índice `59`)
- **Canal de descubrimiento:** `int_subunidad`
- **Destino esperado vs. estado real:** `ley-organica-de-las-personas-adultas-mayores:art-60` (numeral 1) — estado real: **`subunidad_inexistente`**
- **Cita literal verificada:** «Los instrumentos de política pública señalados, con excepción de los establecidos en el numeral 1 de este artículo, serán formulados de manera participativa y coordinada entre los distintos niveles de gobierno.»
- **Análisis:** El art. 60 (vigente) enumera los instrumentos de política pública exclusivamente mediante cinco literales (`a)`–`e)`) sin ningún numeral (`∅`), pero su inciso final exceptúa de la formulación participativa a los instrumentos establecidos en el «numeral 1 de este artículo» (`1 ∉ ∅`).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM13_subunidad` (`decide +kernel`)

### 3.4 Familia 4A: Remisiones relativas desfasadas por inserción de artículos (`RM14`–`RM19`)

#### `RM14` — `codigo-del-trabajo` (`art-153`)
- **Norma origen:** Código del Trabajo (`codigo-del-trabajo`, `art-153`, estado `vigente`, índice `175`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `codigo-del-trabajo:art-152-innum-1` (referente histórico: `art-152`, intercalados: `art-152-1, art-152-2, art-152-3, art-152-4, art-152-innum-1`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «el empleador no podrá reemplazarla definitivamente dentro del período de doce semanas que fija el artículo anterior.»
- **Análisis:** El art. 153 (vigente) remite al «período de doce semanas que fija el artículo anterior» (licencia remunerada de maternidad del `art-152`), pero reformas sucesivas intercalaron cinco artículos (`art-152-1`, `art-152-2`, `art-152-3`, `art-152-4` y `art-152-innum-1`); el inmediato anterior real (`art-152-innum-1`) regula 25 días de licencia por hijas o hijos con enfermedades degenerativas.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM14_relativa_desfasada` (`decide +kernel`)

#### `RM15` — `codigo-tributario` (`art-95`)
- **Norma origen:** Código Orgánico Tributario (`codigo-tributario`, `art-95`, estado `vigente`, índice `126`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `codigo-tributario:art-94-innum-1` (referente histórico: `art-94`, intercalados: `art-94-innum-1`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «Si al momento de notificarse con la orden de determinación faltare menos de un año para que opere la caducidad, según lo dispuesto en el artículo precedente,»
- **Análisis:** El art. 95 (vigente, interrupción de la caducidad) remite en tres incisos al «artículo precedente» para el cómputo de los plazos de caducidad (`art-94`), pero se intercaló `art-94-innum-1` (requerimiento voluntario de determinación por altas autoridades de la Función Ejecutiva y sus familiares), que presupone los plazos de caducidad sin fijar su duración.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM15_relativa_desfasada` (`decide +kernel`)

#### `RM16` — `codigo-tributario` (`art-144`)
- **Norma origen:** Código Orgánico Tributario (`codigo-tributario`, `art-144`, estado `vigente`, índice `177`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `codigo-tributario:art-143-innum-1` (referente histórico: `art-143`, intercalados: `art-143-innum-1`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «que en la expedición de un acto o resolución se ha incurrido en alguna de las causales del artículo anterior,»
- **Análisis:** El art. 144 (vigente, tramitación del recurso de revisión) remite a «las causales del artículo anterior» (enumeradas en los numerales 1–6 del `art-143`), pero se intercaló `art-143-innum-1`, que únicamente detalla requisitos formales del escrito de petición y remite él mismo a las causales sin enumerarlas.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM16_relativa_desfasada` (`decide +kernel`)

#### `RM17` — `ley-de-hidrocarburos` (`art-2`)
- **Norma origen:** Ley de Hidrocarburos (`ley-de-hidrocarburos`, `art-2`, estado `vigente`, índice `2`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `ley-de-hidrocarburos:art-1-a` (referente histórico: `art-1`, intercalados: `art-1-a`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «El Estado explorará y explotará los yacimientos señalados en el artículo anterior en forma directa a través de las Empresas Públicas de Hidrocarburos.»
- **Análisis:** El art. 2 (vigente) remite a «los yacimientos señalados en el artículo anterior» (`art-1`, propiedad estatal de los yacimientos de hidrocarburos), pero se intercaló `art-1-a` (prohibición de prácticas contra la libre competencia y el desabastecimiento), que no menciona ni define yacimiento alguno.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM17_relativa_desfasada` (`decide +kernel`)

#### `RM18` — `ley-de-seguridad-social` (`art-221`)
- **Norma origen:** Ley de Seguridad Social (`ley-de-seguridad-social`, `art-221`, estado `vigente`, índice `247`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `ley-de-seguridad-social:art-220-1` (referente histórico: `art-220`, intercalados: `art-220-1`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «Los fondos de ahorro voluntario que se constituyan de conformidad a lo dispuesto en el artículo anterior, deberán ser registrados en el IESS,»
- **Análisis:** El art. 221 (vigente, registro de fondos de ahorro voluntario) remite a los constituidos conforme «al artículo anterior» (`art-220`, régimen de ahorros voluntarios), pero se intercaló `art-220-1`, que regula únicamente la administración por partícipes de los Fondos Complementarios Previsionales Cerrados.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM18_relativa_desfasada` (`decide +kernel`)

#### `RM19` — `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial` (`art-182`)
- **Norma origen:** Ley Orgánica de Transporte Terrestre, Tránsito y Seguridad Vial (`ley-organica-de-transporte-terrestre-transito-y-seguridad-vial`, `art-182`, estado `vigente`, índice `254`)
- **Canal de descubrimiento:** `rel_insertado`
- **Destino esperado vs. estado real:** `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-181-1` (referente histórico: `art-181`, intercalados: `art-181-1`) — estado real: **`desfasado_por_insercion`**
- **Cita literal verificada:** «siempre que esté en condiciones de utilizar el vehículo conforme a la obligación de diligencia, precaución y no distracción establecida en el artículo anterior.»
- **Análisis:** El art. 182 (vigente, conducción bajo alcohol o sustancias) remite a la obligación de diligencia, precaución y no distracción «establecida en el artículo anterior» (`art-181`, deber de control y precaución de conductores), pero se intercaló `art-181-1`, que prohíbe el ingreso, circulación y estacionamiento de vehículos a motor en playas de mar, arena y dunas.
- **Testigo Z3 5.5.0:** `adyacencia_relativa_y_ancla_tematica_aisladas` (base=`UNSAT`, mutacion_eliminar_intercalados=`SAT`, contramutacion_solo_posicion_sin_ancla=`UNSAT`, contramutacion_solo_ancla_sin_adyacencia=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM19_relativa_desfasada` (`decide +kernel`)

### 3.5 Familia 4B: Remisiones externas rotas o desfasadas por recodificación (`RM20`–`RM23`)

#### `RM20` — `ley-organica-de-la-funcion-legislativa` (`art-95-2`)
- **Norma origen:** Ley Orgánica de la Función Legislativa (`ley-organica-de-la-funcion-legislativa`, `art-95-2`, estado `vigente`, índice `106`)
- **Canal de descubrimiento:** `ext_inexistente`
- **Destino esperado vs. estado real:** `codigo-organico-monetario-y-financiero:art-13-2` — estado real: **`inexistente`**
- **Cita literal verificada:** «verificará que cumpla con lo dispuesto en los artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero, caso contrario la archivará.»
- **Análisis:** El art. 95.2 de la LOFL (vigente, calificación de solicitudes de remoción por la Comisión de Fiscalización) exige verificar el cumplimiento de los «artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero»; mientras `art-47-3` consta derogado (`DD23`), `art-13-2` fue completamente suprimido del COMF vigente (`art-13` pasa directamente a `art-14`).
- **Testigo Z3 5.5.0:** `existencia_y_vigencia_unidad_en_inventario_corpus` (base=`UNSAT`, mutacion_restauracion_vigente=`SAT`, verificacion_contramut_derogado_existe=`SAT`, contramutacion_derogado=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM20_inexistente` (`decide +kernel`)

#### `RM21` — `ley-de-companias` (`art-450`)
- **Norma origen:** Ley de Compañías (`ley-de-companias`, `art-450`, estado `vigente`, índice `694`)
- **Canal de descubrimiento:** `ext_subunidad`
- **Destino esperado vs. estado real:** `codigo-civil:art-2398` (numeral 4o.) — estado real: **`subunidad_inexistente`**
- **Cita literal verificada:** «juntamente con los créditos del Estado a los que se refiere el numeral 4o. del Artículo 2398 del Código Civil.»
- **Análisis:** El art. 450 de la Ley de Compañías (vigente) equipara las contribuciones adeudadas a la Superintendencia a los créditos privilegiados del «numeral 4o. del Artículo 2398 del Código Civil»; sin embargo, en la Codificación 2005 del Código Civil vigente el `art-2398` regula la prescripción adquisitiva de dominio y carece de numerales (`∅`), pues los créditos de primera clase fueron renumerados al `art-2374`.
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM21_subunidad` (`decide +kernel`)

#### `RM22` — `ley-organica-del-servicio-exterior` (`art-128`)
- **Norma origen:** Ley Orgánica del Servicio Exterior (`ley-organica-del-servicio-exterior`, `art-128`, estado `vigente`, índice `128`)
- **Canal de descubrimiento:** `ext_subunidad`
- **Destino esperado vs. estado real:** `ley-organica-del-servicio-publico:art-30` (literal c)) — estado real: **`subunidad_inexistente`**
- **Cita literal verificada:** «Exceptúase de esta disposición el literal c) del Art. 30 de la Ley Orgánica del Servicio Público.»
- **Análisis:** El art. 128 de la Ley Orgánica del Servicio Exterior (vigente) exceptúa del régimen común de deberes, derechos y prohibiciones «el literal c) del Art. 30 de la Ley Orgánica del Servicio Público»; pero el `art-30` de la LOSEP vigente regula las comisiones de servicios con remuneración en cinco párrafos sin literales (`∅`) (remanente numérico de la derogada LOSCCA).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM22_subunidad` (`decide +kernel`)

#### `RM23` — `ley-de-camaras-de-comercio` (`art-8`)
- **Norma origen:** Ley de Cámaras de Comercio (`ley-de-camaras-de-comercio`, `art-8`, estado `vigente`, índice `7`)
- **Canal de descubrimiento:** `ext_subunidad`
- **Destino esperado vs. estado real:** `codigo-de-comercio:art-3` (numerales 8 y 16) — estado real: **`subunidad_inexistente`**
- **Cita literal verificada:** «con excepción de los actos puntualizados en los numerales 8 y 16 del Art. 3 del Código de Comercio.»
- **Análisis:** El art. 8 lit. u) de la Ley de Cámaras de Comercio (vigente) excluye los actos de comercio «puntualizados en los numerales 8 y 16 del Art. 3 del Código de Comercio»; sin embargo, en el Código de Comercio vigente (2019) el `art-3` enumera únicamente principios rectores en literales `a)`–`j)` sin numerales (`∅`), habiéndose trasladado los actos de comercio al `art-8` (en literales `a)`–`s)`).
- **Testigo Z3 5.5.0:** `pertenencia_subunidad_activa` (base=`UNSAT`, mutacion_restauracion_subunidad=`SAT`, contramutacion_subunidad_ajena=`UNSAT`)
- **Teorema Lean 4:** `LeyesEc.Fase4.f4_RM23_subunidad` (`decide +kernel`)

## 4. Frontera de confianza formal (Kernel Lean 4 vs. Python + Z3)

Para máxima transparencia metodológica, se explicita exactamente qué verifica cada capa:

| Propiedad | Capa que la certifica | Mecanismo |
| --- | --- | --- |
| Existencia y estado `.vigente` del origen en `LeyesEc.Corpus.<shard>` | **Kernel Lean 4** | `unidadVigenteEn` (`decide +kernel`) |
| Ausencia total o estado `.derogado` del destino en `LeyesEc.Corpus.<shard>` | **Kernel Lean 4** | `unidadAusenteEn` (`unidadAusenteEn_sound`) / `unidadInactivaEn` |
| Adyacencia `idxAdj + 1 = idxOrig` y desplazamiento `idxHist < idxAdj` en `LeyesEc.Corpus.<shard>` | **Kernel Lean 4** | `esRelativaDesfasada` (`esRelativaDesfasada_desplaza`) |
| Ausencia/derogación en conjuntos de subunidades, unicidad y correspondencia 1-a-1 catálogo↔tablas | **Kernel Lean 4** | `esRemisionSubunidadRota_sound`, `fase4a_aristas_unicas`, `fase4a_correspondencia_completa` |
| Desglose exacto de los 97 previos (`97 + 23 = 120`) | **Kernel Lean 4** | `previos_a1_a6_suma_97`, `fase4a_acumulado_exacto` |
| Extracción verbatim de citas, descubrimiento 420/420 y trazabilidad barrido→RM | **Python (`-O`)** | `ejecutar_barrido_420` + `_extraer_cita_exacta` + `test_fase4_remisiones.py` |
| Parseo de subunidades, ámbito jerárquico (`RM11` num. 1) y contraste de anclas temáticas (`anclaEnAdj`, `anclaEnHist`) | **Python (`-O`) + Z3 5.5.0** | `extraer_numerales`, `extraer_literales_y_derogados`, mutaciones y contramutaciones aisladas |
| Operatividad jurídica y correspondencia con el corpus consolidado | **Auditoría manual + revisión independiente GPT-6.3-Astra** | Inspección literal completa y poda conservadora (0 falsos positivos dentro del corpus) |

## 5. Verificación explícita de no duplicación contra los 97 hallazgos previos

- **Identificadores históricos cargados y verificados:** **97 / 97** (`R01`–`R16`, `D01`–`D02`, `T06`, `ET01`–`ET07`, `LC01`, `RC01`–`RC03`, `CR01`–`CR05`, `CI01`–`CI04`, `DI01`, `DD01`–`DD33`, `CQ01`–`CQ04`, `CD01`–`CD02`, `CC01`, `EA01`–`EA17`).
- **Hallazgos previos de remisión/correspondencia indexados por arista estructurada:** **48** (`48` aristas, incluyendo `RC01`–`RC03`, `CR01`–`CR05`, `CI01`–`CI04`, `DI01`, `DD01`–`DD33`, `EA15` y `EA16`).
- **Defectos previos no-remisión contrastados por par `(norma, articulo_id)`:** **49**.
- **Colisiones exactas de arista detectadas:** **0**.

Casos que comparten artículo origen con un hallazgo anterior pero certifican un **destino/defecto distinto**:

| Hallazgo RM | Artículo origen | Destino nuevo (Fase 4A) | Hallazgo(s) previos en mismo origen | Justificación |
| --- | --- | --- | --- | --- |
| `RM20` | `ley-organica-de-la-funcion-legislativa:art-95-2` | `codigo-organico-monetario-y-financiero:art-13-2` | `DD23` | DD23 certifica la remisión al `art-47-3` (derogado) del COMF; RM20 certifica la remisión al `art-13-2` (inexistente) del COMF. |

## 6. Tabla de candidatos descartados clasificados por motivo

| Categoría | Norma(s) | Origen(es) | Destino examinado | Motivo exacto del descarte |
| --- | --- | --- | --- | --- |
| `desfase_relativo_disputable` | codigo-organico-general-de-procesos | art-371 | art-370-a («la solicitud prevista en el artículo anterior») | Retirado tras auditoría independiente (P0-01): el art. 370-A intercalado contempla expresamente una «solicitud de ejecución», por lo que admite una lectura literal compatible con el art. 371 sin requerir la frase «título que no sea la sentencia». |
| `desfase_relativo_disputable` | codigo-organico-integral-penal | art-559 | art-558-1 («numerales 2 y 3 del artículo anterior») | Retirado tras auditoría independiente (P0-02): el art. 558.1 inmediato anterior posee vigentes los numerales 2 y 3 regulando medidas de protección, y el art. 559 no menciona expresamente acercamiento ni persecución; se clasifica como posible desfase interpretativo pendiente de historia legislativa. |
| `desfase_relativo_disputable` | codigo-tributario | art-50 | art-49-1 («en los casos del artículo anterior») | Retirado tras auditoría independiente (P0-03): el art. 49.1 regula un supuesto concreto de pago tributario y el art. 50 no restringe literalmente la consignación a pagos parciales con protesta. |
| `transitoria_condicion_no_acreditada` | ley-de-los-corredores-de-bienes-raices | disposicion-transitoria-primera | art-9 (derogado) | Retirado tras auditoría independiente (P0-04): aunque `art-9` está inequívocamente derogado, el corpus por sí solo no acredita que el Ministerio de Educación no hubiera cumplido la condición antes de su derogación. |
| `transitoria_condicion_no_acreditada` | ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos | disposicion-transitoria-segunda | art-57 (ausente; art-56 regula notificaciones electrónicas) | Retirado tras auditoría independiente (P1-01): aunque la ausencia documental de `art-57` es exacta (el articulado concluye en `art-56`), la operatividad actual de la condición «cuando la infraestructura de la Función Judicial lo permita» no queda acreditada únicamente desde el corpus. |
| `artefacto_parser_normalizacion` | ley-de-companias | art-317-innum-75 | art-17a / art-17b | `lean_citas` normalizó «17A» y «17B» sin guion; ambos existen y están vigentes como `art-17-a` y `art-17-b`. |
| `artefacto_parser_normalizacion` | codigo-organico-de-planificacion-y-finanzas-publicas | disposicion-transitoria-decima-cuarta | codigo-civil:art-1-486 | El punto en «Art. 1.486» es separador de miles; `codigo-civil:art-1486` existe y está vigente (obligaciones civiles y meramente naturales). |
| `artefacto_parser_normalizacion` | codigo-organico-monetario-y-financiero | libro-iii-ley-general-de-seguros-codific--art-58 | art-56 (literales f, g) | La remisión interna corresponde al `libro-iii-ley-general-de-seguros-codific--art-56` (que sí contiene literales `a)`–`h)`), no al `art-56` del Libro I. |
| `artefacto_parser_normalizacion` | codigo-civil / ley-de-situacion-militar-y-ascenso / ley-organica-de-educacion-superior / ley-de-la-comision-de-control-civico-de-la-corrupcion / ley-organica-del-servicio-publico-de-energia-electrica / codigo-organico-de-planificacion-y-finanzas-publicas | art-534 / art-76 / art-21 y DT29 / art-18 / art-25-1 / art-177-innum-16 | subunidades con ordinal `7o.-`, `; y, n)`, `A.`/`B.` o `1,Estados` | Todas las subunidades citadas existen efectivamente en el texto literal vigente del artículo destino (confirmadas al leer el texto completo). |
| `artefacto_parser_normalizacion` | ley-organica-de-educacion-superior / ley-organica-de-transporte-terrestre-transito-y-seguridad-vial | disposicion-general-quinta-2 / disposicion-transitoria-sexagesima-novena | disposicion-reformatoria-* | Los textos consolidados de estas leyes omiten las disposiciones reformatorias de leyes modificatorias ajenas; no constituye defecto normativo del articulado vigente. |
| `referencia_externa_o_abreviatura_valida` | codigo-de-la-ninez-y-adolescencia | art-252 | codigo-organico-de-la-funcion-judicial:art-105-2 | «artículo 105.2 del COFJ» corresponde por contexto sancionatorio pecuniario al numeral 2 del `art-105` del COFJ (sanción pecuniaria hasta el 10 % de la remuneración). |
| `referencia_externa_o_abreviatura_valida` | ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social | art-10 | art-232 (omisión de la palabra «Constitución») | «artículo 232 de la República del Ecuador» omite la palabra «Constitución» (refiere al art. 232 CRE sobre conflicto de intereses), no a un artículo inexistente de la LBIESS. |
| `texto_citado_reforma_o_derogatoria` | leyes-reformatorias-y-codificaciones (Simplificación Tributaria, Desarrollo Económico, Equilibrio Finanzas, Fomento Productivo, Reactivación, Ciberseguridad, Incentivos, Reforma Tributaria art. 62, LRTI art. 121, COFJ DT Única, etc.) | artículos reformatorios/derogatorios y textos entrecomillados | artículos de la ley reformada citados dentro de comillas o cláusulas «Deróganse/Sustitúyase» | No son remisiones operativas internas de la ley reformatoria sino texto inserto en otro cuerpo legal o cláusulas derogatorias/reformatorias expresas. |
| `inconstitucionalidad_o_derogacion_parcial` | codigo-civil / codigo-de-la-ninez-y-adolescencia / ley-organica-de-regulacion-y-control-del-poder-de-mercado / ley-organica-del-servicio-publico / ley-de-las-camaras-de-la-construccion / ley-de-camaras-provinciales-de-turismo / ley-organica-de-la-procuraduria-general-del-estado / ley-de-regimen-tributario-interno / ley-de-seguridad-social / ley-notarial / codigo-organico-integral-penal | múltiples artículos vigentes | CC arts. 479, 480, 484, 485, 518, 577, 2219, 2409; CNA art. 106; LORCPM art. 28; LOSEP art. 24-innum-1; Construcción art. 6; Turismo art. 6; LOPGE art. 3; LRTI art. 36; LSS arts. 2 y 103; Ley Notarial art. 18; COIP art. 150 | El corpus marca el estado de la unidad por expulsión/modulación parcial de una frase o inciso (p. ej. Sentencias CCE 10-24-IN/25, 28-15-IN/21, 99-22-IN/26, 002-09-SAN-CC, Res. 0038-2007-TC), pero el contenido sustantivo al que remite el artículo origen sigue vigente y operativo. |
| `transitoria_historica_agotada` | codigo-de-la-ninez-y-adolescencia / ley-organica-de-transporte-terrestre-transito-y-seguridad-vial / ley-para-la-transformacion-economica-del-ecuador-ley-trole-i / codigo-organico-monetario-y-financiero / ley-organica-de-simplificacion-y-progresividad-tributaria / ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal / ley-organica-para-el-equilibrio-de-las-finanzas-publicas / ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete | CNA DT 14.ª (30 días, 2003); LOTTTSV DT 58.ª (180 días, 2021); Trole I DT 12.ª, 17.ª, 2000-10 1.ª/2.ª/4.ª (dolarización 2000); COMF DT 8.ª (90 días, 2014); LOSPT DT 8.ª (ejercicios 2019-2020); LODE DT 13.ª (vigencia 2023); LOEFP DT 1.ª y 9.ª (2016-2019); LRETE DT 15.ª (juicios previos a 1993) | artículos históricos o derogados en horizontes ya consumados | Disposiciones transitorias con plazo fijo histórico ya vencido o referencia meramente retrospectiva a regímenes fenecidos. |
| `posible_artefacto_formato_corpus` | ley-organica-de-comunicacion | art-109 | art-108 (numeral 1) | El `art-108` en el corpus presenta las dos modalidades de adjudicación como párrafos sin numerar tras «bajo las siguientes modalidades:»; al no disponerse del facsímil PDF oficial de la reforma 2019 en `fuentes/` para descartar pérdida de viñetas de lista ordenada en la fuente base, se descarta por estándar de cero falsos positivos. |
| `desfase_sin_conflicto_tematico` | ley-de-companias | art-190 | art-190-1 («el artículo siguiente») | El `art-190` remite a la solemnización de la partición de acciones «de acuerdo con el artículo siguiente», y el `art-190-1` regula exactamente dicha solemnización ante Notario Público o Juez de lo Civil. |
| `sin_hueco_por_clausula_general_o_excepcion` | codigo-organico-del-ambiente / ley-organica-de-ordenamiento-territorial-uso-y-gestion-de-suelo / ley-organica-para-fomentar-la-produccion-comercializacion-indust / ley-organica-para-la-racionalizacion-reutilizacion-y-reduccion-d | COA arts. 317-318 -> 320; LOOTUGS art. 109 -> 108; Leche art. 47 -> 35; Plásticos art. 21 -> 19 | catálogos de sanciones/infracciones | Los supuestos no citados explícitamente están cubiertos por la regla general del encabezado (COA multa económica / LOOTUGS 50–100 SBU) o cláusula residual expresa (Plásticos art. 21 lit. c num. 3); no constituyen huecos sancionatorios reales. |
| `duplicado_o_exclusion_bloque_previo` | ley-de-seguridad-social / ley-notarial / ley-del-registro-unico-de-contribuyentes / ley-para-la-transformacion-economica-del-ecuador-ley-trole-i / ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete / ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social | exclusiones documentadas de Bloque 1 (LSS arts. 61 y 170; Ley Notarial art. 49-innum-2; RUC art. 21; Trole I art. 102; LRETE art. 162-innum-2; BIESS DT 3.ª) + 97 hallazgos previos | ya cubiertos o descartados por causa jurídica en Bloques 1–3F | Excluidos automáticamente para preservar 0 duplicaciones respecto de los 97/97 hallazgos previos y consistencia con exclusiones jurídicas ya dictaminadas. |
