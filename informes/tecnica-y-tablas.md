# Auditoría profunda de tablas, escalas y técnica legislativa sobre las 420 leyes vigentes (Bloque 1)

- **Huella determinista del corpus (`corpus/normas.jsonl`):** `2f1dd56f5159`
- **Normas vigentes auditadas (0 `pendiente_facsimil_oficial`: 102 `oficial_verificada` + 318 `consolidado_depurado`):** **420 / 420**
- **Solver SMT:** Z3 `5.5.0` (aritmética entera y racional exacta; todas las comprobaciones sin `assert`, compatibles con `python3 -O`)
- **Toolchain Lean 4:** `leanprover/lean4:v4.36.0` (`LeyesEc.Tecnica`, `decide +kernel`, **0 `sorry`**, **0 `native_decide`**, **0 axiomas custom**)
- **Total de teoremas nuevos del núcleo en `LeyesEc.Tecnica`:** **78**
- **Generadores deterministas:** `scripts/auditar_tecnica_y_tablas.py` → `scripts/generar_lean_tecnica.py` (rutas 100 % relativas, cero servicios externos)

## 1. Resumen de hallazgos nuevos certificados (Z3 + Lean 4)

> **Nota metodológica sobre alcance y unidad de conteo:** Cada hallazgo representa una evidencia individual verificada (p. ej., `DD11`–`DD13` son tres destinos derogados citados desde una misma oración de `codigo-tributario art-287`). Los barridos de discordancias letras-vs-cifras, autociclos, citas relativas rotas y dependencias muertas recorren automáticamente los 31.380 artículos de las 420 normas; las tablas/escalas (`ET01`–`ET07`, `EL01`–`EL10`), repartos (`RP01`–`RP10`) y subreferencias (`CI01`–`CI04`) constituyen catálogos extraídos dinámicamente desde el texto literal completo tras exploración masiva de las 420 normas.

| Categoría | Cantidad | Método y verificación formal |
| --- | ---: | --- |
| Defectos o ambigüedades en tablas y escalas (`ET01`–`ET07`) | **7** | Extracción dinámica + Z3 + `LeyesEc.Tecnica.TablasEscalas` |
| Repartos porcentuales rotos en catálogo verificado (`RP01`–`RP10`) | **0** | 10 repartos extraídos dinámicamente suman 100 % en Z3 y Lean 4 |
| Discordancias letras vs. cifras nuevas (barrido 420 leyes, todas las unidades) | **1** | Barrido automático 420 leyes + Z3 + Lean 4 (además detecta 2 ya certificadas en Paso 2B) |
| Referencias circulares vacías (`RC01`–`RC03`) | **3** | Grafo `lean_citas` (13 autociclos inspeccionados) + `aristasAutorref` en Lean 4 |
| Citas relativas rotas (`artículo anterior/precedente/siguiente` → unidad totalmente inactiva) | **5** | Barrido 420 leyes + `aristasRelativas` y adyacencia ±1 en `LeyesEc.Corpus` |
| Citas específicas de numeral o literal ausente del destino vigente | **4** | Extracción de conjunto real de subunidades (línea e interior) + `aristasSubrefs` en Lean 4 |
| Dependencias operativas explícitas sobre artículos totalmente inconstitucionales | **1** | Grafo `lean_citas` + `aristasDepsInconst` (2 totales sumando `CR03` y `DI01`) |
| Dependencias operativas explícitas sobre artículos totalmente derogados | **33** | Grafo `lean_citas` + `aristasDepsDerog` (excluyendo derogaciones parciales y orígenes con duda jurídica) |
| **Total de hallazgos nuevos certificados en Bloque 1** | **54** | Balance y unicidad derivados de listas en `tecnica_balance_hallazgos` y `tecnica_ids_unicos` |

## 2. Defectos y ambigüedades en tablas y escalas (`ET01`–`ET07`)

### ET01. Fila ausente para 9 meses consecutivos en tabla de deducción adicional por contratación de mujeres

- **Norma:** `ley-de-regimen-tributario-interno` (Ley de Régimen Tributario Interno) · **Artículo:** `art-10` · **Tipo:** `fila_ausente_tabla`
- **Z3:** `SAT(6 <= t <= 10 ∧ t ∉ [6, 7, 8, 10]) -> t = 9`
- **Análisis:** La tabla literal del art. 10 (num. 9.1) de la LRTI enumera filas expresas para 6, 7, 8 y 10 meses consecutivos, omitiendo una fila para 9 meses consecutivos (tampoco menciona expresamente 11 o 12 meses). Nota interpretativa: el certificado prueba la ausencia textual de la fila 9 bajo correspondencia puntual; en práctica tributaria puede discutirse una absorción al umbral mínimo inmediato inferior (8 meses / 130 %).
- **Citas literales verificadas en `corpus/articulos/`:**
  - «| 6 meses consecutivos durante el respectivo ejercicio | 100% adicional |»
  - «| 7 meses consecutivos durante el respectivo ejercicio | 120% adicional |»
  - «| 8 meses consecutivos durante el respectivo ejercicio | 130% adicional |»
  - «| 10 meses consecutivos durante el respectivo ejercicio | 140% adicional |»

