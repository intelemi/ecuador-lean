# Minería masiva de contradicciones cruzadas en 420 leyes vigentes (Bloque 2)

- **Huella determinista de normas (`corpus/normas.jsonl`):** `2f1dd56f5159`
- **Huella determinista de artículos (420 archivos `corpus/articulos/*.jsonl`):** `37ee9ee329cc`
- **Normas vigentes barridas:** **420 / 420** (sin repetir `R01`–`R16`, `A01`, `D01`–`D02` ni `T06`)
- **Candidatos revisados manualmente contra texto literal completo:** **19** → **7 certificados**, **12 descartados** en auditoría jurídica estricta
- **Solver SMT:** Z3 `5.5.0` (extracción dinámica sobre `corpus/articulos/*.jsonl`)
- **Toolchain Lean 4:** `leanprover/lean4:v4.36.0` (núcleo puro, **0 `sorry`**, **0 axiomas custom**, **0 `native_decide`**)
- **Teoremas del núcleo en `LeyesEc.Contradicciones`:** **12** (predicados cerrados sin tablas libres, teoremas unificados `cert_<ID>`)

## Frontera de confianza y alcance de la certificación formal

Para mantener honestidad metodológica estricta, el sistema separa claramente qué garantiza cada capa:
1. **Capa Python + Z3 (`scripts/auditar_contradicciones_z3.py`):** lee dinámicamente los 420 archivos de `corpus/articulos/*.jsonl`, verifica la huella `huella_articulos_420` y el hash `sha256_texto` de cada artículo, extrae números/modalidades/sectores por patrones literales verificados contra citas exactas, comprueba cláusulas de salvedad o coordinación sobre el texto **completo** del artículo y valida con Z3 la insatisfacibilidad o el testigo de conflicto.
2. **Capa Lean 4 (`LeyesEc.Contradicciones`):** verifica en el kernel (`decide +kernel`, 0 `sorry`, 0 axiomas custom) que cada hallazgo consta en las tablas canónicas cerradas (`hechosCuantitativos`, `hechosDeonticos`, `hechosCompetencia`), que **todos** los artículos referenciados tienen estado activo (`vigente`/`modulado`) en el índice exacto de `LeyesEc.Corpus`, y que bajo las hipótesis explícitas de cada caso se deduce la incompatibilidad aritmética, temporal, deóntica (SDL) o de duplicación sectorial.
3. **Capa jurídica humana:** las reglas hermenéuticas externas al texto literal aislado (p. ej. especialidad del art. 12 del Código Civil, alcance jurisprudencial de sentencias de modulación o derogatoria constitucional tácita) se documentan expresamente en los *Supuestos jurídicos* de cada hallazgo, sin sobreafirmar contradicciones absolutas donde el conflicto es condicionado o de técnica legislativa.

## Resumen por familia (tras depuración estricta)

| Familia | Descripción | Certificados | Descartados en auditoría | Prefijo |
| --- | --- | ---: | ---: | --- |
| **Familia A** | Contradicciones y discordancias cuantitativas nuevas (porcentajes, plazos, SMV/SBU, solapes) | **4** | 4 | `CQ01`–`CQ04` |
| **Familia B** | Contradicciones deónticas (prohibición vs. permiso/obligación) | **2** | 3 | `CD01`–`CD02` |
| **Familia C** | Definiciones legales incompatibles con efecto normativo contradictorio demostrado | **0** | 3 | — |
| **Familia D** | Duplicaciones de competencia institucional sin deslinde interno | **1** | 2 | `CC01` |
| **Total** | **Hallazgos nuevos certificados (Z3 + Lean 4)** | **7** | **12** | **7 hallazgos** |

## 1. Familia A — Contradicciones y discordancias cuantitativas (`CQ01`–`CQ04`)

### CQ01. Discordancia de porcentaje de montepío/viudedad para único derechohabiente (Ley de Seguridad Social de las FFAA arts. 31 y 41)

