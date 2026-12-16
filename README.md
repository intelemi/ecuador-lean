# `intelemi/ecuador-lean` — Gobierno Completo y Ordenamiento Jurídico del Ecuador en Lean 4 + Z3

[![CI — Validación Formal](https://github.com/intelemi/ecuador-lean/actions/workflows/ci.yml/badge.svg)](https://github.com/intelemi/ecuador-lean/actions/workflows/ci.yml)
![Versión](https://img.shields.io/badge/release-v0.1.0-blue)
![Lean 4](https://img.shields.io/badge/Lean-4.36.0_(0_sorry%2F0_axiom)-brightgreen)
![Z3](https://img.shields.io/badge/Z3-5.5.0-informational)
![Licencias](https://img.shields.io/badge/licencia-Apache_2.0_%2F_CC0_1.0-lightgrey)

Bien público digital abierto y gratuito mantenido por **Intelemi** para la ciudadanía, juristas, academia e ingeniería pública del Ecuador. Formaliza el ordenamiento jurídico al **100 % artículo-por-artículo en los Peldaños 1–4 de la Pirámide de Kelsen (Art. 425 CRE)** (`420 / 420` leyes vigentes, `0` `.pendiente_granular`, `0` deuda técnica L4 recuperable), ordenanzas oficiales clave de GADs (Quito, Guayaquil, Cuenca y Santo Domingo municipal/provincial), normativa secundaria crítica (SRI, IESS, SERCOP, MDT) y la arquitectura de **Gobierno Completo del Ecuador** en **Lean 4.36.0** (sin Mathlib, `0 sorry`, `0 axiom` personalizados, `0 native_decide`) y **Z3 5.5.0** sobre un modelo **bitemporal** (`tiempo_validez` y `tiempo_conocimiento`), compatible con `lean-law-map` (**Ruta A+B / Nivel L3**).

> **Release oficial `v0.1.0` (`2026-12-16`):** Primer release público certificado tras cierre completo de Fases 7A–7D con CI 100 % verde.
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
| **1. Normativa** | [`Normativa/`](Normativa/README.md) · `LeyesEc.Normativa`, `LeyesEc.Jerarquia`, `LeyesEc.Fase7.Constitucion100`, `LeyesEc.Fase7B`, `LeyesEc.Fase7D` | Pirámide de Kelsen exacta (9 peldaños Art. 425 CRE), Constitución **100 % (`507/507`)**, Peldaño 2 fechado (`2A`–`2E`: 26 tratados + 6 capa interpretativa Corte IDH/TJCAN), **Peldaño 3 100 % (`145/145` leyes/códigos orgánicos)**, **Peldaño 4 100 % (`274/274` leyes/códigos ordinarios, `0` `.pendiente_granular`)**, ordenanzas GADs (Quito, Guayaquil, Cuenca, Santo Domingo municipal/provincial), normativa secundaria (SRI/IESS/SERCOP/MDT), sentencias CC moduladas, `420` leyes vigentes y `16` reglamentos generales. |
| **2. Estado** | [`Estado/`](Estado/README.md) · `LeyesEc.Estado`, `LeyesEc.Estado.GrafoEstatal`, `LeyesEc.Estado.PilotoSantoDomingo`, `LeyesEc.Instituciones` | **Grafo tipado bitemporal de 7 relaciones** (`adscripcion`, `competencia`, `delegacion`, `control`, `coordinacion`, `jurisdiccion`, `sucesion`), detectores de duplicidad/vacío/choques/delegación inválida + **Piloto vertical Santo Domingo** (uso de suelo, vialidad, servicios públicos) contrastado contra `datos/estado/` (`3.140` entidades MEF eSIGEF, `557` API GOB.EC, DPA INEC 2026 completo, `52` entidades activas Provincia 23). |
| **3. Finanzas** | [`Finanzas/`](Finanzas/README.md) · `LeyesEc.Finanzas`, `LeyesEc.Finanzas.Presupuesto`, `LeyesEc.Finanzas.ContratacionSERCOP` | Regla de Oro Art. 286 CRE / COPLAFIP Art. 177-innum-2, techo de deuda Art. 177-innum-3 y DT 26.ª (`40 %`/`45 %`/`57 %` hasta 2025), pisos DT 18/DT 22, fórmula COOTAD MET Arts. 192–198 (`21 %+10 %`; `27/67/6 %`; 7 criterios) y contratación LOSNCP/SERCOP OCDS (reforma oct. 2025 techo fijo `USD 10.000` + régimen histórico PIE, DG Tercera/Art. 50 anti-subdivisión, Art. 101 complementarios). Datos reales en [`datos/finanzas/`](datos/README.md) (`124.584` procesos OCDS nacionales + `1.694` Santo Domingo + Proformas MEF 2026/2027). |
| **4. Operacion** | [`Operacion/`](Operacion/README.md) · `LeyesEc.Operacion`, `LeyesEc.Operacion.TransparenciaLOSEP`, `LeyesEc.Operacion.Ciudadania` | Auditor formal LOTAIP (Art. 19 LOTAIP 2023, **0 PII** garantizado en kernel), escalas completas MDT-2024-039 (10 NJS) y 20 grados LOSEP (`< USD 5.072,00` DG 7.ª LOSEP; `4.038` plazas anonimizadas verificadas, `100 %` bajo techo presidencial), y motores ciudadanos calculables **IESS**, **SRI 2026**, **CNE D'Hondt vigente (desde 24-07-2025) / Webster (feb. 2025, `151` vs `149`)** y **LOEP**. |

---

## Desglose honesto de hallazgos por nivel de verificación (corte 2026-12-16)

Separamos de forma estricta lo **demostrado dentro del modelo formal (Lean 4 + Z3)** de lo **cotejado verbatim contra facsímiles primarios del Registro Oficial**:

| Nivel de verificación | Cantidad | Porcentaje (línea base 187) | Significado verificable |
| --- | ---: | ---: | --- |
| **Demostrados en modelo formal (línea base Fases 1–6D)** | **187** | **100,00 %** | Inconsistencia demostrada en el kernel Lean 4.36.0 y/o Z3 5.5.0 sobre los textos consolidados del corpus (`0` duplicados, `290` descartes documentados). |
| ↳ Cotejados contra fuente **primaria** (`verificado-ro`) | **21** | **11,23 %** | Texto contrastado verbatim (`>= 70 %` shingles, `0` marcas comerciales) contra Registro Oficial, Asamblea Nacional o Corte Constitucional. |
| ↳ Cotejados contra fuente **estatal limpia** (`verificado-estatal`) | **43** | **22,99 %** | Texto contrastado contra repositorios oficiales estatales limpios (`.gob.ec`/`.fin.ec`/`.edu.ec`, `0` marcas comerciales). **Subtotal fuente oficial limpia: `64 / 187` (`34,22 %`)**. |
| ↳ Pendientes de cotejo primario R.O. (`requiere-cotejo-ro`) | **123** | **65,78 %** | Demostrados en el modelo formal sobre el corpus, pero con cita exacta del Registro Oficial aún pendiente de contraste contra facsímil textual limpio (abiertos para contribución comunitaria). |
| **Nuevos demostrados en modelo formal (Fase 7A)** | **+2** | — | `CN7_01` (`P0-critico`, Art. 271 CRE vs. Ley RFP art. 58 + remisión rota `3 < 5` + Fondo de Solidaridad extinto) e `IN7_01` (`P1-alto`, atribuciones exclusivas al extinto INECEL vs. LOSPEE). |
| **Nuevos demostrados en modelo formal (Fase 7B)** | **+3** | — | `P7B_01` (`P1-alto`, escaños Art. 118 CRE `128/149` vs. Código Democracia Art. 150 `130/151`, Δ=`+2`), `P7B_02` (`P1-alto`, mora MYPES Art. 4/5 vs. Art. 8 antes del vencimiento) y `P7B_03` (`P1-alto`, Decisión 578 CAN Art. 3 fuente exclusiva vs. LRTI Art. 2 renta mundial). Subtotal `pilar:normativa`: **`192`**. |
| **Nuevos Gobierno Completo sobre snapshots oficiales (Fase 7C)** | **+7** | — | `G7C_01` (`pilar:estado`, `P1`, 6 entidades La Concordia `08/0808` vs. `23/2302`), `G7C_02` (`pilar:finanzas`, `P0`, déficit permanente Art. 286 CRE en PGE 2026/2027), `G7C_03` (`pilar:finanzas`, `P1`, deuda `49,852 %` PIB y Educación `5,271 %` < `6 %`), `G7C_04` (`pilar:finanzas`, `P1`, brecha OCDS `0` ínfimas / `0` `amendments` + SIE oferente único), `G7C_05` (`pilar:operacion`, `P1`, EP-CONST `NJS5` `+USD 171`), `G7C_06` (`pilar:operacion`, `P1`, `420+` enlaces LOTAIP HTTP 404 en EPMAPA-SD) y `G7C_07` (`pilar:operacion`, `P2`, discrepancia aritmética portal Asamblea `68/151`). Subtotal tras 7C: **`199`**. |
| **Nuevos cierre granular Peldaño 3 Nivel A (Fase 7B-bis)** | **+2** | — | `P7BBIS_01` (`pilar:normativa`, `P1-alto`, antinomia interna LOSEP Art. 114 `60 %` vs. `100 %`) y `P7BBIS_02` (`pilar:normativa`, `P1-alto`, remisión penal indeterminada COIP Art. 275 inc. 2 → Art. 274). Subtotal tras 7B-bis: **`201`**. |
| **Nuevos Peldaño 4 + Ordenanzas GADs (Fase 7D)** | **+1** | — | `P7D_01` (`pilar:normativa`, `P1-alto`, discontinuidad no-monótona `-USD 26,49` al subir `+USD 0,08` la planilla eléctrica y ruptura Art. 566 COOTAD / Art. 301 CRE en Ordenanza Tasa de Desechos Sólidos de Guayaquil RO 1626 Arts. 6–7). **Acumulado global certificado `v0.1.0`: `202`** (`0` duplicados, `0` falsos positivos, `0` PII). |

### Desglose honesto por tier epistemológico — Peldaños 2, 3 y 4 (Fases 7B, 7B-bis y 7D)

Separamos estrictamente la formalización artesanal profunda de la autoformalización auditada con 3 compuertas (compilación + `#print axioms`, gate de mutaciones `x-1/x/x+1` y 0 constantes muertas, y auditoría semántica/adversarial), los estándares abiertos (`FormalisationBoundary`) y lo pendiente (`0` en Peldaños 1–4):

| Capa / Tier | Módulos / Leyes | Unidades Clasificadas | `FormalisationBoundary` (estándar abierto genuino) | Teoremas Lean 4 |
| --- | ---: | ---: | ---: | ---: |
| Peldaño 2 (`2A`–`2E`) + CC Moduladas + L4 + Hallazgos 7B (`artesanal-neon`) | **10** | 26 tratados + 6 capa 2E + 3 CC | 0 | **42** |
| Peldaño 3 Nivel A — Núcleos Estructurales (`artesanal-neon`, 20 códigos/leyes) | **20** | **897** | 181 | **141** |
| Peldaño 3 Nivel A — Expansión Granular 7B-bis (`autoformalizado-hydrogen-auditado`) | **70 bloques** | **6,993** | 106 | **642** |
| Peldaño 3 Nivel B — Leyes Orgánicas (`autoformalizado-hydrogen-auditado`) | **125** | **11,317** | 152 | **1192** |
| **Subtotal Peldaño 3 (`100 %`, `0` `.pendiente_granular`)** | **145 / 145** | **19,207** | **439** | **1,975** |
| Peldaño 4 Nivel A — Núcleos Estructurales + GADs + Secundaria (`artesanal-neon`) | **10 + 3** | **89** | — | **68** |
| Peldaño 4 Nivel A — Expansión Granular 7D (`autoformalizado-hydrogen-auditado`) | **65 bloques** | **6,654** | — | **528** |
| Peldaño 4 Nivel B — Leyes Ordinarias (`autoformalizado-hydrogen-auditado`) | **264** | **4,916** | — | **1066** |
| **Subtotal Peldaño 4 (`100 %`, `0` `.pendiente_granular`)** | **274 / 274** | **11,659** | **39** | **1,662** |
| Pendiente en Peldaños 1–4 (`pendiente` / `pendiente_granular`) | **0** | **0** | 0 | 0 |

### Distribución por prioridad (`P0`–`P3`) — Acumulado oficial `v0.1.0` (`202` hallazgos)

| Prioridad | Etiqueta | Línea base (1–6D) | 7A | 7B | 7C | 7B-bis | 7D | Total | Criterio |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| Crítica | `P0-critico` | **26** | **+1** | **0** | **+1** | **0** | **0** | **28** | Contradicciones directas con la Constitución, regla fiscal Art. 286 CRE, rebotes CC y excesos *ultra vires* |
| Alta | `P1-alto` | **81** | **+1** | **+3** | **+5** | **+2** | **+1** | **93** | Antinomias normativas (LOSEP 114, COIP 275, CAN), tasa no-monótona Guayaquil RO 1626 (`P7D_01`), deuda/OCDS/LOTAIP/DPA |
| Media | `P2-medio` | **68** | **0** | **0** | **+1** | **0** | **0** | **69** | Deriva semántica, remisiones rotas y discrepancias en portales oficiales |
| Baja | `P3-bajo` | **12** | **0** | **0** | **0** | **0** | **0** | **12** | Rezagos monetarios menores y errores técnicos acotados |
| **Total** | | **187** | **+2** | **+3** | **+7** | **+2** | **+1** | **202** | **100 % trazables en `lean/`, `datos/`, `informes/` e Issues (`0` PII)** |

---

## Cifras técnicas verificadas en CI (Release `v0.1.0`, corte 2026-12-16)

| Dimensión | Total verificado | Detalle |
| --- | ---: | --- |
| Leyes vigentes (`leyes/`, `corpus/`) | **420 / 420** | `31.380` unidades normativas en Markdown + JSONL con SHA-256 (**Peldaño 1 `100 %`**, **Peldaño 3 `100 % = 145/145`**, **Peldaño 4 `100 % = 274/274`**, `0` `.pendiente_granular`) |
| Reglamentos generales vigentes (`reglamentos/`) | **16** | `3.459` unidades normativas en capa separada |
| Modelo bitemporal (`tiempo_validez`, `tiempo_conocimiento`) | **436 + 197 + 28 + 32** | `436` cuerpos nacionales, `197` instituciones (`203` aristas), `28` orígenes oficiales Peldaños `1`–`8`, `26` tratados Peldaño 2 + `6` capa interpretativa `2E` |
| Auditoría de `2.148` abstenciones L4 previas | **2.148 → 223** | **`1,925 / 1,925` deuda técnica resuelta (`0` deuda restante en Peldaños 1–4)**; preservadas únicamente las `223` abstenciones legítimas (`32` indeterminación jurídica + `191` hechos externos) |
| Benchmark semántico independiente (`evaluacion/`) | **344 casos** | **`320/320` (`100.0 %` exactitud)** en kernel Lean 4, `93.02 %` cobertura ejecutable, **`100.0 %` cobertura con abstenciones justificadas (`24`)**, **`0` deuda Peldaños 1–4**, **`0` errores definitivos** |
| Teoremas formales Lean 4.36.0 (sin Mathlib) | **8,281** | `4.477` Fases 1–6 + `88` Fase 7A + `2,017` Fases 7B/7B-bis + `37` Fase 7C + `1,662` Fase 7D (`0 sorry`, `0 axiom` personalizados, `0 native_decide`, `#print axioms` 100 % en CI) |
| Pruebas sembradas negativas en kernel Lean 4 | **437** | `388` Fases 1–6 + `16` Fase 7A + `14` Fases 7B/7B-bis + `9` Fase 7C + `10` Fase 7D rechazadas determinísticamente por el kernel |
| Datasets oficiales externos (`datos/`, 0 PII) | **12 JSONs** | `8.058.963` bytes con SHA-256 en `datos/manifiesto_datos.json` (`3.140` entidades eSIGEF, `124.584` OCDS 2026, `1.694` OCDS Santo Domingo, `4.038` plazas LOTAIP anonimizadas, `0` cédulas / `0` PII) |
| Espejo público inmutable Cloudflare R2 | **134 + 8 PDFs** | `134` PDFs legados intactos en `https://fuentes.intelemi.com/leyes-ec/sha256/<sha256>.pdf` + `8` nuevos documentos oficiales GADs/SRI limpios en `https://fuentes.intelemi.com/ecuador-lean/sha256/<sha256>.pdf` |
| Compatibilidad `lean-law-map` | **Ruta A+B / L3** | Formalización determinista en Lean 4.36.0 puro, taxonomía exhaustiva por artículo (`unidadesOficiales`, `clasificacion`, `FormalisationBoundary`), verificación de fronteras `x-1/x/x+1` y grafo bitemporal verificable |

---

## Estructura del repositorio

- `Normativa/`, `Estado/`, `Finanzas/`, `Operacion/` — Los **4 pilares de primer nivel** de Gobierno Completo (`Estado/esquema_grafo_7_relaciones.json` y documentación/contratos por pilar).
- `datos/` — Capa externa reservada para datasets operativos oficiales (Catálogo del Sector Público, SERCOP OCDS, MEF PGE/COOTAD, LOTAIP sin PII), **siempre fuera de `.lean`**.
- `leyes/<slug>.md` y `corpus/` — **420 leyes vigentes** en Markdown limpio y JSONL determinista con huellas SHA-256.
- `reglamentos/` — **16 reglamentos generales vigentes**.
- `lean/` — Formalización completa en **Lean 4.36.0**: `LeyesEc.Normativa`, `LeyesEc.Estado`, `LeyesEc.Finanzas`, `LeyesEc.Operacion`, `LeyesEc.Jerarquia`, `LeyesEc.Instituciones`, `LeyesEc.Ejecutable` (A1–A6), `LeyesEc.Fase4`–`Fase7`, `LeyesEc.Fase7B`, `LeyesEc.Fase7C`, `LeyesEc.Fase7D`, `lean/pruebas/`, `lean/resultados/`, `lean/datos/`.
- `fuentes/` — `instituciones_estado.json` (grafo bitemporal 7 relaciones), `registro_fuentes.json` (28 orígenes oficiales bitemporales Peldaños 1–8), `registro_normas_bitemporal.json` (436 cuerpos bitemporales), `manifiesto_oficial.json`, `r2_ecuador_lean_nuevas.json`, `manifiesto-oficiales.jsonl` y `sentencias/*.yaml` (41 sentencias CCE).
- `informes/` — **27 informes técnicos completos** (`0` HTML).
- `evaluacion/` — Benchmark semántico independiente (`evaluacion/benchmark_semantica_ec.json`, `344` casos reales de Ecuador).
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

# Compilación total + las 437 pruebas sembradas negativas completas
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
- **Citación académica:** ver [CITATION.cff](CITATION.cff) (`0.1.0`).
