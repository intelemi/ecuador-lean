# Reglas unificadas, auditoría Z3 y conflictos probados en Lean 4 (Paso 2B)

- **Huella determinista del corpus (`corpus/normas.jsonl`):** `2f1dd56f5159`
- **Huella determinista del índice de reglas (`reglas/indice.jsonl`):** `40a518956582`
- **Solver SMT:** Z3 `5.5.0` (aritmética racional exacta `z3.Real` / `z3.Q`, `core.minimize = true`)
- **Toolchain Lean 4:** `leanprover/lean4:v4.36.0` (núcleo puro, sin Mathlib, **0 `sorry`**, **0 axiomas personalizados**, **0 `native_decide`**)
- **Generadores deterministas:** `scripts/generar_reglas.py` → `scripts/auditar_conflictos_z3.py` → `scripts/generar_lean_reglas.py` (rutas 100 % relativas, cero servicios externos)
- **Total de teoremas del núcleo en `LeyesEc.Reglas`:** **97**

## 1. Cobertura y distribución del IR unificado (`reglas/`)

- **Normas vigentes cubiertas (`reglas_cobertura_420` + `reglas_slugs_identicos_al_corpus`):** **420 / 420** (100 %)
- **Unidades del corpus cubiertas:** **31.380**
- **Reglas totales emitidas (esquema exacto de 15 campos, `cita_literal in texto` 100 %):** **36.211**
- **Reglas cuantitativas compiladas (L2–L3, todas con frontera verificada en Lean):** **11.063**
- **Reglas deónticas y estructurales (L2–L3):** **8.415**
- **Abstenciones explícitas L4 (`indeterminado_l4`, nunca enviadas a Z3):** **16.733** (`l4_entradas_z3 = 0`)

| Nivel | Clase (`clase`) | Reglas |
| --- | --- | ---: |
| L2–L3 (cuantitativo) | `plazo` | 6.722 |
| L2–L3 (cuantitativo) | `porcentaje_tarifa` | 2.152 |
| L2–L3 (cuantitativo) | `sancion` | 1.232 |
| L2–L3 (cuantitativo) | `umbral` | 957 |
| L2–L3 (deóntico/estructural) | `obligacion` | 3.568 |
| L2–L3 (deóntico/estructural) | `vigencia` | 3.570 |
| L2–L3 (deóntico/estructural) | `prohibicion` | 685 |
| L2–L3 (deóntico/estructural) | `competencia` | 402 |
| L2–L3 (deóntico/estructural) | `definicion` | 190 |
| L4 (abstención explícita) | `indeterminado_l4` | 16.733 |

## 2. Verificación masiva de frontera (`LeyesEc.Reglas.Frontera`)

- **Shards compilados:** 23 (`LeyesEc/Reglas/Frontera/F000.lean` .. `F022.lean`)
- **Reglas cuantitativas verificadas (`reglas_frontera_resumen_total`):** **11.063** (igualdad certificada con `resumenIndiceReglas.cuantitativas` en `reglas_frontera_iguala_cuantitativas`)
- **Puntos de frontera probados por el kernel (`v - 1`, `v`, `v + 1` escalados):** **35.787**
- **Reglas con región excluida (`excluye = true`) verificadas con complemento exacto:** **4**

## 3. Resumen de inconsistencias probadas por Z3 y Lean 4 (`LeyesEc.Reglas.Conflictos`)

| Categoría | Cantidad | Estado Z3 / Lean 4 |
| --- | ---: | --- |
| Conflictos normativos reales en pares comparables (`R01`–`R16`) | **16** | Probados en Z3 y kernel Lean 4 |
| Discordancias internas letras vs. cifras (`D01`–`D02`) | **2** | Detección automática + prueba `decide +kernel` |
| Rangos cuantitativos invertidos (`val_min > val_max`) | **0** | Barrido Z3 100 % limpio sobre 11.063 reglas |
| Discontinuidades aritméticas en tablas de tramos progresivos (`T06`) | **1** | Detección automática Z3 + prueba `decide +kernel` |
| **Total de inconsistencias reales certificadas** | **19** | Balance probado en `conflictos_balance_reales` |
| Casos abiertos solo en el punto frontera (`A01`) | **1** | Unicidad de discrepancia probada con `omega` |
| Tablas de tramos progresivos auditadas (`T01`–`T09`) | **9** | 9/9 sin huecos ni solapes estrictos |