- **Calificación:** `discordancia_cuantitativa_condicionada` · **Alcance:** `misma_norma` · **Ámbito:** `seguridad_social` · **Z3:** `UNSAT(base_igual ∧ pct == 60 ∧ pct == 75)` · **Lean 4:** `cert_CQ01`
- **Análisis:** Bajo el supuesto de único derechohabiente al fallecimiento del causante y equivalencia de base de cálculo, el art. 31 fija el montepío de viudedad en 60 % de la renta del causante, mientras el inciso segundo del art. 41 fija el montepío del único derechohabiente en 75 % de la pensión nominal de retiro o invalidez; ambos porcentajes (60 % y 75 %) son aritméticamente incompatibles.
- **Supuestos jurídicos explícitos:**
  - Mismo supuesto fáctico: fallecimiento del causante dejando al cónyuge o conviviente sobreviviente como único derechohabiente (excluyendo el acrecimiento posterior del inc. 1 del art. 41).
  - Hipótesis de coincidencia de base de cálculo (renta del causante en art. 31 equiparada a la pensión nominal de retiro o invalidez en art. 41; arts. 38–40 regulan reglas adicionales de cálculo).
  - Art. 31 figura como `modulado` en el corpus (literal c sin texto vigente) y art. 41 como `vigente`; su aplicación práctica queda sujeta al alcance concreto de la Sentencia 83-16-IN/21.
- **Norma A (`ley-de-seguridad-social-de-las-fuerzas-armadas` `art-31`, Art. 425 rango 4, `modulado`, sha `ba7a141f451a`):** «El viudo o la viuda o el o la sobreviviente de la unión de hecho, reconocida legalmente, cuando sea único o única beneficiaria de la pensión de viudedad, percibirá el 60% de la renta que le corresponde al causante.»
- **Norma B (`ley-de-seguridad-social-de-las-fuerzas-armadas` `art-41`, Art. 425 rango 4, `vigente`, sha `c3a18c9d04ba`):** «Cuando al fallecimiento del causante, el grupo familiar esté constituido por un derechohabiente, su pensión será igual al setenta y cinco por ciento (75%) de la pensión nominal de retiro o invalidez que habría originado el causante.»

### CQ02. Asimetría de plazos para pagar el siniestro de seguro ordinario (Código de Comercio art. 726 vs. COMF Libro III Ley General de Seguros art. 42)

- **Calificación:** `asimetria_temporal_delimitada` · **Alcance:** `entre_normas` · **Ámbito:** `financiero_mercantil` · **Z3:** `SAT(0 <= t_acept <= 30 ∧ t_acept <= t_pago <= t_acept + 10 ∧ ¬(t_pago <= 30))` · **Lean 4:** `cert_CQ02`
- **Análisis:** En una reclamación ordinaria completa sin objeción, el art. 42 del Libro III del COMF (rango 3) exige pagar dentro de 30 días desde la presentación con documentos (t_pago <= 30), mientras el art. 726 del Código de Comercio (rango 4) otorga 30 días para aceptar o negar (0 <= t_acept <= 30) más 10 días posteriores a la aceptación para pagar (t_pago <= t_acept + 10). Aceptando en el día 30 y pagando en el día 35, se cumple el Código de Comercio pero se excede el plazo del COMF.
- **Supuestos jurídicos explícitos:**
  - Reclamación ordinaria completa acompañada de los documentos previstos en la póliza (t_formalizacion = 0).
  - Sin objeción motivada ni allanamiento, y fuera de seguros paramétricos (sujetos al contrato) o pólizas de contratación pública (plazo especial de 10 días).
  - La remisión expresa del inciso cuarto del art. 726 al art. 42 del Libro III del COMF opera únicamente ante negativa u objeción, no armoniza el plazo de pago tras aceptación.
- **Norma A (`codigo-de-comercio` `art-726`, Art. 425 rango 4, `vigente`, sha `dda8a80f4e79`):** «Una vez concluido el análisis, el asegurador aceptará o negará, motivando su decisión, de conformidad con la ley, en el plazo de treinta (30) días, contados a partir de la presentación de la formalización de la solicitud de pago del siniestro. A falta de respuesta en este lapso, se entenderá aceptada.

