# Informe Sectorial — Fase 6A: Deriva Semántica en Citas Vigentes y Rebotes de Sentencias CC (420 leyes)

## 1. Resumen ejecutivo y métricas verificadas

- **Corpus auditado:** `420/420` leyes vigentes (`31.380` unidades: `30.009` vigentes, `1.110` derogadas, `165` inconstitucionales, `96` moduladas).
- **Huellas SHA-256:** `corpus/normas.jsonl = 2f1dd56f5159`, `corpus/articulos/*.jsonl = 513f8e116475`.
- **Nuevos errores reales certificados en Fase 6A:** **`14`** (`10` en Frente 1 — Deriva semántica `DS01`–`DS10` + `4` en Frente 2 — Rebotes de sentencias CC `CC6_01`–`CC6_04`).
- **Acumulado global certificado:** `156 + 14 =` **`170` errores reales** (`0` falsos positivos, `0` duplicados contra los `156` históricos, `0` regresiones contra los `234` descartes históricos).
- **Descartes documentados en Fase 6A:** `19` (`12` Frente 1 + `7` Frente 2, `D6A_01`–`D6A_19`).
- **Verificación formal Lean 4.36.0 + Z3 5.5.0:** `31` teoremas públicos nuevos en `LeyesEc.Fase6` (`100 %` auditados con `#print axioms`, `0 sorry`, `0 native_decide`, `0` axiomas custom), `19` pruebas sembradas negativas aisladas rechazadas en kernel y `14/14` pruebas de mutación negativa end-to-end en Z3.

### Telemetría del barrido 420/420

| Indicador | Valor |
| --- | ---: |
| Normas vigentes barridas | 420 |
| Citas `vigente -> vigente` totales analizadas | 5.472 |
| Citas `vigente -> vigente` internas | 4.411 |
| Citas `vigente -> vigente` externas | 1.061 |
| Unidades `.inconstitucional` barridas (`expulsión stub`) | 165 (58) |
| Unidades `.modulado` barridas | 96 |
| Pares explícitos `vigente -> inconstitucional` detectados | 54 |
| Pares relativos `vigente -> inconstitucional` detectados | 12 |
| Pares explícitos `vigente -> modulado` detectados | 65 |
| Pares relativos `vigente -> modulado` detectados | 9 |
| Pares `parcial-activo -> expulsión stub inconstitucional` detectados | 2 |

## 2. Frente 1 — Deriva semántica en citas vigentes (`DS01`–`DS10`, 10 hallazgos)

Citas donde tanto el origen como el destino existen y se encuentran `.vigente`, pero tras reformas, codificaciones o renumeraciones la unidad destino cambió por completo de materia respecto de lo que describe o exige la norma remitente.