## 4. Catálogo de conflictos reales certificados

### 4.1 Pares normativos (`R01`–`R16`)

#### R01. Edad mínima del adoptante (Código Civil vs. Código de la Niñez y Adolescencia)

- **Alcance:** `entre_normas` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R01`
- **Resumen:** Para adoptar a un menor, el Código Civil exige que el adoptante sea mayor de 30 años y el Código de la Niñez y Adolescencia mayor de 25; una persona entre 25 y 30 años cumple una norma y no la otra, sin cláusula expresa de coordinación entre ambos códigos.
- **Regla A (`codigo-de-la-ninez-y-adolescencia:art-159:001`, Art. 425 rango 4):** «Ser mayores de veinticinco años;»
- **Regla B (`codigo-civil:art-316:001`, Art. 425 rango 4):** «que sea mayor de treinta años, y tenga, por los menos, catorce años más que el menor adoptado.»

#### R02. Edad máxima de la persona adoptable (Código Civil vs. Código de la Niñez y Adolescencia)

- **Alcance:** `entre_normas` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R02`
- **Resumen:** Para la adopción, el Código Civil considera menor al que no cumple 21 años y el Código de la Niñez y Adolescencia restringe la adopción general a menores de 18 años; una persona entre 18 y 20 años fuera de los supuestos tasados es adoptable según una norma y no según la otra.
- **Regla A (`codigo-civil:art-314:001`, Art. 425 rango 4):** «Sólo para los efectos de la adopción se tendrá como menor de edad al que no cumple 21 años.»
- **Regla B (`codigo-de-la-ninez-y-adolescencia:art-157:001`, Art. 425 rango 4):** «Sólo pueden ser adoptadas personas menores de dieciocho años.»

#### R03. Duración máxima del contrato de aprendizaje artesanal (Código del Trabajo arts. 157 y 168)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R03`
- **Resumen:** Dentro del mismo Capítulo VIII del Código del Trabajo, el art. 157 limita el contrato general de aprendizaje a un año (reservando dos años a adolescentes en trabajo artesanal), mientras el art. 168 fija una duración máxima de dos años en trabajo artesanal sin restringir el primer inciso a adolescentes.
- **Regla A (`codigo-del-trabajo:art-168:002`, Art. 425 rango 4):** «No podrán exceder del diez por ciento del número de trabajadores de la empresa, tendrán una duración máxima de dos años en caso de trabajo artesanal y de seis meses en el trabajo industrial u otro tipo de trabajo, como establece el artículo 90 del Código de la Niñez y Adolescencia, y la remuneración no será inferior al ochenta por ciento de la que corresponda para el tipo de trabajo, arte u»
- **Regla B (`codigo-del-trabajo:art-157:001`, Art. 425 rango 4):** «Contrato de aprendizaje es aquel en virtud del cual una persona se compromete a prestar a otra, por tiempo determinado, el que no podrá exceder de un año, sus servicios personales, percibiendo, a cambio, la enseñanza de un arte, oficio, o cualquier forma de trabajo manual y el salario convenido.»