### ET02. Hueco exacto en USD 5.000.000,00 en la tabla de contribución temporal de bancos y cooperativas (ejercicio 2023)

- **Norma:** `ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi` (Ley Orgánica para enfrentar el Conflicto Armado Interno, la Crisis Social y Económica) · **Artículo:** `art-13` · **Tipo:** `hueco_frontera`
- **Z3:** `UNIQUE_GAP(x = 500000000 centavos = USD 5,000,000.00)`
- **Análisis:** En la contribución temporal sobre utilidades del ejercicio fiscal 2023 (arts. 10–14), el Grupo 1 aplica a utilidades «Inferiores a USD 5'000.000,00» (< 5M) y el Grupo 2 a «Superiores a USD 5'000.000,00 hasta 10'000.000,00» (> 5M); una utilidad gravada exactamente igual a USD 5.000.000,00 queda excluida de los 5 grupos.
- **Citas literales verificadas en `corpus/articulos/`:**
  - «| Grupo 1 | Inferiores a USD 5'000.000,00 | 5% |»
  - «| Grupo 2 | Superiores a USD 5'000.000,00 hasta 10'000.000,00 | 10% |»
  - «| Grupo 3 | Superiores a USD 10'000.000,00 hasta USD 50'000.000,00 | 15% |»
  - «| Grupo 4 | Superiores a USD 50'000.000,00 hasta USD 100'000.000,00 | 20% |»
  - «| Grupo 5 | Superiores a USD 100'000.000,00 | 25% |»

### ET03. Doble inversión de pensión resultante en tabla de incrementos jubilares del IESS (pensiones en curso al 31-12-2003)

- **Norma:** `ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato` (Ley de Incremento de las Pensiones Jubilares del Instituto Ecuatoriano de Seguridad Social - IESS) · **Artículo:** `art-1` · **Tipo:** `inversion_monto`
- **Z3:** `SAT(20000 < 20001 ∧ 23000 > 22501) ∧ SAT(30000 < 30001 ∧ 32500 > 32001)`
- **Análisis:** Para beneficiarios de jubilación por invalidez, vejez e incapacidad permanente total en curso de pago al 31 de diciembre de 2003 (art. 1 lit. a), los incrementos planos decrecientes (30, 25 y 20 USD) carecen de cláusula de nivelación en toda la ley: USD 200,00 pasa a USD 230,00 mientras USD 200,01 pasa a USD 225,01 (−USD 4,99); igualmente USD 300,00 pasa a USD 325,00 mientras USD 300,01 pasa a USD 320,01 (−USD 4,99).
- **Citas literales verificadas en `corpus/articulos/`:**
  - «| Hasta US$ 200.00 | US$ 30.00 |»
  - «| De 200.01 a US$ 300.00 | US$ 25.00 |»
  - «| De 300.01 en adelante | US$ 20.00 |»

### ET04. Solape de condiciones monetarias expresas en lavado de activos (COIP art. 317)

- **Norma:** `codigo-organico-integral-penal` (Código Orgánico Integral Penal) · **Artículo:** `art-317` · **Tipo:** `solape_escala`
- **Z3:** `SAT(v >= 100 ∧ v > 200) -> testigo v = 201 SBU`
- **Análisis:** En la proyección monetaria del art. 317 COIP, el numeral 2 lit. a) exige activos «igual o superior a cien SBU» (10–13 años) sin tope superior de 200 SBU, mientras el numeral 3 lit. a) exige activos que «superen los doscientos SBU» (19–22 años); todo monto > 200 SBU (testigo: 201 SBU) satisface literalmente ambas condiciones punitivas (sin implicar acumulación judicial automática de ambas penas).
- **Citas literales verificadas en `corpus/articulos/`:**
  - «1. Con pena privativa de libertad de cinco a siete años cuando el monto de los activos objeto del delito sea inferior a cien salarios básicos unificados del trabajador en general.»
  - «Con pena privativa de libertad de diez a trece años, en los siguientes casos: a) Cuando el monto de los activos objeto del delito sea igual o superior a cien salarios básicos unificados del trabajador en general.»
  - «3. Con pena privativa de libertad de diecinueve a veintidós años, en los siguientes casos: a) Cuando el monto de los activos objeto del delito supere los doscientos salarios básicos unificados del trabajador en general.»

### ET05. Solape anidado en la escala de sanciones a personas jurídicas (COIP art. 325)