| ID | Subclase | Origen (`.vigente`) | Destino (`.vigente`) | Referencia verdadera | Explicación concisa |
| --- | --- | --- | --- | --- | --- |
| `DS01` | `1A_deriva_interna` | `codigo-tributario:art-56-7` | `codigo-tributario:art-56-6` | `codigo-tributario:art-56-2` (`.vigente`) | El art. 56.7 del Código Tributario remite expresamente al «artículo 56.6 que define los aspectos transigibles en materia tributaria», pero el art. 56.6 vigente se limita a remitir a los requisitos formales de la solicitud (art. 119); los aspectos transigibles constan en el art. 56.2. |
| `DS02` | `1A_deriva_interna` | `ley-de-companias:art-445` | `ley-de-companias:art-369` | `ley-de-companias:art-377` (`.vigente`) | El art. 445 de la Ley de Compañías reserva la multa «sin perjuicio de lo previsto en el Artículo 369» (antigua disolución de oficio por infracción legal), pero tras la reforma societaria el art. 369 vigente regula la cancelación post-liquidación en disolución de pleno derecho; la disolución de oficio por inobservancia pasó al art. 377 num. 2. |
| `DS03` | `1A_deriva_interna` | `ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta` | `ley-organica-de-comunicacion:art-105` | — | La Disposición Transitoria Décima Cuarta de la LOC concede a herederos de concesionarios fallecidos «el beneficio del 20% del puntaje total al que hace referencia el Art. 105», pero tras las reformas a la LOC el art. 105 vigente suprimió dicho beneficio y ya no menciona puntaje ni porcentaje alguno (el puntaje adicional pasó al art. 107 con un tope de hasta el 30 % por etapa). |
| `DS04` | `1B_deriva_externa_leyes` | `ley-de-los-corredores-de-bienes-raices:art-3` | `codigo-de-comercio:art-77` | — | El art. 3 lit. d) de la Ley de los Corredores de Bienes Raíces exige para ser corredor cumplir el art. 77 del Código de Comercio (antiguo régimen de corredores de 1960), pero en el Código de Comercio vigente (2019) el art. 77 regula exclusivamente los contratos inteligentes basados en software. |
| `DS05` | `1B_deriva_externa_leyes` | `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-33` | `codigo-de-comercio:art-33` | — | El art. 33 de la Ley de EURL dispensa «la fijación a que se refiere el artículo 33 del Código de Comercio» (fijación de extractos en el Registro Mercantil bajo el CCom 1960), pero en el Código de Comercio vigente (2019) el art. 33 prohíbe trasladar la contabilidad fuera de la oficina mercantil. |
| `DS06` | `1B_deriva_externa_leyes` | `codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-148` | `codigo-de-comercio:art-204` | — | El art. 148 del Libro II (Ley de Mercado de Valores) del COMF somete la negociación secundaria de valores de titularización al art. 204 del Código de Comercio (cesión de créditos en el CCom 1960), pero el art. 204 del CCom vigente (2019) regula únicamente la emisión física o electrónica de facturas comerciales negociables. |
| `DS07` | `1B_deriva_externa_leyes` | `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-64` | `ley-de-companias:art-393` | `ley-de-companias:art-380` (`.vigente`) | El art. 64 de la Ley de EURL cuenta la prescripción de 5 años desde «la publicación del último aviso a los acreedores a que se refiere el artículo 393 de la Ley de Compañías», pero tras la reforma societaria el art. 393 vigente solo ordena elaborar el balance inicial de liquidación (el llamamiento a acreedores migró al art. 380). |
| `DS08` | `1B_deriva_externa_leyes` | `ley-organica-del-servicio-exterior:art-169` | `ley-organica-del-servicio-publico:art-49` | `ley-organica-del-servicio-publico:art-48` (`.modulado`) | El art. 169 de la Ley Orgánica del Servicio Exterior remite a las «causales de destitución... determinadas en el Art. 49 de la LOSEP», conservando la numeración de la derogada LOSCCA; en la LOSEP vigente las causales de destitución están en el art. 48, mientras el art. 49 regula la inhabilidad posterior a la destitución. |
| `DS09` | `1B_deriva_externa_leyes` | `ley-para-la-concesion-de-la-loteria-del-futbol:art-12` | `ley-de-regimen-tributario-interno:art-100` | — | El art. 12 inciso final de la Ley para la Concesión de la Lotería del Fútbol manda ajustar anual y acumulativamente las garantías según el art. 100 de la LRTI, pero en la LRTI vigente (Codificación 2004) el art. 100 regula únicamente la multa del 3 % mensual por declaración tardía. |
| `DS10` | `1C_deriva_externa_const_politica_a_cre2008` | `ley-de-hidrocarburos:art-12-a` | `constitucion-de-la-republica-del-ecuador:art-46` | — | El art. 12-A de la Ley de Hidrocarburos —reformado expresamente en 2010 sin armonizar la remisión— sujeta los contratos de participación petrolera al «numeral uno del artículo 46 de la Constitución Política» (referencia remanente a la derogada Carta de 1978/1993 cuyo alias constitucional resuelve al art. 46 de la CRE 2008, que regula la atención nutricional de niños menores de seis años). |

### Evidencia textual verbatim — Frente 1 (`DS01`–`DS10`)

#### `DS01` — `codigo-tributario:art-56-7` → `codigo-tributario:art-56-6`

- **Dominio exigido por el origen:** definición de aspectos transigibles en materia tributaria.
- **Dominio actual del destino vigente:** remisión formal a requisitos de solicitud del art. 119.
- **Origen verbatim:** «…dar, o incluso en la sustanciación de un reclamo administrativo. En este caso, se podrá transar sobre todos los aspectos previstos en el artículo 56.6 que define los aspectos transigibles en materia tributaria. La transacción extraprocesal procederá también en casos de obligaciones tributarias contenidas en actos administrativos de determinación…»
- **Destino verbatim:** «A efectos de la solicitud de transacción se observarán los requisitos establecidos en el artículo 119 del presente cuerpo legal.»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS01_certificado`.

#### `DS02` — `ley-de-companias:art-445` → `ley-de-companias:art-369`

- **Dominio exigido por el origen:** disolución de oficio sancionatoria por contravención legal o estatutaria.
- **Dominio actual del destino vigente:** cancelación registral post-liquidación y simplificación documental en disolución de pleno derecho.
- **Origen verbatim:** «…la resolución de la Superintendencia que imponga la sanción, ante el respectivo Tribunal Distrital de lo Contencioso Administrativo. La sanción de multa se entiende sin perjuicio de otras responsabilidades legales en que puedan incurrir las sociedades o sus dirigentes y sin perjuicio de lo previsto en el Artículo 369 de esta Ley. El producto de las multas acrecentará los fondos del Ministerio de Salud.»
- **Destino verbatim:** «Concluido el proceso de liquidación, la compañía se cancelará siguiendo el trámite previsto en esta Ley. La Superintendencia no podrá solicitar documentos adicionales a los estrictamente necesarios para dar efectivo cumplimiento a lo dispuesto en esta sección para la disolución de pleno derecho, y procurará que el proceso sea eficiente y rápido. En lo no…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS02_certificado`.

