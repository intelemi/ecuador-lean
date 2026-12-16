# Informe Maestro Definitivo — Formalización Formal 420/420 de las Leyes Vigentes del Ecuador (Lean 4.36.0 + Z3 5.5.0 · Bloques 1–3F + Fase 4A–4D + Fase 5A–5D + Fase 6A–6D)

## Tablero Ejecutivo Maestro

| Indicador clave | Valor definitivo verificado | Detalle y trazabilidad |
|---|---:|---|
| Normas vigentes formalizadas (`corpus/`) | **420/420** | 100 % de las normas vigentes respaldadas (21 sin facsímil oficial retiradas en Bloque 1; 0 rastros residuales; huella `normas.jsonl`: `2f1dd56f5159`) |
| Capa separada de reglamentos generales (`reglamentos/`) | **16 reglamentos** | `3.459` unidades reglamentarias vigentes/derogadas en capa separada (0 bytes modificados en `corpus/`, huella `catalogo.jsonl`: `9aef933307b7`, 0 rastros comerciales) |
| Unidades normativas legales (`corpus/`) | **31.380** | `vigente`: 30.009 (`10.466` ejecutables + `16.665` L4 + `2.878` estructurales), `derogado`: 1.110, `inconstitucional`: 165, `modulado`: 96 (huella 420 archivos: `513f8e116475`) |
| Cobertura Motor Híbrido 5B (reglas / artículos) | **66,38 % / 79,48 %** | `10.109/15.230` reglas activas y `8.318/10.466` artículos ejecutables activos (`5.121` reglas irreductibles en abstención `.indeterminadoL4`) |
| Leyes con motor profundo y anclas `.vigente` | **184 leyes / 1.517 anclas** | `91` (`A1`–`A6`) + `55` (`4D`) + `38` (`5C`) · **Grupo A cerrado `81/81 = 100 %`** · 8 grandes códigos = `510` anclas profundas (0 solape probado en kernel) |
| Errores reales certificados acumulados | **187** | `19` base + `54` B1 + `7` B2 + `17` B3 + `23` 4A + `2` 4B + `2` 4C + `2` 4D + `25` 5A + `1` 5B + `1` 5C + `3` 5D + **`14` 6A + `8` 6B + `9` 6C** (**0 duplicados**, **290 descartes documentados**) |
| Contraste oficial Registro Oficial 6D (`187/187`) | **64 oficiales / 187 neto blindado** | **`21`** `verificado_primario_ro` (`11,23 %`) + **`43`** `verificado_estatal` (`22,99 %`) + **`123`** `requiere_revision_primaria` (`65,78 %`) + **`0`** `depurado_por_contraste_ro` → **Total neto blindado = `187`** (`lean/resultados/auditoria-ro-187.json`) |
| Teoremas públicos Lean 4.36.0 (puro, sin Mathlib) | **8.273** | `0 sorry`, `0 native_decide`, `0` axiomas custom · **2.954 teoremas únicos** en `#print axioms` (`98/98` en `fase6-axiomas.lean`) |
| Pruebas sembradas negativas y tests Python | **437 / 160** | **437** pruebas sembradas rechazadas por el kernel de Lean 4 · **160** métodos `test_*` declarados en AST en **20/20 suites** ejecutadas por `scripts/validar.sh` (`python3 -O`, `0 ast.Assert`, manejo explícito de `z3.unknown`) |

---

## 1. Cobertura estructural 420/420, capa de reglamentos (16), Motor Híbrido 5B y motores profundos

La correspondencia 1-a-1 entre el corpus oficial de **420 normas** (`LeyesEc.Corpus.catalogoNormas`), la partición en 6 áreas disjuntas (`A1`–`A6`) y el balance exacto de las **31.380** unidades (conservando el 100 % de las **30.009** vigentes, 0 perdidas) está probada en el kernel de Lean 4. En Fase 6C se incorporó una capa separada `reglamentos/` con **16 reglamentos generales vigentes** (`3.459` unidades, SHA-256 verificado, 0 bytes modificados en `corpus/`). Sobre el IR de **36.211 reglas** (`reglas/*.jsonl`), el Motor Híbrido Tipado de Fase 5B elevó las reglas ejecutables activas a **`10.109` (`66,38 %`)** y los artículos ejecutables activos a **`8.318` (`79,48 %`)**, manteniendo abstención honesta `.indeterminadoL4` en las `5.121` reglas irreductibles. En paralelo, los motores manuales profundos cubren **`184` leyes** (cerrando el **100 % del Grupo A: `81/81`**) y **`1.517` anclas `.vigente`** verificadas en kernel.

| Área | Nombre | Normas | Unidades | Vigentes | Ejecutables | A1–A6 (leyes / anclas) | 4D (leyes / anclas) | 5C (leyes / anclas) | Total leyes profundas |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `A1` | Tributario, Financiero y Monetario | 58 | 4.431 | 4.035 | 1.585 | 5 / 117 | 10 / 37 | 12 / 57 | 27 |
| `A2` | Laboral y Seguridad Social | 49 | 2.772 | 2.529 | 880 | 15 / 151 | 8 / 24 | 0 / 0 | 23 |
| `A3` | Societario, Mercantil y Civil | 37 | 7.033 | 6.840 | 1.936 | 16 / 172 | 8 / 21 | 1 / 5 | 25 |
| `A4` | Procesal, Penal y Administrativo | 44 | 5.619 | 5.369 | 2.034 | 14 / 141 | 10 / 37 | 11 / 53 | 35 |
| `A5` | Constitucional, Territorial y Derechos | 137 | 5.521 | 5.364 | 1.861 | 16 / 105 | 9 / 32 | 4 / 21 | 29 |
| `A6` | Sectorial Económico y Social | 95 | 6.004 | 5.872 | 2.170 | 25 / 106 | 10 / 26 | 10 / 47 | 45 |
| **Total** | **6 áreas disjuntas y exhaustivas** | **420** | **31.380** | **30.009** | **10.466** | **91 / 792** | **55 / 177** | **38 / 183** | **184** |

### 1.1 Profundización acumulada en los 8 grandes códigos troncales (`510` anclas `.vigente`, 0 solape)

| Código troncal | Anclas A1–A6 | Anclas 4C | Anclas 5D | Total código |
|---|---:|---:|---:|---:|
| Código Civil (`codigo-civil`) | 27 | 17 | **+26** | **70** |
| Código Orgánico Integral Penal (`codigo-organico-integral-penal`) | 19 | 18 | **+26** | **63** |
| Código Orgánico General de Procesos (`codigo-organico-general-de-procesos`) | 19 | 25 | **+26** | **70** |
| Código Orgánico de Organización Territorial, Autonomía y Descentralización (`codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion`) | 13 | 23 | **+26** | **62** |
| Código Orgánico Monetario y Financiero (`codigo-organico-monetario-y-financiero`) | 8 | 16 | **+26** | **50** |
| Ley de Régimen Tributario Interno (`ley-de-regimen-tributario-interno`) | 9 | 15 | **+26** | **50** |
| Código del Trabajo (`codigo-del-trabajo`) | 25 | 24 | **+26** | **75** |
| Código Orgánico Administrativo (`codigo-organico-administrativo`) | 25 | 19 | **+26** | **70** |
| **Total 8 grandes códigos** | **145** | **157** | **+208** | **510** |

---

## 2. Catálogo maestro consolidado de los 187 errores reales certificados

| Fase / Bloque | Rango de IDs | Cantidad | Artefacto Z3 | Capa Lean 4 |
|---|---|---:|---|---|
| Paso 2B (Base: Reglas y Conflictos) | `R01`–`R16`, `D01`–`D02`, `T06` | 19 | `lean/resultados/z3-auditoria.json` | `LeyesEc.Reglas` |
| Bloque 1 (Técnica legislativa y tablas) | `ET01`–`ET07`, `LC01`, `RC01`–`RC03`, `CR01`–`CR05`, `CI01`–`CI04`, `DI01`, `DD01`–`DD33` | 54 | `lean/resultados/z3-tecnica-y-tablas.json` | `LeyesEc.Tecnica` |
| Bloque 2 (Contradicciones cruzadas) | `CQ01`–`CQ04`, `CD01`–`CD02`, `CC01` | 7 | `lean/resultados/z3-contradicciones.json` | `LeyesEc.Contradicciones` |
| Bloque 3A–3F (Ejecutable `A1`–`A6`) | `EA01`–`EA17` | 17 | `ejecutable-a1.json` + `z3-a2..a6-anomalias.json` | `LeyesEc.Ejecutable.A1`–`A6` |
| Fase 4A (Remisiones rotas 420/420) | `RM01`–`RM23` | 23 | `lean/resultados/z3-f4-remisiones.json` | `LeyesEc.Fase4.Remisiones` |
| Fase 4B (Cruces inter-área 420/420) | `IX01`–`IX02` | 2 | `lean/resultados/z3-f4-cruces-interarea.json` | `LeyesEc.Fase4.CrucesInterarea` |
| Fase 4C (Profundización 8 códigos) | `PC01`–`PC02` | 2 | `lean/resultados/z3-f4-codigos-profundo.json` | `LeyesEc.Fase4.CodigosProfundo` |
| Fase 4D (Profundización 55 leyes restantes) | `PL01`–`PL02` | 2 | `lean/resultados/z3-f4-leyes-restantes.json` | `LeyesEc.Fase4.LeyesRestantes` |
| Fase 5A (Cacería alto retorno 420/420) | `LD01`–`LD23`, `SR01`–`SR02` | 25 | `lean/resultados/z3-f5-caceria.json` | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| Fase 5B (Motor Híbrido Tipado) | `HB01` | 1 | `lean/resultados/z3-f5-hibrido.json` | `LeyesEc.Fase5.MotorHibrido` |
| Fase 5C (Cierre 100 % Grupo A) | `GA01` | 1 | `lean/resultados/z3-f5-grupo-a.json` | `LeyesEc.Fase5.GrupoACierre` |
| Fase 5D (Ampliación 8 grandes códigos) | `CA01`–`CA03` | 3 | `lean/resultados/z3-f5-codigos-ampliado.json` | `LeyesEc.Fase5.CodigosAmpliado` |
| Fase 6A (Deriva semántica y rebotes CC) | `DS01`–`DS10`, `CC6_01`–`CC6_04` | 14 | `lean/resultados/z3-f6-deriva-rebote.json` | `LeyesEc.Fase6.DerivaYReboteCC` |
| Fase 6B (Cruces transversales 420/420) | `PR6_01`–`PR6_02`, `DF6_01`–`DF6_02`, `CM6_01`, `MN6_01`–`MN6_03` | 8 | `lean/resultados/z3-f6-cruces-transversales.json` | `LeyesEc.Fase6.CrucesTransversales` |
| Fase 6C (Leyes 420 vs. 16 Reglamentos) | `UV6_01`–`UV6_03`, `DR6_01`–`DR6_02`, `RR6_01`–`RR6_04` | 9 | `lean/resultados/z3-f6-leyes-vs-reglamentos.json` | `LeyesEc.Fase6.LeyesVsReglamentos` |
| **Gran total definitivo certificado (auditado 187/187 en Fase 6D)** | **187 identificadores únicos** | **187** | **20 JSONs + `auditoria-ro-187.json`** | **7 capas Lean 4 (0 `sorry`)** |