#### R04. Base de posturas en primer señalamiento de remate tributario (Código Tributario arts. 185 y 188)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R04`
- **Resumen:** En el primer señalamiento del remate coactivo tributario, el art. 185 fija la base de las posturas en el 75 % del avalúo, mientras el art. 188 solo declara inadmisibles las que ofrezcan menos de las dos terceras partes (200/3 %); una postura entre 66,67 % y 75 % queda bajo la base del art. 185 sin ser inadmisible según el art. 188.
- **Regla A (`codigo-tributario:art-188:002`, Art. 425 rango 3):** «tampoco las que, en el primer señalamiento, ofrezcan menos de las dos terceras partes del avalúo de los bienes a rematarse, o la mitad en el segundo, ni las que fijen plazos mayores de cinco años para el pago del precio.»
- **Regla B (`codigo-tributario:art-185:001`, Art. 425 rango 3):** «La base para las posturas será del 75% del avalúo de los bienes a rematarse en el primer señalamiento;»

#### R05. Plazo máximo para conformar regiones autónomas (Constitución vs. COOTAD)

- **Alcance:** `entre_normas` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R05`
- **Resumen:** La Disposición Transitoria Primera de la Constitución (rango 1, Art. 425 CRE) dispone que el plazo para la conformación de regiones autónomas en ningún caso excederá de 8 años, mientras la Disposición Transitoria Tercera del COOTAD (código orgánico, rango 3) lo fija en un máximo de 20 años.
- **Regla A (`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:disposicion-transitoria-tercera:001`, Art. 425 rango 3):** «Conclusión del proceso de regionalización.- El plazo máximo para la conformación de regiones será de veinte años.»
- **Regla B (`constitucion-de-la-republica-del-ecuador:disposicion-transitoria-primera:003`, Art. 425 rango 1):** «Esta ley fijará el plazo para la conformación de regiones autónomas, que en ningún caso excederá de ocho años.»

#### R06. Multa por inobservancia de instrucciones de la administración tributaria (Código Tributario vs. LRTI)

- **Alcance:** `entre_normas` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R06`
- **Resumen:** Por la inobservancia de leyes, reglamentos, jurisprudencia obligatoria e instrucciones administrativas, el Código Tributario (código orgánico) establece multa de 30 a 1.500 USD, mientras la LRTI (ley ordinaria, rango inferior) sanciona la misma conducta en el SRI con 23,68 a 473,68 USD.
- **Regla A (`ley-de-regimen-tributario-interno:art-111:002`, Art. 425 rango 4):** «La inobservancia de las leyes, reglamentos, jurisprudencia obligatoria e instrucciones de la administración será sancionada con multa de 23,68 USD a 473,68 USD, y al doble de estas sanciones en caso de reincidencia, que será impuesta por el Director General del Servicio de Rentas Internas.»
- **Regla B (`codigo-tributario:art-103:001`, Art. 425 rango 3):** «La inobservancia de las leyes, reglamentos, jurisprudencia obligatoria e instrucciones escritas de la administración, será sancionada con multa de treinta dólares de los Estados Unidos de América (30 USD) a mil quinientos dólares de los Estados Unidos de América (1.500 USD).»

#### R07. Multa máxima por no entrega de información financiera (LRTI art. 106 vs. Ley de Reactivación Económica DG 1.ª)

