# `intelemi/ecuador-lean` — Gobierno Completo y Ordenamiento Jurídico del Ecuador en Lean 4 + Z3

[![CI — Validación Formal](https://github.com/intelemi/ecuador-lean/actions/workflows/ci.yml/badge.svg)](https://github.com/intelemi/ecuador-lean/actions/workflows/ci.yml)
![Estado](https://img.shields.io/badge/versión-0.1.0--dev_(previo_a_v0.1.0)-blue)
![Lean 4](https://img.shields.io/badge/Lean-4.36.0_(0_sorry%2F0_axiom)-brightgreen)
![Z3](https://img.shields.io/badge/Z3-5.5.0-informational)
![Licencias](https://img.shields.io/badge/licencia-Apache_2.0_%2F_CC0_1.0-lightgrey)

Bien público digital abierto y gratuito mantenido por **Intelemi** para la ciudadanía, juristas, academia e ingeniería pública del Ecuador. Formaliza el ordenamiento jurídico y la arquitectura de **Gobierno Completo del Ecuador** en **Lean 4.36.0** (sin Mathlib, `0 sorry`, `0 axiom` personalizados, `0 native_decide`) y **Z3 5.5.0** sobre un modelo **bitemporal** (`tiempo_validez` y `tiempo_conocimiento`) y un **grafo estatal tipado de 7 relaciones**.

> **Estado de desarrollo (`0.1.0-dev`):** La rama `main` se encuentra en desarrollo activo rumbo al primer release oficial **`v0.1.0`** (previsto al cierre de la Fase 7D).
> **Aviso legal importante:** Este repositorio tiene fines exclusivamente informativos, académicos, cívicos y de verificación técnica. No constituye asesoría jurídica ni sustituye la publicación oficial. **La única fuente jurídicamente vinculante en la República del Ecuador es el Registro Oficial** (https://www.registroficial.gob.ec/).

---

## 3 demostraciones ejecutables concretas (Nivel L3) reproducibles en segundos

Cada demostración siguiente se verifica directamente en el **kernel de Lean 4.36.0** sin axiomas externos (tras `cd lean && lake build LeyesEc.Fase5 LeyesEc.Fase7`):

### 1. Contradicción fiscal constitucional aritmética (`CN7_01` — Art. 271 CRE vs. Ley RFP art. 58)

Demuestra constructivamente en el kernel que, bajo crecimiento de ingresos no permanentes (`P0=100, P1=100, NP0=100, NP1=200`), ningún monto `gad1 : Nat` puede satisfacer a la vez el piso constitucional del Art. 271 CRE (`≥ 15 %` permanentes + `≥ 5 %` no permanentes `= 25`) y el techo de crecimiento de la Ley para la Reforma de las Finanzas Públicas art. 58 (`≤ 20`):

```bash
cd lean && lake env lean --stdin << 'EOF'
import LeyesEc.Fase7.Hallazgos7A
#check LeyesEc.Fase7.Hallazgos.f7a_CN7_01_choque_aritmetico_art271_insatisfacible
#print axioms LeyesEc.Fase7.Hallazgos.f7a_CN7_01_choque_aritmetico_art271_insatisfacible
#check LeyesEc.Fase7.Hallazgos.f7a_CN7_01_anclas_y_vacio_certificados
EOF
```

### 2. Discontinuidad penal literal exacta en `COIP art. 279` (`HB01` — hueco único en `400 SBU`)

Demuestra universalmente para todo `x > 0` (en centi-SBU) que los tres tramos literales de enriquecimiento ilícito (`≤ 200 SBU`, `200 < x < 400 SBU`, `> 400 SBU`) dejan sin pena **exactamente** `x = 400 SBU` (`40000` centi-SBU), y prueba equivalencia universal contra las reglas compiladas del Motor Híbrido:

```bash
cd lean && lake env lean --stdin << 'EOF'
import LeyesEc.Fase5.MotorHibrido.MotorHibrido
#check LeyesEc.Fase5.MotorHibrido.f5b_HB01_hueco_unico_400_sbu
#print axioms LeyesEc.Fase5.MotorHibrido.f5b_HB01_hueco_unico_400_sbu
#check LeyesEc.Fase5.MotorHibrido.f5b_HB01_equivalencia_universal_motor_hibrido
EOF
```

### 3. Pirámide Art. 425 CRE + Grafo Estatal Bitemporal de 7 Relaciones (piloto Santo Domingo)

Demuestra que (a) un Decreto Ejecutivo que invade competencias exclusivas cantonales (uso de suelo/tránsito/agua) es derrotado por una Ordenanza Cantonal de Santo Domingo por **principio de competencia** (Art. 425 inc. 3 CRE), y (b) el Estado se modela como un **grafo tipado bitemporal de 7 relaciones** (`coordinacion`, `jurisdiccion`, `delegacion`, `control`, `adscripcion`, `competencia`, `sucesion`), no como un árbol jerárquico plano:

```bash
cd lean && lake env lean --stdin << 'EOF'
import LeyesEc.Estado
#check LeyesEc.Jerarquia.antinomia_principio_competencia_vence_rango_abstracto
#print axioms LeyesEc.Jerarquia.antinomia_principio_competencia_vence_rango_abstracto
#check LeyesEc.Estado.estado_grafo_7_relaciones_no_es_arbol_plano
#print axioms LeyesEc.Estado.estado_grafo_7_relaciones_no_es_arbol_plano
EOF
```

---

## Arquitectura de Gobierno Completo — 4 Pilares de primer nivel

| Pilar | Carpeta y namespace Lean 4 | Alcance formal y datasets |
| --- | --- | --- |
| **1. Normativa** | [`Normativa/`](Normativa/README.md) · `LeyesEc.Normativa`, `LeyesEc.Jerarquia`, `LeyesEc.Fase7.Constitucion100`, `LeyesEc.Fase7B` | Pirámide de Kelsen exacta (9 peldaños Art. 425 CRE), Constitución **100 % (`507/507`)**, Peldaño 2 fechado (`2A`–`2E`: 26 tratados + 6 capa interpretativa Corte IDH/TJCAN), **Peldaño 3 100 % híbrido honesto (`145/145` leyes y códigos orgánicos)**, sentencias CC moduladas (`61-21-IN/23`, `10-18-CN/19`, `11-18-CN/19`), `420` leyes vigentes, `16` reglamentos generales y registro bitemporal de `436` cuerpos. |
| **2. Estado** | [`Estado/`](Estado/README.md) · `LeyesEc.Estado`, `LeyesEc.Instituciones` | **Grafo tipado bitemporal de 7 relaciones** (`adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion`, `sucesion`): `197` instituciones (`98` activas + `99` extintas/subrogadas) y `203` aristas verificadas en kernel (`Estado/esquema_grafo_7_relaciones.json`), con expansión al Sector Público completo (24 Prefecturas, 221 Municipios, parroquias + piloto Santo Domingo) en Fase 7C. |
| **3. Finanzas** | [`Finanzas/`](Finanzas/README.md) · `LeyesEc.Finanzas` | Especificaciones formales COPLAFIP/PGE (Art. 286 CRE), asignaciones COOTAD-MEF (Art. 271 CRE) y contratación pública LOSNCP/SERCOP OCDS (umbrales y antifraccionamiento). Los datos operativos masivos viven **siempre fuera de `.lean`**, bajo [`datos/`](datos/README.md). |
| **4. Operacion** | [`Operacion/`](Operacion/README.md) · `LeyesEc.Operacion` | Verificadores formales LOTAIP (transparencia activa con **0 PII**), LOSEP (techo remunerativo presidencial sin PII) y contratos de sistemas calculables ciudadanos (IESS/SRI/CNE/LOEP). |

---

## Desglose honesto de hallazgos por nivel de verificación (corte 2026-12-15)

Separamos de forma estricta lo **demostrado dentro del modelo formal (Lean 4 + Z3)** de lo **cotejado verbatim contra facsímiles primarios del Registro Oficial**:

| Nivel de verificación | Cantidad | Porcentaje (línea base 187) | Significado verificable |
| --- | ---: | ---: | --- |
| **Demostrados en modelo formal (línea base Fases 1–6D)** | **187** | **100,00 %** | Inconsistencia demostrada en el kernel Lean 4.36.0 y/o Z3 5.5.0 sobre los textos consolidados del corpus (`0` duplicados, `290` descartes documentados). |
| ↳ Cotejados contra fuente **primaria** (`verificado-ro`) | **21** | **11,23 %** | Texto contrastado verbatim (`>= 70 %` shingles, `0` marcas comerciales) contra Registro Oficial, Asamblea Nacional o Corte Constitucional. |
| ↳ Cotejados contra fuente **estatal limpia** (`verificado-estatal`) | **43** | **22,99 %** | Texto contrastado contra repositorios oficiales estatales limpios (`.gob.ec`/`.fin.ec`/`.edu.ec`, `0` marcas comerciales). **Subtotal fuente oficial limpia: `64 / 187` (`34,22 %`)**. |
| ↳ Pendientes de cotejo primario R.O. (`requiere-cotejo-ro`) | **123** | **65,78 %** | Demostrados en el modelo formal sobre el corpus, pero con cita exacta del Registro Oficial aún pendiente de contraste contra facsímil textual limpio (abiertos para contribución comunitaria). |
| **Nuevos demostrados en modelo formal (Fase 7A)** | **+2** | — | `CN7_01` (`P0-critico`, Art. 271 CRE vs. Ley RFP art. 58 + remisión rota `3 < 5` + Fondo de Solidaridad extinto) e `IN7_01` (`P1-alto`, atribuciones exclusivas al extinto INECEL vs. LOSPEE). |
| **Nuevos demostrados en modelo formal (Fase 7B)** | **+3** | — | `P7B_01` (`P1-alto`, escaños Art. 118 CRE `128/149` vs. Código Democracia Art. 150 `130/151`, Δ=`+2`), `P7B_02` (`P1-alto`, mora MYPES Art. 4/5 vs. Art. 8 antes del vencimiento) y `P7B_03` (`P1-alto`, Decisión 578 CAN Art. 3 fuente exclusiva vs. LRTI Art. 2 renta mundial). Acumulado en modelo formal: **`192`** (`0` duplicados, `0` falsos positivos). |

### Desglose honesto por tier epistemológico — Peldaños 2 y 3 (Fase 7B)

Separamos estrictamente la formalización artesanal profunda de la autoformalización auditada con gate de mutaciones, los estándares abiertos (`FormalisationBoundary`) y lo pendiente:

| Capa / Tier | Módulos / Leyes | Unidades Clasificadas | `FormalisationBoundary` (estándar abierto genuino) | Teoremas Lean 4 |
| --- | ---: | ---: | ---: | ---: |
| Peldaño 2 (`2A`–`2E`) + CC Moduladas + L4 + Hallazgos (`artesanal-neon`) | **9** | 26 tratados + 6 capa 2E + 3 CC | 0 | **39** |
| Peldaño 3 Nivel A — Códigos y Leyes Estructurales (`artesanal-neon`, núcleos dedicados + `6,993` u. `pendiente_granular`) | **20** | **7,890** | 181 | **101** |
| Peldaño 3 Nivel B — Leyes Orgánicas (`autoformalizado-hydrogen-auditado`) | **125** | **11,324** | 159 | **1192** |
| Pendiente en Peldaño 3 (`pendiente`) | **0** | 0 | 0 | 0 |
| **Total Peldaño 3 (100 % híbrido honesto)** | **145 / 145** | **19,214** | **340** | **1293** |

### Distribución por prioridad (`P0`–`P3`) de la línea base (`187`) + Fases 7A (`+2`) y 7B (`+3`)

| Prioridad | Etiqueta | Línea base (1–6D) | Fase 7A | Fase 7B | Total en Issues | Criterio |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| Crítica | `P0-critico` | **26** | **+1** | **0** | **27** | Contradicciones directas con la Constitución, rebotes de sentencias de la Corte Constitucional, excesos reglamentarios *ultra vires*, colisiones de competencias exclusivas e inaplicabilidades sancionatorias graves |
| Alta | `P1-alto` | **81** | **+1** | **+3** | **85** | Contradicciones aritméticas/normativas entre leyes vigentes, primacía supranacional CAN, atribuciones a entidades extintas sin subrogación, desfases reglamentarios post-reforma y remisiones rotas de impacto directo |
| Media | `P2-medio` | **68** | **0** | **0** | **68** | Deriva semántica en citas vigentes y remisiones rotas a normas derogadas/renumeradas de impacto procedimental o supletorio |
| Baja | `P3-bajo` | **12** | **0** | **0** | **12** | Rezagos monetarios menores (sucres/SMV), discrepancias literales letras-vs-cifras y errores técnicos acotados |
| **Total** | | **187** | **+2** | **+3** | **192** | **100 % trazables en `lean/`, `informes/` e Issues (con nivel de cotejo explícito)** |

---

## Cifras técnicas verificadas en CI (corte 2026-12-15)

| Dimensión | Total verificado | Detalle |
| --- | ---: | --- |
| Leyes vigentes (`leyes/`, `corpus/`) | **420** | `31.380` unidades normativas en Markdown + JSONL con SHA-256 (Constitución **100 % = 507/507**, Peldaño 3 **100 % = 145/145**) |
| Reglamentos generales vigentes (`reglamentos/`) | **16** | `3.459` unidades normativas en capa separada |
| Modelo bitemporal (`tiempo_validez`, `tiempo_conocimiento`) | **436 + 197 + 28 + 32** | `436` cuerpos nacionales, `197` instituciones (`203` aristas), `28` orígenes oficiales Peldaños `1`–`8`, `26` tratados Peldaño 2 + `6` pronunciamientos capa interpretativa `2E` |
| Auditoría de `2.148` abstenciones L4 previas | **2.148 → 1,368** | `780` deuda técnica resuelta artículo-por-artículo sin placeholders (`38` P1 + `29` P3 Nivel A + `713` P3 Nivel B; `0` deuda restante en P1 y Nivel B), `446` deuda granular P3 Nivel A explicitada honestamente, `699` deuda Peldaño 4 para Fase 7D, `223` abstenciones legítimas preservadas (`32` indeterminación jurídica + `191` hechos externos) |
| Benchmark semántico independiente (`evaluacion/`) | **312 casos** | **`276/276` (`100.0 %` exactitud)** en kernel Lean 4, `88.46 %` cobertura ejecutable, `24` abstenciones justificadas, `12` deuda P4, **`0` errores definitivos** (incl. cruce escaños `128` vs. `130`/`151`) |
| Teoremas formales Lean 4.36.0 (sin Mathlib) | **5,897** | `4.477` Fases 1–6 + `88` Fase 7A + `1,332` Fase 7B (`0 sorry`, `0 axiom` personalizados, `0 native_decide`, `#print axioms` 100 % en CI) |
| Pruebas sembradas negativas en kernel Lean 4 | **416** | `388` Fases 1–6 + `16` Fase 7A + `12` Fase 7B rechazadas determinísticamente por el kernel |
| Espejo público inmutable Cloudflare R2 | **134 PDFs** | Prefijo histórico permanente `https://fuentes.intelemi.com/leyes-ec/sha256/<sha256>.pdf` (no cambia con el renombre del repo) |

---

## Estructura del repositorio

- `Normativa/`, `Estado/`, `Finanzas/`, `Operacion/` — Los **4 pilares de primer nivel** de Gobierno Completo (`Estado/esquema_grafo_7_relaciones.json` y documentación/contratos por pilar).
- `datos/` — Capa externa reservada para datasets operativos oficiales (Catálogo del Sector Público, SERCOP OCDS, MEF PGE/COOTAD, LOTAIP sin PII), **siempre fuera de `.lean`**.
- `leyes/<slug>.md` y `corpus/` — **420 leyes vigentes** en Markdown limpio y JSONL determinista con huellas SHA-256.
- `reglamentos/` — **16 reglamentos generales vigentes**.
- `lean/` — Formalización completa en **Lean 4.36.0**: `LeyesEc.Normativa`, `LeyesEc.Estado`, `LeyesEc.Finanzas`, `LeyesEc.Operacion`, `LeyesEc.Jerarquia`, `LeyesEc.Instituciones`, `LeyesEc.Ejecutable` (A1–A6), `LeyesEc.Fase4`–`Fase7`, `LeyesEc.Fase7B`, `lean/pruebas/`, `lean/resultados/`, `lean/datos/`.
- `fuentes/` — `instituciones_estado.json` (grafo bitemporal 7 relaciones), `registro_fuentes.json` (28 orígenes oficiales bitemporales Peldaños 1–8), `registro_normas_bitemporal.json` (436 cuerpos bitemporales), `manifiesto_oficial.json`, `manifiesto-oficiales.jsonl` y `sentencias/*.yaml` (41 sentencias CCE).
- `informes/` — **25 informes técnicos completos** (`0` HTML).
- `evaluacion/` — Benchmark semántico independiente (`evaluacion/benchmark_semantica_ec.json`, `312` casos reales de Ecuador).
- `scripts/` — Validación global CI de todos los motores profundos, consulta rápida, monitor del Registro Oficial y verificador independiente de fuentes oficiales.

## Guía rápida para juristas y desarrolladores

### 1. Consultar leyes y artículos sin dependencias externas

```bash
python3 scripts/consultar_ley.py "prescripción" --norma codigo-tributario
python3 scripts/verificar_corpus.py
python3 scripts/actualizar_ro.py
```

### 2. Reproducir la verificación formal completa (TODOS los motores profundos Lean 4 + Z3)

Requisitos: Python 3.12+, `z3-solver` (`pip install z3-solver`), `poppler-utils` (`pdftotext`) y Lean 4.36.0 vía `elan`.

```bash
# Validación estándar CI: compila y valida TODOS los motores profundos en Lean 4
# (Reglas, Tecnica, Contradicciones, Ejecutable A1–A6, Fase4, Fase5, Fase6, Fase7 y 4 Pilares),
# 100 % de archivos *axiomas.lean y *control.lean, Z3 en vivo y pruebas Python (-O)
bash scripts/validar.sh

# Validación rápida sin compilar Lean
bash scripts/validar.sh --sin-build

# Compilación total + las 416 pruebas sembradas negativas completas
bash scripts/validar.sh --completo
```

### 3. Verificar hallazgos contra PDFs oficiales (espejo inmutable R2 por defecto)

`scripts/verificar_fuentes_oficiales.py` verifica huella SHA-256 exacta, `0` marcas comerciales y contraste verbatim (`>= 70 %` en *shingles* de 6 palabras) usando por defecto el espejo público inmutable Cloudflare R2 (`https://fuentes.intelemi.com/leyes-ec/sha256/<sha256>.pdf`, prefijo histórico preservado permanentemente):

```bash
# Verificar usando el espejo público inmutable R2 por defecto
python3 -O scripts/verificar_fuentes_oficiales.py --hallazgo R03

# Verificar descargando directamente desde dominios oficiales (.gob.ec / .fin.ec)
python3 -O scripts/verificar_fuentes_oficiales.py --fuente oficial --hallazgo R03 --cache-dir .cache-pdfs

# Contrastar localmente un facsímil del Registro Oficial para cualquiera de los 123 issues pendientes
python3 -O scripts/verificar_fuentes_oficiales.py --pdf-local ./ro-facsimil.pdf --hallazgo R01
```

## Cómo contribuir

1. **Aportar un cotejo primario del Registro Oficial** (Milestone *Cotejo primario Registro Oficial*): elija un issue etiquetado `requiere-cotejo-ro` (o `buen-primer-issue`), ejecute `verificar_fuentes_oficiales.py --pdf-local <archivo.pdf> --hallazgo <ID>` sobre el facsímil oficial y reporte el resultado con la plantilla *Cotejo primario del Registro Oficial*.
2. **Reportar una reforma reciente del Registro Oficial**: use la plantilla *Reforma del Registro Oficial* adjuntando número, suplemento, fecha y enlace oficial `.gob.ec`.
3. **Reportar un posible nuevo hallazgo normativo**: use la plantilla *Posible hallazgo normativo*.

Consulte [CONTRIBUTING.md](CONTRIBUTING.md) para las reglas estrictas de fuentes oficiales (prohibido copiar textos de plataformas comerciales privadas).

## Licencias y citación

- **Código fuente, formalización Lean 4, scripts e informes:** Licencia **Apache 2.0** (ver [LICENSE](LICENSE) y [NOTICE](NOTICE)).
- **Textos normativos oficiales (`leyes/`, `corpus/`, `reglamentos/`):** **CC0 1.0 Universal — Dominio Público** (ver [LICENSE-DATA](LICENSE-DATA)).
- **Citación académica:** ver [CITATION.cff](CITATION.cff) (`0.1.0-dev`).