#### `DS03` — `ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta` → `ley-organica-de-comunicacion:art-105`

- **Dominio exigido por el origen:** beneficio del 20 % del puntaje total en concurso de renovación de frecuencias.
- **Dominio actual del destino vigente:** naturaleza de dominio público del espectro radioeléctrico y plazo general de concesión de 15 años (sin mención de puntaje ni del 20 %).
- **Origen verbatim:** «…concurso para renovar la concesión de la frecuencia se constituirán en una persona jurídica, en un plazo de hasta 180 días, y recibirán el beneficio del 20% del puntaje total al que hace referencia el Art. 105 de esta Ley.»
- **Destino verbatim:** «El espectro radioeléctrico es un bien de dominio público del Estado, inalienable, imprescriptible e inembargable. Por lo tanto, el Estado se reserva el derecho de su administración, regulación, control y gestión. La administración para el uso y aprovechamiento técnico de este recurso público estratégico la ejercerá el Estado central a través de la autoridad…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS03_certificado`.

#### `DS04` — `ley-de-los-corredores-de-bienes-raices:art-3` → `codigo-de-comercio:art-77`

- **Dominio exigido por el origen:** requisitos legales para ejercer como corredor (antiguo CCom 1960 art. 77).
- **Dominio actual del destino vigente:** definición y régimen de contratos inteligentes producidos por programas informáticos (CCom 2019).
- **Origen verbatim:** «…la licencia de corredor profesional; c) haber tenido negocio o corretaje de bienes raíces por lo menos durante un año de actividad; d) cumplir lo dispuesto en el artículo 77 del Código de Comercio y las demás leyes; y, e) los demás requisitos contemplados en las diversas leyes.»
- **Destino verbatim:** «Son contratos inteligentes los producidos por programas informáticos usados por dos o más partes, que acuerdan cláusulas y suscriben electrónicamente. El programa de contrato inteligente permite facilitar la firma o expresión de la voluntad de las partes, así como asegura su cumplimiento, mediante disposiciones instruidas por las partes, que pueden incluso…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS04_certificado`.

#### `DS05` — `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-33` → `codigo-de-comercio:art-33`

- **Dominio exigido por el origen:** fijación registral de extractos en el Registro Mercantil (antiguo CCom 1960 art. 33).
- **Dominio actual del destino vigente:** prohibición de trasladar libros de contabilidad fuera de la oficina mercantil y regla de compulsa (CCom 2019).
- **Origen verbatim:** «…en dicho registro una copia auténtica de la escritura respectiva y una copia certificada de la correspondiente resolución judicial, sin necesidad de la fijación a que se refiere el artículo 33 del Código de Comercio. Si la empresa fuere a tener sucursales, la inscripción antedicha también se practicará en el o los cantones en que tales sucursales…»
- **Destino verbatim:** «No podrá obligarse a un comerciante o empresario a trasladar su contabilidad fuera de su oficina mercantil; además, en caso de que las cuentas y los libros se encontraren en otra localidad, podrá someterse el examen o compulsa a un juez del lugar donde se llevaren los libros mediante la petición correspondiente. El examen y compulsa se harán en presencia…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS05_certificado`.

#### `DS06` — `codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-148` → `codigo-de-comercio:art-204`

- **Dominio exigido por el origen:** reglas de cesión y negociación secundaria de valores nominativos o a la orden derivados de titularización (antiguo CCom 1960 art. 204).
- **Dominio actual del destino vigente:** emisión física en tres ejemplares y envío electrónico de facturas comerciales negociables (CCom 2019).
- **Origen verbatim:** «…pudiendo tales cupones ser nominativos o a la orden, según corresponda a las características de los valores a los cuales se adhieren. La negociación secundaria de estos valores se regirá por las disposiciones contenidas en el Art. 204 del Código de Comercio. En el contrato de fiducia se deberá contemplar el procedimiento a seguir en el caso que los inversionistas no ejercieren sus derechos…»
- **Destino verbatim:** «Las facturas comerciales negociables podrán emitirse en forma física o electrónica. Las que se emitan de manera física se extenderán en tres ejemplares de los cuales el original es para el comprador o adquirente de los bienes, derechos o servicios. La primera y la segunda copia serán para el emisor, siendo únicamente transferible la primera copia, misma que…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS06_certificado`.