- **Alcance:** `entre_normas` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R07`
- **Resumen:** La Disposición General Primera de la Ley Orgánica para la Reactivación de la Economía remite a la multa máxima del segundo inciso del art. 106 de la LRTI fijándola explícitamente en 250 RBU, mientras el art. 106 reformado establece un rango de 100 hasta 500 RBU sin actualizar la remisión.
- **Regla A (`ley-de-regimen-tributario-interno:art-106:002`, Art. 425 rango 4):** «organizaciones del sector financiero popular y solidario, sujetas al control de la Superintendencia de Economía Popular y Solidaria que no cumplan cabal y oportunamente con la entrega de la información requerida por cualquier vía por el Servicio de Rentas Internas, serán sancionadas con una multa de 100 hasta 500 remuneraciones básicas unificadas del trabajador en general por cada requerimiento.»
- **Regla B (`ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-primera:001`, Art. 425 rango 3):** «respecto a cuentas financieras de no residentes y sus respectivas investigaciones para la transparencia fiscal internacional, será sancionado con la multa máxima por incumplimientos de entrega de información prevista en el segundo inciso del artículo 106 de la Ley de Régimen Tributario Interno, esto es con 250 remuneraciones básicas unificadas del trabajador en general por cada requerimiento.»

#### R08. Porcentaje máximo de aprendices en empresas industriales (Código del Trabajo arts. 165 y 168)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R08`
- **Resumen:** En el Capítulo VIII del Código del Trabajo, el art. 165 permite en empresas industriales hasta el 15 % de aprendices sobre el total de trabajadores, mientras el art. 168 fija un tope general del 10 %; entre 10 % y 15 % una disposición lo admite y la otra lo prohíbe.
- **Regla A (`codigo-del-trabajo:art-165:002`, Art. 425 rango 4):** «En toda empresa industrial, manufacturera, fabril o textil, deberá admitirse, por lo menos, el cinco por ciento de aprendices y cuando más el quince por ciento sobre el número total de trabajadores.»
- **Regla B (`codigo-del-trabajo:art-168:001`, Art. 425 rango 4):** «No podrán exceder del diez por ciento del número de trabajadores de la empresa, tendrán una duración máxima de dos años en caso de trabajo artesanal y de seis meses en el trabajo industrial u otro tipo de trabajo, como establece el artículo 90 del Código de la Niñez y Adolescencia, y la remuneración no será inferior al ochenta por ciento de la que corresponda para el tipo de trabajo, arte u»

#### R09. Cuota de trabajadores mayores de 40 años (Código del Trabajo art. 42.3)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `insatisfacible` · **Z3:** `UNSAT(A ∧ B)` · **Teorema Lean:** `conf_R09`
- **Resumen:** Contradicción interna en el art. 42.3 del Código del Trabajo: ordena mantener exactamente el 1 % de la nómina con trabajadores mayores de 40 años y en la oración inmediata exige que dicha obligación no sea menor del 4 %, haciendo insatisfacible el cumplimiento simultáneo de ambas cotas.
- **Regla A (`codigo-del-trabajo:art-42-3:002`, Art. 425 rango 4):** «Cuando mantenga el empleador más de 25 trabajadores deberá mantener el 1% del total de su nómina a trabajadores de más de 40 años de edad, observando los principios de equidad de género y diversidad.»
- **Regla B (`codigo-del-trabajo:art-42-3:004`, Art. 425 rango 4):** «Dicha obligación no podrá ser menor del cuatro por ciento de la totalidad de sus trabajadores.»

#### R10. Pensión de viudedad para único derechohabiente (Ley de Seguridad Social de la Policía Nacional arts. 33 y 41)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `insatisfacible` · **Z3:** `UNSAT(A ∧ B)` · **Teorema Lean:** `conf_R10`
- **Resumen:** Cuando el cónyuge o conviviente sobreviviente es el único beneficiario, el art. 33 fija su pensión en el 60 % de la renta del causante y el art. 41 la fija en el 75 % de la pensión nominal de retiro o invalidez, siendo ambas cuotas simultáneamente incompatibles.
- **Regla A (`ley-de-seguridad-social-de-la-policia-nacional:art-33:003`, Art. 425 rango 4):** «El viudo o la viuda o el o la sobreviviente de la unión de hecho, reconocida legalmente, cuando sea único o única beneficiaria de la pensión de viudedad, percibirá el 60% de la renta que le corresponde al causante.»
- **Regla B (`ley-de-seguridad-social-de-la-policia-nacional:art-41:002`, Art. 425 rango 4):** «Cuando al fallecimiento del causante el grupo familiar esté constituido por un derechohabiente, su pensión será igual al setenta y cinco por ciento (75%) de la pensión nominal de retiro o invalidez originada por el causante.»