El asegurador deberá proceder al pago dentro del plazo de los diez (10) días posteriores a la aceptación.»
- **Norma B (`codigo-organico-monetario-y-financiero` `libro-iii-ley-general-de-seguros-codific--art-42`, Art. 425 rango 3, `vigente`, sha `66eb0b3f1616`):** «Las compañías de seguros y reaseguros tienen la obligación de pagar el seguro contratado o la parte correspondiente a la pérdida debidamente comprobada, según sea el caso, dentro del plazo de treinta (30) días siguientes de presentada la reclamación por parte del asegurado o beneficiario, acompañando los documentos determinados en la póliza.»

### CQ03. Discordancia entre techo general de multas en SMV y sanción especial en SBU (Ley de Compañías arts. 457 y 460)

- **Calificación:** `discordancia_techo_general_vs_especial` · **Alcance:** `misma_norma` · **Ámbito:** `societario` · **Z3:** `UNSAT(smv > 0 ∧ smv <= sbu ∧ ¬(12 * smv < 50 * sbu))` · **Lean 4:** `cert_CQ03`
- **Análisis:** El art. 457 enuncia un tope general de 12 SMV para «las multas previstas en esta Ley» sin salvedad expresa, mientras el art. 460 (sección Registro crediticio) fija una multa especial de 50 SBU por información dolosamente falsa. Para todo 0 < SMV <= SBU se cumple 12 * SMV < 50 * SBU, evidenciando una discordancia literal entre la regla general desactualizada en SMV y el régimen sancionador especial en SBU (resuelta en aplicación por especialidad, art. 12 CC).
- **Supuestos jurídicos explícitos:**
  - Art. 457 formula un techo general para «las multas previstas en esta Ley» sin cláusula de salvedad expresa (a diferencia del art. 445, que sí excepciona cuando exista sanción especial).
  - Art. 460 pertenece a la sección «Registro crediticio» (contemplando además multas de hasta 20 y de 100 RBU según conducta), por lo que en vía hermenéutica prima como disposición especial conforme al art. 12 del Código Civil; la discordancia es literal/técnica, no una imposibilidad jurídica irresoluble.
  - Condición aritmética explícita: 0 < SMV <= SBU (en Ecuador 1 SMV = 4 USD frente al SBU vigente).
- **Norma A (`ley-de-companias` `art-457`, Art. 425 rango 4, `vigente`, sha `99db9c403ab3`):** «Las multas previstas en esta Ley podrán imponerse hasta por un monto de doce salarios mínimos vitales generales, de acuerdo con la gravedad de la infracción, a criterio del Superintendente o del funcionario delegado para el efecto.»
- **Norma B (`ley-de-companias` `art-460`, Art. 425 rango 4, `vigente`, sha `320ae336334c`):** «La compañía que proporcione deliberada y dolosamente información falsa, maliciosa o contraria a la presente ley, será sancionada por el Superintendente de Compañías con una multa de 50 salarios básicos unificados para los trabajadores del sector privado, cada vez»

### CQ04. Solapamiento sancionatorio en la tercera falta leve dentro de 365 días (COESCOP arts. 44 y 45)

