# Formalización estructural del corpus en Lean 4 (Paso 2A)

- **Huella determinista del corpus (`corpus/normas.jsonl`):** `2f1dd56f5159`
- **Toolchain:** `leanprover/lean4:v4.36.0` (núcleo puro, sin Mathlib, **0 `sorry`**, **0 axiomas personalizados**)
- **Generador único:** `scripts/generar_lean.py` (lee exclusivamente `corpus/normas.jsonl`, `corpus/articulos/<slug>.jsonl` y catálogos estáticos `lean/datos/`, con rutas 100 % relativas)
- **Total de teoremas probados por el kernel (`decide +kernel` + lemas base):** **3.598**

## 1. Esqueleto del corpus (`LeyesEc.Corpus`)

- **Normas vigentes verificadas:** 420 / 420 (100 %)
- **Unidades normativas verificadas:** 31.380
- **Shards generados:** 23 (`LeyesEc/Corpus/C00.lean` .. `C22.lean`) + `Indice.lean` + `Corpus.lean`
- **Teoremas del núcleo en `LeyesEc.Corpus`:** 449 (420 `normaValida` + 23 `estados_Cxx_exacto` + 5 invariantes globales en `Indice.lean` + `corpus_distribucion_estados` en `Corpus.lean`)
- **Propiedades probadas:** orden lexicográfico estricto y unicidad de los 420 slugs, coherencia de `tipo` con `jerarquia_art425` (Art. 425 CRE), conteo exacto de unidades no nulo, unicidad de los IDs de unidad dentro de cada norma y distribuciones exactas por tipo y estado.

### Distribución certificada por tipo (`corpus_distribucion_tipos`) y estado de unidad (`corpus_distribucion_estados`)

| Tipo normativo | Normas |
| --- | ---: |
| `codigo` | 4 |
| `codigo-organico` | 12 |
| `constitucion` | 1 |
| `decreto-ley` | 2 |
| `ley-ordinaria` | 268 |
| `ley-organica` | 133 |

| Estado de unidad | Unidades |
| --- | ---: |
| `derogado` | 1.110 |
| `inconstitucional` | 165 |
| `modulado` | 96 |
| `vigente` | 30.009 |

## 2. Grafo de citas y remisiones (`LeyesEc.Citas`, F5.1)

- **Shards generados:** 13 (`LeyesEc/Citas/S000.lean` .. `S012.lean`) + `Alias.lean` + `Resumen.lean`
- **Teoremas del núcleo en `LeyesEc.Citas`:** 1.513 (incluye `cubetas_bien`, 1.314 grupos `fallasGrupo`, 182 bloques `fueraDelCorpus` y resúmenes exactos por shard/global)
- **Alias normalizados en cubetas UTF-8 (`tablaAlias`):** 684
- **Citas extraídas totales (todos los contextos):** 13.826

### Balance aritmético certificado por el kernel (`citas_resumen_total` y `citas_ecuacion_balance`)

| Métrica | Cantidad |
| --- | ---: |
| **Referencias comprobadas en Lean (`totalRefs`)** | **6.664** |
| Referencias internas (misma norma) | 2.303 |
| Referencias externas (otra norma o fuera del corpus) | 4.361 |
| **Citas válidas resueltas (`validas`)** | **5.916** (88.78 %) |
| Citas rotas en normas del corpus (`inexistentes + derogadas + inconstitucionales`) | 103 |
| — Unidad inexistente (`inexistente`) | 16 |
| — Unidad derogada (`derogado`) | 59 |
| — Unidad inconstitucional (`inconstitucional`) | 28 |
| — Errores de posición del generador (`posicion`, invariante = 0) | 0 |
| Referencias fuera de `tablaAlias` (`normasFuera`, 211 nombres normalizados distintos; ausencia en los 684 alias certificada por `fueraDelCorpus_correcto`) | 645 |

### Normas con mayor número de citas internas/externas rotas dentro del corpus

| Norma origen | Citas rotas |
| --- | ---: |
| `codigo-civil` | 11 |
| `codigo-organico-monetario-y-financiero` | 10 |
| `codigo-tributario` | 10 |
| `ley-para-la-transformacion-economica-del-ecuador-ley-trole-i` | 9 |
| `codigo-de-la-ninez-y-adolescencia` | 8 |
| `ley-de-seguridad-social` | 8 |
| `ley-organica-de-salud` | 8 |
| `ley-de-regimen-tributario-interno` | 4 |
| `ley-notarial` | 3 |
| `ley-organica-de-transporte-terrestre-transito-y-seguridad-vial` | 3 |

## 3. Integridad legislativa (`LeyesEc.Integridad`, G2)

### 3.1 Numeración de artículos y disposiciones (`LeyesEc/Integridad/N000..Nxxx`)

- **Shards generados:** 14 + `Resumen.lean`
- **Teoremas de numeración:** 1.626 (1.611 `analizaNum` + 14 resúmenes de shard + 1 resumen global)
- **Series numeradas verificadas (`todasOrdenadas = true`):** 1.611
- **Series con duplicados de numeración:** 18 (total códigos duplicados: 24)
- **Series con saltos de numeración (`huecos`):** 140 (total tramos ausentes: 168)