- **Norma:** `codigo-organico-integral-penal` (Código Orgánico Integral Penal) · **Artículo:** `art-325` · **Tipo:** `solape_anidado`
- **Z3:** `SAT(p = 3 ∈ T1 ∩ T2 ∩ T3) ∧ SAT(p = 7 ∈ T2 ∩ T3)`
- **Análisis:** Los numerales 2 («igual o menor a diez años») y 3 («igual o menor a trece años») omiten el límite inferior respecto al tramo precedente; tomando la pena prevista del tipo como escalar, un delito de 3 años satisface literalmente los numerales 1, 2 y 3 simultáneamente y uno de 7 años satisface los numerales 2 y 3.
- **Citas literales verificadas en `corpus/articulos/`:**
  - «1. Multa de cien a doscientos salarios básicos unificados del trabajador en general, si el delito tiene prevista una pena de privación de libertad de menos de cinco años.»
  - «2. Multa de doscientos a quinientos salarios básicos unificados del trabajador en general, si el delito tiene prevista una pena de privación de libertad igual o menor a diez años.»
  - «3. Clausura definitiva de sus locales o establecimientos y multa de quinientos a mil salarios básicos unificados del trabajador en general, si el delito cometido tiene prevista una pena de privación de libertad igual o menor a trece años.»
  - «4. Extinción y multa de mil a cinco mil salarios básicos unificados del trabajador en general, si el delito cometido tiene prevista una pena privativa de libertad mayor de trece años.»

### ET06. Ambigüedad de fronteras en 1, 5 y 10 FB en grupos de capacidad económica ambiental (COA art. 323)

- **Norma:** `codigo-organico-del-ambiente` (Código Orgánico del Ambiente) · **Artículo:** `art-323` · **Tipo:** `ambiguedad_fronteras`
- **Z3:** `CERRADO: SAT(1,5,10 ∈ solape) ∧ ABIERTO: SAT(1,5,10 ∈ hueco)`
- **Análisis:** El art. 323 del COA redacta los tramos como «entre cero a una», «entre una a cinco», «entre cinco a diez» y «en diez... en adelante» sin precisar inclusión/exclusión en las fronteras (salvo la regla especial del último inciso que asigna directamente al Grupo A a personas naturales no obligadas a declarar IR). Se prueba en Z3 y Lean 4 que bajo lectura inclusiva los puntos exactos 1, 5 y 10 FB generan triple solape (multas distintas en art. 324: 1 vs. 1,5; 1,5 vs. 2; 2 vs. 2,5 SBU) y bajo lectura estricta generan triple hueco.
- **Citas literales verificadas en `corpus/articulos/`:**
  - «1. Grupo A: cuyos ingresos brutos se encuentren entre cero a una fracción básica gravada con tarifa cero para el impuesto a la renta de personas naturales.»
  - «2. Grupo B: cuyos ingresos brutos se encuentren entre una a cinco fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales.»
  - «3. Grupo C: cuyos ingresos brutos se encuentre entre cinco a diez fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales.»
  - «4. Grupo D: cuyos ingresos brutos se encuentren en diez fracciones básicas gravadas con tarifa cero para el impuesto a la renta de personas naturales, en adelante.»

### ET07. Vacío superior en la tabla general de multas del COIP (art. 70 tope 30 años vs. tipos vigentes de 30–35 años)

- **Norma:** `codigo-organico-integral-penal` (Código Orgánico Integral Penal) · **Artículo:** `art-70` · **Tipo:** `vacio_superior_escala`
- **Z3:** `SAT(p = 12240 días [34 años] ∈ art.92 ∩ art.369 ∧ p ∉ ⋃_{i=1..15} art.70[i])`
- **Análisis:** La tabla general de multas del art. 70 del COIP (modelada en días legales de 30 días/mes, desde 1 día en el num. 1 hasta 10.800 días = 30 años en el num. 15) no contempla ningún tramo para penas privativas de libertad superiores a 30 años. Sin embargo, tipos vigentes sin multa propia como trata de personas con resultado muerte (art. 92 num. 4: 30–35 años) y delincuencia organizada agravada (art. 369 inc. 4: 30–34 años) tienen intervalos sancionatorios que exceden el tope máximo de la escala general (testigo: 34 años = 12.240 días).
- **Citas literales verificadas en `corpus/articulos/`:**
  - «1. En las infracciones sancionadas con pena privativa de libertad de uno a treinta días, se aplicará la multa de veinticinco por ciento de un salario básico unificado del trabajador en general.»
  - «15. En las infracciones sancionadas con pena privativa de libertad de veintiséis a treinta años se aplicará la multa de mil a mil quinientos salarios básicos unificados del trabajador en general.»
  - «4. Con pena privativa de libertad de treinta a treinta y cinco años, si como consecuencia de la trata de personas se produce la muerte de la víctima.»
  - «y de treinta a treinta y cuatro años para quien realice las conductas previstas en el segundo inciso»

### Escalas limpias adicionales verificadas (11) y repartos porcentuales al 100 % (10)