- **Calificación:** `solapamiento_condicionado_a_reincidencia` · **Alcance:** `misma_norma` · **Ámbito:** `militar_policial` · **Z3:** `SAT(k == 3 ∧ k >= 3) ∧ UNSAT(pct == 4 ∧ pct == 8)` · **Lean 4:** `cert_CQ04`
- **Análisis:** En dos artículos consecutivos de la Sección II del COESCOP con la misma ventana de 365 días desde la primera falta, bajo la lectura literal del cómputo acumulado (k = 3), el art. 44 asigna la sanción pecuniaria menor (4 %) a la tercera falta leve mientras el art. 45 asigna la sanción pecuniaria mayor (8 %) a la reincidencia de 3 o más faltas leves, produciendo concurrencia en k = 3 con tarifas excluyentes (4 % != 8 %).
- **Supuestos jurídicos explícitos:**
  - Hipótesis explícita de cómputo: la expresión «reincidencia de tres o más faltas leves en un periodo no superior a 365 días, contados desde el cometimiento de la primera falta» (art. 45) se computa sobre el total acumulado k >= 3 (incluyendo la primera falta), igual que el art. 44 («tercera falta leve», k = 3).
  - Si en vía interpretativa se exige una reincidencia diferenciada (p. ej. 3 reincidencias posteriores a la primera falta, k = 4, o resoluciones sancionadoras previas firmes conforme al contexto de arts. 42, 43, 172 y 299), el solapamiento desaparece; la ambigüedad textual reside precisamente en la redacción de ambos artículos consecutivos.
- **Norma A (`codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico` `art-44`, Art. 425 rango 3, `vigente`, sha `e16c8dcf0bc8`):** «La sanción pecuniaria menor es la imposición económica equivalente al cuatro por ciento (4%) de la remuneración mensual del servidor público por el cometimiento de una tercera falta leve en un periodo no superior a los trescientos sesenta y cinco días, contados a partir del cometimiento de la primera falta.»
- **Norma B (`codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico` `art-45`, Art. 425 rango 3, `vigente`, sha `194065cacb68`):** «La sanción pecuniaria mayor es la imposición económica del ocho por ciento (8%) de la remuneración mensual, por el cometimiento de una falta grave; o por la reincidencia de tres o más faltas leves en un periodo no superior a trescientos sesenta y cinco días, contados desde el cometimiento de la primera falta.»

## 2. Familia B — Contradicciones deónticas (`CD01`–`CD02`)

### CD01. Desempeño simultáneo de vocal de Junta Parroquial y servidor público (Constitución art. 230.1 vs. LOSEP art. 12 inc. 4)

- **Calificación:** `tension_constitucional_deontica` · **Alcance:** `entre_normas` · **Modalidades:** `prohibido` vs. `permitido` · **Z3:** `UNSAT((obligatorio -> permitido) ∧ ¬permitido ∧ permitido)` · **Lean 4:** `cert_CD01`
- **Análisis:** El art. 230 numeral 1 de la Constitución (rango 1) prohíbe desempeñar más de un cargo público simultáneamente con la única excepción de la docencia universitaria. En contraste, el inciso cuarto del art. 12 de la LOSEP (rango 3, vigente sin modulación) declara expresamente compatible el ejercicio del cargo de vocal de Junta Parroquial con el desempeño simultáneo como servidora o servidor público cuando el horario lo permita.
- **Supuestos jurídicos explícitos:**
  - Supuesto individualizado: persona que ejerce simultáneamente dos cargos públicos remunerados (vocal de Junta Parroquial rural y servidor público no docente universitario), con compatibilidad horaria.
  - Se excluye del modelado el supuesto de músicos de orquestas sinfónicas en conservatorios (donde el conservatorio podría no ser público) y el inc. 3 sobre delegaciones no remuneradas a directorios; el inc. 5 prevé licencia sin remuneración para servidores de carrera electos, pero el inc. 4 autoriza expresamente el desempeño simultáneo para vocales parroquiales.
- **Norma A (`constitucion-de-la-republica-del-ecuador` `art-230`, Art. 425 rango 1, `vigente`, sha `b7c7aa253f25`):** «En el ejercicio del servicio público se prohíbe, además de lo que determine la ley:

1. Desempeñar más de un cargo público simultáneamente a excepción de la docencia universitaria siempre que su horario lo permita.»
- **Norma B (`ley-organica-del-servicio-publico` `art-12`, Art. 425 rango 3, `vigente`, sha `af8a6f278b66`):** «El ejercicio del cargo de quienes sean elegidos para integrar, en calidad de vocales, las Juntas Parroquiales, no será incompatible con el desempeño de sus funciones como servidoras o servidores públicos, o docentes, siempre y cuando su horario de trabajo lo permita.»