#### R11. Término vs. plazo de dos días para audiencia de medidas cautelares (Ley Orgánica de Extinción de Dominio arts. 23 y 35)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `plazo_vs_termino` · **Z3:** `UNSAT(5 == 7)` · **Teorema Lean:** `conf_R11`
- **Resumen:** Para la convocatoria judicial a audiencia sobre medidas cautelares en investigación patrimonial, el art. 23 establece un término de 2 días hábiles y el art. 35 un plazo de 2 días calendario; ante un inicio en jueves, el plazo vence en sábado y el término en lunes.
- **Regla A (`ley-organica-de-extincion-de-dominio:art-23:001`, Art. 425 rango 3):** «En el desarrollo de esta fase, la o el Fiscal, de oficio podrá solicitar las medidas cautelares determinadas en esta Ley, a la o el juez competente, quien convocará a audiencia en el término de dos días contados a partir de presentada la solicitud, a efectos de resolver sobre la misma.»
- **Regla B (`ley-organica-de-extincion-de-dominio:art-35:001`, Art. 425 rango 3):** «Una vez recibida la solicitud, la jueza o juez competente dentro del plazo de dos (2) días convocará a audiencia en la cual resolverá sobre la petición de medida cautelar.»

#### R12. Término del CNE para admitir o negar solicitud de revocatoria (LOPC arts. 25 innumerado 1 y 27)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `asimetria` · **Z3:** `SAT(A ∧ ¬B)` · **Teorema Lean:** `conf_R12`
- **Resumen:** En la Ley Orgánica de Participación Ciudadana, el art. 25 innumerado 1 otorga al CNE un término de 7 días hábiles para admitir o negar la solicitud de revocatoria, mientras el art. 27 otorga un término de hasta 15 días hábiles para resolver su admisión a trámite.
- **Regla A (`ley-organica-de-participacion-ciudadana:art-27:001`, Art. 425 rango 3):** «atendidos estos requisitos, dentro del término de quince días, el Consejo Nacional Electoral resolverá la admisión a trámite de la solicitud presentada procediendo a entregar los formularios para la recolección de firmas.»
- **Regla B (`ley-organica-de-participacion-ciudadana:art-25-innum-1:002`, Art. 425 rango 3):** «El CNE tendrá un término de siete días para admitir o negar la solicitud de revocatoria presentada.»

#### R13. Solapamiento falta leve vs. falta grave por pérdida de material (Ley de Personal y Disciplina FFAA arts. 194 y 195)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `solape_mutuo` · **Z3:** `SAT(A ∧ B)` · **Teorema Lean:** `conf_R13`
- **Resumen:** La pérdida injustificada de material o equipo en dotación se tipifica como falta leve si el valor no excede de 1 SBU (art. 194) y como falta grave si excede el 15 % de 1 SBU (art. 195); todo valor en el intervalo (0,15, 1] SBU satisface simultáneamente ambos tipos disciplinarios excluyentes.
- **Regla A (`ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-194:002`, Art. 425 rango 3):** «Perder, de manera injustificada, material y equipo asignado en dotación o bajo su cargo, siempre que el valor no exceda de un salario básico unificado del trabajador;»
- **Regla B (`ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-195:002`, Art. 425 rango 3):** «Perder, de manera injustificada, material y equipo asignado en dotación o bajo su cargo, siempre que el valor exceda el 15% de un salario básico unificado;»

#### R14. Prescripción de acciones civiles por competencia desleal (Ley contra la Competencia Desleal arts. 41 y 73)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `insatisfacible` · **Z3:** `UNSAT(A ∧ B)` · **Teorema Lean:** `conf_R14`
- **Resumen:** La Ley Orgánica de Regulación contra la Competencia Desleal fija en el art. 41 una prescripción de 4 años desde el acto para iniciar acciones civiles por competencia desleal, pero el art. 73 las declara prescritas en cualquier caso a los 3 años desde la conducta.
- **Regla A (`ley-organica-de-regulacion-contra-la-competencia-desleal:art-41:001`, Art. 425 rango 3):** «de las personas a presentar las peticiones de inicio de procedimientos administrativos por actos de competencia desleal agravadas ante la Superintendencia de Competencia Económica o de iniciar las acciones jurisdiccionales ante el juez de lo civil por actos de competencia desleal, prescribe en el plazo de cuatro (4) años contados desde el día en que se produjo el acto de competencia desleal.»
- **Regla B (`ley-organica-de-regulacion-contra-la-competencia-desleal:art-73:002`, Art. 425 rango 3):** «y, en cualquier caso, por el transcurso de tres años desde el momento de la realización de la conducta.»