### 2.1 Paso 2B — Conflictos base, letras/cifras y tramos (19: `R01`–`R16`, `D01`–`D02`, `T06`)

| ID | Norma(s) y artículo(s) | Categoría y resumen | Verificación |
|---|---|---|---|
| `R01` | `codigo-de-la-ninez-y-adolescencia:art-159` vs. `codigo-civil:art-316` | Edad mínima del adoptante (Código Civil vs. Código de la Niñez y Adolescencia) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R02` | `codigo-civil:art-314` vs. `codigo-de-la-ninez-y-adolescencia:art-157` | Edad máxima de la persona adoptable (Código Civil vs. Código de la Niñez y Adolescencia) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R03` | `codigo-del-trabajo:art-168` vs. `codigo-del-trabajo:art-157` | Duración máxima del contrato de aprendizaje artesanal (Código del Trabajo arts. 157 y 168) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R04` | `codigo-tributario:art-188` vs. `codigo-tributario:art-185` | Base de posturas en primer señalamiento de remate tributario (Código Tributario arts. 185 y 188) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R05` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:disposicion-transitoria-tercera` vs. `constitucion-de-la-republica-del-ecuador:disposicion-transitoria-primera` | Plazo máximo para conformar regiones autónomas (Constitución vs. COOTAD) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R06` | `ley-de-regimen-tributario-interno:art-111` vs. `codigo-tributario:art-103` | Multa por inobservancia de instrucciones de la administración tributaria (Código Tributario vs. LRTI) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R07` | `ley-de-regimen-tributario-interno:art-106` vs. `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-primera` | Multa máxima por no entrega de información financiera (LRTI art. 106 vs. Ley de Reactivación Económica DG 1.ª) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R08` | `codigo-del-trabajo:art-165` vs. `codigo-del-trabajo:art-168` | Porcentaje máximo de aprendices en empresas industriales (Código del Trabajo arts. 165 y 168) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R09` | `codigo-del-trabajo:art-42-3` vs. `codigo-del-trabajo:art-42-3` | Cuota de trabajadores mayores de 40 años (Código del Trabajo art. 42.3) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R10` | `ley-de-seguridad-social-de-la-policia-nacional:art-33` vs. `ley-de-seguridad-social-de-la-policia-nacional:art-41` | Pensión de viudedad para único derechohabiente (Ley de Seguridad Social de la Policía Nacional arts. 33 y 41) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R11` | `ley-organica-de-extincion-de-dominio:art-23` vs. `ley-organica-de-extincion-de-dominio:art-35` | Término vs. plazo de dos días para audiencia de medidas cautelares (Ley Orgánica de Extinción de Dominio arts. 23 y 35) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R12` | `ley-organica-de-participacion-ciudadana:art-27` vs. `ley-organica-de-participacion-ciudadana:art-25-innum-1` | Término del CNE para admitir o negar solicitud de revocatoria (LOPC arts. 25 innumerado 1 y 27) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R13` | `ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-194` vs. `ley-organica-de-personal-y-disciplina-de-las-fuerzas-armadas:art-195` | Solapamiento falta leve vs. falta grave por pérdida de material (Ley de Personal y Disciplina FFAA arts. 194 y 195) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R14` | `ley-organica-de-regulacion-contra-la-competencia-desleal:art-41` vs. `ley-organica-de-regulacion-contra-la-competencia-desleal:art-73` | Prescripción de acciones civiles por competencia desleal (Ley contra la Competencia Desleal arts. 41 y 73) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R15` | `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-103` vs. `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-269` | Plazo del CNE para remitir expediente de apelación de candidaturas al TCE (Código de la Democracia arts. 103 y 269) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `R16` | `ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3` vs. `ley-organica-para-la-planificacion-y-desarrollo-integral-de-la-circunscripcion-territorial-especial-amazonica:art-41-3` | Inversión de unidades en escala progresiva de sanciones (Ley Orgánica Amazónica art. 41.3) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `D01` | `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:disposicion-transitoria-cuadragesima-octava` | Letras 180 != cifras 130 (dias_habiles) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `D02` | `ley-organica-para-la-regulacion-y-control-del-tabaco:disposicion-transitoria-tercera` | Letras 300 != cifras 360 (dias) | `LeyesEc.Reglas` / `z3-auditoria.json` |
| `T06` | `ley-de-regimen-tributario-interno:art-97-6` | Tabla de tramos con defectos estructurales | `LeyesEc.Reglas` / `z3-auditoria.json` |

### 2.2 Bloque 1 — Técnica legislativa, tablas y dependencias rotas (54)

| ID | Categoría | Norma(s) y artículo(s) | Resumen | Verificación |
|---|---|---|---|---|
| `ET01` | `fila_ausente_tabla` | `ley-de-regimen-tributario-interno:art-10` | Fila ausente para 9 meses consecutivos en tabla de deducción adicional por contratación de mujeres | `LeyesEc.Tecnica` |
| `ET02` | `hueco_frontera` | `ley-organica-para-enfrentar-el-conflicto-armado-interno-la-crisi:art-13` | Hueco exacto en USD 5.000.000,00 en la tabla de contribución temporal de bancos y cooperativas (ejercicio 2023) | `LeyesEc.Tecnica` |
| `ET03` | `inversion_monto` | `ley-de-incremento-de-las-pensiones-jubilares-del-instituto-ecuato:art-1` | Doble inversión de pensión resultante en tabla de incrementos jubilares del IESS (pensiones en curso al 31-12-2003) | `LeyesEc.Tecnica` |
| `ET04` | `solape_escala` | `codigo-organico-integral-penal:art-317` | Solape de condiciones monetarias expresas en lavado de activos (COIP art. 317) | `LeyesEc.Tecnica` |
| `ET05` | `solape_anidado` | `codigo-organico-integral-penal:art-325` | Solape anidado en la escala de sanciones a personas jurídicas (COIP art. 325) | `LeyesEc.Tecnica` |
| `ET06` | `ambiguedad_fronteras` | `codigo-organico-del-ambiente:art-323` | Ambigüedad de fronteras en 1, 5 y 10 FB en grupos de capacidad económica ambiental (COA art. 323) | `LeyesEc.Tecnica` |
| `ET07` | `vacio_superior_escala` | `codigo-organico-integral-penal:art-70` | Vacío superior en la tabla general de multas del COIP (art. 70 tope 30 años vs. tipos vigentes de 30–35 años) | `LeyesEc.Tecnica` |
| `LC01` | `letras_cifras` | `ley-organica-para-la-justicia-laboral-y-reconocimiento-del-trabaj:art-68` | sesenta != 65 | `LeyesEc.Tecnica` |
| `RC01` | `referencia_circular` | `codigo-de-la-ninez-y-adolescencia:art-182` | El encabezado introductorio del art. 182 exige «Además de lo dispuesto en el artículo 182» antes de listar sus siete requisitos sustantivos de adopción internacional (remisión circular intr… | `LeyesEc.Tecnica` |
| `RC02` | `referencia_circular` | `ley-organica-de-economia-circular-inclusiva:art-53` | El art. 53 regula exclusivamente infracciones y sanciones; sin embargo, su numeral 1 remite en bucle a «los incentivos contemplados en el artículo 53 de esta Ley», inexistentes en ese artíc… | `LeyesEc.Tecnica` |
| `RC03` | `referencia_circular` | `ley-para-prevenir-y-reducir-la-perdida-y-el-desperdicio-de-alimen:art-26` | El art. 26 tipifica la infracción muy grave por reincidencia del «literal b) del artículo 26», citándose a sí mismo en bucle cerrado y sin poseer ningún literal b) (las infracciones graves… | `LeyesEc.Tecnica` |
| `CR01` | `cita_relativa_rota` | `codigo-civil:art-1051` → `art-1050` | en el artículo anterior (`derogado`) | `LeyesEc.Tecnica` |
| `CR02` | `cita_relativa_rota` | `codigo-del-trabajo:art-180` → `art-181` | en el artículo siguiente (`derogado`) | `LeyesEc.Tecnica` |
| `CR03` | `cita_relativa_rota` | `ley-de-seguridad-social:art-177` → `art-176` | del artículo anterior (`inconstitucional`) | `LeyesEc.Tecnica` |
| `CR04` | `cita_relativa_rota` | `ley-organica-de-defensa-del-consumidor:art-85` → `art-84` | en el artículo anterior (`derogado`) | `LeyesEc.Tecnica` |
| `CR05` | `cita_relativa_rota` | `ley-organica-de-salud:art-150` → `art-149` | del artículo precedente (`derogado`) | `LeyesEc.Tecnica` |
| `CI01` | `cita_subunidad_rota` | `codigo-organico-monetario-y-financiero:art-255` → `art-14` | Subunidad `numeral numeral 37` inexistente | `LeyesEc.Tecnica` |
| `CI02` | `cita_subunidad_rota` | `codigo-organico-monetario-y-financiero:art-394` → `art-14` | Subunidad `numeral numeral 26` inexistente | `LeyesEc.Tecnica` |
| `CI03` | `cita_subunidad_rota` | `ley-organica-para-el-desarrollo-de-la-acuicultura-y-pesca:disposicion-transitoria-octava` → `art-15` | Subunidad `numeral numeral 27` inexistente | `LeyesEc.Tecnica` |
| `CI04` | `cita_subunidad_rota` | `ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-sexta` → `art-18` | Subunidad `literal literal g)` inexistente | `LeyesEc.Tecnica` |
| `DI01` | `dep_inconstitucional` | `ley-de-camaras-de-mineria-del-ecuador:art-5` → `ley-de-camaras-de-mineria-del-ecuador:art-2` | artículo segundo | `LeyesEc.Tecnica` |
| `DD01` | `dep_derogado` | `codigo-civil:art-1069` → `codigo-civil:art-1050` | numeral 7o. del Art. 1050 | `LeyesEc.Tecnica` |
| `DD02` | `dep_derogado` | `codigo-de-la-ninez-y-adolescencia:art-285` → `codigo-de-la-ninez-y-adolescencia:art-277` | artículo 277 de este Código | `LeyesEc.Tecnica` |
| `DD03` | `dep_derogado` | `codigo-organico-de-la-economia-social-de-los-conocimientos-creatividad-e-innovacion:art-508` → `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-27` | Art. 27 número 7 de la Ley Orgánica de Control del Poder de Mercado | `LeyesEc.Tecnica` |
| `DD04` | `dep_derogado` | `codigo-organico-monetario-y-financiero:art-78` → `codigo-organico-monetario-y-financiero:art-73` | artículo 73 | `LeyesEc.Tecnica` |
| `DD05` | `dep_derogado` | `codigo-organico-monetario-y-financiero:art-114` → `codigo-organico-monetario-y-financiero:art-277` | artículo 277 | `LeyesEc.Tecnica` |
| `DD06` | `dep_derogado` | `codigo-organico-monetario-y-financiero:art-284` → `codigo-organico-monetario-y-financiero:art-192` | artículo 192 | `LeyesEc.Tecnica` |
| `DD07` | `dep_derogado` | `codigo-organico-monetario-y-financiero:art-289` → `codigo-organico-monetario-y-financiero:art-192` | artículo 192 | `LeyesEc.Tecnica` |
| `DD08` | `dep_derogado` | `codigo-organico-monetario-y-financiero:art-303` → `codigo-organico-monetario-y-financiero:art-192` | artículo 192 | `LeyesEc.Tecnica` |
| `DD09` | `dep_derogado` | `codigo-tributario:art-56` → `codigo-tributario:art-247` | artículo 247 | `LeyesEc.Tecnica` |
| `DD10` | `dep_derogado` | `codigo-tributario:art-176` → `codigo-tributario:art-248` | artículo 248 | `LeyesEc.Tecnica` |
| `DD11` | `dep_derogado` | `codigo-tributario:art-287` → `codigo-tributario:art-230` | artículos 230, 231 y 232 de este Código | `LeyesEc.Tecnica` |
| `DD12` | `dep_derogado` | `codigo-tributario:art-287` → `codigo-tributario:art-231` | artículos 230, 231 y 232 de este Código | `LeyesEc.Tecnica` |
| `DD13` | `dep_derogado` | `codigo-tributario:art-287` → `codigo-tributario:art-232` | artículos 230, 231 y 232 de este Código | `LeyesEc.Tecnica` |
| `DD14` | `dep_derogado` | `codigo-tributario:art-288` → `codigo-tributario:art-270` | artículos 179, 270 y siguientes de este Código | `LeyesEc.Tecnica` |
| `DD15` | `dep_derogado` | `codigo-tributario:art-306` → `codigo-tributario:art-229` | artículo 229 | `LeyesEc.Tecnica` |
| `DD16` | `dep_derogado` | `codigo-tributario:art-307` → `codigo-tributario:art-221` | inciso final del artículo 221 | `LeyesEc.Tecnica` |
| `DD17` | `dep_derogado` | `codigo-tributario:art-308` → `codigo-tributario:art-278` | artículo 278 | `LeyesEc.Tecnica` |
| `DD18` | `dep_derogado` | `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos:art-32` → `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos:art-9` | artículo 9 de esta ley | `LeyesEc.Tecnica` |
| `DD19` | `dep_derogado` | `ley-de-hidrocarburos:art-3` → `ley-de-hidrocarburos:art-7` | artículo 7 de esta Ley | `LeyesEc.Tecnica` |
| `DD20` | `dep_derogado` | `ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-22` → `ley-de-produccion-importacion-comercializacion-y-expendio-de-me:art-10` | artículo 10 de esta Ley | `LeyesEc.Tecnica` |
| `DD21` | `dep_derogado` | `ley-organica-de-economia-popular-y-solidaria:art-170` → `ley-organica-de-economia-popular-y-solidaria:art-85` | artículo 85 de la presente Ley | `LeyesEc.Tecnica` |
| `DD22` | `dep_derogado` | `ley-organica-de-empresas-publicas:art-29` → `codigo-del-trabajo:art-568` | artículo 568 y siguientes de la Codificación del Código del Trabajo | `LeyesEc.Tecnica` |
| `DD23` | `dep_derogado` | `ley-organica-de-la-funcion-legislativa:art-95-2` → `codigo-organico-monetario-y-financiero:art-47-3` | artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero | `LeyesEc.Tecnica` |
| `DD24` | `dep_derogado` | `ley-organica-de-salud:art-225` → `ley-organica-de-salud:art-252` | artículos 249, 250, 251, 252, 254 y 255 de esta Ley | `LeyesEc.Tecnica` |
| `DD25` | `dep_derogado` | `ley-organica-de-salud:art-241` → `ley-organica-de-salud:art-115` | artículos 32, 53, 61, 64, 74 inciso segundo, 101, 111 inciso segundo, 115, 120 inciso segundo, 122, 123, 167, 195, 198 y 202 literal a), de esta Ley | `LeyesEc.Tecnica` |
| `DD26` | `dep_derogado` | `ley-organica-de-salud:art-242` → `ley-organica-de-salud:art-40` | artículos 40, 47, 58 inciso segundo, 97, 103 y 124 de esta Ley | `LeyesEc.Tecnica` |
| `DD27` | `dep_derogado` | `ley-organica-de-salud:art-246` → `ley-organica-de-salud:art-41` | artículos 12 inciso segundo, 22, 29, 41, 48, 80, 110, 173 y 202 literal c), de esta Ley | `LeyesEc.Tecnica` |
| `DD28` | `dep_derogado` | `ley-organica-de-salud:art-247` → `ley-organica-de-salud:art-116` | artículos 104, 116, 121, 143, 159 inciso segundo, 186 y 192 incisos segundo y tercero, de esta Ley | `LeyesEc.Tecnica` |
| `DD29` | `dep_derogado` | `ley-organica-de-salud:art-248` → `ley-organica-de-salud:art-42` | artículos 42, 49, 137, 140, 141 inciso primero, 146, 164 y 170 de esta Ley | `LeyesEc.Tecnica` |
| `DD30` | `dep_derogado` | `ley-organica-de-salud:art-250` → `ley-organica-de-salud:art-149` | artículos 149 y 183 inciso segundo, de esta Ley | `LeyesEc.Tecnica` |
| `DD31` | `dep_derogado` | `ley-organica-para-el-fomento-productivo-atraccion-de-inversiones:disposicion-general-decima` → `ley-de-regimen-tributario-interno:art-9-3` | artículo 9.3 de la Ley de Régimen Tributario Interno | `LeyesEc.Tecnica` |
| `DD32` | `dep_derogado` | `ley-organica-para-la-reactivacion-de-la-economia-fortalecimiento:disposicion-general-sexta` → `ley-de-regimen-tributario-interno:art-9-3` | artículo 9.3. de la Ley de Régimen Tributario Interno | `LeyesEc.Tecnica` |
| `DD33` | `dep_derogado` | `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:disposicion-general-decima-septima` → `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i:art-27` | literal i) del artículo 27 de esta Ley | `LeyesEc.Tecnica` |

### 2.3 Bloque 2 — Contradicciones cruzadas (7: `CQ01`–`CQ04`, `CD01`–`CD02`, `CC01`)

| ID | Familia | Normas y artículos | Resumen | Verificación |
|---|---|---|---|---|
| `CQ01` | `A_cuantitativa` | `ley-de-seguridad-social-de-las-fuerzas-armadas:art-31` vs. `ley-de-seguridad-social-de-las-fuerzas-armadas:art-41` | Discordancia de porcentaje de montepío/viudedad para único derechohabiente (Ley de Seguridad Social de las FFAA arts. 31 y 41) | `LeyesEc.Contradicciones` |
| `CQ02` | `A_cuantitativa` | `codigo-de-comercio:art-726` vs. `codigo-organico-monetario-y-financiero:libro-iii-ley-general-de-seguros-codific--art-42` | Asimetría de plazos para pagar el siniestro de seguro ordinario (Código de Comercio art. 726 vs. COMF Libro III Ley General de Seguros art. 42) | `LeyesEc.Contradicciones` |
| `CQ03` | `A_cuantitativa` | `ley-de-companias:art-457` vs. `ley-de-companias:art-460` | Discordancia entre techo general de multas en SMV y sanción especial en SBU (Ley de Compañías arts. 457 y 460) | `LeyesEc.Contradicciones` |
| `CQ04` | `A_cuantitativa` | `codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico:art-44` vs. `codigo-organico-de-las-entidades-de-seguridad-ciudadana-y-orden-publico:art-45` | Solapamiento sancionatorio en la tercera falta leve dentro de 365 días (COESCOP arts. 44 y 45) | `LeyesEc.Contradicciones` |
| `CD01` | `B_deontica` | `constitucion-de-la-republica-del-ecuador:art-230` vs. `ley-organica-del-servicio-publico:art-12` | Desempeño simultáneo de vocal de Junta Parroquial y servidor público (Constitución art. 230.1 vs. LOSEP art. 12 inc. 4) | `LeyesEc.Contradicciones` |
| `CD02` | `B_deontica` | `constitucion-de-la-republica-del-ecuador:art-66` vs. `ley-de-ejercicio-profesional-de-los-choferes-profesionales:art-2` | Afiliación gremial obligatoria y prohibición de contratación de choferes no afiliados (Constitución arts. 66.13 y 326.7 vs. Ley de Choferes Profesionales arts. 2 y 4) | `LeyesEc.Contradicciones` |
| `CC01` | `D_competencia` | `ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-65` vs. `ley-organica-de-prevencion-deteccion-y-combate-del-delito-de-lavado-de-activos-y-de-la-financiacion-de-otros-delitos:art-65` | Duplicación textual de supervisión antilavado sobre empresas de cambio de divisas (Ley de Lavado de Activos art. 65.1.c vs. art. 65.2.f) | `LeyesEc.Contradicciones` |

### 2.4 Bloque 3 (`A1`–`A6`) — Formalización ejecutable (17: `EA01`–`EA17`)

| ID | Bloque / Área | Norma(s) y artículo(s) | Resumen | Verificación |
|---|---|---|---|---|
| `EA01` | Bloque 3A / A1 | `codigo-organico-monetario-y-financiero:art-264` | Intervalo sancionatorio vacío (piso 30 SBU > techo porcentual de activos) en entidades financieras medianas/pequeñas del segmento 1 o banca privada/pública | `LeyesEc.Ejecutable.A1.Comf` |
| `EA02` | Bloque 3B / A2 | `art-43-innum-1`, `disposicion-general-decima-primera`, `codigo-civil:art-37`, `codigo-civil:art-38` | Discordancia textual sobre la finalidad de las multas disciplinarias en la LOSEP (art. 43 innumerado 1: 50 % capacitación / 50 % gastos de organización vs. DG 11.ª: 100 % exclusivo capacita… | `LeyesEc.Ejecutable.A2 + z3-a2-anomalias.json` |
| `EA03` | Bloque 3B / A2 | `ley-organica-del-derecho-al-cuidado-humano:art-2`, `ley-organica-del-derecho-al-cuidado-humano:art-14`, `ley-organica-del-derecho-al-cuidado-humano:art-21`, `ley-organica-del-derecho-al-cuidado-humano:disposicion-reformatoria-servicio-publico-cuarta`, `ley-organica-del-derecho-al-cuidado-humano:disposicion-general-novena`, `ley-organica-del-derecho-al-cuidado-humano:disposicion-general-decima`, `ley-organica-del-derecho-al-cuidado-humano:disposicion-derogatoria-unica`, `ley-organica-del-servicio-publico:art-28` | Inconsistencia de técnica legislativa en la LOCH (2023) respecto de LOSEP art. 28 lit. f (15 meses adicionales vs. 12 meses adicionales dentro de los 15 meses de vida, con regla expresa de… | `LeyesEc.Ejecutable.A2 + z3-a2-anomalias.json` |
| `EA04` | Bloque 3B / A2 | `ley-de-seguridad-social-de-las-fuerzas-armadas:art-30`, `ley-de-seguridad-social-de-las-fuerzas-armadas:art-37`, `ley-de-seguridad-social-de-las-fuerzas-armadas:art-38`, `ley-de-seguridad-social-de-las-fuerzas-armadas:art-21`, `ley-de-seguridad-social-de-las-fuerzas-armadas:disposicion-transitoria-decima-cuarta`, `ley-de-seguridad-social-de-la-policia-nacional:art-32`, `ley-de-seguridad-social-de-la-policia-nacional:art-38`, `ley-de-seguridad-social-de-la-policia-nacional:art-39`, `ley-de-seguridad-social-de-la-policia-nacional:art-24`, `ley-de-seguridad-social-de-la-policia-nacional:disposicion-transitoria-decima-sexta` | Discontinuidad literal en la regla particular de cuantía del montepío en el punto exacto de 5 años (0 días adicionales) en ISSFA (arts. 37–38) e ISSPOL (arts. 38–39) | `LeyesEc.Ejecutable.A2 + z3-a2-anomalias.json` |
| `EA05` | Bloque 3C / A3 | `art-114`, `disposicion-transitoria-primera` | Inviabilidad aritmética condicionada del intervalo sancionatorio del artículo 114 de la LOSNCP (piso 10 SBU frente a techo 10 % del valor indebidamente retenido para montos < 100 SBU) | `LeyesEc.Ejecutable.A3 + z3-a3-anomalias.json` |
| `EA06` | Bloque 3C / A3 | `art-56`, `art-56-3`, `art-53-3`, `codigo-civil:art-33` | Divergencia de criterios temporales y materiales de reincidencia en los artículos 56 y 56-3 de la Ley del Sistema Ecuatoriano de la Calidad | `LeyesEc.Ejecutable.A3 + z3-a3-anomalias.json` |
| `EA07` | Bloque 3C / A3 | `art-19`, `art-50` | Solapamiento aparente de plazos prescriptivos para la devolución de pensiones de arrendamiento en la Ley de Inquilinato (art. 19: 2 años vs. art. 50: 6 meses salvo <= 2.000 sucres) | `LeyesEc.Ejecutable.A3 + z3-a3-anomalias.json` |
| `EA08` | Bloque 3D / A4 | `art-97`, `art-98`, `art-98-a`, `art-100` | Contradicción aritmética condicionada entre el tope de 30 puntos recuperables (LOTTTSV art. 98 inc. 5) y los 40 puntos de tres ciclos obligatorios (art. 98-a) | `LeyesEc.Ejecutable.A4 + z3-a4-anomalias.json` |
| `EA09` | Bloque 3D / A4 | `art-158`, `art-159`, `art-160`, `art-133`, `art-141`, `art-297`, `disposicion-transitoria-decima-primera`, `art-180`, `art-189` | Inconsistencia terminológica y de tipado temporal en el COA (art. 158 inc. 2 frente a arts. 133, 141, 297 y DT 11.ª en días, y arts. 180 y 189 en horas) | `LeyesEc.Ejecutable.A4 + z3-a4-anomalias.json` |
| `EA10` | Bloque 3D / A4 | `art-42`, `art-47`, `art-48`, `art-293`, `art-299` | Solapamiento sancionatorio condicionado en la segunda falta grave dentro de 365 días en el régimen general del COESCOP (arts. 47 y 48, con delimitación del régimen especial penitenciario ar… | `LeyesEc.Ejecutable.A4 + z3-a4-anomalias.json` |
| `EA11` | Bloque 3D / A4 | `codigo-organico-general-de-procesos:art-73`, `codigo-organico-general-de-procesos:art-78`, `codigo-organico-general-de-procesos:art-245`, `codigo-organico-general-de-procesos:art-246`, `codigo-organico-general-de-procesos:art-248`, `codigo-civil:art-33` | Discordancia textual residual post-reforma 2019 en el abandono procesal del COGEP (art. 245 plazo civil de 6 meses desde gestión útil vs. arts. 246 y 248 «término» desde última providencia) | `LeyesEc.Ejecutable.A4 + z3-a4-anomalias.json` |
| `EA12` | Bloque 3E / A5 | `constitucion-de-la-republica-del-ecuador:art-138`, `ley-organica-de-la-funcion-legislativa:art-64`, `ley-organica-de-la-funcion-legislativa:art-8` | Mayoría para ratificar un proyecto ante objeción parcial presidencial: mayoría absoluta (Constitución art. 138 inc. 3) vs. mayoría calificada 2/3 (LOFL art. 64 inc. 3) | `LeyesEc.Ejecutable.A5 + z3-a5-anomalias.json` |
| `EA13` | Bloque 3E / A5 | `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-209` | Cláusula subsumida (< 15.000 ⊂ < 35.000) e inversión de monotonicidad (USD 20.000 en 34.999 vs. USD 14.000 en 35.000 bajo USD 0,40/elector) en el tope de gasto electoral para alcaldías (LOE… | `LeyesEc.Ejecutable.A5 + z3-a5-anomalias.json` |
| `EA14` | Bloque 3E / A5 | `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-278`, `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-279`, `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-207`, `ley-organica-electoral-y-de-organizaciones-politicas-de-la-republica-del-ecuador:art-330` | Solapamiento tipificador con escalas pecuniarias disjuntas ([6, 10] vs. [11, 50] SBU) para candidatas/os que realicen eventos con artistas internacionales en campaña electoral (LOEOP art. 2… | `LeyesEc.Ejecutable.A5 + z3-a5-anomalias.json` |
| `EA15` | Bloque 3F / A6 | `ley-organica-de-educacion-intercultural:art-211`, `ley-organica-de-educacion-intercultural:art-212` | Hueco de correspondencia directa en LOEI art. 212: la falta estudiantil art. 211 lit. d no recibe sanción en el catálogo sancionatorio del art. 212 | `LeyesEc.Ejecutable.A6 + z3-a6-anomalias.json` |
| `EA16` | Bloque 3F / A6 | `ley-organica-de-educacion-intercultural:art-207`, `ley-organica-de-educacion-intercultural:art-209`, `ley-organica-de-educacion-intercultural:art-210`, `ley-organica-de-educacion-intercultural:art-213` | Remisión relativa desfasada en LOEI art. 210.a hacia art. 209 (muy graves) y solapamiento textual en retención deliberada de documentos académicos (art. 207.c vs. art. 209.b) | `LeyesEc.Ejecutable.A6 + z3-a6-anomalias.json` |
| `EA17` | Bloque 3F / A6 | `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-43`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-45`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-46`, `ley-organica-para-fomentar-la-produccion-comercializacion-indust:art-47` | Contradicción normativa interna de clasificación en Ley de la Leche: art. 46 encabeza 'faltas graves' pero su numeral 3 tipifica expresamente 'infracción leve' (3 SBU) | `LeyesEc.Ejecutable.A6 + z3-a6-anomalias.json` |

### 2.5 Fase 4A — Remisiones rotas e inactivas 420/420 (23: `RM01`–`RM23`)

| ID | Familia | Origen → Destino | Resumen | Verificación |
|---|---|---|---|---|
| `RM01` | `INT_INEXISTENTE` | `codigo-de-la-ninez-y-adolescencia:art-149` → `codigo-de-la-ninez-y-adolescencia:art-129` | articulo_interno_inexistente (inexistente): y las demás personas indicadas en el artículo 129. | `LeyesEc.Fase4.Remisiones` |
| `RM02` | `INT_INEXISTENTE` | `codigo-de-la-ninez-y-adolescencia:art-149` → `codigo-de-la-ninez-y-adolescencia:art-131` | articulo_interno_inexistente (inexistente): el presunto padre en el caso del artículo 131 | `LeyesEc.Fase4.Remisiones` |
| `RM03` | `INT_INEXISTENTE` | `codigo-de-la-ninez-y-adolescencia:art-286` → `codigo-de-la-ninez-y-adolescencia:art-131` | articulo_interno_inexistente (inexistente): se procederá en la forma prevista en la regla 4 del artículo 131 de este Código. | `LeyesEc.Fase4.Remisiones` |
| `RM04` | `INT_INEXISTENTE` | `codigo-organico-monetario-y-financiero:art-130` → `codigo-organico-monetario-y-financiero:art-14-1` | articulo_interno_inexistente (inexistente): las mismas que deberán observar lo dispuesto en el artículo 14.1 número 26 de este Código. | `LeyesEc.Fase4.Remisiones` |
| `RM05` | `INT_INEXISTENTE` | `codigo-tributario:art-279` → `codigo-tributario:art-215` | articulo_interno_inexistente (inexistente): Presentadas las excepciones en el plazo señalado en el artículo 214 o notificada su recepción en los casos previstos en el artículo 215, | `LeyesEc.Fase4.Remisiones` |
| `RM06` | `INT_INEXISTENTE` | `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-81` → `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-4-1` | articulo_interno_inexistente (inexistente): 9. Incurrir en la prohibición de difusión de contenidos conforme al artículo 4.1 de la presente Ley; | `LeyesEc.Fase4.Remisiones` |
| `RM07` | `INT_INEXISTENTE` | `ley-organica-del-sistema-nacional-de-contratacion-publica:art-68` → `ley-organica-del-sistema-nacional-de-contratacion-publica:art-58-3` | articulo_interno_inexistente (inexistente): podrán comparecer como terceros en el proceso judicial de expropiación, de conformidad a lo establecido en el artículo 58.3 de esta Ley. | `LeyesEc.Fase4.Remisiones` |
| `RM08` | `INT_DEROGADO` | `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1` → `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-27` | articulo_interno_derogado (derogado): Las infracciones administrativas que no se deriven del cometimiento de conductas anticompetitivas descritas en los artículos 9, 11 y 27, | `LeyesEc.Fase4.Remisiones` |
| `RM09` | `INT_DEROGADO` | `ley-de-seguridad-social:disposicion-transitoria-decimosegunda` → `ley-de-seguridad-social:art-277` | articulo_interno_derogado (derogado): En caso de cesantía, la prestación será la señalada en el artículo 277 y el afiliado no podrá invocar dicha contingencia para retirar los fondos deposi… | `LeyesEc.Fase4.Remisiones` |
| `RM10` | `INT_DEROGADO` | `ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-5` → `ley-de-creacion-del-fondo-nacional-para-la-nutricion-y-proteccion:art-1` | subunidad_interna_derogada (literal_derogado): El impuesto adicional al que se refiere el literal a) del artículo 1 de esta Ley lo pagará el exportador y no podrá trasladarse al productor. | `LeyesEc.Fase4.Remisiones` |
| `RM11` | `INT_DEROGADO` | `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-64-1` → `ley-organica-de-regulacion-y-control-del-poder-de-mercado:art-78` | subunidad_interna_derogada (literal_derogado): a las tipificadas en el numeral 1, literales a), c), d), f), h); numeral 2, literales f), g), h); numeral 3, literal d) del artículo 78 de la… | `LeyesEc.Fase4.Remisiones` |
| `RM12` | `INT_SUBUNIDAD_HUECO` | `ley-para-la-concesion-de-la-loteria-del-futbol:disposicion-transitoria-quinta` → `ley-para-la-concesion-de-la-loteria-del-futbol:art-18` | literal_interno_inexistente (subunidad_inexistente): el porcentaje establecido en el literal b) del artículo 18 de esta Ley se sumará al porcentaje señalado a favor de los clubes de la Seri… | `LeyesEc.Fase4.Remisiones` |
| `RM13` | `INT_SUBUNIDAD_HUECO` | `ley-organica-de-las-personas-adultas-mayores:art-60` → `ley-organica-de-las-personas-adultas-mayores:art-60` | numeral_interno_inexistente (subunidad_inexistente): Los instrumentos de política pública señalados, con excepción de los establecidos en el numeral 1 de este artículo, serán formulados de… | `LeyesEc.Fase4.Remisiones` |
| `RM14` | `REL_DESFASADA` | `codigo-del-trabajo:art-153` → `codigo-del-trabajo:art-152-innum-1` | relativa_desplazada_por_insercion (desfasado_por_insercion): el empleador no podrá reemplazarla definitivamente dentro del período de doce semanas que fija el artículo anterior. | `LeyesEc.Fase4.Remisiones` |
| `RM15` | `REL_DESFASADA` | `codigo-tributario:art-95` → `codigo-tributario:art-94-innum-1` | relativa_desplazada_por_insercion (desfasado_por_insercion): Si al momento de notificarse con la orden de determinación faltare menos de un año para que opere la caducidad, según lo dispues… | `LeyesEc.Fase4.Remisiones` |
| `RM16` | `REL_DESFASADA` | `codigo-tributario:art-144` → `codigo-tributario:art-143-innum-1` | relativa_desplazada_por_insercion (desfasado_por_insercion): que en la expedición de un acto o resolución se ha incurrido en alguna de las causales del artículo anterior, | `LeyesEc.Fase4.Remisiones` |
| `RM17` | `REL_DESFASADA` | `ley-de-hidrocarburos:art-2` → `ley-de-hidrocarburos:art-1-a` | relativa_desplazada_por_insercion (desfasado_por_insercion): El Estado explorará y explotará los yacimientos señalados en el artículo anterior en forma directa a través de las Empresas Públ… | `LeyesEc.Fase4.Remisiones` |
| `RM18` | `REL_DESFASADA` | `ley-de-seguridad-social:art-221` → `ley-de-seguridad-social:art-220-1` | relativa_desplazada_por_insercion (desfasado_por_insercion): Los fondos de ahorro voluntario que se constituyan de conformidad a lo dispuesto en el artículo anterior, deberán ser registrado… | `LeyesEc.Fase4.Remisiones` |
| `RM19` | `REL_DESFASADA` | `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-182` → `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial:art-181-1` | relativa_desplazada_por_insercion (desfasado_por_insercion): siempre que esté en condiciones de utilizar el vehículo conforme a la obligación de diligencia, precaución y no distracción esta… | `LeyesEc.Fase4.Remisiones` |
| `RM20` | `EXT_ROTA_O_DEROGADA` | `ley-organica-de-la-funcion-legislativa:art-95-2` → `codigo-organico-monetario-y-financiero:art-13-2` | articulo_externo_inexistente (inexistente): verificará que cumpla con lo dispuesto en los artículos 13.2 y 47.3 del Código Orgánico Monetario y Financiero, caso contrario la archivará. | `LeyesEc.Fase4.Remisiones` |
| `RM21` | `EXT_ROTA_O_DEROGADA` | `ley-de-companias:art-450` → `codigo-civil:art-2398` | subunidad_externa_inexistente_por_renumeracion (subunidad_inexistente): juntamente con los créditos del Estado a los que se refiere el numeral 4o. del Artículo 2398 del Código Civil. | `LeyesEc.Fase4.Remisiones` |
| `RM22` | `EXT_ROTA_O_DEROGADA` | `ley-organica-del-servicio-exterior:art-128` → `ley-organica-del-servicio-publico:art-30` | subunidad_externa_inexistente_por_renumeracion (subunidad_inexistente): Exceptúase de esta disposición el literal c) del Art. 30 de la Ley Orgánica del Servicio Público. | `LeyesEc.Fase4.Remisiones` |
| `RM23` | `EXT_ROTA_O_DEROGADA` | `ley-de-camaras-de-comercio:art-8` → `codigo-de-comercio:art-3` | subunidad_externa_inexistente_por_renumeracion (subunidad_inexistente): con excepción de los actos puntualizados en los numerales 8 y 16 del Art. 3 del Código de Comercio. | `LeyesEc.Fase4.Remisiones` |

### 2.6 Fase 4B — Cruces inter-área 420/420 (2: `IX01`–`IX02`)

| ID | Frente | Normas y artículos | Resumen | Verificación |
|---|---|---|---|---|
| `IX01` | `Frente 1 — COIP vs. Sectoriales` | `codigo-organico-integral-penal:art-61` vs. `ley-organica-de-movilidad-humana:art-147` | Excepción familiar contra la expulsión penal de extranjeros: antigüedad mínima de 2 años (COIP art. 61 num. 2) vs. simple anterioridad al delito (LOMH art. 147 inc. 2) | `LeyesEc.Fase4.CrucesInterarea` |
| `IX02` | `Frente 2 — COGEP y COA vs. Procedimientos Especiales` | `codigo-organico-administrativo:art-219` vs. `ley-organica-de-las-personas-con-discapacidad:art-138` | Tensión textual de exclusividad impugnatoria y tipado de términos: COA arts. 42, 158 y 219 (2017) vs. recurso de reposición y término en horas de LOPD art. 138 (2025) | `LeyesEc.Fase4.CrucesInterarea` |

### 2.7 Fase 4C — Profundización de los 8 códigos (2: `PC01`–`PC02`)

| ID | Norma y artículos | Familia | Resumen | Verificación |
|---|---|---|---|---|
| `PC01` | `codigo-organico-administrativo` (`art-302`) | `contradiccion_piso_remate_coactivo` | Tensión normativa contradictoria en el tercer señalamiento de remate coactivo (COA art. 302): el inciso 2 prohíbe categóricamente ('A partir del segundo señalamiento ... en ningún caso') po… | `LeyesEc.Fase4.CodigosProfundo` |
| `PC02` | `codigo-organico-administrativo` (`art-276`, `art-277`, `art-278`) | `contradiccion_deontica_segunda_facilidad_pago` | Contradicción deóntica modal (□¬O vs ◇O) en la Sección II (Facilidades de pago) del COA: el art. 276 num. 4 prohíbe categóricamente otorgar nuevas facilidades sobre obligaciones que ya tuvi… | `LeyesEc.Fase4.CodigosProfundo` |

### 2.8 Fase 4D — Profundización de 55 leyes restantes (2: `PL01`–`PL02`)

| ID | Área | Norma y artículos | Familia | Resumen | Verificación |
|---|---|---|---|---|---|
| `PL01` | `A4` | `ley-organica-de-la-defensoria-publica` (`art-25`, `art-26`, `art-27`) | `laguna_punitiva_intraley` | Laguna sancionadora intraley acreditada: el art. 25 dispone que el incumplimiento de los consultorios jurídicos gratuitos «será sancionado por faltas leves y graves» y el art. 26 tipifica 5… | `LeyesEc.Fase4.LeyesRestantes` |
| `PL02` | `A5` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos` (`art-92`, `art-108`, `art-109`) | `inversion_polaridad_deontica` | Inversión literal de polaridad en el tipo sancionador: el art. 92 literal c) tipifica como infracción administrativa ambiental grave (multa de 6 a 15 RBU Galápagos y, en los casos que sea a… | `LeyesEc.Fase4.LeyesRestantes` |

### 2.9 Fase 5A — Cacería de alto retorno 420/420 (25: `LD01`–`LD23`, `SR01`–`SR02`)

| ID | Frente | Norma y artículo | Resumen | Verificación |
|---|---|---|---|---|
| `LD01` | `F1_LEYES_DEROGADAS` | `ley-organica-de-salud:art-233` | La LOS art. 233 remite la vía coactiva al artículo 941 del derogado Código de Procedimiento Civil; aun bajo COGEP DR1, el art. 941 es inexistente en el COGEP (cuyo articulado concluye en el… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD02` | `F1_LEYES_DEROGADAS` | `codigo-organico-de-planificacion-y-finanzas-publicas:disposicion-general-decima-quinta` | El COPLAFIP Disposición General Décima Quinta exime a la Administración de la garantía del 10 % del art. 466 del derogado CPC; aun bajo COGEP DR1, la referencia numérica al art. 466 es inex… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD03` | `F1_LEYES_DEROGADAS` | `ley-para-la-constitucion-de-gravamenes-y-derechos-tendientes-a-ob:art-15` | El art. 15 remite el juzgamiento de sus infracciones al Libro V del derogado Código de Procedimiento Penal; aun bajo COIP DR1, el COIP solo cuenta con 3 libros numerados (I, II y III; 5 > 3… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD04` | `F1_LEYES_DEROGADAS` | `ley-organica-de-defensa-del-consumidor:art-87` | La LODC art. 87 ancla el cobro de daños al art. 391 del derogado CPP (R.O. 360 de 13-I-2000); en el COIP, la ruta real del art. 391 corresponde al Capítulo noveno «Infracciones de tránsito»… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD05` | `F1_LEYES_DEROGADAS` | `ley-organica-de-educacion-superior:art-209` | La LOES art. 209 remite la sanción penal al art. 563 del derogado Código Penal (antigua estafa); en el COIP, la ruta real del art. 563 pertenece al Libro segundo «Procedimiento» (reglas de… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD06` | `F1_LEYES_DEROGADAS` | `ley-de-regulacion-del-costo-maximo-efectivo-del-credito:disposicion-general-segunda` | La Disposición General Segunda remite el delito de usura al art. 583 del derogado Código Penal; en el COIP, la ruta real del art. 583 pertenece al Libro segundo «Procedimiento» (actuaciones… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD07` | `F1_LEYES_DEROGADAS` | `ley-organica-de-la-contraloria-general-del-estado:art-65` | La LOCGE art. 65 remite al art. 257 y al artículo innumerado tras el art. 296 del derogado CP; verificados independientemente en COIP: (1) art-296 está derogado, (2) existen 0 artículos inn… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD08` | `F1_LEYES_DEROGADAS` | `codigo-tributario:art-104` | El Código Tributario art. 104 remite la sanción del funcionario tributario al art. 33 de la Ley de Modernización del Estado, derogada íntegramente por COA Disposición Derogatoria Segunda si… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD09` | `F1_LEYES_DEROGADAS` | `ley-organica-de-economia-popular-y-solidaria:art-2` | La LOEPS art. 2 mantiene una remisión residual que somete a las mutualistas a la derogada Ley General de Instituciones del Sistema Financiero (derogada por COMF DDU num. 13 sin cláusula gen… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD10` | `F1_LEYES_DEROGADAS` | `ley-de-comercio-electronico-firmas-electronicas-y-mensajes-de-datos:art-43` | La Ley de Comercio Electrónico art. 43 delega íntegramente el procedimiento administrativo sancionador a la Ley Especial de Telecomunicaciones, derogada por LOT Disposición Derogatoria Prim… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD11` | `F1_LEYES_DEROGADAS` | `ley-organica-de-la-contraloria-general-del-estado:art-22` | La LOCGE art. 22 regula las auditorías ambientales en los términos de la Ley de Gestión Ambiental (R.O. 245 de 30-VII-1999), derogada íntegramente por COA-Ambiente Disposición Derogatoria P… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD12` | `F1_LEYES_DEROGADAS` | `ley-organica-de-regimen-especial-de-la-provincia-de-galapagos:art-18` | La LOREG Galápagos art. 18 somete la categoría de manejo de la Reserva Marina a la Ley Forestal y de Conservación de Áreas Naturales y Vida Silvestre, derogada íntegramente por COA-Ambiente… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD13` | `F1_LEYES_DEROGADAS` | `ley-organica-del-servicio-publico:art-84` | La LOSEP art. 84 somete al personal docente del magisterio nacional a la Ley de Carrera Docente y Escalafón del Magisterio, derogada íntegramente por LOEI Disposición Derogatoria Segunda si… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD14` | `F1_LEYES_DEROGADAS` | `ley-organica-de-la-procuraduria-general-del-estado:art-14` | La LOPGE art. 14 rige la formulación presupuestaria institucional por el art. 35 de la LORETF, derogada íntegramente por COPLAFIP Disposición Derogatoria Única sin cláusula general de susti… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD15` | `F1_LEYES_DEROGADAS` | `ley-de-creacion-del-servicio-de-rentas-internas:art-17` | La Ley de Creación del SRI art. 17 sujeta el control interno tributario a la LOAFYC, derogada íntegramente por COPLAFIP Disposición Derogatoria Única sin cláusula general de sustitución nom… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD16` | `F1_LEYES_DEROGADAS` | `ley-organica-de-salud:art-171` | La LOS art. 171 regula la prescripción y venta de psicotrópicos conforme a la Ley de Sustancias Estupefacientes y Psicotrópicas, derogada íntegramente por LOPIFSED Disposición Derogatoria P… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD17` | `F1_LEYES_DEROGADAS` | `codigo-organico-de-la-funcion-judicial:art-234` | El COFJ art. 234 atribuye competencia y medidas cautelares de amparo a jueces de familia con arreglo a la Ley contra la Violencia a la Mujer y la Familia, derogada íntegramente por LOIPEVM… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD18` | `F1_LEYES_DEROGADAS` | `codigo-organico-de-organizacion-territorial-autonomia-y-descentralizacion:art-462` | El COOTAD art. 462 condiciona el régimen de cooperativas de vivienda de servidores de GAD al cumplimiento de la Ley de Cooperativas, derogada íntegramente por LOEPS Disposición Derogatoria… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD19` | `F1_LEYES_DEROGADAS` | `ley-de-mineria:art-100` | La Ley de Minería art. 100 lit. c) incorpora las servidumbres eléctricas de la Ley de Régimen del Sector Eléctrico, derogada íntegramente por LOSPEE Disposición Derogatoria Única sin cláusu… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD20` | `F1_LEYES_DEROGADAS` | `ley-de-mineria:art-116` | La Ley de Minería art. 116 vincula la caducidad concesional por daño cultural a la Ley de Patrimonio Cultural, derogada íntegramente por LOC Disposición Derogatoria Única lit. d) sin cláusu… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD21` | `F1_LEYES_DEROGADAS` | `ley-de-regimen-tributario-interno:art-55` | La LRTI art. 55 define la franquicia de IVA tarifa cero para pasajeros por remisión a la Ley Orgánica de Aduanas, derogada íntegramente por COPCI Disposición Derogatoria Única lit. q) sin c… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD22` | `F1_LEYES_DEROGADAS` | `codigo-civil:art-873` | El Código Civil art. 873 contiene una remisión operativa prospectiva que sujeta el uso de las aguas naturales a la Ley de Aguas, derogada íntegramente por LORHUAA Disposición Derogatoria No… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `LD23` | `F1_LEYES_DEROGADAS` | `ley-de-organizacion-y-regimen-de-las-comunas:art-17` | La Ley de Comunas art. 17 lit. b) sujeta el arrendamiento de bienes comunales a la Ley de Desarrollo Agrario, derogada íntegramente por LOTRTA Disposición Derogatoria Primera sin cláusula g… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `SR01` | `F2_SUBUNIDADES_172` | `ley-organica-de-educacion-superior:disposicion-general-decima-segunda-2` | La Disposición General Décima Segunda (segunda numeración) de la LOES garantiza becas en caso de incumplimiento de «los numerales 1 de los artículos 24 y 30»; mientras el art. 30 conserva s… | `LeyesEc.Fase5.CaceriaAltoRetorno` |
| `SR02` | `F2_SUBUNIDADES_172` | `ley-organica-de-las-personas-con-discapacidad:art-82` | El art. 82 inc. 5 de la Ley Orgánica de las Personas con Discapacidad elimina el tope de reintegro de IVA para «los bienes listados en los números del 1 al 8 del artículo 99»; el art. 99 ca… | `LeyesEc.Fase5.CaceriaAltoRetorno` |

### 2.10 Fase 5B — Motor Híbrido Tipado (1: `HB01`)

| ID | Norma y artículos | Categoría | Resumen | Verificación |
|---|---|---|---|---|
| `HB01` | `codigo-organico-integral-penal` (`art-279`) | `hueco_penal_sbu` | En el delito de enriquecimiento ilícito (COIP art. 279). los tres tramos cuantitativos literales cubren respectivamente incremento 0 < x ≤ 200 SBU (3–5 años). 200 < x < 400 SBU (5–7 años) y… | `LeyesEc.Fase5.MotorHibrido` |

### 2.11 Fase 5C — Cierre 100 % del Grupo A (1: `GA01`)

| ID | Área | Norma y artículos | Familia | Resumen | Verificación |
|---|---|---|---|---|---|
| `GA01` | `A1` | `ley-de-reforma-tributaria` (`art-61`, `art-62`) | `remision_interna_inexistente` | Defecto objetivo demostrado: el art. 62 (vigente) remite a los impuestos derogados «mediante el artículo 64 de esta ley, con excepción de los previstos en los numerales: 2, 4, 6, 7, 8, 9 y… | `LeyesEc.Fase5.GrupoACierre` |

### 2.12 Fase 5D — Ampliación profunda de los 8 grandes códigos (3: `CA01`–`CA03`)

| ID | Código | Norma y artículos | Familia | Resumen | Verificación |
|---|---|---|---|---|---|
| `CA01` | `comf` | `codigo-organico-monetario-y-financiero` (`libro-ii-ley-de-mercado-de-valores-codif--art-47`, `libro-ii-ley-de-mercado-de-valores-codif--art-7`, `disposicion-reformatoria-decima-septima`) | `remisionInternaDerogadaLibroII` | COMF Libro II art-47: remisión literal defectuosa a Libro II art. 7 derogado (los miembros del directorio de las bolsas de valores) | `LeyesEc.Fase5.CodigosAmpliado.f5d_CA01_CA02_CA03_comf_libro2_art7_derogado` |
| `CA02` | `comf` | `codigo-organico-monetario-y-financiero` (`libro-ii-ley-de-mercado-de-valores-codif--art-101`, `libro-ii-ley-de-mercado-de-valores-codif--art-7`, `disposicion-reformatoria-decima-septima`) | `remisionInternaDerogadaLibroII` | COMF Libro II art-101: remisión literal defectuosa a Libro II art. 7 derogado (los socios o directores de administradoras de fondos y fideicomisos) | `LeyesEc.Fase5.CodigosAmpliado.f5d_CA01_CA02_CA03_comf_libro2_art7_derogado` |
| `CA03` | `comf` | `codigo-organico-monetario-y-financiero` (`libro-ii-ley-de-mercado-de-valores-codif--art-190`, `libro-ii-ley-de-mercado-de-valores-codif--art-7`, `disposicion-reformatoria-decima-septima`) | `remisionInternaDerogadaLibroII` | COMF Libro II art-190: remisión literal defectuosa a Libro II art. 7 derogado (los miembros del Comité de Calificación, administradores, gerentes y encargados de calificadoras de riesgo) | `LeyesEc.Fase5.CodigosAmpliado.f5d_CA01_CA02_CA03_comf_libro2_art7_derogado` |

### 2.13 Fase 6A — Deriva semántica en citas vigentes y rebotes CC (14: `DS01`–`DS10`, `CC6_01`–`CC6_04`)

| ID | Frente | Origen → Destino | Resumen | Verificación |
|---|---|---|---|---|
| `DS01` | `Frente 1 — Deriva semántica en citas vigentes` | `codigo-tributario:art-56-7` → `codigo-tributario:art-56-6` | El art. 56.7 del Código Tributario remite expresamente al «artículo 56.6 que define los aspectos transigibles en materia tributaria», pero el art. 56.6 vigente se limita a remitir a los req… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS02` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-de-companias:art-445` → `ley-de-companias:art-369` | El art. 445 de la Ley de Compañías reserva la multa «sin perjuicio de lo previsto en el Artículo 369» (antigua disolución de oficio por infracción legal), pero tras la reforma societaria el… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS03` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-organica-de-comunicacion:disposicion-transitoria-decima-cuarta` → `ley-organica-de-comunicacion:art-105` | La Disposición Transitoria Décima Cuarta de la LOC concede a herederos de concesionarios fallecidos «el beneficio del 20% del puntaje total al que hace referencia el Art. 105», pero tras la… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS04` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-de-los-corredores-de-bienes-raices:art-3` → `codigo-de-comercio:art-77` | El art. 3 lit. d) de la Ley de los Corredores de Bienes Raíces exige para ser corredor cumplir el art. 77 del Código de Comercio (antiguo régimen de corredores de 1960), pero en el Código d… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS05` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-33` → `codigo-de-comercio:art-33` | El art. 33 de la Ley de EURL dispensa «la fijación a que se refiere el artículo 33 del Código de Comercio» (fijación de extractos en el Registro Mercantil bajo el CCom 1960), pero en el Cód… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS06` | `Frente 1 — Deriva semántica en citas vigentes` | `codigo-organico-monetario-y-financiero:libro-ii-ley-de-mercado-de-valores-codif--art-148` → `codigo-de-comercio:art-204` | El art. 148 del Libro II (Ley de Mercado de Valores) del COMF somete la negociación secundaria de valores de titularización al art. 204 del Código de Comercio (cesión de créditos en el CCom… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS07` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-de-empresas-unipersonales-de-responsabilidad-limitada:art-64` → `ley-de-companias:art-393` | El art. 64 de la Ley de EURL cuenta la prescripción de 5 años desde «la publicación del último aviso a los acreedores a que se refiere el artículo 393 de la Ley de Compañías», pero tras la… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS08` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-organica-del-servicio-exterior:art-169` → `ley-organica-del-servicio-publico:art-49` | El art. 169 de la Ley Orgánica del Servicio Exterior remite a las «causales de destitución... determinadas en el Art. 49 de la LOSEP», conservando la numeración de la derogada LOSCCA; en la… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS09` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-para-la-concesion-de-la-loteria-del-futbol:art-12` → `ley-de-regimen-tributario-interno:art-100` | El art. 12 inciso final de la Ley para la Concesión de la Lotería del Fútbol manda ajustar anual y acumulativamente las garantías según el art. 100 de la LRTI, pero en la LRTI vigente (Codi… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `DS10` | `Frente 1 — Deriva semántica en citas vigentes` | `ley-de-hidrocarburos:art-12-a` → `constitucion-de-la-republica-del-ecuador:art-46` | El art. 12-A de la Ley de Hidrocarburos —reformado expresamente en 2010 sin armonizar la remisión— sujeta los contratos de participación petrolera al «numeral uno del artículo 46 de la Cons… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `CC6_01` | `Frente 2 — Rebote de sentencias de la Corte Constitucional` | `ley-organica-de-simplificacion-y-progresividad-tributaria:art-58` → `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-novena` | El art. 58 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria contiene una interpretación auténtica cuyo único objeto normativo es la Disposición Derogatoria Novena de… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `CC6_02` | `Frente 2 — Rebote de sentencias de la Corte Constitucional` | `ley-organica-de-simplificacion-y-progresividad-tributaria:art-59` → `ley-organica-de-las-personas-adultas-mayores:disposicion-derogatoria-decima` | El art. 59 vigente de la Ley Orgánica de Simplificación y Progresividad Tributaria interpreta exclusivamente la Disposición Derogatoria Décima de la LOPAM, expulsada íntegramente por la Sen… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `CC6_03` | `Frente 2 — Rebote de sentencias de la Corte Constitucional` | `ley-de-fortalecimiento-y-sostenibilidad-crediticia:disposicion-reformatoria-segunda` → `ley-de-seguridad-social:art-28-1` | La Disposición Reformatoria Segunda lit. c) de la Ley de Fortalecimiento y Sostenibilidad Crediticia (R.O. 136-5S, 01-10-2025) sustituye únicamente el «inciso octavo del artículo 28.1» de l… | `LeyesEc.Fase6.DerivaYReboteCC` |
| `CC6_04` | `Frente 2 — Rebote de sentencias de la Corte Constitucional` | `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-3` → `ley-de-camaras-provinciales-de-turismo-y-de-su-federacion-nacional:art-4` | La Res. 0038-2007-TC expulsó del art. 3 únicamente el inciso segundo del literal a), dejando subsistente la regla orgánica que exige designar representantes «por cada sector de actividad an… | `LeyesEc.Fase6.DerivaYReboteCC` |

### 2.14 Fase 6B — Cruces transversales en las 420 leyes (8: `PR6_01`–`MN6_03`)

| ID | Frente | Norma primaria y contraparte | Resumen | Verificación |
|---|---|---|---|---|
| `PR6_01` | `Frente 1 — Prescripción y caducidad` | `ley-organica-de-educacion-intercultural:art-175` vs. `codigo-organico-administrativo` | La LOEI art. 175 (proveniente de 2011 y re-promulgada sin depurar en la Codificación de noviembre de 2024 pese a que los arts. 220 y 226 sí armonizaron impugnaciones al COA) fija caducidad… | `LeyesEc.Fase6.CrucesTransversales` |
| `PR6_02` | `Frente 1 — Prescripción y caducidad` | `ley-organica-del-servicio-publico:art-91` vs. `codigo-organico-general-de-procesos` | LOSEP art. 91 declara la caducidad en 90 días término contados «desde la fecha en que pudieron hacerse efectivos» los derechos a demandar (la salvedad «salvo que tuvieren otro término espec… | `LeyesEc.Fase6.CrucesTransversales` |
| `DF6_01` | `Frente 2 — Definiciones contradictorias` | `ley-de-companias:disposicion-general-decima-primera` vs. `codigo-organico-monetario-y-financiero` | La Disposición General Décima Primera de la Ley de Compañías ordena que en esa Ley «y demás normas» donde diga «salarios mínimos vitales» dirá «salarios básicos unificados», en contradicció… | `LeyesEc.Fase6.CrucesTransversales` |
| `DF6_02` | `Frente 2 — Definiciones contradictorias` | `ley-organica-de-salud-mental:art-49` vs. `ley-organica-de-salud` | El art. 49 inc. 1 de la Ley Orgánica de Salud Mental (2024) reserva la prescripción de todos los medicamentos para salud mental («incluyendo» estupefacientes o psicotrópicos) «Únicamente» a… | `LeyesEc.Fase6.CrucesTransversales` |
| `CM6_01` | `Frente 3 — Competencias regulatorias y sancionatorias` | `ley-organica-del-deporte-la-educacion-fisica-y-la-recreacion:art-34` vs. `ley-organica-de-transparencia-social` | La Ley Orgánica del Deporte (febrero 2026, mismo rango orgánico) define a las organizaciones deportivas como entidades autónomas de derecho privado sin fines de lucro (art. 63) y asigna al… | `LeyesEc.Fase6.CrucesTransversales` |
| `MN6_01` | `Frente 4 — Rezagos y contradicciones monetarias` | `ley-de-inquilinato:art-11` vs. `codigo-organico-monetario-y-financiero` | La Ley de Inquilinato art. 11 fija un techo de «cinco sucres por cada predio» para las tasas municipales de inscripción y certificados. Convertido a la paridad legal de 25.000 sucres/USD (C… | `LeyesEc.Fase6.CrucesTransversales` |
| `MN6_02` | `Frente 4 — Rezagos y contradicciones monetarias` | `ley-de-camaras-de-comercio:art-23` vs. `codigo-organico-monetario-y-financiero` | La Ley de Cámaras de Comercio art. 23 exceptúa de portar documentos de procedencia a vendedores ambulantes de artículos cuyo valor por unidad «no exceda de treinta sucres». Convertido a 25.… | `LeyesEc.Fase6.CrucesTransversales` |
| `MN6_03` | `Frente 4 — Rezagos y contradicciones monetarias` | `ley-de-escalafon-y-sueldos-de-los-economistas-y-doctores-en-cienc:art-8` vs. `constitucion-de-la-republica-del-ecuador` | Siete leyes vigentes de escalafón profesional (Economistas art. 8, Administradores art. 8, Arquitectos art. 14, Ingenieros Civiles art. 11, Geología/Minas/Petróleos art. 8, Ingenieros Quími… | `LeyesEc.Fase6.CrucesTransversales` |

### 2.15 Fase 6C — Leyes vigentes (420) vs. Reglamentos generales vigentes (16) (9: `UV6_01`–`RR6_04`)

| ID | Frente | Reglamento y artículo vs. Ley | Resumen | Verificación |
|---|---|---|---|---|
| `UV6_01` | `Frente 1 — Exceso reglamentario / ultra vires` | `reglamento-general-de-la-ley-organica-del-sistema-nacional-de-contratacion-publica:art-329` vs. `ley-organica-del-sistema-nacional-de-contratacion-publica` | RGLOSNCP art. 329 (D.E. 193, vigente al 30-07-2026) exime expresamente a los contratos de seguros públicos de cumplir las cláusulas obligatorias de LOSNCP art. 82 (integridad pública, admin… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `UV6_02` | `Frente 1 — Exceso reglamentario / ultra vires` | `reglamento-a-la-ley-organica-de-la-defensoria-publica:art-58` vs. `ley-organica-de-la-defensoria-publica` | RLODP art. 58 num. 5 (D.E. 134, 24-01-2024, sin reforma) vulnera por doble vía la reserva de ley sancionadora (CRE arts. 76 num. 3 y 132 num. 2) y LODP arts. 26–27: lit. b) crea por decreto… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `UV6_03` | `Frente 1 — Exceso reglamentario / ultra vires` | `reglamento-general-a-la-ley-organica-de-comunicacion:art-56` vs. `ley-organica-de-comunicacion` | LOC art. 94 (rango orgánico) prohíbe sin excepciones «todo tipo de publicidad o propaganda ... de bebidas alcohólicas»; sin embargo, RGLOC art. 56 (sustituido por D.E. 421, art. 9, R.O. 3S… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `DR6_01` | `Frente 2 — Desfase post-reforma` | `reglamento-general-a-la-ley-organica-del-servicio-publico:art-90` vs. `ley-organica-del-servicio-publico` | LOSEP art. 44 (reformado en 2017 y vigente tras Sentencia CC 52-25-IN/25) asigna en exclusiva al Ministerio del Trabajo la sustanciación del sumario administrativo por faltas graves y la im… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `DR6_02` | `Frente 2 — Desfase post-reforma` | `reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-242` vs. `ley-de-regimen-tributario-interno` | LRTI art. 90 somete a las contratistas de prestación de servicios hidrocarburíferos a la tarifa general societaria de LRTI art. 37 (25 %, o 28 % con recargo de +3 pp por paraísos fiscales),… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `RR6_01` | `Frente 3 — Remisiones reglamentarias rotas` | `reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-173` vs. `ley-de-regimen-tributario-interno` | RLRTI art. 173 (actualizado al 15-06-2026) condiciona la habilitación de sociedades nuevas en la cadena exportadora para devolución de IVA a que realicen inversiones «para acceder al incent… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `RR6_02` | `Frente 3 — Remisiones reglamentarias rotas` | `reglamento-general-del-codigo-organico-de-planificacion-y-finanzas-publicas:art-179` vs. `codigo-organico-monetario-y-financiero` | RGCOPLAFIP art. 179 (actualizado al 19-01-2026) ordena realizar la inversión de activos internacionales del BCE en el extranjero «de acuerdo con lo previsto en el Título III de la Ley de Ré… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `RR6_03` | `Frente 3 — Remisiones reglamentarias rotas` | `reglamento-de-la-ley-organica-de-la-contraloria-general-del-estado:art-67` vs. `codigo-organico-integral-penal` | RGLOCGE art. 67 (actualizado al 03-10-2025) funda la concordancia coercitiva de obtención de información de la Contraloría en el «artículo 234 del Código Penal» (cuerpo derogado por COIP DD… | `LeyesEc.Fase6.LeyesVsReglamentos` |
| `RR6_04` | `Frente 3 — Remisiones reglamentarias rotas` | `reglamento-para-la-aplicacion-de-la-ley-de-regimen-tributario-interno:art-39` vs. `codigo-organico-administrativo` | RLRTI art. 39 (actualizado al 15-06-2026) faculta al SRI a exigir traducciones de documentos soporte contables «de conformidad con la Ley de Modernización del Estado, sin perjuicio de las s… | `LeyesEc.Fase6.LeyesVsReglamentos` |

### 2.16 Fase 6D — Contraste primario contra Registro Oficial y fuentes estatales (187/187)

Sobre una base limpia de **`425` documentos PDF oficiales** (`.gob.ec`/`.edu.ec`/`.fin.ec`, tras excluir `44` PDFs alojados en sitios estatales con marcas comerciales en el texto) y **`41` sentencias de la Corte Constitucional**, con umbral estricto de coincidencia verbatim **`>= 70,0 %`** en *shingles* de 6 palabras e identidad normativa probada (`52` documentos únicos y `52` URLs HTTPS con ruta de recurso verificable citadas con huella SHA-256 de 64 hex):

| Categoría de contraste oficial (`lean/resultados/auditoria-ro-187.json`) | Cantidad | Porcentaje | Estado en total neto blindado |
|---|---:|---:|---|
| `verificado_primario_ro` | **21** | 11,23 % | Confirmado verbatim contra R.O. / Asamblea Nacional / Corte Constitucional |
| `verificado_estatal` | **43** | 22,99 % | Confirmado verbatim contra repositorio oficial estatal limpio (`defensoria.gob.ec`, `sri.gob.ec`, `dspace.espol.edu.ec`, etc.) |
| `requiere_revision_primaria` | **123** | 65,78 % | Conservado en inventario formal; pendiente de facsímil R.O. físico o PDF con capa textual limpia |
| `depurado_por_contraste_ro` | **0** | 0,00 % | Retirados por errata secundaria o corrección en reforma oficial vigente |
| **Total neto blindado (`187 - 0`)** | **187** | **100,00 %** | **Partición 187/187 probada en `LeyesEc.Fase6.AuditoriaRO` + Z3 5.5.0 (`SAT`, `6/6` mutaciones)** |

---

## 3. Métricas definitivas de verificación formal (Lean 4.36.0 + Z3 5.5.0)

| Indicador | Valor verificado | Detalle |
|---|---:|---|
| Módulos Lean 4 en `Ejecutable` + `Fase4` + `Fase5` + `Fase6` | 133 | 76 `Ejecutable` + 23 `Fase4` + 28 `Fase5` + 6 `Fase6` (`Base6`, `DerivaYReboteCC`, `CrucesTransversales`, `LeyesVsReglamentos`, `AuditoriaRO`) |
| Teoremas públicos Lean 4 totales (`lean/LeyesEc/`) | 8.273 | `Basic.lean`: 2, `Citas`: 1.513, `Citas.lean`: 0, `Contradicciones`: 12, `Contradicciones.lean`: 0, `Corpus`: 448, `Corpus.lean`: 1, `Ejecutable`: 274, `Ejecutable.lean`: 6, `Estado`: 12, `Estado.lean`: 3, `Fase4`: 129, `Fase4.lean`: 0, `Fase5`: 185, `Fase5.lean`: 0, `Fase6`: 98, `Fase6.lean`: 0, `Fase7`: 23, `Fase7.lean`: 0, `Fase7B`: 2.009, `Fase7B.lean`: 0, `Fase7C`: 7, `Fase7C.lean`: 0, `Fase7D`: 1.662, `Fase7D.lean`: 0, `Finanzas`: 10, `Finanzas.lean`: 3, `Instituciones.lean`: 19, `Integridad`: 1.634, `Integridad.lean`: 0, `Jerarquia.lean`: 34, `Normativa.lean`: 3, `Operacion`: 8, `Operacion.lean`: 3, `Reglas`: 97, `Reglas.lean`: 0, `Tecnica`: 78, `Tecnica.lean`: 0 |
| Teoremas únicos auditados por `#print axioms` | 2.954 | 2.966 directivas en 11 archivos (`axiomas`, `reglas`, `tecnica`, `contradicciones`, `ejecutable`, `fase4`, `fase5`=185, `fase6`=98, `fase7a`=88, `fase7b`=2017, `control`) |
| `sorry` / `native_decide` / `axiom` custom | 0 / 0 / 0 | Solo axiomas estándar del núcleo (`propext`, `Classical.choice`, `Quot.sound`) |
| Pruebas sembradas negativas (rechazadas por kernel) | 437 | Base/Reglas=31, B1=6, B2=6, A1–A6+Global=144, 4A=11, 4B=8, 4C=16, 4D=19, 5A=18, 5B=20, 5C=24, 5D=22, 6A=19, 6B=22, 6C=26, 6D=15, 7A=16, 7B=14 |
| Métodos de prueba Python declarados (`unittest`, AST) | 160 | `test_lean.py`: 7, `test_reglas.py`: 9, `test_tecnica.py`: 4, `test_contradicciones.py`: 4, `test_ejecutable.py`: 16, `test_fase4_remisiones.py`: 7, `test_fase4_cruces.py`: 7, `test_fase4_codigos.py`: 9, `test_fase4_leyes_restantes.py`: 9, `test_fase5_caceria.py`: 11, `test_fase5_hibrido.py`: 9, `test_fase5_grupo_a.py`: 8, `test_fase5_codigos_ampliado.py`: 8, `test_fase6_deriva_rebote.py`: 8, `test_fase6_cruces_transversales.py`: 8, `test_fase6_leyes_vs_reglamentos.py`: 9, `test_fase6_auditoria_ro.py`: 8, `test_fase7a.py`: 6, `test_fase7b.py`: 8, `test_verificador_fuentes.py`: 5 (recuento estático AST; ejecución completa de las 20 suites verificada en `scripts/validar.sh` bajo `python3 -O` en Fase 4–6, 0 `ast.Assert`) |
| Rastros de servicios externos / 21 normas retiradas / HTML | 0 / 0 / 0 | Comprobado automáticamente en todo `corpus/`, `reglamentos/`, `fuentes/`, `reglas/`, `lean/` e informes formales |

---

## 4. Frontera epistémica honesta

1. **Núcleo confiable de Lean 4.36.0 (`decide +kernel` + pruebas estructuradas, sin Mathlib):** garantiza con certeza matemática la integridad del catálogo 420/420, el balance de 31.380 unidades (30.009 vigentes), la existencia, índice y vigencia de las **1.517 anclas profundas**, el cierre `81/81 = 100 %` del Grupo A, la conservación `5.497 + 4.612 + 5.121 = 15.230` del Motor Híbrido, la deduplicación y certificación de todos los hallazgos de Fase 6A–6C (`187` únicos) y la partición exhaustiva `21 + 43 + 123 + 0 = 187` (neto blindado `187`) de `LeyesEc.Fase6.AuditoriaRO`.
2. **Solver SMT Z3 5.5.0:** verifica simbólicamente satisfacibilidad e insatisfacibilidad de intervalos, escalas, repartos, jerarquía normativa y partición de auditoría oficial, acompañado de mutaciones negativas *end-to-end* sobre copias profundas y fallo explícito ante `z3.unknown`.
3. **Contraste oficial contra Registro Oficial y repositorios estatales (Fase 6D):** de los `187` hallazgos acumulados, **`64` (`34,22 %`)** quedaron verificados verbatim (`>= 70 %` *shingles* de 6 palabras, 0 marcas comerciales en el 100 % del texto del PDF, URL HTTPS con ruta de recurso verificable en `.gob.ec`/`.edu.ec`/`.fin.ec`) contra `52` documentos oficiales con SHA-256 (`21` primarios R.O./Asamblea/CCE y `43` estatales limpios), `0` fueron refutados como errata de compilación, y **`123` (`65,78 %`)** permanecen marcados honestamente en `requiere_revision_primaria` (por ausencia de facsímil R.O. digitalizado con capa textual limpia o por exclusión estricta de `44` PDFs estatales contaminados con marcas comerciales). La única fuente jurídicamente vinculante en Ecuador es el Registro Oficial.
4. **Abstención explícita `.indeterminadoL4`:** donde la norma remite a discrecionalidad judicial o administrativa, avalúos periciales, conceptos jurídicos indeterminados o supuestos interpretativos abiertos, los motores se abstienen formalmente en lugar de inventar reglas.

---

## 5. Informes sectoriales (Fases 3–6)

- `informes/ejecutable-a1-tributario-financiero.md` a `informes/ejecutable-a6-sectorial-economico-social.md` — Formalización ejecutable por área (`A1`–`A6`, `91` leyes, `792` anclas, `EA01`–`EA17`).
- `informes/fase4a-remisiones-420.md` a `informes/fase4d-leyes-restantes.md` — Fase 4 (`RM01`–`RM23`, `IX01`–`IX02`, `PC01`–`PC02`, `PL01`–`PL02`).
- `informes/fase5a-caceria-alto-retorno.md` a `informes/fase5d-codigos-ampliado.md` — Fase 5 (`LD01`–`LD23`, `SR01`–`SR02`, `HB01`, `GA01`, `CA01`–`CA03`).
- `informes/fase6a-deriva-rebote-cc.md` — Fase 6A: deriva semántica en citas vigentes y rebotes CC (`DS01`–`DS10`, `CC6_01`–`CC6_04`).
- `informes/fase6b-cruces-transversales.md` — Fase 6B: cruces transversales en las 420 leyes (`PR6_01`–`MN6_03`).
- `informes/fase6c-leyes-vs-reglamentos.md` — Fase 6C: leyes vigentes (420) vs. reglamentos generales vigentes (16) (`UV6_01`–`RR6_04`).
- `informes/fase6d-auditoria-ro.md` — Fase 6D: contraste primario contra Registro Oficial y fuentes estatales (`187/187`, `21` primarios R.O., `43` estatales, `123` requieren revisión primaria, `0` depurados, neto blindado `187`).

---

## 6. Reproducibilidad completa

```bash
# Regeneración completa y verificación determinista (corpus + reglamentos + fuentes + reglas + Z3 + Lean 4 + 20 suites unittest)
bash scripts/validar.sh --regenerar-lean

# Verificación en modo lectura (sin regenerar archivos)
bash scripts/validar.sh
```