### 3.2 Jerarquía constitucional — reserva de ley orgánica Arts. 133 y 425 CRE (`Jerarquia.lean`)

- **Coherencia del catálogo (420 normas):** probada en `corpus_metadatos_art425` (`constitucion=1`, `codigo-organico/ley-organica=3`, `codigo/ley-ordinaria/decreto-ley=4`).
- **Pares de reforma evaluados por el kernel:** 252 desde cláusulas reformatorias del texto + 5 desde notas de reforma en normas orgánicas.
- **Conflictos detectados desde texto (rango inferior tras 1998-08-11):** 2
- **Conflictos detectados desde texto (decreto-ley sobre orgánica):** 2
- **Conflictos detectados desde notas editoriales (rango inferior tras 1998-08-11):** 0
- **Conflictos detectados desde notas editoriales (decreto-ley sobre orgánica):** 0

#### Pares de rango inferior en cláusulas del texto

- `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal · Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19` → `codigo-organico-administrativo`
- `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal · Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19` → `codigo-organico-de-la-produccion-comercio-e-inversiones`

#### Pares por decreto-ley sobre norma orgánica (texto)

- `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal · Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19` → `codigo-organico-administrativo`
- `ley-organica-para-el-desarrollo-economico-y-sostenibilidad-fiscal · Ley Orgánica para el Desarrollo Económico y Sostenibilidad Fiscal tras la Pandemia COVID-19` → `codigo-organico-de-la-produccion-comercio-e-inversiones`

### 3.3 Remisiones a normas derogadas e instituciones suprimidas (`Supresiones.lean`)

- **Catálogo curado de normas derogadas/suprimidas:** 50 normas (45 cláusulas derogatorias literales verificadas en `corpus/articulos/`).
- **Menciones a normas derogadas en unidades activas:** 444 totales — **444** en texto normativo activo (afectando a 135 leyes vigentes) y 0 en disposiciones derogatorias/reformatorias.
- **Catálogo curado de instituciones suprimidas/fusionadas:** 99 entidades.
- **Menciones a instituciones suprimidas en unidades activas:** **2.313** menciones en texto normativo activo (en 227 leyes vigentes, 85 instituciones halladas) + 1.325 menciones en contexto histórico/editorial/transitorio (895 registros verificados).

#### Top normas derogadas citadas en texto normativo activo

| Norma derogada/suprimida | Menciones activas |
| --- | ---: |
| Constitución Política de la República (1998) | 126 |
| Código de Procedimiento Civil | 47 |
| Código Penal | 37 |
| Ley de Elecciones | 26 |
| Código de Procedimiento Penal | 23 |
| Ley Orgánica de Servicio Civil y Carrera Administrativa | 17 |
| Ley General de Instituciones del Sistema Financiero | 14 |
| Ley de Propiedad Intelectual | 12 |
| Ley Orgánica de Aduanas | 11 |
| Ley de Régimen Monetario y Banco del Estado | 10 |

#### Top instituciones suprimidas/fusionadas en texto normativo activo

| Institución | Menciones activas |
| --- | ---: |
| Junta de Política y Regulación Monetaria y Financiera; Junta de Política y Regulación Monetaria; Junta de Política y Regulación Financiera | 425 |
| Secretaría de Educación Superior, Ciencia, Tecnología e Innovación (SENESCYT) | 141 |
| Junta de Regulación del Mercado de Valores y Junta de Regulación del Sector Financiero Popular y Solidario | 135 |
| Ministerio del Trabajo | 121 |
| Congreso Nacional (H. Congreso Nacional) | 89 |
| Ministerio de Finanzas / Ministerio de Finanzas y Crédito Público | 87 |
| Agencia de Regulación y Control de Electricidad (ARCONEL) | 81 |
| Ministerio de Agricultura y Ganadería (MAG/MAGAP) / Ministerio de Agricultura, Ganadería y Pesca | 64 |
| Ministerio de Industrias y Productividad (MIPRO), Ministerio de Comercio Exterior y denominaciones anteriores | 64 |
| Superintendencia de Bancos y Seguros | 59 |

## 4. Garantías de verificación y reproducibilidad

- **Pruebas positivas:** `lean/pruebas/control.lean` y `lean/pruebas/axiomas.lean` (verificación de `#print axioms`: 0 `sorryAx`, 0 `Lean.ofReduceBool`, 0 `Lean.trustCompiler`, 0 axiomas personalizados).
- **Pruebas negativas sembradas (`lean/pruebas/sembrada-*.lean`):** 8 pruebas que introducen defectos controlados (ID duplicado, jerarquía Art. 425 inválida, cita rota omitida, índice posicional falso, índice posicional descendente, alias presente en `fueraDelCorpus`, salto de numeración omitido y conflicto jerárquico inventado); todas son rechazadas por el kernel de Lean.
- **Reproducibilidad:** la ejecución repetida de `scripts/generar_lean.py` produce exactamente los mismos bytes (`git diff` vacío) y no depende de la ruta absoluta del directorio.
