# Fase 7B y 7B-bis — Peldaño 2 (2A–2E), Peldaño 3 100 % Artículo-por-Artículo (145/145, 0 pendiente_granular), CC Moduladas, Auditoría L4 y Benchmark Semántico

- **Repositorio:** `intelemi/ecuador-lean` (`0.1.0-dev`, sin tag/release hasta cierre de Fase 7D).
- **Corte bitemporal:** `2026-12-15`.
- **Pureza formal:** Lean 4.36.0 puro (sin Mathlib), `0 sorry`, `0 axiom`, `0 native_decide`, Z3 `5.5.0`, `0` marcas comerciales, `0` PII.

## 1. Desglose Honesto por Tier Epistemológico (Peldaño 2 y Peldaño 3)

| Capa / Tier | Módulos / Leyes | Unidades Clasificadas | Estándares Abiertos (`FormalisationBoundary`) | Teoremas Lean 4 |
|---|---:|---:|---:|---:|
| Peldaño 2 (`2A`–`2E`) + Núcleo CC/L4/Hallazgos (`artesanal-neon`) | 10 | 26 tratados + 6 capa 2E + 3 CC | 0 | 42 |
| Peldaño 3 Nivel A — Núcleos Estructurales (`artesanal-neon`, 20 códigos/leyes) | 20 | 897 (102 op. directas) | 181 | 141 |
| Peldaño 3 Nivel A — Expansión Granular 7B-bis (`autoformalizado-hydrogen-auditado`, 70 bloques) | 70 bloques | 6993 (5716 op. directas, `0` pendientes) | 106 | 642 |
| Peldaño 3 Nivel B — Leyes Orgánicas (`autoformalizado-hydrogen-auditado`, artículo-por-artículo) | 125 | 11317 (8672 op. directas, `0` pendientes) | 152 | 1192 |
| Pendiente en Peldaño 3 (`pendiente` / `pendiente_granular`) | 0 | 0 | 0 | 0 |
| **TOTAL FASE 7B + 7B-bis** | **225** | **19207 unidades P3 (145/145 leyes, `0` `.pendiente_granular`)** | **439** | **2017** |

## 2. Peldaño 2 — Sub-catálogos Fechados (`2A`–`2E`, `artesanal-neon`)

- `2A` (`Inventario2A.lean` + `fuentes/peldano2_tratados.json`): sub-catálogo reconciliado de `26` instrumentos prioritarios con fechas verificadas de ratificación/vigencia (sin sobreafirmar cobertura histórica del 100 % de todos los tratados firmados).
- `2B` (`DdhhBloque2B.lean`): CADH, PIDCP, PIDESC, CEDAW, CDN y 9 convenios fundamentales OIT (C029, C087, C098, C100, C105, C111, C138, C169, C182) con regla *pro homine* y aplicación directa (Arts. 424 inc. 2 y 426 CRE).
- `2C` (`ComunidadAndina2C.lean`): Acuerdo de Cartagena y Decisiones 486, 578, 584, 571 y 848 con primacía supranacional (desplazamiento sin derogación).
- `2D` (`TratadosSectoriales2D.lean`): Convención de Viena 1969, Convención de Nueva York 1958 + Art. 422 CRE, Acuerdo de Escazú (30+10d), ADPIC/OMC (20a) y Mérida.
- `2E` (`CapaInterpretativa2E.lean`): `6` pronunciamientos vinculantes de Corte IDH (incl. OC-24/17, Suárez Rosero, Salvador Chiriboga, Sarayaku) y TJCAN, separados tipológicamente de los tratados (`esTratadoPeldano2 = false`).

## 3. Sentencias CC Moduladas, Auditoría de 2.148 Abstenciones L4 y Benchmark Semántico