| ID | Norma | Artículo | Alcance / unidad | Tramos / partes | Resultado Z3 |
| --- | --- | --- | --- | ---: | --- |
| `EL01` | `ley-organica-de-solidaridad-por-el-terremoto-de-16-de-abril-de-2` | `art-3` | USD (contribución temporal remuneraciones >= 1.000 USD) | 8 | 0 huecos, 0 solapes |
| `EL02` | `codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion` | `art-32-2` | USD_centavos (garantías facilidades de pago) | 3 | 0 huecos, 0 solapes |
| `EL03` | `codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion` | `art-32-4` | USD_centavos (plazo convenio; excluye regla especial discapacidad/360m) | 12 | 0 huecos, 0 solapes |
| `EL04a` | `ley-de-regimen-tributario-interno` | `art-82` | USD (ICE vehículos generales: excluye camionetas/furgonetas/camiones/rescate) | 7 | 0 huecos, 0 solapes |
| `EL04b` | `ley-de-regimen-tributario-interno` | `art-82` | USD (ICE camionetas, furgonetas, camiones y vehículos de rescate) | 6 | 0 huecos, 0 solapes |
| `EL05` | `ley-de-seguridad-social` | `art-234` | anios_enteros (pensión mínima IESS por años completos aportados) | 6 | 0 huecos, 0 solapes |
| `EL06` | `ley-organica-de-participacion-ciudadana` | `art-26` | electores (respaldos revocatoria de mandato) | 6 | 0 huecos, 0 solapes |
| `EL07` | `codigo-organico-integral-penal` | `art-385` | decigramos_alcohol (escala general particulares >=0,3 g/L; transporte público/carga tiene régimen especial >0,1 g/L) | 3 | 0 huecos, 0 solapes |
| `EL08` | `ley-de-escalafon-para-medicos` | `art-14` | puntos_enteros (puntaje académico 1..30) | 5 | 0 huecos, 0 solapes |
| `EL09` | `ley-del-servicio-de-cesantia-de-la-policia-nacional` | `art-48` | imposiciones (1..240 imposiciones) | 4 | 0 huecos, 0 solapes |
| `EL10` | `codigo-organico-integral-penal` | `art-152` | dias_incapacidad_no_permanente (numerales 1–4; numeral 5 regula incapacidad permanente) | 4 | 0 huecos, 0 solapes |
| `RP01` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `disposicion-transitoria-octava` | Ponderación provincial (DT 8.ª, régimen transitorio de 2 años) | 7 | Suma exacta = 100 % |
| `RP02` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `disposicion-transitoria-octava` | Ponderación cantonal (DT 8.ª, régimen transitorio de 2 años) | 7 | Suma exacta = 100 % |
| `RP03` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `disposicion-transitoria-octava` | Ponderación parroquial (DT 8.ª, régimen transitorio de 2 años) | 7 | Suma exacta = 100 % |
| `RP04` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `art-579` | Distribución contribución obras viales (a-b) | 2 | Suma exacta = 100 % |
| `RP05` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `art-580` | Distribución contribución pavimentación (a-b) | 2 | Suma exacta = 100 % |
| `RP06` | `ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica` | `art-60` | Fondo Desarrollo Sostenible Amazónico (tramo inicial a-f; reasignación posterior 28+58+13+1=100 %) | 6 | Suma exacta = 100 % |
| `RP07` | `ley-para-la-concesion-de-la-loteria-del-futbol` | `art-14` | Distribución recursos Lotería del Fútbol (a-b) | 2 | Suma exacta = 100 % |
| `RP08` | `ley-para-la-concesion-de-la-loteria-del-futbol` | `art-16` | Distribución cuota Consejo Nacional de Deportes (a-d) | 4 | Suma exacta = 100 % |
| `RP09` | `ley-para-la-concesion-de-la-loteria-del-futbol` | `art-17` | Distribución cuota FEF (a-i) | 9 | Suma exacta = 100 % |
| `RP10` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion` | `art-192` | Distribución GADs provinciales/municipales/parroquiales | 3 | Suma exacta = 100 % |

## 3. Discordancia letras vs. cifras ampliada a todas las unidades

### LC01. Ley Orgánica para la Justicia Laboral y Reconocimiento del Trabajo en el Hogar (`ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj` `art-68`)

- **Unidad:** `anios_edad` · **Letras:** `sesenta` (`60`) vs. **Cifras:** `65` (`65`) · **Z3:** `UNSAT(60 == 65)` · **Teorema Lean:** `tec_LC01_letras_cifras`
- **Cita literal:** «mínimo de doscientos cuarenta (240) aportaciones mensuales y cumplido al menos sesenta (65) años de edad.»
- **Nota:** Defecto literal del texto reformatorio vigente (art. 68). En la consolidación consultada de la Ley de Seguridad Social (art-219-innum-9) figura la formulación concordante «sesenta y cinco (65) años de edad»; no se acredita aquí acto formal de fe de erratas y no implica dos edades operativas simultáneas.

## 4. Referencias circulares vacías (`RC01`–`RC03`)

### RC01. Código de la Niñez y Adolescencia (`codigo-de-la-ninez-y-adolescencia` `art-182`)

- **Ciclo verificado:** `art-182 → art-182` en `aristasAutorref` (teorema `tec_RC01_autorreferencia`)
- **Análisis:** El encabezado introductorio del art. 182 exige «Además de lo dispuesto en el artículo 182» antes de listar sus siete requisitos sustantivos de adopción internacional (remisión circular introductoria art-182 → art-182).
- **Cita literal:** «Además de lo dispuesto en el artículo 182, para que tenga lugar una adopción internacional deben reunirse los siguientes requisitos:»

### RC02. Ley Orgánica de Economía Circular Inclusiva (`ley-organica-de-economia-circular-inclusiva` `art-53`)

- **Ciclo verificado:** `art-53 → art-53` en `aristasAutorref` (teorema `tec_RC02_autorreferencia`)
- **Análisis:** El art. 53 regula exclusivamente infracciones y sanciones; sin embargo, su numeral 1 remite en bucle a «los incentivos contemplados en el artículo 53 de esta Ley», inexistentes en ese artículo.
- **Cita literal:** «Sistema de Calificación de Circularidad para acceder a los incentivos contemplados en el artículo 53 de esta Ley.»

### RC03. Ley para Prevenir y Reducir la Pérdida y el Desperdicio de Alimentos y Mitigar el Hambre de las Personas en Situación de Vulnerabilidad Alimentaria (`ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen` `art-26`)

- **Ciclo verificado:** `art-26 → art-26` en `aristasAutorref` (teorema `tec_RC03_autorreferencia`)
- **Análisis:** El art. 26 tipifica la infracción muy grave por reincidencia del «literal b) del artículo 26», citándose a sí mismo en bucle cerrado y sin poseer ningún literal b) (las infracciones graves a. y b. están en el art. 25).
- **Cita literal:** «Se considera como infracción muy grave la reincidencia de las infracciones graves establecidas en el literal b) del artículo 26 de esta Ley, la misma que será sancionada con una multa de dos remuneraciones básicas unificada del trabajador.»

## 5. Citas relativas rotas

Artículos vigentes que invocan expresamente el «artículo anterior», «artículo precedente» o «artículo siguiente» cuya unidad contigua inmediata (±1 en `LeyesEc.Corpus`) es un marcador puro de derogación total o inconstitucionalidad total:

| ID | Norma | Origen (vigente) | Expresión | Destino (±1) | Estado destino | Teorema Lean |
| --- | --- | --- | --- | --- | --- | --- |
| `CR01` | `codigo-civil` | `art-1051` | «en el artículo anterior» | `art-1050` | `derogado` | `tec_CR01_relativa_rota` |
| `CR02` | `codigo-del-trabajo` | `art-180` | «en el artículo siguiente» | `art-181` | `derogado` | `tec_CR02_relativa_rota` |
| `CR03` | `ley-de-seguridad-social` | `art-177` | «del artículo anterior» | `art-176` | `inconstitucional` | `tec_CR03_relativa_rota` |
| `CR04` | `ley-organica-de-defensa-del-consumidor` | `art-85` | «en el artículo anterior» | `art-84` | `derogado` | `tec_CR04_relativa_rota` |
| `CR05` | `ley-organica-de-salud` | `art-150` | «del artículo precedente» | `art-149` | `derogado` | `tec_CR05_relativa_rota` |

- **CR01 (`codigo-civil` `art-1051` → `art-1050`, `derogado`):** «Si alguna de las causas de inhabilidad expresadas en el artículo anterior, no se manifestare en el aspecto o comporte de un testigo, y se ignorare generalmente en el lugar donde el testamento se otorga, fundándose la opinión contraria en hechos positivos y públicos, no se invalidará el testamento por la inhabilidad real del testigo.»
- **CR02 (`codigo-del-trabajo` `art-180` → `art-181`, `derogado`):** «En caso de terminación intempestiva del contrato, se estará a lo dispuesto en el artículo siguiente.»
- **CR03 (`ley-de-seguridad-social` `art-177` → `art-176`, `inconstitucional`):** «Por el tramo de la remuneración que excediere los quinientos dólares de los Estados Unidos de América (US$ 500), el afiliado, con relación de dependencia o sin ella, y el empleador, privado y público, aportarán de conformidad con el último inciso del artículo anterior.»
- **CR04 (`ley-organica-de-defensa-del-consumidor` `art-85` → `art-84`, `derogado`):** «Si para el establecimiento de los hechos fuere necesaria, a criterio del juez, la intervención de peritos o se requiere informes técnicos, se suspenderá la audiencia solo para este objeto y se concederá el plazo de hasta quince días para la presentación de los mismos, al vencimiento del cual, previo señalamiento de día y hora, se reanudará la audiencia y se procederá en la forma en que se indica en el artículo anterior.»
- **CR05 (`ley-organica-de-salud` `art-150` → `art-149`, `derogado`):** «Para cumplir con este propósito, la autoridad sanitaria nacional actuará de conformidad con los principios universales en materia de salud pública y lo establecido en el inciso segundo del artículo precedente.»

## 6. Citas específicas de numeral o literal ausente

| ID | Norma | Origen (vigente) | Destino (vigente) | Subunidad citada | Subunidades reales en destino | Teorema Lean |
| --- | --- | --- | --- | --- | --- | --- |
| `CI01` | `codigo-organico-monetario-y-financiero` | `art-255` | `art-14` | `numeral 37` | 1..17 (17) | `tec_CI01_subref_rota` |
| `CI02` | `codigo-organico-monetario-y-financiero` | `art-394` | `art-14` | `numeral 26` | 1..17 (17) | `tec_CI02_subref_rota` |
| `CI03` | `ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca` | `disposicion-transitoria-octava` | `art-15` | `numeral 27` | ∅ (0) | `tec_CI03_subref_rota` |
| `CI04` | `ley-para-la-concesion-de-la-loteria-del-futbol` | `disposicion-transitoria-sexta` | `art-18` | `literal g)` | ∅ (0) | `tec_CI04_subref_rota` |

- **CI01 (`codigo-organico-monetario-y-financiero` `art-255` → `art-14`):** El art. 255 num. 1 remite al «artículo 14 numeral 37», pero el conjunto real de numerales del art. 14 vigente es 1..17 (37 ∉ {1..17}). Cita literal: «o que no cuenten con la autorización de la Junta de Política y Regulación Financiera referida en el artículo 14 numeral 37;»
- **CI02 (`codigo-organico-monetario-y-financiero` `art-394` → `art-14`):** El art. 394 num. 2 remite al «artículo 14 numeral 26», pero el conjunto real de numerales del art. 14 vigente es 1..17 (26 ∉ {1..17}). Cita literal: «2. Por moratoria declarada de conformidad con lo dispuesto en el artículo 14 numeral 26;»
- **CI03 (`ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca` `disposicion-transitoria-octava` → `art-15`):** La DT 8.ª (horizonte transitorio de 24 meses) remite al «artículo 15, numeral 27», pero el art. 15 (Consejo Consultivo) carece de numerales (conjunto vacío; las atribuciones del ente rector constan en el art. 14). Cita literal: «de acuerdo con lo establecido en el artículo 15, numeral 27 de la presente Ley»
- **CI04 (`ley-para-la-concesion-de-la-loteria-del-futbol` `disposicion-transitoria-sexta` → `art-18`):** La DT 6.ª (condicionada a la constitución de la AFE) remite al «literal g) del artículo 18», pero el art. 18 carece de literales (el porcentaje de la AFE consta desde origen en el literal g) del art. 17). Cita literal: «El porcentaje establecido en el literal g) del artículo 18, mientras no se constituya la Asociación de Futbolistas del Ecuador (AFE)»

## 7. Dependencias operativas vivas sobre artículos totalmente inconstitucionales o derogados

### 7.1 Dependencias sobre artículos totalmente declarados inconstitucionales (2 totales: `CR03` y `DI01`)

- **DI01 (`ley-de-camaras-de-mineria-del-ecuador` `art-5` → `ley-de-camaras-de-mineria-del-ecuador` `art-2`, `inconstitucional`, teorema `tec_DI01_dep_muerta`):** «Para poder conformar una Cámara de Minería a nivel cantonal se requerirá por lo menos de diez personas naturales o jurídicas que estén dedicadas a cualesquiera de las actividades mineras señaladas en el artículo segundo de la Ley.» (texto destino: `(Declarado inconstitucional)`).
- **CR03 (`ley-de-seguridad-social` `art-177` → `art-176`, `inconstitucional`, vía cita relativa `tec_CR03_relativa_rota`):** «Por el tramo de la remuneración que excediere los quinientos dólares de los Estados Unidos de América (US$ 500), el afiliado, con relación de dependencia o sin ella, y el empleador, privado y público, aportarán de conformidad con el último inciso del artículo anterior.» (texto destino: `(Declarado inconstitucional)`).

### 7.2 Dependencias explícitas sobre artículos totalmente derogados (33)

| ID | Norma origen | Artículo origen | Norma destino | Artículo destino (derogado) | Cita literal (extracto) |
| --- | --- | --- | --- | --- | --- |
| `DD01` | `codigo-civil` | `art-1069` | `codigo-civil` | `art-1050` | «años, que vea, oiga y entienda al testador, y que no tenga la inhabilidad designada en el numeral 7o. del Art. 1050. Se requeri...» |
| `DD02` | `codigo-de-la-ninez-y-adolescencia` | `art-285` | `codigo-de-la-ninez-y-adolescencia` | `art-277` | «Concluida la audiencia, pronunciará sentencia en la forma prescrita en el artículo 277 de este Código contra la cual procederá ...» |
| `DD03` | `codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion` | `art-508` | `ley-organica-de-regulacion-y-control-del-poder-de-mercado` | `art-27` | «tos farmacéuticos y productos químicos agrícolas, de conformidad con lo establecido en el Art. 27 número 7 de la Ley Orgánica d...» |
| `DD04` | `codigo-organico-monetario-y-financiero` | `art-78` | `codigo-organico-monetario-y-financiero` | `art-73` | «competencia, gozarán de la presunción de legalidad y se sujetarán a lo preceptuado en el artículo 73 respecto de su impugnación...» |
| `DD05` | `codigo-organico-monetario-y-financiero` | `art-114` | `codigo-organico-monetario-y-financiero` | `art-277` | «El Banco Central del Ecuador aplicará el procedimiento administrativo sancionador dispuesto en el artículo 277.» |
| `DD06` | `codigo-organico-monetario-y-financiero` | `art-284` | `codigo-organico-monetario-y-financiero` | `art-192` | «na circunstancia, los trescientos sesenta días, de acuerdo con los plazos señalados en el artículo 192. Cumplido este plazo, y ...» |
| `DD07` | `codigo-organico-monetario-y-financiero` | `art-289` | `codigo-organico-monetario-y-financiero` | `art-192` | «11. Otorgar plazos, de conformidad con el artículo 192, para que la entidad resuelva el aumento de capital y reservas, el que d...» |
| `DD08` | `codigo-organico-monetario-y-financiero` | `art-303` | `codigo-organico-monetario-y-financiero` | `art-192` | «3. Por no cubrir las deficiencias de patrimonio técnico de conformidad con lo establecido en el artículo 192;» |
| `DD09` | `codigo-tributario` | `art-56` | `codigo-tributario` | `art-247` | «No se tomará en cuenta la interrupción por la citación del auto de pago cuando la ejecución hubiere dejado de continuarse por m...» |
| `DD10` | `codigo-tributario` | `art-176` | `codigo-tributario` | `art-248` | «e éste, en una de las instituciones del sistema financiero designadas en el ordinal 1 del artículo 248 o del cantón más cercano...» |
| `DD11` | `codigo-tributario` | `art-287` | `codigo-tributario` | `art-230` | «A la demanda de tercería excluyente será aplicable, en lo que fuere pertinente, lo prescrito en los artículos 230, 231 y 232 de...» |
| `DD12` | `codigo-tributario` | `art-287` | `codigo-tributario` | `art-231` | «A la demanda de tercería excluyente será aplicable, en lo que fuere pertinente, lo prescrito en los artículos 230, 231 y 232 de...» |
| `DD13` | `codigo-tributario` | `art-287` | `codigo-tributario` | `art-232` | «A la demanda de tercería excluyente será aplicable, en lo que fuere pertinente, lo prescrito en los artículos 230, 231 y 232 de...» |
| `DD14` | `codigo-tributario` | `art-288` | `codigo-tributario` | `art-270` | «Con la contestación del coactivado o en rebeldía, de haber hechos que justificar, se concederá a las partes término probatorio ...» |
| `DD15` | `codigo-tributario` | `art-306` | `codigo-tributario` | `art-229` | «La resolución que se dicte será impugnable ante el Tribunal Distrital de lo Fiscal, con arreglo al artículo 229.» |
| `DD16` | `codigo-tributario` | `art-307` | `codigo-tributario` | `art-221` | «Si el interesado pagó la obligación tributaria después de presentada su demanda de impugnación, se estará a lo dispuesto en el ...» |
| `DD17` | `codigo-tributario` | `art-308` | `codigo-tributario` | `art-278` | «sanciones a que hubiere lugar por el incumplimiento de la resolución o fallo, conforme al artículo 278, el contribuyente o resp...» |
| `DD18` | `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos` | `art-32` | `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos` | `art-9` | «Las entidades de certificación de información garantizarán la protección de los datos personales obtenidos en función de sus ac...» |
| `DD19` | `ley-de-hidrocarburos` | `art-3` | `ley-de-hidrocarburos` | `art-7` | «el informe de la Agencia de Regulación y Control Hidrocarburífero, de conformidad con el artículo 7 de esta Ley, autorizándolas...» |
| `DD20` | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | `art-22` | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me` | `art-10` | «un (1) mes sin remuneración, en caso de que no dicte la resolución a la que se refiere el artículo 10 de esta Ley, dentro del p...» |
| `DD21` | `ley-organica-de-economia-popular-y-solidaria` | `art-170` | `ley-organica-de-economia-popular-y-solidaria` | `art-85` | «c) Incumplir las normas de solvencia y prudencia financiera señaladas en el artículo 85 de la presente Ley;» |
| `DD22` | `ley-organica-de-empresas-publicas` | `art-29` | `codigo-del-trabajo` | `art-568` | «Para efectos de la competencia y del procedimiento en las relaciones contractuales generadas entre las empresas públicas y serv...» |
| `DD23` | `ley-organica-de-la-funcion-legislativa` | `art-95-2` | `codigo-organico-monetario-y-financiero` | `art-47-3` | «días avocará conocimiento de la solicitud y verificará que cumpla con lo dispuesto en los artículos 13.2 y 47.3 del Código Orgá...» |
| `DD24` | `ley-organica-de-salud` | `art-225` | `ley-organica-de-salud` | `art-252` | «c) Al Director General de Salud, las infracciones sancionadas en los artículos 249, 250, 251, 252, 254 y 255 de esta Ley.» |
| `DD25` | `ley-organica-de-salud` | `art-241` | `ley-organica-de-salud` | `art-115` | «Será sancionado con multa de un salario básico unificado del trabajador en general, el incumplimiento a lo dispuesto en los art...» |
| `DD26` | `ley-organica-de-salud` | `art-242` | `ley-organica-de-salud` | `art-40` | «Será sancionado con multa de un salario básico unificado del trabajador en general y clausura temporal o definitiva del estable...» |
| `DD27` | `ley-organica-de-salud` | `art-246` | `ley-organica-de-salud` | `art-41` | «Será sancionado con multa de diez salarios básicos unificados del trabajador en general, el incumplimiento a lo dispuesto en lo...» |
| `DD28` | `ley-organica-de-salud` | `art-247` | `ley-organica-de-salud` | `art-116` | «Será sancionado con multa de diez salarios básicos unificados del trabajador en general y clausura temporal o definitiva del es...» |
| `DD29` | `ley-organica-de-salud` | `art-248` | `ley-organica-de-salud` | `art-42` | «Será sancionado con multa de diez salarios básicos unificados del trabajador en general, decomiso y clausura temporal o definit...» |
| `DD30` | `ley-organica-de-salud` | `art-250` | `ley-organica-de-salud` | `art-149` | «Será sancionado con multa de veinte salarios básicos unificados del trabajador en general y clausura temporal o definitiva, el ...» |
| `DD31` | `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones` | `disposicion-general-decima` | `ley-de-regimen-tributario-interno` | `art-9-3` | «Lo señalado en el artículo 9.3 de la Ley de Régimen Tributario Interno podrá ser aplicado por las sociedades que realicen nueva...» |
| `DD32` | `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento` | `disposicion-general-sexta` | `ley-de-regimen-tributario-interno` | `art-9-3` | «tilidades generados en proyectos públicos en alianza público privada (APP) previsto en el artículo 9.3. de la Ley de Régimen Tr...» |
| `DD33` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `disposicion-general-decima-septima` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | `art-27` | «emoción de los miembros del Directorio o del organismo que haga sus veces de que trata el literal i) del artículo 27 de esta Le...» |