#### R15. Plazo del CNE para remitir expediente de apelación de candidaturas al TCE (Código de la Democracia arts. 103 y 269)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `insatisfacible` · **Z3:** `UNSAT(A ∧ B)` · **Teorema Lean:** `conf_R15`
- **Resumen:** Ante la apelación de candidaturas, el art. 103 del Código de la Democracia otorga al CNE 3 días para enviar el expediente al TCE, mientras el art. 269 (que incluye expresamente la inscripción de candidatos en su numeral 2) impone un plazo máximo de 2 días.
- **Regla A (`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-103:002`, Art. 425 rango 3):** «El Consejo Nacional Electoral organizará el expediente y en el plazo de tres días lo enviará al Tribunal Contencioso Electoral el cual tendrá un plazo máximo de quince días para resolver.»
- **Regla B (`ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-269:002`, Art. 425 rango 3):** «Los órganos administrativos electorales, sin calificar el recurso, deberán remitir al Tribunal Contencioso Electoral el expediente íntegro y original, dentro del plazo máximo de dos días.»

#### R16. Inversión de unidades en escala progresiva de sanciones (Ley Orgánica Amazónica art. 41.3)

- **Alcance:** `misma_norma` · **Tipo de prueba:** `inversion_unidades` · **Z3:** `UNSAT(sbu > 2 ∧ ¬(6 < 3 * sbu))` · **Teorema Lean:** `conf_R16`
- **Resumen:** En la tabla progresiva de sanciones para personas naturales del art. 41.3, el tramo intermedio (200.001 a 400.000 USD) impone 3 SBU, pero el tramo superior (400.001 USD en adelante) fija 6 USD; para todo SBU > 2 USD el tramo superior sanciona estrictamente menos que el inferior.
- **Regla A (`ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:005`, Art. 425 rango 3):** «De 200.001 a 400.000 USD. 3 SBU;»
- **Regla B (`ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3:007`, Art. 425 rango 3):** «De 400.001 USD en adelante, 6 USD.»

### 4.2 Discordancias internas letras vs. cifras (`D01`–`D02`)

#### D01. Ley Orgánica de Transporte Terrestre, Tránsito y Seguridad Vial (`disposicion-transitoria-cuadragesima-octava`)

- **Regla:** `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-octava:001` · **Z3:** `UNSAT(130 == 180)` · **Teorema Lean:** `disc_D01`
- **Cita literal:** «(Agregada por el Art. 169 de la Ley s/n R.O. 512-5S, 10-VIII-2021).- Dentro del término de ciento ochenta (130) días siguientes a la entrada en vigencia de la presente Ley, la Agencia de Regulación y Control del Transporte Terrestre, Tránsito y Seguridad Vial en coordinación con los Gobiernos Autónomos Descentralizados levantará el registro de los títulos habilitantes, permisos y autorizaciones a»

#### D02. Ley Orgánica para la Regulación y Control del Tabaco (`disposicion-transitoria-tercera`)

- **Regla:** `ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-tercera:001` · **Z3:** `UNSAT(360 == 300)` · **Teorema Lean:** `disc_D02`
- **Cita literal:** «Los gobiernos seccionales autónomos descentralizados cantonales, expedirán, dentro de los trescientos días (360) subsiguientes a la promulgación de la presente Ley, las ordenanzas correspondientes para la adecuación de la presente Ley.»