#### `DS07` — `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-64` → `ley-de-companias:art-393`

- **Dominio exigido por el origen:** publicación de aviso / llamamiento a los acreedores en liquidación (hito de inicio de prescripción de 5 años).
- **Dominio actual del destino vigente:** elaboración del balance inicial de liquidación por el liquidador dentro de 30 días (sin avisos ni publicaciones a acreedores).
- **Origen verbatim:** «…el capital y las ganancias les hubiere correspondido en la liquidación. Esta acción prescribirá en cinco años, contados a partir de la publicación del último aviso a los acreedores a que se refiere el artículo 393 de la Ley de Compañías.»
- **Destino verbatim:** «El liquidador elaborará, en un término no mayor a treinta días desde la inscripción de su nombramiento, un balance inicial de liquidación, que será puesto en conocimiento del área de control de la Superintendencia, o quien hiciere sus veces, para su revisión y aprobación.»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS07_certificado`.

#### `DS08` — `ley-organica-del-servicio-exterior:art-169` → `ley-organica-del-servicio-publico:art-49`

- **Dominio exigido por el origen:** catálogo de causales de destitución del servicio público (art. 49 de la derogada LOSCCA, hoy art. 48 LOSEP).
- **Dominio actual del destino vigente:** inhabilidad sobreviniente para desempeñar puestos públicos de quien ya fue destituido.
- **Origen verbatim:** «Son causales de destitución, además de las consignadas en la presente Ley, las determinadas en el Art. 49 de la Ley Orgánica del Servicio Público.»
- **Destino verbatim:** «Sin perjuicio de la responsabilidad civil o penal a que hubiere lugar, quien hubiere sido destituido luego del correspondiente sumario administrativo por asuntos relacionados con una indebida administración, manejo, custodia o depósito de recursos públicos, bienes públicos o por delitos relacionados con estos asuntos, quedará inhabilitado para el desempeño…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS08_certificado`.

#### `DS09` — `ley-para-la-concesion-de-la-loteria-del-futbol:art-12` → `ley-de-regimen-tributario-interno:art-100`