## 8. Casos descartados tras revisión jurídica estricta (política de cero falsos positivos)

Los siguientes candidatos detectados inicialmente fueron excluidos del balance certificado por existir duda jurídica razonable sobre vigencia del origen, efectos diferidos de sentencias CCE, reformas posteriores o concordancias no acreditadas:

- **Relativa excluida:** `ley-reformatoria-para-la-equidad-tributaria-en-el-ecuador-lrete` `art-162-innum-2` → `art-162-innum-1` — Inconstitucionalidad diferida hasta fin de 2023 (Sentencia CCE 58-11-IN/22) con ventana de devolución de 4 ejercicios fiscales posteriores.
- **Subunidad excluida:** `ley-del-banco-del-instituto-ecuatoriano-de-seguridad-social` `disposicion-transitoria-tercera` → `art-8` — Transitoria de 60 días (2009) contrastada contra un art. 8 reformado posteriormente sin literales.
- **Dependencia excluida:** `ley-de-seguridad-social` `art-61` → `ley-de-seguridad-social` `art-265` — Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).
- **Dependencia excluida:** `ley-de-seguridad-social` `art-61` → `ley-de-seguridad-social` `art-266` — Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).
- **Dependencia excluida:** `ley-de-seguridad-social` `art-61` → `ley-de-seguridad-social` `art-267` — Origen sujeto a derogación condicionada (DR 4.ª Ley del BIESS).
- **Dependencia excluida:** `ley-de-seguridad-social` `art-170` → `ley-de-seguridad-social` `art-283` — Régimen transitorio de cesantía con art-283-innum-1 contiguo operativo.
- **Dependencia excluida:** `ley-del-registro-unico-de-contribuyentes` `art-21` → `codigo-tributario` `art-345` — Concordancia editorial «383 (345)» sin tabla oficial acreditada en el corpus.
- **Dependencia excluida:** `ley-notarial` `art-49-innum-2` → `ley-notarial` `art-9` — Refiere al art. 9 de la Ley Reformatoria, no de la Ley Notarial.
- **Dependencia excluida:** `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` `art-102` → `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` `art-101` — Origen pertenece al Cap. XIV objeto de derogatoria en DR 27.ª del COMF.

## 9. Artefactos de verificación generados

- **Pruebas positivas:** `lean/pruebas/tecnica-control.lean` y `lean/pruebas/tecnica-axiomas.lean` (`#print axioms` sobre el 100 % de teoremas de `LeyesEc.Tecnica`).
- **Pruebas negativas sembradas (6):** `sembrada-tecnica-hueco-falso.lean`, `sembrada-tecnica-reparto-roto.lean`, `sembrada-tecnica-ciclo-falso.lean`, `sembrada-tecnica-relativa-falsa.lean`, `sembrada-tecnica-autorref-inventada.lean` y `sembrada-tecnica-dep-inventada.lean`.
- **Pruebas de mutación y regresión Python:** `scripts/test_tecnica.py` (ejecutadas junto a `lake build` en `scripts/validar.sh`).