### CD02. Afiliación gremial obligatoria y prohibición de contratación de choferes no afiliados (Constitución arts. 66.13 y 326.7 vs. Ley de Choferes Profesionales arts. 2 y 4)

- **Calificación:** `incompatibilidad_preconstitucional_en_corpus` · **Alcance:** `entre_normas` · **Modalidades:** `permitido` vs. `prohibido` · **Z3:** `UNSAT((obligatorio -> permitido) ∧ permitido ∧ ¬permitido)` · **Lean 4:** `cert_CD02`
- **Análisis:** Los arts. 66.13 y 326.7 de la Constitución (rango 1) garantizan la libertad de asociarse voluntariamente y desafiliarse libremente, permitiendo trabajar sin afiliación gremial compulsiva. En oposición textual directa, la Ley de Ejercicio Profesional de los Choferes Profesionales (rango 4, vigente en el corpus) exige al chofer estar afiliado a la Federación (art. 2) y prohíbe a todo empleador contratar a quien no cumpla ese requisito (art. 4).
- **Supuestos jurídicos explícitos:**
  - Distinción de sujetos: (i) el chofer profesional con título y licencia que ejerce su libertad constitucional de no afiliarse o desafiliarse (CRE arts. 66.13 y 326.7), frente a (ii) la exigencia legal de afiliación a la Federación (art. 2) y la prohibición dirigida a todo empleador público o privado de contratarlo (art. 4).
  - Norma preconstitucional conservada como `vigente` en el corpus sin derogatoria expresa posterior; su eficacia material actual queda condicionada a la Disposición Derogatoria Única de la Constitución de 2008 y la jurisprudencia constitucional sobre afiliación gremial compulsiva.
- **Norma A (`constitucion-de-la-republica-del-ecuador` `art-66`, Art. 425 rango 1, `vigente`, sha `d4cd58b76b10`):** «13. El derecho a asociarse, reunirse y manifestarse en forma libre y voluntaria.»
- **Norma A2 (`constitucion-de-la-republica-del-ecuador` `art-326`, Art. 425 rango 1, `vigente`, sha `0c10212787d7`):** «7. Se garantizará el derecho y la libertad de organización de las personas trabajadoras, sin autorización previa. Este derecho comprende el de formar sindicatos, gremios, asociaciones y otras formas de organización, afiliarse a las de su elección y desafiliarse libremente.»
- **Norma B (`ley-de-ejercicio-profesional-de-los-choferes-profesionales` `art-2`, Art. 425 rango 4, `vigente`, sha `2b12279f36f7`):** «Para desempeñarse en la calidad de chofer profesional se requiere haber obtenido el título profesional en una de las escuelas de Capacitación de Choferes del país legalmente autorizadas; encontrarse afiliado a la Federación de Choferes Profesionales del Ecuador; y poseer licencia de chofer en una de las categorías técnicas reconocidas.»
- **Norma B2 (`ley-de-ejercicio-profesional-de-los-choferes-profesionales` `art-4`, Art. 425 rango 4, `vigente`, sha `e68bc00c2fc6`):** «Toda entidad o empresa del sector público o privado está prohibida de emplear en calidad de chofer profesional a quienes no cumplan los requisitos establecidos en el artículo 2 de la presente Ley.»

## 3. Familia C — Definiciones legales incompatibles (0 certificados)

Tras la auditoría jurídica estricta contra el texto literal completo, **0 definiciones legales** quedaron certificadas como incompatibles con efecto normativo contradictorio demostrado. Las 3 divergencias terminológicas inicialmente minadas (`Receptor` en Salud vs. Donación y Trasplantes, frontera de 12 años en Código Civil vs. CNA, y `Otros cuidadores` en Primera Infancia vs. Malnutrición) se excluyeron por quedar circunscritas a sus respectivas leyes/programas o depender de una hipótesis interpretativa discutible, y se documentan en la sección 5.