- **Sentencias CC moduladas (`CcModuladas.lean` + Z3):** precedencia contextual bitemporal probada en kernel Lean 4 y Z3 5.5.0 para `61-21-IN/23` (efectos diferidos 6 meses hasta `2024-06-01`), `10-18-CN/19` (sustitutiva inmediata desde R.O. `2019-07-08`) y `11-18-CN/19` (interpretación conforme inmediata Art. 67 CRE + OC-24/17).
- **Auditoría 2.148 abstenciones L4 (`auditoria-2148-l4.json` + `AuditoriaL4.lean`):** antes = `32` indeterminación jurídica genuina + `191` hechos externos + `1925` deuda técnica recuperable. Tras cierre granular 7B-bis sin placeholders: **`1226` resueltos (`38` P1 + `29` P3 Nivel A artesanal + `446` P3 Nivel A granular Hydrogen + `713` P3 Nivel B Hydrogen; `0` deuda recuperable restante en Peldaños 1, 2 y 3)**, `699` deuda técnica Peldaño 4 para Fase 7D, `223` abstenciones legítimas preservadas (`922` solo-L4 totales restantes).
- **Benchmark semántico independiente (`evaluacion/benchmark_semantica_ec.json`):** `328` casos reales (`292/292` ejecutables Lean 4 = **`100.0 %` exactitud**; cobertura ejecutable `89.02 %`; cobertura con abstenciones justificadas `96.34 %`; `24` abstenciones justificadas; `12` deuda técnica P4; **`0` errores definitivos**). Incluye el cruce de escaños `128` (CRE Art. 118 literal, `149` total) vs. `130` (CNE 2025 con DMQ, `151` total, Δ = `+2`) verificado contra Censo INEC 2022 en `LeyesEc.Fase7B.NivelA.CodigoDemocracia`.

## 4. Cacería Z3 5.5.0 Inter-Peldaño y Granular Nivel A (`z3-f7b-peldanos123.json` + `z3-f7bbis-nivel-a-granular.json`)

- **Hallazgos certificados Fase 7B:** `+3` (`P7B_01`, `P7B_02`, `P7B_03`), `0` duplicados frente a los `189` previos, `0` falsos positivos → `192` acumulados al cierre de 7B (`199` tras 7C).
  - **`P7B_01` (`P1-alto`, `Peldano 1 (CRE Art. 118) <-> Peldano 3 (Codigo Democracia Art. 150 num. 2)`):** Divergencia constitucional de +2 escaños legislativos (128/149 vs. 130/151) por desdoblamiento DMQ en Art. 150 CD frente a Art. 118 CRE.
  - **`P7B_02` (`P1-alto`, `Peldano 3 interno (Ley Organica Pagos en Plazos Justos MYPES Arts. 4-5 vs. Art. 8)`):** Contradicción interna sobre inicio de intereses moratorios MYPES: Art. 4/5 exige vencimiento del plazo (30/45d) mientras Art. 8 los devenga desde emisión de factura (>=30 días antes de existir mora).
  - **`P7B_03` (`P1-alto`, `Peldano 2 (Decision 578 CAN Art. 3) <-> Regimen interno renta mundial (LRTI Art. 2 / Leyes tributarias)`):** Desplazamiento supranacional Decisión 578 CAN Art. 3 (exención por fuente exclusiva) frente a LRTI Art. 2 (renta mundial) y Art. 49 (método de crédito tributario con cláusula general 'Sin perjuicio de convenios').
- **Nuevos hallazgos certificados Fase 7B-bis (Nivel A granular):** `+2` (`P7BBIS_01`, `P7BBIS_02`), `0` duplicados frente a los `199` previos, `0` falsos positivos → **`201` hallazgos demostrados en el monorepo**.
  - **`P7BBIS_01` (`P1-alto`, `Peldano 3 interno (LOSEP Art. 114 incisos 5-6 vs. inciso 7)`):** Antinomia aritmética interna en LOSEP Art. 114 sobre recargo en días de descanso obligatorio: incisos 5-6 ordenan 60 % (horas extraordinarias) mientras inciso 7 ordena 100 % fuera de jornada ordinaria de 5 días.
  - **`P7BBIS_02` (`P1-alto`, `Peldano 3 interno (COIP Art. 275 inciso 2 -> remisión a Art. 274 Evasión)`):** Remisión penal indeterminada en COIP Art. 275 inc. 2: remite al 'máximo de la pena establecida en el artículo anterior' (Art. 274 Evasión, que fija 3 máximos distintos: 1, 3 y 5 años) en vez del 'inciso anterior' (3 años).