- **Dominio exigido por el origen:** procedimiento de ajuste anual y acumulativo de cuantías (antigua LRTI 1989 art. 100).
- **Dominio actual del destino vigente:** multa sancionatoria del 3 % mensual por retraso en la presentación de declaraciones tributarias (Codificación 2004).
- **Origen verbatim:** «…de las garantías establecidas en los literales c) y d) del artículo 12 de esta Ley, cuya cuantía constará en la escritura pública, se ajustará anual y acumulativamente, siguiendo el procedimiento establecido en el artículo 100 de la Ley de Régimen Tributario Interno.»
- **Destino verbatim:** «Los sujetos pasivos que, dentro de los plazos establecidos en el reglamento, no presenten las declaraciones tributarias a que están obligados, serán sancionados sin necesidad de resolución administrativa con una multa equivalente al 3% por cada mes o fracción de mes de retraso en la presentación de la declaración, la cual se calculará sobre el impuesto…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS09_certificado`.

#### `DS10` — `ley-de-hidrocarburos:art-12-a` → `constitucion-de-la-republica-del-ecuador:art-46`

- **Dominio exigido por el origen:** delegación excepcional de exploración/explotación de hidrocarburos (sectores estratégicos en la derogada Constitución Política de 1978/1993 art. 46 num. 1; hoy arts. 316 y 408 CRE 2008).
- **Dominio actual del destino vigente:** medidas estatales de protección y atención nutricional de niñas, niños y adolescentes menores de seis años (Constitución de la República 2008 art. 46 num. 1).
- **Origen verbatim:** «…y explotación de hidrocarburos, aquéllos celebrados por el Estado por intermedio de la Secretaría de Hidrocarburos, mediante los cuales delega a la contratista con sujeción a lo dispuesto en el numeral uno del artículo 46 de la Constitución Política de la República, la facultad de explorar y explotar hidrocarburos en el área del contrato, realizando por su cuenta y riesgo todas las…»
- **Destino verbatim:** «El Estado adoptará, entre otras, las siguientes medidas que aseguren a las niñas, niños y adolescentes: 1. Atención a menores de seis años, que garantice su nutrición, salud, educación y cuidado diario en un marco de protección integral de sus derechos. 2. Protección especial contra cualquier tipo de explotación laboral o económica. Se prohíbe el trabajo de…»
- **Verificación Z3 / Lean:** coherencia `UNSAT`, testigo de deriva `SAT`, mutación negativa end-to-end `OK`, anclas en kernel `LeyesEc.Fase6.f6a_DS10_certificado`.

## 3. Frente 2 — Rebotes de sentencias de la Corte Constitucional (`CC6_01`–`CC6_04`, 4 hallazgos)

Dependencias operativas rotas o normas vigentes/subsistentes que quedaron huérfanas o contradictorias por rebote tras expulsiones íntegras dictadas por la Corte Constitucional / Tribunal Constitucional (sin duplicar `CR03`, `DI01` ni los descartes históricos).

| ID | Sentencia CC | Origen | Destino expulsado | Explicación concisa |
| --- | --- | --- | --- | --- |
| `CC6_01` | 22-19-IN/25 (R.O. Edición Constitucional No. 23, 2025-04-15) | `ley-organica-de-simplificacion-y-progresividad-tributaria:art-58` (`.vigente`) | `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-novena` (`.inconstitucional`) | El art. 58 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria contiene una interpretación auténtica cuyo único objeto normativo es la Disposición Derogatoria Novena de la LOPAM, expulsada íntegramente por la Sentencia CCE 22-19-IN/25 (R.O. E.C. 23, 15-04-2025), que además moduló el art. 47 de la Ley de Incentivos. |
| `CC6_02` | 22-19-IN/25 (R.O. Edición Constitucional No. 23, 2025-04-15) | `ley-organica-de-simplificacion-y-progresividad-tributaria:art-59` (`.vigente`) | `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-decima` (`.inconstitucional`) | El art. 59 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria interpreta exclusivamente la Disposición Derogatoria Décima de la LOPAM, expulsada íntegramente por la Sentencia CCE 22-19-IN/25 (R.O. E.C. 23, 15-04-2025), que además moduló el art. 5 de la Ley Orgánica para el Equilibrio de las Finanzas Públicas. |
| `CC6_03` | 72-24-IN/25 (R.O. Edición Constitucional No. 2, 2025-03-20) | `ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-reformatoria-segunda` (`.vigente`) | `ley-de-seguridad-social:art-28-1` (`.inconstitucional`) | La Disposición Reformatoria Segunda lit. c) de la Ley de Fortalecimiento y Sostenibilidad Crediticia (R.O. 136-5S, 01-10-2025) sustituye únicamente el «inciso octavo del artículo 28.1» de la Ley de Seguridad Social más de seis meses después de que la Sentencia CCE 72-24-IN/25 (R.O. E.C. 2, 20-03-2025) expulsara íntegramente dicho art. 28.1, dejando en el corpus un mandato presupuestario huérfano (con causal de destitución a vocales del IESS) para un proceso electoral jurídicamente inexistente. |
| `CC6_04` | Resolución 0038-2007-TC (R.O. 336-2S, 2008-05-14) | `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-3` (`.inconstitucional`) | `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-4` (`.inconstitucional`) | La Res. 0038-2007-TC expulsó del art. 3 únicamente el inciso segundo del literal a), dejando subsistente la regla orgánica que exige designar representantes «por cada sector de actividad ante la Asamblea General, según lo previsto en el artículo 4 de esta Ley»; pero la misma resolución expulsó íntegramente el art. 4 («(Declarado inconstitucional)»), dejando sin definición legal los sectores de representación. |

### Evidencia textual verbatim — Frente 2 (`CC6_01`–`CC6_04`)

#### `CC6_01` — `ley-organica-de-simplificacion-y-progresividad-tributaria:art-58` → `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-novena`

- **Sentencia constitucional:** 22-19-IN/25 (R.O. Edición Constitucional No. 23, 2025-04-15).
- **Origen verbatim:** «Interpretación de la Disposición Derogatoria Novena de la Ley Orgánica de las Personas Adultas Mayores.- Interprétese la Disposición Derogatoria Novena, en el sentido que deroga única y exclusivamente al Capítulo VIII, Reformas a la Ley del Anciano, de la Ley Orgánica de Incentivos a la Producción y Prevención del Fraude Fiscal, publicada en el Primer Suplemento del Registro Oficial No. 405, de 29 de diciembre de 2014.»
- **Destino verbatim:** «(Declarado inconstitucional)»
- **Verificación Z3 / Lean:** validez `UNSAT`, testigo de rebote `SAT`, mutación negativa end-to-end `OK`, teorema en kernel `LeyesEc.Fase6.f6a_CC6_01_certificado`.

#### `CC6_02` — `ley-organica-de-simplificacion-y-progresividad-tributaria:art-59` → `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-decima`

- **Sentencia constitucional:** 22-19-IN/25 (R.O. Edición Constitucional No. 23, 2025-04-15).
- **Origen verbatim:** «Interpretación de la Disposición Derogatoria Décima de la Ley Orgánica de las Personas Adultas Mayores.- Interprétese la Disposición Derogatoria Décima, en el sentido que deroga única y exclusivamente al artículo 5 de la Ley Orgánica para el Equilibrio de las Finanzas Públicas, publicada en el Suplemento del Registro Oficial No. 744, de 29 de abril de 2016.»
- **Destino verbatim:** «(Declarado inconstitucional)»
- **Verificación Z3 / Lean:** validez `UNSAT`, testigo de rebote `SAT`, mutación negativa end-to-end `OK`, teorema en kernel `LeyesEc.Fase6.f6a_CC6_02_certificado`.

#### `CC6_03` — `ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-reformatoria-segunda` → `ley-de-seguridad-social:art-28-1`

- **Sentencia constitucional:** 72-24-IN/25 (R.O. Edición Constitucional No. 2, 2025-03-20).
- **Origen verbatim:** «…Sustitúyase el literal c) del artículo 28, por el siguiente texto: “c) Un vocal en representación de la Función Ejecutiva, quien será designado por el Presidente de la República mediante Decreto Ejecutivo.” c) Sustitúyase el inciso octavo del artículo 28.1, por el siguiente texto: “El presupuesto del costo operativo del proceso electoral para la elección del representante de los asegurados y del representante de los empleadores que conforman el Consejo Directivo del…»
- **Destino verbatim:** «El presupuesto del costo operativo del proceso electoral para la elección del representante de los asegurados y del representante de los empleadores que conforman el Consejo Directivo del Instituto Ecuatoriano de Seguridad Social será determinado por el máximo órgano ejecutivo del IESS, quien elaborará el presupuesto correspondiente con cargo a los recursos institucionales del IESS, que constan en el fondo de la Administradora General, y remitirá al Consejo Nacional Electoral para su aprobación. El presupuesto deberá ser aprobado por el Consejo Nacional Electoral en un término máximo de quince (15) días contados desde la presentación por parte del máximo órgano ejecutivo del IESS; de no resolverse en dicho plazo, se dará por aprobado. Una vez aprobado por el Consejo Nacional Electoral, el presupuesto será remitido al Consejo Directivo del IESS, que dispondrá de un término máximo de cinco (5) días para su ejecución; el no pronunciamiento será causal de destitución de los vocales. En ningún caso se podrá utilizar los recursos de los demás fondos.»
- **Verificación Z3 / Lean:** validez `UNSAT`, testigo de rebote `SAT`, mutación negativa end-to-end `OK`, teorema en kernel `LeyesEc.Fase6.f6a_CC6_03_certificado`.

#### `CC6_04` — `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-3` → `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-4`

- **Sentencia constitucional:** Resolución 0038-2007-TC (R.O. 336-2S, 2008-05-14).
- **Origen verbatim:** «…con un representante principal y un representante alterno por cada sector de actividad ante la Asamblea General, según lo previsto en el artículo 4 de esta Ley. Establecer para su funcionamiento una cuota mensual. b) El Directorio, que estará conformado por dos vocales…»
- **Destino verbatim:** «(Declarado inconstitucional)»
- **Verificación Z3 / Lean:** validez `UNSAT`, testigo de rebote `SAT`, mutación negativa end-to-end `OK`, teorema en kernel `LeyesEc.Fase6.f6a_CC6_04_certificado`.

## 4. Candidatos auditados y descartados (`D6A_01`–`D6A_19`, 19 descartes)

| ID | Frente | Norma y unidad | Destino revisado | Categoría | Motivo del descarte |
| --- | --- | --- | --- | --- | --- |
| `D6A_01` | Frente 1 | `codigo-del-trabajo:art-409` | `codigo-del-trabajo:art-539` | `falsa_alarma_solape_lexico` | Aunque el primer inciso del art. 539 trata competencias generales del Ministerio de Trabajo, su inciso tercero sí fija las jurisdicciones territoriales de las Direcciones Regionales del Trabajo (Quito, Guayaquil, Cuenca, etc.) a las que remite el art. 409. |
| `D6A_02` | Frente 1 | `ley-de-inquilinato:art-35` | `ley-de-inquilinato:art-28` | `falsa_alarma_solape_lexico` | El art. 28 vigente sí contiene íntegramente vigentes los literales a), b) y c) sobre excepciones de plazo mínimo (hoteles/pensiones, residencia transitoria y exhibiciones/espectáculos de corta duración). |
| `D6A_03` | Frente 1 | `ley-de-companias:art-440` | `ley-de-companias:art-442` | `falsa_alarma_solape_lexico` | El art. 442 vigente regula exactamente el procedimiento de notificación de informes escritos de inspección, término de treinta días para descargos y resolución del Superintendente. |
| `D6A_04` | Frente 1 | `ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-18` | `ley-organica-que-regula-la-interrupcion-voluntaria-del-embarazo-p:art-20` | `lectura_compatible_no_incontrovertible` | Aunque el art. 19 enumera los requisitos habilitantes de denuncia/declaración, el art. 20 fija los cuatro elementos obligatorios de validez del consentimiento informado; admite lectura literal compatible y se descarta bajo estándar de 0 falsos positivos. |
| `D6A_05` | Frente 1 | `ley-para-la-reforma-de-las-finanzas-publicas:art-57` | `constitucion-de-la-republica-del-ecuador:art-35` | `transitoria_plazo_historico_agotado` | La remisión al «numeral 9 del artículo 35» de la Constitución Política de 1998 forma parte de un mandato transitorio de 30 días posteriores a la promulgación de 1999 para reclasificar cargos públicos, ya agotado. |
| `D6A_06` | Frente 1 | `ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-quinta` | `codigo-tributario:art-323` | `regimen_tributario_extinto` | Aunque el art. 323 del Código Tributario vigente regula penas y no pago indebido, la Disposición General Quinta regula exclusivamente la devolución del extinto Impuesto a la Circulación de Capitales de 1999–2000. |
| `D6A_07` | Frente 1 | `ley-organica-de-comunicacion:disposicion-transitoria-decima-octava` | `ley-de-companias:art-408` | `transitoria_plazo_historico_agotado` | Aunque los arts. 406–410 de la Ley de Compañías migraron a cancelación de compañías domésticas, la DT 18.ª de la LOC fijó un plazo cerrado de adecuación de dos años desde 2013 ya vencido. |
| `D6A_08` | Frente 1 | `ley-de-reforma-tributaria:disposicion-final-unica` | `codigo-tributario:art-10` | `clausula_entrada_en_vigencia_historica` | Pese al desplazamiento +1 hacia el art. 11 del Código Tributario (Codificación 2005), la Disposición Final Única únicamente reguló la entrada en vigencia inicial de la Ley de Reforma Tributaria de 2001. |
| `D6A_09` | Frente 2 | `codigo-organico-general-de-procesos:art-104` | `codigo-organico-general-de-procesos:art-363` | `salvado_por_sentencia_cc` | La propia Sentencia CCE 6-22-IN/25 (párr. 19 y resolutiva 2) declaró que tras la Disposición Derogatoria Segunda de la LFP (2018) los arts. 102–106 COGEP ya no rigen para laudos arbitrales extranjeros y moduló retroactivamente el art. 363 num. 5 desde 2018. |
| `D6A_10` | Frente 2 | `ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de:art-4` | `ley-de-jubilacion-especial-de-los-trabajadores-de-la-industria-de:art-1` | `salvado_por_sentencia_cc` | La Sentencia CCE 56-21-IN/23 (párrs. 97.iii y 100–103) mantuvo deliberadamente vigentes/modulados los arts. 4 y 5 como fuente de financiamiento mientras se expide una nueva ley orgánica para los beneficiarios con ultractividad. |
| `D6A_11` | Frente 2 | `ley-de-regimen-tributario-interno:disposicion-transitoria-tercera-2` | `ley-de-regimen-tributario-interno:art-89-innum-2` | `efectos_diferidos_obligaciones_pasadas` | La Sentencia CCE 58-11-IN/22 expulsó el Impuesto Ambiental a la Contaminación Vehicular con efectos diferidos desde 01-01-2025; la regla de extinción de obligaciones pendientes por chatarrización sigue siendo coherente respecto de deudas devengadas hasta 2024. |
| `D6A_12` | Frente 2 | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:disposicion-transitoria-tercera` | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-15` | `transitoria_plazo_historico_agotado` | Aunque la Sentencia 002-18-SIN-CC expulsó el art. 15 (tope de 24 SBU a utilidades), la DT Tercera únicamente fijó la fecha de entrada en vigor al 1 de enero de 2016, ya agotada. |
| `D6A_13` | Frente 2 | `ley-organica-del-sistema-nacional-de-contratacion-publica:disposicion-transitoria-primera` | `ley-organica-de-integridad-publica` | `clausula_transitoria_seguridad_juridica` | La Sentencia CCE 52-25-IN/25 expulsó la LOIP con efectos hacia el futuro en contratación pública; la cláusula transitoria de la LOSNCP que respeta trámites y contratos ya iniciados al amparo de la LOIP es coherente y no un rebote roto. |
| `D6A_14` | Frente 2 | `codigo-organico-de-la-funcion-judicial:art-230-3` | `codigo-organico-de-la-funcion-judicial:art-230-1` | `salvado_por_restitucion_sentencia_cc` | La Sentencia CCE 51-25-IN/25 expulsó la adición de «conflicto armado interno» al art. 230.1 restableciendo su texto de 2020; el numeral 1 del art. 230.1 sigue vigente y operativo para delitos de corrupción y crimen organizado. |
| `D6A_15` | Frente 1 | `ley-para-la-reforma-de-las-finanzas-publicas:art-42` | `codigo-tributario:art-20` | `regimen_tributario_extinto` | Los arts. 38–43 de la Ley 99-24 crearon un impuesto extraordinario único por el año 1999 sobre vehículos motorizados (no el impuesto anual permanente, que rige en la Ley de Reforma Tributaria de 2001 cuyo art. 11 ya incluye la concordancia «20 (21)»); se descarta por régimen tributario histórico extinguido. |
| `D6A_16` | Frente 1 | `ley-del-registro-unico-de-contribuyentes:art-20` | `codigo-tributario:art-355` | `concordancia_editorial_no_oficial` | La Codificación de la Ley del RUC (12-08-2004) es anterior a la Codificación del Código Tributario (14-06-2005); el paréntesis «(355)» tras «artículo 394» constituye una concordancia editorial no oficial desplazada en +1 respecto del antiguo art. 354, consistente con el descarte previo del Bloque 2 sobre el art. 21 de la misma Ley. |
| `D6A_17` | Frente 1 | `ley-para-la-reforma-de-las-finanzas-publicas:disposicion-general-tercera` | `constitucion-de-la-republica-del-ecuador:art-271` | `habilitacion_constitucional_1998_superada_art301_cre` | La habilitación al Presidente para otorgar exoneraciones tributarias por Decreto bajo el art. 271 inc. 2 de la Constitución de 1998 fue materialmente suprimida por la reserva de ley estricta del art. 301 de la Constitución de 2008 (no se trata de una deriva vigente->vigente por mera renumeración). |
| `D6A_18` | Frente 1 | `ley-organica-de-la-procuraduria-general-del-estado:disposicion-final-segunda` | `constitucion-de-la-republica-del-ecuador:art-143` | `clausula_entrada_en_vigencia_historica` | Cláusula final declarativa de jerarquía orgánica y entrada en vigencia de la Codificación de 2004 que invoca el art. 143 de la Constitución de 1998; sin impacto operativo sustantivo en régimen vigente, consistente con D6A_08. |
| `D6A_19` | Frente 2 | `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-6` | `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-4` | `par_gemelo_consolidado_en_cc6_04` | Segundo de los dos pares detectados en `pares_parcial_activo_a_stub_inconstitucional`: remite al mismo art. 4 expulsado por Res. 0038-2007-TC ya certificado en `CC6_04` (`art-3 -> art-4`), y `art-6` consta además referenciado como destino parcial en el descarte histórico de Fase 4A; se documenta como descarte para cerrar el 2/2 de la telemetría sin duplicar el hallazgo ni solapar el catálogo previo. |

## 5. Congelación y trazabilidad

- **Capas congeladas preservadas (0 bytes modificados):** `LeyesEc/Ejecutable/**`, `LeyesEc/Fase4/**`, `LeyesEc/Fase5/**`, todos los `lean/resultados/z3-*.json` previos y `informes/informe-maestro-420-leyes.md` (cuya consolidación definitiva se realizará en el Bloque 6D).
- **Artefactos producidos:** `lean/resultados/z3-f6-deriva-rebote.json`, `lean/LeyesEc/Fase6/Base6.lean`, `lean/LeyesEc/Fase6/DerivaYReboteCC.lean`, `lean/LeyesEc/Fase6.lean`, `lean/pruebas/fase6-axiomas.lean`, `lean/pruebas/fase6-control.lean`, `19` pruebas sembradas negativas `lean/pruebas/sembrada-fase6a-*.lean`, `scripts/auditar_fase6_deriva_rebote.py`, `scripts/generar_lean_fase6_deriva_rebote.py`, `scripts/test_fase6_deriva_rebote.py` e `informes/fase6a-deriva-rebote-cc.md`.