## 4. Familia D — Duplicaciones de competencia institucional (`CC01`)

### CC01. Duplicación textual de supervisión antilavado sobre empresas de cambio de divisas (Ley de Lavado de Activos art. 65.1.c vs. art. 65.2.f)

- **Calificación:** `duplicacion_atribuciones_sin_deslinde_interno` · **Entidades:** `Superintendencia de Bancos` vs. `Superintendencia de Economía Popular y Solidaria` · **Sectores compartidos:** `publico, privado, popular_solidario` · **Z3:** `SAT('Superintendencia de Bancos' != 'Superintendencia de Economía Popular y Solidaria' ∧ sector ∈ A ∧ sector ∈ B ∧ ¬coord_en_art65) -> comunes=['publico', 'privado', 'popular_solidario']` · **Lean 4:** `cert_CC01`
- **Análisis:** Dentro del art. 65 de la Ley Orgánica de Prevención del Lavado de Activos, el numeral 1 literal c) asigna el control y supervisión de «las empresas dedicadas al cambio de divisas del sector financiero público, privado y del popular y solidario» a la Superintendencia de Bancos, mientras el numeral 2 literal f) asigna textualmente los mismos tres sectores (publico, privado, popular_solidario) a la Superintendencia de Economía Popular y Solidaria sin deslinde interno en el artículo (con coordinación general posterior de la UAFE en el art. 71).
- **Supuestos jurídicos explícitos:**
  - No se presupone exclusividad institucional absoluta (el art. 65 enumera organismos de supervisión antilavado y su numeral 7 admite otras entidades facultadas; además, la supervisión antilavado es distinta de la prudencial del COMF).
  - El art. 71 atribuye a la UAFE la coordinación general y disposición de supervisiones focalizadas, de seguimiento o especiales; sin embargo, dentro del propio art. 65 ambos numerales atribuyen literalmente los tres sectores completos sin deslinde sectorial entre Superintendencia de Bancos y SEPS (a diferencia de la partición de los arts. 62 y 74 del COMF).
- **Norma A (`ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos` `art-65`, Art. 425 rango 3, `vigente`, sha `4a6057d3a39d`):** «1. Superintendencia de Bancos:» … «c. Las empresas dedicadas al cambio de divisas del sector financiero público, privado y del popular y solidario;»
- **Norma B (`ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos` `art-65`, Art. 425 rango 3, `vigente`, sha `4a6057d3a39d`):** «2. Superintendencia de Economía Popular y Solidaria:» … «f. Las empresas dedicadas al cambio de divisas del sector financiero público, privado y popular y solidario;»
- **Contexto de coordinación general (`ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos` `art-71`, `vigente`, sha `8b00cf3eb78c`):** «De acuerdo al enfoque basado en riesgos, la Unidad de Análisis Financiero y Económico debe coordinar y disponer a las entidades supervisoras, realizar supervisiones focalizadas, de seguimiento o especiales a sujetos obligados con la finalidad de realizar o hacer inspecciones eficaces.»

## 5. Candidatos descartados en auditoría jurídica estricta (12 excluidos)

Para garantizar cero falsos positivos, se retiraron los siguientes 12 candidatos tras revisar contexto completo, derogatorias generales del COIP, sucesiones orgánicas y alcance sectorial:

| ID previo | Familia | Par normativo | Motivo de exclusión |
| --- | --- | --- | --- |
| `CQ02 (retirado)` | A | `ley-de-derechos-y-amparo-al-paciente:art-13 vs codigo-organico-integral-penal:art-218` | Exclusividad penal del art. 17 COIP y Disposición Derogatoria Vigésimo Sexta del COIP; residuo legislativo no certificable como vigencia penal concurrente. |
| `CQ03 (retirado)` | A | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-20 vs codigo-organico-integral-penal:art-217-1` | Mismo defecto de exclusividad y derogatoria general del COIP (art. 17 y DD 26.ª), más diferencias de sujeto activo y elementos típicos. |
| `CQ05 (retirado)` | A | `ley-organica-que-regula-el-apoyo-complementario...:art-9 vs art-16` | El art. 16 no fija una duración autónoma de 180 días calendario; se trata de imprecisión terminológica y no de dos vencimientos incompatibles. |
| `CQ07 (retirado)` | A | `ley-de-defensa-contra-incendios:art-26.5 vs codigo-organico-integral-penal:art-391.4` | Exclusividad penal del art. 17 y DD 26.ª del COIP y ámbito diferenciado entre vehículos de servicio público y automotores en general. |
| `CD02 (retirado)` | B | `constitucion:art-66.29.c vs ley-organica-de-la-contraloria-general-del-estado:art-88` | Equiparación no demostrada entre coerción administrativa/testifical y privación de libertad por deudas del art. 66.29.c. |
| `CD03 (retirado)` | B | `constitucion:art-66.29.c vs codigo-organico-general-de-procesos:art-140` | El apremio procesal civil requiere orden judicial previa bajo el régimen de idoneidad/proporcionalidad de los arts. 134–136 COGEP; no equivale automáticamente a prisión por deudas. |
| `CD05 (retirado)` | B | `constitucion:art-66.13 vs ley-de-ejercicio-profesional-de-las-enfermeras-y-enfermeros-del-e:art-6` | Remite al derogado Código de la Salud y requiere verificación de eficacia material separada; art. 194 LOS no declara exclusividad de requisitos. |
| `DF01 (retirado)` | C | `ley-organica-de-salud:art-259 vs ley-organica-de-donacion-y-trasplante:definiciones` | Definiciones circunscritas a cada ley y la ley especial reconoce expresamente el autoinjerto, banco autólogo y trasplante del mismo receptor. |
| `DF02 (retirado)` | C | `codigo-civil:art-21 vs codigo-de-la-ninez-y-adolescencia:art-4` | La inclusividad de «hasta los doce años» es una hipótesis interpretativa discutible (con art. 33 CC) y el CNA es ley especial en su ámbito. |
| `DF03 (retirado)` | C | `ley-organica-de-la-primera-infancia:art-6.f vs ley-organica-para-prevenir-y-erradicar-la-malnutricion:art-5` | Definiciones circunscritas a sus respectivas leyes y programas distintos (Paquete Integral vs. Paquete Priorizado) sin incompatibilidad normativa demostrada. |
| `CC01 (retirado)` | D | `ley-de-hidrocarburos:art-11 vs art-78-innum-3` | Sucesión institucional DNH → ARCH en la Disposición Transitoria Tercera de la reforma hidrocarburífera de 2010; referencia orgánica residual. |
| `CC02 (retirado)` | D | `ley-de-regimen-tributario-interno:art-107-c vs ley-de-pasantias-en-el-sector-empresarial:art-9` | Falta identidad de objeto jurídico: cobro de diferencia tributaria (SRI) frente a multa sancionatoria del triple de la deducción. |

## 6. Garantías de verificación

- **0 `sorry`, 0 `axiom`, 0 `native_decide`** en `lean/LeyesEc/Contradicciones/` (verificado por `lake build` y `#print axioms` en `lean/pruebas/contradicciones-axiomas.lean`).
- **Predicados cerrados** sobre `hechosCuantitativos`, `hechosDeonticos` y `hechosCompetencia` (sin listas externas inyectables).
- **6 pruebas sembradas negativas quirúrgicas** (`lean/pruebas/sembrada-contradicciones-*.lean`) rechazadas por el kernel de Lean 4.
- **Pruebas unitarias y de mutación Z3 individuales 7/7** (`scripts/test_contradicciones.py`): cada uno de los 7 hallazgos falla en Z3 al mutar su texto literal de entrada manteniendo los patrones sintácticos, incluida la inyección de cláusula de coordinación al final del `art-65` completo en `CC01`.
- **Cero duplicados** frente a los 20 hallazgos previos (`R01`–`R16`, `A01`, `D01`–`D02`, `T06`) y **0 rastros de servicios externos**.