### 4.3 Auditoría Z3 y Lean 4 de tablas de tramos progresivos (`T01`–`T09`)

| ID | Norma | Artículo | Tramos | Huecos | Solapes | Discontinuidad base |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| `T01` | `ley-de-regimen-tributario-interno` | `art-27-1` | 5 | 0 | 0 | 0 |
| `T02` | `ley-de-regimen-tributario-interno` | `art-27-1` | 4 | 0 | 0 | 0 |
| `T03` | `ley-de-regimen-tributario-interno` | `art-39-2-1` | 6 | 0 | 0 | 0 |
| `T04` | `ley-de-regimen-tributario-interno` | `art-97-6` | 5 | 0 | 0 | 0 |
| `T05` | `ley-de-regimen-tributario-interno` | `art-97-6` | 5 | 0 | 0 | 0 |
| `T06` | `ley-de-regimen-tributario-interno` | `art-97-6` | 5 | 0 | 0 | 1 |
| `T07` | `ley-organica-de-simplificacion-y-progresividad-tributaria` | `art-15` | 5 | 0 | 0 | 0 |
| `T08` | `ley-organica-de-simplificacion-y-progresividad-tributaria` | `art-15` | 4 | 0 | 0 | 0 |
| `T09` | `ley-organica-de-simplificacion-y-progresividad-tributaria` | `art-56` | 3 | 0 | 0 | 0 |

- **Hallazgo `T06` (`tabla_T06_discontinuidad_1`):** en `ley-de-regimen-tributario-interno` `art-97-6`, en la frontera de **200,000.00 USD**, el impuesto acumulado del tramo anterior es **2,797.50 USD** pero el tramo siguiente declara **2,797.52 USD** (salto aritmético de 0,02 USD).

### 4.4 Casos abiertos únicamente en el punto frontera (`A01`)

#### A01. Permanencia mínima en el exterior para persona retornada (Ley Orgánica de Movilidad Humana arts. 25 y 38)

- **Z3:** `UNIQUE_DIFF(v = 2)` · **Teoremas Lean:** `abierto_A01_difiere_en_frontera`, `abierto_A01_coincide_fuera`
- **Resumen:** El art. 25 exige haber permanecido más de 2 años en el exterior (> 2) y el art. 38 exige al menos 2 años (>= 2); ambas reglas coinciden en todo valor distinto de 2 años y discrepan exclusivamente en el punto frontera exacto v = 2.
- **Regla A (`ley-organica-de-movilidad-humana:art-25:001`):** «Haber permanecido más de dos años en el exterior y retornar de manera voluntaria o forzada.»
- **Regla B (`ley-organica-de-movilidad-humana:art-38:001`):** «La autoridad de movilidad humana otorgará el reconocimiento de persona ecuatoriana retornada a quienes hayan permanecido en el exterior por al menos dos (2) años en forma ininterrumpida, y lo acrediten mediante el certificado de movimiento migratorio o declaración juramentada, según el caso.»

## 5. Garantías de verificación y reproducibilidad

- **Pruebas positivas:** `lean/pruebas/reglas-control.lean` y `lean/pruebas/reglas-axiomas.lean` (`#print axioms`: 0 `sorryAx`, 0 `Lean.ofReduceBool`, 0 `Lean.trustCompiler`, 0 axiomas personalizados).
- **Pruebas negativas sembradas (`lean/pruebas/sembrada-reglas-*.lean`):** 4 pruebas que introducen defectos controlados (conflicto falso sobre cotas compatibles, frontera estricta invertida, `excluye = true` invertido y equivalencia falsa plazo = término); todas son rechazadas por el kernel de Lean.
- **Reproducibilidad:** la ejecución repetida de `scripts/generar_reglas.py`, `scripts/auditar_conflictos_z3.py` y `scripts/generar_lean_reglas.py` produce exactamente los mismos bytes (`git diff` vacío).
